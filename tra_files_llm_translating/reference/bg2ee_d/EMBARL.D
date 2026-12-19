// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : EMBARL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~EMBARL~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #22205 /* ~You... you're here to kill me, aren't you?! Please! Tell Mae'Var it was all a misunderstanding!~ */
  IF ~~ THEN REPLY #22207 /* ~Sorry... business is business, Embarl. Time to die.~ */ GOTO 1
  IF ~~ THEN REPLY #22271 /* ~What misunderstanding? What are you talking about?~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0 3.0 4.0 5.0
  SAY #22273 /* ~I... I am still a Shadow Thief! You'll not take me so easily!~ */
  IF ~~ THEN DO ~Enemy()
~ UNSOLVED_JOURNAL #34234 /* ~Find proof of Mae'Var's treachery

Embarl is dead, for good or ill... I will need to bring Mae'Var his dagger in order to prove that the deed is done.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #22274 /* ~I didn't mean to... I overheard Mae'Var talking to some of the other guild members about killing Renal Bloodscalp! I cried out in shock, and Mae'Var heard me!~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToEmbarl","GLOBAL",1)
~ UNSOLVED_JOURNAL #34233 /* ~Find proof of Mae'Var's treachery

Embarl mentioned that he had overheard Mae'Var planning on assassinating Renal... I wonder if this is something Renal would want to hear. Regardless, I've no proof to offer him. ~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #22275 /* ~I'm as good as dead, I know it! Please don't kill me, though... I've been faithful to the Shadow Thieves! I never wanted to get mixed up in this!~ */
  IF ~~ THEN REPLY #22276 /* ~Sorry, Embarl. Business is business.~ */ GOTO 1
  IF ~~ THEN REPLY #22277 /* ~Do you have any proof of what you're saying?~ */ GOTO 4
  IF ~~ THEN REPLY #22278 /* ~Very well... Come with us to Renal and tell him your story. Then you will be able to live.~ */ GOTO 5
  IF ~~ THEN REPLY #22279 /* ~I've no desire to kill you, Embarl. Give me your dagger, to prove to Mae'Var that the deed is done, and I'll let you flee.~ */ GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 3.1 5.1
  SAY #22280 /* ~No. I only know what I overheard Mae'Var saying. The fact that he knows I heard him means Mae'Var will hunt me until he knows I am dead!~ */
  IF ~~ THEN REPLY #22281 /* ~Well, that's too bad, then. Time for you to die.~ */ GOTO 1
  IF ~~ THEN REPLY #22282 /* ~You will have to come with me, then, to Renal himself. You need to tell him your story.~ */ GOTO 5
  IF ~~ THEN REPLY #22283 /* ~I've no desire to kill you, Embarl. Give me your dagger, to prove to Mae'Var that the deed is done, and I'll let you flee.~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 3.2 4.1
  SAY #22284 /* ~No, I cannot! If I say anything to Renal, Mae'Var will hunt me down! Worse, Renal may think I am the assassin! I must flee the city! Please, let me go!~ */
  IF ~~ THEN REPLY #22285 /* ~Well, that's too bad, then. Time for you to die.~ */ GOTO 1
  IF ~~ THEN REPLY #22287 /* ~Do you have any proof of what you're saying?~ */ GOTO 4
  IF ~~ THEN REPLY #22288 /* ~I've no desire to kill you, Embarl. Give me your dagger, to prove to Mae'Var that the deed is done, and I'll let you flee.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 3.3 4.2 5.2
  SAY #22286 /* ~You... you would do this? I don't know who you are, friend, but I thank you truly! Here is my dagger. I shall flee the city immediately! Thank you again!~ */
  IF ~!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("Yoshimo")~ THEN DO ~GiveItem("MISC4U",LastTalkedToBy)
EscapeArea()
~ UNSOLVED_JOURNAL #34232 /* ~Find proof of Mae'Var's treachery

I have allowed Embarl to leave, alive, and have taken his dagger to bring to Mae'Var. Hopefully Mae'Var is not having me followed so closely as to notice this small, merciful deception.~ */ EXIT
  IF ~IsValidForPartyDialog("Aerie")~ THEN DO ~GiveItem("MISC4U",LastTalkedToBy)
EscapeArea()~ UNSOLVED_JOURNAL #34232 /* ~Find proof of Mae'Var's treachery

I have allowed Embarl to leave, alive, and have taken his dagger to bring to Mae'Var. Hopefully Mae'Var is not having me followed so closely as to notice this small, merciful deception.~ */ EXTERN ~AERIEJ~ 82
  IF ~!IsValidForPartyDialog("Aerie")
IsValidForPartyDialog("Keldorn")~ THEN DO ~GiveItem("MISC4U",LastTalkedToBy)
EscapeArea()~ UNSOLVED_JOURNAL #34232 /* ~Find proof of Mae'Var's treachery

I have allowed Embarl to leave, alive, and have taken his dagger to bring to Mae'Var. Hopefully Mae'Var is not having me followed so closely as to notice this small, merciful deception.~ */ EXTERN ~KELDORJ~ 139
  IF ~!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Keldorn")
IsValidForPartyDialog("Anomen")~ THEN DO ~GiveItem("MISC4U",LastTalkedToBy)
EscapeArea()~ UNSOLVED_JOURNAL #34232 /* ~Find proof of Mae'Var's treachery

I have allowed Embarl to leave, alive, and have taken his dagger to bring to Mae'Var. Hopefully Mae'Var is not having me followed so closely as to notice this small, merciful deception.~ */ EXTERN ~ANOMENJ~ 209
  IF ~!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Anomen")
IsValidForPartyDialog("Yoshimo")~ THEN DO ~GiveItem("MISC4U",LastTalkedToBy)
EscapeArea()~ UNSOLVED_JOURNAL #34232 /* ~Find proof of Mae'Var's treachery

I have allowed Embarl to leave, alive, and have taken his dagger to bring to Mae'Var. Hopefully Mae'Var is not having me followed so closely as to notice this small, merciful deception.~ */ EXTERN ~YOSHJ~ 58
END
