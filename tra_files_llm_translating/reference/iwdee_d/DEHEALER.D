// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DEHEALER.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DEHEALER~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #2250 /* ~Well met, traveler. I'm Sharra, a healer. Can I be of some assistance?~ */
  IF ~~ THEN REPLY #2254 /* ~Yes. I need the services of a healer.~ */ DO ~StartStore("DETempE",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #2255 /* ~Yes. Do you know anything about the Heartstone Gem?~ */ GOTO 1
  IF ~~ THEN REPLY #2256 /* ~Do you know anything about the strange happenings in Kuldahar?~ */ GOTO 2
  IF ~~ THEN REPLY #2257 /* ~Could I rest here?~ */ DO ~RestPartyEx(0,0,FALSE)
~ EXIT
  IF ~~ THEN REPLY #3769 /* ~No. Farewell, Sharra.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.1 2.0 3.0
  SAY #2251 /* ~The Heartstone Gem? No, I'm sorry. I've never even heard of it. I'm sorry I can't be of more help.~ */
  IF ~~ THEN REPLY #2260 /* ~Could I rest here?~ */ DO ~RestPartyEx(0,0,FALSE)
~ EXIT
  IF ~~ THEN REPLY #2264 /* ~Strange abductions and sightings of monsters have been occurring near Kuldahar. Do you know anything about them?~ */ GOTO 2
  IF ~~ THEN REPLY #2265 /* ~Farewell, Sharra.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.2 1.1 3.1
  SAY #2252 /* ~We live a secluded life here in these caverns. I don't get out very much. It's difficult with all of the evil going on above us.~ */
  IF ~~ THEN REPLY #2266 /* ~Sure. Do you know anything about the Heartstone Gem?~ */ GOTO 1
  IF ~~ THEN REPLY #2267 /* ~Could I rest here?~ */ DO ~RestPartyEx(0,0,FALSE)
~ EXIT
  IF ~~ THEN REPLY #2270 /* ~Farewell, Sharra.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 3 // from:
  SAY #2253 /* ~Hello again. Can I assist you with something?~ */
  IF ~~ THEN REPLY #2271 /* ~Sure. Do you know anything about the Heartstone Gem?~ */ GOTO 1
  IF ~~ THEN REPLY #2272 /* ~Strange abductions and sightings of monsters have been occurring near Kuldahar. Do you know anything about them?~ */ GOTO 2
  IF ~~ THEN REPLY #2273 /* ~Yes. Can you help heal me?~ */ DO ~StartStore("DETempE",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #2274 /* ~Could I rest here?~ */ DO ~RestPartyEx(0,0,FALSE)
~ EXIT
  IF ~~ THEN REPLY #3772 /* ~Farewell, Sharra.~ */ EXIT
END
