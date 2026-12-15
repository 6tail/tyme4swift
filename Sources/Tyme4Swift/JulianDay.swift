import Foundation

/// 儒略日
public class JulianDay: AbstractTyme {
    /// 2000年儒略日数(2000-1-1 12:00:00 UTC)
    public private(set) static var J2000: Double = 2451545
    
    /// 儒略日
    public private(set) var day: Double
    
    required init(_ day: Double) {
        self.day = day
    }
    
    public class func fromJulianDay(_ day: Double) -> Self {
        Self(day)
    }
    
    public class func fromYmdHms(_ year: Int, _ month: Int, _ day: Int, _ hour: Int, _ minute: Int, _ second: Int) -> Self {
        var y: Int = year
        var m: Int = month
        let d: Double = Double(day) + ((Double(second) / 60.0 + Double(minute)) / 60.0 + Double(hour)) / 24.0
        var n: Int = 0
        let g: Bool = y * 372 + m * 31 + Int(d) >= 588829
        if (m <= 2) {
            m += 12
            y -= 1
        }
        if (g) {
            n = Int(Double(y) * 0.01)
            n = 2 - n + Int(Double(n) * 0.25)
        }
        return Self(Double(Int(365.25 * Double(y + 4716))) + Double(Int(30.6001 * Double(m + 1))) + d + Double(n) - 1524.5)
    }
    
    public override func getName() -> String {
        String(day)
    }
    
    public override func next(_ n: Int) -> Self {
        Self(day + Double(n))
    }
    
    public var week: Week {
        Week.fromIndex(Int(day + 0.5) + 7000001)
    }
    
    public func subtract(_ target: JulianDay) -> Double {
        day - target.day
    }
    
    public func getSolarDay() -> SolarDay {
        let u: SecondUnit = getSecondUnit(false)
        return try! SolarDay.fromYmd(u.year, u.month, u.day)
    }
    
    public func getSolarTime() -> SolarTime {
        let u: SecondUnit = getSecondUnit(true)
        let y: Int = u.year
        let m: Int = u.month
        let d: Int = u.day
        let hour: Int = u.hour
        let minute: Int = u.minute
        let second: Int = u.second
        return second < 60 ? try! SolarTime.fromYmdHms(y, m, d, hour, minute, second) : try! SolarTime.fromYmdHms(y, m, d, hour, minute, second - 60).next(60)
    }
    
    private func getSecondUnit(_ withTime: Bool) -> SecondUnit {
        var d: Int = Int(day + 0.5)
        var f: Double = Double(day) + 0.5 - Double(d)

        if (d >= 2299161) {
            let c: Int = Int((Double(d) - 1867216.25) / 36524.25)
            d += 1 + c - Int(Double(c) * 0.25)
        }
        d += 1524
        var y: Int = Int((Double(d) - 122.1) / 365.25)
        d -= Int(365.25 * Double(y))
        var m: Int = Int(Double(d) / 30.601)
        d -= Int(30.601 * Double(m))
        if (m > 13) {
            m -= 12
        } else {
            y -= 1
        }
        m -= 1
        y -= 4715
        var hour: Int = 0
        var minute: Int = 0
        var second: Int = 0
        if withTime {
            f *= 24.0
            hour = Int(f)

            f -= Double(hour)
            f *= 60.0
            minute = Int(f)

            f -= Double(minute)
            f *= 60.0
            second = Int(round(f))
        }
        return try! SecondUnit(y, m, d, hour, minute, second)
    }
}
