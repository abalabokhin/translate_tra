// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MGKET01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MGKET01~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #42244 /* ~Magic abominations! I recognize your forms and smell your treachery! I will kill you and remove your taint, and use your corpses as evidence to banish the Cowled Wizards!~ */
  IF ~~ THEN REPLY #42245 /* ~Then come to your fate! I will see this matter finished!~ */ GOTO 1
  IF ~~ THEN REPLY #42246 /* ~Can we not talk about this?~ */ GOTO 1
  IF ~~ THEN REPLY #42247 /* ~What do you want from me? Why do you hate mages?~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #42248 /* ~Your vile tongue can spew what it likes; I am deaf to those such as you. Vile abominations! Fall!~ */
  IF ~~ THEN DO ~Enemy()~ UNSOLVED_JOURNAL #55638 /* ~Mage stronghold: Attacking the fanatic

I have encountered Lord Ketlaar. There really is no talking to him. He is blind to everything save hatred of magic.~ */ EXIT
END

IF ~False()~ THEN BEGIN 2 // from:
  SAY #43660 /* ~My family is one of the wealthiest in Athkatla... we have interests in the gold mines up north and the shipwrights here in the city. So I will thank you not to stand too close.~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 3 // from:
  SAY #43661 /* ~I don't suppose you're from one of the mercantile companies, are you? No... I didn't think so.~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 4 // from:
  SAY #43662 /* ~If you ever travel to Riatavin or Trademeet, my friend, beware of the Copriths. That family will be the ruin of Amn, I swear by Helm's beard!~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 5 // from:
  SAY #43663 /* ~I'm having a difficulty with the workers at one of our gold mines, and I'm not leaving until I speak to a councilor about it.~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 6 // from:
  SAY #43664 /* ~Begone, peasant! I am the lord of one of Amn's great families, and I'll not have your rude stench assaulting my nostrils!~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 7 // from:
  SAY #43665 /* ~*sniff* I didn't realize they let wilderness erudites in here without hosing them down first.~ */
  IF ~~ THEN EXTERN ~CERNDJ~ 81
END

IF ~False()~ THEN BEGIN 8 // from:
  SAY #43667 /* ~Hmm... hmm. Yes, you'll do. You... the pretty elf there. I need a new mistress, and I think you'll do nicely.~ */
  IF ~~ THEN EXTERN ~AERIEJ~ 34
END
