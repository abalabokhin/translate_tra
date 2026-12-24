// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : DENAK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~DENAK~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 3 even though they appear after this state */
~  True()
~ THEN BEGIN 0 // from:
  SAY #18232 /* ~Так печально было повстречать тебя именно сегодня. Обычно мы благосклонны к гостям, но в эти смутные времена мы предпочитаем уединение. Мы просто не можем допустить, чтобы кто-нибудь узнал о нашем присутствии здесь. Поэтому тебе придется умереть.~ */
  IF ~~ THEN REPLY #18233 /* ~Погоди секунду! Я не потревожу вас, просто позволь мне пойти своей дорогой, и ты никогда не увидишь меня снова.~ */ GOTO 1
  IF ~~ THEN REPLY #18234 /* ~Я не испугаюсь кучки выродков, разодетых в красные мантии!~ */ GOTO 2
  IF ~~ THEN REPLY #18235 /* ~Пожалуйста, не убивайте меня. Я не хочу умирать.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.2
  SAY #18236 /* ~Сожалею, но Красные Волшебники Тэя не славятся своим великодушием. Так что мы вынуждены тебя убить.~ */
  IF ~~ THEN DO ~ActionOverride("BRENDAN",Enemy())
ActionOverride("LASALA",Enemy())
ActionOverride("DIANA",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18237 /* ~Надменное отродье! Это будет тебе наказанием, и сделает твою смерть еще более сладкой.~ */
  IF ~~ THEN DO ~ActionOverride("BRENDAN",Enemy())
ActionOverride("LASALA",Enemy())
ActionOverride("DIANA",Enemy())
Enemy()
~ EXIT
END

IF WEIGHT #0 ~  InParty("EDWIN")
~ THEN BEGIN 3 // from:
  SAY #18770 /* ~Приветствую вас, путешественники. М-м, Эдвин, я не ожидал увидеть тебя так скоро. Надеюсь... твои дела продвигаются. Ибо если нет, тебе стоит заняться этим незамедлительно. Думаю, Зулкир Неврон будет очень разочарован, если услышит о твоих неудачах. Собственно, это всё, что я собирался сказать. Еще раз всего хорошего, и до свидания.~ */
  IF ~~ THEN DO ~ActionOverride("BRENDAN",EscapeArea())
ActionOverride("LASALA",EscapeArea())
ActionOverride("DIANA",EscapeArea())
EscapeArea()
~ EXIT
END
