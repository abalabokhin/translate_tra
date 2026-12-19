// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SBCUST01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SBCUST01~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #23599 /* ~"Oh, me mother went a'sailin',
and she became a captain too.
She pulled her mate o'er her knees
and spanked 'im black an' blue!"~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #23603 /* ~"The mate then ran ashore on leave
and cried an' cried all day,
said me mother was an orc,
an' that she'd have t' pay!"~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #23613 /* ~"The mate then roused up all th' crew,
an' they cried out for 'er head,
but me mother, she's a smart one;
she jus' winked 'er eye an' said,"~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #23614 /* ~"Johnny, ye're a dumb one;
does ye think that I was blind?
If ye hadn't given reason,
I'd ne'er spanked yer sore behind."~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #23630 /* ~"When the winds picked up an' tossed the ship
from yonder to an' fore,
ye went an' screamed jus' like a girl
an' forgot yer sailor lore."~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #23631 /* ~"Because when ye are a sailor,
ye put other thoughts behind.
Ye gives the ship yer courage,
and ye pays yer fear no mind."~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #23632 /* ~"Well, the crew all did agree with her;
they threw Johnny o'erboar',
and that's why you'll hear Johnny cryin'
when the winds they start to roar!"~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #23637 /* ~"An' that's why you'll hear Johnny cryyyyyin'
when the wiiiinds they start tooooo roooaaar!"~ */
  IF ~~ THEN EXIT
END

IF ~True()~ THEN BEGIN 8 // from:
  SAY #2589 /* ~Excuse me, mate, I've got t' get meself another ale, I does.~ */
  IF ~~ THEN EXIT
END
