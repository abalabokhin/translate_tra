// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : JAYES.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~JAYES~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #17065 /* ~Hey, bosses! Ye've th' look of peoples wit discrom... discrimer... uh, good tastes. Lookin' fer a bit o' dandies, undies, and exotic stuffs? Eh? Jayes ain't got all day, peoples. ~ */
  IF ~~ THEN REPLY #17067 /* ~Tell me, Jayes, what would one be doing selling "exotic" items in an alley? Would you, perchance, be dealing in less than legal merchandise?~ */ GOTO 1
  IF ~~ THEN REPLY #17070 /* ~I'm interested. What do you have?~ */ DO ~StartStore("jayes",LastTalkedToBy())~ EXIT
  IF ~~ THEN REPLY #17071 /* ~Silence, ignoramus! Begone from my sight and bother me no more!~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #44764 /* ~Shut yer yapper there, smelly! These guards is only mostly crooked. Ye wanna see the goods or not?~ */
  IF ~~ THEN REPLY #44777 /* ~Fine. Let me see what you carry.~ */ DO ~StartStore("jayes",LastTalkedToBy())~ EXIT
  IF ~~ THEN REPLY #44780 /* ~Maybe some other time.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.2 1.1
  SAY #44788 /* ~Fine. Fine. Fine. Be seein' ye.~ */
  IF ~~ THEN EXIT
END
