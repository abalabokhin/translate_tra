// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : WASLEEP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~WASLEEP~

IF ~RandomNum(2,1)
~ THEN BEGIN 0 // from:
  SAY #10167 /* ~As is custom among the drow, the weak become the prey of the faithful. A lesser House jumped at the opportunity and began a war with ours.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~RandomNum(2,2)
~ THEN BEGIN 1 // from:
  SAY #10168 /* ~Lolth was pleased at the House's aggression... and ours had to fight twice as hard to survive and regain Lolth's favor. ~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
