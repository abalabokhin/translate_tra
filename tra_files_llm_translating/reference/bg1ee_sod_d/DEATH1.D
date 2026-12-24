// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : DEATH1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~DEATH1~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #22901 /* ~Привет, смертные. Смерть приветствует вас. Это мои владения, и все находящиеся здесь должны пасть или бежать. Экскурсия окончена, башня закрыта! Все, кто вошел сюда, погибнут. Все, кто вошел сюда, будут страдать от боли. Так говорю я, и вы должны слушать. Экскурсия окончена!~ */
  IF ~~ THEN UNSOLVED_JOURNAL #26930 /* ~Башня Дурлага
Башню Дурлага захватило какое-то адское существо. Это был скелет, закованный в доспехи, и он бросался огненными шарами, как будто для него это привычное дело. Очень мощный противник, кем бы он ни был.~ */ EXIT
END
