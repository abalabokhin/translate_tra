// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SUELLI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SUELLI~

IF ~False()~ THEN BEGIN 0 // from:
  SAY #54676 /* ~Wait! Who comes? You... you are the child of Bhaal, aren't you? The one that Joneleth... Jon... boasted of stealing power from? He claimed to have slain you!~ [ELLESI02] */
  IF ~~ THEN REPLY #54677 /* ~Well, he didn't, and now it's time for me to pay him back.~ */ GOTO 1
  IF ~~ THEN REPLY #54678 /* ~He very nearly did. And I intend to return the favor!~ */ GOTO 1
  IF ~~ THEN REPLY #54680 /* ~Hah! I cannot be stopped! Nor will I, here!~ */ GOTO 1
  IF ~~ THEN REPLY #54681 /* ~Yes, but... who are you? And what is Irenicus doing?~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2 0.3
  SAY #54682 /* ~I am Ellesime, queen of Suldanessellar. I am at the center of the Tree with Joneleth, within his cage of corruptive magics. I can send my image no further.~ */
  IF ~~ THEN REPLY #54686 /* ~The elven city requires my aid

I must also find two pieces of the Lanthorn, individual panes of glass that focus its energy. Elhan says that his sages have divined clues as to where they are. I will detail them individually.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #54683 /* ~I do not know what manner of parasites they are, but they are corruption itself! They feed Joneleth the power and maintain this cage that holds me!~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #54684 /* ~So long as they do so, child of Bhaal, Irenicus is invulnerable! However, while he is absorbing the Tree's power, he is oblivious and may be vulnerable!~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #54687 /* ~Whether you are here to save my people or just kill he who tormented you, I care not. One thing must be done... the parasites on the Tree of Life must die!~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #54688 /* ~Do that and I can sever Jon's connection to the Tree... Only then can he be killed! I... believe he has protected the parasites somehow... I do not know. Hurry!~ */
  IF ~~ THEN REPLY #54689 /* ~How do I reach the parasites? There is no route I can see amongst all these branches!~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #54691 /* ~Yes... he has severed branches. Use the nuts... the nuts from the palace gardens! They will grow new branches on the tree! You can use them to cross!~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #54693 /* ~Do it quickly, child of Bhaal! If Jon drains the Tree of Life, all of Suldanessellar is doomed... and Jon will have the power he craves! Please, you *must* stop him!~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 8 // from:
  SAY #54699 /* ~Yes! Excellent! There is only one more that needs to be destroyed! Already I can see this cage beginning to fade!~ [ELLESI15] */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #54701 /* ~Once I sever Jon's link to the Tree of Life, you must be ready for anything. Be cautious. Kill the last parasite and come quickly to the center of the Tree where Irenicus and I are!~ [ELLESI16] */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #54702 /* ~The energy he has stolen from the Tree will be torn from him. I know not what effects this will have... it may kill us all! But Jon will be weak and disoriented, so you must kill him quickly!~ [ELLESI17] */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #54703 /* ~Finish it quickly! I feel the Tree of Life dying! Jon is drawing too close to his goal!~ [ELLESI18] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #54706 /* ~No, Joneleth, you shall not.~ [ELLESI07] */
  IF ~~ THEN EXTERN ~SUJON~ 4
END

IF ~~ THEN BEGIN 13 // from:
  SAY #54708 /* ~Yes, it is I, your queen. Twice now you have attempted this sacrilege and nearly destroyed us all. You will not do this again, Joneleth.~ [ELLESI08] */
  IF ~~ THEN EXTERN ~SUJON~ 5
END

IF ~~ THEN BEGIN 14 // from:
  SAY #54710 /* ~And what shall I call you instead? "Irenicus"? "Shattered One"? Yes, it was a terrible punishment. But you violated everything we hold dear. You nearly destroyed us all!~ [ELLESI09] */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #54711 /* ~And for what? Power? Is that all you exist for now, Jon?~ [ELLESI10] */
  IF ~~ THEN EXTERN ~SUJON~ 6
END

IF ~~ THEN BEGIN 16 // from:
  SAY #54713 /* ~And your revenge has poisoned your heart. The Tree touched you once, long ago. Do you remember nothing of it? Is there nothing in your heart that remembers love?~ [ELLESI11] */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #54714 /* ~Is there nothing within you that remembers *our* love? What we once shared before this obsession doomed you?~ [ELLESI12] */
  IF ~~ THEN EXTERN ~SUJON~ 7
END

IF ~~ THEN BEGIN 18 // from:
  SAY #54720 /* ~Then I pity you. Would that you had used your stolen mortal years to *earn* your return to this sacred place.~ [ELLESI13] */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #54721 /* ~I could have loved you anew, as I loved the man you once were. But I see nothing of him here. You are Irenicus. And all that awaits you now... is death.~ [ELLESI14] */
  IF ~~ THEN EXTERN ~SUJON~ 12
END
