// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DLORD.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DLORD~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #27436 /* ~Who dares enter my private chambers unbidden? I gave orders that I was not to be disturbed! Oh... I see. You must be in league with them. Yes. You think I don't know, that I can't hear the whispers in dark corners?~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #27437 /* ~The voices are different, but it is the same song. The song of treason! I shall silence the song forever! I am Lord Fallon Maluradek, Hero of the Storm-Barrows, Slayer of the Azure Wyrm Aehirglass! And I shall silence all of you traitorous dogs!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
