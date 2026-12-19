// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SPJEAG.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SPJEAG~

IF ~False()~ THEN BEGIN 0 // from:
  SAY #17470 /* ~Here then, what do you want? Don't be bothering my concentration, I've lots of work to get done after my nap.~ */
  IF ~~ THEN EXTERN ~SPHURG~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #33606 /* ~Yeah, so get going before we have to call the guards. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #33607 /* ~Now, just a minute there. Ain't no call for that. I mean, be awfully hard for you to stay all nice and pretty if we let the city's blasted sewers back up. You should thank us. ~ */
  IF ~~ THEN EXTERN ~SPHURG~ 2
END

IF ~~ THEN BEGIN 3 // from: 11.0
  SAY #33609 /* ~Good. We ain't in public relations. That's what them stuffed cloaks at the government building is for. We just do the dirty work.~ */
  IF ~~ THEN EXTERN ~SPHURG~ 3
END

IF ~~ THEN BEGIN 4 // from:
  SAY #33612 /* ~No, no, <HESHE> wants that blade we was given by ol' Gaden. The one that he said we should pack with us when we go after them spiders in the old ducts.~ */
  IF ~~ THEN EXTERN ~SPHURG~ 5
END

IF ~~ THEN BEGIN 5 // from:
  SAY #33620 /* ~No! Hurg, it ain't ours to sell. Belongs to the city of Athkatla. Besides... besides, if'n they'll pay 50, they'll probably pay more!~ */
  IF ~~ THEN EXTERN ~SPHURG~ 8
END

IF ~~ THEN BEGIN 6 // from:
  SAY #33622 /* ~Oh, yeah, that's much better, you idiot.~ */
  IF ~~ THEN EXTERN ~SPHURG~ 9
END

IF ~~ THEN BEGIN 7 // from:
  SAY #33628 /* ~Hurg! It belongs to the city! It's not ours to sell!~ */
  IF ~~ THEN EXTERN ~SPHURG~ 11
END

IF ~~ THEN BEGIN 8 // from:
  SAY #33631 /* ~Yeah, you have a pretty weird sense of humor. 1,000 gold is more than I ever seen. Get lost, funny<PRO_MANWOMAN>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #33634 /* ~That's just great! Now we're gonna be in it up to our elbows! We sold city property! They gonna make us disappear like Bene!~ */
  IF ~~ THEN EXTERN ~SPHURG~ 15
END

IF ~~ THEN BEGIN 10 // from:
  SAY #33636 /* ~Yeah, so get outta here before we get in trouble. Yeesh, you'd think we didn't have things to do.~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 11 // from:
  SAY #33639 /* ~You'd better have a good reason for bothering us again.~ */
  IF ~~ THEN REPLY #33640 /* ~Sorry, I'll be going now.~ */ GOTO 3
  IF ~~ THEN REPLY #33641 /* ~I was going to offer you 50 gold to buy the sword we talked of.~ */ EXTERN ~SPHURG~ 7
  IF ~~ THEN REPLY #33642 /* ~I was going to offer 200 gold for the sword we talked of.~ */ EXTERN ~SPHURG~ 10
  IF ~~ THEN REPLY #33643 /* ~I was wondering if you had found a sword with spiderlike etchings on it?~ */ EXTERN ~SPHURG~ 4
END
