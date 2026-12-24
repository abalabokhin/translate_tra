// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDXZARJ.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDXZARJ~

IF ~~ THEN BEGIN 0 // from:
  SAY #59589 /* ~Ну, я явно проводил время с не теми мертвыми, <CHARNAME>. Твой опыт сильно отличается от моего.~ */
  IF ~~ THEN EXTERN ~BDMUMMY~ 26
END

IF ~~ THEN BEGIN 1 // from:
  SAY #57757 /* ~О, нет, здесь ещё осталось так много тех, кого можно уничтожить. Подходи! Я тебе покажу!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #57765 /* ~Это сильно зависит от склепа, в котором ты гниёшь...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #57795 /* ~Ты знаешь, что <PRO_HESHE> прав. Я видел разбитых людей, некоторых из моих лучших друзей, разорванных в клочья и кровавые куски, а ты совсем не такая, как они. Пока.~ */
  IF ~~ THEN EXTERN ~BDKORLAS~ 22
END

IF ~~ THEN BEGIN 4 // from:
  SAY #66296 /* ~<CHARNAME> не знает волшебного слова - его ум не в состоянии его запомнить. Это наверняка свело бы его с ума... ЧОКНУТЫЙ! ХА-ХА-ХА-ХА!~ */
  IF ~~ THEN EXIT
END
