// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KORGANF.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KORGANF~

IF ~False()~ THEN BEGIN 0 // from:
  SAY #2417 /* ~Ye nae made your way to the accursed crypt then? Ye can ne'er send a longlimb to do what's a dwarven task by divine right! What is it that ye want?~ */
  IF ~~ THEN REPLY #2428 /* ~We seek a strong warrior to accompany us. Would you be such a person? ~ */ GOTO 2
  IF ~~ THEN REPLY #2551 /* ~Stop your pitiful whining, dwarf, and waddle aside.~ */ GOTO 1
  IF ~~ THEN REPLY #2429 /* ~Sorry for bothering you, Korgan. We'll be on our way.~ */ GOTO 7
END

IF ~~ THEN BEGIN 1 // from: 0.1 8.2
  SAY #2552 /* ~Ye've tested me mettle fer the last and final time! Ye'll beg me to kill ye soon enough! Have at thee!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 8.0
  SAY #2553 /* ~Aye. Strength is me birthright. Courage me inheritance. War me destiny. But why should I join a motley band of beggars like ye?~ */
  IF ~~ THEN REPLY #2554 /* ~Good company, great risk, and... treasure. Perhaps more than you could imagine.~ */ GOTO 3
  IF ~~ THEN REPLY #2556 /* ~If that's the way you feel about us, then so be it. We'll leave you to yourself.~ */ GOTO 4
  IF ~~ THEN REPLY #2559 /* ~We have loot. Money. And we'll give you 100 gold of it if you join our party for the next few months.~ */ GOTO 5
  IF ~~ THEN REPLY #2560 /* ~For your mercenary services, we'll offer 500 gold. Any questions?~ */ GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #2561 /* ~Hell and damnation, fools! Me head can imagine a fair horde. I've no impulse to travel with a sad bunch of may-dewed prickmedainties. Return when the reason is better than yer company alone.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #2562 /* ~Good! Then leave a farctated dwarf before I rend ye limbless.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.2
  SAY #2563 /* ~100 gold? Nay nearly enough of the kingdom's coin to interest one so battle-proven! Return when the money purse ye carry grows deeper.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 2.3
  SAY #2565 /* ~500 gold? Aye, there be a fair venture. Consider me a comrade-in-arms. I'll just secret the coin away from ye, so's ye don't think o' cheatin' away with it.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.2 8.1
  SAY #2430 /* ~Cease yer prattle then... unless ye've something useful in that cakehole.~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 8 // from:
  SAY #2567 /* ~So what musters yer interest in just another bibulous dwarf?~ [KORGAN87] */
  IF ~~ THEN REPLY #2568 /* ~We seek a strong warrior to accompany us. Would you be such a person? ~ */ GOTO 2
  IF ~~ THEN REPLY #2569 /* ~We're sorry for bothering you, Korgan. We'll see ourselves out.~ */ GOTO 7
  IF ~~ THEN REPLY #2570 /* ~Gnaw my arse! We just have no use for drunk blowhards who spend more time on a bar stool than a battlefield.~ */ GOTO 1
END
