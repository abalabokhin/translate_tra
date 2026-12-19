// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRSDG2.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRSDG2~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #82698 /* ~We are attacked!~ */
  IF ~~ THEN DO ~SetGlobal("ohr_attack_gate","oh4200",1)
Enemy()
Shout(151)
~ EXIT
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN DO ~SetGlobal("ohr_attack_gate","oh4200",1)
Enemy()
Shout(151)
~ EXTERN ~RASAA25J~ 197
END
