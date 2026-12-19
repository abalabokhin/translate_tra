// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PLFARM04.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PLFARM04~

IF ~NumTimesTalkedTo(0)
Global("PaladinPlot","GLOBAL",8)~ THEN BEGIN 0 // from:
  SAY #37081 /* ~Aww, blazes! It ain't enough that the baron has all his thugs here, he's gotta hire outside mercenaries? You ain't gonna be too welcome among the farmers if the baron gets his way.~ */
  IF ~~ THEN REPLY #37083 /* ~I have been sent to preserve order in this barony. I will do what I must.~ */ GOTO 1
  IF ~~ THEN REPLY #37084 /* ~I have clear orders. The baron will have my support, no matter the circumstance.~ */ GOTO 2
  IF ~~ THEN REPLY #37085 /* ~I am of the Most Noble Order of the Radiant Heart, and I will support the side of right.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #37086 /* ~Order! Is that what the Baron Metrich calls it? I suppose he would think so, but he wasn't here first. His order is a lot different than this place used to be. ~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #37087 /* ~Of course. His word is golden because his coffers are as well. I understand. No matter what he's done, eh? His word over the "squatters" that were actually here before him!~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 1.0 2.0 4.0
  SAY #37088 /* ~Bah, my word don't matter, I didn't see nothin' first hand, but others did. Not even Lanka can speak true. She's kept her nose clean and missed it all.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 0.2
  SAY #37089 /* ~Are you now? Then maybe you'll be a voice of reason. Not like anyone has cared up until now. Brush the squatters away, even if they were here before.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 5 // from: 3.0
  SAY #37090 /* ~You want the whole story, you ask around. Go to your meeting with all sides known and make your mind up then. Do that, and maybe we'll get what we deserve.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #55557 /* ~Paladin stronghold duties: Doesn't look like squatters

I have spoken with Brunson, one of the supposed squatters that I am to oust. He suggested that I go out of my way to speak with some of the others involved in this situation. ~ */ EXIT
END

IF ~Global("PaladinPlot","GLOBAL",8)
~ THEN BEGIN 6 // from:
  SAY #37091 /* ~Go on, you'll be late for your little chat. I ain't got anything else to say.~ */
  IF ~~ THEN EXIT
END

IF ~Global("PaladinPlot","GLOBAL",10)~ THEN BEGIN 7 // from:
  SAY #37648 /* ~Very few wanted to come and see what happened at the meeting. You need not tell us your decision; I can tell from the looks we received through the windows. It would seem the Order has no help to offer us.~ */
  IF ~~ THEN EXTERN ~PLFARM06~ 8
END

IF ~~ THEN BEGIN 8 // from:
  SAY #37649 /* ~Moreno... no. Would you have us fight against the Most Noble Order of the Radiant Heart? Metrich's men are one thing, but knights of the Order? No.~ */
  IF ~~ THEN EXTERN ~PLFARM06~ 9
END

IF ~~ THEN BEGIN 9 // from:
  SAY #37650 /* ~It is over, Moreno, just as the baron hoped it would be. We cannot fight such a group as the Order. The word of law has been passed here, and we are on the losing side. ~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #37651 /* ~You are successful, <CHARNAME>, but not right. You have won, but I don't know how you can bear the cost.~ */
  IF ~~ THEN DO ~EscapeArea()
ActionOverride("plfarm05",EscapeArea())
ActionOverride("plfarm06",EscapeArea())~ UNSOLVED_JOURNAL #55558 /* ~Paladin stronghold duties: Are they squatters?

Brunson and the others certainly accepted their situation with grace. They don't seem quite the violent lot the baron described them as.~ */ EXIT
END

IF ~Dead("plmetw01")~ THEN BEGIN 11 // from:
  SAY #37672 /* ~Well, the side you have chosen to support is now quite obvious, I think. I would have preferred a peaceful solution, but if this is the way it must be, I do appreciate being on the winning side.~ */
  IF ~~ THEN EXTERN ~PLFARM06~ 10
END

IF ~~ THEN BEGIN 12 // from:
  SAY #37675 /* ~Regardless, this matter is resolved. We will try to bring our lives back to some semblance of normality. We will also try to resolve what guilt we feel for what we did during this incident. ~ */
  IF ~~ THEN REPLY #37676 /* ~I had hoped to bring a peaceful end to this matter. Make sure some good comes of this.~ */ UNSOLVED_JOURNAL #55559 /* ~Paladin stronghold duties: Farmers humble in victory

Defending the side of right demanded that I dispatch the baron and his men. The farmers are content with this, though perhaps they too wished a peaceful end.~ */ GOTO 13
  IF ~~ THEN REPLY #37677 /* ~Neither side was without fault, though the baron was the source of much of this.~ */ UNSOLVED_JOURNAL #55559 /* ~Paladin stronghold duties: Farmers humble in victory

Defending the side of right demanded that I dispatch the baron and his men. The farmers are content with this, though perhaps they too wished a peaceful end.~ */ GOTO 14
  IF ~~ THEN REPLY #37678 /* ~This whole incident has not filled me with respect for human nature.~ */ UNSOLVED_JOURNAL #55559 /* ~Paladin stronghold duties: Farmers humble in victory

Defending the side of right demanded that I dispatch the baron and his men. The farmers are content with this, though perhaps they too wished a peaceful end.~ */ GOTO 15
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #37679 /* ~I'm sure everything will be fine. Thank you.~ */
  IF ~~ THEN DO ~ActionOverride("plfarm05",EscapeArea())
ActionOverride("plfarm06",EscapeArea())
EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 12.1
  SAY #37680 /* ~True, though we let ourselves sink to his level. Everything will be fine in time. Thank you again.~ */
  IF ~~ THEN DO ~ActionOverride("plfarm05",EscapeArea())
ActionOverride("plfarm06",EscapeArea())
EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 12.2
  SAY #37681 /* ~I understand, though there will be room for healing now. Everything will be fine in time, I am sure.~ */
  IF ~~ THEN DO ~ActionOverride("plfarm05",EscapeArea())
ActionOverride("plfarm06",EscapeArea())
EscapeArea()~ EXIT
END
