// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SHOPGE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SHOPGE~

IF ~~ THEN BEGIN 0 // from:
  SAY #14135 /* ~Is there a healer about?~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~RandomNum(5,1)
~ THEN BEGIN 1 // from:
  SAY #14138 /* ~Hm. I suppose you could try the Copper Coronet. Someone like you might appreciate that sort of place, even if it is in the slums.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~RandomNum(5,2)
~ THEN BEGIN 2 // from:
  SAY #14139 /* ~I would try the Adventure Mart, if I were you. It's in the promenade here... check your map.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~RandomNum(5,3)
~ THEN BEGIN 3 // from:
  SAY #14140 /* ~You shouldn't show too much interest in magic here if you know what's good for you. The Adventure Mart might prove useful for you; try there.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~RandomNum(5,4)
~ THEN BEGIN 4 // from:
  SAY #14141 /* ~You are in need of healing? Oh, my. There is a church of Ilmater here in the promenade on the north tiers. Look on your map and you'll find it.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~RandomNum(5,5)
~ THEN BEGIN 5 // from:
  SAY #14142 /* ~Those Shadow Thieves seem t' be everywhere, don't they?~ */
  IF ~~ THEN DO ~~ EXIT
END
