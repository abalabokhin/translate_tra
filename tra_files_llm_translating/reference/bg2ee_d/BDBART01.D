// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BDBART01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BDBART01~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #40866 /* ~Ho, friends! I heard much commotion and have come down to investigate. What transpires here?~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #40867 /* ~My name isn't Samuel Thunderburp if there isn't something odd going on. Tell me... where are Raelis Shai and her actors? What have you done with them?~ */
  IF ~~ THEN REPLY #40868 /* ~I haven't done anything with them. They went home to Sigil, which is on another plane.~ */ GOTO 2
  IF ~~ THEN REPLY #40869 /* ~Raelis and her friends have left, permanently... although I'd rather not go into the details.~ */ GOTO 3
  IF ~~ THEN REPLY #40870 /* ~Why is it any of your business, halfling?~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #40871 /* ~Ah, I see. It is too bad, then... I knew they would travel onward eventually, but I did not think it to be too soon. Has Raelis mentioned anything at all to you of what she wants done with the playhouse?~ */
  IF ~~ THEN REPLY #40872 /* ~She did. She gave it to me, in fact... I have the deed here.~ */ GOTO 6
  IF ~~ THEN REPLY #40873 /* ~I am to run it, if it's any business of yours.~ */ GOTO 12
  IF ~~ THEN REPLY #40880 /* ~Raelis gave the deed to me... although I doubt I have the time to run a playhouse.~ */ GOTO 13
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #40874 /* ~Ahhh... returned to their own plane, have they? Or did you not think I knew about that? No matter. Did Raelis mention at all what she wishes done with the playhouse?~ */
  IF ~~ THEN REPLY #40875 /* ~She did. She gave it to me, in fact... I have the deed here.~ */ GOTO 6
  IF ~~ THEN REPLY #40876 /* ~I am to run it, if it's any business of yours.~ */ GOTO 12
  IF ~~ THEN REPLY #40882 /* ~Raelis gave the deed to me... although I doubt I have the time to run a playhouse.~ */ GOTO 13
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #40877 /* ~It's my business plenty and then some, <PRO_RACE>. I am the owner of this inn and, technically, this playhouse as well. At least until I sold it to Raelis and her troupe.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #40878 /* ~I'd be willing to bet that she's gone on to her home plane, eh? If that was the kind of gate I think it is, at least. It is too bad. Did Raelis mention what she wishes done with the playhouse?~ */
  IF ~~ THEN REPLY #40879 /* ~She did. She gave it to me, in fact... I have the deed here.~ */ GOTO 6
  IF ~~ THEN REPLY #40881 /* ~Raelis gave the deed to me... although I doubt I have the time to run a playhouse.~ */ GOTO 13
END

IF ~~ THEN BEGIN 6 // from: 2.0 3.0 5.0 12.0
  SAY #40883 /* ~She gave the playhouse to you, eh? I didn't take you for a storyteller or artist or any such... but I should know better than anyone else that appearances can be a bit deceiving.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #40884 /* ~Well, so be it. I've heard a little about your exploits, though... glory hound, aren't you? No need to deny it—I was the same way in my adventuring days. Ahhh, to be back on the road...~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #40886 /* ~Well, never mind. Point is, I bet you'll be wanting to do plenty of other things beside run the day to day matters of setting up plays, yes? Just so happens there's someone here who you may want to see.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0 15.0
  SAY #40887 /* ~A fellow's been in the inn for the past couple of days. Meeting with Raelis, I think... a director of some note, as I was told. He was at the bar last night, mentioning he was between projects. ~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #40888 /* ~He could be just the sort of person who could run the playhouse for you while you're busy doing other things. Lliira knows I don't want this place to stop putting on plays... good for business, you know.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #40889 /* ~Anyway... I'll go upstairs and see if I can't roust him up and send him down. Good meeting you... Come up and drink at the bar anytime, if you feel like it.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("Cut31a")~ UNSOLVED_JOURNAL #46852 /* ~Running the Five Flagons playhouse

Well, it seems that Raelis has given me the deed to the playhouse beneath the Five Flagons... although I've no actors, no director, no play, or anything else to do with it, for that matter. Owning a playhouse is a far cry from singing songs in taverns.

Fortunately, the owner of the inn, Samuel Thunderburp, seems to know a director who came to see Raelis, and is going to send him my way.~ */ EXIT
END

IF ~~ THEN BEGIN 12 // from: 2.1 3.1
  SAY #40890 /* ~It's plenty of my business. I own the inn and, technically, the playhouse as well. At least until I sold it to Raelis and her troupe.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 13 // from: 2.2 3.2 5.1
  SAY #40891 /* ~She gave the playhouse to you, eh? I didn't take you for a storyteller or artist or any such... but I should know better than anyone else that appearances can be a bit deceiving.~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #40892 /* ~I know how the adventuring bit goes... I was once inclined to that life myself, before I married and opened the Five Flagons. Ahhh... those were the days, to tell the truth...~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #40893 /* ~Well, never mind. Point is, I know what you mean by not having the time to run a playhouse. There's someone that you might wish to speak to right away, then.~ */
  IF ~~ THEN GOTO 9
END
