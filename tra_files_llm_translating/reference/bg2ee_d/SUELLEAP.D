// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SUELLEAP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SUELLEAP~

IF ~GlobalLT("ParasitesDead","AR2806",2)~ THEN BEGIN 0 // from:
  SAY #58250 /* ~Wait! Who comes? You... you are the child of Bhaal, aren't you? The one that Joneleth... Jon... boasted of stealing power from? He claimed to have slain you!~ [ELLESI02] */
  IF ~~ THEN REPLY #58251 /* ~Well, he didn't, and now it's time for me to pay him back.~ */ GOTO 1
  IF ~~ THEN REPLY #58252 /* ~He very nearly did. And I intend to return the favor!~ */ GOTO 1
  IF ~~ THEN REPLY #58253 /* ~Hah! I cannot be stopped! Nor will I, here!~ */ GOTO 1
  IF ~~ THEN REPLY #58254 /* ~Yes, but... who are you? And what is Irenicus doing?~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2 0.3
  SAY #58255 /* ~I am Ellesime, queen of Suldanessellar. Joneleth has me at the center of the tree, trapped in a cage of corruptive magics. This is as far as I have been able to send my image.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #58256 /* ~Joneleth, the one you know as Irenicus, he... is drawing power from the Tree of Life into himself. There are... parasites attached to the Tree, draining it for him...~ */
  IF ~~ THEN REPLY #58257 /* ~Parasites? What manner of creatures are these?~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #58258 /* ~I do not know what manner of parasites these things are... but they are formed from corruption itself, I fear! They feed Joneleth the power and maintain my cage!~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #58259 /* ~Whether you are here to save my people or simply kill he who has tormented you, I care not. One thing must be done: The parasites on the Tree of Life must die!~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #58260 /* ~Do that and I can sever Jon's connection to the Tree. Then, and only then, might he be killed! I... believe he has protected the parasites somehow... I do not know. Hurry!~ */
  IF ~~ THEN REPLY #58261 /* ~How do I reach the parasites? There is no route I can see amongst all these branches!~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #58262 /* ~Yes... he has severed branches. Use the nuts... the nuts from the palace gardens! They will grow new branches on the tree! You can use them to cross!~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #58263 /* ~Do it quickly, child of Bhaal! If Jon drains the Tree of Life, all of Suldanessellar is doomed... and Jon will have the power he craves! Please, you *must* stop him!~ */
  IF ~~ THEN DO ~CreateVisualEffectObject("SPFLESHS",Myself)
Wait(1)
CreateVisualEffectObject("SPDISPMA",Myself)
DestroySelf()
~ UNSOLVED_JOURNAL #23447 /* ~Freeing Queen Ellesime

I spoke with the projected image of Queen Ellesime. She is held near the center of the Tree of Life, caged with corruptive magics. Irenicus is absorbing the power of the Tree, draining it with three strange parasites that have been attached to the trunk in various places. Ellesime says that Irenicus is oblivious to everything around him and may be stopped if we act quickly.

I must kill the parasites, reaching them by growing branches using nuts from the palace gardens. Once this is done, Ellesime will be freed from her cage and she can sever Irenicus's connection to the tree.~ */ EXIT
END

IF ~Global("ParasitesDead","AR2806",2)
~ THEN BEGIN 8 // from:
  SAY #58264 /* ~Yes! Excellent! There is only one more that needs to be destroyed! Already I can see this cage beginning to fade!~ [ELLESI15] */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #58265 /* ~Once you kill the last parasite, I will begin to sever his connection. You will need to come to the center of the Tree, where Irenicus and I are, quickly!~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #58266 /* ~The energy he has stolen from the Tree will be torn from him. I know not what effects this will have... it may kill us all! But Jon will be weak and disoriented, so you must kill him quickly!~ [ellesi17] */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #58267 /* ~Finish it quickly! I feel the Tree of Life dying! Jon is drawing too close to his goal!~ [ELLESI18] */
  IF ~~ THEN DO ~CreateVisualEffectObject("SPFLESHS",Myself)
Wait(1)
SetGlobal("saveme","AR2806",1)
CreateVisualEffectObject("SPDISPMA",Myself)
DestroySelf()
~ UNSOLVED_JOURNAL #16543 /* ~Freeing Queen Ellesime

There is only one more parasite left to kill, and Ellesime says it must be dispatched quickly. Once it is killed she will begin disconnecting Irenicus from the Tree of Life, and I will have to go to the central area quickly. Irenicus will be disoriented and weak, and that may be my only chance. She warns caution though; the effect of the mage absorbing the Tree's power is unknown.~ */ EXIT
END
