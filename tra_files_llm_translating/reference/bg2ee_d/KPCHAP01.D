// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KPCHAP01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KPCHAP01~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #40385 /* ~Ho! How does it go with you, my <PRO_LADYLORD>? I trust all is well? Hah! You must be wondering what someone like me is doing here, yes?~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #40386 /* ~My name be Bolumir, priest of Tempus, the god of battles! Hahr... it has been some time since I have rested my feet in any place, to tell the truth. I've been wandering for many a year now.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #40387 /* ~And I do be hearing of a great battle that was done in this place! Trolls defeated, a land liberated... it stirs my heart to hear of such valiance.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #40388 /* ~The traveling does wear on me, to tell the truth. I've come to ask if you've a chapel that a priest of Tempus might set himself up in... bring the good Word to the folk of the area.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #40389 /* ~What do you say, eh? If my manner does not strike you as offensive, I would be glad to be chaplain of your wee keep here.~ */
  IF ~IsValidForPartyDialog("Keldorn")~ THEN EXTERN ~KELDORJ~ 97
  IF ~!IsValidForPartyDialog("Keldorn")
IsValidForPartyDialog("Anomen")~ THEN EXTERN ~ANOMENJ~ 170
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Anomen")~ THEN EXTERN ~KPDOMO01~ 65
END

IF ~~ THEN BEGIN 5 // from:
  SAY #40393 /* ~Aye! That be a truth, what the small man says. I do not claim to be a nice man... simply a pious man. And the church he speaks of was not one to my liking.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #40394 /* ~I can help your people here much while I stay. But I do not promise to stay for long. Either you accept me or you don't, my <PRO_LADYLORD>... that is your choice, and I'll not begrudge it you.~ */
  IF ~~ THEN EXTERN ~KPDOMO01~ 66
END

IF ~~ THEN BEGIN 7 // from:
  SAY #40399 /* ~Ahhr! You're a good sort, my <PRO_LADYLORD>, as I suspected you were, from the stories! It will be good to have a place to preach the word of Tempus once again, truly!~ */
  IF ~~ THEN EXTERN ~KPDOMO01~ 67
END

IF ~~ THEN BEGIN 8 // from:
  SAY #40401 /* ~Don't bestir yourself, laddie. I can find it just fine. You can come speak to me anytime, <PRO_LADYLORD> <CHARNAME>... any of me services I'll be glad to offer, if you've the need.~ */
  IF ~~ THEN DO ~EscapeAreaMove("AR1307",568,527,14)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #40402 /* ~I suppose I'd do the same. Not to worry, my <PRO_LADYLORD>... as I said, I'll not hold it against you. I'll be on me way, then, wishing you well.~ */
  IF ~~ THEN DO ~MoveToPoint([1499.1196])
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #40403 /* ~Not a fool, certainly. But if you've no manners about you, it's just as well that I'm not staying. I'll wish you well enough, then, and be on me way.~ */
  IF ~~ THEN DO ~MoveToPoint([1499.1196])
EscapeArea()
~ EXIT
END

IF ~True()~ THEN BEGIN 11 // from:
  SAY #40404 /* ~Good to see you again, my <PRO_LADYLORD>. 'Tis a fine keep you have here... and a fine people, too. It feels good to be spreading the word. Something you need, eh?~ */
  IF ~~ THEN REPLY #40405 /* ~I would like to see your services.~ */ GOTO 12
  IF ~~ THEN REPLY #40406 /* ~Everything is going well, I take it?~ */ GOTO 13
  IF ~~ THEN REPLY #40407 /* ~I think it's time for you to go.~ */ GOTO 14
  IF ~~ THEN REPLY #40408 /* ~No, I'm fine.~ */ GOTO 17
END

IF ~~ THEN BEGIN 12 // from: 11.0 13.0
  SAY #40409 /* ~At your command, o' course...~ */
  IF ~~ THEN DO ~StartStore("KPCHAP01",LastTalkedToBy)~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 11.1
  SAY #40410 /* ~Aye, 'tis well and grand enough. These people here haven't had a local cleric since... since, well, I don't know when. A bit o' faith, even Tempus, looks good on them, truly.~ */
  IF ~~ THEN REPLY #40411 /* ~I'd like to see your services, then.~ */ GOTO 12
  IF ~~ THEN REPLY #40412 /* ~I think it's time for you to go, Bolumir.~ */ GOTO 14
  IF ~~ THEN REPLY #40413 /* ~I'll be on my way, then.~ */ GOTO 17
END

IF ~~ THEN BEGIN 14 // from: 11.2 13.1
  SAY #40414 /* ~Time t' hit the road again, eh? Already? Well, if that's your wish, I won't begrudge it. You sure I can't change your mind, though, eh?~ */
  IF ~~ THEN REPLY #40415 /* ~I'm sure.~ */ GOTO 15
  IF ~~ THEN REPLY #40416 /* ~Well... I suppose perhaps a little longer...~ */ GOTO 16
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #40417 /* ~Well an' good enough. 'Tis too bad, though... I was starting to like it here. Wasn't meant to be, though. I wish you well, <CHARNAME>... hope you're finding what you're lookin' for.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 14.1
  SAY #40418 /* ~Hahhr! Now 'at's what I likes to hear. I'm beginning to like this place, truly enough. But if I gets too much under your skin, you just lets me know.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 17 // from: 11.3 13.2
  SAY #40419 /* ~As you wish, then. Tempus walk with you, my <PRO_LADYLORD>.~ */
  IF ~~ THEN EXIT
END
