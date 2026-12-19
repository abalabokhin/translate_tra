// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ARNMAN05.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ARNMAN05~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #39063 /* ~Hmph. I suppose that you must be one of Aran's new favorites. You don't have the look of one who's worked <HISHER> way up through the ranks of the guild.~ */
  IF ~~ THEN REPLY #39065 /* ~Who I am is none of your business.~ */ GOTO 1
  IF ~~ THEN REPLY #39066 /* ~I've earned my place amongst the Shadow Thieves, just as the rest of them.~ */ GOTO 2
  IF ~~ THEN REPLY #39067 /* ~I'm here to acquire Aran's help, not that it's any of your business.~ */ GOTO 3
  IF ~~ THEN REPLY #39068 /* ~Don't speak to me, prisoner, or you'll be dangling from the ceiling by your tongue.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #39069 /* ~Aye... I suppose nothing that occurs in the guild is any of my business. At least, not any longer. Not once Aran got through with me.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #39070 /* ~Hah! You feel that your position is something that has some particular meaning or value? That it has any permanence beyond Aran's whim? Not likely, fool.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #39071 /* ~Aran's help? Aran's help is like his harm; there is little difference between the two, for the most part. He'll turn on you in a second if it amuses him, mark my words.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #39072 /* ~There's nothing you can say that will frighten me, little <MANWOMAN>. My fate here has been sealed by Aran himself. And I shall suffer much more than your disagreeable presence before I am allowed to die.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 1.0 2.0 3.0 4.0
  SAY #39073 /* ~I am Achon... I was once Aran's lieutenant, his chief assistant and right-hand man. I was loyal to the guild above all, and that was my greatest fault. I thought I was doing the guild a favor by trying to assassinate Aran.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #39074 /* ~Perhaps I was right, perhaps I was wrong. Perhaps Aran will not destroy our guild. Perhaps the other guild run by that... that woman... will be eliminated. I suppose I shall never know.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #39075 /* ~The only thing I am certain of now is that my punishment shall be more agonizing and prolonged than anything you can dream of.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #39076 /* ~Now leave me be, newcomer. There is nothing you can do for me or to me, and I have nothing left but to await my fate at Aran's whim.~ */
  IF ~~ THEN EXIT
END

IF ~True()~ THEN BEGIN 9 // from:
  SAY #39077 /* ~Did you not listen to me before? Leave me to my fate. With luck, I shall not live long.~ */
  IF ~!IfValidForPartyDialogue("HAERDALIS")
!IfValidForPartyDialogue("JAHEIRA")~ THEN EXIT
  IF ~IfValidForPartyDialogue("HAERDALIS")~ THEN EXTERN ~HAERDAJ~ 64
  IF ~!IfValidForPartyDialogue("HAERDALIS")
IfValidForPartyDialogue("JAHEIRA")
~ THEN EXTERN ~JAHEIRAJ~ 366
END
