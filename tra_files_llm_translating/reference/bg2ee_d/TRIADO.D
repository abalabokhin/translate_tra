// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRIADO.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRIADO~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #20187 /* ~The Ogre's Sword~ */
  IF ~~ THEN REPLY #20188 /* ~Then the key could be anything. Whatever is done, it must be quick. We were captured easily, and I do not want to be here when whoever did it returns.~ */ GOTO 1
  IF ~~ THEN REPLY #20189 /* ~The Demon's Sword~ */ GOTO 5
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #20190 /* ~The Ogre's Sword~ */
  IF ~PartyGoldGT(149)
~ THEN REPLY #20191 /* ~A well-thought and calculated plan, though I do not recall you being so cold. Perhaps I have had some memory loss myself.~ */ DO ~
~ GOTO 2
  IF ~PartyGoldGT(299)
~ THEN REPLY #20192 /* ~You have returned? Why? Something you need? Or do you wish to elaborate on your plan and once again assert that you are in the dominant position?~ */ DO ~TakePartyGold(300)
~ GOTO 3
  IF ~~ THEN REPLY #20193 /* ~Well, I must say I did not expect you to come back.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #20195 /* ~As you would have it, though you still look out of sorts.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #20199 /* ~Certainly I have, and passionately too, but now we go far afield. Ahh, pay me no mind. I will grow accustomed to being out of my element.~ */
  IF ~~ THEN DO ~EscapeArea()
~ JOURNAL #20214 /* ~The final battle with Bodhi

Bodhi, Irenicus's sister, has finally been defeated. This shows, at least, that the vaunted power and immortality of the brother and sister are not endless. And there is hope to regain my soul after all... although perhaps being undead meant it was harder for Bodhi to hold on to Imoen's essence; I don't know. We shall see.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #20208 /* ~You speak as though your intent is to offend. Do you wish to keep those that would be your friends at arm's length? I wonder why this might be.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.1
  SAY #20211 /* ~Then why the glances as my head turns away?~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
