// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FTOWBAS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FTOWBAS~

IF ~  RandomNum(4,1)
~ THEN BEGIN 0 // from:
  SAY #9773 /* ~Не могу в это поверить! Саревок пытался уничтожить наш город. Он был таким солидным, какой позор, что он собирался сделать это.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,2)
~ THEN BEGIN 1 // from:
  SAY #9774 /* ~Этот мерзкий Саревок — злодей, да, точно! Он погубил Скара и Энтара и пытался убить еще очень многих! Он заслуживает смерти, и я надеюсь, она скоро найдет его.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,3)
~ THEN BEGIN 2 // from:
  SAY #9777 /* ~Если бы не <CHARNAME>, Саревок захватил бы власть во всём городе. Хорошо, что среди нас еще есть те, кто может противостоять таким, как этот Саревок.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,4)
~ THEN BEGIN 3 // from:
  SAY #9778 /* ~Это просто ужасно! Страшно подумать, насколько Саревок был близок к осуществлению своих зверских планов. Надеюсь, его всё же разыщут, и он предстанет перед судом. Саревок должен стать примером, чтобы другие безумцы, не пытались совершить то, что сделал он.~ */
  IF ~~ THEN EXIT
END
