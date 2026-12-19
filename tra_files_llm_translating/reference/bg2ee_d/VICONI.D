// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : VICONI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~VICONI~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #8229 /* ~Shar! My deliverance is in your hands. ...Wait! I recognize you! <PRO_CHARNAME>! It is I! Viconia DeVir! You must remember! My life depends on it!~ [VICONI01] */
  IF ~~ THEN GOTO 10
END

IF ~Global("ViconiaFree","AR1000",1)
NumDead("vicg",0)
NumDead("victowna",0)
~ THEN BEGIN 1 // from:
  SAY #8230 /* ~Praise the goddess! My thanks for your timely intervention!~ [VICONIB1] */
  IF ~~ THEN EXTERN ~VICG1~ 5
END

IF ~~ THEN BEGIN 2 // from: 14.0
  SAY #8233 /* ~It would be both a privilege and an honor to join you, <CHARNAME>. What say you to my proposal?~ */
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("Minsc")~ THEN REPLY #8234 /* ~Certainly. I trust you'll be a worthy addition to our cause.~ */ GOTO 4
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("Minsc")~ THEN REPLY #8235 /* ~Not at the moment, Viconia. Perhaps later.~ */ GOTO 15
  IF ~IsValidForPartyDialog("Keldorn")~ THEN EXTERN ~KELDORJ~ 180
  IF ~!IsValidForPartyDialog("Keldorn")
IsValidForPartyDialog("Jaheira")~ THEN EXTERN ~JAHEIRAJ~ 431
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Jaheira")
IsValidForPartyDialog("Aerie")~ THEN EXTERN ~AERIEJ~ 114
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Aerie")
IsValidForPartyDialog("Anomen")~ THEN EXTERN ~ANOMENJ~ 249
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Anomen")
IsValidForPartyDialog("Minsc")~ THEN EXTERN ~MINSCJ~ 147
END

IF ~~ THEN BEGIN 3 // from: 15.0
  SAY #8236 /* ~Most of this city is brimming with artless rabble who'd murder a drow as soon as draw breath... or worse. Look for me amongst the dead.~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaMove","GLOBAL",1)
EscapeAreaMove("AR0800",496,1090,14)
~ SOLVED_JOURNAL #6558 /* ~Viconia rescued from the fanatics

I saved Viconia from a group of fired-up fanatics who had apparently discovered her in the city and were about to burn her at the stake. She told me that I will be able to find her in the Graveyard District if I have need of her later.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0 25.0
  SAY #8238 /* ~Khaless ussa, intrepid one, a spirited campaign and the pitiless slaughter of our foes await! Shar tlu malla!~ */
  IF ~  Global("ViconiaMatch","GLOBAL",1)
Global("toldViconiaImoen","LOCALS",0)
GlobalLT("chapter","GLOBAL",4)~ THEN REPLY #42195 /* ~One thing, though, Viconia... you should probably know that Imoen is being held hostage by the Cowled Wizards, and that I intend to rescue her.~ */ DO ~RealSetGlobalTimer("ViconiaRomance","GLOBAL",ONE_DAY)
SetGlobal("LoveTalk","LOCALS",1)
SetGlobal("ViconiaRomanceActive","GLOBAL",1)~ GOTO 18
  IF ~  Global("ViconiaMatch","GLOBAL",1)
GlobalLT("chapter","GLOBAL",4)~ THEN REPLY #58670 /* ~I intend to hunt a powerful wizard by the name of Irenicus. It will be good to have you by my side.~ */ DO ~RealSetGlobalTimer("ViconiaRomance","GLOBAL",ONE_DAY)
SetGlobal("LoveTalk","LOCALS",1)
SetGlobal("ViconiaRomanceActive","GLOBAL",1)~ GOTO 27
  IF ~  Global("ViconiaMatch","GLOBAL",1)
~ THEN REPLY #42196 /* ~All right, let's go.~ */ DO ~RealSetGlobalTimer("ViconiaRomance","GLOBAL",ONE_DAY)
SetGlobal("LoveTalk","LOCALS",1)
SetGlobal("ViconiaRomanceActive","GLOBAL",1)
JoinParty()~ EXIT
  IF ~  Global("ViconiaMatch","GLOBAL",0)
Global("toldViconiaImoen","LOCALS",0)
GlobalLT("chapter","GLOBAL",4)
~ THEN REPLY #42195 /* ~One thing, though, Viconia... you should probably know that Imoen is being held hostage by the Cowled Wizards, and that I intend to rescue her.~ */ GOTO 18
  IF ~  Global("ViconiaMatch","GLOBAL",0)
GlobalLT("chapter","GLOBAL",4)
~ THEN REPLY #58670 /* ~I intend to hunt a powerful wizard by the name of Irenicus. It will be good to have you by my side.~ */ GOTO 27
  IF ~  Global("ViconiaMatch","GLOBAL",0)
