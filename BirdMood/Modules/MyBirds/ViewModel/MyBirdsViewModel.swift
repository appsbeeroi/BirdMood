import UIKit

final class MyBirdsViewModel: ObservableObject {

    private let preferencesStore = PreferencesStore.shared
    private let imageManager = ImageManager.shared
    
//    @Published var isCloseNavigation = false
    
    @Published private(set) var birds: [OwnBird] = []
    
    func loadBirds() {
        Task { [weak self] in
            guard let self,
                  let birdsUD = preferencesStore.load([OwnBirdUD].self, from: .birds) else { return }
            
            let result = await withTaskGroup(of: OwnBird.self) { group in
                for birdUD in birdsUD {
                    group.addTask {
                        let image = await self.imageManager.retrieve(named: birdUD.id.uuidString)
                        let bird = OwnBird(from: birdUD, and: image ?? UIImage())
                        
                        return bird 
                    }
                }
                
                var newBirds: [OwnBird] = []
                
                for await bird in group {
                    newBirds.append(bird)
                }
                
                return newBirds
            }
            
            
            await MainActor.run {
                self.birds = result.sorted { $0.mood > $1.mood }
            }
        }
    }
    
    func save(_ bird: OwnBird) {
        Task { [weak self] in
            guard let self,
                  let image = bird.image,
                  let imagePath = await self.imageManager.store(image, for: bird.id) else { return }
            
            var birdsUD = self.preferencesStore.load([OwnBirdUD].self, from: .birds) ?? []
            let birdUD = OwnBirdUD(from: bird, and: imagePath)
            
            if let index = birdsUD.firstIndex(where: { $0.id == birdUD.id }) {
                birdsUD[index] = birdUD
            } else {
                birdsUD.append(birdUD)
            }
            
            self.preferencesStore.save(birdsUD, as: .birds)
        }
    }
    
    func remove(_ bird: OwnBird) {
        Task { [weak self] in
            guard let self else { return }
            
            await self.imageManager.remove(for: bird.id)
            
            var birdsUD = self.preferencesStore.load([OwnBirdUD].self, from: .birds) ?? []
            
            if let index = birdsUD.firstIndex(where: { $0.id == bird.id }) {
                birdsUD.remove(at: index)
            }
            
            preferencesStore.save(birdsUD, as: .birds)
            
            await MainActor.run {
                if let index = self.birds.firstIndex(where: { $0.id == bird.id }) {
                    self.birds.remove(at: index)
                }
            }
        }
    }
}
