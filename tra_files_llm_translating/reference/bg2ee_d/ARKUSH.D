// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ARKUSH.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ARKUSH~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #18355 /* ~It is too much for you to ask for me to agree to something I know nothing of! How do I even know I can perform this task?~ */
  IF ~~ THEN REPLY #18364 /* ~I am still searching for him. I would like to know, however, what you wish me to do with him once he is found.~ */ GOTO 1
  IF ~~ THEN REPLY #18369 /* ~Ah, yes? I suppose that would do almost as well. I agree to your terms, so long as you tell me the truth of Valygar's location.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18365 /* ~I have decided that this errand of yours is not worth my time. Find someone else to do your work for you.~ */
  IF ~~ THEN REPLY #18368 /* ~Then I shall discover his location by questioning your corpse, fool! I shall not be deterred by the likes of you!~ */ GOTO 9
  IF ~~ THEN REPLY #18410 /* ~I will not. Give me a larger reward or you shall never get inside the sphere.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.1
  SAY #18372 /* ~He is currently in his home in the Docks District, but he will not be there for very long.~ */
  IF ~~ THEN REPLY #18375 /* ~Your pretense of naivete and wilderness manners is clever, but a Red Wizard sees more than mere appearance. You have a secret, <CHARNAME>.~ */ GOTO 3
  IF ~~ THEN REPLY #18379 /* ~The murderer's name is Valygar Corthala, last member of a once wealthy family. Beyond that, I only know he is a brute and a fighter of some prowess.~ */ GOTO 9
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #18377 /* ~He has left the area and traveled south to Tethyr.~ */
  IF ~~ THEN REPLY #18414 /* ~Fool! I shall not be deterred by the likes of you! We shall have a reckoning... elsewhere. And then I shall take the ranger from your dead hands if need be!~ */ GOTO 4
  IF ~~ THEN REPLY #18416 /* ~I've heard rumors and done a little reading on the subject... Many have muttered the name in frustration... the Nether Scroll.~ */ GOTO 9
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #18413 /* ~Very well, here you go.~ */
  IF ~~ THEN REPLY #18429 /* ~ 'Tis dreary, my raven, this time we spend here tapping toes.~ [HAERDA10] */ GOTO 5
  IF ~~ THEN REPLY #18433 /* ~Ahhh, mayhap THIS will be the end!~ [HAERDA12] */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 4.0 6.0 7.1
  SAY #18431 /* ~My name is... Celisa of Waterdeep. Yes, daughter of... Kur... Kurdall Al... Ale... Kurdall Aleconnor, a wealthy mead-maker and owner of a chain of festhalls.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.1
  SAY #18434 /* ~For the Doomguard, I strike a blow!~ [HAERDA13] */
  IF ~~ THEN REPLY #18435 /* ~Ah!~ [HAERDA14] */ GOTO 5
  IF ~~ THEN REPLY #18436 /* ~At last... oblivion! Ohh... oh...~ [HAERDA15] */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.1
  SAY #18437 /* ~Repair me quickly, good raven, or bid me fond farewell while you can!~ [HAERDA16] */
  IF ~~ THEN REPLY #18438 /* ~Would that I knew where this place was. I've no quarrel with you, duergar. ~ */ GOTO 8
  IF ~~ THEN REPLY #18439 /* ~Edwin is a self-serving nerveless worm. He's gone rogue. He tithes nothing and has vilified the masters of the order and sullied their good names.~ */ GOTO 5
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #18440 /* ~Give me the acorns that belong to the dryads and you shall not be harmed.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 1.0 2.1 3.1
  SAY #18441 /* ~ 'Tis passing strange what you primes call these "forests." But it has a serene beauty of a sort as well.~ [HAERDA17] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