~ THEN REPLY #42196 /* ~All right, let's go.~ */ DO ~JoinParty()
~ EXIT
END

IF ~Global("ViconiaMove","GLOBAL",1)
~ THEN BEGIN 5 // from:
  SAY #8239 /* ~Vendui'! Have you changed your mind? I would like the opportunity to expend my debt to you... and I am sure you will find a use for my mighty order of magics.~ [VICONIB2] */
  IF ~~ THEN REPLY #8243 /* ~No, I haven't changed my mind.~ */ GOTO 7
  IF ~  Global("ViconiaMatch","GLOBAL",1)
~ THEN REPLY #8246 /* ~Yes, I have, Viconia. Welcome.~ */ DO ~SetGlobalTimer("ViconiaRomance","GLOBAL",ONE_DAY)
SetGlobal("LoveTalk","LOCALS",1)
SetGlobal("ViconiaRomanceActive","GLOBAL",1)~ GOTO 6
  IF ~  Global("ViconiaMatch","GLOBAL",0)
~ THEN REPLY #8246 /* ~Yes, I have, Viconia. Welcome.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.1 5.2
  SAY #8247 /* ~A judicious decision, wayfarers. Together we shall conquer your enemies without hesitation or mercy!~ */
  IF ~Global("toldViconiaImoen","LOCALS",0)
GlobalLT("chapter","GLOBAL",4)~ THEN REPLY #42202 /* ~One thing, though, Viconia... you should probably know that Imoen is being held hostage by the Cowled Wizards, and that I intend to rescue her.~ */ GOTO 18
  IF ~GlobalLT("chapter","GLOBAL",4)~ THEN REPLY #58668 /* ~I certainly hope so. I am hunting an incredibly powerful wizard named Irenicus, and nothing will keep me from him!~ */ GOTO 27
  IF ~~ THEN REPLY #42203 /* ~All right, let's go.~ */ DO ~JoinParty()~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.0
  SAY #8248 /* ~Your decision reeks of ill-considered bias. When your reckoning returns, I suggest you do as well.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #29409 /* ~You rivvin are mad! I have done nothing to any of you! I seek only to make my way without molestation! Why have you done this?! Why?!~ [VICONIA7] */
  IF ~~ THEN EXTERN ~VICG2~ 1
END

IF ~~ THEN BEGIN 9 // from:
  SAY #29414 /* ~No! Nau! Oloth plynn d'jal!~ [VICONIA8] */
  IF ~~ THEN EXTERN ~VICG1~ 4
END

IF ~~ THEN BEGIN 10 // from: 0.0
  SAY #29424 /* ~Please, <CHARNAME>, I beg of you! Save me from these madmen!~ */
  IF ~~ THEN EXIT
  IF ~Global("OH_viconia","GLOBAL",0)
IfValidForPartyDialogue("rasaad")
~ THEN DO ~SetGlobal("OH_viconia","GLOBAL",1)~ EXTERN ~RASAADJ~ 790
  IF ~Global("OH_viconia","GLOBAL",0)
IfValidForPartyDialogue("dorn")
~ THEN DO ~SetGlobal("OH_viconia","GLOBAL",1)~ EXTERN ~DORNJ~ 841
  IF ~Global("OH_viconia","GLOBAL",0)
IfValidForPartyDialogue("neera")
~ THEN DO ~SetGlobal("OH_viconia","GLOBAL",1)~ EXTERN ~NEERAJ~ 136
END

IF ~~ THEN BEGIN 11 // from:
  SAY #29435 /* ~NOOOOOOOOOO!~ [VICONIA9] */
  IF ~!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Keldorn")~ THEN DO ~SetGlobal("ViconiaDeath","AR1000",1)
~ EXIT
  IF ~IsValidForPartyDialog("Jaheira")~ THEN DO ~SetGlobal("ViconiaDeath","AR1000",1)
~ EXTERN ~JAHEIRAJ~ 430
  IF ~!IsValidForPartyDialog("Jaheira")
IsValidForPartyDialog("Minsc")~ THEN DO ~SetGlobal("ViconiaDeath","AR1000",1)
~ EXTERN ~MINSCJ~ 146
  IF ~!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Minsc")
IsValidForPartyDialog("Aerie")~ THEN DO ~SetGlobal("ViconiaDeath","AR1000",1)
~ EXTERN ~AERIEJ~ 113
  IF ~!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Aerie")
IsValidForPartyDialog("Keldorn")~ THEN DO ~SetGlobal("ViconiaDeath","AR1000",1)
~ EXTERN ~KELDORJ~ 179
END

