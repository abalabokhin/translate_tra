// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : VVPRIEST.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~VVPRIEST~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #43143 /* ~Beware the streets at night, my children. There are strange things taking from the coffers of your lives. Best invest in the day to be certain of many returns. ~ */
  IF ~~ THEN REPLY #43144 /* ~Are you trying to warn people? Of what?~ */ GOTO 1
  IF ~~ THEN REPLY #43145 /* ~No one seems to be paying you any mind, sir. Perhaps if you spoke clearer?~ */ GOTO 2
  IF ~~ THEN REPLY #43146 /* ~Get away from me. I am not interested in your pamphlet prophecies.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #43147 /* ~Of the darkness that threatens the trade of day, as the takers of coin face bloodletters foul. Walk not the streets beyond the last call of day.~ */
  IF ~~ THEN REPLY #43494 /* ~All right, I've listened, and I can make no sense of it. Leave me to my travels.~ */ GOTO 4
  IF ~~ THEN REPLY #43495 /* ~Sounds more like dogma than a coherent warning. Speak plain your concerns.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.1
  SAY #43271 /* ~I speak the words of the spirit, in the form that I must. If it does not prove plain enough, the listener must examine their faith. ~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #43350 /* ~That said, I don't suppose there is much harm in stating plainly that walking the streets at night are a danger. ~ */
  IF ~~ THEN REPLY #43482 /* ~This seems quite like common sense to me. Is there more to it than the obvious?~ */ GOTO 5
  IF ~~ THEN REPLY #43484 /* ~Your advice is common sense. Leave me to walk as I see fit.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 0.2 1.0 3.1
  SAY #43481 /* ~If such is your wish, then you shall have it. I bid you safe business.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.0
  SAY #43487 /* ~It would seem to be a war between dark and darker, one that I am hesitant to say who should win. I know little more than this.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #43493 /* ~I am not of much help, but if a single person quickens their step because of my word of warning, then I have done well. Safe travels, friend.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
