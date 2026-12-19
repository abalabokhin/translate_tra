// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : REVEN3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~REVEN3~

IF ~!PartyHasItem("DAGG03")
~ THEN BEGIN 0 // from:
  SAY #10256 /* ~I... no. The memory of the events fills my heart with bile, <CHARNAME>. I cannot continue. Another time, perhaps.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~PartyHasItem("DAGG03")
~ THEN BEGIN 1 // from:
  SAY #10257 /* ~That is your considered opinion, is it? You would prefer I lance the heart of a helpless child? You are more of a dolt than I thought, perhaps.~ */
  IF ~~ THEN REPLY #10463 /* ~Actually, I would rather enjoy seeing you beg, Viconia.~ */ GOTO 2
  IF ~~ THEN REPLY #10464 /* ~Very well. A few moments. Hold, now... you are shaking visibly! What is the matter?~ */ GOTO 3
  IF ~~ THEN REPLY #10465 /* ~Well, I see that you are finally awake. I hope that your pathetic exertions of last night brought at least one of us some measure of pleasure.~ [VICONI87] */ GOTO 4
  IF ~~ THEN REPLY #10466 /* ~Pathetic? It sure didn't take you long to run cold again.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.3 3.1
  SAY #10628 /* ~Ulitharid~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #10629 /* ~Alhoon~ */
  IF ~~ THEN REPLY #10630 /* ~Tell me... did Gorion tell you many tales of the Underdark? Did he, perchance, mention some of the races that lived below?~ [VICONI94] */ GOTO 4
  IF ~~ THEN REPLY #10631 /* ~I've no interest in talking, Viconia... and even less in the Underdark.~ */ GOTO 2
END

IF ~~ THEN BEGIN 4 // from: 1.2 3.0
  SAY #10632 /* ~He told a few tales, but not many. Tell me of these races, if you wish to.~ */
  IF ~~ THEN DO ~TakePartyItem("DAGG03")
DestroyItem("DAGG03")
AddexperienceParty(900)
Kill("REVEN")
~ EXIT
END
