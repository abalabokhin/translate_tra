// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BMINSC.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BMINSC~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from:
  SAY #960 /* ~Where? He who sneaks up on Minsc loses teeth!~ [MINSC47] */
  IF ~~ THEN EXTERN ~BJAN~ 33
END

IF ~~ THEN BEGIN 1 // from:
  SAY #961 /* ~Stop it! Boo is not for you, tiny! You'll hurt him!~ */
  IF ~~ THEN EXTERN ~BJAN~ 34
END

IF ~~ THEN BEGIN 2 // from:
  SAY #962 /* ~No, I know best when talking of Boo. If you could hear his wishes, you would agree, but you cannot. The words of Boo are for Minsc alone.~ */
  IF ~~ THEN EXTERN ~BJAN~ 35
END

IF ~~ THEN BEGIN 3 // from:
  SAY #963 /* ~I can and will. And another thing; no more sneaking Boo crackers. He is getting rather portly, and the crumbs make for an itchy bedroll. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #964 /* ~Eh, weather is nice... mmmaybe...~ [MINSC48] */
  IF ~~ THEN EXTERN ~BJAN~ 37
END

IF ~~ THEN BEGIN 5 // from:
  SAY #965 /* ~*grunt*~ */
  IF ~~ THEN EXTERN ~BJAN~ 38
END

IF ~~ THEN BEGIN 6 // from:
  SAY #966 /* ~What is too bad?~ */
  IF ~~ THEN EXTERN ~BJAN~ 39
END

IF ~~ THEN BEGIN 7 // from:
  SAY #967 /* ~What do you mean?~ */
  IF ~~ THEN EXTERN ~BJAN~ 40
END

IF ~~ THEN BEGIN 8 // from:
  SAY #968 /* ~An itch? Can you not scratch it?~ */
  IF ~~ THEN EXTERN ~BJAN~ 41
END

IF ~~ THEN BEGIN 9 // from:
  SAY #969 /* ~What can Minsc do to help? A tragedy, this is! I will slay those that need slaying!~ */
  IF ~~ THEN EXTERN ~BJAN~ 42
END

IF ~~ THEN BEGIN 10 // from:
  SAY #970 /* ~It is only fair, big-nosed little one. We will do all that we can to aid you.~ */
  IF ~~ THEN EXTERN ~BJAN~ 43
END

IF ~~ THEN BEGIN 11 // from:
  SAY #971 /* ~You will not steal Boo from me! I know your tricks!~ */
  IF ~~ THEN EXTERN ~BJAN~ 44
END

IF ~~ THEN BEGIN 12 // from:
  SAY #972 /* ~Boo shall comfort the little dying gnome for a moment. Only a moment!~ */
  IF ~~ THEN EXTERN ~BJAN~ 45
END

IF ~~ THEN BEGIN 13 // from:
  SAY #973 /* ~Alone? No, I draw the line... hey! Stand still! I warn you!~ */
  IF ~~ THEN EXTERN ~BJAN~ 46
END

IF ~~ THEN BEGIN 14 // from:
  SAY #974 /* ~I'll throttle you with your own arms if you do not return him this instant! This is no longer amusing! It was never amusing! I am not laughing!~ */
  IF ~~ THEN EXTERN ~BJAN~ 47
END

IF ~~ THEN BEGIN 15 // from:
  SAY #975 /* ~That's right, you apologize! It's hard enough keeping Boo's roaming in check without you stealing him. Bad Jan! There will be a booting if this happens again!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 16 // from:
  SAY #2093 /* ~Boo says fight hard, so I fight hard.~ [MINSC46] */
  IF ~~ THEN EXTERN ~BHAERDA~ 27
END

IF ~~ THEN BEGIN 17 // from:
  SAY #2095 /* ~Space hamsters are never wrong!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 18 // from:
  SAY #3144 /* ~Boo likes the forest, but Minsc? Oh, every time Boo plays in the leaves, Minsc has to give him another bath.~ */
  IF ~~ THEN EXTERN ~BAERIE~ 77
END

IF ~~ THEN BEGIN 19 // from:
  SAY #3148 /* ~Of course he does, and it makes him squirm so much that I fear losing him. If he got loose... I worry what such a powerful creature would do if left unchecked.~ */
  IF ~~ THEN EXTERN ~BAERIE~ 78
END

IF ~~ THEN BEGIN 20 // from:
  SAY #3150 /* ~Aye, and when we face a foe, I shall show them his pointy teeth!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  InParty("Mazzy")
See("Mazzy")
HPLT(Myself,20)
Global("MinscMazzy","LOCALS",0)
~ THEN BEGIN 21 // from:
  SAY #3151 /* ~Minsc has had the pleasure of standing next to many a warrior in battle, but I swear, I have never been as impressed as I am with you, Mazzy.~ [MINSC51] */
  IF ~~ THEN DO ~IncrementGlobal("MinscMazzy","LOCALS",1)
SetGlobal("MinscBelow20","LOCALS",1)
~ EXTERN ~BMAZZY~ 68
END

IF ~~ THEN BEGIN 22 // from:
  SAY #3153 /* ~Minsc does not insult those that fight with honor on the side of right! You may not be as big as Minsc, but very few are. ~ */
  IF ~~ THEN GOTO 94
