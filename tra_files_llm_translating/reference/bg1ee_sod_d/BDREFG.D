// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDREFG.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDREFG~

IF ~  AreaCheck("BD2000")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,1)
~ THEN BEGIN 0 // from:
  SAY #62955 /* ~Приветствую, милорд.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2000")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,2)
~ THEN BEGIN 1 // from:
  SAY #62956 /* ~Освободители не смогут взять форт, не так ли? Когда я потерял ферму, я думал, что буду в безопасности за этими стенами. Но сейчас...~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2000")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,3)
~ THEN BEGIN 2 // from:
  SAY #62957 /* ~Стрелы падают ежедневно, и шпионы постоянно ползают по стенам. Этого достаточно, чтобы свести меня с ума!~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2000")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,4)
~ THEN BEGIN 3 // from:
  SAY #62958 /* ~Если бы я мог поднять меч... Я защищал бы это место до последнего вздоха!~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2000")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,5)
~ THEN BEGIN 4 // from:
  SAY #62959 /* ~Встряхнись. <DAYNIGHTALL> отсюда выглядит даже лучше.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2000")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,6)
~ THEN BEGIN 5 // from:
  SAY #62960 /* ~Приятно время от времени подышать свежим воздухом, хотя я и опасаюсь стрел, пускаемых освободителями.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2000")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,7)
~ THEN BEGIN 6 // from:
  SAY #62961 /* ~Признайте наконец, что мы обречены. Мы были обречены в ту же минуту, в которую освободители покинули руины Замка Драконьего Копья.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2000")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,8)
~ THEN BEGIN 7 // from:
  SAY #62962 /* ~Я слышал, что освободителей защищают кто-то из богов, если не все сразу. Ходят слухи, что никто из них не может быть по-настоящему убит, они просто воскресают.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2000")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,9)
~ THEN BEGIN 8 // from:
  SAY #62963 /* ~Извините, я не хотел беспокоить вас. ~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2000")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,10)
~ THEN BEGIN 9 // from:
  SAY #62964 /* ~Есть что-то в женщинах в форме, что сводит меня с ума.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2000")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,11)
~ THEN BEGIN 10 // from:
  SAY #62965 /* ~Я хотел найти здесь безопасность. Место, которое можно назвать новым домом. Но здесь ещё опаснее... ещё больше смертей. ~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2000")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,12)
~ THEN BEGIN 11 // from:
  SAY #62966 /* ~ Освободители разграбили мой дом и сожгли его дотла. Какой бог позволит такое? Как они смеют утверждать, что исполняют божественную волю?~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2000")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,13)
~ THEN BEGIN 12 // from:
  SAY #62967 /* ~Я лучше посмотрю, что я могу сделать полезного. Я могу тащить небольшой мешок.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2000")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,14)
~ THEN BEGIN 13 // from:
  SAY #62968 /* ~Я не знаю, куда пойду дальше. Надеюсь, кто-нибудь из нас выживет. Субар лежит на востоке, но в наше время дороги наводнены бандитами.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2000")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,15)
~ THEN BEGIN 14 // from:
  SAY #62969 /* ~Как долго мы сможем держаться под этой осадой? Кхалид утверждает, что у нас достаточно припасов, и именно поэтому освободители хотят взять нашу крепость. Но его пугающее заикание не внушает особого доверия.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2100")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,1)
~ THEN BEGIN 15 // from:
  SAY #63000 /* ~Как дела у защитников форта?~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2100")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,2)
~ THEN BEGIN 16 // from:
  SAY #63001 /* ~Извините меня. Я обещал Фрэйру Тажику помочь постирать бинты.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2100")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,3)
~ THEN BEGIN 17 // from:
  SAY #63002 /* ~Эта осада когда-нибудь закончится? Хотя - какая разница. Всё моё имущество осталось за пределами форта, когда на нас обрушились освободители.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2100")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,4)
~ THEN BEGIN 18 // from:
  SAY #63003 /* ~Я помогаю защитникам всем, чем могу.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2100")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,5)
