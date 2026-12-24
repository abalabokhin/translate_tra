// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : JARDAK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~JARDAK~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18810 /* ~Что ты тут делаешь?! Мой дворецкий ни за что не впустил бы тебя сюда... если только он не пал от твоей руки. Мерзав<MALEFEMALE>, ты хоть осознаешь свой поступок? За такую дерзость твои крики будут вечно раздаваться эхом в аду!~ */
  IF ~~ THEN REPLY #18812 /* ~Эй, полегче, мистер. Твой дворецкий сам напал на меня. Мне оставалось только защищаться. Если уж ты нанимаешь слуг, в следующий раз найди себе кого-нибудь поумнее.~ */ GOTO 1
  IF ~~ THEN REPLY #18813 /* ~Кто ты и откуда у тебя такой модный доспех? Хм, по крайней мере, у тебя есть вкус, в отличие от твоего дворецкого.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #18814 /* ~Видимо, ты не осознаешь всю тяжесть своего положения. Защищайся разбойн<MANWOMAN>, будем биться насмерть!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
