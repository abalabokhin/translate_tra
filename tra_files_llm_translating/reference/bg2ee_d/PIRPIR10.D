// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PIRPIR10.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PIRPIR10~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #48071 /* ~What do ya do wit' a drunken sailor?
What do ya do wit' a drunken sailor?
What do ya do wit' a drunken sailor
Er-lye in the marnin'?~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedTo(1)~ THEN BEGIN 1 // from:
  SAY #48072 /* ~Put 'im in the lockup till 'e's sober!
Put 'im in the lockup till 'e's sober!
Put 'im in the lockup till 'e's sober,
Er-lye in the marnin'!~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedTo(2)~ THEN BEGIN 2 // from:
  SAY #48073 /* ~Strap 'im to the anchor an' throw 'im over!
Strap 'im to the anchor an' throw 'im over!
Strap 'im to the anchor an' throw 'im over,
Er-lye in the marnin'!~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedTo(3)~ THEN BEGIN 3 // from:
  SAY #48074 /* ~Strip 'im to 'is skivvies an' piss all over!
Strip 'im to 'is skivvies an' piss all over!
Strip 'im to 'is skivvies an' piss all over,
Er-lye in the marnin'!~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedTo(4)~ THEN BEGIN 4 // from:
  SAY #48075 /* ~Stuff 'im in a crate an' send 'im to 'is mother!
Stuff 'im in a crate an' send 'im to 'is mother!
Stuff 'im in a crate an' send 'im to 'is mother
Er-lye in the marnin'!~ */
  IF ~~ THEN DO ~SetNumTimesTalkedTo(0)~ EXIT
END
