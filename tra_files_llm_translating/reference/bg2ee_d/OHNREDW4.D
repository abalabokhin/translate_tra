// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNREDW4.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNREDW4~

IF ~~ THEN BEGIN 0 // from:
  SAY #93224 /* ~It's certainly better than the last—minotaur versus halfling is good for a laugh, but I like real competitions. Still, that mercenary doesn't have a chance. What convinced him to take on Ghallus?~ */
  IF ~~ THEN EXTERN ~OHNREDW3~ 1
END

IF ~  NumberOfTimesTalkedTo(0)
Global("ohn_gladiator_fight","oh6300",3)
~ THEN BEGIN 1 // from:
  SAY #93226 /* ~Experienced gladiators WOULD make the best bodyguards, but they can't be trusted—especially Ghallus here. It's a pity, really... Oh, look! The mercenary's done for. You should have been honest and told him you'd give him a big sack for his body.~ */
  IF ~~ THEN DO ~AddJournalEntry(94484,QUEST)
SetGlobal("ohn_gladiator_fight","oh6300",4)
ActionOverride("ohnghall",MoveToPointNoInterrupt([1335.1625]))
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #93276 /* ~Violent. Bloody. Messy. A shame you missed it. Not as grand as the pits back in Thay, but a decent show nonetheless.~ */
  IF ~~ THEN EXTERN ~OHNTHKNI~ 0
END

IF ~~ THEN BEGIN 3 // from:
  SAY #93280 /* ~Ha ha ha! Leave him alone, Xaved. He's right—we have much "bloody work" ahead of us. Speaking of which, we need to discuss the safety protocol in place to protect Lanneth while she's experimenting... ~ */
  IF ~~ THEN EXIT
END

IF ~  !NumberOfTimesTalkedTo(0)
~ THEN BEGIN 4 // from:
  SAY #93283 /* ~Leave! Mercenaries are not permitted here.~ */
  IF ~~ THEN EXIT
END
