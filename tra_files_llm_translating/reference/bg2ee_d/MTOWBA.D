// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MTOWBA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MTOWBA~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #6 /* Triggers after states #: 12 10 9 8 7 6 even though they appear after this state */
~RandomNum(11,1)
~ THEN BEGIN 0 // from:
  SAY #1619 /* ~She may not last that long. Where can I find this Belgrade? It is urgent and I will go wherever need be.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #7 /* Triggers after states #: 12 10 9 8 7 6 even though they appear after this state */
~RandomNum(11,2)
~ THEN BEGIN 1 // from:
  SAY #1620 /* ~Don't be loitering long then. I've customers to keep happy.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #8 /* Triggers after states #: 12 10 9 8 7 6 even though they appear after this state */
~RandomNum(11,3)
~ THEN BEGIN 2 // from:
  SAY #1621 /* ~Jaheira suggested I come here. She said I might find someone named Belgrade.~ */
  IF ~~ THEN JOURNAL #7255 /* ~The transformation and the dream

While Irenicus cast his spell on me to steal my divinity... my soul... I was mired in a dream in which I fought against the personification of my instinct and prevailed. I awoke. My victory in my dream, however, did not mean victory in reality. Irenicus had successfully taken my soul and stated that now both he and Bodhi were free of the curse which they had been subjected to... and that Imoen and I would both die a slow and withering death.

What he plans to do next he would not say, but he left it to Bodhi to finish me off once and for all.~ */ EXIT
END

IF WEIGHT #9 /* Triggers after states #: 12 10 9 8 7 6 even though they appear after this state */
~RandomNum(11,4)
~ THEN BEGIN 3 // from:
  SAY #1622 /* ~First sentence and you've gone and broken at least two of my conditions. Sorry, but I can't help you there. Perhaps a good wine or a lovely chowder instead?~ */
  IF ~~ THEN JOURNAL #7255 /* ~The transformation and the dream

While Irenicus cast his spell on me to steal my divinity... my soul... I was mired in a dream in which I fought against the personification of my instinct and prevailed. I awoke. My victory in my dream, however, did not mean victory in reality. Irenicus had successfully taken my soul and stated that now both he and Bodhi were free of the curse which they had been subjected to... and that Imoen and I would both die a slow and withering death.

What he plans to do next he would not say, but he left it to Bodhi to finish me off once and for all.~ */ EXIT
END

IF WEIGHT #10 /* Triggers after states #: 12 10 9 8 7 6 even though they appear after this state */
~RandomNum(11,5)
~ THEN BEGIN 4 // from:
  SAY #1623 /* ~That was awfully quick. Are you sure of that?~ */
  IF ~~ THEN JOURNAL #7255 /* ~The transformation and the dream

While Irenicus cast his spell on me to steal my divinity... my soul... I was mired in a dream in which I fought against the personification of my instinct and prevailed. I awoke. My victory in my dream, however, did not mean victory in reality. Irenicus had successfully taken my soul and stated that now both he and Bodhi were free of the curse which they had been subjected to... and that Imoen and I would both die a slow and withering death.

What he plans to do next he would not say, but he left it to Bodhi to finish me off once and for all.~ */ EXIT
END

IF WEIGHT #16 /* Triggers after states #: 21 20 19 16 13 12 10 9 8 7 6 even though they appear after this state */
~RandomNum(11,11)
~ THEN BEGIN 5 // from:
  SAY #1624 /* ~Well, I guess not. Thanks anyway.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~Global("Chapter","GLOBAL",7)

~ THEN BEGIN 6 // from:
  SAY #1625 /* ~Are you certain? Jaheira was sure he would be here.~ */
  IF ~~ THEN JOURNAL #7256 /* ~Journey to the Windspear Hills

It appears I have been tricked into killing a group of paladins. Illusions disguised them as ogres, and apparently I appeared the same to them. The Most Noble Order of the Radiant Heart will surely take exception to this act, and I have only one witness to the event to say otherwise, a man by the name of Garren Windspear.

Garren offered me the sanctuary of his cabin, saying that the Order will no doubt alert authorities across the country. I refused, but he invited me to return should I need to.~ */ EXIT
END

