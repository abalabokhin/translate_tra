// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DADROW18.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DADROW18~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #57436 /* ~Greetings to you, <MALEFEMALE>. You like the look of my ship? A fine astral vessel. Been working the flows since I hijacked this rig in Krynnspace twenty years ago.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #57437 /* ~Just came back from raiding a gnomish sloop myself. Fair booty, although the ship took more damage than expected. Ah, after some repairs, she'll be fine.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #57438 /* ~You the adventuring sort, <MALEFEMALE>? If you're still in Ust Natha in a month or so, maybe you'll join up? Because of those infernal gnomes, I could use the extra crew.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #57439 /* ~Think about it anyway. Next trip is out to Colia, and it's quite a sight.~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedToGT(0)
RandomNum(7,1)~ THEN BEGIN 4 // from:
  SAY #57440 /* ~I do a lot of my sailing underground; it is a surprisingly advantageous to fly at an eye tyrant silently from above. A glorious battle to honor Lolth, that is.~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedToGT(0)
RandomNum(7,2)~ THEN BEGIN 5 // from:
  SAY #57441 /* ~Have you ever seen Toril from the skies? Many drow don't agree, but the view is superb. It took years to adjust... Now the Underdark feels alien at times.~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedToGT(0)
RandomNum(7,3)~ THEN BEGIN 6 // from:
  SAY #57442 /* ~Had a run-in with the Imperial Elven Fleet once. Blasted man-of-war chased me for a week through the Greyflow before we lost it, Lolth be praised.~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedToGT(0)
RandomNum(7,4)~ THEN BEGIN 7 // from:
  SAY #57443 /* ~Hah! Met a Shou dragonship last year. Fools had never seen drow—thought we were surface elves! Taught them a lesson... not that they lived to benefit, of course.~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedToGT(0)
RandomNum(7,5)~ THEN BEGIN 8 // from:
  SAY #57444 /* ~Three quick runs to Anadia and I swear you'll have halfling slaves to feed driders for a century. The Spider Queen visited me herself once... I kid you not.~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedToGT(0)
RandomNum(7,6)~ THEN BEGIN 9 // from:
  SAY #57445 /* ~Excuse me if I seem edgy; the Handmaidens are suspicious because I'm used to the surface. The Underdark isn't my home as much as Realmspace is, you see.~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedToGT(0)
RandomNum(7,7)~ THEN BEGIN 10 // from:
  SAY #57446 /* ~Time to get back to work on the ship. Materials are rare and fuel even more so. The life of a Spelljammer is never easy... hah... especially for a drow.~ */
  IF ~~ THEN EXIT
END
