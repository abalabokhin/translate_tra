// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDBTEAM.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDBTEAM~

IF ~  OR(3)
Name("bdteam11",Myself)
Name("bdteam12",Myself)
Name("bdteam13",Myself)
~ THEN BEGIN 0 // from:
  SAY #62608 /* ~Мои лучники в твоём распоряжении. Просто покажи цель.~ */
  IF ~~ THEN EXIT
END

IF ~  OR(3)
Name("bdteam21",Myself)
Name("bdteam22",Myself)
Name("bdteam23",Myself)
~ THEN BEGIN 1 // from:
  SAY #62611 /* ~Освободительный поход будет сломлен! Их магия не устоит против нашей стали!~ */
  IF ~~ THEN EXIT
END

IF ~  OR(4)
Name("bdteam31",Myself)
Name("bdteam32",Myself)
Name("bdteam33",Myself)
Name("bdteam34",Myself)
~ THEN BEGIN 2 // from:
  SAY #62613 /* ~Мой кинжал жаждет крови освободителей. Давай сделаем это.~ */
  IF ~~ THEN EXIT
END

IF ~  OR(3)
Name("bdteam41",Myself)
Name("bdteam42",Myself)
Name("bdteam43",Myself)
~ THEN BEGIN 3 // from:
  SAY #62615 /* ~Мы обрушим шквал огня на врагов Врат Балдура!~ */
  IF ~~ THEN EXIT
END

IF ~  Name("bdteam51",Myself)
~ THEN BEGIN 4 // from:
  SAY #63892 /* ~Святой металл, святая задница...~ */
  IF ~~ THEN EXIT
END

IF ~  OR(2)
Name("bdteam52",Myself)
Name("bdteam53",Myself)
~ THEN BEGIN 5 // from:
  SAY #63890 /* ~Выше топор, друг.~ */
  IF ~~ THEN EXIT
END
