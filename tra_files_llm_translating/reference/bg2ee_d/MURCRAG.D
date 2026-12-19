// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MURCRAG.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MURCRAG~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 2 even though they appear after this state */
~True()
~ THEN BEGIN 0 // from:
  SAY #26056 /* ~What can I get for you, deary? Something to ease your aches? A potion or two for the dangers of the road?~ */
  IF ~~ THEN REPLY #26058 /* ~You have potions? I'll have a look.~ */ DO ~StartStore("murcrag",LastTalkedToBy())~ EXIT
  IF ~~ THEN REPLY #26059 /* ~Nothing for me, thanks.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #26057 /* ~Suit yourself. I'll be here or there.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~Global("TalkedToFaraji","GLOBAL",1)
Global("TalkedToCragmoon","GLOBAL",0)
!Global("TannerExposed","GLOBAL",1)
~ THEN BEGIN 2 // from:
  SAY #26060 /* ~Can I help you, deary? You look a little preoccupied, like you have a question or two.~ */
  IF ~~ THEN REPLY #26061 /* ~I do. I am checking on the murders around here. I talked to Faraji.~ */ GOTO 3
  IF ~~ THEN REPLY #26062 /* ~I'll be blunt. There is talk that you are to blame for the killings here.~ */ GOTO 4
  IF ~~ THEN REPLY #26063 /* ~I am here to accuse you of the recent murders in the area! Faraji accuses you!~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #26064 /* ~You did? Delightful boy. Light fingers though. Poor thing doesn't have parents to help him. I let him get away with stealing far more often than he thinks.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #26065 /* ~There is always talk of one sort or another. What is important are the facts behind the talk. That is what you are here to check, is it not?~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 2.2
  SAY #26066 /* ~Well, that was quite a mouthful. Faraji is a poor child, and a light-fingered one at that. I would take what he says with caution. He is not so wide-eyed as you think.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 3.0 4.0 5.0
  SAY #26067 /* ~Perhaps if you told me exactly what he said, I might be able to better answer your questions?~ */
  IF ~~ THEN REPLY #26068 /* ~He said you were an evil witch. ~ */ GOTO 7
  IF ~~ THEN REPLY #26069 /* ~He called you a witch. What have you to say to that?!~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0 6.1
  SAY #26070 /* ~I see. This child, that finds me old and a little off my noodle, has called me a witch, and you have taken that as basis for murder accusations? I think not.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #26071 /* ~If every old crone was a murderer because some child said they were evil, there would be a decided shortage of crones! A funny thought, yes?~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #26072 /* ~No, you see no humor. Ah well, then I shall tell you why the child thinks I am a witch. I AM a witch, or a magic user at least. A crime in this city if they decide it is.~ */
  IF ~~ THEN REPLY #26073 /* ~I see. Well, I've caused you enough trouble. I'll be going.~ */ GOTO 10
  IF ~~ THEN REPLY #26074 /* ~Why would you tell me this? I could turn you over to those wizard guards.~ */ GOTO 11
  IF ~~ THEN REPLY #26075 /* ~I still think you are the one that did these crimes.~ */ GOTO 12
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #26076 /* ~Safe travels. Oh, and keep this between us, will you? You know what it is like to have something to hide. Yes, I think you do.~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToCragmoon","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 9.1
  SAY #26077 /* ~You could, but I think you understand how someone might keep something about themselves hidden. Yes, I think you do. Let this matter drop. I will speak no more of it.~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToCragmoon","GLOBAL",1)
~ UNSOLVED_JOURNAL #34267 /* ~Solve the "skinner" murders in the Bridge District

I spoke to Missus Cragmoon... it seems that, while she is a magic-user (the boy was apparently right about the witch part), she doesn't seem to have anything at all to do with the murders.~ */ EXIT
END

IF ~~ THEN BEGIN 12 // from: 9.2
  SAY #26078 /* ~You are mistaken, and I would suggest you drop the matter. Some people need secrets, and pursuing this would certainly expose some of mine. ~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #26079 /* ~You understand about someone needing to keep something about themselves secret, don't you? Yes, I think you do. Let the matter drop. I will speak no more of it.~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToCragmoon","GLOBAL",1)
~ EXIT
END
