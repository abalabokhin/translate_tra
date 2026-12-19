// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SAREV25J.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SAREV25J~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from:
  SAY #65872 /* ~Beware, old man. You were in my way once. Do not tempt me a second time.~ */
  IF ~IsValidForPartyDialog("Imoen2")~ THEN EXTERN ~HGWRA01~ 12
  IF ~!IsValidForPartyDialog("Imoen2")~ THEN EXTERN ~HGWRA01~ 13
END

IF ~~ THEN BEGIN 1 // from:
  SAY #67756 /* ~By your sniveling manners, I would say Bhaal's blood runs very thin indeed in your veins. Bah—why do I even waste my breath tormenting this cowering cur?~ */
  IF ~~ THEN EXTERN ~SARBHA01~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #67914 /* ~I urge you not to accept the taint. There is too much folly in such power, as you yourself have taught me. Do not make the mistake... refuse it and live the life you wish.~ [SAREVO82] */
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
!Global("ViconiaRomanceActive","GLOBAL",2)~ THEN EXTERN ~VICON25J~ 8
  IF ~IsValidForPartyDialog("Aerie")
!Global("AerieRomanceActive","GLOBAL",2)~ THEN EXTERN ~AERIE25J~ 7
  IF ~IsValidForPartyDialog("Jaheira")
!Global("JaheiraRomanceActive","GLOBAL",2)~ THEN EXTERN ~JAHEI25J~ 7
  IF ~IsValidForPartyDialog("Imoen2")~ THEN EXTERN ~IMOEN25J~ 15
END

IF ~~ THEN BEGIN 3 // from:
  SAY #67916 /* ~Do not waver. Were I in your shoes, I would lunge at this opportunity... it is no less than what I died attempting. Take it... grab hold of what you deserve!~ [SAREVO83] */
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
END

IF ~~ THEN BEGIN 4 // from:
  SAY #68093 /* ~Yes! You have achieved what I could not in life! With luck, you will tear a streak of blood across the skies that the gods will not soon forget! How I wish I could join you!~ [SAREVO84] */
  IF ~True()~ THEN EXTERN ~FINSOL01~ 33
  IF ~IsValidForPartyDialog("Valygar")
Global("ValygarRomanceActive","GLOBAL",2)~ THEN EXTERN ~VALYG25J~ 11
  IF ~IsValidForPartyDialog("Anomen")
Global("AnomenRomanceActive","GLOBAL",2)~ THEN EXTERN ~ANOME25J~ 20
  IF ~IsValidForPartyDialog("Viconia")
Global("ViconiaRomanceActive","GLOBAL",2)~ THEN EXTERN ~VICON25J~ 18
  IF ~IsValidForPartyDialog("Aerie")
Global("AerieRomanceActive","GLOBAL",2)~ THEN EXTERN ~AERIE25J~ 20
  IF ~IsValidForPartyDialog("Jaheira")
Global("JaheiraRomanceActive","GLOBAL",2)~ THEN EXTERN ~JAHEI25J~ 18
  IF ~IsValidForPartyDialog("Imoen2")~ THEN EXTERN ~IMOEN25J~ 18
END

IF ~~ THEN BEGIN 5 // from:
  SAY #68094 /* ~Pfft. You turn down the very power I died seeking. And now what? Prance amongst the flowers, happy to be mortal? Bah... you'll pardon me if we part ways as soon as this is done.~ [SAREVO85] */
  IF ~True()~ THEN EXTERN ~FINSOL01~ 33
  IF ~IsValidForPartyDialog("Valygar")
Global("ValygarRomanceActive","GLOBAL",2)~ THEN EXTERN ~VALYG25J~ 12
  IF ~IsValidForPartyDialog("Anomen")
Global("AnomenRomanceActive","GLOBAL",2)~ THEN EXTERN ~ANOME25J~ 21
  IF ~IsValidForPartyDialog("Viconia")
Global("ViconiaRomanceActive","GLOBAL",2)~ THEN EXTERN ~VICON25J~ 19
  IF ~IsValidForPartyDialog("Aerie")
Global("AerieRomanceActive","GLOBAL",2)~ THEN EXTERN ~AERIE25J~ 21
  IF ~IsValidForPartyDialog("Jaheira")
Global("JaheiraRomanceActive","GLOBAL",2)~ THEN EXTERN ~JAHEI25J~ 19
  IF ~IsValidForPartyDialog("Imoen2")~ THEN EXTERN ~IMOEN25J~ 19
END

IF ~~ THEN BEGIN 6 // from:
  SAY #68095 /* ~I fear that the fate of our father will be yours now as well... but I am still grateful for all you have done for me. I wish you well.~ [SAREVO86] */
  IF ~True()~ THEN EXTERN ~FINSOL01~ 33
  IF ~IsValidForPartyDialog("Valygar")
