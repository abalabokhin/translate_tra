// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : LOBAR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~LOBAR~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 10 9 even though they appear after this state */
~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8213 /* ~Risa~ */
  IF ~ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN REPLY #8222 /* ~I don't care. Keep quiet and fall back into line.~ */ GOTO 1
  IF ~ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN REPLY #8223 /* ~You are very arrogant, Anomen.~ */ GOTO 2
  IF ~~ THEN REPLY #8224 /* ~Aye, and a bloody campaign it was. I slew twenty of the beasts during that scorching summer. ~ */ GOTO 3
  IF ~~ THEN REPLY #8225 /* ~Very impressive. I can see how you might find these incidental skirmishes a bit easy.~ */ GOTO 4
  IF ~ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #8226 /* ~Twenty giants, Anomen? I find that hard to believe. You are very arrogant.~ */ GOTO 5
  IF ~ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN REPLY #8227 /* ~My amazing brain told me you would return! I trust you are taking fine care of Aerie? Yes, the sparkle in her eye has returned. It is best she leave this place behind her.~ */ GOTO 6
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #8214 /* ~A fine speech, but not practical. The Shadow Druid enclave I have begun offers solutions, and will purge enemies of nature. You look defiant, but you can do nothing.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #8215 /* ~Risa~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #8216 /* ~But time has passed quickly. We've adventuring to do, and I suggest that we get back to it.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #8217 /* ~Ugh. These pathetic skirmishes of ours aren't worth the time I spend cleaning my weapons after the battle. Ah, the Order's campaign against the Hillgnasher giants—now that brought the blood up!~ [ANOMEN64] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.4
  SAY #8218 /* ~Adratha~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.5
  SAY #8219 /* ~Adratha~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 10 9 even though they appear after this state */
~ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN BEGIN 7 // from:
  SAY #8220 /* ~Shadow Thief~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 10 9 even though they appear after this state */
~True()
~ THEN BEGIN 8 // from:
  SAY #8221 /* ~You served in campaigns against the giants?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 9 // from:
  SAY #9189 /* ~And what you don't want to steal? ...I trust not your boundless glee, my parrot, for something in it jingles with the sound of silver.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~~ THEN BEGIN 10 // from:
  SAY #9190 /* ~Silver? Or gold? We pluck it from every corpse we find and steal it from every chest that we encounter!~ */
  IF ~~ THEN EXIT
END
