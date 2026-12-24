// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BIP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BIP~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 1 even though they appear after this state */
~  True()
~ THEN BEGIN 0 // from:
  SAY #20682 /* ~Приветствую. Мне жаль, но я вынужден попросить тебя уйти. Все покинули поместье и оплакивают смерть Энтара Сильвершилда. Очень грустно, что такой великий человек погиб в самом цвете сил. Что за злое существо могло убить его?~ */
  IF ~~ THEN EXIT
  IF ~  Global("bd_spoken_bip","LOCALS",0)
IsValidForPartyDialogue("Skie")
~ THEN DO ~SetGlobal("bd_spoken_bip","LOCALS",1)
~ EXTERN ~SKIEJ~ 11
END

IF WEIGHT #0 ~  NumTimesTalkedTo(0)
IsGabber("Skie")
~ THEN BEGIN 1 // from:
  SAY #32854 /* ~Ски? Но... Ты жива! Хвала богам. Твой отец так беспокоился... О, нет. Мне так жаль, Ски. Честно. Пойдем, дорогая, позволь я отведу тебя к твоей семье. Они очень хотели бы тебя видеть.~ */
  IF ~~ THEN DO ~SetGlobal("bd_spoken_bip","LOCALS",1)
~ EXTERN ~SKIEJ~ 12
END
