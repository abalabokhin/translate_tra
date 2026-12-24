// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDSPIRIT.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDSPIRIT~

IF ~  Global("BD_SDD016","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #64298 /* ~Исчез... исчез навсегда. Воры! Если бы я только мог покинуть это место...~ */
  IF ~~ THEN REPLY #64299 /* ~Привет, дух. Кто-то осквернил твою могилу?~ */ GOTO 1
  IF ~~ THEN REPLY #64300 /* ~Другими словами, ты говоришь, что ничего ценного здесь не осталось.~ */ GOTO 1
  IF ~~ THEN REPLY #64301 /* ~Умри, призрак!~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #64302 /* ~Мой посох... В жизни это был мой верный спутник, на него можно было всегда опереться, куда бы я ни шёл. Теперь он исчез, украден глупыми ворами, которые посчитали его волшебным. Я чувствую, что он всё ещё... близко...~ */
  IF ~~ THEN REPLY #65197 /* ~Если ты похоронен здесь, ты, должно быть, один из предков Корлаз. Ты что-нибудь о ней знаешь?~ */ GOTO 2
  IF ~~ THEN REPLY #64303 /* ~Я найду твой посох, дух, чтобы ты снова обрёл покой.~ */ GOTO 3
  IF ~~ THEN REPLY #64304 /* ~Твои проблемы мне безразличны.~ */ GOTO 3
  IF ~~ THEN REPLY #64305 /* ~Речи и движений не должно быть после смерти. Я положу конец твоему неестественному существованию!~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #65198 /* ~Корлаз... Я знаю имя. Её мать была волшебницей, а отец - жрецом Баала. Когда Баал погиб, она обратилась к его бывшей союзнице Ловиатар. Её вера сосредоточена на возвращении Баала, хотя... Она служила Деве Боли какое-то время.~ */
  IF ~~ THEN REPLY #65199 /* ~Спасибо за информацию. Я найду твой посох, дух, чтобы ты снова обрёл покой.~ */ GOTO 3
  IF ~~ THEN REPLY #65200 /* ~Я понимаю. Я ухожу.~ */ GOTO 3
  IF ~~ THEN REPLY #65201 /* ~Я оценил информацию. Теперь умри.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 1.1 1.2 2.0 2.1
  SAY #64306 /* ~Тогда иди... Если найдешь мой посох, верни его в мой гроб. Тогда я успокоюсь...~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD016","GLOBAL",1)
AddJournalEntry(64308,QUEST)
~ EXIT
  IF ~  Global("BD_STAFF_PIECES","BD0130",1)
~ THEN DO ~SetGlobal("BD_SDD016","GLOBAL",1)
AddJournalEntry(70022,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.2 1.3 2.2
  SAY #64307 /* ~Моя могила станет твоей!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~  Global("BD_SDD016","GLOBAL",1)
~ THEN BEGIN 5 // from:
  SAY #64309 /* ~Верни мой посох в могилу... тогда я смогу обрести покой.~ */
  IF ~~ THEN EXIT
END
