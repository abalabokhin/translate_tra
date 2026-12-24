// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFAMCRU.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFAMCRU~

IF ~  Global("bd_famari_plot","bd4000",5)
Dead("bdfamari")
~ THEN BEGIN 0 // from:
  SAY #52161 /* ~Ты! Объяснись!~ */
  IF ~  CheckStatGT(Player1,8,CHR)
~ THEN REPLY #52162 /* ~Этот человек был трусом. Он был без морали, ничего не знал о чести. И поэтому я убил его.~ */ DO ~SetGlobal("bd_famari_plot","bd4000",6)
~ GOTO 1
  IF ~  CheckStatLT(Player1,9,CHR)
~ THEN REPLY #52162 /* ~Этот человек был трусом. Он был без морали, ничего не знал о чести. И поэтому я убил его.~ */ DO ~SetGlobal("bd_famari_plot","bd4000",6)
~ GOTO 2
  IF ~  CheckStatGT(Player1,11,CHR)
~ THEN REPLY #52163 /* ~Этот наёмник не был истинным слугой Каэлар.~ */ DO ~SetGlobal("bd_famari_plot","bd4000",6)
~ GOTO 1
  IF ~  CheckStatLT(Player1,12,CHR)
~ THEN REPLY #52163 /* ~Этот наёмник не был истинным слугой Каэлар.~ */ DO ~SetGlobal("bd_famari_plot","bd4000",6)
~ GOTO 2
  IF ~~ THEN REPLY #52164 /* ~На самом деле не так много объяснять. Этот человек был подлым. Соответствующим образом я с ним и разобрался.~ */ DO ~SetGlobal("bd_famari_plot","bd4000",6)
~ GOTO 1
  IF ~  IsValidForPartyDialogue("Glint")
~ THEN REPLY #52165 /* ~Я не обязан тебе отчитываться.~ */ DO ~SetGlobal("bd_famari_plot","bd4000",6)
~ EXTERN ~BDGLINTJ~ 67
  IF ~  !IsValidForPartyDialogue("Glint")
HasItemEquiped("bdring03",Player1)
~ THEN REPLY #52165 /* ~Я не обязан тебе отчитываться.~ */ DO ~SetGlobal("bd_famari_plot","bd4000",6)
~ GOTO 4
  IF ~  !IsValidForPartyDialogue("Glint")
!HasItemEquiped("bdring03",Player1)
~ THEN REPLY #52165 /* ~Я не обязан тебе отчитываться.~ */ DO ~SetGlobal("bd_famari_plot","bd4000",6)
~ GOTO 6
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.2 0.4
  SAY #52166 /* ~Как бы то ни было, он выполнял работу Каэлар. Иногда мы должны смириться и работать с недостойными, чтобы достичь наши великие цели.~ */
  IF ~~ THEN REPLY #52167 /* ~Ты прав. Я попытаюсь учесть это в будущем.~ */ GOTO 3
  IF ~~ THEN REPLY #52168 /* ~Значит, смирение - это ключ к победе? Ты дал мне повод для размышления. Я обдумаю твои слова, когда буду думать об этом.~ */ GOTO 3
  IF ~  HasItemEquiped("bdring03",Player1)
~ THEN REPLY #52169 /* ~Я ни перед кем не смиряюсь, глупец. Ни перед Каэлар и тем более перед тобой.~ */ GOTO 4
  IF ~  !HasItemEquiped("bdring03",Player1)
~ THEN REPLY #52169 /* ~Я ни перед кем не смиряюсь, глупец. Ни перед Каэлар и тем более перед тобой.~ */ GOTO 6
END

IF ~~ THEN BEGIN 2 // from: 0.1 0.3
  SAY #52170 /* ~Мне тоже они не нравятся, но Каэлар повелела, что мы должны терпеть их присутствие, по крайне мере, сейчас. Убивая их, подвергаем её план к риску. Ты думаешь это нужно оставить безнаказанным?~ */
  IF ~~ THEN REPLY #52171 /* ~Нет, сэр. Я надеюсь на ваше милосердие. Вам решать пощадить меня или нет, но помните, что эта ситуация больше не повторится. Я буду держать себя в руках.~ */ GOTO 3
  IF ~  CheckStatLT(Player1,14,CHR)
!HasItemEquiped("bdring03",Player1)
~ THEN REPLY #52172 /* ~Да...?~ */ GOTO 6
  IF ~  CheckStatLT(Player1,14,CHR)
HasItemEquiped("bdring03",Player1)
~ THEN REPLY #52172 /* ~Да...?~ */ GOTO 4
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #52172 /* ~Да...?~ */ GOTO 3
  IF ~  HasItemEquiped("bdring03",Player1)
~ THEN REPLY #52173 /* ~Я не вижу, что у вас так много выбора в этой ситуации.~ */ GOTO 4
  IF ~  !HasItemEquiped("bdring03",Player1)
