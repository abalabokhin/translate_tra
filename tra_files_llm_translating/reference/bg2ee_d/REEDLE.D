// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : REEDLE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~REEDLE~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #25882 /* ~FISH! GET YER FRESH FISH!~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #25883 /* ~You there! Desire you the freshest fish in all of Athkatla? I swear to you that there is less sewage in the water here than there is over in the docks. Fewer bodies too, 'til lately.~ */
  IF ~~ THEN REPLY #25886 /* ~Sewage, eh? Is that bad for the fish?~ */ GOTO 2
  IF ~~ THEN REPLY #25887 /* ~Why have there been more bodies lately?~ */ GOTO 3
  IF ~~ THEN REPLY #25888 /* ~I've eaten fish just this morning, so thanks, but no thanks.~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 1.0 10.0
  SAY #25891 /* ~Nah! An' don't let any of yer book-learning crap tell you different. Some fish is supposed to have a brownish tinge. Part of the local charm. Not in the docks, of course, just here.~ */
  IF ~~ THEN REPLY #25893 /* ~Of course. What about the bodies in the water?~ */ GOTO 3
  IF ~~ THEN REPLY #25895 /* ~Well, that's fabulous. I must take my leave of you now.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 1.1 2.0 10.2
  SAY #25896 /* ~We used to get only a few bodies a week in the water, but now, betwixt the thieves' war and this nasty skinning business, the numbers have increased.~ */
  IF ~  Global("MurdersSolved","GLOBAL",0)
~ THEN REPLY #25897 /* ~"Skinning business"?~ */ GOTO 6
  IF ~~ THEN REPLY #25898 /* ~What thieves' war do you refer to?~ */ GOTO 7
  IF ~~ THEN REPLY #25899 /* ~Thanks for the information. I'll see you later.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 2.1 3.2 6.2 7.1 8.1 9.2 10.1
  SAY #25900 /* ~Next time, buy some fish!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.2
  SAY #25901 /* ~Truly 'tis yer loss. Se ya around.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 3.0 7.0
  SAY #25902 /* ~That's what I said. Some fool biggie has been robbing folks of more than their lives. He's been swiping their skin as well. Go figure.~ */
  IF ~~ THEN REPLY #25903 /* ~Do you have any idea why someone might want to do such a thing?~ */ GOTO 8
  IF ~~ THEN REPLY #25906 /* ~What about this thieves' war you spoke of?~ */ GOTO 7
  IF ~~ THEN REPLY #25907 /* ~Thanks for the information. Goodbye.~ */ GOTO 4
END

IF ~~ THEN BEGIN 7 // from: 3.1 6.1 8.0
  SAY #25908 /* ~The Shadow Thieves had their paws in all parts of Amnian life for years. Now a rival guild has arisen, and they're battling it out in the streets.~ */
  IF ~  Global("MurdersSolved","GLOBAL",0)
~ THEN REPLY #25909 /* ~You referred to a "skinning business"?~ */ GOTO 6
  IF ~~ THEN REPLY #25910 /* ~Thanks for the information. Goodbye.~ */ GOTO 4
END

IF ~~ THEN BEGIN 8 // from: 6.0
  SAY #25911 /* ~Beats me. Check with that Aegisfield fellow. He's the army fool who's investigating the affair. Nice guy. Kind of stupid. (He hasn't solved it yet, you see.)~ */
  IF ~~ THEN REPLY #25916 /* ~What about this thieves' war you spoke of?~ */ GOTO 7
  IF ~~ THEN REPLY #25917 /* ~Thanks for the information. Goodbye.~ */ GOTO 4
END

IF ~True()
~ THEN BEGIN 9 // from:
  SAY #25918 /* ~FISH! GET YER— Hey! Take a hike! I've had enough of your non-fish-buying ways. A halfling has to earn a living.~ */
  IF ~~ THEN REPLY #25919 /* ~I just wanted ask about your fish. Do you fish near here?~ */ GOTO 10
  IF ~GlobalLT("chapter","GLOBAL",4)~ THEN REPLY #45819 /* ~A question: Do you know anything about the Cowled Wizards? Perhaps where they might keep their prisoners?~ */ GOTO 11
  IF ~~ THEN REPLY #25921 /* ~Fine. I'll leave you alone.~ */ GOTO 4
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #25923 /* ~I do. We have the finest fish in all of Athkatla here. I swear to you that there is less sewage in the water here than there is in the Docks District. Fewer bodies too, 'til lately.~ */
  IF ~~ THEN REPLY #25924 /* ~Sewage, eh? Is that bad for the fish?~ */ GOTO 2
  IF ~~ THEN REPLY #25925 /* ~Thank you for your time. Goodbye.~ */ GOTO 4
  IF ~~ THEN REPLY #25926 /* ~Why are there more bodies now?~ */ GOTO 3
END

IF ~~ THEN BEGIN 11 // from: 9.1
  SAY #45823 /* ~Eh? Well, not unless their prisoners are amongst the bodies in the river... haven't caught one for a while. But I HAVE caught fish...~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #45827 /* ~Now, on yer way then. People might think ye're buying my whole stock the way you stand around here. FISH! GET YER FRESH FIIIISSSHHH!~ */
  IF ~~ THEN EXIT
END
