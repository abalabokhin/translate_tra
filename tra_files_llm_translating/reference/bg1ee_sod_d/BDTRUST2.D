// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDTRUST2.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDTRUST2~

IF ~  Global("BD_MDD1099_Trusty2","LOCALS",0)
~ THEN BEGIN 0 // from:
  SAY #61302 /* ~<CHARNAME>, ты здесь. Хорошо. Торсин де Ленси просил послать за тобой, если ты вернёшься.~ */
  IF ~~ THEN REPLY #61303 /* ~Я сейчас же поговорю с ним и остальными военачальниками в лагере.~ */ GOTO 1
  IF ~~ THEN REPLY #61304 /* ~Ох...ТЕПЕРЬ он хочет видеть меня. Разумеется. Ладно, где можно найти его и остальных военачальников?~ */ GOTO 1
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN REPLY #61305 /* ~Я не отвечаю де Ленси, и уж тем более не стану отвечать тебе.~ */ EXTERN ~BDCORWIJ~ 164
  IF ~  !IsValidForPartyDialogue("corwin")
~ THEN REPLY #61305 /* ~Я не отвечаю де Ленси, и уж тем более не стану отвечать тебе.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #61306 /* ~В лагере их нет, <PRO_SIRMAAM>. Они отправились в Ущелье Мертвеца. Каэлар предложила переговоры, и военачальники отбыли на встречу с ней. Доберись туда как можно скорее и присоединись к переговорам.~ */
  IF ~~ THEN DO ~AddJournalEntry(66741,QUEST_DONE)
AddJournalEntry(66742,QUEST)
SetGlobal("BD_MDD1099_Trusty2","LOCALS",1)
EscapeAreaObject("ff_camp")
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.3
  SAY #61308 /* ~Прости меня, <PRO_SIRMAAM>. Торсин и остальные военачальники отправились в Ущелье Мертвеца на переговоры с Каэлар. Полагаю, ты тоже хочешь принять в них участие... Говорят, она готова сдаться, если получит твою голову.~ */
  IF ~~ THEN REPLY #61309 /* ~Она готова сдаться? Это что-то новенькое. Говоришь, они ведут переговоры в Ущелье Мертвеца?~ */ GOTO 3
  IF ~~ THEN REPLY #61310 /* ~... Что?~ */ GOTO 3
  IF ~~ THEN REPLY #61311 /* ~Пусть сначала попробует достать её.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.1 2.2
  SAY #61312 /* ~Они ведут переговоры в Ущелье Мертвеца. Если хочешь сам решить свою судьбу, советую тебе отправиться туда сейчас же.~ */
  IF ~~ THEN DO ~AddJournalEntry(66742,QUEST)
AddJournalEntry(66741,QUEST_DONE)
SetGlobal("BD_MDD1099_Trusty2","LOCALS",1)
EscapeAreaObject("ff_camp")
~ EXIT
END
