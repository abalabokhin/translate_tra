// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : KRYLA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~KRYLA~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #21833 /* ~О, пожалуйста, помоги мне! Они убили бедного Джондала.~ */
  IF ~~ THEN REPLY #21855 /* ~Кто убил Джондала?~ */ GOTO 1
  IF ~~ THEN REPLY #21857 /* ~Если Джондал мертв, значит, он был слаб и не должен был появляться на этот свет.~ */ GOTO 3
  IF ~~ THEN REPLY #21859 /* ~Я помогу тебе, милая девушка. Покажи, где произошло нападение.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #21836 /* ~Волкоподобные. Они напали на нас, пока мы искали коренья в лесу. Пожалуйста, отомсти за моего Джондала. Он был так молод...~ */
  IF ~~ THEN REPLY #21863 /* ~Молод и глуп, судя по всему. Возвращайся в деревню, девочка, надеюсь, ты выучила урок.~ */ GOTO 3
  IF ~~ THEN REPLY #21865 /* ~И отмщение свершится, миледи. Ведите!~ */ GOTO 2
  IF ~~ THEN REPLY #21866 /* ~У меня слишком много дел, чтобы потакать фантазиям маленькой девочки. Уходи!~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.2 1.1
  SAY #21839 /* ~Они там. Пожалуйста, убей их, мне так страшно.~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
MoveToPoint([3235.1798])
SetGlobal("KrylaMove","GLOBAL",1)
DialogueInterrupt(TRUE)
~ UNSOLVED_JOURNAL #27221 /* ~Убийство Джондала
Мне встретилась женщина, которая утверждала, что некто по имени Джондал попал в засаду и был убит волкоподобными тварями. Я найду их и прослежу, чтобы правосудие свершилось!~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.1 1.0 1.2
  SAY #21842 /* ~Ты ужасное создание!~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
MoveToPoint([3235.1798])
SetGlobal("KrylaMove","GLOBAL",1)
DialogueInterrupt(TRUE)
~ EXIT
END

IF ~  Global("KrylaMove","GLOBAL",1)
~ THEN BEGIN 4 // from:
  SAY #21848 /* ~Джондал! Я привела тебе угощение.~ */
  IF ~~ THEN DO ~CreateCreature("JONDALW",[3027.1690],S)
SetGlobal("KrylaMove","GLOBAL",2)
EraseJournalEntry(27221)
ForceSpell(Myself,WOLFWERE_CHANGE)
~ SOLVED_JOURNAL #27222 /* ~Убийство Джондала
Засада! Не могу поверить, что я попался на такую уловку! Джондал оказался одним из них. Эта женщина привела меня прямо в засаду.~ */ EXIT
END
