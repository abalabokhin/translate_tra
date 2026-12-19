// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DORN25P.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DORN25P~

IF ~  HappinessLT(Myself,-290)
Global("KickedOut","LOCALS",0)
~ THEN BEGIN 0 // from:
  SAY #93045 /* ~We must speak, <CHARNAME>.~ [OH93045] */
  IF ~~ THEN REPLY #93050 /* ~About what, Dorn?~ */ GOTO 1
  IF ~~ THEN REPLY #93051 /* ~If you give it a little effort, I'm sure you'll discover that we don't REALLY have to speak. Try it!~ */ GOTO 1
  IF ~~ THEN REPLY #93052 /* ~Speak, then.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #93046 /* ~Your antics of late have pleased many, <PRO_RACE>. But they do not please me.~ [OH93046] */
  IF ~~ THEN REPLY #93053 /* ~I am sorry to hear that.~ */ GOTO 2
  IF ~~ THEN REPLY #93054 /* ~You're a hard man to please.~ */ GOTO 3
  IF ~~ THEN REPLY #93055 /* ~You're free to go if it pleases you, Dorn.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0 3.0
  SAY #93047 /* ~Your charity and heroism—your vanity—makes you weak. I'll not let you drag me down with you. We're done.~ [OH93047] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #93048 /* ~I'm a hard man, period.~ [OH93048] */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #93049 /* ~We're finished, <CHARNAME>.~ [OH93049] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~  Global("KickedOut","LOCALS",0)
~ THEN BEGIN 5 // from:
  SAY #91819 /* ~You would have me leave, <CHARNAME>? Have you taken leave of your senses?~ [OH91819] */
  IF ~~ THEN REPLY #91825 /* ~Perhaps I have, but I would still be done with you.~ */ GOTO 8
  IF ~~ THEN REPLY #91826 /* ~I made you a friend, Dorn—there's a good argument I had no sense to lose. Now return to the pocket plane, lest I need you again.~ */ GOTO 9
  IF ~~ THEN REPLY #91827 /* ~Perhaps you're right. Very well, you may continue to accompany me.~ */ GOTO 12
END

IF ~  Global("OHD_DornSummoned","GLOBAL",2)
ReputationGT(Player1,18)
~ THEN BEGIN 6 // from:
  SAY #102466 /* ~If you think I've any interest in associating with a group of weak-willed, pandering fools, you are mistaken. Get out of my sight.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("OHD_DornSummoned","GLOBAL",2)
~ THEN BEGIN 7 // from:
  SAY #91831 /* ~Well, <CHARNAME>? Have you come to your senses yet?~ [OH91831] */
  IF ~~ THEN REPLY #91835 /* ~Common sense tells me I'm better off without you.~ */ GOTO 15
  IF ~~ THEN REPLY #91836 /* ~Perhaps, perhaps not. Either way, I would have you join me.~ */ GOTO 13
  IF ~~ THEN REPLY #91837 /* ~I have need of you, Dorn Il-Khan.~ */ GOTO 14
END

IF ~~ THEN BEGIN 8 // from: 5.0
  SAY #91820 /* ~You'll not live long to regret this, <PRO_RACE>—not without me to save your skin.~ [OH91820] */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 5.1
  SAY #91821 /* ~You treat me like some game piece? I should rip your beating heart from your chest.~ [OH91821] */
  IF ~~ THEN REPLY #91828 /* ~Have patience, Dorn. You may yet have a role to play in the events to come.~ */ GOTO 11
  IF ~~ THEN REPLY #91829 /* ~Yes, yes. But you won't, because you know I may yet be of use to you. Now, back to the pocket plane with you.~ */ GOTO 11
  IF ~~ THEN REPLY #91830 /* ~Try it, half-orc. I could use the laugh.~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.2
  SAY #91822 /* ~I'll send you to the Abyss!~ [OH91822] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 9.0 9.1
  SAY #91823 /* ~You're making a mistake, <PRO_RACE>. Correct it, quickly, lest you would feel my wrath.~ [OH91823] */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeAreaMove("ar4500",1999,1218,S)
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 5.2
  SAY #91824 /* ~A wise move. You'll not regret it.~ [OH91824] */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 7.1
  SAY #91832 /* ~Oh yes? And why should I do that?~ [OH91832] */
  IF ~~ THEN REPLY #91838 /* ~You know what I have to offer one such as you. Are you with me or not?~ */ GOTO 14
  IF ~~ THEN REPLY #91839 /* ~Do it or don't. I'm not going to beg.~ */ GOTO 14
  IF ~~ THEN REPLY #91840 /* ~Because I said so. Do not defy me, half-orc.~ */ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 7.2 13.0 13.1 13.2
  SAY #91833 /* ~Seeing as you ask so nicely, I will rejoin you.~ [OH91833] */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 7.0
  SAY #91834 /* ~Get out of my sight, you wheyfaced wretch. ~ [OH91834] */
  IF ~~ THEN EXIT
END
