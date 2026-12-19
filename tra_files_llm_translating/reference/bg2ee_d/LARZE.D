// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : LARZE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~LARZE~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #18259 /* ~I want to know about the reward before I do anything.~ */
  IF ~~ THEN REPLY #18262 /* ~But that sort of comment coming from you is not any surprise, he who would rather live on his knees than die on his feet.~ */ GOTO 3
  IF ~~ THEN REPLY #18263 /* ~Might you wish to meet with him, yes?~ */ GOTO 1
  IF ~~ THEN REPLY #18264 /* ~And what if I said I wished to know the whereabouts of Imoen? Might your wizard see his way to doing that?~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #18265 /* ~I'd prefer to know what task I'd be undertaking before I met with this man.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.2
  SAY #18266 /* ~No, I don't. Excuse me.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.0
  SAY #18267 /* ~As you wish. The one I represent is most insistent that only the most able be brought to perform this task. Should you change your mind, you will find me here.~ */
  IF ~~ THEN REPLY #18269 /* ~He will be most pleased. Master Tolgerias can be found in the government building behind me... you may go within. Do not tarry overlong, my friend.~ */ GOTO 4
  IF ~~ THEN REPLY #18270 /* ~Ah, I see you have found me once again, my friend <CHARNAME>. Have you changed your mind regarding the proffered employment by the Master Tolgerias?~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #18271 /* ~Of course, as you wish. I shall await your pleasure here.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.1
  SAY #18272 /* ~Perhaps. Tell me again what manner of employment this might be.~ */
  IF ~~ THEN DO ~AddexperienceParty(900)
EscapeArea()
~ EXIT
END
