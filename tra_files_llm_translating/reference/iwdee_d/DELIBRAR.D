// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DELIBRAR.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DELIBRAR~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #2275 /* ~Greetings, stranger. I am the librarian of this retreat. I am called Geelo. Can I be of assistance?~ */
  IF ~~ THEN REPLY #2290 /* ~Yes. I was wondering if I could look through your books.~ */ GOTO 1
  IF ~~ THEN REPLY #2291 /* ~Do you know anything about the strange happenings in Kuldahar?~ */ GOTO 3
  IF ~~ THEN REPLY #2292 /* ~Do you know anything about the Heartstone Gem?~ */ GOTO 4
  IF ~~ THEN REPLY #2293 /* ~No, thanks. Farewell, Geelo.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0 3.0 4.1 5.2
  SAY #2277 /* ~Certainly. You may browse through any of the books here. However, the library through the door to the north is restricted to members of our community. Is there anything else I can help you with?~ */
  IF ~~ THEN REPLY #2294 /* ~Do you have any magical texts?~ */ GOTO 2
  IF ~~ THEN REPLY #2295 /* ~Have you heard anything about the strange occurrences near Kuldahar?~ */ GOTO 3
  IF ~~ THEN REPLY #2297 /* ~I'm looking for an item called the Heartstone Gem. It's an old relic of the church of Silvanus. Do you know anything about it?~ */ GOTO 4
  IF ~  !Alignment(LastTalkedToBy,MASK_LAWFUL)
CheckStatGT(LastTalkedToBy,12,INT)
!GlobalGT("Geelo_Trick","GLOBAL",0)
~ THEN REPLY #19139 /* ~No, but I think Albion said that he wanted to talk to you about something. I might have misunderstood him, but I think that's what he said.~ */ DO ~SetGlobal("Geelo_Trick","GLOBAL",1)
~ GOTO 6
  IF ~~ THEN REPLY #19143 /* ~Not right now. Farewell, Geelo.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #2282 /* ~Yes, I do have a few scrolls that I might be willing to part with.~ */
  IF ~~ THEN REPLY #2302 /* ~Please show me what you have.~ */ DO ~StartStore("DE_Lib",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #2303 /* ~Have you heard anything about the abductions in Kuldahar?~ */ GOTO 3
  IF ~~ THEN REPLY #2304 /* ~Do you know anything about the Heartstone Gem?~ */ GOTO 4
  IF ~~ THEN REPLY #2317 /* ~Farewell, Geelo.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.1 1.1 2.1 4.0 5.0
  SAY #2287 /* ~We don't get out of the sanctuary very often, so we don't know much about what goes on outside of Dragon's Eye.~ */
  IF ~~ THEN REPLY #2305 /* ~I was wondering if I could look through your library.~ */ GOTO 1
  IF ~~ THEN REPLY #2306 /* ~The abductions might be linked to the theft of an artifact from Kuldahar called the Heartstone Gem. Do you know of it?~ */ GOTO 4
  IF ~~ THEN REPLY #2307 /* ~Farewell, Geelo.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.2 1.2 2.2 3.1 5.1
  SAY #2288 /* ~I know something about it. I know that it is an artifact of Silvanus and that it was taken from Kuldahar long ago. Other than that, I know nothing. Can I help you with anything else?~ */
  IF ~~ THEN REPLY #2308 /* ~People have been disappearing from Kuldahar. Do you know anything about it?~ */ GOTO 3
  IF ~~ THEN REPLY #2309 /* ~May I look at the books in your library?~ */ GOTO 1
  IF ~~ THEN REPLY #2312 /* ~Farewell, Geelo.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 5 // from:
  SAY #2289 /* ~Welcome back, traveler. Can I be of assistance?~ */
  IF ~~ THEN REPLY #2313 /* ~People have been disappearing from Kuldahar. Do you know anything about it?~ */ GOTO 3
  IF ~~ THEN REPLY #2314 /* ~I am looking for a relic called the Heartstone Gem. Do you know of it?~ */ GOTO 4
  IF ~~ THEN REPLY #2315 /* ~May I look at the books in your library?~ */ GOTO 1
  IF ~  !Alignment(LastTalkedToBy,MASK_LAWFUL)
CheckStatGT(LastTalkedToBy,12,INT)
!GlobalGT("Geelo_Trick","GLOBAL",0)
~ THEN REPLY #19131 /* ~No, but I think Albion said that he wanted to talk to you about something. I might have misunderstood him, but I think that's what he said.~ */ DO ~SetGlobal("Geelo_Trick","GLOBAL",1)
~ GOTO 6
  IF ~~ THEN REPLY #19134 /* ~Farewell, Geelo.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 1.3 5.3
  SAY #19128 /* ~Oh! Hmm... well then, I should see what he needs.~ */
  IF ~~ THEN REPLY #19130 /* ~Farewell.~ */ EXIT
END
