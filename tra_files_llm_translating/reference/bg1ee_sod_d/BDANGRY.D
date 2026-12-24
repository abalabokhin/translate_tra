// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDANGRY.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDANGRY~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #66885 /* ~Приветствую, <PRO_SIRMAAM>.~ */
  IF ~~ THEN REPLY #66886 /* ~Здравствуйте, офицер.~ */ GOTO 1
  IF ~  Global("BD_PLAY_ONCE","BD0010",0)
~ THEN REPLY #66887 /* ~Я видел, как ты сбил с ног одного из этих крестьян. Что с тобой не так?~ */ DO ~SetGlobal("BD_PLAY_ONCE","BD0010",1)
~ GOTO 2
  IF ~  Global("BD_PLAY_ONCE","BD0010",0)
Class(Player1,PALADIN_ALL)
!Kit(Player1,Blackguard)
~ THEN REPLY #66888 /* ~Я видел, как ты сбил с ног одного из этих крестьян. благородный человек никогда не будет действовать таким образом. Вы являетесь символом справедливости и силы; не злоупотребляйте последним, пренебрегая первым.~ */ DO ~SetGlobal("BD_PLAY_ONCE","BD0010",1)
~ GOTO 2
  IF ~  Global("BD_PLAY_ONCE","BD0010",0)
~ THEN REPLY #66889 /* ~Я видел, как ты сбил с ног одного из этих крестьян. Это было довольно забавно.~ */ DO ~SetGlobal("BD_PLAY_ONCE","BD0010",1)
~ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #66890 /* ~И тебе того же.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1 0.2 0.3
  SAY #66891 /* ~Я этого не люблю. Однако мы вынуждены сдерживать толпу. Надо сохранить дворец в безопасности.~ */
  IF ~~ THEN REPLY #66892 /* ~Вы можете выполнять свой долг без лишнего насилия. Эти люди должны доверять вам, если вы хотите поддерживать порядок в городе. Помните это.~ */ GOTO 3
  IF ~~ THEN REPLY #66893 /* ~Если вы будете вредить невинным жителям, которые напуганы и ищут помощи, вы просто встаните между законом и людьми. Это не то, что нужно.~ */ GOTO 3
  IF ~~ THEN REPLY #66894 /* ~Конечно, конечно. Хорошая работа, если ты можешь так поступать, верно? Если бы я был тобой, я бы тоже сбивал с ног крестьян.~ */ GOTO 5
  IF ~~ THEN REPLY #66895 /* ~Продолжайте.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.1
  SAY #66898 /* ~Да, я понимаю. Спасибо, <PRO_SIRMAAM>. Мне лучше вернуться к работе.~ */
  IF ~~ THEN DO ~SetGlobal("BD_STOP_HITTING","BD0010",1)
ReputationInc(1)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.3
  SAY #66899 /* ~Спасибо, <PRO_SIRMAAM>. Мне лучше вернуться к работе.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.2
  SAY #66900 /* ~Я запомню это, <PRO_SIRMAAM>. Теперь мне лучше вернуться к работе.~ */
  IF ~~ THEN DO ~ReputationInc(-1)
~ EXIT
END
