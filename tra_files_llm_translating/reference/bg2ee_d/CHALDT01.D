// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CHALDT01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CHALDT01~

IF ~InPartySlot(LastTalkedToBy,0)
Global("InLost","LOCALS",0)~ THEN BEGIN 0 // from:
  SAY #72176 /* ~I am a part of you that once lingered behind every corner within your soul, <CHARNAME>, but now I grow weaker with each passing day. You have cast me aside.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #72177 /* ~I was formed in Candlekeep in your youth, unaware of your heritage... unaware of the base evil that lurked in your soul. 'Twas I that kept you safe, that knew your limitations, that advised you caution.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #72178 /* ~I am your doubt, <CHARNAME>.~ */
  IF ~~ THEN GOTO 4
END

IF ~!InPartySlot(LastTalkedToBy,0)~ THEN BEGIN 3 // from:
  SAY #72204 /* ~You I do not know. Perhaps it is you that has caused <CHARNAME> to lose me. Away with you, away!~ */
  IF ~~ THEN DO ~ApplySpellRES("ch3away",LastTalkedToBy)~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0
  SAY #73311 /* ~I need not be lost forever. You need not drive me from your heart, <CHARNAME>. Your struggle against the taint of our father has eroded me, but I am not gone yet. You can still reclaim me!~ */
  IF ~~ THEN REPLY #73312 /* ~What are you talking about? How can *you* be my doubt?~ */ GOTO 5
  IF ~~ THEN REPLY #73313 /* ~Putting aside why I would want such a thing as doubt, how is such a thing even possible?~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0 4.1
  SAY #73314 /* ~This plane is an extension of yourself, as am I. I am yet a voice within you, and I needed to address you... just as you needed to address me. What you decide here has power, though not all decisions are conscious ones.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #73315 /* ~Were you to decide to restore me, it would be so. Once you were innocent of power, of murder, of all things dark and tainted. With but a word, all could be restored... you would again be the <PRO_GIRLBOY> you were in Candlekeep.~ */
  IF ~~ THEN REPLY #73316 /* ~And what would become of all the knowledge I have gained? What of the good things?~ */ GOTO 7
  IF ~~ THEN REPLY #73317 /* ~Are you joking? You wish me to give up my power for... for doubt?~ */ GOTO 8
  IF ~~ THEN REPLY #73318 /* ~I fail to see how losing my confidence could benefit me.~ */ GOTO 8
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #73319 /* ~Gone. They must be sacrificed so that the clock may be turned back, so that I may be reclaimed. Do you not understand?~ */
  IF ~~ THEN REPLY #73320 /* ~No, I don't. Why is my doubt so important?~ */ GOTO 8
  IF ~~ THEN REPLY #73322 /* ~Yeah, right. Lose everything, including my confidence? Do you think me insane?~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 6.1 6.2 7.0 7.1
  SAY #73323 /* ~Without limitations to act as the walls of your world, <CHARNAME>, you are adrift in the void. You stumble about, blind. You grasp beyond your reach. Doubt defines limitation.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #73324 /* ~You who are of divine heritage have an even greater need of me. Without doubt, how far will your power grow? When will the lust for it end? What shall be destroyed in your wake? What shall you become?~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #73325 /* ~Doubt is the wall that holds back the taint that you struggle to master. Without me, it would overwhelm you. Without me, you threaten everything... including yourself. Do you understand now?~ */
  IF ~~ THEN REPLY #73326 /* ~I believe so.~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #73327 /* ~Then let us return to a time when I could keep you safe. Reclaim me, <CHARNAME>... cast off your tribulations and let us both be born anew.~ */
  IF ~~ THEN REPLY #73329 /* ~There may be merit in knowing my limitations, but I cannot sacrifice all I have learned. I am needed.~ */ GOTO 12
  IF ~~ THEN REPLY #73330 /* ~And return to the powerless weakling that I once was? Never!~ */ GOTO 12
  IF ~~ THEN REPLY #73332 /* ~There is no going back to what has already passed. What you offer is no answer.~ */ GOTO 12
  IF ~~ THEN REPLY #73333 /* ~What you describe is ignorance. I seek to master myself, not surrender.~ */ GOTO 12
  IF ~~ THEN REPLY #73338 /* ~I would sooner hasten your destruction. By far.~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0 11.1 11.2 11.3 11.4
  SAY #73340 /* ~I see. So there is no room for doubt in the heart of an immortal?~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #73341 /* ~Such is as it was meant to be. With all doubt removed, the path to that which is immortal within you lies one step closer. Face it... if you dare.~ */
  IF ~~ THEN DO ~ApplySpellRES("ch3slay",Myself)~ EXIT
END