Global("ValygarRomanceActive","GLOBAL",2)~ THEN EXTERN ~VALYG25J~ 11
  IF ~IsValidForPartyDialog("Anomen")
Global("AnomenRomanceActive","GLOBAL",2)~ THEN EXTERN ~ANOME25J~ 20
  IF ~IsValidForPartyDialog("Viconia")
Global("ViconiaRomanceActive","GLOBAL",2)~ THEN EXTERN ~VICON25J~ 18
  IF ~IsValidForPartyDialog("Aerie")
Global("AerieRomanceActive","GLOBAL",2)~ THEN EXTERN ~AERIE25J~ 20
  IF ~IsValidForPartyDialog("Jaheira")
Global("JaheiraRomanceActive","GLOBAL",2)~ THEN EXTERN ~JAHEI25J~ 18
  IF ~IsValidForPartyDialog("Imoen2")~ THEN EXTERN ~IMOEN25J~ 18
END

IF ~~ THEN BEGIN 7 // from:
  SAY #68096 /* ~So, the fate of our sire has finally come to its conclusion... and the tale has ended perhaps as it should. I look forward to future travels... with you, if you allow.~ [SAREVO87] */
  IF ~True()~ THEN EXTERN ~FINSOL01~ 33
  IF ~IsValidForPartyDialog("Valygar")
Global("ValygarRomanceActive","GLOBAL",2)~ THEN EXTERN ~VALYG25J~ 12
  IF ~IsValidForPartyDialog("Anomen")
Global("AnomenRomanceActive","GLOBAL",2)~ THEN EXTERN ~ANOME25J~ 21
  IF ~IsValidForPartyDialog("Viconia")
Global("ViconiaRomanceActive","GLOBAL",2)~ THEN EXTERN ~VICON25J~ 19
  IF ~IsValidForPartyDialog("Aerie")
Global("AerieRomanceActive","GLOBAL",2)~ THEN EXTERN ~AERIE25J~ 21
  IF ~IsValidForPartyDialog("Jaheira")
Global("JaheiraRomanceActive","GLOBAL",2)~ THEN EXTERN ~JAHEI25J~ 19
  IF ~IsValidForPartyDialog("Imoen2")~ THEN EXTERN ~IMOEN25J~ 19
END

IF ~~ THEN BEGIN 8 // from:
  SAY #70384 /* ~<CHARNAME>, I can tell just by looking at the defenses of that stronghold that a direct assault would be pointless.~ */
  IF ~~ THEN EXTERN ~AMBAR01~ 19
  IF ~IsValidForPartyDialog("Cernd")~ THEN EXTERN ~CERND25J~ 3
END

IF ~~ THEN BEGIN 9 // from:
  SAY #70393 /* ~A shame the manner of this man's death prevents us from restoring him to life—my interrogations could have brought us much information!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #70430 /* ~Shut your mouth, gnome! There's killing to be done, and your windbag words are distracting me!~ */
  IF ~~ THEN EXTERN ~JAN25J~ 14
END

IF ~~ THEN BEGIN 11 // from:
  SAY #70511 /* ~This is what comes of trusting those Helmite fools. I have little doubt this... "presence"... speaks the truth. What has it to lose?~ */
  IF ~True()~ THEN EXIT
  IF ~IsValidForPartyDialog("Imoen2")~ THEN EXTERN ~IMOEN25J~ 27
  IF ~IsValidForPartyDialog("Anomen")~ THEN EXTERN ~ANOME25J~ 27
END

IF ~~ THEN BEGIN 12 // from:
  SAY #70522 /* ~So enter the dungeon and do as you must. Kill. What is so difficult?~ */
  IF ~~ THEN EXTERN ~GORODR1~ 12
END

IF ~~ THEN BEGIN 13 // from:
  SAY #71638 /* ~It was a good enough tale when I was alive the first time, sycophantic fool.~ */
  IF ~~ THEN EXTERN ~SARVOLO~ 9
END

IF ~~ THEN BEGIN 14 // from:
  SAY #72394 /* ~So you tried to betray Saradush to its enemies and failed. Evil schemes to destroy a city are never as simple as they first seem, are they? I learned that hard lesson at Baldur's Gate.~ */
  IF ~~ THEN EXTERN ~SARKIS01~ 17
END

IF WEIGHT #1 /* Triggers after states #: 18 even though they appear after this state */
~  Global("OHR_sarevok25","GLOBAL",1)
!Dead("rasaad")
~ THEN BEGIN 15 // from:
  SAY #98900 /* ~Do you yield, monk?~ */
  IF ~~ THEN REPLY #98901 /* ~That's enough, Sarevok! End this now!~ */ DO ~FaceObject("rasaad")
