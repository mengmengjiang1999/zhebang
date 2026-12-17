namespace Zhebang.Mangdang

-- #mangRoute #mangBetween #mangWest #trueMountain #westAgain
-- 东向坐标只编码折棒按剧中设定给出的相对次序。
-- “必须经过”本身不能推出经度顺序；这里另采纳 037、072 的解释。
structure Map where
  changan : Int
  luoyang : Int
  xuzhou : Int

def between (m : Map) (mountain : Int) : Prop :=
  m.changan < mountain ∧ mountain < m.luoyang

theorem westOfLuoyang {m mountain} (h : between m mountain) :
    mountain < m.luoyang := h.2

-- #mangJump #mangSpell #mangCarry 072 并列瞬移与搬山两种猜想。
-- #caoMoves #oldMountain #toXuzhou 073 回顾采用搬山说。坐标代表区域，不计里程。
structure Relocation (m : Map) (before after : Int) : Prop where
  origin : between m before
  destination : after = m.xuzhou
  distinct : before ≠ m.xuzhou

theorem changed {m before after} (h : Relocation m before after) :
    before < m.luoyang ∧ after = m.xuzhou ∧ before ≠ after :=
  ⟨westOfLuoyang h.origin, h.destination, h.destination.symm ▸ h.distinct⟩

end Zhebang.Mangdang