IF ~Global("ViconiaFree","AR1000",2)
NumDeadGT("Vicg",2)
~ THEN BEGIN 12 // from:
  SAY #29436 /* ~I owe you my life, abbil... you have saved me once again. I did nothing to provoke their attack, I tell you! I was passing through the city when the man guessed my identity under my hood.~ [VICONIB3] */
  IF ~~ THEN DO ~SetGlobal("ViconiaFree","AR1000",3)
~ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #29437 /* ~I was surprised and he called out to others, revealing me. I suppose they assumed I was here to spy on them... fools! They are so quick to fear, these rivvin!~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #29438 /* ~But, come... we must be on our way soon if we are to avoid drawing another crowd. I distrust these barbaric people too much to hang about.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 15 // from: 2.1 25.1
  SAY #29440 /* ~As you wish. I will be here a while yet. If you change your mind, <CHARNAME>, I may be found amidst the artful monuments in the Graveyard District.~ */
  IF ~~ THEN GOTO 3
END

IF ~Global("ViconiaFree","AR1000",0)
~ THEN BEGIN 16 // from:
  SAY #29453 /* ~Please, I beg of you, free me! I have done nothing to deserve this treatment. Please!~ [VICONIB4] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 17 // from:
  SAY #29480 /* ~<CHARNAME>... you... you abandon me?! I have done nothing to warrant this! Og'elend! Traitor! Iblith! Oloth plynn dos!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 18 // from: 4.0 4.3 6.0
  SAY #42197 /* ~I remember the insipidly cheerful girl you mention. You would risk such danger to recover her annoying presence? Why would you bother, <CHARNAME>?~ */
  IF ~~ THEN REPLY #42198 /* ~I would no more abandon her to the Cowled Wizards than leave you to those fanatics, that's why.~ */ DO ~SetGlobal("toldViconiaImoen","LOCALS",1)~ GOTO 19
  IF ~~ THEN REPLY #42199 /* ~I'm not about to explain it to you, Viconia.~ */ DO ~SetGlobal("toldViconiaImoen","LOCALS",1)~ GOTO 20
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #42200 /* ~It seems that my own circumstance leaves me little choice. Very well, <CHARNAME>, let us rescue the girl if it means so much to your misguided senses.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 20 // from: 18.1
  SAY #42201 /* ~It would not be adequate regardless. I suspect magical torture would make her much easier to tolerate, but I am sure you will do as you wish. So be it.~ */
  IF ~~ THEN DO ~JoinParty()~ EXIT
END

IF ~~ THEN BEGIN 21 // from:
  SAY #50583 /* ~And what is your place? To stand at the fore and fling accusations? I have survived more self-righteous rivvin than you and done far less harm!~ */
  IF ~~ THEN EXTERN ~KELDORJ~ 181
END

IF ~~ THEN BEGIN 22 // from:
  SAY #50584 /* ~Do you claim to be an avariel, girl? Where are your wings, then? Or did they find you as pathetic and stammering as I do and fled you gladly?~ */
  IF ~~ THEN EXTERN ~AERIEJ~ 115
END

IF ~~ THEN BEGIN 23 // from:
  SAY #50585 /* ~Hah! I have nothing against you, wingless one, but from your quivering, I have no doubt you would make a poor companion. Why do you keep her, <CHARNAME>? Pity?~ */
  IF ~!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("Minsc")~ THEN GOTO 25
  IF ~IsValidForPartyDialog("Anomen")~ THEN EXTERN ~ANOMENJ~ 249
  IF ~!IsValidForPartyDialog("Anomen")
IsValidForPartyDialog("Minsc")~ THEN EXTERN ~MINSCJ~ 147
END

IF ~~ THEN BEGIN 24 // from:
  SAY #50586 /* ~I can survive, addled one. I was taken by surprise today, but I have been among rivvin secretly for quite some time. But neither do I object to traveling with you.~ */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 23.0 24.0
  SAY #50587 /* ~The decision, ultimately, is <CHARNAME>'s. Have a backbone, <CHARNAME>... take me with you and I will fight by your side! Together we shall vanquish all!~ */
  IF ~~ THEN REPLY #50588 /* ~Certainly. I trust you'll be a worthy addition to our cause.~ */ GOTO 4
  IF ~~ THEN REPLY #50589 /* ~Not at the moment, Viconia. Perhaps later.~ */ GOTO 15
  IF ~~ THEN REPLY #50591 /* ~Never! I saved you, Viconia, but now you are on your own. Go... I do not wish to see you again.~ */ GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.2
  SAY #50592 /* ~So be it, jaluk. You are as weak as I recall. Should we meet again, perhaps you will be strong enough to allow me to return the favor. Aluve', <CHARNAME>.~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 27 // from: 4.1 4.4 6.1
  SAY #58669 /* ~Good. I have little to do, and your hunt for this mage shall prove a useful distraction. My power is yours, <CHARNAME>, for as long as you desire.~ */
  IF ~~ THEN DO ~JoinParty()~ EXIT
END
