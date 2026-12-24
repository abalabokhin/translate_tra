// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SLAVTELL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SLAVTELL~

IF ~  Global("FREESLAV","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #10452 /* ~Ты больше не сможешь спуститься в шахты, <GIRLBOY>. Уровень воды поднялся настолько, что все шахты затопило. Я просто жду, не всплывет ли оттуда что-нибудь интересное. Сомневаюсь, конечно, но всё же. От себя и от лица всех остальных, хочу поблагодарить тебя за спасение наших жизней.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("FREESLAV","GLOBAL",0)
~ THEN BEGIN 1 // from:
  SAY #10453 /* ~Отвали от меня, сволочь! Я потерял в шахтах много хороших друзей из-за твоей непредусмотрительности. Если ты здесь для того, чтобы обшарить их тела, то у тебя ничего не выйдет. Шахты затопило целиком, до самого верхнего уровня. Я просто надеюсь, что хоть кто-нибудь выплывет... может быть.~ */
  IF ~~ THEN EXIT
END
