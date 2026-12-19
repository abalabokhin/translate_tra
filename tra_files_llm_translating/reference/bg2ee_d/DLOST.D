// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DLOST.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DLOST~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #25428 /* ~*sniff* I... I'm lost. I can't find me mommy...~ */
  IF ~~ THEN REPLY #25429 /* ~Where do you live, child?~ */ GOTO 1
  IF ~~ THEN REPLY #25430 /* ~Who is your mother? Perhaps I can find her for you.~ */ GOTO 2
  IF ~~ THEN REPLY #25432 /* ~Quit your sniveling, child.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0 2.0
  SAY #25433 /* ~We... we don't live anywhere. *sniff* Mommy doesn't have any money.~ */
  IF ~~ THEN REPLY #25434 /* ~I see. Maybe tell me about your mother... maybe I can find her for you.~ */ GOTO 2
  IF ~PartyGoldGT(0)
~ THEN REPLY #25436 /* ~Here, child... here's a gold piece for you. Buy yourself some food... and give the rest to your mother when you see her.~ */ DO ~TakePartyGold(1)
~ GOTO 4
  IF ~~ THEN REPLY #25435 /* ~Oh, don't bother me then, you little street urchin.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.0
  SAY #25437 /* ~Me mommy is... is... she's my mommy... *sniff* I just want my mommy! Please, please, I just want my mommy!~ */
  IF ~~ THEN REPLY #25438 /* ~Shhh, tell me where you live, then.~ */ GOTO 1
  IF ~~ THEN REPLY #25439 /* ~This is ridiculous. Stop sniveling, child.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 0.2 1.2 2.1
  SAY #25442 /* ~B-b-b-but... I... I... *sniff* wwaaAAAAHHHH!~ */
  IF ~!IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("KELDORN")~ THEN DO ~EscapeArea()
~ EXIT
  IF ~IsValidForPartyDialogue("VICONIA")~ THEN DO ~EscapeArea()
~ EXTERN ~VICONIJ~ 55
  IF ~!IsValidForPartyDialogue("VICONIA")
IsValidForPartyDialogue("KELDORN")~ THEN DO ~EscapeArea()
~ EXTERN ~KELDORJ~ 137
END

IF ~~ THEN BEGIN 4 // from: 1.1
  SAY #25444 /* ~Y-y-yes, <SIRMAAM>. Th-thank you. *sniff* Ye're an awfully nice person.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
