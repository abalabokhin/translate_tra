// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FARMWE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FARMWE~

IF ~False()~ THEN BEGIN 0 // from:
  SAY #21169 /* ~I simply am interested in the story of how they have fallen so far. Decayed, as it were, over the years until you are the last member of a small and decrepit estate.~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 1 // from:
  SAY #21170 /* ~My family lost its wealth long before I inherited anything of it. And none of it interests me anyway. I'd much rather spend my time in the wild.~ */
  IF ~~ THEN REPLY #21180 /* ~She was obsessed with it. Even my father could barely drag her away from her studies. She practically ignored me from the day I was born.~ */ GOTO 2
  IF ~~ THEN REPLY #21181 /* ~Er...~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #21171 /* ~And so the family will end completely, then. How very right and natural that is, a cycle having come to completion. Hmm. Yes.~ */
  IF ~~ THEN REPLY #21178 /* ~Let me tell you a story, Jan, about MY mother. She fell to our family curse young, toying with magic, sinking half our fortune into ancient texts and scrolls.~ */ GOTO 3
  IF ~~ THEN REPLY #21179 /* ~~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #21172 /* ~I'm glad it amuses you. I myself have had to live through my family's decline, and I would rather not discuss it as if it were some point of philosophy.~ */
  IF ~~ THEN REPLY #21182 /* ~She didn't regret her neglect until after my father died. She became so anguished she reanimated him and went insane trying to lavish attention on his zombie.~ */ GOTO 5
  IF ~~ THEN REPLY #21183 /* ~Ultimately, she entered undeath to join him, and I was forced to destroy them both lest they do more harm. I was crying as I did so.~ */ GOTO 7
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #21173 /* ~Perhaps I could ask you more about it? It would make a wonderful story, I think.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.0
  SAY #21174 /* ~Mind your own business.~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 6 // from:
  SAY #21175 /* ~Hmm. You know, this all reminds me of my dear old mother. Did I ever tell you of my mother, Valygar?~ [JANJAN54] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 3.1
  SAY #21176 /* ~I've no interest in hearing about your mother, gnome. Or any mother, for that matter.~ [VALYGA57] */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 8 // from:
  SAY #21177 /* ~Oh, come now, surely it can't all be that bad? Mothers are the most benevolent force in the world, cradling you and caring for you from birth until death. What could be wrong with a story about a dear old mother?~ */
  IF ~~ THEN EXIT
END
