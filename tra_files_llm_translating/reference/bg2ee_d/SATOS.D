// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SATOS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SATOS~

IF ~~ THEN BEGIN 0 // from:
  SAY #3131 /* ~Spotted Lion~ */
  IF ~~ THEN REPLY #3132 /* ~Giant Lynx~ */ GOTO 1
  IF ~~ THEN REPLY #3133 /* ~Giant Lynx~ */ GOTO 2
  IF ~~ THEN REPLY #3137 /* ~Isn't the... Isn't the forest wonderful, Minsc? All the birds flying about, making you dizzy!~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0 2.1 3.1
  SAY #3134 /* ~Wild Tiger~ */
  IF ~~ THEN REPLY #3144 /* ~Boo likes the forest, but Minsc? Oh, every time Boo plays in the leaves, Minsc has to give him another bath.~ */ GOTO 4
  IF ~~ THEN REPLY #3153 /* ~Minsc does not insult those that fight with honor on the side of right! You may not be as big as Minsc, but very few are. ~ */ GOTO 2
  IF ~~ THEN REPLY #3154 /* ~Adjatha the Drinker +2~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.1 3.2
  SAY #3135 /* ~Wild Tiger~ */
  IF ~~ THEN REPLY #3145 /* ~The Practical Defense +3~ */ GOTO 4
  IF ~~ THEN REPLY #3155 /* ~Namarra +2~ */ GOTO 1
  IF ~~ THEN REPLY #3158 /* ~I never know if I can take your words as they are, Minsc, or if they carry some hidden meaning or riddle that must be solved. I trust you are approving of my skills then?~ [MAZZY65] */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 0.2 1.2 2.2
  SAY #3146 /* ~Red Dragon Scale Mail~ */
  IF ~~ THEN REPLY #3147 /* ~Haha! But Boo likes his baths too, doesn't he?~ */ GOTO 4
  IF ~~ THEN REPLY #3156 /* ~You speak plain and true despite your battles with language. I apologize for thinking your tone a harsh one. ~ */ GOTO 1
  IF ~~ THEN REPLY #3157 /* ~You are a sight in battle, young Mazzy! Boo has keen interest in the small, and Minsc takes great joy in the honor of combat, hehe, so you are doubly worthy of our company. ~ [MINSC52] */ GOTO 2
END

IF ~~ THEN BEGIN 4 // from: 1.0 2.0 3.0
  SAY #3148 /* ~Of course he does, and it makes him squirm so much that I fear losing him. If he got loose... I worry what such a powerful creature would do if left unchecked.~ */
  IF ~~ THEN EXTERN ~SHARTD~ 0
END

IF ~~ THEN BEGIN 5 // from:
  SAY #3149 /* ~Well, just make sure you don't clutch him too firmly, Minsc. Give him some... some space and room to grow.~ */
  IF ~~ THEN EXTERN ~YESLID~ 0
END

IF ~~ THEN BEGIN 6 // from:
  SAY #3150 /* ~Aye, and when we face a foe, I shall show them his pointy teeth!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #3151 /* ~Minsc has had the pleasure of standing next to many a warrior in battle, but I swear, I have never been as impressed as I am with you, Mazzy.~ [MINSC51] */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #3152 /* ~And what follows now? A comment of how grand I am for one so small? Your compliments are insults lightly veiled.~ [MAZZY64] */
  IF ~~ THEN DO ~~ EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #8972 /* ~Cernd, that was quite the outburst. I didn't think you had it in you.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #8973 /* ~Could you be a little less insane please?! I'd like to get out of here alive.~ */
  IF ~~ THEN EXIT
END
