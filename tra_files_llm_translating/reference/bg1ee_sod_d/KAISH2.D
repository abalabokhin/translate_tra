// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : KAISH2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~KAISH2~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #23783 /* ~Тобой уже сделано всё необходимое, но теперь я вынуждена остановить тебя. Ты останешься здесь и здесь ты умрешь.~ */
  IF ~~ THEN REPLY #23787 /* ~Зачем нам сражаться? Мы все еще можем уплыть на вашем корабле. Разве мы не можем уплыть все вместе?~ */ GOTO 1
  IF ~~ THEN REPLY #23788 /* ~Ты умрешь, как и весь твой род! Вы все монстры, все до единого!~ */ GOTO 2
  IF ~~ THEN REPLY #23789 /* ~Я не хочу истреблять вас всех. Просто отдай мне карты и корабль, и я покину это место.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #23784 /* ~Зачем нам сражаться? Я не могу позволить тебе уйти, ты слишком много знаешь. Мы могли бы жить в мире, но пролилась кровь, и ты уже никогда не согласишься на это. Придут и другие, чтобы убивать или захватывать. Искатели приключений, такие же, как ты, всегда приходят, так ведь? Нет, я должна сражаться, и тебе придется умереть! Если Селаад вернется, у нас появится надежда, но ты нам уже ничем не сможешь помочь.~ */
  IF ~~ THEN DO ~ForceSpellRES("ohwi925",Myself)
EraseJournalEntry(26940)
EraseJournalEntry(26941)
EraseJournalEntry(26942)
EraseJournalEntry(26943)
EraseJournalEntry(26951)
EraseJournalEntry(26952)
EraseJournalEntry(26953)
EraseJournalEntry(27023)
EraseJournalEntry(27024)
EraseJournalEntry(27025)
EraseJournalEntry(27053)
EraseJournalEntry(27072)
EraseJournalEntry(27191)
EraseJournalEntry(27196)
EraseJournalEntry(27197)
EraseJournalEntry(27228)
EraseJournalEntry(27229)
EraseJournalEntry(27230)
EraseJournalEntry(27252)
EraseJournalEntry(27265)
EraseJournalEntry(27266)
EraseJournalEntry(27438)
EraseJournalEntry(27456)
EraseJournalEntry(27457)
Enemy()
~ SOLVED_JOURNAL #27198 /* ~Таинственный остров
Кайшас не оставила мне выбора, кроме как сразиться с ней. Теперь мне надо быть начеку относительно некоего Селаада, их пропавшего вождя.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #23785 /* ~Да будет так. Мы не покинем остров, но и ты тоже. Никто не должен знать о нас, знать, что мы представляем угрозу. Ты умрешь, даже если нам тоже придется погибнуть! Возможно, Селаад приведет еще один корабль, но пока что отсюда никто не уплывет.~ */
  IF ~~ THEN DO ~ForceSpellRES("ohwi925",Myself)
EraseJournalEntry(26940)
EraseJournalEntry(26941)
EraseJournalEntry(26942)
EraseJournalEntry(26943)
EraseJournalEntry(26951)
EraseJournalEntry(26952)
EraseJournalEntry(26953)
EraseJournalEntry(27023)
EraseJournalEntry(27024)
EraseJournalEntry(27025)
EraseJournalEntry(27053)
EraseJournalEntry(27072)
EraseJournalEntry(27191)
EraseJournalEntry(27196)
EraseJournalEntry(27197)
EraseJournalEntry(27228)
EraseJournalEntry(27229)
EraseJournalEntry(27230)
EraseJournalEntry(27252)
EraseJournalEntry(27265)
EraseJournalEntry(27266)
EraseJournalEntry(27438)
EraseJournalEntry(27456)
EraseJournalEntry(27457)
Enemy()
~ SOLVED_JOURNAL #27199 /* ~Таинственный остров
Я уничтожил Кайшас и тех из ее рода, кто попался мне на пути. Однако мне нужно быть начеку, поскольку некий упомянутый ей Селаад еще может где-нибудь встретиться.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #23786 /* ~Какое великодушие, однако, уплыв отсюда, ты все равно истребишь нас. Придут другие, другие дураки, которые захотят уничтожить нас, потому что мы «зло». Нет, мы должны оставаться здесь в уединении, и поэтому ты тоже останешься. Умри и усни вечным сном, и тогда не познаешь одиночества. Возможно, если Селаад вернется, мы попытаемся снова. А пока мы будем оставаться здесь.~ */
  IF ~~ THEN DO ~ForceSpellRES("ohwi925",Myself)
EraseJournalEntry(26940)
EraseJournalEntry(26941)
EraseJournalEntry(26942)
EraseJournalEntry(26943)
EraseJournalEntry(26951)
EraseJournalEntry(26952)
EraseJournalEntry(26953)
EraseJournalEntry(27023)
EraseJournalEntry(27024)
EraseJournalEntry(27025)
EraseJournalEntry(27053)
EraseJournalEntry(27072)
EraseJournalEntry(27191)
EraseJournalEntry(27196)
EraseJournalEntry(27197)
EraseJournalEntry(27228)
EraseJournalEntry(27229)
EraseJournalEntry(27230)
EraseJournalEntry(27252)
EraseJournalEntry(27265)
EraseJournalEntry(27266)
EraseJournalEntry(27438)
EraseJournalEntry(27456)
EraseJournalEntry(27457)
Enemy()
~ SOLVED_JOURNAL #27200 /* ~Таинственный остров
У Кайшас была возможность остаться в живых, но она предпочла битву на смерть. Она сказала, что у ее народа будет еще один шанс, если вернется Селаад, так что мне не стоит забывать об этом.~ */ EXIT
END
