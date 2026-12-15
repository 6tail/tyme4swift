import Foundation

/// 节日抽象
public class AbstractFestival: AbstractTyme {
    /// 索引
    public private(set) var index: Int
    
    /// 日
    var day: DayUnit
    
    /// 事件
    public private(set) var event: Event

    init(_ index: Int, _ event: Event, _ day: DayUnit) {
        self.index = index
        self.event = event
        self.day = day
    }

    public override func getName() -> String {
        event.getName()
    }

    static func buildEvent(_ names: [String], _ data: String, _ index: Int) -> Event {
        let start = index * 8
        return try! Event(names[index], "@" + String(data[data.index(data.startIndex, offsetBy: start)..<data.index(data.startIndex, offsetBy: start + 8)]))
    }

    public override var description: String {
        "\(getDay()) \(getName())"
    }
    
    /// 日
    public func getDay() -> DayUnit {
        day
    }
}
