// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MAZZY25J.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MAZZY25J~

IF ~~ THEN BEGIN 0 // from:
  SAY #67880 /* ~I would caution you if I could, <CHARNAME>. Great power comes with its own temptations and its own trials... have you not been through enough? I think you would be happier in the end living your own life.~ [MAZZ2517] */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #67881 /* ~But I would not think to speak for you, my friend. If you succumbed to temptation and became an evil power, however, it would sadden me to think I had fought so long to support such an ending.~ [MAZZ2518] */
  IF ~True()~ THEN EXTERN ~FINSOL01~ 28
  IF ~IsValidForPartyDialog("Valygar")
Global("ValygarRomanceActive","GLOBAL",2)~ THEN EXTERN ~VALYG25J~ 3
  IF ~IsValidForPartyDialog("Anomen")
Global("AnomenRomanceActive","GLOBAL",2)~ THEN EXTERN ~ANOME25J~ 11
  IF ~IsValidForPartyDialog("Viconia")
Global("ViconiaRomanceActive","GLOBAL",2)~ THEN EXTERN ~VICON25J~ 8
  IF ~IsValidForPartyDialog("Aerie")
Global("AerieRomanceActive","GLOBAL",2)~ THEN EXTERN ~AERIE25J~ 9
  IF ~IsValidForPartyDialog("Jaheira")
Global("JaheiraRomanceActive","GLOBAL",2)~ THEN EXTERN ~JAHEI25J~ 9
  IF ~IsValidForPartyDialog("Valygar")
!Global("ValygarRomanceActive","GLOBAL",2)~ THEN EXTERN ~VALYG25J~ 2
  IF ~IsValidForPartyDialog("Anomen")
!Global("AnomenRomanceActive","GLOBAL",2)~ THEN EXTERN ~ANOME25J~ 10
  IF ~IsValidForPartyDialog("Viconia")
!Global("ViconiaRomanceActive","GLOBAL",2)~ THEN EXTERN ~VICON25J~ 6
  IF ~IsValidForPartyDialog("Aerie")
!Global("AerieRomanceActive","GLOBAL",2)~ THEN EXTERN ~AERIE25J~ 7
  IF ~IsValidForPartyDialog("Jaheira")
!Global("JaheiraRomanceActive","GLOBAL",2)~ THEN EXTERN ~JAHEI25J~ 7
  IF ~IsValidForPartyDialog("Imoen2")~ THEN EXTERN ~IMOEN25J~ 15
  IF ~IsValidForPartyDialog("Sarevok")
!Alignment("Sarevok",MASK_EVIL)~ THEN EXTERN ~SAREV25J~ 2
  IF ~IsValidForPartyDialog("Sarevok")
Alignment("Sarevok",MASK_EVIL)~ THEN EXTERN ~SAREV25J~ 3
  IF ~IsValidForPartyDialog("Minsc")~ THEN EXTERN ~MINSC25J~ 0
  IF ~IsValidForPartyDialog("Nalia")~ THEN EXTERN ~NALIA25J~ 1
  IF ~IsValidForPartyDialog("HaerDalis")~ THEN EXTERN ~HAERD25J~ 1
  IF ~IsValidForPartyDialog("Jan")~ THEN EXTERN ~JAN25J~ 3
  IF ~IsValidForPartyDialog("Cernd")~ THEN EXTERN ~CERND25J~ 0
END

IF ~~ THEN BEGIN 2 // from:
  SAY #67931 /* ~You aren't much of a gentleman! You could have told us this without disclosing your relationship with the Sister.~ */
  IF ~IsValidForPartyDialog("Keldorn")~ THEN EXTERN ~KORGA25J~ 1
  IF ~!IsValidForPartyDialog("Keldorn")~ THEN EXTERN ~SARBAR01~ 9
END

IF ~~ THEN BEGIN 3 // from:
  SAY #70434 /* ~Such honor, <CHARNAME>—even death cannot break the vow of this noble knight! Perhaps someday we ourselves will be as worthy as he!~ */
  IF ~~ THEN EXTERN ~FSSPIR2~ 2
  IF ~IsValidForPartyDialog("Imoen2")~ THEN EXTERN ~IMOEN25J~ 24
  IF ~IsValidForPartyDialog("Viconia")~ THEN EXTERN ~VICON25J~ 22
  IF ~IsValidForPartyDialog("Jaheira")~ THEN EXTERN ~JAHEI25J~ 25
