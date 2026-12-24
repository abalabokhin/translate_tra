// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : TAILAS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~TAILAS~

IF ~~ THEN BEGIN 0 // from:
  SAY #21565 /* ~Кайшас Ган, я говорю НЕТ, и остальные поддерживают меня!~ */
  IF ~~ THEN EXTERN ~KAISH~ 31
END

IF ~~ THEN BEGIN 1 // from:
  SAY #21567 /* ~Мы НЕ рады всяким полукровкам! Наша кровь чиста, ведь мы изменились века назад. Подобному скоту никогда не сравниться с нами! Мы должны убивать всех, кто принял укус! Такие, как <HESHE>, лишь сделают наш народ слабым!~ */
  IF ~~ THEN EXTERN ~KAISH~ 32
END

IF ~~ THEN BEGIN 2 // from:
  SAY #21568 /* ~Здравый смысл! Я чувствую <HISHER> нечистоту, <HISHER>... <HISHER> инаковость! Мы чисты и должны такими остаться! Никто не согласится оставить <HISHER> в живых! Я уже рассказал жителям деревни о <HISHER> ненависти, о том, как <HISHER> сородичи поступают с нами! И наш народ поверил мне! Полукровка умрет здесь, а мы уйдем! С кораблем и картами!~ */
  IF ~~ THEN EXTERN ~KAISH~ 33
END

IF ~  True()
~ THEN BEGIN 3 // from:
  SAY #21571 /* ~Ты... Ты не из нашего рода! От тебя исходит иноземный запах! Убирайся! Иди и поговори с Кайшас. Она, может, и станет иметь дело с кем-то типа тебя, но я делать этого не намерен!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("Kaishas1","GLOBAL",1)
~ THEN BEGIN 4 // from:
  SAY #21575 /* ~Значит, тебе разрешили свободно разгуливать по нашей деревне, да? Что ж, меня это не волнует! Держись от меня подальше! Остальные, может, и согласны с этим, но не я. Я и кое-кто еще.~ */
  IF ~~ THEN EXIT
END
