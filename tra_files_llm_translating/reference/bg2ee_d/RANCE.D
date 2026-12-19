// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : RANCE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~RANCE~

IF ~Global("Baldurian","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #10538 /* ~I'm not even near you, Viconia. What twisted game is this?~ */
  IF ~~ THEN REPLY #10539 /* ~No, you don't. You can leave our group, if that is what you wish.~ */ GOTO 1
  IF ~~ THEN REPLY #10540 /* ~(The voice resumes its excited manner.)

When all was silent, I crept from the slime and scratched rhymes for you. Vallah forbade it and hid me, but he is dead, so I've ignored him. ~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #10541 /* ~I... never mind, <CHARNAME>. Leave me be.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #10542 /* ~I have no desire to leave, <CHARNAME>. I simply do not wish to have your leering eyes upon me. Nor do I wish to take in your foul visage any more than I must.~ */
  IF ~~ THEN EXIT
END

IF ~True()
~ THEN BEGIN 3 // from:
  SAY #10593 /* ~Wait... maybe I've been hasty. Tell me what you mean by "defeated"... I don't understand.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