END

IF WEIGHT #1 ~  InParty("Mazzy")
See("Mazzy")
HPLT(Myself,20)
Global("MinscMazzy","LOCALS",1)
~ THEN BEGIN 23 // from:
  SAY #3157 /* ~You are a sight in battle, young Mazzy! Boo has keen interest in the small, and Minsc takes great joy in the honor of combat, hehe, so you are doubly worthy of our company. ~ [MINSC52] */
  IF ~~ THEN DO ~IncrementGlobal("MinscMazzy","LOCALS",1)
SetGlobal("MinscBelow20","LOCALS",1)
~ EXTERN ~BMAZZY~ 70
END

IF ~~ THEN BEGIN 24 // from:
  SAY #3159 /* ~I could not be more so! Don't look for subtle messages, I keep nothing hidden. I help the weak and leave evil in my boot print. You are similar... Boo can tell.~ */
  IF ~~ THEN EXTERN ~BMAZZY~ 71
END

IF WEIGHT #2 ~  InParty("Mazzy")
See("Mazzy")
HPLT(Myself,20)
Global("MinscMazzy","LOCALS",2)
~ THEN BEGIN 25 // from:
  SAY #3162 /* ~Arrgh! Minsc could use a healing touch. Oh, poor Boo; the sight of blood does make him tremble so.~ [MINSC53] */
  IF ~~ THEN DO ~IncrementGlobal("MinscMazzy","LOCALS",1)
SetGlobal("MinscBelow20","LOCALS",1)
~ EXTERN ~BMAZZY~ 72
END

IF ~~ THEN BEGIN 26 // from:
  SAY #3164 /* ~You would seek the path of paladin? A difficult road, and you will find many barriers that sword will not break.~ */
  IF ~~ THEN EXTERN ~BMAZZY~ 73
END

IF ~~ THEN BEGIN 27 // from:
  SAY #3166 /* ~Ahh, Boo, Minsc has placed his feet where his head should go once more. No, Mazzy, I meant only that it is a path that is difficult regardless.~ */
  IF ~~ THEN GOTO 95
END

IF ~~ THEN BEGIN 28 // from:
  SAY #3169 /* ~You are more like Boo than Minsc. Boo is small, but he is more than people would believe. Evil will see you like they see Boo, and that will help you in the end. ~ */
  IF ~~ THEN EXTERN ~BMAZZY~ 75
END

IF WEIGHT #3 ~  Dead("Mazzy")
Global("MazzyDie","LOCALS",0)
~ THEN BEGIN 29 // from:
  SAY #3171 /* ~NOOO! Such a vile act will not go unpunished! Minsc will see this paladin's heart avenged! And Boo shall burrow through your black little souls!~ [MINSC54] */
  IF ~~ THEN DO ~SetGlobal("MazzyDie","LOCALS",1)
~ EXIT
END

IF WEIGHT #25 /* Triggers after states #: 66 64 61 59 32 86 83 57 55 54 51 133 49 108 46 105 127 43 109 40 37 even though they appear after this state */
~  InParty("Mazzy")
See("Mazzy")
!StateCheck("Mazzy",STATE_SLEEPING)
Global("CDMinscMazzyBanter","LOCALS",2)
~ THEN BEGIN 30 // from:
  SAY #3172 /* ~Mazzy! You walk with the living once more! Minsc was so scar... uh... well... Boo! Boo was so scared you were lost to us, but miracles have brought you back! ~ */
  IF ~~ THEN DO ~SetGlobal("CDMinscMazzyBanter","LOCALS",3)
~ EXTERN ~BMAZZY~ 76
END

IF ~~ THEN BEGIN 31 // from:
  SAY #3175 /* ~Of course, brave little one. See, Boo, she is well and as she was. You were foolish to have been worried. Yes... you were.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #20 /* Triggers after states #: 86 83 57 55 54 51 133 49 108 46 105 127 43 109 40 37 even though they appear after this state */
~  Global("BMinsc4","LOCALS",0)
Global("MinscWitch","GLOBAL",0)
InParty("Aerie")
See("Aerie")
!StateCheck("Aerie",STATE_SLEEPING)
~ THEN BEGIN 32 // from:
  SAY #3179 /* ~Ahh, this land is fine... but I wish I could show Boo the fields of Rashemen. We could run free through the snow... ah, though Boo would look some kind of funny in a drift, I tell you this. Ha ha!~ [MINSC66] */
  IF ~~ THEN DO ~SetGlobal("BMinsc4","LOCALS",1)
~ EXTERN ~BAERIE~ 79
END

IF ~~ THEN BEGIN 33 // from:
  SAY #3182 /* ~No, it is as real as Minsc, though even larger! It lies far in the direction of the sun at morning. Ah, but it has been long since I left it. ~ */
  IF ~~ THEN EXTERN ~BAERIE~ 80
END

IF ~~ THEN BEGIN 34 // from:
  SAY #3184 /* ~I was on my dajemma, a journey to prove my manhood! Oh, we were a pair, me and my witch! I was to watch over Dynaheir and bring her home in... in safety. ~ */
  IF ~~ THEN GOTO 93
