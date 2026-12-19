// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GORARC1.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GORARC1~

IF ~Global("LightTheFire","GLOBAL",1)~ THEN BEGIN 0 // from:
  SAY #62328 /* ~Ahh... few things in life are as fine as the simple pleasure of a warm fire. ~ */
  IF ~~ THEN REPLY #62329 /* ~Who are you?~ */ GOTO 1
  IF ~~ THEN REPLY #62330 /* ~Are you a ghost?~ */ GOTO 1
  IF ~~ THEN REPLY #62331 /* ~I have better things to do than chat with spirits.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #62332 /* ~I am Giltham, the temple archivist. I look after things around here—mostly maintaining the library and waking the old priest for services. But I was not expecting visitors.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.2 3.0 5.1 5.2 6.1 7.1
  SAY #62333 /* ~I would offer to give you a tour of the library, but it is so nice and warm by this fire. I hope you understand if I prefer to stay right here.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.0
  SAY #62334 /* ~It seems as if the outside world has abandoned us. It is just myself and the old priest here now, wandering amongst the dusty archives.~ */
  IF ~~ THEN REPLY #62335 /* ~Thanks for your life story. Riveting stuff, really. Excuse me while I go find somewhere to take a nap.~ */ GOTO 2
  IF ~~ THEN REPLY #62336 /* ~Can you tell me anything about the old priest?~ */ GOTO 4
  IF ~~ THEN REPLY #62337 /* ~Do you know how I can get into the lower levels?~ */ GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 3.1 6.2 7.0
  SAY #62338 /* ~There is little to tell. A good man, though he has become forgetful in his old age. Perhaps you should speak with him. His chambers are near the northeast corner of the temple.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #62339 /* ~Approach him with caution. He has developed quite the temper. When I wake him up in the morning, the only way to calm him down is to have his favorite slippers ready and waiting.~ */
  IF ~~ THEN REPLY #62340 /* ~What about the dungeon below the temple? Do you know how to get in?~ */ UNSOLVED_JOURNAL #63815 /* ~Open the portal to the temple's lower levels

The ghost of the temple's archivist suggested I seek out the forgetful old priest—though I doubt he's even still alive.~ */ GOTO 6
  IF ~~ THEN REPLY #62341 /* ~Thanks for the advice, but I need to be going.~ */ UNSOLVED_JOURNAL #63815 /* ~Open the portal to the temple's lower levels

The ghost of the temple's archivist suggested I seek out the forgetful old priest—though I doubt he's even still alive.~ */ GOTO 2
  IF ~~ THEN REPLY #62342 /* ~Slippers. You really are senile, aren't you? I think I've wasted enough time chatting with you.~ */ UNSOLVED_JOURNAL #63813 /* ~Open the portal to the temple's lower levels

It seems the way to get down to the next level is by performing some type of ritual. Since this is a temple, I imagine the altar would have something to do with this.~ */ GOTO 2
END

IF ~~ THEN BEGIN 6 // from: 3.2 5.0
  SAY #62344 /* ~To open the gate, you must first perform the ritual. But only the brave or foolish venture beneath, for there are dark secrets buried under this temple.~ */
  IF ~~ THEN REPLY #62346 /* ~Uh... I'm a little rusty on the how the ritual works. Can you refresh my memory?~ */ UNSOLVED_JOURNAL #63813 /* ~Open the portal to the temple's lower levels

It seems the way to get down to the next level is by performing some type of ritual. Since this is a temple, I imagine the altar would have something to do with this.~ */ GOTO 7
  IF ~~ THEN REPLY #62347 /* ~Thanks for the advice, but I can't stay to talk anymore. I need to be going.~ */ GOTO 2
  IF ~~ THEN REPLY #62348 /* ~Can you tell me anything about the old priest?~ */ GOTO 4
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #62349 /* ~Within the archives, we once kept a sacred scroll describing the ritual. But lately things have gone... missing. I apologize for this. Perhaps you should speak to the old priest.~ */
  IF ~~ THEN REPLY #62352 /* ~Can you tell me anything about the old priest?~ */ UNSOLVED_JOURNAL #63815 /* ~Open the portal to the temple's lower levels

The ghost of the temple's archivist suggested I seek out the forgetful old priest—though I doubt he's even still alive.~ */ GOTO 4
  IF ~~ THEN REPLY #62354 /* ~Thanks for the advice, but I can't stay to talk anymore. I need to be going.~ */ GOTO 2
END

IF ~Global("LightTheFire","GLOBAL",0)~ THEN BEGIN 8 // from:
  SAY #63955 /* ~Cold, so very cold...~ */
  IF ~~ THEN DO ~SetNumTimesTalkedTo(0)
~ EXIT
END
