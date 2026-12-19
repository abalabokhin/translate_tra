// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HGWRA01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HGWRA01~

IF ~Global("WraithPunish","GLOBAL",0)~ THEN BEGIN 0 // from:
  SAY #65792 /* ~Halt. Go no further. I wish to speak with you, my old ward.~ [HGWRA101] */
  IF ~~ THEN REPLY #65793 /* ~Gorion?!~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #65818 /* ~Yes. Gorion. Have you forgotten all that I had taught you, brought you up to be? Have you forgotten me?~ [HGWRA102] */
  IF ~~ THEN REPLY #65821 /* ~What do you mean? What have I done?~ */ GOTO 2
  IF ~~ THEN REPLY #65822 /* ~I have not forgotten you at all!~ */ GOTO 2
  IF ~~ THEN REPLY #65823 /* ~You mean nothing to me, old man! Begone!~ */ GOTO 4
  IF ~~ THEN REPLY #65825 /* ~How can you be here? I don't believe this at all!~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1
  SAY #65828 /* ~I tried to save you from your destiny, <CHARNAME>. I tried to turn you into a force for good. And what have you done? Carved a path of blood and murder wherever you go!~ [HGWRA103] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #65830 /* ~You are a disappointment. You were supposed to be so much more, <CHARNAME>. You were supposed to be something greater, and yet in the end, you murdered even me!~ */
  IF ~~ THEN REPLY #65832 /* ~Why are you saying these things?! I never murdered you!~ */ GOTO 6
  IF ~~ THEN REPLY #65834 /* ~Sarevok murdered you, not I!~ */ GOTO 6
  IF ~~ THEN REPLY #65835 /* ~I've done what I can to survive, without your help.~ */ GOTO 7
  IF ~CheckStatGT(Player1,11,WIS)~ THEN REPLY #65837 /* ~Gorion would never say these things. You are not he!~ */ GOTO 8
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #65839 /* ~I would expect as much from the one who has made all my sacrifices worthless. You are a disappointment, <CHARNAME>. You destroy everything you touch and even murdered me.~ [HGWRA104] */
  IF ~~ THEN REPLY #65841 /* ~Sarevok murdered you, not I.~ */ GOTO 6
  IF ~~ THEN REPLY #65842 /* ~I've survived... that's all. And without your help, old man.~ */ GOTO 7
  IF ~~ THEN REPLY #65843 /* ~I don't care what you think. Go back to being dead.~ */ GOTO 8
  IF ~CheckStatGT(Player1,11,WIS)~ THEN REPLY #65844 /* ~Gorion would never say these things. You are not he!~ */ GOTO 8
END

IF ~~ THEN BEGIN 5 // from: 1.3
  SAY #65848 /* ~You murdered me, and now you are impudent enough to try and avoid your punishment?! No, <CHARNAME>! Justice shall be done!~ [HGWRA105] */
  IF ~~ THEN DO ~SetGlobal("WraithPunish","GLOBAL",1)
StartCutSceneMode()
StartCutScene("cut218b")
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 3.0 3.1 4.0
  SAY #65857 /* ~A lie! You do not see the truth, and you shall be made to!~ */
  IF ~~ THEN DO ~SetGlobal("WraithPunish","GLOBAL",1)
StartCutSceneMode()
StartCutScene("cut218b")
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 3.2 4.1
  SAY #65858 /* ~Yes, you survive... at the cost of everything you were meant to be. I am dead for all the sacrifices I made for you, and you *will* be made to see the truth of it!~ */
  IF ~~ THEN DO ~SetGlobal("WraithPunish","GLOBAL",1)
StartCutSceneMode()
StartCutScene("cut218b")
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 3.3 4.2 4.3
  SAY #65862 /* ~You dare to presume too much! You ignore the truth, and you *will* be made to acknowledge it!~ */
  IF ~~ THEN DO ~SetGlobal("WraithPunish","GLOBAL",1)
StartCutSceneMode()
StartCutScene("cut218b")
~ EXIT
END

IF ~Global("WraithPunish","GLOBAL",1)~ THEN BEGIN 9 // from:
  SAY #65867 /* ~I saved you, <CHARNAME>. I hid you from those who would hunt you. I taught you and enabled you to become what you are. I *died* for you.~ [HGWRA106] */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #65869 /* ~And you have failed me and everything I hoped you would be. That is why I am murdered by you.~ */
  IF ~IsValidForPartyDialog("Sarevok")~ THEN GOTO 11
  IF ~!IsValidForPartyDialog("Sarevok")
IsValidForPartyDialog("Imoen2")~ THEN GOTO 12
  IF ~!IsValidForPartyDialog("Sarevok")
!IsValidForPartyDialog("Imoen2")~ THEN GOTO 13
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #65870 /* ~You think this animal, Sarevok, is responsible for my death? I expect no better from him. He is a slave to ambition, and yet you resurrect him and hail him as comrade.~ */
  IF ~~ THEN EXTERN ~SAREV25J~ 0
END

IF ~~ THEN BEGIN 12 // from: 10.1
  SAY #65873 /* ~And Imoen... my second hope. You have turned her into a conspirator to your own failure. All her potential... lost. How both of you disgust me so.~ */
  IF ~~ THEN EXTERN ~IMOEN25J~ 10