~ THEN BEGIN 19 // from:
  SAY #63004 /* ~Приятно познакомиться, <PRO_SIRMAAM>. Сколько ещё мы будем сидеть в этой ловушке?~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2100")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,6)
~ THEN BEGIN 20 // from:
  SAY #63005 /* ~Я знаю тебя. Я из Врат Балдура. Там поговаривают, что ты несешь неудачу, куда бы не отправился.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2100")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,7)
~ THEN BEGIN 21 // from:
  SAY #63006 /* ~У тебя должно быть есть дела поважнее, чем болтовня со мной. Я знаю, знаю.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2100")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,8)
~ THEN BEGIN 22 // from:
  SAY #63007 /* ~Недавно мимо пробежала собака. Надеюсь, с моей собакой всё в порядке.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2100")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,9)
~ THEN BEGIN 23 // from:
  SAY #63008 /* ~Я не понимаю, почему солдаты получают кровати, а МЫ должны спать на полу.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2100")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,10)
~ THEN BEGIN 24 // from:
  SAY #63009 /* ~Когда я выберусь отсюда, первое, что я сделаю, это приготовлю вкусного кролика.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2100")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,11)
~ THEN BEGIN 25 // from:
  SAY #63010 /* ~Люди в форме заставляют меня нервничать.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2100")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,12)
~ THEN BEGIN 26 // from:
  SAY #63011 /* ~Здесь всё равно лучше, чем на дороге. Конечно, я сплю в канавах.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2100")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,13)
~ THEN BEGIN 27 // from:
  SAY #63012 /* ~Нам нужен бард, который сложит песню о храбрых защитниках Бриджфорта!~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2100")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,14)
~ THEN BEGIN 28 // from:
  SAY #63013 /* ~Мы достаточно хорошо снабжены и вооружены. Но боевой дух падает с каждым днем.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2100")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,15)
~ THEN BEGIN 29 // from:
  SAY #63014 /* ~Если бы не старая травма, полученная при метании диска, я бы защищал форт.~ */
  IF ~~ THEN EXIT
END

IF ~  Dead("bdbarghe")
GlobalGT("bd_plot","GLOBAL",279)
GlobalLT("bd_plot","GLOBAL",300)
RandomNum(15,1)
~ THEN BEGIN 30 // from:
  SAY #63075 /* ~Мы спасены!~ */
  IF ~~ THEN EXIT
END

IF ~  Dead("bdbarghe")
GlobalGT("bd_plot","GLOBAL",279)
GlobalLT("bd_plot","GLOBAL",300)
RandomNum(15,2)
~ THEN BEGIN 31 // from:
  SAY #63076 /* ~Теперь мы можем покинуть этот форт и найти место, чтобы начать все сначала.~ */
  IF ~~ THEN EXIT
END

IF ~  Dead("bdbarghe")
GlobalGT("bd_plot","GLOBAL",279)
GlobalLT("bd_plot","GLOBAL",300)
RandomNum(15,3)
~ THEN BEGIN 32 // from:
  SAY #63077 /* ~Вы нанесли освободителям удар, без сомнения, но они далеко не побеждены. Боюсь, я никогда не смогу вернуться домой.~ */
  IF ~~ THEN EXIT
END

IF ~  Dead("bdbarghe")
GlobalGT("bd_plot","GLOBAL",279)
GlobalLT("bd_plot","GLOBAL",300)
RandomNum(15,4)
~ THEN BEGIN 33 // from:
  SAY #63078 /* ~Я больше не хочу видеть битв. То, что я испытал, будет преследовать меня до конца дней.~ */
  IF ~~ THEN EXIT
END

IF ~  Dead("bdbarghe")
GlobalGT("bd_plot","GLOBAL",279)
GlobalLT("bd_plot","GLOBAL",300)
RandomNum(15,5)
~ THEN BEGIN 34 // from:
  SAY #63079 /* ~Я останусь в форте, пока не решу, куда идти дальше. Все равно дороги сейчас небезопасны.~ */
  IF ~~ THEN EXIT
END

IF ~  Dead("bdbarghe")
GlobalGT("bd_plot","GLOBAL",279)
GlobalLT("bd_plot","GLOBAL",300)
RandomNum(15,6)
~ THEN BEGIN 35 // from:
  SAY #63080 /* ~Как думаете, дорога во Врата Балдура безопасна?~ */
  IF ~~ THEN EXIT
