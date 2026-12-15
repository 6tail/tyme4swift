import Foundation

/// 黄道黑道十二神
public class TwelveStar: LoopTyme {
    public static var NAMES: [String] = ["青龙", "明堂", "天刑", "朱雀", "金匮", "天德", "白虎", "玉堂", "天牢", "玄武", "司命", "勾陈"]

    required init(index: Int? = nil, name: String? = nil) throws {
        try super.init(Self.NAMES, index, name)
    }
    
    public class func fromIndex(_ index: Int) -> Self {
        try! Self(index: index)
    }
    
    public class func fromName(_ name: String) throws -> Self {
        try Self(name: name)
    }

    private class func fromSixtyCycle(_ parent: SixtyCycle, _ base: SixtyCycle) -> TwelveStar {
        TwelveStar.fromIndex(base.earthBranch.index + (8 - parent.earthBranch.index % 6) * 2)
    }

    public class func fromDay(_ month: SixtyCycle, _ day: SixtyCycle) -> TwelveStar {
        fromSixtyCycle(month, day)
    }

    public class func fromHour(_ day: SixtyCycle, _ hour: SixtyCycle) -> TwelveStar {
        fromSixtyCycle(day, hour)
    }

    public override func next(_ n: Int) -> Self {
        Self.fromIndex(nextIndex(n))
    }
    
    /// 黄道黑道
    public var ecliptic: Ecliptic {
        Ecliptic.fromIndex([0, 0, 1, 1, 0, 0, 1, 0, 1, 1, 0, 1][index])
    }
}
