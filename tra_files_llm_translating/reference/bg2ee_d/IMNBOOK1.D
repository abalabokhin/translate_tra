// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : IMNBOOK1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~IMNBOOK1~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #59379 /* ~Sorry, ain't got much in the way of tomes today. Been real slow here, so's I shipped most of my stock to Athkatla. Ain't talked to anyone in weeks, actually.~ */
  IF ~~ THEN REPLY #59381 /* ~Business been that bad because of the nasty events around here recently?~ */ GOTO 2
  IF ~~ THEN REPLY #59382 /* ~Sorry to have bothered you.~ */ GOTO 1
  IF ~Global("RevealUmar","GLOBAL",1)
OR(4)
PartyHasItem("MISCBL")
PartyHasItem("MISCBM")
PartyHasItem("MISCBN")
PartyHasItem("MISCBO")~ THEN REPLY #59383 /* ~I'm looking for information about a tome that details the curing of vampirism.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #59384 /* ~Fare ye well and whatnot. Be sure to stop by. Always a friendly word for good listeners.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #59385 /* ~Aye, that it has, though there have been quite a few old books turning up around here to make it worthwhile. Nothing startling, but I get by.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #59386 /* ~Enjoy your stay as best ye can under the circumstances.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.2
  SAY #59387 /* ~I remember a text that had "Vampiricus" in the title, but I could nary read a word of it. Interesting look to it, and the followers of Oghma paid well, I believe.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #59388 /* ~Bought it off a digger sage called Windy, or maybe that was just my impression because he talked so much. I find a lot of people drone on and on, never letting you get a word in edgewise.~ */
  IF ~~ THEN REPLY #59553 /* ~Yeah, some people are like that.~ */ GOTO 6
  IF ~~ THEN REPLY #59554 /* ~You don't say?~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0 5.1
  SAY #59389 /* ~Anyway, he had some story about a ruined temple full of shadows, fleeing with his porter over a shoulder, on some quest to find this or that. Did I mention he talked a lot?~ */
  IF ~~ THEN REPLY #59551 /* ~Thanks, I'll be going now.~ */ GOTO 7
  IF ~~ THEN REPLY #59552 /* ~Yes, yes, you did.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0 6.1
  SAY #59390 /* ~He said he found the place after some fuss with a vampire, and he'd been looking for a cure for the bloodsucker, and he was running out of time and... oh Jehosaphat, he went on and on.~ */
  IF ~~ THEN REPLY #59556 /* ~Uh huh.~ */ GOTO 8
  IF ~~ THEN REPLY #59557 /* ~Please stop.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0 7.1
  SAY #59555 /* ~So's I says, "Is there a point to all of this?" And he says, "If I'm gonna get full value for the book, I gotta tell you what it says," and I says, "I don't care what it says, just shut up." 'Cuz he was a real talker, right?~ */
  IF ~~ THEN REPLY #59558 /* ~Yeah, you said already.~ */ GOTO 9
  IF ~~ THEN REPLY #59559 /* ~Could we wrap this up? I've got places to be.~ */ GOTO 9
  IF ~~ THEN REPLY #59560 /* ~Just... just be quiet.~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0 8.1 8.2
  SAY #59561 /* ~And then he talks about hopscotch in a room of letters close to the big statue's arms where you dump a vampire and the heart of its master and then the thing with the magic and the stuff! May as well have been talking orcish.~ */
  IF ~~ THEN REPLY #59562 /* ~May as well have.~ */ GOTO 10
  IF ~~ THEN REPLY #59563 /* ~Do you breath when you speak?~ */ GOTO 10
  IF ~~ THEN REPLY #59564 /* ~Shut the hell up already!~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0 9.1 9.2
  SAY #59565 /* ~And he says it's all in the book, and it's something to do with the mayor's problems and that everyone will need to know, and do you know what I says to him? Do you know what I says?~ */
  IF ~~ THEN REPLY #59566 /* ~By the gods, I can hardly wait to find out!~ */ GOTO 11
  IF ~~ THEN REPLY #59567 /* ~Would it matter?~ */ GOTO 11
  IF ~~ THEN REPLY #59568 /* ~What?!~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0 10.1 10.2
  SAY #59569 /* ~"5 gold," I says. And he says, "Good, 'cuz I really need a drink." Bloody rummy, wasting my time. I gots better things to do than listen to someone like that, eh?~ */
  IF ~~ THEN DO ~EscapeArea()~ UNSOLVED_JOURNAL #32085 /* ~The final battle with Bodhi

I spoke to the Imnesvale book merchant, who talked at length about how he acquired the "Vampiricus Omnibus." It once belonged to a man who apparently was also looking for a cure to vampirism... the man talked about a "temple full of shadows" and a statue with its "arms outstretched" that lay beyond a hopscotch-type floor. Putting the victim in the statue's arms along with the heart of the master vampire could, it seems, cure the curse.~ */ EXIT
END
