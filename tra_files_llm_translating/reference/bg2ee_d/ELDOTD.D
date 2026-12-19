// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ELDOTD.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ELDOTD~

IF ~~ THEN BEGIN 0 // from:
  SAY #0 /* ~<NO TEXT>~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #3285 /* ~Our... our homes were open places of marble pillars and vistas from which you could watch the entire mountain range below. There was no place you could not spread your wings...~ */
  IF ~~ THEN REPLY #3286 /* ~We cherished the wind and the rains... we breathed in life, <CHARNAME>, and lived in peace with each other.~ */ GOTO 2
  IF ~~ THEN REPLY #3287 /* ~Shazzellim +1~ */ GOTO 3
  IF ~~ THEN REPLY #3288 /* ~There were distinct societies among us, as I remember. There were... great aerial warriors who defended us, possessing glass weapons that radiated in the sunlight...~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #3289 /* ~And my own class pursued art and knowledge, building the great buildings and filling them with glorious wonders. It... it was...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #3290 /* ~...I am sorry, <CHARNAME>, I can speak of it no longer. I think of my lost home, and I am reminded of my poor uncle Quayle. It... it simply wrenches my heart...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #3291 /* ~...I am sorry, <CHARNAME>, I can speak of it no longer. I am suddenly homesick, as silly as that seems. I miss... so much, it makes me ache. I suppose I must seem very foolish to you.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #3292 /* ~I... I must seem very foolish to you, I suppose. I will not bother you again, <CHARNAME>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #3293 /* ~I... Everyone here seems so unhappy and severe... I—I am so unused to living this way. In the circus, we always were cheerful. Or, at least, Uncle Quayle was determined to be.~ [AERIE90] */
  IF ~~ THEN REPLY #3294 /* ~He used to say that a frown would never get anything useful done. I think everyone could use some cheering up... What about you, <CHARNAME>?~ */ GOTO 7
  IF ~~ THEN REPLY #3295 /* ~*giggle* A chicken? Now, that would be a neat trick! I'll have to work on that, you silly man! Ha ha ha!~ */ GOTO 8
  IF ~~ THEN REPLY #3296 /* ~Quayle has called for Aerie

After receiving a message from Quayle asking for our help, Aerie has asked that we go and see him in the promenade circus tent as soon as possible.~ */ GOTO 9
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #3297 /* ~*sigh* I suppose that's true. It's too bad... Quayle used to go out of his way to make sure I laughed. Even in the worst of times. But I suppose it can't be helped.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.1
  SAY #3298 /* ~You are not as serious as many druids I have met, Cernd. Some even disapprove of me because I am... I am... I'd... hmm... I don't really know why. Boo will not tell me either.~ [MINSC69] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 6.2
  SAY #3299 /* ~Oh. I... I suppose it is... rather silly, after all. Quayle was, still, a... a wonderful man. But... I suppose you are not interested...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #3300 /* ~Yes, I suppose your... recent life would leave little to laugh about. One day... one day this will all be over for you, <CHARNAME>. And then maybe we can *all* laugh.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #3301 /* ~A friend of Quayle's needs help

With Quayle dead, Aerie received a letter that was intended for him, apparently from an old friend of his named Raelis who was in need of help. Aerie has asked that we at least go and talk to this woman, who is in a playhouse beneath the Five Flagons Inn in the Bridge District.~ */
  IF ~~ THEN EXTERN ~KROTAN~ 2
END

IF ~~ THEN BEGIN 12 // from:
  SAY #3302 /* ~Chain Contingency—Spell Turning~ */
  IF ~~ THEN EXTERN ~AJANTD~ 8
END
