// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BRASAA25.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BRASAA25~

IF ~~ THEN BEGIN 0 // from:
  SAY #98886 /* ~Knowing this will cost me little sleep, Sarevok.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 146
END

IF ~~ THEN BEGIN 1 // from:
  SAY #98888 /* ~Your threats matter little to me.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 147
END

IF ~~ THEN BEGIN 2 // from:
  SAY #98892 /* ~You tread on dangerous ground.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 150
END

IF ~~ THEN BEGIN 3 // from:
  SAY #98899 /* ~So be it!~ */
  IF ~~ THEN DO ~ActionOverride("sarevok",LeaveParty())
ActionOverride("sarevok",ChangeAIScript("",DEFAULT))
ActionOverride("sarevok",SetDialogue("sarev25j"))
LeaveParty()
SetDialogue("rasaa25j")
ChangeAIScript("",DEFAULT)
~ EXIT
END

IF ~  See(Player1)
Class(Player1,MONK)
Kit(Player1,SUN_SOUL)
CombatCounter(0)
!Detect([ENEMY])
!AreaType(DUNGEON)
OR(2)
Global("OHR_sunsoulpc_banter","GLOBAL",0)
Global("OHR_sunsoulpc_banter","GLOBAL",1)
~ THEN BEGIN 4 // from:
  SAY #100010 /* ~The last few weeks and months have been difficult for me. I have even wondered if Selûne's light is entirely lost to me. ~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #100011 /* ~Standing by your side has shown me otherwise. Thank you. ~ */
  IF ~~ THEN REPLY #100012 /* ~Any time, my friend.~ */ DO ~SetGlobal("OHR_sunsoulpc_banter","GLOBAL",2)
~ EXIT
  IF ~~ THEN REPLY #100013 /* ~Glad I could help.~ */ DO ~SetGlobal("OHR_sunsoulpc_banter","GLOBAL",2)
~ EXIT
  IF ~~ THEN REPLY #100014 /* ~Thank YOU.~ */ DO ~SetGlobal("OHR_sunsoulpc_banter","GLOBAL",2)
~ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.2
  SAY #100015 /* ~You need never thank me, <CHARNAME>. You have done more for me than I can ever repay. Yet I will try.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #101899 /* ~It is a little chilly.~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 167
END

IF ~~ THEN BEGIN 8 // from:
  SAY #101901 /* ~I did?~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 168
END

IF ~~ THEN BEGIN 9 // from:
  SAY #101904 /* ~Of course, Anomen.~ */
  IF ~~ THEN EXTERN ~BANOME25~ 135
END

IF ~~ THEN BEGIN 10 // from:
  SAY #101908 /* ~I appreciate your support. But I will not, cannot rest until Alorgoth is dead.~ */
  IF ~~ THEN EXTERN ~BANOME25~ 138
END

IF ~~ THEN BEGIN 11 // from:
  SAY #101910 /* ~My brother is dead. The least I can do is avenge him.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #101918 /* ~They hold great meaning to me, but no magic.~ */
  IF ~~ THEN EXTERN ~BEDWIN25~ 38
END

IF ~~ THEN BEGIN 13 // from:
  SAY #101920 /* ~Have you tested this on anybody before?~ */
  IF ~~ THEN EXTERN ~BEDWIN25~ 39
END

IF ~~ THEN BEGIN 14 // from:
  SAY #101922 /* ~Forgive me, Edwin, but I believe I'll pass. Best of luck with your theory, though. It sounds very interesting.~ */
  IF ~~ THEN EXTERN ~BEDWIN25~ 40
END

IF ~~ THEN BEGIN 15 // from:
  SAY #101926 /* ~I am fairly sure my story is mine and mine alone. How could you have heard of it before?~ */
  IF ~~ THEN EXTERN ~BHAERD25~ 62
END

IF ~~ THEN BEGIN 16 // from:
  SAY #101928 /* ~I see. And how do these other stories end?~ */
  IF ~~ THEN EXTERN ~BHAERD25~ 63
END

IF ~~ THEN BEGIN 17 // from:
  SAY #101930 /* ~Which is?~ */
  IF ~~ THEN EXTERN ~BHAERD25~ 64
END

IF ~~ THEN BEGIN 18 // from:
  SAY #101933 /* ~Perhaps you are just biding your time, waiting for the right moment to strike.~ */
  IF ~~ THEN EXTERN ~BHEXXA25~ 1
END

IF ~~ THEN BEGIN 19 // from:
  SAY #101935 /* ~Courtesy is not something I'd expect from a vampire.~ */
  IF ~~ THEN EXTERN ~BHEXXA25~ 2
END

IF ~~ THEN BEGIN 20 // from:
  SAY #101938 /* ~About what, Imoen?~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 113
END

IF ~~ THEN BEGIN 21 // from:
  SAY #101940 /* ~Has it changed?~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 114
END

IF ~~ THEN BEGIN 22 // from:
  SAY #101942 /* ~I... yes?~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 115
END

IF ~~ THEN BEGIN 23 // from:
  SAY #101944 /* ~You would have me lie to you?~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 116
END

IF ~~ THEN BEGIN 24 // from:
  SAY #101946 /* ~Have I done something wrong?~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 117
END

IF ~~ THEN BEGIN 25 // from:
  SAY #101949 /* ~Crow's feet?~ */
  IF ~~ THEN EXTERN ~BJAHEI25~ 102
END

IF ~~ THEN BEGIN 26 // from:
  SAY #101951 /* ~Ah. Well, I have much to frown about.~ */
  IF ~~ THEN EXTERN ~BJAHEI25~ 103