~ THEN REPLY #52173 /* ~Я не вижу, что у вас так много выбора в этой ситуации.~ */ GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 1.0 1.1 2.0 2.3
  SAY #52174 /* ~Убери тела, затем вернись к своим обязанностям. И в будущем, не позволяй порыву управлять собой. Помни, что наша цель - праведная, и все, даже наёмный сброд, должны сыграть свою роль. Теперь иди.~ */
  IF ~~ THEN DO ~AddexperienceParty(6000)
EscapeArea()
~ EXIT
  IF ~  OR(2)
Global("bd_corwin_romanceactive","global",1)
Global("bd_corwin_romanceactive","global",2)
~ THEN DO ~SetGlobal("bd_famari_plot","bd4000",7)
AddexperienceParty(6000)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.6 1.2 2.2 2.4
  SAY #52185 /* ~Какая наглость. Ты не можешь носить кольцо Освободительного похода. Отдай его мне и прочь отсюда, или клянусь честью, я возьму его с твоего трупа.~ */
  IF ~~ THEN REPLY #52186 /* ~Вот. Бери кольцо.~ */ DO ~TakePartyItem("bdring03")
~ GOTO 5
  IF ~~ THEN REPLY #52187 /* ~Не нужно заходить так далеко. Возьми кольцо. В любом случае, оно никогда мне не подходило.~ */ DO ~TakePartyItem("bdring03")
~ GOTO 5
  IF ~~ THEN REPLY #52188 /* ~Ты хочешь кольцо? Иди и забери его.~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 4.0 4.1
  SAY #52190 /* ~Те, кто носили это кольцо, заработали его в служении Сияющей Леди. Из уважения к этому, я позволю тебе покинуть это место живым. Прочь.~ */
  IF ~~ THEN DO ~AddexperienceParty(6000)
EscapeArea()
~ EXIT
  IF ~  OR(2)
Global("bd_corwin_romanceactive","global",1)
Global("bd_corwin_romanceactive","global",2)
~ THEN DO ~SetGlobal("bd_famari_plot","bd4000",7)
AddexperienceParty(6000)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.7 1.3 2.1 2.5 4.2
  SAY #52191 /* ~Благословение Леди и месячное жалование тому, кто принесёт мне голову этого наглеца!~ */
  IF ~~ THEN DO ~SetGlobal("bd_dsc_hostile","bd4000",1)
Enemy()
~ EXIT
END

IF ~  RandomNum(15,1)
~ THEN BEGIN 7 // from:
  SAY #63177 /* ~Приветствую, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,2)
~ THEN BEGIN 8 // from:
  SAY #63178 /* ~Я не узнаю тебя. Ты, должно быть, новенький.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,3)
~ THEN BEGIN 9 // from:
  SAY #63179 /* ~Мы встречались? Твоё лицо кажется знакомым.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,4)
~ THEN BEGIN 10 // from:
  SAY #63180 /* ~Враги Сияющей Леди будут разбиты у врат Драконьего Копья!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,5)
~ THEN BEGIN 11 // from:
  SAY #63181 /* ~Я первый раз иду в бой, но боги защитят меня. Каэлар обещала это!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,6)
~ THEN BEGIN 12 // from:
  SAY #63182 /* ~Каэлар вдохновляет меня. Я могу слушать её десять дней подряд. Даже дольше.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,7)
~ THEN BEGIN 13 // from:
  SAY #63183 /* ~Наша победа неизбежна. Наше дело правое и Сияющая Леди на нашей стороне.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,8)
~ THEN BEGIN 14 // from:
  SAY #63184 /* ~Мы встанем здесь. Замок Драконьего Копья наш!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,9)
~ THEN BEGIN 15 // from:
  SAY #63185 /* ~Эти тролли пригодятся. Эти идиоты снаружи понять не успеют, что их зашибло.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,10)
~ THEN BEGIN 16 // from:
  SAY #63186 /* ~Доброго дня.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,11)
~ THEN BEGIN 17 // from:
  SAY #63187 /* ~Слава Каэлар! Победу Сияющей Леди!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,12)
~ THEN BEGIN 18 // from:
  SAY #63188 /* ~Нет времени болтать, много дел. Иди за светом Каэлар!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,13)
~ THEN BEGIN 19 // from:
  SAY #63189 /* ~Чем я могу вам помочь?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,14)
~ THEN BEGIN 20 // from:
  SAY #63190 /* ~Атака может начаться в любой момент. Держите оружие под рукой.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,15)
~ THEN BEGIN 21 // from:
  SAY #63191 /* ~Офицер по морали Денелд знает, как вдохновить людей. Его речи - лучшая часть моего дня.~ */
  IF ~~ THEN EXIT
END
