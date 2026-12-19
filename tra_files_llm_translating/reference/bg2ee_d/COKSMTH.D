// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : COKSMTH.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~COKSMTH~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #10801 /* ~Who is this master that you speak of?~ */
  IF ~~ THEN REPLY #10812 /* ~Who is this master that you speak of?~ */ GOTO 1
  IF ~~ THEN REPLY #10813 /* ~I am glad. Take a day away from your service to me and spend it with your family. ~ */ GOTO 2
  IF ~~ THEN REPLY #10816 /* ~Then I shall try to release you from my service as soon as possible. ~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #10815 /* ~Where are we, and why have we been brought here?~ */
  IF ~~ THEN REPLY #10814 /* ~I will not return to that cage! Do you think to stop me from leaving?~ */ GOTO 4
  IF ~~ THEN REPLY #10817 /* ~I am not bound to stop you. The guardian will stop you from leaving. Return to your cells. It is the master's wish.~ */ GOTO 5
  IF ~~ THEN REPLY #10818 /* ~Who or what is the guardian?~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #10819 /* ~I promised my daughters that I would take them to the circus. Little did I know the chance would come so soon... Fare thee well, <CHARNAME>. Your kindness shall not be forgotten.~ */
  IF ~~ THEN REPLY #10826 /* ~Where are we, and why have we been brought here?~ */ GOTO 5
  IF ~~ THEN REPLY #10827 /* ~You must not disobey the master. Return to your cells.~ */ GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 0.2 1.2
  SAY #10820 /* ~You are a mindless golem. I shall find no answers from you.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.0
  SAY #10821 /* ~You are a mindless golem. I shall find no answers from you.~ */
  IF ~~ THEN REPLY #10822 /* ~You are a mindless golem. I shall find no answers from you.~ */ GOTO 5
  IF ~~ THEN REPLY #10823 /* ~You are a mindless golem. I shall find no answers from you.~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 1.1 2.0 4.0
  SAY #10824 /* ~You are a mindless golem. I shall find no answers from you.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 2.1 4.1
  SAY #10825 /* ~Who is this master that you speak of?~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
