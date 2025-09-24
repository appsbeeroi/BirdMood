import SwiftUI

struct StatisticView: View {
    
    @StateObject private var viewModel = StatisticViewModel()
    
    @Binding var isShowTabBar: Bool
    
    var body: some View {
        ZStack {
            Image(.Images.background)
                .resizeImage()
            
            VStack {
                navigation
                
                if viewModel.baseMoods.isEmpty {
                    stumb
                } else {
                    ScrollView(showsIndicators: false) {
                        VStack(spacing: 5) {
                            periodSelector
                            birdFrequancy
                            moodDistribution
                            moodTrend
                            maxPeak
                        }
                        .padding(.horizontal, 20)
                        .padding(.bottom, 110)
                        
                        Color.clear
                            .frame(height: 80)
                    }
                }
            }
            .frame(maxHeight: .infinity, alignment: .top)
        }
        .onAppear {
            viewModel.loadBirds()
        }
    }
    
    private var navigation: some View {
        HStack {
            Text("Statistic")
                .frame(maxWidth: .infinity, alignment: .leading)
                .font(.raleway(with: 35, and: .semibold))
                .foregroundStyle(.userAquamarine)
        }
        .padding(.top, 23)
        .padding(.horizontal, 20)
    }
    
    private var stumb: some View {
        VStack(spacing: 10) {
            Image(.Images.MockBirds.image12)
                .resizable()
                .scaledToFit()
                .frame(width: 130, height: 115)
            
            Text("Statistics will appear\nwhen you start to note\nthe mood")
                .font(.raleway(with: 25, and: .semibold))
                .foregroundStyle(.userAquamarine)
                .multilineTextAlignment(.center)
        }
        .padding(20)
        .background(.white)
        .cornerRadius(50)
        .frame(maxHeight: .infinity)
        .padding(.bottom, 110)
    }
    