~ GOTO 16
  IF ~  OR(2)
Global("RasaadRomanceActive","GLOBAL",2)
CheckStatGT(Player1,13,CHR)
~ THEN REPLY #98902 /* ~You better yield, Rasaad. This won't end well if you don't.~ */ DO ~FaceObject("rasaad")
~ EXTERN ~RASAA25J~ 239
  IF ~  !Global("RasaadRomanceActive","GLOBAL",2)
CheckStatLT(Player1,14,CHR)
~ THEN REPLY #98902 /* ~You better yield, Rasaad. This won't end well if you don't.~ */ DO ~FaceObject("rasaad")
~ EXTERN ~RASAA25J~ 240
  IF ~~ THEN REPLY #98903 /* ~Don't do it, Rasaad. Kill him or die trying!~ */ DO ~FaceObject("rasaad")
~ EXTERN ~RASAA25J~ 243
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #98904 /* ~It ends when he yields!~ */
  IF ~  OR(2)
Global("RasaadRomanceActive","GLOBAL",2)
CheckStatGT(Player1,13,CHR)
~ THEN REPLY #98905 /* ~You are beaten, Rasaad. Yield.~ */ EXTERN ~RASAA25J~ 239
  IF ~  !Global("RasaadRomanceActive","GLOBAL",2)
CheckStatLT(Player1,14,CHR)
~ THEN REPLY #98905 /* ~You are beaten, Rasaad. Yield.~ */ EXTERN ~RASAA25J~ 240
  IF ~~ THEN REPLY #98906 /* ~Do you understand nothing, Sarevok? Rasaad will never yield.~ */ EXTERN ~RASAA25J~ 240
  IF ~  CheckStatGT(Player1,13,CHR)
CheckStatGT(Player1,15,STR)
~ THEN REPLY #98907 /* ~I say it ends now.~ */ GOTO 19
END

IF ~~ THEN BEGIN 17 // from:
  SAY #98909 /* ~I see now why your brother remains unavenged.~ */
  IF ~~ THEN DO ~ActionOverride("rasaad",JoinParty())
SetGlobal("OHR_sarevok25","GLOBAL",4)
JoinParty()
~ EXIT
END

IF WEIGHT #0 ~  !Global("OHR_sarevok25","GLOBAL",0)
!Global("OHR_sarevok25","GLOBAL",4)
Dead("rasaad")
~ THEN BEGIN 18 // from:
  SAY #98911 /* ~Heh. I see now why the monk's brother has gone unavenged.~ */
  IF ~~ THEN DO ~SetGlobal("OHR_sarevok25","GLOBAL",4)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 19 // from: 16.3
  SAY #98917 /* ~Say the words, monk! Say you yield!~ */
  IF ~  OR(2)
Global("RasaadRomanceActive","GLOBAL",2)
CheckStatGT(Player1,13,CHR)
~ THEN REPLY #98918 /* ~Do it, Rasaad. I'll not see you die over this.~ */ EXTERN ~RASAA25J~ 239
  IF ~  !Global("RasaadRomanceActive","GLOBAL",2)
CheckStatLT(Player1,14,CHR)
~ THEN REPLY #98918 /* ~Do it, Rasaad. I'll not see you die over this.~ */ EXTERN ~RASAA25J~ 240
  IF ~  Global("SarevokOath","GLOBAL",0)
~ THEN REPLY #98919 /* ~Let him go, Sarevok—or you'll face my wrath!~ */ GOTO 21
  IF ~  Global("SarevokOath","GLOBAL",1)
~ THEN REPLY #98919 /* ~Let him go, Sarevok—or you'll face my wrath!~ */ GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.3
  SAY #98897 /* ~You ruin ALL my fun, <CHARNAME>.~ */
  IF ~~ THEN DO ~ActionOverride("rasaad",JoinParty())
SetGlobal("OHR_sarevok25","GLOBAL",4)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 21 // from: 19.2
  SAY #98921 /* ~It won't be the first time!~ */
  IF ~~ THEN DO ~ActionOverride("rasaad",JoinParty())
SetGlobal("OHR_sarevok25","GLOBAL",4)
Enemy()
ChangeAIScript("CFIGH20A",CLASS)
~ EXIT
END

IF ~~ THEN BEGIN 22 // from:
  SAY #92263 /* ~Yes, Dorn. Tell us what cutting down a man who shares your blood is like. I'm sure <CHARNAME> has never experienced such a turn of events.~ */
  IF ~~ THEN EXTERN ~DORN25J~ 127
END
