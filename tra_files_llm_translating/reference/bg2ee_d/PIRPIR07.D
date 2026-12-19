// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PIRPIR07.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PIRPIR07~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #48057 /* ~Aye, mate, bend yer ear fer a secon'... Whaddaya call a fish wit' no eyes?~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #48058 /* ~Fssshhh! Har, har, har, ye're a landlubber if e'er I saw one, mate!~ */
  IF ~~ THEN EXIT
END
