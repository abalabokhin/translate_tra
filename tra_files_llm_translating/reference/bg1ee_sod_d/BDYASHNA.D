// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDYASHNA.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDYASHNA~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #54963 /* ~Мы сделали это! Мы внутри!~ */
  IF ~~ THEN EXTERN ~BDKAG~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #54966 /* ~Мы не одни. Ты! Что ты тут делаешь? Это наше место. Мы присматривали его неделями!~ */
  IF ~~ THEN REPLY #54967 /* ~Вы грабители?~ */ EXTERN ~BDKAG~ 1
  IF ~  OR(2)
Race(Player1,ELF)
Race(Player1,HALF_ELF)
~ THEN REPLY #54968 /* ~Вот и продолжали бы смотреть. Убирайтесь отсюда, пока ещё можете.~ */ EXTERN ~BDSETHYL~ 2
  IF ~  !Race(Player1,ELF)
!Race(Player1,HALF_ELF)
~ THEN REPLY #54968 /* ~Вот и продолжали бы смотреть. Убирайтесь отсюда, пока ещё можете.~ */ EXTERN ~BDSETHYL~ 1
  IF ~  Class(Player1,THIEF_ALL)
OR(2)
Race(Player1,ELF)
Race(Player1,HALF_ELF)
~ THEN REPLY #62624 /* ~Вы следили за ним в течение нескольких недель, и решили ограбить только сейчас, когда почти всё разобрано подчистую? Кто придумал такую блестящую схему?~ */ EXTERN ~BDSETHYL~ 2
  IF ~  Class(Player1,THIEF_ALL)
!Race(Player1,ELF)
!Race(Player1,HALF_ELF)
~ THEN REPLY #62624 /* ~Вы следили за ним в течение нескольких недель, и решили ограбить только сейчас, когда почти всё разобрано подчистую? Кто придумал такую блестящую схему?~ */ EXTERN ~BDSETHYL~ 1
  IF ~~ THEN REPLY #54969 /* ~И что теперь? Возможно, мы могли бы работать вместе.~ */ EXTERN ~BDSETHYL~ 0
END

IF ~~ THEN BEGIN 2 // from:
  SAY #57273 /* ~Возможно он спит в золоте! И ЕСТ его! Он хочет избавиться от этого. Всего этого. Для нас. Только нас. Понятно?~ */
  IF ~~ THEN EXTERN ~BDSETHYL~ 1
  IF ~  OR(2)
Race(Player1,ELF)
Race(Player1,HALF_ELF)
~ THEN EXTERN ~BDSETHYL~ 2
END
