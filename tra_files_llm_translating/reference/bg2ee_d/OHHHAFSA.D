// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHHHAFSA.DLG
// source   : data/Hexxat.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHHHAFSA~

IF ~~ THEN BEGIN 0 // from:
  SAY #83951 /* ~They are correct. The Unproved Prophet's fate is evidence enough of that.~ [OH83951] */
  IF ~~ THEN REPLY #83952 /* ~I am <CHARNAME>. Who are you? Why do you linger here in this place of death?~ */ EXTERN ~OHHMIRRI~ 3
  IF ~~ THEN REPLY #83953 /* ~Speaking of the Unproved Prophet, do you know where I could find his bones? I need to get his shroud.~ */ EXTERN ~HEXXATJ~ 525
  IF ~~ THEN REPLY #83954 /* ~Tell me where the Unproved Prophet is and I'll leave you to your duties.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #83961 /* ~Why have you come to this place of the dead?~ [OH83961] */
  IF ~~ THEN REPLY #83962 /* ~I am here to collect the Shroud of the Unproved.~ */ EXTERN ~HEXXATJ~ 525
  IF ~~ THEN REPLY #83963 /* ~For the noblest of reasons: love.~ */ EXTERN ~HEXXATJ~ 527
  IF ~~ THEN REPLY #83964 /* ~To prove myself in battle against all who block my path. By the way, you're blocking my path.~ */ EXTERN ~OHHMIRRI~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #83984 /* ~The treachery was Raffiyah's, not the caliph's. It was she who killed the mother of the prophet.~ [OH83984] */
  IF ~~ THEN REPLY #83985 /* ~Raffiyah? Who?~ */ EXTERN ~OHHAYESH~ 10
  IF ~~ THEN REPLY #83986 /* ~Ah, what's a little treachery between friends?~ */ GOTO 4
  IF ~~ THEN REPLY #83987 /* ~Whatever treachery there was happened centuries ago. All that matters now is the Shroud of the Unproved.~ */ EXTERN ~OHHAYESH~ 6
END

IF ~~ THEN BEGIN 3 // from:
  SAY #83988 /* ~For our failure to save the prophet and his mother from Raffiyah's treachery.~ [OH83988] */
  IF ~~ THEN REPLY #83989 /* ~Raffiyah? Who's that?~ */ EXTERN ~OHHAYESH~ 10
  IF ~~ THEN REPLY #83990 /* ~Well, I'm sure there's a very interesting and highly detailed story to be told about that, but I'd rather skip to the part where we snatch the Shroud of the Unproved and get the hell out of here.~ */ EXTERN ~HEXXATJ~ 525
  IF ~~ THEN REPLY #83991 /* ~Any failure you had must have happened centuries ago. It's time to let it go.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 2.1 3.2
  SAY #83993 /* ~One of us abetted the murder of Badiat. The rest of us failed to prevent it. For that, we must pay the price.~ [OH83993] */
  IF ~~ THEN REPLY #84673 /* ~One of you helped kill the mother of the prophet?~ */ EXTERN ~OHHAYESH~ 9
  IF ~~ THEN REPLY #83994 /* ~If you say so. In the meantime, if you'd be so good as to direct me to the Shroud of the Unproved, I'd be very appreciative.~ */ EXTERN ~HEXXATJ~ 525
  IF ~~ THEN REPLY #83995 /* ~The price for boring me is destruction.~ */ EXTERN ~OHHMIRRI~ 2
END

IF ~~ THEN BEGIN 5 // from:
  SAY #84027 /* ~Some of us do not deserve pity.~ [OH84027] */
  IF ~~ THEN REPLY #84028 /* ~Well, I'll feel it for you all the same. But if you'll excuse us, we must now venture farther into the crypt.~ */ EXTERN ~OHHMIRRI~ 11
  IF ~~ THEN REPLY #84029 /* ~Somehow, I just can't get myself worked up over events that occurred hundreds of years ago. One of the joys of not being a spirit trapped guarding a crypt for hundreds of years, I suspect.~ */ EXTERN ~OHHMIRRI~ 13
  IF ~~ THEN REPLY #84030 /* ~Then you'll get none from me.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #84047 /* ~You'll have to take the matter up with Raffiyah. 'Twas she who wove the Unproved's shroud.~ [OH84047] */
  IF ~~ THEN REPLY #84048 /* ~I shall do so. What's the quickest way to the Shroud?~ */ EXTERN ~OHHAYESH~ 7
  IF ~~ THEN REPLY #84049 /* ~And she's in the crypt now?~ */ EXTERN ~OHHAYESH~ 8
  IF ~~ THEN REPLY #84050 /* ~She is entombed here as well?~ */ EXTERN ~OHHAYESH~ 8
END

IF ~~ THEN BEGIN 7 // from:
  SAY #83998 /* ~When her husband died, we arranged for the caliph to take the prophet's mother-to-be, Badiat, under his protection.~ [OH83998] */
  IF ~~ THEN EXTERN ~OHHMIRRI~ 17
END

IF ~~ THEN BEGIN 8 // from:
  SAY #84000 /* ~Badiat impressed the caliph with her talent for weaving beautiful abas and caftans. He commanded his merchants to buy her the finest silk.~ [OH84000] */
  IF ~~ THEN EXTERN ~OHHMIRRI~ 18
END

IF ~~ THEN BEGIN 9 // from:
  SAY #84002 /* ~The caliph's first wife, Raffiyah, had been in charge of all weaving for the household.~ [OH84002] */
  IF ~~ THEN EXTERN ~OHHMIRRI~ 19
END

IF ~~ THEN BEGIN 10 // from:
  SAY #84007 /* ~Too late, we learned of Raffiyah's plan. We rushed to warn the caliph, but Badiat was already dead.~ [OH84007] */
  IF ~~ THEN EXTERN ~OHHMIRRI~ 21
END
