// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDDUER03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDDUER03~

IF ~~ THEN BEGIN 0 // from:
  SAY #50137 /* ~Gordul! Ta jarge. ~ */
  IF ~!IsValidForPartyDialogue("MINSC")
!IsValidForPartyDialogue("KORGAN")
!IsValidForPartyDialogue("HAERDALIS")~ THEN EXTERN ~UDDUER01~ 1
  IF ~IsValidForPartyDialogue("KORGAN")~ THEN EXTERN ~KORGANJ~ 133
  IF ~!IsValidForPartyDialogue("KORGAN")
IsValidForPartyDialogue("MINSC")~ THEN EXTERN ~MINSCJ~ 169
  IF ~IsValidForPartyDialogue("HAERDALIS")
!IsValidForPartyDialogue("MINSC")
!IsValidForPartyDialogue("KORGAN")~ THEN EXTERN ~HAERDAJ~ 112
END

IF ~~ THEN BEGIN 1 // from:
  SAY #50140 /* ~Yes, very seldom. They do not live long.~ */
  IF ~~ THEN EXTERN ~UDDUER01~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #50207 /* ~That place will come down on your head harder than a llargh tunnel unshored.~ */
  IF ~~ THEN EXTERN ~UDDUER01~ 9
END

IF ~~ THEN BEGIN 3 // from:
  SAY #50211 /* ~Ha!~ */
  IF ~~ THEN EXTERN ~UDDUER01~ 10
END

IF ~Global("PlayerLooksLikeDrow","GLOBAL",0)
~ THEN BEGIN 4 // from:
  SAY #50333 /* ~Been pretty busy these last few days. You come through; those other two; bad sign, it is.~ */
  IF ~~ THEN REPLY #50336 /* ~Why do you say that?~ */ GOTO 5
  IF ~~ THEN REPLY #50337 /* ~Yes, for everyone but me.~ */ GOTO 6
  IF ~~ THEN REPLY #50338 /* ~You are a superstitious little fellow, aren't you?~ */ GOTO 7
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #50339 /* ~Common sense. Outsiders always cause trouble. Nothin' more to say about it, really.~ */
  IF ~!IsValidForPartyDialogue("NALIA")
!IsValidForPartyDialogue("MINSC")
!IsValidForPartyDialogue("VICONIA")~ THEN EXIT
  IF ~IsValidForPartyDialogue("NALIA")~ THEN EXTERN ~NALIAJ~ 282
  IF ~IsValidForPartyDialogue("MINSC")
!IsValidForPartyDialogue("NALIA")~ THEN EXTERN ~MINSCJ~ 174
  IF ~IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("NALIA")
!IsValidForPartyDialogue("MINSC")~ THEN EXTERN ~VICONIJ~ 151
END

IF ~~ THEN BEGIN 6 // from: 4.1
  SAY #50340 /* ~Yes, I imagine that is what the other two were thinking as well. Good luck to you.~ */
  IF ~!IsValidForPartyDialogue("KELDORN")
!IsValidForPartyDialogue("KORGAN")
!IsValidForPartyDialogue("MAZZY")~ THEN EXIT
  IF ~IsValidForPartyDialogue("KELDORN")~ THEN EXTERN ~KELDORJ~ 208
  IF ~IsValidForPartyDialogue("KORGAN")
!IsValidForPartyDialogue("KELDORN")~ THEN EXTERN ~KORGANJ~ 140
  IF ~!IsValidForPartyDialogue("KELDORN")
!IsValidForPartyDialogue("KORGAN")
IsValidForPartyDialogue("MAZZY")~ THEN EXTERN ~MAZZYJ~ 178
END

IF ~~ THEN BEGIN 7 // from: 4.2
  SAY #50341 /* ~No, just realistic. People around here are very... careful... about who they let wander about. I wish you luck in your travels.~ */
  IF ~!IsValidForPartyDialogue("CERND")
!IsValidForPartyDialogue("AERIE")
!IsValidForPartyDialogue("ANOMEN")~ THEN EXIT
  IF ~IsValidForPartyDialogue("CERND")~ THEN EXTERN ~CERNDJ~ 114
  IF ~IsValidForPartyDialogue("AERIE")
!IsValidForPartyDialogue("CERND")~ THEN EXTERN ~AERIEJ~ 153
  IF ~IsValidForPartyDialogue("ANOMEN")
!IsValidForPartyDialogue("CERND")
!IsValidForPartyDialogue("AERIE")~ THEN EXTERN ~ANOMENJ~ 275
END

IF ~Global("PlayerLooksLikeDrow","GLOBAL",1)
~ THEN BEGIN 8 // from:
  SAY #50342 /* ~I do not recognize you, and I thought I knew every member of the local patrols.~ */
  IF ~~ THEN REPLY #50344 /* ~We are newly formed and are only just familiarizing ourselves with the area.~ */ GOTO 9
  IF ~~ THEN REPLY #50345 /* ~I should kill you for claiming knowledge of our routines, but I am feeling generous. ~ */ GOTO 10
  IF ~~ THEN REPLY #50346 /* ~Well, you don't and you won't. It is not your concern.~ */ GOTO 11
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #50348 /* ~I see. Forgive my questions then. I leave you to familiarize yourselves... with the area you were born in... Good night.~ */
  IF ~!IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("KORGAN")
!IsValidForPartyDialogue("HAERDALIS")~ THEN EXIT
  IF ~IsValidForPartyDialogue("VICONIA")~ THEN EXTERN ~VICONIJ~ 155
  IF ~IsValidForPartyDialogue("KORGAN")
!IsValidForPartyDialogue("VICONIA")~ THEN EXTERN ~KORGANJ~ 146
  IF ~IsValidForPartyDialogue("HAERDALIS")
!IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("KORGAN")~ THEN EXTERN ~HAERDAJ~ 120
END

IF ~~ THEN BEGIN 10 // from: 8.1
  SAY #50350 /* ~Ahh, I am sorry for disturbing you. I meant no offense and did not presume to know your affairs.~ */
  IF ~!IsValidForPartyDialogue("HAERDALIS")
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("MINSC")~ THEN EXIT
  IF ~IsValidForPartyDialogue("JAHEIRA")~ THEN EXTERN ~JAHEIRAJ~ 478
  IF ~IsValidForPartyDialogue("HAERDALIS")
!IsValidForPartyDialogue("JAHEIRA")~ THEN EXTERN ~HAERDAJ~ 122
  IF ~IsValidForPartyDialogue("MINSC")
!IsValidForPartyDialogue("HAERDALIS")
!IsValidForPartyDialogue("JAHEIRA")~ THEN EXTERN ~MINSCJ~ 177
END

IF ~~ THEN BEGIN 11 // from: 8.2
  SAY #50351 /* ~Yes, you are right, of course. My apologies.~ */
  IF ~!IsValidForPartyDialogue("EDWIN")
!IsValidForPartyDialogue("VICONIA")~ THEN EXIT
  IF ~IsValidForPartyDialogue("EDWIN")~ THEN EXTERN ~EDWINJ~ 124
  IF ~IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("EDWIN")~ THEN EXTERN ~VICONIJ~ 158
END

IF ~~ THEN BEGIN 12 // from:
  SAY #56020 /* ~Forgive me. Obviously, I was mistaken.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 13 // from:
  SAY #56023 /* ~No offense, but trouble may find you, malla drow.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 14 // from:
  SAY #56026 /* ~You will indeed find your faith to be a beacon, both for you and those that wish to find you. Again, good luck.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 15 // from:
  SAY #56064 /* ~Of course. I meant no insult.~ */
  IF ~~ THEN EXIT
END
