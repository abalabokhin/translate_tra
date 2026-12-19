// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MAGE2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MAGE2~

IF ~False()~ THEN BEGIN 0 // from:
  SAY #19289 /* ~Excuse me, I'm rather busy at the moment.~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 1 // from:
  SAY #19290 /* ~Hmm. I see you've been speaking to Tolgerias over there. Tsk tsk. I wonder what that bastard is up to now.~ */
  IF ~~ THEN REPLY #19291 /* ~Well, he hired us to find a man by the name of Valygar Corthala.~ */ GOTO 2
  IF ~~ THEN REPLY #19305 /* ~You don't sound like you like Tolgerias very much.~ */ GOTO 3
  IF ~~ THEN REPLY #19306 /* ~I doubt he'd want me to say anything about his business.~ */ GOTO 4
  IF ~~ THEN REPLY #19307 /* ~Excuse me, I must be going.~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #19309 /* ~Did he, now? Find the so-called murderer, is it? Bah. The fool should let up on this nonsense.~ */
  IF ~~ THEN REPLY #19310 /* ~You know something about Valygar?~ */ GOTO 6
  IF ~~ THEN REPLY #19311 /* ~You don't sound like you like Tolgerias very much.~ */ GOTO 3
  IF ~~ THEN REPLY #19312 /* ~I should be going.~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 1.1 2.1 4.0 6.2 7.1
  SAY #19313 /* ~Hmph. Him and his group of allies are simply obsessed, they are. They're going to end up endangering the entire guild, I think.~ */
  IF ~~ THEN REPLY #19315 /* ~Do you know what it is he's so obsessed with?~ */ GOTO 7
  IF ~~ THEN REPLY #19316 /* ~I think I should be going. Excuse me.~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #19317 /* ~Nay, I suppose not. The bloody fool has been lurking about the guild house, setting up his plans without telling anyone. Hmph.~ */
  IF ~~ THEN REPLY #19318 /* ~You don't sound like you like Tolgerias very much.~ */ GOTO 3
  IF ~~ THEN REPLY #19319 /* ~What do you know about his plans?~ */ GOTO 6
  IF ~~ THEN REPLY #19320 /* ~Excuse me, I think I must leave.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 1.3 2.2 3.1 4.2 6.3 7.2
  SAY #19321 /* ~As you wish. Off you go.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 2.0 4.1 7.0
  SAY #19324 /* ~Not much. Not except that Tolgerias has been bothering the city's herald fiercely for many days now and returns more enraged than before. He should give up the entire thing, I think.~ */
  IF ~~ THEN REPLY #19325 /* ~Bothering the herald? What about?~ */ GOTO 8
  IF ~~ THEN REPLY #19326 /* ~What is it, exactly, that he should give up?~ */ GOTO 7
  IF ~~ THEN REPLY #19327 /* ~You don't sound like you like Tolgerias very much.~ */ GOTO 3
  IF ~~ THEN REPLY #19328 /* ~I think I should be going.~ */ GOTO 5
END

IF ~~ THEN BEGIN 7 // from: 3.0 6.1
  SAY #19329 /* ~Well now, if he didn't tell you, he doesn't want you to know. Tolgerias's plans are his own, even to those he should be telling, the fool.~ */
  IF ~~ THEN REPLY #19330 /* ~What do you know of his plans?~ */ GOTO 6
  IF ~~ THEN REPLY #19331 /* ~You don't sound like you like Tolgerias very much.~ */ GOTO 3
  IF ~~ THEN REPLY #19332 /* ~I think I should be going.~ */ GOTO 5
END

IF ~~ THEN BEGIN 8 // from: 6.0
  SAY #19333 /* ~How should I know? Go talk to the herald if you wish. I think his name is Llarsh, or something like it.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #19334 /* ~I have business to take care of. Excuse me.~ */
  IF ~~ THEN EXIT
END
