// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CLRANI01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CLRANI01~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #36142 /* ~Excuse me? I... I seek the guidance and wisdom of the clergy... I... I have lost my way...~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #36147 /* ~I feel my faith waning... I need... I need some reassurance that this is the right way... that there is a point to all of... this. I'm saying... I've lost my faith.~ */
  IF ~~ THEN REPLY #36148 /* ~Heretic! I'll not have unbelievers in the sight of the temple! Die here and now!~ */ UNSOLVED_JOURNAL #55595 /* ~Cleric stronghold: A faithless heretic

Rania came to me to confess a lack of faith. I killed her for it. ~ */ GOTO 2
  IF ~~ THEN REPLY #36149 /* ~Now, child, remember your duty to the church. You have a responsibility here.~ */ UNSOLVED_JOURNAL #55596 /* ~Cleric stronghold: A crisis of faith

Rania came to me to confess a lack of faith. I stressed the duty that she should have to the church. She seemed unresponsive. ~ */ GOTO 3
  IF ~~ THEN REPLY #36150 /* ~Perhaps you need time. There is no wrong in that. Take what time you need.~ */ UNSOLVED_JOURNAL #55597 /* ~Cleric stronghold: A crisis of faith

Rania came to me to confess a lack of faith. I told her that she should take time to contemplate her belief. She seemed relieved.~ */ GOTO 5
  IF ~~ THEN REPLY #36151 /* ~There is no place here for unbelievers. Leave, and never darken this place again.~ */ UNSOLVED_JOURNAL #55598 /* ~Cleric stronghold: A crisis of faith

Rania came to me to confess a lack of faith. I expelled her from the church. There is no place here for unbelievers. ~ */ GOTO 7
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #36152 /* ~What? No! Please! Ahhhh!~ */
  IF ~~ THEN DO ~SetGlobal("Faithless","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #36153 /* ~But it is that responsibility that causes me doubt. Is there no flexibility? Perhaps I am just not right for this. I... I should go.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #36154 /* ~Thank you for your help, but I don't think it's been any help at all.~ */
  IF ~~ THEN DO ~SetGlobal("Faithless","GLOBAL",2)
EscapeArea()

~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.2
  SAY #36155 /* ~Thank you. It is that kind of flexibility that I have been wanting. I... I will think on things. Knowing that I am allowed to have doubts helps. It helps a lot.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #36156 /* ~I think I shall take some time off from church services and study a bit. Thank you for your time, <PRO_SIRMAAM>.~ */
  IF ~~ THEN DO ~SetGlobal("Faithless","GLOBAL",3)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 1.3
  SAY #36157 /* ~W-what? That's it? No... no room for choices or doubts, just get out? I... I don't feel so bad about leaving if that's the case. Goodbye!~ */
  IF ~~ THEN DO ~SetGlobal("Faithless","GLOBAL",4)
EscapeArea()
~ EXIT
END
