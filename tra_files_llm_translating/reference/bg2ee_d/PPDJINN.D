// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PPDJINN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PPDJINN~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #48995 /* ~The stone commands, and I must obey. This armor is the gift to those of sound mind. A puzzle. A riddle. A reward. Thus was my home built, and I have fulfilled my duties. You are doing well, <GABBER>.~ */
  IF ~~ THEN DO ~GiveItemCreate("plat12",LastTalkedToBy,0,0,0)
ReallyForceSpell(Myself,DRYAD_TELEPORT)~ EXIT
END
