// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFIST60.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFIST60~

IF ~  AreaCheck("bd6000")
Global("bd_sewers_interceptions","bd6000",0)
NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #39590 /* ~Канализация когда-то успешно использовалась для побега от правосудия убийцей Саревоком, но тебе вряд ли так повезет.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sewers_interceptions","bd6000",1)
~ EXIT
END

IF ~  AreaCheck("bd6000")
Global("bd_sewers_interceptions","bd6000",1)
NumTimesTalkedTo(0)
~ THEN BEGIN 1 // from:
  SAY #39594 /* ~Я проучу тебя, предате<PRO_SONDAUGHTER>... Ты выбрал<PRO_HIMHER> подходящее место для смерти!~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd6000")
Global("bd_sewers_interceptions","bd6000",2)
NumTimesTalkedTo(0)
~ THEN BEGIN 2 // from:
  SAY #39601 /* ~Пробираешься через помои, чтобы избежать правосудия Врат Балдура? На самом деле ты не отличаешься от Саревока, ведь так?~ */
  IF ~~ THEN DO ~SetGlobal("bd_sewers_interceptions","bd6000",3)
~ EXIT
END

IF ~  AreaCheck("bd6000")
Global("bd_sewers_interceptions","bd6000",3)
NumTimesTalkedTo(0)
~ THEN BEGIN 3 // from:
  SAY #39602 /* ~Это месть за Сильвершилд! Умри!~ */
  IF ~~ THEN DO ~SetGlobal("bd_sewers_interceptions","bd6000",4)
~ EXIT
END