    private var periodSelector: some View {
        HStack(spacing: 5) {
            ForEach(StatisticPeriodType.allCases) { type in
                Button {
                    viewModel.selectedPeriodType = type
                } label: {
                    Text(type.title)
                        .frame(height: 40)
                        .padding(.horizontal, 12)
                        .foregroundStyle(viewModel.selectedPeriodType == type ? .white : .userGray)
                        .background(viewModel.selectedPeriodType == type ? .userBlue : .white)
                        .cornerRadius(18)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
    
    private var birdFrequancy: some View {
        VStack(spacing: 8) {
            Text("Bird Frequency")
                .font(.raleway(with: 20, and: .semibold))
                .foregroundStyle(.userAquamarine)
            
            let threeBest = viewModel.moods.topThreeBirds
            let topBird = threeBest.first
            let secondBird = threeBest.dropFirst().first
            let thirdBird = threeBest.dropFirst(2).first
            
            HStack(spacing: 2) {
                HStack {
                    if let secondBird {
                        StatisticFrequancyBirdCellView(
                            bird: secondBird.bird,
                            frequancy: secondBird.count,
                            isSmallCell: true
                        )
                    }
                }
                .frame(maxWidth: .infinity, alignment: .trailing)
                
                HStack {
                    if let topBird {
                        StatisticFrequancyBirdCellView(
                            bird: topBird.bird,
                            frequancy: topBird.count,
                            isSmallCell: false
                        )
                        .fixedSize(horizontal: false, vertical: true)
                    }
                }
                
                HStack {
                    if let thirdBird {
                        StatisticFrequancyBirdCellView(
                            bird: thirdBird.bird,
                            frequancy: thirdBird.count,
                            isSmallCell: true
                        )
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 23)
        .padding(.horizontal, 20)
        .background(.white)
        .cornerRadius(50)
    }
    
    private var moodDistribution: some View {
        VStack(spacing: 16) {
            Text("Mood distribution")
                .font(.raleway(with: 20, and: .semibold))
                .foregroundStyle(.userAquamarine)
            
            let topBirds = viewModel.moods.topThreeBirds
            let allCount = viewModel.moods.count
            let segments: [(bird: Bird, start: CGFloat, end: CGFloat)] = {
                var result: [(Bird, CGFloat, CGFloat)] = []
                var currentStart: CGFloat = 0
                
                for item in topBirds {
                    let fraction = CGFloat(item.count) / CGFloat(allCount)
                    let end = currentStart + fraction
                    result.append((item.bird, currentStart, end))
                    currentStart = end
                }
                return result
            }()
            
            ZStack {
                Circle()
                    .stroke(.userGray, lineWidth: 1)
                    .padding(-10)
                
                Circle()
                    .stroke(.userGray, lineWidth: 1)
                    .padding(10)
                
                ForEach(Array(segments.enumerated()), id: \.offset) { _, seg in
                    Circle()
                        .trim(from: seg.start, to: seg.end)
                        .stroke(seg.bird.color, style: StrokeStyle(lineWidth: 20, lineCap: .butt))
                }
            }
            .frame(width: 134, height: 134)
            .rotationEffect(.degrees(-90))
            
            HStack(spacing: 16) {
                ForEach(topBirds.map { $0.bird }, id: \.self) { bird in
                    VStack(spacing: 5) {
                        Circle()
                            .frame(width: 25, height: 25)
                            .foregroundStyle(bird.color)
                            .overlay {
                                Image(bird.img)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 25, height: 25)
                            }
                        
                        Text(bird.name)
                            .font(.raleway(with: 11, and: .semibold))
                            .foregroundStyle(.userAquamarine)
                    }
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(20)
        .background(.white)
        .cornerRadius(50)
    }
    
    private var moodTrend: some View {
        // все moods для расчета cumulative
        let allMoods = viewModel.baseMoods.sorted { $0.date < $1.date }
        
        // глобальный cumulative
        var cumulative: [Double] = []
        var current: Double = 0
        allMoods.forEach { mood in
            current += Double(mood.bird.value)
            cumulative.append(current)
        }
        
        // отображаемый диапазон
        let displayedMoods = viewModel.moods.sorted { $0.date < $1.date }
        
        // cumulative только для выбранного периода
        var displayedCumulative: [Double] = []
        if let firstDisplayed = displayedMoods.first,
           let firstIndex = allMoods.firstIndex(where: { $0.id == firstDisplayed.id }) {
            displayedCumulative = Array(cumulative[firstIndex..<firstIndex + displayedMoods.count])
        }
        
        // глобальные min/max
        let minVal = cumulative.min() ?? 0
        let maxVal = cumulative.max() ?? 0
        
        // диапазон с запасом
        let rangeMin = minVal * 1.2
        let rangeMax = maxVal * 1.2
        
        // формируем 6 условных лейблов
        let step = (rangeMax - rangeMin) / 5
        let labels: [Double] = (0..<6).map { i in
            rangeMin + Double(i) * step
        }
        
        return VStack(spacing: 8) {
            Text("Mood trend")
                .font(.raleway(with: 20, and: .semibold))
                .foregroundStyle(.userAquamarine)
            
            GeometryReader { geo in
                let fullHeight = geo.size.height
                let fullWidth = geo.size.width
                
                let marginLeft: CGFloat = 40
                let marginBottom: CGFloat = 20
                
                let height = fullHeight - marginBottom
                let width = fullWidth - marginLeft
                
                let stepX = displayedMoods.count > 1 ? width / CGFloat(displayedMoods.count - 1) : 0
                let scaleY = (rangeMax - rangeMin) != 0 ? height / CGFloat(rangeMax - rangeMin) : 1
                
                ZStack {
                    // ось Y
                    Path { path in
                        path.move(to: .init(x: marginLeft, y: 0))
                        path.addLine(to: .init(x: marginLeft, y: height))
                    }
                    .stroke(.black, lineWidth: 2)
                    
                    // ось X
                    Path { path in
                        path.move(to: .init(x: marginLeft, y: height))
                        path.addLine(to: .init(x: fullWidth, y: height))
                    }
                    .stroke(.black, lineWidth: 2)
                    
                    // линия графика
                    Path { path in
                        for (index, value) in displayedCumulative.enumerated() {
                            let x = marginLeft + CGFloat(index) * stepX
                            let y = height - CGFloat(value - rangeMin) * scaleY
                            if index == 0 {
                                path.move(to: .init(x: x, y: y))
                            } else {
                                path.addLine(to: .init(x: x, y: y))
                            }
                        }
                    }
                    .stroke(.userBlue, lineWidth: 2)
                    
                    // точки
                    ForEach(Array(displayedCumulative.enumerated()), id: \.offset) { index, value in
                        let x = marginLeft + CGFloat(index) * stepX
                        let y = height - CGFloat(value - rangeMin) * scaleY
                        
                        Circle()
                            .fill(Color.userBlue.opacity(0.7))
                            .frame(width: 8, height: 8)
                            .position(x: x, y: y)
                    }
                    
                    // Y labels
                    ForEach(labels, id: \.self) { label in
                        let y = height - CGFloat(label - rangeMin) * scaleY
                        Text(String(format: "%.1f", label))
                            .font(.caption2)
                            .foregroundStyle(.black)
                            .position(x: marginLeft - 25, y: y)
                    }
                    
                    // X labels
                    if viewModel.selectedPeriodType == .week {
                        ForEach(Array(displayedMoods.enumerated()), id: \.element.id) { index, mood in
                            let x = marginLeft + CGFloat(index) * stepX
                            let y = height + 10
                            
                            Text(mood.date.formatted(.dateTime.weekday(.abbreviated)))
                                .font(.caption2)
                                .foregroundStyle(.black)
                                .position(x: x, y: y)
                        }
                    } else if viewModel.selectedPeriodType == .month {
                        let calendar = Calendar.current
                        let weeks = displayedMoods.compactMap {
                            calendar.dateInterval(of: .weekOfYear, for: $0.date)?.start
                        }
                        let uniqueWeeks = Array(Set(weeks)).sorted().prefix(4)
                        
                        ForEach(uniqueWeeks, id: \.self) { weekStart in
                            if let index = displayedMoods.firstIndex(where: {
                                calendar.isDate($0.date, inSameDayAs: weekStart)
                            }) {
                                let x = marginLeft + CGFloat(index) * stepX
                                let y = height + 10
                                
                                Text(weekStart.formatted(.dateTime.day().month(.abbreviated)))
                                    .font(.caption2)
                                    .foregroundStyle(.black)
                                    .position(x: x, y: y)
                            }
                        }
                    } 
                }
            }
            .frame(height: 200)
        }
        .padding(20)
        .background(.white)
        .cornerRadius(50)
    }
    
    private var maxPeak: some View {
        let moods = viewModel.moods.sorted { $0.date < $1.date }
        var cumulative: [Double] = []
        var current: Double = 0
        moods.forEach { mood in
            current += Double(mood.bird.value)
            cumulative.append(current)
        }
        
        if let maxValue = cumulative.max(),
           let index = cumulative.firstIndex(of: maxValue),
           index < moods.count {
            
            let date = moods[index].date
            let formatter: DateFormatter = {
                let df = DateFormatter()
                if viewModel.selectedPeriodType == .week {
                    df.dateFormat = "EEEE"
                } else {
                    df.dateFormat = "dd MMM"
                }
                return df
            }()
            
            let dateLabel = formatter.string(from: date)
            let valueLabel = maxValue >= 0 ? "+\(Int(maxValue))" : "\(Int(maxValue))"
            
            return Text("Your mood at the peak on \(dateLabel) (\(valueLabel))")
                .font(.raleway(with: 14, and: .semibold))
                .foregroundStyle(.userAquamarine)
        } else {
            return Text("No mood data")
                .font(.raleway(with: 14, and: .semibold))
                .foregroundStyle(.userAquamarine)
        }
    }

}

#Preview {
    StatisticView(isShowTabBar: .constant(false))
}