END

IF ~  Dead("bdbarghe")
GlobalGT("bd_plot","GLOBAL",279)
GlobalLT("bd_plot","GLOBAL",300)
RandomNum(15,7)
~ THEN BEGIN 36 // from:
  SAY #63081 /* ~Я всю битву прятался под кроватью. Кто победил?~ */
  IF ~~ THEN EXIT
END

IF ~  Dead("bdbarghe")
GlobalGT("bd_plot","GLOBAL",279)
GlobalLT("bd_plot","GLOBAL",300)
RandomNum(15,8)
~ THEN BEGIN 37 // from:
  SAY #63082 /* ~Если бы я мог найти ферму, нуждающуюся в паре рабочих рук, удалось бы сэкономить немного денег. Тогда однажды у меня снова появится своя ферма.~ */
  IF ~~ THEN EXIT
END

IF ~  Dead("bdbarghe")
GlobalGT("bd_plot","GLOBAL",279)
GlobalLT("bd_plot","GLOBAL",300)
RandomNum(15,9)
~ THEN BEGIN 38 // from:
  SAY #63083 /* ~Благодарю за помощь, <PRO_SIRMAAM>. ~ */
  IF ~~ THEN EXIT
END

IF ~  Dead("bdbarghe")
GlobalGT("bd_plot","GLOBAL",279)
GlobalLT("bd_plot","GLOBAL",300)
RandomNum(15,10)
~ THEN BEGIN 39 // from:
  SAY #63084 /* ~Я слышал рассказы о вашей смелости, милорд.~ */
  IF ~~ THEN EXIT
END

IF ~  Dead("bdbarghe")
GlobalGT("bd_plot","GLOBAL",279)
GlobalLT("bd_plot","GLOBAL",300)
RandomNum(15,11)
~ THEN BEGIN 40 // from:
  SAY #63085 /* ~Битва окончена. Время праздновать, верно? Нужно взять бочонок гномьего эля! Или эльфийского сидр. Нет, нет, определенно эль.~ */
  IF ~~ THEN EXIT
END

IF ~  Dead("bdbarghe")
GlobalGT("bd_plot","GLOBAL",279)
GlobalLT("bd_plot","GLOBAL",300)
RandomNum(15,12)
~ THEN BEGIN 41 // from:
  SAY #63086 /* ~Сколько убийств. Я бежал сюда, чтобы убежать от них, но они последовали за мной. Я боюсь идти в крупный город.~ */
  IF ~~ THEN EXIT
END

IF ~  Dead("bdbarghe")
GlobalGT("bd_plot","GLOBAL",279)
GlobalLT("bd_plot","GLOBAL",300)
RandomNum(15,13)
~ THEN BEGIN 42 // from:
  SAY #63087 /* ~Интересно, каким будет следующий шаг освободителей. Надеюсь, они оставят нас в покое на время.~ */
  IF ~~ THEN EXIT
END

IF ~  Dead("bdbarghe")
GlobalGT("bd_plot","GLOBAL",279)
GlobalLT("bd_plot","GLOBAL",300)
RandomNum(15,14)
~ THEN BEGIN 43 // from:
  SAY #63088 /* ~Ты, наверное, наслаждался. Я слышал рассказы о твоей кровожадности.~ */
  IF ~~ THEN EXIT
END

IF ~  Dead("bdbarghe")
GlobalGT("bd_plot","GLOBAL",279)
GlobalLT("bd_plot","GLOBAL",300)
RandomNum(15,15)
~ THEN BEGIN 44 // from:
  SAY #63089 /* ~Насколько я могу судить, каждый в этом форте заслужил бочку золота.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,1)
~ THEN BEGIN 45 // from:
  SAY #63162 /* ~Я все потерял... все.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,2)
~ THEN BEGIN 46 // from:
  SAY #63163 /* ~Наших домов больше нет. Где мы должны жить?~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,3)
~ THEN BEGIN 47 // from:
  SAY #63164 /* ~Поход забрал все, что хотел и бросил меня на пепелище.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,4)
