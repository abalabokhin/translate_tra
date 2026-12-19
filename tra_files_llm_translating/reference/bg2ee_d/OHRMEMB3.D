// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRMEMB3.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRMEMB3~

IF ~~ THEN BEGIN 0 // from:
  SAY #78181 /* ~Why isn't Collus here?~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #78182 /* ~He should be spreading the word, not lurking in some hidden temple.~ */
  IF ~~ THEN EXTERN ~OHRHHELM~ 32
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 243
END

IF ~  RandomNum(10,1)
GlobalLT("OHR_HAMMER_SPEECH","OH4000",2)
~ THEN BEGIN 2 // from:
  SAY #77892 /* ~Greetings, seeker.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,2)
GlobalLT("OHR_HAMMER_SPEECH","OH4000",2)
~ THEN BEGIN 3 // from:
  SAY #77893 /* ~A good <DAYNIGHTALL> to you, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,3)
GlobalLT("OHR_HAMMER_SPEECH","OH4000",2)
~ THEN BEGIN 4 // from:
  SAY #77894 /* ~Another seeker of truth in the shadows and the light. It's good to see you here.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,4)
GlobalLT("OHR_HAMMER_SPEECH","OH4000",2)
~ THEN BEGIN 5 // from:
  SAY #77895 /* ~Welcome, welcome. Make yourself comfortable; the talk will begin soon.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,5)
GlobalLT("OHR_HAMMER_SPEECH","OH4000",2)
~ THEN BEGIN 6 // from:
  SAY #77896 /* ~May the goddess smile twice upon you.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,6)
GlobalLT("OHR_HAMMER_SPEECH","OH4000",2)
~ THEN BEGIN 7 // from:
  SAY #77897 /* ~Thank you for joining us this <DAYNIGHTALL>. I hope you are ready to receive the glory of the true goddess.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,7)
GlobalLT("OHR_HAMMER_SPEECH","OH4000",2)
~ THEN BEGIN 8 // from:
  SAY #77898 /* ~All glory to the Twofold Goddess and her prophet, Collus!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,8)
GlobalLT("OHR_HAMMER_SPEECH","OH4000",2)
~ THEN BEGIN 9 // from:
  SAY #77899 /* ~In the name of the Twofold, I welcome you, O traveler in light and shadows.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,9)
GlobalLT("OHR_HAMMER_SPEECH","OH4000",2)
~ THEN BEGIN 10 // from:
  SAY #77900 /* ~Huh. How disappointing. I thought the Trust had standards...~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,10)
GlobalLT("OHR_HAMMER_SPEECH","OH4000",2)
~ THEN BEGIN 11 // from:
  SAY #77901 /* ~In Collus's name, I welcome you. May the words you hear tonight open your heart to the Truth.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,1)
!GlobalLT("OHR_HAMMER_SPEECH","OH4000",2)
Global("OHR_CULT_BERSERK","OH4000",0)
~ THEN BEGIN 12 // from:
  SAY #77892 /* ~Greetings, seeker.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,2)
!GlobalLT("OHR_HAMMER_SPEECH","OH4000",2)
Global("OHR_CULT_BERSERK","OH4000",0)
~ THEN BEGIN 13 // from:
  SAY #77893 /* ~A good <DAYNIGHTALL> to you, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,3)
!GlobalLT("OHR_HAMMER_SPEECH","OH4000",2)
Global("OHR_CULT_BERSERK","OH4000",0)
~ THEN BEGIN 14 // from:
  SAY #77894 /* ~Another seeker of truth in the shadows and the light. It's good to see you here.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,4)
!GlobalLT("OHR_HAMMER_SPEECH","OH4000",2)
Global("OHR_CULT_BERSERK","OH4000",0)
~ THEN BEGIN 15 // from:
  SAY #77896 /* ~May the goddess smile twice upon you.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,5)
!GlobalLT("OHR_HAMMER_SPEECH","OH4000",2)
Global("OHR_CULT_BERSERK","OH4000",0)
~ THEN BEGIN 16 // from:
  SAY #77897 /* ~Thank you for joining us this <DAYNIGHTALL>. I hope you are ready to receive the glory of the true goddess.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,6)
!GlobalLT("OHR_HAMMER_SPEECH","OH4000",2)
Global("OHR_CULT_BERSERK","OH4000",0)
~ THEN BEGIN 17 // from:
  SAY #77898 /* ~All glory to the Twofold Goddess and her prophet, Collus!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,7)
!GlobalLT("OHR_HAMMER_SPEECH","OH4000",2)
Global("OHR_CULT_BERSERK","OH4000",0)
~ THEN BEGIN 18 // from:
  SAY #77899 /* ~In the name of the Twofold, I welcome you, O traveler in light and shadows.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,8)
!GlobalLT("OHR_HAMMER_SPEECH","OH4000",2)
Global("OHR_CULT_BERSERK","OH4000",0)
~ THEN BEGIN 19 // from:
  SAY #77900 /* ~Huh. How disappointing. I thought the Trust had standards...~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,9)
!GlobalLT("OHR_HAMMER_SPEECH","OH4000",2)
Global("OHR_CULT_BERSERK","OH4000",0)
~ THEN BEGIN 20 // from:
  SAY #77901 /* ~In Collus's name, I welcome you. May the words you hear tonight open your heart to the Truth.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,1)
!Global("OHR_CULT_BERSERK","OH4000",0)
~ THEN BEGIN 21 // from:
  SAY #77892 /* ~Greetings, seeker.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,2)
!Global("OHR_CULT_BERSERK","OH4000",0)
~ THEN BEGIN 22 // from:
  SAY #77893 /* ~A good <DAYNIGHTALL> to you, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,3)
!Global("OHR_CULT_BERSERK","OH4000",0)
~ THEN BEGIN 23 // from:
  SAY #77896 /* ~May the goddess smile twice upon you.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,4)
!Global("OHR_CULT_BERSERK","OH4000",0)
~ THEN BEGIN 24 // from:
  SAY #77900 /* ~Huh. How disappointing. I thought the Trust had standards...~ */
  IF ~~ THEN EXIT
END
