// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL12.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL12~

IF ~  RandomNum(12,1)
~ THEN BEGIN 0 // from:
  SAY #62826 /* ~Чтобы приготовить фантастическую еду, вам нужна абсолютная тишина. АБСОЛЮТНАЯ тишина. Ты понимаешь, к чему я веду?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,2)
~ THEN BEGIN 1 // from:
  SAY #62827 /* ~Я не позволяю другим помогать мне. Я бы не позволил своей матери порезать сельдерей кубиками. Сельдерей самая важная часть.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,3)
~ THEN BEGIN 2 // from:
  SAY #62828 /* ~Иногда, некоторые люди просят меня изменить блюдо. Я их игнорирую. Скажи «да» хоть на одному из них и скоро, они захотят чтобы в их грибном супе не было грибов.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,4)
~ THEN BEGIN 3 // from:
  SAY #62829 /* ~Я полагаюсь на свой утонченный вкус для создания сложных вкусовых конфигураций.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,5)
~ THEN BEGIN 4 // from:
  SAY #62830 /* ~Никто не понимает насколько сложно то, что я делаю. Я художник, раб своего дела.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,6)
~ THEN BEGIN 5 // from:
  SAY #62831 /* ~ЕЩЕ ОДНА жалоба по поводу еды и я собираю свои ножи и ухожу.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,7)
~ THEN BEGIN 6 // from:
  SAY #62832 /* ~Когда-нибудь я хотел бы открыть собственный ресторан. Импортные ингредиенты, изысканные вкусы и огромные цены!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,8)
~ THEN BEGIN 7 // from:
  SAY #62833 /* ~Однажды я нанял помощника, но он продержался лишь пару недель. Рубанул его, когда он сжег жаркое. ~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,9)
~ THEN BEGIN 8 // from:
  SAY #62834 /* ~Я использую шалот вместо лука везде, где возможно. А кто бы не стал, верно?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,10)
~ THEN BEGIN 9 // from:
  SAY #62835 /* ~Худшее в работе повара - долгая смена. Лучшее? Нужно ходить в колпаке.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,11)
~ THEN BEGIN 10 // from:
  SAY #62836 /* ~Я рад, что я не с армией на севере. Готовка в лагере - самое худшее. ~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,12)
~ THEN BEGIN 11 // from:
  SAY #62837 /* ~Ничего не трогай, пожалуйста. Моя кухня организована так, как мне нужно.~ */
  IF ~~ THEN EXIT
END
