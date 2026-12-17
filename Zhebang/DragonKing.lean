namespace Zhebang.DragonKing

-- 029 原片只给出陶谦的方位说法。下列命题均专指袁术与徐州。
structure Reading where
  taoSaysEast : Prop
  eastIsSea : Prop
  dragonKing : Prop
  stationedInPalace : Prop
  maySendSeaTroops : Prop

-- #eastSea #dragonKing 折棒把“东面”读到海里，再给袁术安上龙王身份。
-- #eastBase #seaPalace 031 驻扎东海龙宫。
-- #seaLord #seaTroops 033 虾兵蟹将接管徐州只是一种可能。
structure Laws (r : Reading) : Prop where
  interpret : r.taoSaysEast → r.eastIsSea → r.dragonKing
  residence : r.dragonKing → r.stationedInPalace
  dispatch : r.dragonKing → r.maySendSeaTroops

theorem reading {r : Reading} (laws : Laws r) (east : r.taoSaysEast)
    (sea : r.eastIsSea) :
    r.dragonKing ∧ r.stationedInPalace ∧ r.maySendSeaTroops := by
  have king := laws.interpret east sea
  exact ⟨king, laws.residence king, laws.dispatch king⟩

end Zhebang.DragonKing
