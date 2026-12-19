// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HAPIP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HAPIP~

IF ~!Dead("hacton")
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)~ THEN BEGIN 0 // from:
  SAY #30465 /* ~Welcome to the home of Acton Balthis, currently Vice-Regent for the council of Athkatla, my <PRO_LADYLORD>. Er... Lord Balthis is not here. Might I ask your purpose?~ */
  IF ~~ THEN REPLY #30471 /* ~I would like to speak to Lord Balthis.~ */ GOTO 1
  IF ~~ THEN REPLY #30472 /* ~Vice-Regent? I thought all members of the council were secret?~ */ GOTO 3
  IF ~~ THEN REPLY #30473 /* ~I am here to help myself to your lord's belongings... kindly step aside.~ */ GOTO 4
  IF ~~ THEN REPLY #30474 /* ~I was just looking around... I'll be on my way.~ */ GOTO 5
END

IF ~~ THEN BEGIN 1 // from: 0.0 7.0
  SAY #30475 /* ~Lord Balthis is a very important personage and has no time for impromptu meetings. For an appointment, speak to the council secretary in the government building.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0 3.0 8.0
  SAY #30477 /* ~Now, if that is everything, I shall have to ask you to leave, my <LADYLORD>. Lord Balthis would wish the privacy of his home respected.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.1 7.1
  SAY #30479 /* ~Hmph. Lord Balthis is not a member of the council per se, but he acts on their behalf. Someone must govern, even when the councilors are not in session.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 4 // from: 0.2
  SAY #30483 /* ~Wh-what?! Thieves! THIEVES!~ */
  IF ~~ THEN DO ~SetGlobalTimer("ActonGuards","GLOBAL",1)
RunAwayFrom(LastTalkedToBy,20)~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.3 7.4
  SAY #30486 /* ~Well, the illustrious home of the Vice-Regent is hardly the place to perform your sightseeing. Please leave immediately.~ */
  IF ~~ THEN EXIT
END

IF ~!Dead("hacton")
ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)~ THEN BEGIN 6 // from:
  SAY #30489 /* ~Excuse me... this is the home of Lord Acton Balthis, Vice-Regent to the council, not a place for ruffians to barge in and muck about! Please leave immediately.~ */
  IF ~~ THEN EXIT
END

IF ~True()
!Dead("hacton")~ THEN BEGIN 7 // from:
  SAY #30492 /* ~*sigh* Was there something else you wished?~ */
  IF ~~ THEN REPLY #30493 /* ~I would like to meet with Lord Balthis.~ */ GOTO 1
  IF ~~ THEN REPLY #30494 /* ~You said that Lord Balthis was Vice-Regent for the council... but I thought members of the council were secret?~ */ GOTO 3
  IF ~~ THEN REPLY #30498 /* ~What else can you tell me about Lord Balthis?~ */ GOTO 8
  IF ~~ THEN REPLY #30499 /* ~Do not take that tone with me, servant.~ */ GOTO 9
  IF ~~ THEN REPLY #30501 /* ~No, I'll be on my way.~ */ GOTO 5
END

IF ~~ THEN BEGIN 8 // from: 7.2
  SAY #30505 /* ~Why, Lord Balthis is a great man, with a great interest in art... his collection of sculptures is very fine. But there is little you need to know about him.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 9 // from: 7.3
  SAY #30513 /* ~Hah! Your bluster does not intimidate me! I am personal servant to the Vice-Regent. Take your presence elsewhere!~ */
  IF ~~ THEN EXIT
END
