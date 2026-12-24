// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : AGNASI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~AGNASI~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 2 1 even though they appear after this state */
~  True()
~ THEN BEGIN 0 // from:
  SAY #15225 /* ~Пусть удача Леди сопутствует тебе.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  Global("HelpGhorak","GLOBAL",1)
PartyHasItem("MISC81")
~ THEN BEGIN 1 // from:
  SAY #15226 /* ~Череп Керефа... Когда-то давно он был здесь жрецом и получил от Тиморы великое благословение. Возможно, даже слишком великое. Многие стали завидовать ему... Он нажил себе множество врагов... Однажды ночью мы обнаружили его мертвым, его тело было истерзано, а голова отсутствовала. Убийцу так и не нашли. Никто не ответил за это. Было бы лучше, если бы убийцу отдали на суд Тиморе. Возможно, это часть ее прощения, не так ли? Да пребудет с тобой удача Тиморы, незнаком<MALEFEMALE>. Найди Горака, теперь он должен быть исцелен от своего недуга.~ */
  IF ~~ THEN DO ~SetGlobal("HelpAgnasia","GLOBAL",1)
TakePartyItem("MISC81")
AddexperienceParty(1000)
ReputationInc(1)
~ UNSOLVED_JOURNAL #27129 /* ~Горак Болезненный
Теперь, когда череп Керефа находится у последователей Тиморы, проклятие с Горака должно быть снято. Мне надо поскорее навестить его и проверить это.~ */ EXIT
END

IF WEIGHT #1 ~  False()
~ THEN BEGIN 2 // from:
  SAY #15227 /* ~Да проклянет тебя Тимора!~ */
  IF ~~ THEN EXIT
END
