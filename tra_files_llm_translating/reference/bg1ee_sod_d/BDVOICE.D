// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDVOICE.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDVOICE~

IF ~~ THEN BEGIN 0 // from:
  SAY #37830 /* ~БОЛЬШЕ терпения, Хефернаан? Я ждал десятилетия этого момента и подожду еще, пока не смогу свободно вернуться на Первичный План.~ [BD37830] */
  IF ~~ THEN EXTERN ~BDHEPHER~ 2
END

IF ~~ THEN BEGIN 1 // from:
  SAY #37832 /* ~Твои слова красочно обрисовывали картину, Хефернаан, но твои неудачи говорят обратное.~ [BD37832] */
  IF ~  Gender(Player1,FEMALE)
~ THEN EXTERN ~BDHEPHER~ 3
  IF ~  Gender(Player1,MALE)
~ THEN EXTERN ~BDHEPHER~ 4
END

IF ~~ THEN BEGIN 2 // from:
  SAY #65133 /* ~Подожди... здесь кто-то есть. Мы не одни.~ [BD65133] */
  IF ~~ THEN EXTERN ~BDHEPHER~ 5
END

IF ~~ THEN BEGIN 3 // from:
  SAY #65135 /* ~Хм, это не освободитель и не наёмник. Наконец отпрыск Баала в пределах досягаемости. Принеси мне его кровь!~ [BD65135] */
  IF ~  Gender(Player1,FEMALE)
~ THEN DO ~ActionOverride("bdhepher",Enemy())
ActionOverride("bdesseri",Enemy())
ActionOverride("bdolvena",Enemy())
ActionOverride("cutspy",DestroySelf())
DisplayStringHead("bdhepher",37838)
AddJournalEntry(59795,QUEST)
~ EXIT
  IF ~  Gender(Player1,MALE)
~ THEN DO ~ActionOverride("bdhepher",Enemy())
ActionOverride("bdesseri",Enemy())
ActionOverride("bdolvena",Enemy())
ActionOverride("cutspy",DestroySelf())
DisplayStringHead("bdhepher",46374)
AddJournalEntry(59795,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #37837 /* ~Твое прибытие неожиданно, дитя Баала, но желанно. Хефернаан! Я хочу их крови!~ [BD37837] */
  IF ~  Gender(Player1,FEMALE)
~ THEN DO ~ActionOverride("bdhepher",Enemy())
ActionOverride("bdesseri",Enemy())
ActionOverride("bdolvena",Enemy())
ActionOverride("cutspy",DestroySelf())
DisplayStringHead("bdhepher",37838)
AddJournalEntry(59795,QUEST)
~ EXIT
  IF ~  Gender(Player1,MALE)
~ THEN DO ~ActionOverride("bdhepher",Enemy())
ActionOverride("bdesseri",Enemy())
ActionOverride("bdolvena",Enemy())
ActionOverride("cutspy",DestroySelf())
DisplayStringHead("bdhepher",46374)
AddJournalEntry(59795,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #37845 /* ~То есть Ур-Готоз хочет мне отомстить? Мне было интересно, кто мешал моим пехотинцам на Первичном Плане. С ним нужно будет разобраться незамедлительно. Как и с тобой, черный страж.~ [BD37845] */
  IF ~~ THEN DO ~ActionOverride("bdhepher",Enemy())
ActionOverride("bdesseri",Enemy())
ActionOverride("bdolvena",Enemy())
DisplayStringHead("bdhepher",37841)
DisplayStringHead("bdolvena",37839)
AddJournalEntry(59795,QUEST)
~ EXIT
END