END

IF ~~ THEN BEGIN 35 // from:
  SAY #3186 /* ~You have been good friends, you and <CHARNAME>... Minsc would ask something! Will you be my witch, Aerie? Boo and I are nothing without a witch...~ */
  IF ~~ THEN EXTERN ~BAERIE~ 82
END

IF ~~ THEN BEGIN 36 // from:
  SAY #3188 /* ~My sword, my soul, my hamster... all of these I pledge to... to Aerie, my witch... HEAR THAT, EVIL?! MINSC HAS A NEW WITCH! WOE IS YOU!~ */
  IF ~~ THEN DO ~SetGlobal("MinscWitch","GLOBAL",1)
~ EXIT
END

IF WEIGHT #4 ~  Global("AerieRaised","LOCALS",2)
~ THEN BEGIN 37 // from:
  SAY #3190 /* ~You are okay, Aerie? ... Boo tried his best to save you.~ [MINSC55] */
  IF ~~ THEN DO ~SetGlobal("AerieRaised","LOCALS",0)
~ EXTERN ~BAERIE~ 83
END

IF ~~ THEN BEGIN 38 // from:
  SAY #3191 /* ~Wine, everyone! Song! The witch lives!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 39 // from:
  SAY #3194 /* ~Boo wishes you well, young Mazzy. Minsc does too. May evil fear your bootfall wherever you tread.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 ~  Global("MinscBerserker","GLOBAL",1)
Global("MinscKeldorn","LOCALS",0)
~ THEN BEGIN 40 // from:
  SAY #3196 /* ~All will fall before the might of Minsc and Boo! Evil all about! All will... FAAARRRRGHHH!~ [MINSC56] */
  IF ~~ THEN DO ~SetGlobal("MinscBerserker","GLOBAL",0)
IncrementGlobal("MinscKeldorn","LOCALS",1)
~ EXTERN ~BKELDOR~ 5
END

IF ~~ THEN BEGIN 41 // from:
  SAY #3200 /* ~I will fight! Minsc fights and evil falls!~ */
  IF ~~ THEN EXTERN ~BKELDOR~ 6
END

IF ~~ THEN BEGIN 42 // from:
  SAY #3202 /* ~I will... I... Keldorn? ~ */
  IF ~~ THEN EXTERN ~BKELDOR~ 7
END

IF WEIGHT #7 /* Triggers after states #: 109 even though they appear after this state */
~  Global("MinscBerserker","GLOBAL",1)
Global("MinscKeldorn","LOCALS",1)
~ THEN BEGIN 43 // from:
  SAY #3205 /* ~RRRAAAAGH! KILL, SAYS BOO! KILL, DOES MINSC!~ [MINSC57] */
  IF ~~ THEN DO ~SetGlobal("MinscBerserker","GLOBAL",0)
IncrementGlobal("MinscKeldorn","LOCALS",1)
~ EXTERN ~BKELDOR~ 8
END

IF ~~ THEN BEGIN 44 // from:
  SAY #3207 /* ~Raaagh! Ra... Minsc... Minsc is... better now. Boo calms as we speak. Thank you, paladin.~ */
  IF ~~ THEN EXTERN ~BKELDOR~ 9
END

IF ~~ THEN BEGIN 45 // from:
  SAY #3209 /* ~Minsc is calm. Boo is calm. You are wise in your words and bear your weapon well. Would that you could hear Boo's praise, for my own words do not suffice.~ */
  IF ~~ THEN DO ~Calm(Myself)
~ EXIT
END

IF WEIGHT #10 /* Triggers after states #: 105 127 109 even though they appear after this state */
~  Global("MinscBerserker","GLOBAL",1)
Global("MinscKeldorn","LOCALS",2)
~ THEN BEGIN 46 // from:
  SAY #3212 /* ~Who wants a piece of Minsc? Who?! Evil will die here! Enemies everywhere!~ [MINSC58] */
  IF ~~ THEN DO ~SetGlobal("MinscBerserker","GLOBAL",2)
IncrementGlobal("MinscKeldorn","LOCALS",1)
~ EXTERN ~BKELDOR~ 10
END

IF ~~ THEN BEGIN 47 // from:
  SAY #3214 /* ~Friends... my friends...~ */
  IF ~~ THEN EXTERN ~BKELDOR~ 11
END

IF ~~ THEN BEGIN 48 // from:
  SAY #3217 /* ~Minsc calms... you are right... Thank you, Keldorn. You are... an inspiration to me.~ */
  IF ~~ THEN EXTERN ~BKELDOR~ 12
END

IF WEIGHT #12 /* Triggers after states #: 108 105 127 109 even though they appear after this state */
~  InParty("Keldorn")
See("Keldorn")
HPLT("Keldorn",20)
Global("MinscKeldorn3","LOCALS",0)
~ THEN BEGIN 49 // from:
  SAY #3221 /* ~You bear the wounds of battle well, Keldorn. A warrior of your ability would be well respected in my home of Rashemen.~ [MINSC59] */
  IF ~~ THEN DO ~SetGlobal("MinscKeldorn3","LOCALS",1)
~ EXTERN ~BKELDOR~ 129
END

