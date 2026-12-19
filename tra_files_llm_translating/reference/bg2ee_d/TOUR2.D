// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TOUR2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TOUR2~

IF ~~ THEN BEGIN 0 // from:
  SAY #14598 /* ~And the ride was so terribly bumpy and uncomfortable. I won't be able to sleep for a week, alas.~ */
  IF ~~ THEN EXTERN ~TOUR1~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #14608 /* ~Harrold! How can you say such a thing? I was absolutely terrified!~ */
  IF ~~ THEN EXTERN ~TOUR1~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #14612 /* ~We could have been struck by lightning! Or fire! It was horrendous!~ */
  IF ~~ THEN EXTERN ~TOUR1~ 3
END

IF ~~ THEN BEGIN 3 // from:
  SAY #14614 /* ~Nevertheless, I was mortified. Those poor men in black that he was fighting with! Such terrible violence! And now we have nothing to do but head home once again. *sigh*~ */
  IF ~~ THEN EXTERN ~TOUR1~ 4
END

IF ~~ THEN BEGIN 4 // from:
  SAY #14616 /* ~Harrold! Another quip like that and you'll be making the ride alone!~ */
  IF ~~ THEN EXTERN ~TOUR1~ 5
END

IF ~NumTimesTalkedTo(0)
!Dead("KalahIllusion")
!Dead("Tour1")
!StateCheck("Tour1",STATE_SLEEPING)
See("Tour1")~ THEN BEGIN 5 // from:
  SAY #14619 /* ~I don't care what happened to close down this circus. We came from out of town to see it, and we're not leaving until these guards let us in!~ */
  IF ~~ THEN EXTERN ~TOUR1~ 7
END

IF ~~ THEN BEGIN 6 // from:
  SAY #14621 /* ~Absolutely not! I want to know what's going on! I demand answers!~ */
  IF ~~ THEN EXTERN ~TOUR1~ 8
END

IF ~~ THEN BEGIN 7 // from:
  SAY #14623 /* ~I heard that, Harrold! NOT ANOTHER WORD.~ */
  IF ~~ THEN EXIT
END

IF ~!Dead("KalahIllusion")
!Dead("Tour1")
!StateCheck("Tour1",STATE_SLEEPING)
See("Tour1")~ THEN BEGIN 8 // from:
  SAY #14624 /* ~The next words I want to hear will come from those guards letting us in.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #19640 /* ~Yes, now our trip won't have been a waste at all!~ */
  IF ~~ THEN EXIT
END

IF ~Dead("KalahIllusion")
!Dead("Tour1")
!StateCheck("Tour1",STATE_SLEEPING)
See("Tour1")~ THEN BEGIN 10 // from:
  SAY #19641 /* ~I think what you've done is SO heroic!~ */
  IF ~~ THEN EXIT
END

IF ~OR(3)
Dead("tour1")
StateCheck("tour1",STATE_SLEEPING)
!See("tour1")~ THEN BEGIN 11 // from:
  SAY #58501 /* ~Leave me be! I want my husband!~ */
  IF ~~ THEN EXIT
END