IF WEIGHT #1 ~Global("Chapter","GLOBAL",7)

~ THEN BEGIN 7 // from:
  SAY #1626 /* ~Positive. Next?~ */
  IF ~~ THEN JOURNAL #7256 /* ~Journey to the Windspear Hills

It appears I have been tricked into killing a group of paladins. Illusions disguised them as ogres, and apparently I appeared the same to them. The Most Noble Order of the Radiant Heart will surely take exception to this act, and I have only one witness to the event to say otherwise, a man by the name of Garren Windspear.

Garren offered me the sanctuary of his cabin, saying that the Order will no doubt alert authorities across the country. I refused, but he invited me to return should I need to.~ */ EXIT
END

IF WEIGHT #2 ~Global("Chapter","GLOBAL",7)

~ THEN BEGIN 8 // from:
  SAY #1627 /* ~Well, what about an old slaver named Ployer? Seen him?~ */
  IF ~~ THEN JOURNAL #7256 /* ~Journey to the Windspear Hills

It appears I have been tricked into killing a group of paladins. Illusions disguised them as ogres, and apparently I appeared the same to them. The Most Noble Order of the Radiant Heart will surely take exception to this act, and I have only one witness to the event to say otherwise, a man by the name of Garren Windspear.

Garren offered me the sanctuary of his cabin, saying that the Order will no doubt alert authorities across the country. I refused, but he invited me to return should I need to.~ */ EXIT
END

IF WEIGHT #3 ~Global("Chapter","GLOBAL",7)

~ THEN BEGIN 9 // from:
  SAY #1628 /* ~I guess that's it. Thanks for your help anyway.~ */
  IF ~~ THEN JOURNAL #7250 /* ~~ */ EXIT
END

IF WEIGHT #4 ~Global("Chapter","GLOBAL",7)
~ THEN BEGIN 10 // from:
  SAY #1629 /* ~Odd. Jaheira was sure he would be here.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #6421 /* ~Certainly. We could use your help gaining entrance to his room.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 ~~ THEN BEGIN 12 // from:
  SAY #9046 /* ~You have breached my home! Here you will die and rest!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #11 ~RandomNum(11,6)
~ THEN BEGIN 13 // from:
  SAY #17716 /* ~I am glad to see you, Jaheira. I was hoping that you would... would consider traveling with me again.~ */
  IF ~~ THEN REPLY #17718 /* ~It will have to wait, Jaheira, I don't need you in the group just yet.~ */ GOTO 14
  IF ~~ THEN REPLY #17719 /* ~Mage~ */ GOTO 15
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #17720 /* ~Mage~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 15 // from: 13.1
  SAY #17721 /* ~Ilyich~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #12 ~RandomNum(11,7)
~ THEN BEGIN 16 // from:
  SAY #16797 /* ~That's... that's him! That's the guy that hurt me... hurt us! I won't let him do it again!~ [CSIMO65] */
  IF ~~ THEN REPLY #17726 /* ~The scuttlebutt is the pay is handsome and worthy of note—sacks of loot and odd magics. The volume sits not far from 'ere, and the bibliomaniac, he paces the floor in the meantime.~ */ GOTO 17
  IF ~~ THEN REPLY #17727 /* ~Jayes~ */ GOTO 18
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #17728 /* ~Jayes~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 18 // from: 16.1
  SAY #17730 /* ~As fer the book itself, it nae matters to me what lays 'twixt its skins. I'll not risk knowing I've bled for Elminster's memoirs or a Drizzt loblolly recipe. 'Tis called the Book of Kaza.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #13 ~RandomNum(11,8)
~ THEN BEGIN 19 // from:
  SAY #17964 /* ~I agree. Join with me and we shall see what is inside this planar sphere of yours.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #14 ~RandomNum(11,9)
~ THEN BEGIN 20 // from:
  SAY #17966 /* ~Lavok extended his life by stealing the bodies of blood relations. If he yet lives, you can imagine my concern. This is also why my blood may allow entrance to the sphere.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #15 ~RandomNum(11,10)
~ THEN BEGIN 21 // from:
  SAY #17968 /* ~The wizards mentioned nothing of this. You did kill two of their number, did you not?~ */
  IF ~~ THEN EXIT
END
