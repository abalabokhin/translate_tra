// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : LIFE1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~LIFE1~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #11633 /* ~Eeeeyaaah! The light! Ages of weariness, ages of burning! My master, I beg of you!~ */
  IF ~~ THEN REPLY #11665 /* ~I am no master of yours. How is it that you have been imprisoned so?~ */ GOTO 1
  IF ~~ THEN REPLY #11701 /* ~Ah, er, yes... yes, it is I. What can you tell me of this place?~ */ GOTO 1
  IF ~~ THEN REPLY #11705 /* ~I have no further wish to speak with you, strange one.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #11666 /* ~It is burning me! My skin is afire with the crawling of ants! Oh, please, master, save me! I am not like your djinni to be coiled within a bottle for, for, ahhh!~ */
  IF ~~ THEN REPLY #11706 /* ~What is burning you, friend? And who is this djinni that you speak of?~ */ GOTO 2
  IF ~~ THEN REPLY #11727 /* ~Please listen to me! Can you tell me nothing of this place?~ */ GOTO 2
  IF ~~ THEN REPLY #11729 /* ~Enough! I have had enough of your insane babble!~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1
  SAY #11730 /* ~Please, master! The ants! Does your djinni have nothing of yours that may aid me? Ahhhh! I, I will take the statue and speak to him myself, if you will but let me!~ */
  IF ~~ THEN REPLY #11751 /* ~Where can I find this statue? And who is this djinni? ~ */ GOTO 4
  IF ~~ THEN REPLY #11781 /* ~I suspect that you cannot even hear me through your madness. Is this true? Do you hear me?~ */ GOTO 4
  IF ~~ THEN REPLY #11802 /* ~Enough! I have had enough of your insane babble!~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 1.2 2.2 4.0 4.1
  SAY #11806 /* ~Aaaah! The burning!~ */
  IF ~IsValidForPartyDialog("Jaheira")~ THEN DO ~SetGlobalTimer("Life01Timer","AR0602",5)
DestroySelf()~ EXTERN ~JAHEIRAJ~ 307
  IF ~!IsValidForPartyDialog("Jaheira")~ THEN DO ~SetGlobalTimer("Life01Timer","AR0602",5)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0 2.1
  SAY #11807 /* ~Please give me the statue, master! Aaah, the pain crawls along my skin! Aid me, master! The djinni must have magic, must have something! Oh, please, the pain! Aaaaah!~ */
  IF ~~ THEN REPLY #11811 /* ~Your long anguish has driven you mad, I see. I wish there was something I could do. ~ */ GOTO 3
  IF ~~ THEN REPLY #11813 /* ~Enough! I have had enough of your insane babble!~ */ GOTO 3
END
