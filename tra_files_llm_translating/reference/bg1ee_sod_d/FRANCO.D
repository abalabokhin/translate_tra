// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FRANCO.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FRANCO~

IF ~  False()
~ THEN BEGIN 0 // from:
  SAY #20558 /* ~Бедняга Эльтан. Знаешь, что я слышал? Моя сестра дружит с горничной герцога, и она сказала, что Эльтан при смерти! При нём постоянно находится целитель, но герцогу так и не становится лучше. Целителя зовут Рашад, и хотя никто не сомневается в его добрых намерениях, она говорит, что он... ну... какой-то странный.~ */
  IF ~~ THEN EXIT
END
