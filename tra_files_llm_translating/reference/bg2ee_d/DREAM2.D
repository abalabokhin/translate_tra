// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DREAM2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DREAM2~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #34547 /* ~She resists. She clings to her old life as though it actually matters. She will learn.~ [DPJON141] */
  IF ~~ THEN REPLY #34550 /* ~What is this place? What is this all about?~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #34557 /* ~It is a portrait of what has happened and what may happen. Do you cling to the past, or can you see through the pain?~ [DPJON142] */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #34563 /* ~You feel the potential within, don't you? Will you cringe from what you know you want, what you can take as your own?~ [DPJON143] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #34566 /* ~You know what you want. It is you, after all, which has brought us to the dream. Nothing is real... yet. ~ [DPJON144] */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("Cut28g")
~ JOURNAL #3040 /* ~Last night, I had a dream.

I had a dream about Imoen and Irenicus. At least, I think it was them. Imoen was acting very strange, and spoke of how she seemed to be losing sight of her own identity. Irenicus said that she would learn, and then he asked if I clung to the past or if I could "see through the pain." I think the dream was referring to the experiments Irenicus was doing on me. Something about my potential and what I could "take for my own" if I wanted. Obviously I shall have to seek answers from Irenicus himself. The shade in the dream was of no real help. ~ */ EXIT
END
