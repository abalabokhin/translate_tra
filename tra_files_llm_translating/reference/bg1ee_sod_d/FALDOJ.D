// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FALDOJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FALDOJ~

IF ~  HappinessLT(Myself,-290)
~ THEN BEGIN 0 // from:
  SAY #16692 /* ~Не могу больше выносить твоих слабостей. Если я хочу действовать, думаю, мне придется сделать это самой.~ */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
END

IF ~  False()
~ THEN BEGIN 1 // from:
  SAY #16693 /* ~Хорошо, но не забывай, чему я учила тебя, <PRO_GIRLBOY>, обрати свой гнев против тех, кто угрожает Великой Матери.~ */
  IF ~~ THEN DO ~LeaveParty()
SetDialogue("FaldoP")
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #30391 /* ~Избавь меня от своих предрассудков.~ */
  IF ~~ THEN EXTERN ~DORNJ~ 98
END

IF ~~ THEN BEGIN 3 // from:
  SAY #30538 /* ~Я? Мне не интересны вздорные сплет...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 149
END

IF ~~ THEN BEGIN 4 // from:
  SAY #30391 /* ~Избавь меня от своих предрассудков.~ */
  IF ~~ THEN EXTERN ~DORNJ~ 189
END

IF ~~ THEN BEGIN 5 // from:
  SAY #30538 /* ~Я? Мне не интересны вздорные сплет...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 240
END

IF ~~ THEN BEGIN 6 // from:
  SAY #781 /* ~Заткнись, старик. Такие слабаки, как ты, никогда не поддерживали равновесие. Тебе для этого просто не хватает мудрости.~ */
  IF ~~ THEN DO ~AddexperienceParty(2000)
SetGlobal("SeniyadXP","GLOBAL",1)
EraseJournalEntry(26820)
AddJournalEntry(27430,QUEST_DONE)
ActionOverride("Seniyad",Shout(3))
ActionOverride("Seniyad",EscapeAreaObject("druid_escape"))
~ EXIT
  IF ~  IsValidForPartyDialogue("Jaheira")
~ THEN EXTERN ~SENIYA~ 8
END
