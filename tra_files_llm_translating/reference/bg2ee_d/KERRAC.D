// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KERRAC.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KERRAC~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #18795 /* ~Master Corthala had slipped away from them. The wizards told me not to say anything, but I am desperate with worry. Do you think the master is all right?~ */
  IF ~~ THEN REPLY #18797 /* ~I will await your arrival at the Hold. They will have my assurances that you are on your way. Do not make a liar of me.~ */ GOTO 1
  IF ~~ THEN REPLY #18799 /* ~I am not sure, but if the Cowled Wizards are after him, it is likely that he is in great danger. Are you sure you have no idea where he has gone?~ */ GOTO 6
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18801 /* ~I am not sure, but if the Cowled Wizards are after him, it is likely that he is in great danger. Are you sure you have no idea where he has gone?~ */
  IF ~~ THEN REPLY #18804 /* ~What has passed here, gnome? You replaced the circus with your personal playground?~ */ GOTO 2
  IF ~~ THEN REPLY #18806 /* ~You deserve to die, gnome. How many have suffered so that you might keep your illusions of grandeur?~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #18807 /* ~Very well. If you insist on being stubborn, I shall have to search the house.~ */
  IF ~~ THEN REPLY #18809 /* ~You are done talking, gnome. You'll be dead in moments. ~ */ GOTO 3
  IF ~~ THEN REPLY #18811 /* ~That does not concern you. Simply answer my questions and you shall not come to harm.~ */ GOTO 4
  IF ~~ THEN REPLY #10274 /* ~Not right now, Viconia. Another time, perhaps.~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #18815 /* ~What of the circus employees, Kalah? What have you done with all those that have disappeared into this tent?~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #18817 /* ~Never mind. I shall be leaving.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.1 2.2
  SAY #18818 /* ~You are done talking, gnome. You'll be dead in moments. ~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.1
  SAY #18819 /* ~Have I... have I made a mistake investing my time in you? I doubt I will see you in the same fashion if I can be cast aside as any other party member.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
