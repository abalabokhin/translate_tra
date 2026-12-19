// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHROVIDI.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHROVIDI~

IF ~  Global("ohr_ambush","oh4200",2)
~ THEN BEGIN 0 // from:
  SAY #82142 /* ~Curse you, dwarf! I'll have your tongue out for this!~ */
  IF ~~ THEN DO ~StartCutSceneMode()
CutSceneId(Player1)
CreateCreature("ohramb",[3100.1630],S)
ActionOverride("ohramb",Enemy())
ActionOverride("ohramb",MoveToPoint([2955.1715]))
ActionOverride("ohramb",Face(SW))
CreateCreature("ohramb",[3100.1630],S)
ActionOverride("ohramb",Enemy())
ActionOverride("ohramb",MoveToPoint([3010.1735]))
ActionOverride("ohramb",Face(SW))
CreateCreature("ohramb",[3100.1630],S)
ActionOverride("ohramb",Enemy())
ActionOverride("ohramb",MoveToPoint([3080.1740]))
ActionOverride("ohramb",Face(SW))
CreateCreature("ohramb",[3100.1630],S)
ActionOverride("ohramb",Enemy())
ActionOverride("ohramb",MoveToPoint([3135.1710]))
ActionOverride("ohramb",Face(SW))
CreateCreature("ohramb",[3100.1630],S)
ActionOverride("ohramb",Enemy())
ActionOverride("ohramb",MoveToPoint([3135.1760]))
ActionOverride("ohramb",Face(SW))
CreateCreature("ohramb",[3100.1630],S)
ActionOverride("ohramb",Enemy())
ActionOverride("ohramb",MoveToPoint([3060.1705]))
ActionOverride("ohramb",Face(SW))
CreateCreature("ohramb",[3100.1630],S)
ActionOverride("ohramb",Enemy())
ActionOverride("ohramb",MoveToPoint([3005.1765]))
ActionOverride("ohramb",Face(SW))
ActionOverride("cutspy",DestroySelf())
Enemy()
EndCutSceneMode()
~ EXIT
END

IF ~  Global("ohr_ambush","oh4200",1)
~ THEN BEGIN 1 // from:
  SAY #82143 /* ~Now! Get them!~ */
  IF ~~ THEN DO ~EndCutSceneMode()
SetGlobal("ohr_ambush","oh4200",2)
~ EXIT
END
