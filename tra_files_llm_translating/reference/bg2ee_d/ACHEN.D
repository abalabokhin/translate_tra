// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ACHEN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ACHEN~

IF ~Global("Baldurian","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #10515 /* ~Is this all because I refused to sleep with you?~ */
  IF ~~ THEN REPLY #10516 /* ~Well, your vicious personality does little for me either.~ */ GOTO 1
  IF ~~ THEN REPLY #10517 /* ~If this is how you intend to act, Viconia, then just leave me be.~ */ GOTO 2
  IF ~~ THEN REPLY #10518 /* ~Grow up, you stupid fool! Your reluctance to share my bed only shows lack of virility or courage! I am glad you did not stay; the very thought makes my flesh crawl!~ */ GOTO 5
END

IF ~~ THEN BEGIN 1 // from: 0.0 2.1
  SAY #10519 /* ~Sir Donalus~ */
  IF ~~ THEN REPLY #10520 /* ~Sir Donalus~ */ GOTO 3
  IF ~~ THEN REPLY #10524 /* ~Is that so? Let us just avoid each other in the future, then, so that both of us may make an attempt to keep our bile down. Would that be satisfactory to you, jaluk?~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #10521 /* ~It does about the same for me, drow. Why don't we just avoid this situation in the future, all right?~ */
  IF ~~ THEN REPLY #10522 /* ~If this is how you're going to act, all of a sudden, just leave me be.~ */ GOTO 5
  IF ~~ THEN REPLY #10523 /* ~I don't believe you, Viconia. You opened up to me... and now you're snapping shut again. Why?~ */ GOTO 1
END

IF ~~ THEN BEGIN 3 // from: 1.0
  SAY #10525 /* ~Fine by me.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.1
  SAY #10526 /* ~No, it isn't! I don't believe you, Viconia. You opened up to me... and now you're snapping shut again. Why?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.2 2.0
  SAY #10527 /* ~Yes, I shall leave you be, <CHARNAME>! I shall stay far away from your putrid stench and even farther from your unwelcome appearance! Stay equally distant from me, iblith!~ */
  IF ~~ THEN EXIT
END

IF ~True()
~ THEN BEGIN 6 // from:
  SAY #10596 /* ~Those... things... I said when we last spoke? Lies. I told you the truth of things the first time. You saw through my deception, and would not be driven away.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
