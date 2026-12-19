// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CHALIN01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CHALIN01~

IF ~NumTimesTalkedTo(0)
InPartySlot(LastTalkedToBy,0)~ THEN BEGIN 0 // from:
  SAY #72148 /* ~I am a part of you that you have forgotten, <CHARNAME>. I am a piece of you that you have set aside.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #72149 /* ~It was I that grew up in Candlekeep, unaware of my heritage... unaware of the base evil that lurked in my soul. I left my home long ago with bright eyes to face the world.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #72150 /* ~I am your innocence, <CHARNAME>.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #72151 /* ~I need not be lost forever. You need not drive me from your heart, <CHARNAME>. Your struggle against the taint of our father has eroded me, but I am not gone yet. You can still reclaim me!~ */
  IF ~~ THEN REPLY #73293 /* ~Reclaim my innocence? And how do you propose I do that?~ */ GOTO 5
  IF ~~ THEN REPLY #73294 /* ~What are you talking about? How can *you* be my innocence?~ */ GOTO 5
END

IF ~!InPartySlot(LastTalkedToBy,0)~ THEN BEGIN 4 // from:
  SAY #72175 /* ~You I do not know. No doubt it is you who has caused <CHARNAME> to lose me forever! Away, away!~ */
  IF ~~ THEN DO ~ApplySpellRES("ch3away",LastTalkedToBy)~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.0 3.1
  SAY #73295 /* ~This plane is an extension of yourself, as am I. You have a need to address your dwindling innocence, and so you have brought me forth. What you decide here has power, though not all decisions are conscious ones.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #73296 /* ~Were you to decide to restore me, it would be so. You would be an innocent anew, just as the day you left Candlekeep so long ago... the horror of recent events would be forever behind you.~ */
  IF ~~ THEN REPLY #73297 /* ~And what of all my good experiences? All the knowledge and power I have gained?~ */ GOTO 7
  IF ~~ THEN REPLY #73298 /* ~And why would I want my innocence back?~ */ GOTO 8
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #73299 /* ~Gone. They must be sacrificed so that the clock may be turned back, so that I may be reclaimed. Do you not understand?~ */
  IF ~~ THEN REPLY #73303 /* ~No, I don't. Why is my innocence so important?~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 6.1 7.0
  SAY #73300 /* ~Do you wish to keep fighting the same endless battle against the nature you were born with? Think, for a moment, at how much you have changed since that fateful day in Candlekeep.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #73301 /* ~You have killed many, bathed yourself in blood. And the darker portions of your soul have come forth whether you have liked it or not. Do you not believe this will only continue?~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #73302 /* ~Let us return to a time when such trials did not have to be faced. Reclaim me, <CHARNAME>... cast off your tribulations and let us both be born anew.~ */
  IF ~~ THEN REPLY #73304 /* ~As much as I might like to be an innocent once again, I cannot sacrifice all that I have gained. I am needed as I am.~ */ GOTO 11
  IF ~~ THEN REPLY #73305 /* ~There is no going back to what has already passed. What you offer is no answer.~ */ GOTO 11
  IF ~~ THEN REPLY #73306 /* ~What you describe is ignorance. I seek to master myself, not surrender.~ */ GOTO 11
  IF ~~ THEN REPLY #73307 /* ~Return to the powerless, frightened young <PRO_MANWOMAN> I was? Never.~ */ GOTO 11
  IF ~~ THEN REPLY #73308 /* ~A tempting offer, yet all I am tells me this cannot be. My innocence is long lost.~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0 10.1 10.2 10.3 10.4
  SAY #73309 /* ~I see. So there is no room for innocence in the heart of an immortal?~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #73310 /* ~Such is as it was meant to be. With innocence dead, the path to that which is immortal within you lies one step closer. Face it... if you dare.~ */
  IF ~~ THEN DO ~ApplySpellRES("ch3slay",Myself)~ EXIT
END