END

IF ~~ THEN BEGIN 13 // from: 10.2
  SAY #65880 /* ~Where have you come to, my ward? What have you done? So many bodies left in your wake, so much pain and destruction that you have caused. Why? Why?!~ */
  IF ~~ THEN REPLY #65884 /* ~But I have done much good as well!~ */ GOTO 14
  IF ~~ THEN REPLY #65885 /* ~I seek power, and I have it. I do not need to explain myself.~ */ GOTO 14
  IF ~~ THEN REPLY #65886 /* ~I have killed only when necessary, to defend myself or others.~ */ GOTO 14
  IF ~~ THEN REPLY #65887 /* ~I refuse to be judged by you, Gorion!~ */ GOTO 16
  IF ~CheckStatGT(Player1,16,WIS)~ THEN REPLY #65890 /* ~No! Gorion would never say this! Never!~ */ GOTO 17
END

IF ~~ THEN BEGIN 14 // from: 13.0 13.1 13.2
  SAY #65891 /* ~Then you know nothing of yourself! You have learned nothing! You grow ever closer to being a slave of your blood... you will murder all that you love and die a monster!~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #65892 /* ~I will not allow it!~ */
  IF ~~ THEN DO ~SetGlobal("WraithPunish","GLOBAL",2)
StartCutSceneMode()
StartCutScene("cut218c")
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 13.3
  SAY #65893 /* ~No? You *will* be judged, <CHARNAME>. You have learned nothing of yourself. You will murder all that you love, and you will die a monstrous slave to your blood... and I will not allow it!~ */
  IF ~~ THEN DO ~SetGlobal("WraithPunish","GLOBAL",2)
StartCutSceneMode()
StartCutScene("cut218c")
~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 13.4
  SAY #65894 /* ~You have learned nothing! You know nothing of me, or of what I tried to do! You will murder all that you love and die a monstrous slave to your blood! I will not allow it!~ */
  IF ~~ THEN DO ~SetGlobal("WraithPunish","GLOBAL",2)
StartCutSceneMode()
StartCutScene("cut218d")
~ EXIT
END

IF ~Global("WraithPunish","GLOBAL",2)~ THEN BEGIN 18 // from:
  SAY #65896 /* ~How many more must come to grief before you see I am correct? How many must die? What of your many former companions? How many are dead now... because of you?~ [HGWRA107] */
  IF ~True()~ THEN GOTO 25
  IF ~Global("AerieRomanceActive","GLOBAL",2)
IsValidForPartyDialogue("Aerie")~ THEN GOTO 19
  IF ~Global("JaheiraRomanceActive","GLOBAL",2)
IsValidForPartyDialogue("Jaheira")~ THEN GOTO 20
  IF ~Global("ViconiaRomanceActive","GLOBAL",2)
IsValidForPartyDialogue("Viconia")~ THEN GOTO 21
  IF ~Global("AnomenRomanceActive","GLOBAL",2)
IsValidForPartyDialogue("Anomen")~ THEN GOTO 22
  IF ~Global("ValygarRomanceActive","GLOBAL",2)
IsValidForPartyDialogue("Valygar")~ THEN GOTO 23
  IF ~  Global("RasaadRomanceActive","GLOBAL",2)
IfValidForPartyDialogue("Rasaad")
~ THEN DO ~SetGlobal("OHR_wraith","GLOBAL",1)
~ GOTO 29
  IF ~  Global("DornRomanceActive","GLOBAL",2)
IfValidForPartyDialogue("Dorn")
~ THEN DO ~SetGlobal("OHD_wraith","GLOBAL",1)
~ GOTO 30
  IF ~  Global("HexxatRomanceActive","GLOBAL",2)
IfValidForPartyDialogue("Hexxat")
~ THEN DO ~SetGlobal("OHH_wraith","GLOBAL",1)
~ GOTO 31
  IF ~  Global("NeeraRomanceActive","GLOBAL",2)
IfValidForPartyDialogue("Neera")
~ THEN DO ~SetGlobal("OHN_wraith","GLOBAL",1)
~ GOTO 32
END

IF ~~ THEN BEGIN 19 // from: 18.1
  SAY #65905 /* ~What of the inevitable pain you must give to the one you love? The elven girl you name "Aerie."~ [HGWRA108] */
  IF ~~ THEN DO ~SetGlobal("LovedOne","GLOBAL",1)~ EXTERN ~AERIE25J~ 0
END

IF ~~ THEN BEGIN 20 // from: 18.2
  SAY #65907 /* ~What of the inevitable pain you must give to the one you love? My old comrade, Jaheira.~ [HGWRA108] */
  IF ~~ THEN DO ~SetGlobal("LovedOne","GLOBAL",2)~ EXTERN ~JAHEI25J~ 0
END

IF ~~ THEN BEGIN 21 // from: 18.3
  SAY #65908 /* ~What of the inevitable pain you must give to the one you love? The drow woman you name "Viconia."~ [HGWRA108] */
  IF ~~ THEN DO ~SetGlobal("LovedOne","GLOBAL",3)~ EXTERN ~VICON25J~ 0