IF ~~ THEN BEGIN 50 // from:
  SAY #3225 /* ~This, Boo, this is a hero of legend! Minsc is honored to fight at your side, Keldorn!~ */
  IF ~~ THEN EXTERN ~BKELDOR~ 14
END

IF WEIGHT #14 /* Triggers after states #: 133 108 105 127 109 even though they appear after this state */
~  InParty("Keldorn")
See("Keldorn")
HPLT(Myself,15)
!StateCheck("Keldorn",STATE_SLEEPING)
CombatCounter(0)
Global("MinscBelow20","LOCALS",0)
Global("MinscKeldorn2","LOCALS",0)
~ THEN BEGIN 51 // from:
  SAY #3235 /* ~Yet more scars that show Minsc's prowess in battle! All great warriors wear such marks. Keldorn, you must have a great many scars that are your medals of combat! Do you wear them proudly, as Minsc does?~ [MINSC60] */
  IF ~~ THEN DO ~IncrementGlobal("MinscKeldorn2","LOCALS",1)
SetGlobal("MinscBelow20","LOCALS",1)
~ EXTERN ~BKELDOR~ 15
END

IF ~~ THEN BEGIN 52 // from:
  SAY #3237 /* ~I did not think of it that way, though scars are my proof that I will fight evil to the last. It places fear in the hearts of the enemy. ~ */
  IF ~~ THEN EXTERN ~BKELDOR~ 16
END

IF ~~ THEN BEGIN 53 // from:
  SAY #3239 /* ~I can respect that, though I would rather my enemies know I am coming and that there is little they can do. ~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #15 /* Triggers after states #: 133 108 105 127 109 even though they appear after this state */
~  Dead("Keldorn")
GlobalGT("MinscKeldorn","LOCALS",0)
Global("KeldornDie","LOCALS",0)
~ THEN BEGIN 54 // from:
  SAY #3240 /* ~No! For such a warrior to fall here is an abomination! And I do not even know the word! All will feel my boot to head for this!~ [MINSC61] */
  IF ~~ THEN DO ~SetGlobal("KeldornDie","LOCALS",1)
~ EXIT
END

IF WEIGHT #16 /* Triggers after states #: 133 108 105 127 109 even though they appear after this state */
~  !Dead("Keldorn")
GlobalGT("MinscKeldorn","LOCALS",0)
Global("KeldornDie","LOCALS",1)
~ THEN BEGIN 55 // from:
  SAY #3241 /* ~Oh, your legacy did not die! You are with us again! Oh, Boo is positively vibrating with happiness! Minsc will not let such evil claim you again! ~ [MINSC62] */
  IF ~~ THEN DO ~SetGlobal("KeldornDie","LOCALS",2)
~ EXTERN ~BKELDOR~ 17
END

IF ~~ THEN BEGIN 56 // from:
  SAY #3243 /* ~I do not like to think of those I have lost as gone. I may not speak of them much, but they are in each swing of my sword as I avenge them!~ */
  IF ~~ THEN EXTERN ~BKELDOR~ 18
END

IF WEIGHT #17 /* Triggers after states #: 133 108 105 127 109 even though they appear after this state */
~  Global("MinscDies","GLOBAL",1)
~ THEN BEGIN 57 // from:
  SAY #3247 /* ~Ah! Minsc... *pant* Minsc breathes! Boo! Where is Boo? Oh, there you are. You did not leave me. A miracle is this!~ [MINSC63] */
  IF ~~ THEN DO ~SetGlobal("MinscDies","GLOBAL",2)
~ EXTERN ~BKELDOR~ 19
END

IF ~~ THEN BEGIN 58 // from:
  SAY #3252 /* ~And Boo would have it no other way! Minsc lives. Beware evil!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #21 /* Triggers after states #: 86 83 133 108 105 127 109 even though they appear after this state */
~  InParty("Cernd")
See("Cernd")
!StateCheck("Cernd",STATE_SLEEPING)
Global("MinscCernd","LOCALS",0)
~ THEN BEGIN 59 // from:
  SAY #3253 /* ~Cernd, you are akin to nature as I am. Why did you not take up the blade to fight? I do not think I would have the patience you do in battle.~ [MINSC67] */
  IF ~~ THEN DO ~IncrementGlobal("MinscCernd","LOCALS",1)
~ EXTERN ~BCERND~ 14
END

IF ~~ THEN BEGIN 60 // from:
  SAY #3264 /* ~Confused looks from all sides, but Minsc understands!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #22 /* Triggers after states #: 86 83 133 108 105 127 109 even though they appear after this state */
~  InParty("Cernd")
See("Cernd")
!StateCheck("Cernd",STATE_SLEEPING)
Global("MinscCernd","LOCALS",1)
~ THEN BEGIN 61 // from:
  SAY #3267 /* ~Flowers are beautiful, aren't they, Boo? I wish there were more to see.~ [MINSC68] */
  IF ~~ THEN DO ~IncrementGlobal("MinscCernd","LOCALS",1)
~ EXTERN ~BCERND~ 15
END

