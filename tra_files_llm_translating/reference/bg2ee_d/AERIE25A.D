// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AERIE25A.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AERIE25A~

IF ~Global("AerieSummoned","GLOBAL",1)~ THEN BEGIN 0 // from:
  SAY #65064 /* ~<CHARNAME>? *gasp* It... it *is* you, isn't it? Ever since I left the circus, I wondered when I... I... That's odd. I don't remember when I left the circus. What is this place?~ [AERI2531] */
  IF ~~ THEN REPLY #65067 /* ~That's not important, Aerie. I need you to travel with me.~ */ DO ~SetGlobal("AerieSummoned","GLOBAL",2)~ GOTO 1
  IF ~Global("AerieJoined","GLOBAL",1)~ THEN REPLY #65068 /* ~We've traveled together before, Aerie. It's pretty complicated... Join with me, and I'll explain.~ */ DO ~SetGlobal("AerieSummoned","GLOBAL",2)~ GOTO 6
  IF ~Global("AerieJoined","GLOBAL",0)~ THEN REPLY #65070 /* ~I know we've never traveled together before, Aerie, but I need you to join me.~ */ DO ~SetGlobal("AerieSummoned","GLOBAL",2)~ GOTO 1
  IF ~~ THEN REPLY #65074 /* ~This is... part of the Abyss, I guess. I summoned you here.~ */ DO ~SetGlobal("AerieSummoned","GLOBAL",2)~ GOTO 7
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.2 7.1
  SAY #65076 /* ~Join you? I... That does sound right somehow. My own... abilities have grown since I last saw you. I had to leave the circus... the Cowled Wizards were growing angry with me, at my magic.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0 6.0
  SAY #65080 /* ~I guess it didn't matter, not really. I was helping people, when I could... but... but every time I helped someone, there was always more despair. It... it was terrible.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #65081 /* ~So I had to leave all my friends behind. I... I was thinking of traveling south to the mountains to search for my people. But... but this is just as well. I'll help you, <CHARNAME>, if you want me to.~ */
  IF ~~ THEN REPLY #65085 /* ~Certainly. I could use the help.~ */ DO ~JoinParty()~ EXIT
  IF ~~ THEN REPLY #65086 /* ~I do... Just don't get out of line, elf, and keep your whining to a minimum.~ */ GOTO 4
  IF ~~ THEN REPLY #65087 /* ~Wait here for now... I may need your help later.~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 3.1 7.2
  SAY #65088 /* ~Is... is that how you treat people who help you? It... it seems so important that I help you somehow... if it weren't for that, I would go. Just... just keep your rudeness to yourself, or I will!~ */
  IF ~~ THEN DO ~JoinParty()~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.2
  SAY #65090 /* ~Wait... wait here? It... it *does* seem important that I help you somehow. All—all right... I'll stay here for a while. But not for too long...~ */
  IF ~~ THEN DO ~MoveToPointNoInterrupt([1700.1175])
Face(14)~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.1 7.0
  SAY #65091 /* ~I'm... not too surprised. My life has been strange since you left. Still... the Cowled Wizards are angry with me now, at my magic... I had to leave the circus.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 7 // from: 0.3
  SAY #65095 /* ~You... summoned me? I... haven't I been traveling with you? No... no, I haven't, have I? But it seems so confused...~ */
  IF ~Global("AerieJoined","GLOBAL",1)~ THEN REPLY #65098 /* ~I know this is odd, Aerie, but I need you to join me. I can explain later.~ */ GOTO 6
  IF ~Global("AerieJoined","GLOBAL",0)~ THEN REPLY #65101 /* ~I know this is odd, Aerie, but I need you to join me. I can explain later.~ */ GOTO 1
  IF ~~ THEN REPLY #65100 /* ~Never mind your confusion. Just get in the party and be quiet.~ */ GOTO 4
END

IF ~Global("AerieSummoned","GLOBAL",2)~ THEN BEGIN 8 // from:
  SAY #65102 /* ~Do... do you need my help, then? I'd be glad to travel with you again.~ [AERI2530] */
  IF ~~ THEN REPLY #65103 /* ~Yes, join with me now.~ */ DO ~JoinParty()~ EXIT
  IF ~~ THEN REPLY #65104 /* ~No, continue waiting here for a while.~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.1
  SAY #65105 /* ~Well... all right. This... this is a dreadful place. It frightens me, and... and reminds me a little of you, <CHARNAME>. D-don't leave me here too long.~ */
  IF ~~ THEN EXIT
END
