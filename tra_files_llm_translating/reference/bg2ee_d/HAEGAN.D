// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HAEGAN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HAEGAN~

IF ~Dead("Lehtinan")
~ THEN BEGIN 0 // from:
  SAY #21914 /* ~You! How dare you! We were doin' good business in this town before you took out my partner, Lehtinan at the Copper Coronet! Why are you out to ruin me?~ */
  IF ~~ THEN REPLY #21917 /* ~Quiet, you slaver scum! You brought ruin upon yourself.~ */ GOTO 1
  IF ~~ THEN REPLY #21923 /* ~Reasons don't matter to the dead. ~ */ GOTO 2
  IF ~~ THEN REPLY #21925 /* ~You're finished, slaver! Turn yourself in to the authorities.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #21919 /* ~These dregs could nary be called persons! This is no different than trading in cattle! Speakin' of which, it's about time you were butchered!~ */
  IF ~!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Korgan")~ THEN DO ~Enemy()
~ EXIT
  IF ~IsValidForPartyDialog("Minsc")~ THEN DO ~Enemy()~ EXTERN ~MINSCJ~ 95
  IF ~!IsValidForPartyDialog("Minsc")
IsValidForPartyDialog("Aerie")~ THEN DO ~Enemy()~ EXTERN ~AERIEJ~ 55
  IF ~!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Aerie")
IsValidForPartyDialog("Korgan")~ THEN DO ~Enemy()~ EXTERN ~KORGANJ~ 66
END

IF ~~ THEN BEGIN 2 // from: 0.1 4.0
  SAY #21927 /* ~We'll see about that, won't we? At 'em, lads!~ */
  IF ~!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Korgan")~ THEN DO ~Enemy()
~ EXIT
  IF ~IsValidForPartyDialog("Minsc")~ THEN DO ~Enemy()
~ EXTERN ~MINSCJ~ 95
  IF ~!IsValidForPartyDialog("Minsc")
IsValidForPartyDialog("Korgan")~ THEN DO ~Enemy()
~ EXTERN ~KORGANJ~ 66
END

IF ~~ THEN BEGIN 3 // from: 0.2 4.1
  SAY #21930 /* ~Turn myself in to spend the next few years in a dungeon? I'm not going to rot in prison over some worthless dregs, and you won't be the one to take me in if I do! At 'em, boys!~ */
  IF ~!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Korgan")~ THEN DO ~Enemy()
~ EXIT
  IF ~IsValidForPartyDialog("Minsc")~ THEN DO ~Enemy()
~ EXTERN ~MINSCJ~ 95
  IF ~!IsValidForPartyDialog("Minsc")
IsValidForPartyDialog("Aerie")~ THEN DO ~Enemy()
~ EXTERN ~AERIEJ~ 55
  IF ~!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Aerie")
IsValidForPartyDialog("Korgan")~ THEN DO ~Enemy()
~ EXTERN ~KORGANJ~ 66
END

IF ~True()
~ THEN BEGIN 4 // from:
  SAY #21935 /* ~Who in the Nine Hells are you? Why have you barged in here with drawn weapons and attacked my men? If you want to be buying some slaves from me, you're going about it the wrong way.~ */
  IF ~~ THEN REPLY #21938 /* ~So you're a slaver, are you? Your cruelty ends this day, scum!~ */ GOTO 2
  IF ~~ THEN REPLY #21941 /* ~Slavery is illegal, sir! Turn yourself in to the authorities.~ */ GOTO 3
  IF ~~ THEN REPLY #21942 /* ~Excuse me. I think I've got the wrong houseboat.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.2
  SAY #21943 /* ~The only way that you'll leave this place is in a coffin. At 'em, boys!~ */
  IF ~!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Korgan")~ THEN DO ~Enemy()
~ EXIT
  IF ~IsValidForPartyDialog("Minsc")~ THEN DO ~Enemy()
~ EXTERN ~MINSCJ~ 95
  IF ~!IsValidForPartyDialog("Minsc")
IsValidForPartyDialog("Aerie")~ THEN DO ~Enemy()
~ EXTERN ~AERIEJ~ 55
  IF ~!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Aerie")
IsValidForPartyDialog("Korgan")~ THEN DO ~Enemy()
~ EXTERN ~KORGANJ~ 66
END
