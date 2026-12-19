// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FFSLEEP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FFSLEEP~

IF ~RandomNum(4,1)
~ THEN BEGIN 0 // from:
  SAY #10163 /* ~I see another of your foul and silent moods has swept over you. So be it, I shall not chatter away to one who cares not enough to even listen.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~RandomNum(4,2)
~ THEN BEGIN 1 // from:
  SAY #10164 /* ~Once I have settled things with my Lady Maria, I shall await you at my guild house. ~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~RandomNum(4,3)
~ THEN BEGIN 2 // from:
  SAY #10169 /* ~But I refused. I was disgusted with my queen, so I cursed my mother and endangered my House. In my naivete, I thought that I would survive after my actions.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~RandomNum(4,4)
~ THEN BEGIN 3 // from:
  SAY #10170 /* ~But... you obviously did survive. What happened next?~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
