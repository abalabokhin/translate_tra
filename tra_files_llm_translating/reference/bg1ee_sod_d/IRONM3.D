// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : IRONM3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~IRONM3~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 3 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7658 /* ~Эй, поглядите-ка, у нас пополнение. Полагаю, ты везешь дополнительные припасы из Ордулина. Если ищешь Риелтара или Бруноса, здесь тебе их не найти. Они оба отбыли в Кендлкип по какому-то важному делу.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 3 even though they appear after this state */
~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #7659 /* ~Может, перестанешь меня беспокоить?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 3 even though they appear after this state */
~  NumberOfTimesTalkedTo(2)
~ THEN BEGIN 2 // from:
  SAY #7660 /* ~Если тебе нужно с кем-нибудь поговорить, побеседуй с Ларносом в соседней комнате.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
CheckStatGT(Myself,24,GOLD)
~ THEN BEGIN 3 // from:
  SAY #7661 /* ~Эй, <GIRLBOY>, почему бы тебе не взять эти 25 золотых и не уйти? Желаю приятно провести время.~ */
  IF ~~ THEN DO ~GivePartyGold(25)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #9209 /* ~Тебе здесь не место! Убирайся, или я вышвырну тебя отсюда!~ */
  IF ~~ THEN EXIT
END
