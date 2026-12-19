// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BSHOP01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BSHOP01~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #25842 /* ~Ahhh... perhaps you might have an interest in perusing some stolen goods, hm? Perfectly good items... cheap prices... "win-win" situation?~ */
  IF ~~ THEN REPLY #25843 /* ~Sure, let me see what you have.~ */ GOTO 1
  IF ~Global("knowsmurders","GLOBAL",1)
Global("MurdersSolved","GLOBAL",0)~ THEN REPLY #25847 /* ~What do you know about the murders in this area?~ */ GOTO 3
  IF ~~ THEN REPLY #45794 /* ~Could I ask you a few questions, perhaps?~ */ GOTO 4
  IF ~~ THEN REPLY #25844 /* ~No, I'm not interested.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0 3.0
  SAY #25845 /* ~All right, then... let's just move a few steps here so we can't be easily overseen...~ */
  IF ~!IsValidForPartyDialog("Keldorn")~ THEN DO ~StartStore("bshop01",LastTalkedToBy())
~ EXIT
  IF ~IsValidForPartyDialog("Keldorn")~ THEN EXTERN ~KELDORJ~ 121
END

IF ~~ THEN BEGIN 2 // from: 0.3
  SAY #25846 /* ~Your loss, my <PRO_LADYLORD>... If you decide to say anything about me, though, there will be trouble...~ */
  IF ~!IsValidForPartyDialog("Anomen")~ THEN EXIT
  IF ~IsValidForPartyDialog("Anomen")~ THEN EXTERN ~ANOMENJ~ 195
END

IF ~~ THEN BEGIN 3 // from: 0.1
  SAY #25848 /* ~Heh... more than I want to... but less than some. Apparently, the creature eats the skin from his victims and then leaves them for dead... but that's all I know.~ */
  IF ~~ THEN REPLY #25849 /* ~Very well, then... Let me see your wares...~ */ GOTO 1
  IF ~~ THEN REPLY #25850 /* ~I'll be on my way, then.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.2
  SAY #45795 /* ~Nope. Answerin' questions only leads one into trouble. At least, that's been my experience. Excuse me, then, if I go stand somewhere else.~ */
  IF ~~ THEN DO ~RunAwayFrom(LastTalkedToBy,30)~ EXIT
END
