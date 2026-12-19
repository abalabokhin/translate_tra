// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PDWARF01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PDWARF01~

IF ~!Dead("pmaster")
~ THEN BEGIN 0 // from:
  SAY #37035 /* ~Aaaah! Please leave me be! I have done nothing!~ */
  IF ~~ THEN EXIT
END

IF ~Dead("pmaster")
~ THEN BEGIN 1 // from:
  SAY #37036 /* ~You... you have killed the master! You have killed him! By Clangeddin's axe, I thought such a thing not even possible!~ */
  IF ~~ THEN REPLY #37039 /* ~Can you tell me where the warden is?~ */ GOTO 2
  IF ~Global("Tagget","GLOBAL",1)
~ THEN REPLY #37040 /* ~Do you know what device this creature has that controls the thralls?~ */ GOTO 3
  IF ~~ THEN REPLY #37041 /* ~Do you know of a way out of here?~ */ GOTO 6
  IF ~~ THEN REPLY #37042 /* ~Well, it is. I'll be moving on now.~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #37043 /* ~Y-yes... the warden is in the great chamber just west of here, down the hall. B-but... do you not want to destroy the orb first?~ */
  IF ~~ THEN REPLY #37044 /* ~Why would I want to do that?~ */ GOTO 7
  IF ~~ THEN REPLY #37045 /* ~Why don't you destroy it yourself?~ */ GOTO 8
  IF ~~ THEN REPLY #37046 /* ~How would I destroy it?~ */ GOTO 9
  IF ~~ THEN REPLY #37047 /* ~No, I'll be going.~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #37048 /* ~Y-yes... it is the orb he carries... the orb of mastery! I... I cannot touch it so long as I wear this collar. But if you wish to destroy it, you can...~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #37049 /* ~You must take the orb to the room south of here with the magical brazier in the center... the flames will surely destroy the orb and free all the thralls here in the process!~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 1.3 2.3 4.0 6.3 7.3 8.3 10.3
  SAY #37050 /* ~I... I must flee before the warden discovers that the Master of Thralls is dead! Please... destroy the orb if you are able! I beg you!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 1.2
  SAY #37051 /* ~There... there is no way out! No way at all! Unless... unless you destroy the orb, I suppose. That... that would free all the thralls...~ */
  IF ~~ THEN REPLY #37052 /* ~Why would I want to do that?~ */ GOTO 7
  IF ~~ THEN REPLY #37053 /* ~Why don't you destroy it yourself?~ */ GOTO 8
  IF ~~ THEN REPLY #37054 /* ~How do I destroy it?~ */ GOTO 9
  IF ~~ THEN REPLY #37055 /* ~No, I'll be on my way now.~ */ GOTO 5
END

IF ~~ THEN BEGIN 7 // from: 2.0 6.0 8.0 10.1
  SAY #37056 /* ~The thralls could... we could remove our collars... and the warden would be unprotected. Killing the warden is... is the only way out, I think. I... I don't know...~ */
  IF ~~ THEN REPLY #37057 /* ~Why don't you destroy the orb yourself?~ */ GOTO 8
  IF ~~ THEN REPLY #37058 /* ~How do I destroy it?~ */ GOTO 9
  IF ~~ THEN REPLY #37059 /* ~Very well, I will make the attempt.~ */ GOTO 11
  IF ~~ THEN REPLY #37060 /* ~Forget it, I have no need to do such a thing.~ */ GOTO 5
END

IF ~~ THEN BEGIN 8 // from: 2.1 6.1 7.0 10.0
  SAY #37061 /* ~I cannot touch the orb so long as I wear the collar... and I cannot remove the collar without the orb's destruction...~ */
  IF ~~ THEN REPLY #37062 /* ~Tell me why I should destroy the orb, then.~ */ GOTO 7
  IF ~~ THEN REPLY #37063 /* ~How do I destroy it?~ */ GOTO 9
  IF ~~ THEN REPLY #37064 /* ~Very well, I shall make the attempt.~ */ GOTO 11
  IF ~~ THEN REPLY #37065 /* ~Forget it, I have no need to do such a thing.~ */ GOTO 5
END

IF ~~ THEN BEGIN 9 // from: 2.2 6.2 7.1 8.1
  SAY #37066 /* ~There... there is a room to the south... you can reach it through the chambers of the warden's pet. Although... although I suppose you already came through that way...~ */
  IF ~~ THEN UNSOLVED_JOURNAL #46851 /* ~Rescue Raelis and Haer'Dalis from the planar prison

The Master of Thralls's dwarven slave has told me how to destroy the orb: A room I passed through contains a magical brazier in its center, the flames of which will destroy the item and release those who wear the collars... leaving the warden unprotected.~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #37067 /* ~But... beyond it is a chamber with a brazier in the center. The magical flames might... might serve to destroy the orb. It is the only way I can think to do this...~ */
  IF ~~ THEN REPLY #37068 /* ~Why do you not destroy it yourself, then?~ */ GOTO 8
  IF ~~ THEN REPLY #37069 /* ~Why should I do that?~ */ GOTO 7
  IF ~~ THEN REPLY #37070 /* ~Very well, I shall make the attempt.~ */ GOTO 11
  IF ~~ THEN REPLY #37071 /* ~Forget it, I have better things to do.~ */ GOTO 5
END

IF ~~ THEN BEGIN 11 // from: 7.2 8.2 10.2
  SAY #37072 /* ~Y-yes... that is the only way. I wish you well... if you take on the warden...~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
