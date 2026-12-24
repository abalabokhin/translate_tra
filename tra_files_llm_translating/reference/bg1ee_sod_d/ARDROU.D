// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : ARDROU.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~ARDROU~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #15515 /* ~Пожалуйста, помоги мне! Я не знаю, к кому еще обратиться. Мой малыш играл на заброшенном маяке к северо-западу отсюда, когда целая стая воргов окружила его. Пожалуйста, просто прогони их, чтобы я могла уговорить сына спуститься. Времени совсем мало!~ */
  IF ~~ THEN UNSOLVED_JOURNAL #26851 /* ~Ребенок на маяке
Не могу долго писать, поскольку мне пришлось столкнуться с чрезвычайной ситуацией: к западу отсюда ворги окружили заброшенный маяк, и несчастный сын Ардруин оказался в ловушке. Пусть Тимора благословит крестьян этих земель, ведь их жизнь никогда не была легкой.~ */ EXIT
END

IF ~  GlobalLT("WorgsDead","GLOBAL",3)
~ THEN BEGIN 1 // from:
  SAY #15516 /* ~На северо-западе! Это недалеко!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("WorgsDead","GLOBAL",3)
~ THEN BEGIN 2 // from:
  SAY #15517 /* ~Большое спасибо. Наверное, тебя он испугался не меньше, чем воргов. Я уговорю его спуститься, как только ты уйдешь. Вот, это все деньги, что мой муж выручил на рынке за прошлую неделю, возьми их. Жизнь моего сына стоит гораздо больше.~ */
  IF ~~ THEN DO ~GivePartyGold(60)
AddexperienceParty(500)
ReputationInc(1)
IncrementGlobal("WorgsDead","GLOBAL",1)
EraseJournalEntry(26851)
~ SOLVED_JOURNAL #26852 /* ~Ребенок на маяке
Мне было очень стыдно их брать, но Ардруин всучила свои последние 60 золотых монет прямо мне в руки. По крайней мере, ее сын теперь в безопасности, хотя кошмары, безусловно, еще долгое время будут удерживать его вдали от старого заброшенного маяка. Увы, но тьма навсегда лишила ребенка беззаботного детства.~ */ EXIT
END

IF ~  Global("WorgsDead","GLOBAL",4)
~ THEN BEGIN 3 // from:
  SAY #15518 /* ~Я буду молиться за тебя каждый вечер.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 4 // from:
  SAY #15519 /* ~*рыдает*. Бесполезно... Теперь нам всем конец!~ */
  IF ~~ THEN EXIT
END