IF ~~ THEN BEGIN 62 // from:
  SAY #3270 /* ~I don't understand much that is complicated, but the trees and the flowers are music to my eyes. Boo prefers the calm of the forest, though he suffers my company.~ */
  IF ~~ THEN EXTERN ~BCERND~ 16
END

IF ~~ THEN BEGIN 63 // from:
  SAY #3283 /* ~No, he is my hamster. You talk in circles, Cernd, but that's okay. Boo runs in them.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #23 /* Triggers after states #: 86 83 133 108 105 127 109 even though they appear after this state */
~  InParty("Cernd")
See("Cernd")
!StateCheck("Cernd",STATE_SLEEPING)
Global("MinscCernd","LOCALS",2)
~ THEN BEGIN 64 // from:
  SAY #3298 /* ~You are not as serious as many druids I have met, Cernd. Some even disapprove of me because I am... I am... I'd... hmm... I don't really know why. Boo will not tell me either.~ [MINSC69] */
  IF ~~ THEN DO ~IncrementGlobal("MinscCernd","LOCALS",1)
~ EXTERN ~BCERND~ 17
END

IF ~~ THEN BEGIN 65 // from:
  SAY #3317 /* ~You could just say you don't know. Boo makes more sense, and he does not have thumbs.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #24 /* Triggers after states #: 86 83 133 108 105 127 109 even though they appear after this state */
~  InParty("Edwin")
See("Edwin")
Gender("Edwin",FEMALE)
!StateCheck("Edwin",STATE_SLEEPING)
Global("BMinsc10","LOCALS",0)
~ THEN BEGIN 66 // from:
  SAY #6940 /* ~Boo does not understand. It is not as though the scoundrel will be missed, but... where has Edwin gone, and who is this woman that wears his clothes?~ [MINSC70] */
  IF ~~ THEN DO ~SetGlobal("BMinsc10","LOCALS",1)
~ EXTERN ~BEDWIN~ 78
END

IF ~~ THEN BEGIN 67 // from:
  SAY #6987 /* ~Such a temperament! Fire in her belly and not afraid to spit in an eye! It reminds me of the fighting women of my homeland! Ah, sweet lady, you bring me tears.~ */
  IF ~~ THEN EXTERN ~BEDWIN~ 79
END

IF ~~ THEN BEGIN 68 // from:
  SAY #7030 /* ~You bear handsome features, uh... though... they are familiar too, uh... Edwin's sister, perhaps? Hehe. Ah yes, Boo sees the resemblance. You are far his superior in your manner though.~ [MINSC74] */
  IF ~~ THEN EXTERN ~BEDWIN~ 81
END

IF ~~ THEN BEGIN 69 // from:
  SAY #7043 /* ~I don't do well with the philosophical. You are Edwin? Ah, like Minsc is Boo and Boo is Minsc because we carry each other within. Do you like hamsters? Boo likes you.~ */
  IF ~~ THEN EXTERN ~BEDWIN~ 82
END

IF ~~ THEN BEGIN 70 // from:
  SAY #7065 /* ~I see more and more of Edwin in your tone, though still you are better company than he. Boo will forgive you for now.~ */
  IF ~~ THEN EXTERN ~BEDWIN~ 83
END

IF ~~ THEN BEGIN 71 // from:
  SAY #7069 /* ~I think she warms to our company, Boo. See how she looks longingly? ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 72 // from:
  SAY #7549 /* ~Your words are strange, wizard. Stranger still are the thoughts behind them. Er, stand back a step if you don't mind. Boo has expressed a dislike for your company, and I cannot say I am surprised...~ [MINSC71] */
  IF ~~ THEN EXTERN ~BEDWIN~ 35
END

IF ~~ THEN BEGIN 73 // from:
  SAY #7551 /* ~I am quite used to people mocking Boo. It no longer bothers either one of us. Laugh if you will, but Minsc hears what you cannot. ~ [MINSC72] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 74 // from:
  SAY #7554 /* ~Opposite of... lesson... less on... more on! The opposite of less on is more on! More on? Do you dare to insult me once again?!~ */
  IF ~~ THEN EXTERN ~BEDWIN~ 38
END

IF ~~ THEN BEGIN 75 // from:
  SAY #7559 /* ~The Red Wizard risks great harm. Boo is sensitive, and may not just go for the eyes!~ [MINSC73] */
  IF ~~ THEN EXTERN ~BEDWIN~ 40
END

IF ~~ THEN BEGIN 76 // from:
  SAY #7560 /* ~You pick at old wounds, wizard! Continue to press and I shall make you some fresh ones! ~ */
  IF ~~ THEN EXTERN ~BEDWIN~ 41
END

IF ~~ THEN BEGIN 77 // from:
  SAY #7561 /* ~You are one step away from wearing your lips as a collar, wizard! Withdraw your foolish words!~ */
  IF ~~ THEN EXTERN ~BEDWIN~ 42
END

