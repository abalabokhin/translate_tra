// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : EDWINW.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~EDWINW~

IF ~Global("EdwinWoman","LOCALS",0)~ THEN BEGIN 0 // from:
  SAY #6923 /* ~This is blasphemy! An outrage against nature and order! I must redouble my efforts to cancel the hideous and deforming nature of this Nether scourge!~ */
  IF ~~ THEN DO ~SetGlobal("EdwinWoman","LOCALS",1)~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #6946 /* ~What?! Nothing! This is shameful and revolting! What are you pie-eyed vagrants gawking at? Staring at me with a plebeian vandal's charm! This is beyond treachery!~ */
  IF ~~ THEN REPLY #6948 /* ~He he he. Looks like you're in some trouble. And by the way, nice rack.~ */ GOTO 2
  IF ~~ THEN REPLY #6949 /* ~Edwin! Edwin! Calm down, calm down. We'll find a way to get you back to your original, not quite as pleasing to the eye shape.~ */ GOTO 3
  IF ~~ THEN REPLY #6950 /* ~If you're a woman, you've no place amongst us.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #6957 /* ~What?! How dare you, scoundrel! Gawking at my mantle! (Hey, they aren't that bad, come to think of it... wait a moment. What happened to my... oh no. No. NO!)~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 3 // from: 1.1 4.1
  SAY #6979 /* ~You must find a way to cure this malignant ill! I would be eternally grateful and bestow untold riches upon you and your kind.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #6983 /* ~No! No! My moment of greatest need! I plead you remain! I beg of you! Sweet merciful warriors! Virtuous crusaders! Clever cutpurses! Please!~ */
  IF ~~ THEN REPLY #6988 /* ~Get lost, woman... and stay lost.~ */ GOTO 5
  IF ~~ THEN REPLY #6991 /* ~All right then, stay with us. That was fun watching you beg though.~ */ GOTO 3
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #7093 /* ~I'll not coax sparks from carved sticks or farts from stones! My strange magics will free you from the surly bonds of earthly servitude! ~ */
  IF ~~ THEN DO ~LeaveParty()
Enemy()~ EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #7453 /* ~Traitors! Traitorous filth! Of all the low-down, double-dealing, twisted, and perverted betrayals! I WILL MAKE YOU PAY! DO YOU HEAR ME?! I WILL MAKE YOU PAY!~ */
  IF ~~ THEN DO ~SetGlobal("TurnedInEdwin","GLOBAL",1)
SetLeavePartyDialogFile()
LeaveParty()
ChangeAIScript("edwinx",CLASS)
Enemy()~ EXTERN ~DEGARD~ 6
END

IF ~~ THEN BEGIN 7 // from:
  SAY #7461 /* ~What? I've no idea of what you are talking about. (What is this fool babbling to me for?)~ */
  IF ~~ THEN EXTERN ~DEGARD~ 8
END

IF ~~ THEN BEGIN 8 // from:
  SAY #7463 /* ~Er... I am no Edwin, as you claim. I know him not. He sounds like a worthy mage of distinction, and I am probably weaker having not made his acquaintance.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 9 // from:
  SAY #14267 /* ~I am NOT! Uh, I mean, bah! Get out of my sight, you rotten urchin, before I fry you where you stand!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 2.0
  SAY #18426 /* ~Woman or not, my spellthrowing is unparallelled and will bring the wrath of cleansing hellfire upon you should the mood move me!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 8.0
  SAY #18431 /* ~My name is... Celisa of Waterdeep. Yes, daughter of... Kur... Kurdall Al... Ale... Kurdall Aleconnor, a wealthy mead-maker and owner of a chain of festhalls.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #18432 /* ~No Edwin in our midst I'm most sorry to say. Only Celisa Aleconnor. You'd best be off to capture this Edwin. He sounds like a formidable foe.~ */
  IF ~~ THEN EXTERN ~DEGARD~ 9
END

IF ~~ THEN BEGIN 13 // from:
  SAY #24820 /* ~Why... I'm just fine, you— (Aargh! hold your tongue, fool!) Begone, you slithering eel!~ */
  IF ~~ THEN EXTERN ~SALVANAS~ 16
END

IF ~~ THEN BEGIN 14 // from:
  SAY #24822 /* ~I said begone! Can you not understand the simplest Common, you lumbering piece of filth?!~ */
  IF ~~ THEN EXTERN ~SALVANAS~ 17
END

IF ~~ THEN BEGIN 15 // from:
  SAY #24824 /* ~My, but you are a flatterer! (Gah!) I mean... stop it, get lost! A fireball in your gullet would dampen your mood, lizard!~ */
  IF ~~ THEN EXTERN ~SALVANAS~ 18
END

IF ~~ THEN BEGIN 16 // from:
  SAY #24826 /* ~GAAAAAHHHH! (Pig!) NOW YOU DIE!~ */
  IF ~~ THEN DO ~ActionOverride("salvanas",RunAwayFrom("Edwin",150))~ EXIT
END

IF ~~ THEN BEGIN 17 // from:
  SAY #25841 /* ~Really? That is the nicest... Gah! Begone, wench! (Although I always did think this robe fit rather well...)~ */
  IF ~~ THEN EXIT
END