END

IF ~~ THEN BEGIN 22 // from: 18.4
  SAY #65909 /* ~What of the inevitable pain you must give to the one you love? The man you call "Anomen."~ [HGWRA108] */
  IF ~~ THEN DO ~SetGlobal("LovedOne","GLOBAL",4)~ EXTERN ~ANOME25J~ 0
END

IF ~~ THEN BEGIN 23 // from: 18.5
  SAY #65910 /* ~What of the inevitable pain you must give to the one you love? The ranger you name "Valygar."~ [HGWRA108] */
  IF ~~ THEN DO ~SetGlobal("LovedOne","GLOBAL",5)~ EXTERN ~VALYG25J~ 0
END

IF ~~ THEN BEGIN 24 // from:
  SAY #65914 /* ~You know nothing of what you speak. You belong with my failed ward, however, you who are a murderer as much as <PRO_HESHE>.~ */
  IF ~Global("LovedOne","GLOBAL",1)
~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("cut218f1")
~ EXIT
  IF ~Global("LovedOne","GLOBAL",2)
~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("cut218f2")
~ EXIT
  IF ~Global("LovedOne","GLOBAL",3)
~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("cut218f3")
~ EXIT
  IF ~Global("LovedOne","GLOBAL",4)
~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("cut218f4")
~ EXIT
  IF ~  Global("OHR_wraith","GLOBAL",1)
~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("OHRWRA01")
~ EXIT
  IF ~  Global("OHD_wraith","GLOBAL",1)
~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("OHDWRA01")
~ EXIT
  IF ~  Global("OHH_wraith","GLOBAL",1)
~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("OHHWRA01")
~ EXIT
  IF ~  Global("OHN_wraith","GLOBAL",1)
~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("OHNWRA01")
~ EXIT
END

IF ~~ THEN BEGIN 25 // from: 18.0
  SAY #65926 /* ~I will not allow you to be the one who causes the prophecy to become true! I won't allow it, <CHARNAME>! I will see you dead first!~ [HGWRA109] */
  IF ~~ THEN DO ~SetGlobal("WraithPunish","GLOBAL",3)
StartCutSceneMode()
StartCutScene("cut218e")
~ EXIT
END

IF ~Global("WraithPunish","GLOBAL",3)~ THEN BEGIN 26 // from:
  SAY #66033 /* ~You will not be the one who causes the prophecy to come true, my ward! Bow before me and renounce your life!~ [HGWRA110] */
  IF ~~ THEN REPLY #66034 /* ~This is pointless! I never cared for you and never will, old man!~ */ GOTO 27
  IF ~CheckStatLT(Player1,15,WIS)~ THEN REPLY #66035 /* ~No! I refuse to believe that Gorion would cause this much pain!~ */ GOTO 27
  IF ~CheckStatGT(Player1,14,WIS)~ THEN REPLY #66036 /* ~No! You are in my head; I can feel it! This is a lie!~ */ GOTO 28
END

IF ~~ THEN BEGIN 27 // from: 26.0 26.1
  SAY #66038 /* ~You... you resist me?! Oh, very cunning! Hehehehe... It shall be a pleasure to feast upon your god-child soul!~ [HGWRA111] */
  IF ~~ THEN DO ~AddXP2DA("Plot11C")
StartCutSceneMode()
StartCutScene("cut218g")
~ EXIT
END

IF ~~ THEN BEGIN 28 // from: 26.2
  SAY #66039 /* ~Aaaah, your power is too much! Cunning, god-child! It shall be a pleasure to feast upon your soul!~ [HGWRA112] */
  IF ~~ THEN DO ~AddXP2DA("Plot11C")
StartCutSceneMode()
StartCutScene("cut218g")
~ EXIT
END

IF ~~ THEN BEGIN 29 // from: 18.6
  SAY #99028 /* ~What of the inevitable pain you must give to the one you love? Consider the monk you travel with, Rasaad.~ [HGWRA108] */
  IF ~~ THEN EXTERN ~RASAA25J~ 87
END

IF ~~ THEN BEGIN 30 // from: 18.7
  SAY #99049 /* ~What of the inevitable pain you must give to the one you love? Consider the blackguard you travel with, Dorn.~ [HGWRA108] */
  IF ~~ THEN EXTERN ~DORN25J~ 61
END

IF ~~ THEN BEGIN 31 // from: 18.8
  SAY #99005 /* ~What of the inevitable pain you must give to the one you love? Consider the vampiress you travel with, Hexxat.~ [HGWRA108] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 34
END

IF ~~ THEN BEGIN 32 // from: 18.9
  SAY #98995 /* ~What of the inevitable pain you must give to the one you love? Consider the wild mage you travel with, Neera.~ [HGWRA108] */
  IF ~~ THEN EXTERN ~NEERA25J~ 116
END

IF ~~ THEN BEGIN 33 // from:
  SAY #98996 /* ~No, I suppose you're not. You prefer causing pain, don't you? Is that not why you travel with my ward?~ */
  IF ~~ THEN EXTERN ~NEERA25J~ 117
END
