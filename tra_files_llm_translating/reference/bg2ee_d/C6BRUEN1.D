// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : C6BRUEN1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~C6BRUEN1~

IF ~~ THEN BEGIN 0 // from:
  SAY #53296 /* ~Come, now, Drizzt... If this be the dire bandit who jumped ye while ye fought the gnolls, then let us dispatch <PRO_HIMHER> and be back to the Ten Towns, where we be truly needed.~ */
  IF ~!IsValidForPartyDialog("Korgan")
!IsValidForPartyDialog("Edwin")~ THEN EXTERN ~C6CATTI1~ 0
  IF ~IsValidForPartyDialog("Korgan")~ THEN EXTERN ~KORGANJ~ 135
  IF ~!IsValidForPartyDialog("Korgan")
IsValidForPartyDialog("Edwin")~ THEN EXTERN ~EDWINJ~ 118
END

IF ~~ THEN BEGIN 1 // from: 3.2 4.3
  SAY #53317 /* ~See?! I told ye, Drizzt... this be scum an' nothing more! Let us lance the boil where <PRO_HESHE> stands!~ */
  IF ~~ THEN EXTERN ~C6DRIZZ1~ 5
END

IF ~~ THEN BEGIN 2 // from:
  SAY #53339 /* ~It seems that be the way of it, Wulfgar, me boy. Hah! We've faced hellspawn an' worse in our time... perhaps yer git here needs a comeuppance at our hands, Drizzt.~ */
  IF ~~ THEN EXTERN ~C6DRIZZ1~ 9
END

IF ~~ THEN BEGIN 3 // from:
  SAY #53368 /* ~Har! I likes it, I does! You there, <PRO_RACE>... I suggest ye gets down on yer knees quickly and spill yer apology to our friend Drizzt. Come, now... I won't give ye long to do it.~ */
  IF ~~ THEN REPLY #53369 /* ~(down on knees) Very well, if that's how it must be. I apologize to you, Drizzt Do'Urden... for my mistake in attacking you and taking your equipment. I apologize sincerely.~ */ GOTO 4
  IF ~~ THEN REPLY #53370 /* ~I apologize to the drow, and I mean it... but I will not abase myself before anyone.~ */ EXTERN ~C6DRIZZ1~ 23
  IF ~~ THEN REPLY #53371 /* ~Forget it! I'd rather kill you than put up with such ridicule!~ */ GOTO 1
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #53372 /* ~"And I apologize fer bein' an evil worm, an' I promise not to waylay innocent travelers any more..."~ */
  IF ~~ THEN REPLY #53373 /* ~And... I apologize for being an evil worm, and I promise not to waylay innocent travelers any more.~ */ EXTERN ~C6DRIZZ1~ 23
  IF ~~ THEN REPLY #53374 /* ~Yes, yes, that. What the dwarf said.~ */ EXTERN ~C6DRIZZ1~ 23
  IF ~~ THEN REPLY #53375 /* ~I'm NOT going to say such a thing.~ */ EXTERN ~C6DRIZZ1~ 23
  IF ~~ THEN REPLY #53377 /* ~Do not be absurd! I'd rather kill you all than be subject to such derision!~ */ GOTO 1
END

IF ~~ THEN BEGIN 5 // from:
  SAY #53423 /* ~Blast it, boy, I may be old, but me memory has not left me head just yet! And we would not even have to look for it had Wulfgar not knocked it out of me hand!~ */
  IF ~~ THEN EXTERN ~C6WULF1~ 2
END

IF ~~ THEN BEGIN 6 // from:
  SAY #53425 /* ~But ye did, me boy! Ye were not looking where ye were flying about in the battle, and I were too distracted by the trolls to run after it. And then I forgot that ye even did it, after.~ */
  IF ~~ THEN EXTERN ~C6CATTI1~ 3
END

IF ~~ THEN BEGIN 7 // from:
  SAY #53427 /* ~He be wondering whether I have a wit left in me head, girl! And I tell ye we'll find me hammer soon enough; I'll not leave it fer goblins to steal. Hmph.~ */
  IF ~~ THEN EXTERN ~C6REGIS1~ 2
END

IF ~~ THEN BEGIN 8 // from:
  SAY #53429 /* ~One more comment on me hammer, Rumblebelly, and ye'll be the first it squishes when I gets it back!~ */
  IF ~~ THEN EXTERN ~C6DRIZZ1~ 40
END

IF ~~ THEN BEGIN 9 // from:
  SAY #53439 /* ~Blast ye, Drizzt, me hammer be not PINK!~ */
  IF ~~ THEN EXTERN ~C6REGIS1~ 3
END

IF ~~ THEN BEGIN 10 // from:
  SAY #53441 /* ~It be RED! RED, I tell ye! Call it pink again, halfling, and ye'll have yerself a one-way ticket to the Abyss!~ */
  IF ~~ THEN EXTERN ~C6WULF1~ 3
END

IF ~~ THEN BEGIN 11 // from:
  SAY #53446 /* ~Moradin's breath! It must be about here somewhere!~ */
  IF ~~ THEN EXTERN ~C6DRIZZ1~ 46
END

IF ~~ THEN BEGIN 12 // from:
  SAY #53447 /* ~See? I told ye all I have not lost me wits! It be close, just as I've been saying all along!~ */
  IF ~~ THEN EXTERN ~C6DRIZZ1~ 46
END
