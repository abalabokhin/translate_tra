// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SARFEM02.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SARFEM02~

IF ~!Dead("gromnir")
~ THEN BEGIN 0 // from:
  SAY #64248 /* ~Hmph—I don't recognize you. You must be one of them Bhaal children. Figured you'd be inside the castle with Gromnir and the others.~ */
  IF ~~ THEN REPLY #64249 /* ~Yes, I should be in the castle. Do you know how I can get in?~ */ GOTO 1
  IF ~~ THEN REPLY #64250 /* ~Can you tell me anything about Gromnir?~ */ GOTO 1
  IF ~~ THEN REPLY #64251 /* ~What do you know about the Lady Melissan?~ */ GOTO 2
  IF ~~ THEN REPLY #64253 /* ~Where would I find somewhere to rest and restock my supplies?~ */ GOTO 3
  IF ~~ THEN REPLY #64254 /* ~Who are you?~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #64255 /* ~Oh, of course! General Gromnir always makes a point of coming to me personal-like and sharing his secrets!~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 0.2
  SAY #64256 /* ~Brought you Bhaalspawn types and those refugees to our town and brought a heap o' trouble right behind! Bloody do-gooder should've minded her own business—we'd all be better off!~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 0.3
  SAY #64257 /* ~You think just 'cause you're one of them Bhaalspawn I'm here to be your servant? Open your eyes and use your feet—that'll get you where you want to go!~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 0.4
  SAY #64258 /* ~None of your business, Bhaalspawn. I ain't scared of you like the rest, and my name ain't yours for the askin'!~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 1.0 2.0 3.0 4.0
  SAY #64260 /* ~Now shove off, ye bloody Bhaal runt. I don't want me friends to see me talking to the likes of you. ~ */
  IF ~~ THEN EXIT
END

IF ~Dead("gromnir")
~ THEN BEGIN 6 // from:
  SAY #64266 /* ~So, Gromnir's dead, and you're in charge now, eh? Got any bright ideas on how to stop that army outside those walls? Didn't think so.~ */
  IF ~~ THEN REPLY #64267 /* ~The least you could do is show me a little gratitude for getting rid of Gromnir!~ */ GOTO 7
  IF ~~ THEN REPLY #64268 /* ~You better start treating me with a little respect—I'm the only hope this town has left!~ */ GOTO 7
  IF ~~ THEN REPLY #64269 /* ~I think you need to learn a little lesson about manners, wench! ~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0 6.1 6.2
  SAY #64270 /* ~Ye're just like that other Bhaalspawn—a bully pushin' us good folk around, wantin' us to fawn all over ye! I ain't got nothin' more to say to you!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