~ THEN BEGIN 48 // from:
  SAY #63165 /* ~Приятно видеть, как три сильные армии работают вместе. Ну, две сильные и даггерфордцы.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,5)
~ THEN BEGIN 49 // from:
  SAY #63166 /* ~Когда дороги освободятся, я уйду в Даггерфорд с ополчением. Может там начну сначала.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,6)
~ THEN BEGIN 50 // from:
  SAY #63167 /* ~По крайней мере мы живы. Это уже много.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,7)
~ THEN BEGIN 51 // from:
  SAY #63168 /* ~Заставьте освободителей заплатить за содеянное над нами.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,8)
~ THEN BEGIN 52 // from:
  SAY #63169 /* ~Эта битва войдет в учебники истории.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,9)
~ THEN BEGIN 53 // from:
  SAY #63170 /* ~Все равно я хотел уходить.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,10)
~ THEN BEGIN 54 // from:
  SAY #63171 /* ~Если мы проиграем, освободители возьмут нас в плен, как думаешь? Не то, чтобы я думал, что мы проиграем. Но если мы действительно проиграем... Плен? Вы думаешь?~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,11)
~ THEN BEGIN 55 // from:
  SAY #63172 /* ~Приветствую, милорд.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,12)
~ THEN BEGIN 56 // from:
  SAY #63173 /* ~Отличный день, не так ли?~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,13)
~ THEN BEGIN 57 // from:
  SAY #63174 /* ~Герой Врат Балдура. Спасибо богам. Нам сейчас пригодится герой.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,14)
~ THEN BEGIN 58 // from:
  SAY #63175 /* ~Я уверен, у тебя есть другие дела кроме болтовни со мной.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,15)
~ THEN BEGIN 59 // from:
  SAY #63176 /* ~Приветствую, <SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(14,1)
~ THEN BEGIN 60 // from:
  SAY #63478 /* ~Я слышал, ты мог закончить это, сдавшись. Это правда??~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(14,2)
~ THEN BEGIN 61 // from:
  SAY #63479 /* ~Я бы тоже не поверил Каэлар. Освободительному походу нельзя доверять.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(14,3)
~ THEN BEGIN 62 // from:
  SAY #63480 /* ~Поход забрал все, что хотел и бросил меня на пепелище.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(14,4)
~ THEN BEGIN 63 // from:
  SAY #63481 /* ~Как приятно видеть совместную работу двух великих городов, и Даггерфорда.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(14,5)
~ THEN BEGIN 64 // from:
  SAY #63482 /* ~Этот конфликт должен решиться в битве. Освободители должны заплатить за содеянное.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(14,6)
~ THEN BEGIN 65 // from:
  SAY #63483 /* ~Я слышал, ты мог закончить эту осаду.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(14,7)
~ THEN BEGIN 66 // from:
  SAY #63484 /* ~Заставим освободителей заплатить за содеянное с нами.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(14,8)
~ THEN BEGIN 67 // from:
  SAY #63485 /* ~Эта битва войдет в учебники по истории.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(14,9)
~ THEN BEGIN 68 // from:
  SAY #63486 /* ~Что в действительности случилось на переговорах? Мы точно знаем всю историю?~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(14,10)
~ THEN BEGIN 69 // from:
  SAY #63487 /* ~Если мы проиграем, как думаешь, освободители возьмут нас в плен? Не то чтобы я ожидал поражения.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(14,11)
~ THEN BEGIN 70 // from:
  SAY #63488 /* ~Сколько умрет из-за нашей неспособности решить ситуацию здесь и сейчас?~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(14,12)
~ THEN BEGIN 71 // from:
  SAY #63489 /* ~Я слышал тебя просили сдаться. Так и надо было поступить.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(14,13)
~ THEN BEGIN 72 // from:
  SAY #63490 /* ~Я уверен, у тебя есть дела поважнее, чем болтать со мной.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(14,14)
~ THEN BEGIN 73 // from:
  SAY #63491 /* ~Приветствую, <SIRMAAM>.~ */
  IF ~~ THEN EXIT
END
