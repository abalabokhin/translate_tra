// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : QUONIN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~QUONIN~

IF ~false()~ THEN BEGIN 0 // from:
  SAY #15528 /* ~Ah! I thought I knew all who passed through Waukeen's Promenade. I am Mira. Look over my wares and ask me whatever you like.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~false()~ THEN BEGIN 1 // from:
  SAY #15532 /* ~Yes, certainly, can I see what you have for sale?~ */
  IF ~~ THEN DO ~~ JOURNAL #15809 /* ~The prophecy of Sekolah

I have defeated the king's monster, and he has ordered the opposing priestess sacrificed to Sekolah. I am now the "chosen one," and the king intends to have me kill the leader of a group of rebels outside of the city and return with his heart... for which he will reward me with great riches. I am to see High Priestess Senityili in her temple to get more information on how to reach the rebel encampment. Until then, I have the run of the city.~ */ EXIT
END

IF ~false()~ THEN BEGIN 2 // from:
  SAY #15538 /* ~Perhaps you might tell me where I could find an inn, a place where information can easily be obtained?~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~false()~ THEN BEGIN 3 // from:
  SAY #15539 /* ~Do you know anything of the Cowled Wizards?~ */
  IF ~~ THEN DO ~AddexperienceParty(500)
ReputationInc(1)
~ EXIT
END

IF ~false()~ THEN BEGIN 4 // from:
  SAY #15540 /* ~Can you perhaps tell me something of the Shadow Thieves here in Athkatla?~ */
  IF ~~ THEN DO ~AddexperienceParty(500)
ReputationInc(1)
~ EXIT
END

IF ~false()~ THEN BEGIN 5 // from:
  SAY #15541 /* ~I'm looking for special equipment, perhaps something potent and magical. Do you have something like that?~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~false()~ THEN BEGIN 6 // from:
  SAY #15542 /* ~I'm not interested. Please excuse me.~ */
  IF ~~ THEN DO ~~ EXIT
END
