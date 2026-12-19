// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ABYDEM01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ABYDEM01~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #48478 /* ~Despair, mortal, for you have disturbed my rest.~ */
  IF ~~ THEN DO ~ReallyForceSpell(Myself,RED_PILLAR_VISUAL)
CreateCreatureObjectOffset("imp01",Myself,[127.-171])
CreateCreatureObjectOffset("imp01",Myself,[-60.201])
CreateCreatureObjectOffset("imp01",Myself,[-158.231])
CreateCreatureObjectOffset("impqua01",Myself,[-310.150])
CreateCreatureObjectOffset("impqua01",Myself,[199.-162])
CreateCreatureObjectOffset("mepfir01",Myself,[89.189])
CreateCreatureObjectOffset("mepfir01",Myself,[255.13])
Enemy()
~ EXIT
END
