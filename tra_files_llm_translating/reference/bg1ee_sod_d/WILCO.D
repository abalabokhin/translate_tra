// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : WILCO.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~WILCO~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #17943 /* ~Я должен добраться до Амна, должен! Врата Балдура требуют от них прекратить нападения на торговые караваны. Я доставляю послания очень быстро и четко, но последнее из того, что я слышал, Амн требует того же от Врат Балдура! Похоже, кто-то что-то напутал, но думать — это не мое дело. Надо бежать!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
