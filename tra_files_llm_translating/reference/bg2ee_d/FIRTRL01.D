// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FIRTRL01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FIRTRL01~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #33570 /* ~Hello there, food-thing. You are just in time. Please just jump onto the grill over there.~ */
  IF ~~ THEN REPLY #33571 /* ~Pardon me?~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #33572 /* ~The grill. That big metal thing. Jump on. Be careful; it's hot!~ */
  IF ~~ THEN REPLY #33573 /* ~You're crazy.~ */ GOTO 2
  IF ~~ THEN REPLY #33574 /* ~Why?~ */ GOTO 3
  IF ~~ THEN REPLY #33575 /* ~Maybe I'll throw you onto the grill.~ */ GOTO 6
  IF ~~ THEN REPLY #37465 /* ~You speak well for a troll.~ */ GOTO 8
END

IF ~~ THEN BEGIN 2 // from: 1.0 10.0
  SAY #33576 /* ~Uncle Cajum, he was crazy. Me, I'm not crazy. I'm a cook. Now get on the grill!~ */
  IF ~~ THEN REPLY #33583 /* ~I don't think so. Goodbye.~ */ GOTO 7
  IF ~~ THEN REPLY #33584 /* ~Why would I want to be on the grill?~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 1.1 2.1
  SAY #33577 /* ~Geez. It's impossible to get good help nowadays. If you're not on the grill, how am I going to cook you?~ */
  IF ~~ THEN REPLY #33578 /* ~I don't want to be cooked.~ */ GOTO 4
  IF ~~ THEN REPLY #33579 /* ~Goodbye, I'm out of here.~ */ GOTO 7
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #33580 /* ~If you didn't want to be cooked, then why did you apply for the job? I think you'll all make a tasty snack! Boys! Get 'em!~ */
  IF ~~ THEN DO ~SetGlobal("HobSpawn1","AR1202",1)
Enemy()~ EXIT
END

IF ~True()
~ THEN BEGIN 5 // from:
  SAY #33581 /* ~Don't talk to me. You lost your chance to be eaten.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 1.2
  SAY #33582 /* ~Grill too small for me. Perfect size for you. A little salt and my uncle's special sauce and you'll be pretty yummy, I think. Wait, where are you going? Don't run away. Boys! Get 'em!~ */
  IF ~~ THEN DO ~SetGlobal("HobSpawn1","AR1202",1)
Enemy()~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 2.0 3.1
  SAY #33585 /* ~Fine. I'll just have you as a snack! Boys! Get 'em!~ */
  IF ~~ THEN DO ~SetGlobal("HobSpawn1","AR1202",1)
Enemy()~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 1.3
  SAY #37466 /* ~My mother tried hard to give me good learning. She sent me to live with these hobgoblins here. They smart. Trained me how to cook real good.~ */
  IF ~~ THEN REPLY #37468 /* ~Do you like these orcs?~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #37467 /* ~They smell bad, but they're okay. They can be mean sometimes. Chief DigDag sometimes cuts my fingers off and throws them onto the grill. Says they taste like sausages.~ */
  IF ~~ THEN REPLY #37469 /* ~Doesn't that hurt?~ */ GOTO 10
  IF ~Dead("firorc01")~ THEN REPLY #37471 /* ~We killed Chief DigDag.~ */ GOTO 11
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #37470 /* ~Yep. But I'm a troll. Fingers cut off. Fingers grow back. Now quit talking and start broiling! Chief DigDag doesn't like me talking to the food.~ */
  IF ~~ THEN REPLY #37473 /* ~I'm not letting you cook me, you crazy troll!~ */ GOTO 2
END

IF ~~ THEN BEGIN 11 // from: 9.1
  SAY #37472 /* ~Oh. Me sad. But fingers happy! If DigDag is dead, I free free free! Been nice cookin' you! ~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END
