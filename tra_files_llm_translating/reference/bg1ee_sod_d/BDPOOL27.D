// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL27.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL27~

IF ~  RandomNum(15,1)
~ THEN BEGIN 0 // from:
  SAY #62955 /* ~Приветствую, милорд.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,2)
~ THEN BEGIN 1 // from:
  SAY #62956 /* ~Освободители не смогут взять форт, не так ли? Когда я потерял ферму, я думал, что буду в безопасности за этими стенами. Но сейчас...~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,3)
~ THEN BEGIN 2 // from:
  SAY #62957 /* ~Стрелы падают ежедневно, и шпионы постоянно ползают по стенам. Этого достаточно, чтобы свести меня с ума!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,4)
~ THEN BEGIN 3 // from:
  SAY #62958 /* ~Если бы я мог поднять меч... Я защищал бы это место до последнего вздоха!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,5)
~ THEN BEGIN 4 // from:
  SAY #62959 /* ~Встряхнись. <DAYNIGHTALL> отсюда выглядит даже лучше.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,6)
~ THEN BEGIN 5 // from:
  SAY #62960 /* ~Приятно время от времени подышать свежим воздухом, хотя я и опасаюсь стрел, пускаемых освободителями.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,7)
~ THEN BEGIN 6 // from:
  SAY #62961 /* ~Признайте наконец, что мы обречены. Мы были обречены в ту же минуту, в которую освободители покинули руины Замка Драконьего Копья.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,8)
~ THEN BEGIN 7 // from:
  SAY #62962 /* ~Я слышал, что освободителей защищают кто-то из богов, если не все сразу. Ходят слухи, что никто из них не может быть по-настоящему убит, они просто воскресают.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,9)
~ THEN BEGIN 8 // from:
  SAY #62963 /* ~Извините, я не хотел беспокоить вас. ~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,10)
~ THEN BEGIN 9 // from:
  SAY #62964 /* ~Есть что-то в женщинах в форме, что сводит меня с ума.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,11)
~ THEN BEGIN 10 // from:
  SAY #62965 /* ~Я хотел найти здесь безопасность. Место, которое можно назвать новым домом. Но здесь ещё опаснее... ещё больше смертей. ~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,12)
~ THEN BEGIN 11 // from:
  SAY #62966 /* ~ Освободители разграбили мой дом и сожгли его дотла. Какой бог позволит такое? Как они смеют утверждать, что исполняют божественную волю?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,13)
~ THEN BEGIN 12 // from:
  SAY #62967 /* ~Я лучше посмотрю, что я могу сделать полезного. Я могу тащить небольшой мешок.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,14)
~ THEN BEGIN 13 // from:
  SAY #62968 /* ~Я не знаю, куда пойду дальше. Надеюсь, кто-нибудь из нас выживет. Субар лежит на востоке, но в наше время дороги наводнены бандитами.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,15)
~ THEN BEGIN 14 // from:
  SAY #62969 /* ~Как долго мы сможем держаться под этой осадой? Кхалид утверждает, что у нас достаточно припасов, и именно поэтому освободители хотят взять нашу крепость. Но его пугающее заикание не внушает особого доверия.~ */
  IF ~~ THEN EXIT
END
