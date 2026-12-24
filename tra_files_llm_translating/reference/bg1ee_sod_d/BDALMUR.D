// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDALMUR.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDALMUR~

IF ~  Global("bd_phossey_plot","global",2)
~ THEN BEGIN 0 // from:
  SAY #38119 /* ~А? А ты кто?~ */
  IF ~~ THEN REPLY #38120 /* ~Я <CHARNAME>. Я здесь чтобы помочь.~ */ EXTERN ~BDPHOSSE~ 9
  IF ~~ THEN REPLY #38121 /* ~Торсин де Ленси прислал меня помочь тебе со стеной. Я <CHARNAME>.~ */ DO ~SetGlobal("bd_phossey_plot","global",3)
~ EXTERN ~BDPHOSSE~ 9
  IF ~  GlobalLT("bd_explosives_plot","global",5)
~ THEN REPLY #38122 /* ~А, не важно. Что ты здесь делаешь?~ */ DO ~SetGlobal("bd_phossey_plot","global",3)
~ EXTERN ~BDPHOSSE~ 11
  IF ~  !GlobalLT("bd_explosives_plot","global",5)
~ THEN REPLY #38122 /* ~А, не важно. Что ты здесь делаешь?~ */ DO ~SetGlobal("bd_phossey_plot","global",3)
~ EXTERN ~BDPHOSSE~ 9
END

IF ~  Global("bd_phossey_plot","global",3)
~ THEN BEGIN 1 // from:
  SAY #38158 /* ~Берегись стрел!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_phossey_plot","global",4)
~ THEN BEGIN 2 // from:
  SAY #38161 /* ~Стена сама себя не обрушит, знаешь ли.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_phossey_plot","global",7)
~ THEN BEGIN 3 // from:
  SAY #38174 /* ~Если уж вы собираетесь болтаться здесь, то почему бы не принести немного пользы? Идите и охраняйте пролом — не хватало еще, чтобы освободители блокировали наш проход.~ */
  IF ~~ THEN EXIT
END
