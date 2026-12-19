// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GAMES3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GAMES3~

IF ~RandomNum(38,1)
~ THEN BEGIN 0 // from:
  SAY #19305 /* ~You don't sound like you like Tolgerias very much.~ */
  IF ~PartyGoldGT(0)
~ THEN REPLY #19306 /* ~I doubt he'd want me to say anything about his business.~ */ DO ~TakePartyGold(1)
~ GOTO 1
  IF ~PartyGoldGT(1)
~ THEN REPLY #19308 /* ~Your name is well known amongst those who watch. Your life's thread is bright indeed, though in your path lies many a dark and frayed end.~ */ DO ~TakePartyGold(2)
~ GOTO 2
  IF ~PartyGoldGT(4)
~ THEN REPLY #19310 /* ~You know something about Valygar?~ */ DO ~TakePartyGold(5)
~ GOTO 3
  IF ~PartyGoldGT(9)
~ THEN REPLY #19312 /* ~I should be going.~ */ DO ~TakePartyGold(10)
~ GOTO 4
  IF ~~ THEN REPLY #19339 /* ~I am <CHARNAME>. Who are you?~ */ GOTO 6
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #19314 /* ~This spell heals the character by 14 Hit Points.~ */
  IF ~~ THEN DO ~GiveGoldForce(36)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #19315 /* ~Do you know what it is he's so obsessed with?~ */
  IF ~~ THEN DO ~GiveGoldForce(72)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #19316 /* ~I think I should be going. Excuse me.~ */
  IF ~~ THEN DO ~GiveGoldForce(180)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #19317 /* ~Nay, I suppose not. The bloody fool has been lurking about the guild house, setting up his plans without telling anyone. Hmph.~ */
  IF ~~ THEN DO ~GiveGoldForce(360)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 7.0 7.1 7.2 7.3
  SAY #19318 /* ~You don't sound like you like Tolgerias very much.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.4 7.4
  SAY #19338 /* ~I think I would ask you the same question!~ */
  IF ~~ THEN EXIT
END

IF ~True()
~ THEN BEGIN 7 // from:
  SAY #19408 /* ~Members of your order arrested a friend of mine, Imoen. I want to know where she is before I agree to do anything.~ */
  IF ~PartyGoldGT(0)
~ THEN REPLY #19307 /* ~Excuse me, I must be going.~ */ DO ~TakePartyGold(1)
~ GOTO 5
  IF ~PartyGoldGT(1)
~ THEN REPLY #19309 /* ~Did he, now? Find the so-called murderer, is it? Bah. The fool should let up on this nonsense.~ */ DO ~TakePartyGold(2)
~ GOTO 5
  IF ~PartyGoldGT(4)
~ THEN REPLY #19311 /* ~You don't sound like you like Tolgerias very much.~ */ DO ~TakePartyGold(5)
~ GOTO 5
  IF ~PartyGoldGT(9)
~ THEN REPLY #19313 /* ~Hmph. Him and his group of allies are simply obsessed, they are. They're going to end up endangering the entire guild, I think.~ */ DO ~TakePartyGold(10)
~ GOTO 5
  IF ~~ THEN REPLY #19440 /* ~Ah, I see you have tracked me down here. Have you changed your mind regarding my proposal?~ [VALYGA85] */ GOTO 6
END
