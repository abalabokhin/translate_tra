// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FALDOR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FALDOR~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 6 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN BEGIN 0 // from:
  SAY #777 /* ~Злоумышленники засоряют леса дымом и мусором, и всё из-за тщетных поисков металла, железа. Ты присоединишься ко мне в моей миссии? Я собираюсь уничтожить этих негодяев из Железного Трона. Идем со мной, их форт находится к востоку отсюда.~ */
  IF ~  GlobalGT("chapter","GLOBAL",4)
~ THEN REPLY #32860 /* ~С фортом уже покончено, а вот с Железным Троном еще предстоит разобраться. Ты по-прежнему хочешь примкнуть ко мне?~ */ DO ~EraseJournalEntry(27470)
~ GOTO 9
  IF ~  GlobalLT("chapter","GLOBAL",5)
~ THEN REPLY #782 /* ~Конечно, я помогу тебе.~ */ GOTO 3
  IF ~  GlobalLT("chapter","GLOBAL",5)
~ THEN REPLY #783 /* ~Нет.~ */ DO ~EraseJournalEntry(27470)
~ GOTO 2
  IF ~  GlobalGT("chapter","GLOBAL",4)
~ THEN REPLY #783 /* ~Нет.~ */ DO ~EraseJournalEntry(27470)
~ GOTO 2
END

IF WEIGHT #2 /* Triggers after states #: 6 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN BEGIN 1 // from:
  SAY #778 /* ~Уходи прочь, градожите<SONDAUGHTER>. Предупреждаю тебя, если ты имеешь хоть какое-то отношение к тем, кто загрязняет этот лес в поисках железа, я заставлю тебя страдать.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.2 0.3
  SAY #779 /* ~Я разочарована твоим равнодушием к страданиям этого леса.~ */
  IF ~  GlobalLT("chapter","GLOBAL",5)
~ THEN UNSOLVED_JOURNAL #27059 /* ~Тайная база в Клоаквуде
Девушка по имени Фалдорн сказала мне, что база Железного Трона находится на востоке.~ */ EXIT
  IF ~  GlobalGT("chapter","GLOBAL",4)
~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.1
  SAY #780 /* ~Ты поможешь мне?! Давай отыщем тех, кто отравляет наши леса. Быстрее! Их следует наказать как можно скорее. Мы должны отправиться на восток к их форту.~ */
  IF ~~ THEN DO ~EraseJournalEntry(27470)
JoinParty()
~ UNSOLVED_JOURNAL #27060 /* ~Тайная база в Клоаквуде
Я согласился помочь Фалдорн расправиться с теми, кто загрязняет лес Клоаквуда. Эти вредители, по-видимому, агенты Железного Трона, обитают в форте на востоке.~ */ EXIT
  IF ~  GlobalGT("chapter","GLOBAL",4)
~ THEN DO ~EraseJournalEntry(27470)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #781 /* ~Заткнись, старик. Такие слабаки, как ты, никогда не поддерживали равновесие. Тебе для этого просто не хватает мудрости.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 6 even though they appear after this state */
~  True()
~ THEN BEGIN 5 // from:
  SAY #6138 /* ~Твое решение изменилось, и теперь ты хочешь бороться со злом, которое несет Железный Трон? Позволь присоединиться к тебе, и вместе мы покончим с осквернением Клоаквуда.~ */
  IF ~~ THEN REPLY #10887 /* ~Я пока что не собираюсь брать с собой кого-то еще.~ */ EXIT
  IF ~  GlobalLT("chapter","GLOBAL",5)
~ THEN REPLY #10888 /* ~Как пожелаешь.~ */ DO ~EraseJournalEntry(27470)
JoinParty()
~ UNSOLVED_JOURNAL #27060 /* ~Тайная база в Клоаквуде
Я согласился помочь Фалдорн расправиться с теми, кто загрязняет лес Клоаквуда. Эти вредители, по-видимому, агенты Железного Трона, обитают в форте на востоке.~ */ EXIT
  IF ~  GlobalGT("chapter","GLOBAL",4)
~ THEN REPLY #32860 /* ~С фортом уже покончено, а вот с Железным Троном еще предстоит разобраться. Ты по-прежнему хочешь примкнуть ко мне?~ */ DO ~EraseJournalEntry(27470)
~ GOTO 9
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 6 // from:
  SAY #6139 /* ~Я Фалдорн, одна из Теневых Друидов. Наш орден объединяет вера в разрушительное воздействие цивилизации на природу. Я пришла сюда, чтобы разобщить те ордены друидов, которые слишком слабы, чтобы разделять наши взгляды.~ */
  IF ~~ THEN SOLVED_JOURNAL #27061 /* ~Фалдорн и Теневые Друиды
Под воздействием очарования Фалдорн сказала мне, что она принадлежит к Теневым Друидам, ордену друидов, которые считают влияние человеческой цивилизации на природу разрушительным.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #14741 /* ~Не могу больше выносить твоих слабостей. Если я хочу действовать, думаю, мне придется сделать это самой.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #14742 /* ~Хорошо, но не забывай, чему я учила тебя, <PRO_GIRLBOY>, обрати свой гнев против тех, кто угрожает Великой Матери.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 0.0 5.2
  SAY #32861 /* ~Страдание нашего леса прекратились? Тогда да, давай найдем и уничтожим то, что осталось от Железного Трона.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END
