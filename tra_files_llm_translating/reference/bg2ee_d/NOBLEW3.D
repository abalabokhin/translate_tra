// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : NOBLEW3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~NOBLEW3~

IF ~NumTimesTalkedTo(0)
!Dead("noblem3")~ THEN BEGIN 0 // from:
  SAY #15049 /* ~Excuse me, but it is impertinent to speak to a lady of class when she is accompanied by her husband.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #15051 /* ~(I think the skin tone is wrong for a Calishite.)~ */
  IF ~~ THEN EXTERN ~NOBLEM3~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #15053 /* ~(Nonsense, not nearly enough class.)~ */
  IF ~~ THEN EXTERN ~NOBLEM3~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #15055 /* ~(Not nearly civilized enough to be from Waterdeep, darling. Now you're just being silly.)~ */
  IF ~~ THEN EXTERN ~NOBLEM3~ 3
END

IF ~~ THEN BEGIN 4 // from:
  SAY #15057 /* ~(Certainly not. They don't look half so wealthy as to be Amnian.)~ */
  IF ~~ THEN EXTERN ~NOBLEM3~ 4
END

IF ~~ THEN BEGIN 5 // from:
  SAY #15059 /* ~(Agreed. Shhh! They'll hear us!)~ */
  IF ~~ THEN EXTERN ~NOBLEM3~ 5
END

IF ~~ THEN BEGIN 6 // from:
  SAY #15061 /* ~Yes, we have. Good business then, and good day.~ */
  IF ~~ THEN EXIT
END
