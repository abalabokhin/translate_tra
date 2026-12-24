// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDWORIS.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDWORIS~

IF ~  NumTimesTalkedTo(0)
AreaCheck("BD5110")
~ THEN BEGIN 0 // from:
  SAY #45796 /* ~За оружие! Монстр возвращается! Ты не победишь нас, мерзкий дух!~ */
  IF ~~ THEN REPLY #45797 /* ~Думаю, ты меня с кем-то перепутал, друг. Я не монстр. Как тебя зовут?~ */ DO ~Activate("bdsotuk")
CreateVisualEffectObject("OHRSHFIE","bdsotuk")
Activate("bdghostm")
CreateVisualEffectObject("OHRSHFIE","bdghostm")
Activate("bdghostf")
CreateVisualEffectObject("OHRSHFIE","bdghostf")
~ EXTERN ~BDLITILA~ 0
  IF ~~ THEN REPLY #45798 /* ~Эй! Никаких оскорблений. Я не сказал «Эй, смотри, мертвый парень», как только увидел тебя.~ */ DO ~Activate("bdsotuk")
CreateVisualEffectObject("OHRSHFIE","bdsotuk")
Activate("bdghostm")
CreateVisualEffectObject("OHRSHFIE","bdghostm")
Activate("bdghostf")
CreateVisualEffectObject("OHRSHFIE","bdghostf")
~ EXTERN ~BDLITILA~ 0
  IF ~~ THEN REPLY #45800 /* ~Умри во второй раз, призрак!~ */ DO ~Activate("bdsotuk")
CreateVisualEffectObject("OHRSHFIE","bdsotuk")
Activate("bdghostm")
CreateVisualEffectObject("OHRSHFIE","bdghostm")
Activate("bdghostf")
CreateVisualEffectObject("OHRSHFIE","bdghostf")
SetQuestDone(43892)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #45811 /* ~УМРИ!~ */
  IF ~~ THEN DO ~SetGlobal("BD_GHOSTS","BD5110",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #45833 /* ~Ещё одно существо тоже увидело свет. Двуглавый гигант с дубинкой размером с мужчину.~ */
  IF ~~ THEN REPLY #45834 /* ~Что случилось дальше? ~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #45835 /* ~Свечение привлекло другое существо - двуглавого гиганта с дубинкой размером с человека. Он напал без предупреждения. Мы защищались, но убийство монстра стоило нам жизни.~ */
  IF ~~ THEN REPLY #45836 /* ~И с тех пор ты здесь обитаешь?~ */ EXTERN ~BDLITILA~ 2
  IF ~~ THEN REPLY #45837 /* ~Мрачная история. Спасибо за это, моя жизнь не была достаточно мрачной в последнее время.~ */ EXTERN ~BDLITILA~ 2
  IF ~~ THEN REPLY #45838 /* ~Слабые умирают. Так всегда было и будет.~ */ EXTERN ~BDLITILA~ 2
END

IF ~~ THEN BEGIN 4 // from:
  SAY #45839 /* ~Да, Замок Драконьего Копья! Мы бежали в пещеры в поисках спасения. Мы следовали за светом в пещере... к сожалению, мы были не единственными. Двухголовый гигант убил нас, хотя нам удалось убить его тоже, прежде чем мы пали.~ */
  IF ~~ THEN REPLY #45840 /* ~И с тех пор ты здесь застрял?~ */ EXTERN ~BDLITILA~ 2
  IF ~~ THEN REPLY #45841 /* ~Мрачная история. Спасибо за это. Моя жизнь была недостаточно мрачной в последнее время.~ */ EXTERN ~BDLITILA~ 2
  IF ~~ THEN REPLY #45842 /* ~Полагаю, в этом есть какое-то удовлетворение...~ */ EXTERN ~BDLITILA~ 2
END

IF ~~ THEN BEGIN 5 // from:
  SAY #70449 /* ~Если ты не желаешь помочь нам найти Безымянный План - присоединись к нам в наших муках. УМРИ!~ */
  IF ~~ THEN DO ~SetGlobal("BD_GHOSTS","BD5110",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #45862 /* ~Мы благодарим тебя. Прощай.~ */
  IF ~~ THEN DO ~SetGlobal("BD_GHOSTS","BD5110",2)
EraseJournalEntry(43892)
~ UNSOLVED_JOURNAL #61929 /* ~Потеря

Мне нужно отнести останки призраков к порталу в План Фуги, если я смогу его найти.

Компания разнообразных призраков попала в ловушку между мирами в пещерах под Драконьим Копьём. Если я найду путь к Плану Фуги, я должен перенести туда их останки, чтобы упокоить их духов.~ */ EXIT
END

IF ~  AreaCheck("BD5300")
~ THEN BEGIN 7 // from:
  SAY #41948 /* ~Мы чувствуем притяжение Плана Фуги...~ */
  IF ~  IsValidForPartyDialogue("GLINT")
~ THEN REPLY #41949 /* ~Не сопротивляйтесь ему... он доставит вас туда, куда следует. Возможно на другой стороне вы обретете покой.~ */ EXTERN ~BDGLINTJ~ 80
  IF ~  !IsValidForPartyDialogue("GLINT")
~ THEN REPLY #41949 /* ~Не сопротивляйтесь ему... он доставит вас туда, куда следует. Возможно на другой стороне вы обретете покой.~ */ GOTO 8
  IF ~  IsValidForPartyDialogue("GLINT")
~ THEN REPLY #41950 /* ~Этот портал в потусторонний мир, который прямо за вами, имеет какое-то отношение к этому.~ */ EXTERN ~BDGLINTJ~ 80
  IF ~  !IsValidForPartyDialogue("GLINT")
~ THEN REPLY #41950 /* ~Этот портал в потусторонний мир, который прямо за вами, имеет какое-то отношение к этому.~ */ GOTO 8
  IF ~  IsValidForPartyDialogue("GLINT")
~ THEN REPLY #41951 /* ~Тогда двигаемся дальше. Оставим этот мир живым.~ */ EXTERN ~BDGLINTJ~ 80
  IF ~  !IsValidForPartyDialogue("GLINT")
~ THEN REPLY #41951 /* ~Тогда двигаемся дальше. Оставим этот мир живым.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.1 7.3 7.5
  SAY #41959 /* ~Твои усилия заслуживают награды. Но нам нечего предложить, кроме благодарности. Иди с миром.~ */
  IF ~~ THEN DO ~SetGlobal("BD_CABAL","BD5300",16)
AddexperienceParty(6000)
~ SOLVED_JOURNAL #61932 /* ~Потеря

Кости призраков были упокоены.

Я смог доставить мёртвые останки призраков, с которыми я столкнулся, на План Фуги. Духи теперь в покое.~ */ EXIT
END
