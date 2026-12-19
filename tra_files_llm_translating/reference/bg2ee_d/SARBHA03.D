// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SARBHA03.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SARBHA03~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #65819 /* ~I see I am not the only child of Bhaal who is seeking an escape from Gromnir's madness.~ */
  IF ~~ THEN REPLY #65820 /* ~What are you talking about?~ */ GOTO 2
  IF ~~ THEN REPLY #65824 /* ~You are a child of Bhaal?~ */ GOTO 1
  IF ~~ THEN REPLY #65826 /* ~If you disapprove of Gromnir's actions, why are you here?~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #65827 /* ~Of course. And, like you, I'm trying to find the secret entrance out of the palace.~ */
  IF ~~ THEN REPLY #65833 /* ~I'm not trying to find a way out—I'm trying to get in to see Gromnir.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #65829 /* ~Well, since you are skulking around the nether regions of this castle, I have to assume that you are seeking an escape from this place—as am I.~ */
  IF ~~ THEN REPLY #65836 /* ~Actually, I'm trying to find a way in to see Gromnir.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #65831 /* ~I thought Gromnir could protect me from the army outside Saradush. But now I just want to get out before Gromnir's madness gets us all killed.~ */
  IF ~~ THEN REPLY #65838 /* ~How ironic—you are trying to get out, and I want to get in and see Gromnir.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 1.0 2.0 3.0
  SAY #65840 /* ~You might want to rethink that. Gromnir is mad. He's randomly executing anyone he thinks might be a traitor.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #65846 /* ~Most of the Bhaalspawn just go along with his wild accusations, trying to avoid drawing attention to themselves. But I can't stand it anymore. ~ */
  IF ~~ THEN REPLY #65853 /* ~Now I understand why you're trying to escape this place. ~ */ GOTO 6
  IF ~~ THEN REPLY #65854 /* ~Gromnir has to keep you Bhaalspawn in line. Sounds like you just lack the stomach for leadership. ~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0 5.1
  SAY #65850 /* ~Executing innocent people just isn't right. And how long until Gromnir points his finger at me? I just want to get as far from that madman as possible.~ */
  IF ~~ THEN REPLY #65851 /* ~Can you give me any advice on how to get inside to see Gromnir?~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #65852 /* ~There's a host of patrols just down this corridor. They're guarding some prisoners Gromnir plans to execute. If you're careful, you could sneak past them and into the castle.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #71195 /* ~But watch out... there's traps and alarms all over the place. Most of them are so sensitive they go off if you even get close to them—keep a wide berth if you know what's good for you.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #71196 /* ~Of course, I think you're mad if you want to get in to see Gromnir. I'd recommend you turn back and get out of here... like me.~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END
