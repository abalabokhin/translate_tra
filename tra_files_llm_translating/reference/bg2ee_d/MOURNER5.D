// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MOURNER5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MOURNER5~

IF ~Global("WellynPeace","GLOBAL",0)
!Dead("mourner6")
!StateCheck("mourner6",STATE_SLEEPING)
~ THEN BEGIN 0 // from:
  SAY #26596 /* ~Please... leave us alone. There is nothing more that can be done for our poor Wellyn.~ */
  IF ~~ THEN EXTERN ~MOURNER6~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #26604 /* ~Calm yourself, my darling. There is... nothing more that can be done for him.~ */
  IF ~~ THEN EXTERN ~MOURNER6~ 5
END

IF ~~ THEN BEGIN 2 // from:
  SAY #26609 /* ~Shhh. Shhh, my sweet. It will be all right.~ */
  IF ~~ THEN GOTO 3
  IF ~IsValidForPartyDialog("Mazzy")
Global("mourner5mazzy","AR0800",0)~ THEN DO ~SetGlobal("mourner5mazzy","AR0800",1)~ EXTERN ~MAZZYJ~ 84
  IF ~
IsValidForPartyDialog("Cernd")
Global("mourner5cernd","AR0800",0)~ THEN DO ~SetGlobal("mourner5cernd","AR0800",1)~ EXTERN ~CERNDJ~ 78
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #26611 /* ~You there... leave us alone. Can't you see that my wife is upset? Just... just leave us be.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #26616 /* ~Yes... Arvoreen's blessing.~ */
  IF ~~ THEN EXTERN ~MOURNER6~ 3
END

IF ~~ THEN BEGIN 5 // from:
  SAY #26621 /* ~Thank you, sir. That is... that is very kind of you to say.~ */
  IF ~~ THEN EXIT
END

IF ~Global("WellynPeace","GLOBAL",1)
!Dead("mourner6")
!StateCheck("mourner6",STATE_SLEEPING)
~ THEN BEGIN 6 // from:
  SAY #27095 /* ~Our... our little boy is at peace now. He appeared to us to say goodbye and told us that you had rescued his bear. I... I thank you, my <PRO_LADYLORD>, you are very kind.~ */
  IF ~~ THEN EXTERN ~MOURNER6~ 6
END
