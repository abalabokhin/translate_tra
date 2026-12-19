// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GAMES4.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GAMES4~

IF ~RandomNum(24,1)
~ THEN BEGIN 0 // from:
  SAY #19319 /* ~What do you know about his plans?~ */
  IF ~PartyGoldGT(0)
~ THEN REPLY #19320 /* ~Excuse me, I think I must leave.~ */ DO ~TakePartyGold(1)
~ GOTO 1
  IF ~PartyGoldGT(1)
~ THEN REPLY #19322 /* ~He explains his sadistic game: In each cell, there is a magical button. If you press your button and your sibling does not, you will die, but your sibling is free.~ */ DO ~TakePartyGold(2)
~ GOTO 2
  IF ~PartyGoldGT(4)
~ THEN REPLY #19324 /* ~Not much. Not except that Tolgerias has been bothering the city's herald fiercely for many days now and returns more enraged than before. He should give up the entire thing, I think.~ */ DO ~TakePartyGold(5)
~ GOTO 3
  IF ~~ THEN REPLY #19340 /* ~Back off or suffer the consequences!~ */ GOTO 5
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #19326 /* ~What is it, exactly, that he should give up?~ */
  IF ~~ THEN DO ~GiveGoldForce(20)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #19327 /* ~You don't sound like you like Tolgerias very much.~ */
  IF ~~ THEN DO ~GiveGoldForce(40)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #19328 /* ~I think I should be going.~ */
  IF ~~ THEN DO ~GiveGoldForce(100)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 6.0 6.1 6.2
  SAY #19329 /* ~Well now, if he didn't tell you, he doesn't want you to know. Tolgerias's plans are his own, even to those he should be telling, the fool.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.3 6.3
  SAY #19341 /* ~Do not think to make demands of me, fool! You will tell me who you are instantly or suffer the full wrath of the Cowled Wizards!~ */
  IF ~~ THEN EXIT
END

IF ~True()
~ THEN BEGIN 6 // from:
  SAY #19442 /* ~Yes, I have. Join me and we will enter the planar sphere together.~ */
  IF ~PartyGoldGT(0)
~ THEN REPLY #19321 /* ~As you wish. Off you go.~ */ DO ~TakePartyGold(1)
~ GOTO 4
  IF ~PartyGoldGT(1)
~ THEN REPLY #19323 /* ~If your sibling presses the button and you do not, they will die, but you will go free. If neither you nor your sibling press the buttons, both of you will die.~ */ DO ~TakePartyGold(2)
~ GOTO 4
  IF ~PartyGoldGT(4)
~ THEN REPLY #19325 /* ~Bothering the herald? What about?~ */ DO ~TakePartyGold(5)
~ GOTO 4
  IF ~~ THEN REPLY #19443 /* ~No. But I have changed my mind about bringing your body to the Cowled Wizards!~ */ GOTO 5
END
