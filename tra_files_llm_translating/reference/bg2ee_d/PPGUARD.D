// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PPGUARD.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PPGUARD~

IF ~True()
GlobalLT("AsylumPlot","GLOBAL",80)~ THEN BEGIN 0 // from:
  SAY #46164 /* ~What do you want? Nobody gets on the Pirate Lord's ship. Not no one.~ */
  IF ~~ THEN REPLY #46166 /* ~What if I offered you gold just to look around? Would you be open to that?~ */ GOTO 1
  IF ~~ THEN REPLY #46167 /* ~No need to get testy; I'll leave.~ */ GOTO 1
  IF ~~ THEN REPLY #46168 /* ~I bet he's just fussy about keeping his poop deck clean.~ */ GOTO 1
  IF ~~ THEN REPLY #46169 /* ~Where can I find this Pirate Lord?~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2 0.3
  SAY #46165 /* ~Look, I'm not supposed to speak to anyone. You can talk all day about whatever you want, but no one gets aboard the ship. That's all there is to say about that.~ */
  IF ~~ THEN EXIT
END
