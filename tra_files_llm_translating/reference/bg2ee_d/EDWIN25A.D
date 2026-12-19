// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : EDWIN25A.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~EDWIN25A~

IF ~Global("EdwinSummoned","GLOBAL",1)~ THEN BEGIN 0 // from:
  SAY #65214 /* ~What? Here?! I hope this is important, you insufferable monkey! I was in the middle of a very important transaction! (And to think I had the wench bargained down to 3 gold for the night! Bah!)~ [EDWI2501] */
  IF ~~ THEN REPLY #65215 /* ~Don't backtalk me, wizard. I haven't the patience for your insults.~ */ DO ~SetGlobal("EdwinSummoned","GLOBAL",2)~ GOTO 1
  IF ~~ THEN REPLY #65216 /* ~You don't seem very surprised. Do you even know where you are?~ */ DO ~SetGlobal("EdwinSummoned","GLOBAL",2)~ GOTO 2
  IF ~~ THEN REPLY #65217 /* ~I need you to join me, Edwin.~ */ DO ~SetGlobal("EdwinSummoned","GLOBAL",2)~ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #65218 /* ~Oh-ho! Have you traded in a few of your magical trinkets in exchange for a backbone? I trust you've brought me here because you have need of my unequaled spellcasting skills, yes?~ */
  IF ~~ THEN REPLY #65219 /* ~Do you even know where "here" is?~ */ GOTO 2
  IF ~~ THEN REPLY #65220 /* ~Yes, I have. But not for your mouth... so join me and be quiet for once.~ */ GOTO 5
  IF ~~ THEN REPLY #65221 /* ~Yes, I have. I have need of a good wizard.~ */ GOTO 3
  IF ~~ THEN REPLY #65230 /* ~I may. Wait here, and I'll talk to you later.~ */ GOTO 6
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.0
  SAY #65222 /* ~Hmph. With you, I could find myself in the midst of some dungheap in Tiamat's personal latrine, and I wouldn't bat an eyelash in surprise. So out with it, monkey-breath, before I lose patience!~ */
  IF ~~ THEN REPLY #65223 /* ~I need you to join the group. And you'll do so quietly lest *I* lose patience.~ */ GOTO 5
  IF ~~ THEN REPLY #65224 /* ~I need you to join me. I require a good wizard.~ */ GOTO 3
  IF ~~ THEN REPLY #65231 /* ~I need you to wait here. I'll deal with you later.~ */ GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 0.2 1.2 2.1
  SAY #65225 /* ~Well, of course you do. There is none better than I when it comes to the magical arts, and it is good you recognize your superiors.~ */
  IF ~~ THEN REPLY #65226 /* ~Yes, yes! Will you help or not?~ */ GOTO 4
  IF ~~ THEN REPLY #65227 /* ~You are a raving egomaniac!~ */ GOTO 5
  IF ~~ THEN REPLY #65232 /* ~Wait here and I'll deal with you later.~ */ GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 3.0 7.1
  SAY #65228 /* ~I will. (For the bountiful treasure and magic that follows this buffoon if nothing else!) But don't annoy me further!~ */
  IF ~~ THEN DO ~JoinParty()~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.1 2.0 3.1 7.0
  SAY #65229 /* ~Oh, fine, fine! Kick around Edwin, is it?! Were it not for the gobs of wealth and magic that seem to fall into your lap wherever you go, I would never tolerate such insolence! (As it is, just waiiit until you sleep...)~ */
  IF ~~ THEN DO ~JoinParty()~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 1.3 2.2 3.2
  SAY #65233 /* ~An outrage! Summoned against my will only to idle away the hours in some hellish prison?! What do you expect me to do with my time? Play chess with the local cockroaches?! Bah!~ */
  IF ~~ THEN DO ~MoveToPointNoInterrupt([2552.1445])
Face(2)~ EXIT
END

IF ~Global("EdwinSummoned","GLOBAL",2)~ THEN BEGIN 7 // from:
  SAY #65234 /* ~Back again? (I knew my superior skills would be needed sooner or later. They always do.) I demand an apology for this outrage! Forced to stand about like some hireling at your beck and call! Such impudence!~ [EDWI2512] */
  IF ~~ THEN REPLY #65235 /* ~I tire of your demands. Get in the party and shut up for once.~ */ GOTO 5
  IF ~~ THEN REPLY #65236 /* ~Fine, fine. I apologize. Now will you join me or not?~ */ GOTO 4
  IF ~~ THEN REPLY #65237 /* ~How about you just wait here a while longer while I think about it?~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.2
  SAY #65238 /* ~What?! Aaargh! (I swear, one day I'll turn this monkey into a... a blind vole! Or a green slime! Or a slug ready to be ground to a pulpy mess under my bootheel, ah yes!)~ */
  IF ~~ THEN EXIT
END