END

IF ~~ THEN BEGIN 4 // from:
  SAY #70489 /* ~Even bound by an oath, I do not trust such a creature, <CHARNAME>. He will turn on all of us sooner or later, mark my word.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #70523 /* ~Unpleasant as the task might be, my friend, the solution seems simple enough. Can you not merely enter the dungeon and begin the task of clearing its many horrors?~ */
  IF ~~ THEN EXTERN ~GORODR1~ 12
END

IF ~~ THEN BEGIN 6 // from:
  SAY #70533 /* ~I always look for the best in people, but this is too much. You *knew* what we would face. You tricked us, you of all people!~ */
  IF ~~ THEN EXTERN ~GORODR1~ 35
END

IF ~~ THEN BEGIN 7 // from:
  SAY #71389 /* ~You cretins must apologize for your rudeness, or we shall be forced to defend the honor of this virtuous young maid with all our might!~ */
  IF ~!IsValidForPartyDialogue("Korgan")~ THEN EXTERN ~SARBUL06~ 3
  IF ~IsValidForPartyDialogue("Korgan")~ THEN EXTERN ~KORGA25J~ 11
END

IF ~~ THEN BEGIN 8 // from:
  SAY #71446 /* ~For the sake of what is good and right, your evil must be ended here and now, <CHARNAME>!~ */
  IF ~True()~ THEN DO ~LeaveParty()
Enemy()~ EXIT
  IF ~IsValidForPartyDialogue("Korgan")~ THEN DO ~LeaveParty()
Enemy()~ EXTERN ~KORGA25J~ 12
  IF ~IsValidForPartyDialogue("Viconia")~ THEN DO ~LeaveParty()
Enemy()~ EXTERN ~VICON25J~ 32
  IF ~IsValidForPartyDialogue("Edwin")~ THEN DO ~LeaveParty()
Enemy()~ EXTERN ~EDWIN25J~ 9
  IF ~IsValidForPartyDialogue("Keldorn")~ THEN DO ~LeaveParty()
Enemy()~ EXTERN ~KELDO25J~ 12
END

IF ~~ THEN BEGIN 9 // from:
  SAY #71635 /* ~Pretty words, though the only one who needs to be assured of my purity is myself. And perhaps Arvoreen, of course.~ */
  IF ~~ THEN EXTERN ~SARVOLO~ 9
END

IF ~~ THEN BEGIN 10 // from:
  SAY #74026 /* ~This low villain deserves nothing but contempt... as do you, <CHARNAME>, if you listen to his words!~ */
  IF ~~ THEN REPLY #74027 /* ~Calm down, Mazzy. You're judging me for things I haven't even done yet.~ */ GOTO 11
  IF ~~ THEN REPLY #74028 /* ~I'm sick of you butting in, you self-righteous bleeding heart!~ */ GOTO 12
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #74029 /* ~Yes, I suppose you are right. Very well, <CHARNAME>... I shall reserved judgment in this matter for now.~ */
  IF ~~ THEN EXTERN ~SARKIS01~ 34
END

IF ~~ THEN BEGIN 12 // from: 10.1
  SAY #74030 /* ~Your cruel tongue is a fine fit for your vile character, <CHARNAME>. I will stay with you no more!~ */
  IF ~!IsValidForPartyDialog("Keldorn")
~ THEN DO ~LeaveParty()
EscapeArea()~ EXTERN ~SARKIS01~ 34
  IF ~IsValidForPartyDialog("Keldorn")
~ THEN DO ~LeaveParty()
EscapeArea()~ EXTERN ~KELDO25J~ 17
END

IF ~  Global("OHD_homeagain","OH5400",1)
~ THEN BEGIN 13 // from:
  SAY #92238 /* ~That was an ill-considered venture, <CHARNAME>. Do not involve me in its like again.~ */
  IF ~~ THEN DO ~SetGlobal("OHD_homeagain","OH5400",2)
~ EXIT
  IF ~  IfValidForPartyDialogue("jan")
~ THEN EXTERN ~JAN25J~ 22
  IF ~  IfValidForPartyDialogue("valygar")
~ THEN EXTERN ~VALYG25J~ 27
  IF ~  IfValidForPartyDialogue("nalia")
~ THEN EXTERN ~NALIA25J~ 14
END