END

IF ~~ THEN BEGIN 27 // from:
  SAY #101953 /* ~We all have.~ */
  IF ~~ THEN EXTERN ~BJAHEI25~ 104
END

IF ~  IfValidForPartyDialogue("Korgan")
IfValidForPartyDialogue("Rasaad")
CombatCounter(0)
See("Korgan")
!AreaType(DUNGEON)
Global("OHR_korgan25","GLOBAL",0)
~ THEN BEGIN 28 // from:
  SAY #101955 /* ~You are an intelligent man, Korgan. Why let your baser instincts rule? Is it not more sensible to rely on intellect rather than brawn?~ */
  IF ~~ THEN DO ~SetGlobal("OHR_korgan25","GLOBAL",1)
~ EXTERN ~BKORGA25~ 75
END

IF ~~ THEN BEGIN 29 // from:
  SAY #101957 /* ~Perhaps, but each blow is calculated, considered. Minimum exertion for maximum effect.~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 76
END

IF ~~ THEN BEGIN 30 // from:
  SAY #101959 /* ~It is a brutal weapon, I'll admit. But it could also be a useful tool, if you choose to make it so.~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 77
END

IF ~~ THEN BEGIN 31 // from:
  SAY #101961 /* ~As you wish.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 32 // from:
  SAY #101963 /* ~You mistake contemplation for melancholy. Do not be deceived. I am glad of our success.~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 69
END

IF ~~ THEN BEGIN 33 // from:
  SAY #101965 /* ~I appreciate that, Mazzy, truly. But there is nothing to worry about.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 34 // from:
  SAY #101967 /* ~After two people are joined in marriage, they are provided with mead for a month in order to... ah... grow comfortable with one another.~ */
  IF ~~ THEN EXTERN ~BMINSC25~ 59
END

IF ~~ THEN BEGIN 35 // from:
  SAY #101969 /* ~I have never been married, so I would not know.~ */
  IF ~  IfValidForPartyDialogue("jaheira")
~ THEN EXTERN ~BJAHEI25~ 117
  IF ~  !IfValidForPartyDialogue("jaheira")
~ THEN EXIT
END

IF ~~ THEN BEGIN 36 // from:
  SAY #101971 /* ~I shall take your word for it. Boo's answer involved both bees and birds. It was... confusing.~ */
  IF ~~ THEN EXIT
END

IF ~  IfValidForPartyDialogue("Nalia")
IfValidForPartyDialogue("Rasaad")
CombatCounter(0)
See("Nalia")
!AreaType(DUNGEON)
Global("OHR_nalia25","GLOBAL",0)
~ THEN BEGIN 37 // from:
  SAY #101972 /* ~You are always impeccably dressed, Nalia, yet I rarely see you shop for clothes.~ */
  IF ~~ THEN DO ~SetGlobal("OHR_nalia25","GLOBAL",1)
~ EXTERN ~BNALIA25~ 59
END

IF ~~ THEN BEGIN 38 // from:
  SAY #101974 /* ~You sew your own garments?~ */
  IF ~~ THEN EXTERN ~BNALIA25~ 60
END

IF ~~ THEN BEGIN 39 // from:
  SAY #101976 /* ~And a little magic, I presume?~ */
  IF ~~ THEN EXTERN ~BNALIA25~ 61
END

IF ~~ THEN BEGIN 40 // from:
  SAY #102103 /* ~What do you care?~ */
  IF ~~ THEN EXTERN ~BDORN25~ 58
END

IF ~~ THEN BEGIN 41 // from:
  SAY #102105 /* ~Let someone else satisfy your curiosity.~ */
  IF ~~ THEN EXTERN ~BDORN25~ 59
END

IF ~~ THEN BEGIN 42 // from:
  SAY #102107 /* ~I've no interest in discussing this further.~ */
  IF ~~ THEN EXTERN ~BDORN25~ 60
END

IF ~~ THEN BEGIN 43 // from:
  SAY #102109 /* ~I do not take advice from murderers.~ */
  IF ~~ THEN EXTERN ~BDORN25~ 61
END

IF ~~ THEN BEGIN 44 // from:
  SAY #88633 /* ~Let us reflect in silence, blessed silence.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 45 // from:
  SAY #91773 /* ~I appreciate the sentiment, Neera. But words are no balm to the pain I feel.~ */
  IF ~~ THEN EXTERN ~BNEERA25~ 37
END

IF ~~ THEN BEGIN 46 // from:
  SAY #91775 /* ~Then why did you not leave me to my thoughts, wild mage?~ */
  IF ~~ THEN EXTERN ~BNEERA25~ 38
END

IF ~~ THEN BEGIN 47 // from:
  SAY #91777 /* ~Your sunny disposition would make the Mistress of Night's worshippers tremble with hate.~ */
  IF ~~ THEN EXTERN ~BNEERA25~ 39
END

IF ~~ THEN BEGIN 48 // from:
  SAY #91779 /* ~You do not?~ */
  IF ~~ THEN EXTERN ~BNEERA25~ 40
END

IF ~~ THEN BEGIN 49 // from:
  SAY #91781 /* ~No? Not even a winter's sun that shines over a barren world and laughs at its reflection in the snow?~ */
  IF ~~ THEN EXTERN ~BNEERA25~ 41
END

IF ~~ THEN BEGIN 50 // from:
  SAY #91783 /* ~There may be no balm in words, but there is in sympathy. Let us walk in silent sympathy for a time, Neera.~ */
  IF ~~ THEN EXIT
END