IF ~~ THEN BEGIN 78 // from:
  SAY #7562 /* ~Then you shall pay the price for your "observations"! Those that speak ill of the dead shall join them! May you spend eternity with Dynaheir's foot in your loins!~ */
  IF ~~ THEN DO ~SetGlobal("EdwinMinscFight","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 79 // from:
  SAY #8656 /* ~I do not like the tone of your voice, dark elf! The face I have is the face the ladies love! Boo loves Minsc's face, too. Don't you, Boo? Don't you? Yes!~ [MINSC44] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 80 // from:
  SAY #9265 /* ~Boo says that he was just doing his job.~ [MINSC50] */
  IF ~~ THEN EXTERN ~BYOSHIM~ 72
END

IF ~~ THEN BEGIN 81 // from:
  SAY #9268 /* ~Boo says that Yoshimo did well, too... for someone who isn't Minsc.~ */
  IF ~~ THEN EXTERN ~BYOSHIM~ 73
END

IF ~~ THEN BEGIN 82 // from:
  SAY #9275 /* ~Do you see that, Boo? There goes a nice man.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #18 /* Triggers after states #: 133 108 105 127 109 even though they appear after this state */
~  InParty("Keldorn")
!StateCheck("Keldorn",STATE_SLEEPING)
HPLT(Myself,20)
CombatCounter(0)
Global("MinscBelow20","LOCALS",0)
Global("MinscKeldorn2","LOCALS",1)
~ THEN BEGIN 83 // from:
  SAY #11373 /* ~Umph! Boo! Where are you, Boo? Let the good knight know that I have hit my head!~ [MINSC64] */
  IF ~~ THEN DO ~SetGlobal("MinscBelow20","LOCALS",1)
IncrementGlobal("MinscKeldorn2","LOCALS",1)
~ EXTERN ~BKELDOR~ 83
END

IF ~~ THEN BEGIN 84 // from:
  SAY #11377 /* ~No, Boo. The knight, I said... not all these pesky birdies...~ */
  IF ~~ THEN EXTERN ~BKELDOR~ 84
END

IF ~~ THEN BEGIN 85 // from:
  SAY #11382 /* ~Minsc doesn't get mad, Minsc gets eve... no, wait, Minsc gets mad...~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #19 /* Triggers after states #: 133 108 105 127 109 even though they appear after this state */
~  InParty("Jaheira")
See("Jaheira")
AreaType(FOREST)
!StateCheck("Jaheira",STATE_SLEEPING)
Global("BMinsc12","LOCALS",0)
~ THEN BEGIN 86 // from:
  SAY #20241 /* ~Oh! Squirrels, Boo! I know I saw them! Quick, throw nuts!~ [MINSC65] */
  IF ~~ THEN DO ~SetGlobal("BMinsc12","LOCALS",1)
~ EXTERN ~BJAHEIR~ 56
END

IF ~~ THEN BEGIN 87 // from:
  SAY #20243 /* ~Do you wish me dour and sour like most others? No, I say not. The animals run and play without care, and I would too... if such a thing would not squish Boo flat. ~ */
  IF ~~ THEN EXTERN ~BJAHEIR~ 57
END

IF ~~ THEN BEGIN 88 // from:
  SAY #20247 /* ~I am very serious! Boo would not let me shirk my duties! I would not want to shirk anything! No, ma'am, no shirking!~ */
  IF ~~ THEN EXTERN ~BJAHEIR~ 58
END

IF ~~ THEN BEGIN 89 // from:
  SAY #20249 /* ~Eh, well... no... but it sounds sharp and painful, and I always reserve such things for freaks that might steal those squirrels' nuts!~ */
  IF ~~ THEN EXTERN ~BJAHEIR~ 59
END

IF ~~ THEN BEGIN 90 // from:
  SAY #21473 /* ~What is this? I am not hurt. Boo is not hurt. What is there to be concerned about?~ [MINSC45] */
  IF ~~ THEN EXTERN ~BVALYGA~ 75
END

IF ~~ THEN BEGIN 91 // from:
  SAY #21475 /* ~I have all the senses needed to put evil in its place, plus the added bonus of Boo's keen hamster eyes. What else is necessary?~ */
  IF ~~ THEN EXTERN ~BVALYGA~ 76
END

IF ~~ THEN BEGIN 92 // from:
  SAY #21477 /* ~I have been seen by the best and by the worst, and all have learned that Minsc is Minsc is Minsc. I do good things for those that need them; why is there a problem? ~ */
  IF ~~ THEN GOTO 98
END

IF ~~ THEN BEGIN 93 // from: 34.0
  SAY #23318 /* ~Oh, Boo, I can never return to Rashemen! I am proven unworthy! I am no man, and you are no hamster... we are lost! Oh the sorrow!~ */
  IF ~~ THEN EXTERN ~BAERIE~ 81
END

IF ~~ THEN BEGIN 94 // from: 22.0
  SAY #23319 /* ~Besides, Boo would nae speak for a week if I picked on the tiny. I am not good with words, but I will fight by your side at a hat's drop.~ */
  IF ~~ THEN EXTERN ~BMAZZY~ 69
END

IF ~~ THEN BEGIN 95 // from: 27.0
  SAY #23322 /* ~I could not do it, despite my hunt of all things evil. I don't think anyone suspects, but... but I am not the smartest person.~ */
  IF ~~ THEN EXTERN ~BMAZZY~ 74
END

IF ~~ THEN BEGIN 96 // from:
  SAY #23323 /* ~Boo is small, but is more than people believe. Evil will see you the same as Boo, and that will help you. You will make fine paladin, and I am proud to fight alongside. ~ */
  IF ~~ THEN EXTERN ~BMAZZY~ 75
END

IF ~~ THEN BEGIN 97 // from:
  SAY #39760 /* ~Your words baffle, though I am certain some insult has taken place. Keep your distance from this one, Boo. He is definitely unstable.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 98 // from: 92.0
  SAY #60839 /* ~Enough, Boo tires of this debate. It is old and stale and pointless.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 99 // from:
  SAY #98861 /* ~I'm sorry. I thought you were talking to Boo.~ */
  IF ~~ THEN EXTERN ~BRASAAD~ 65
END

IF ~~ THEN BEGIN 100 // from:
  SAY #98863 /* ~I am.~ */
  IF ~~ THEN EXTERN ~BRASAAD~ 66
END

IF ~~ THEN BEGIN 101 // from:
  SAY #98865 /* ~No, no! It was my dajemma that brought me here. That and—my witch.~ */
  IF ~~ THEN EXTERN ~BRASAAD~ 67
END

IF ~~ THEN BEGIN 102 // from:
  SAY #98867 /* ~I failed the dajemma. I failed my witch. I failed myself.~ */
  IF ~~ THEN EXTERN ~BRASAAD~ 68
END

IF ~~ THEN BEGIN 103 // from:
  SAY #98869 /* ~Boo understands. Boo forgives, even if I cannot.~ */
  IF ~~ THEN EXTERN ~BRASAAD~ 69
END

IF ~~ THEN BEGIN 104 // from:
  SAY #98871 /* ~Boo thinks you are a good man. You should come to Rashemen with us when I return there. We could parade around Immilmar—I'd introduce you as my long-lost brother. Hah! Wouldn't that be something?~ */
  IF ~~ THEN EXTERN ~BRASAAD~ 70
END

IF WEIGHT #9 /* Triggers after states #: 127 109 even though they appear after this state */
~  IfValidForPartyDialogue("Minsc")
IfValidForPartyDialogue("Dorn")
CombatCounter(0)
See("Dorn")
!AreaType(DUNGEON)
Global("OHD_minsc","GLOBAL",0)
~ THEN BEGIN 105 // from:
  SAY #99713 /* ~Boo says he doesn't fully trust you, half-orc.~ */
  IF ~~ THEN DO ~SetGlobal("OHD_minsc","GLOBAL",1)
~ EXTERN ~BDORN~ 69
END

IF ~~ THEN BEGIN 106 // from:
  SAY #99715 /* ~Giant space hamsters aren't easy to fool.~ */
  IF ~~ THEN EXTERN ~BDORN~ 70
END

IF ~~ THEN BEGIN 107 // from:
  SAY #99717 /* ~You will? Good. That's good.~ */
  IF ~~ THEN EXTERN ~BDORN~ 71
END

IF WEIGHT #11 /* Triggers after states #: 127 109 even though they appear after this state */
~  IfValidForPartyDialogue("Minsc")
IfValidForPartyDialogue("Dorn")
CombatCounter(0)
See("Dorn")
!AreaType(DUNGEON)
Global("OHD_minsc","GLOBAL",1)
~ THEN BEGIN 108 // from:
  SAY #99725 /* ~Boo says—~ */
  IF ~~ THEN DO ~SetGlobal("OHD_minsc","GLOBAL",2)
~ EXTERN ~BDORN~ 75
END

IF WEIGHT #6 ~  IfValidForPartyDialogue("Minsc")
IfValidForPartyDialogue("Hexxat")
CombatCounter(0)
See("Hexxat")
!AreaType(DUNGEON)
Global("OHH_minsc","GLOBAL",0)
~ THEN BEGIN 109 // from:
  SAY #99296 /* ~Are you sure...? She's—well, you know.~ */
  IF ~~ THEN DO ~SetGlobal("OHH_minsc","GLOBAL",1)
~ GOTO 110
END

IF ~~ THEN BEGIN 110 // from: 109.0
  SAY #99297 /* ~She SEEMS nice, yes, but still—vampire.~ */
  IF ~~ THEN EXTERN ~BHEXXAT~ 99
END

IF ~~ THEN BEGIN 111 // from:
  SAY #99299 /* ~No, they aren't.~ */
  IF ~~ THEN EXTERN ~BHEXXAT~ 100
END

IF ~~ THEN BEGIN 112 // from:
  SAY #99301 /* ~I was talking to Boo.~ */
  IF ~~ THEN EXTERN ~BHEXXAT~ 101
END

IF ~~ THEN BEGIN 113 // from:
  SAY #99303 /* ~Boo says you aren't what you seem.~ */
  IF ~~ THEN EXTERN ~BHEXXAT~ 102
END

IF ~~ THEN BEGIN 114 // from:
  SAY #99305 /* ~You... RECOGNIZE giant space hamsters?~ */
  IF ~~ THEN EXTERN ~BHEXXAT~ 103
END

IF ~~ THEN BEGIN 115 // from:
  SAY #99307 /* ~Boo is right. You aren't a normal vampire.~ */
  IF ~~ THEN EXTERN ~BHEXXAT~ 104
END

IF ~~ THEN BEGIN 116 // from:
  SAY #99309 /* ~Maybe it's all right that you're with us after all.~ */
  IF ~~ THEN EXTERN ~BHEXXAT~ 105
END

IF ~~ THEN BEGIN 117 // from:
  SAY #99311 /* ~Well. You're a vampire.~ */
  IF ~~ THEN EXTERN ~BHEXXAT~ 106
END

IF ~~ THEN BEGIN 118 // from:
  SAY #99313 /* ~Boo thinks... you're all right.~ */
  IF ~~ THEN EXTERN ~BHEXXAT~ 107
END

IF ~~ THEN BEGIN 119 // from:
  SAY #99315 /* ~No! Never!~ */
  IF ~~ THEN EXTERN ~BHEXXAT~ 108
END

IF ~~ THEN BEGIN 120 // from:
  SAY #99317 /* ~Yes. I'll do that.~ */
  IF ~~ THEN EXTERN ~BHEXXAT~ 109
END

IF ~~ THEN BEGIN 121 // from:
  SAY #88555 /* ~Let me guess! You admire Boo from afar. You have thought to yourself, "Boo strong! Boo handsome!"~ */
  IF ~~ THEN EXTERN ~BNEERA~ 52
END

IF ~~ THEN BEGIN 122 // from:
  SAY #88557 /* ~Do not hold back! Out with it! Boo can take it!~ */
  IF ~~ THEN EXTERN ~BNEERA~ 53
END

IF ~~ THEN BEGIN 123 // from:
  SAY #88559 /* ~Ah, yes! You are afraid Boo has become too mighty. You see how he looks into a demon's eyes and how the demon fears to meet his gaze!~ */
  IF ~~ THEN EXTERN ~BNEERA~ 54
END

IF ~~ THEN BEGIN 124 // from:
  SAY #88561 /* ~You imagine him finding a hole in dragon's armor and showing Minsc where to point his sword!~ */
  IF ~~ THEN EXTERN ~BNEERA~ 55
END

IF ~~ THEN BEGIN 125 // from:
  SAY #88563 /* ~You think Boo will find sacred cup, pull sword from rock, destroy cursed ring, win golden branch, and kill big evil!~ */
  IF ~~ THEN EXTERN ~BNEERA~ 56
END

IF ~~ THEN BEGIN 126 // from:
  SAY #88565 /* ~Die? Ha! Where Minsc goes, Boo follows, and where Boo goes, so does Minsc! Death has no sting for us!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #8 ~  IfValidForPartyDialogue("NEERA")
IfValidForPartyDialogue("MINSC")
CombatCounter(0)
See("NEERA")
!AreaType(DUNGEON)
Global("OHN_minsc","GLOBAL",1)
~ THEN BEGIN 127 // from:
  SAY #88566 /* ~No. Nooo! You, Neera! You did this!~ */
  IF ~~ THEN DO ~SetGlobal("OHN_minsc","GLOBAL",2)
~ EXTERN ~BNEERA~ 57
END

IF ~~ THEN BEGIN 128 // from:
  SAY #88568 /* ~Your last spell. Your last spell did this to my Boo!~ */
  IF ~~ THEN EXTERN ~BNEERA~ 58
END

IF ~~ THEN BEGIN 129 // from:
  SAY #88570 /* ~Ah, Boo! Your fur was like gold, like topaz, like dark honey from the meadows of Rashemen. And now…~ */
  IF ~~ THEN GOTO 130
END

IF ~~ THEN BEGIN 130 // from: 129.0
  SAY #88571 /* ~Pink! All pink.~ */
  IF ~~ THEN EXTERN ~BNEERA~ 59
END

IF ~~ THEN BEGIN 131 // from:
  SAY #88573 /* ~A HAMSTER IS NOT A FLOWER.~ */
  IF ~~ THEN EXTERN ~BNEERA~ 60
END

IF ~~ THEN BEGIN 132 // from:
  SAY #88575 /* ~No! No more spells! Boo and I will stand over here. Way over here!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #13 ~  IfValidForPartyDialogue("NEERA")
IfValidForPartyDialogue("MINSC")
CombatCounter(0)
See("NEERA")
!AreaType(DUNGEON)
Global("OHN_minsc","GLOBAL",2)
~ THEN BEGIN 133 // from:
  SAY #88576 /* ~Neera? Boo and I would like to say sorry.~ */
  IF ~~ THEN DO ~SetGlobal("OHN_minsc","GLOBAL",3)
~ EXTERN ~BNEERA~ 61
END

IF ~~ THEN BEGIN 134 // from:
  SAY #88578 /* ~Boo says he didn't mind being pink. It was nice change. I kind of liked it too.~ */
  IF ~~ THEN EXTERN ~BNEERA~ 62
END

IF ~~ THEN BEGIN 135 // from:
  SAY #88580 /* ~Minsc is a berserker. Minsc understands.~ */
  IF ~~ THEN EXTERN ~BNEERA~ 63
END

IF ~~ THEN BEGIN 136 // from:
  SAY #88582 /* ~A little messy, but easier to fix!~ */
  IF ~~ THEN EXTERN ~BNEERA~ 64
END
