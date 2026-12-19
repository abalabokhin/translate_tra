// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DHIGHSUM.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DHIGHSUM~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #1344 /* ~Infidels! How dare you profane our summoning chamber! This holy place is reserved for those of *high class* and solemn bearing. You will suffer greatly for your vile, corrupting intrusion into our domain!~ */
  IF ~~ THEN REPLY #1345 /* ~No, it is *you* who will suffer, monster!~ */ DO ~SetGlobal("Yuanti_Inferno","GLOBAL",1)
Enemy()
~ EXIT
  IF ~~ THEN REPLY #1346 /* ~You know what? You're not scaring me.~ */ DO ~SetGlobal("Yuanti_Inferno","GLOBAL",1)
Enemy()
~ EXIT
  IF ~~ THEN REPLY #1347 /* ~Sorry about the intrusion. I'll just close the door on my way out...~ */ DO ~SetGlobal("Yuanti_Inferno","GLOBAL",1)
Enemy()
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #1348 /* ~I don't think so. Your cowardice sickens me. Your pathetic gods granted you the blessing of a backbone. It is clear to me now that you unholy wretches have degenerated to the point where you don't even have that. No scales, no tail, no backbone, no purpose... truly a wretched form of "life." I will put you out of your misery.~ */
  IF ~~ THEN EXIT
END
