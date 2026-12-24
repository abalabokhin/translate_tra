// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FLAMGATE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FLAMGATE~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #32159 /* ~О как, приветствую. Я не видел тут никого уже... целую вечность! Думаю, так и должно быть, учитывая, что этим проходом пользоваться больше нельзя... и мне строго настрого приказали за этим следить. А тебе, наверное, лучше пойти своей дорогой.~ */
  IF ~~ THEN EXIT
END
