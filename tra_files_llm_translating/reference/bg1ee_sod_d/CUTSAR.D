// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : CUTSAR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~CUTSAR~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #13822 /* ~А ты проницателен для старика. Ты знаешь, почему я здесь. Отдай мне свое приемное дитя, и никто не пострадает. Если будешь сопротивляться, расстанешься с жизнью!~ [SAREV10] */
  IF ~~ THEN EXTERN ~CUTGOR~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #13823 /* ~Мне жаль, что ты так думаешь, старик.~ [SAREV11] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("ch1cut04")
~ EXIT
END
