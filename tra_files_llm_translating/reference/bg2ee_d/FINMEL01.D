// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FINMEL01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FINMEL01~

IF ~Global("FinalFight","AR6200",0)
~ THEN BEGIN 0 // from:
  SAY #67790 /* ~Welcome, <CHARNAME>... I see you have finally found your way to the Throne of Bhaal. You should know, however, that you're far, far too late.~ [FINMEL24] */
  IF ~~ THEN DO ~SetGlobal("FinalFight","AR6200",1)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #67791 /* ~This part of the Abyss was once your father's and might have been partly yours... but it's mine now. Along with all the essence of a god, this place is mine to rule as I wish.~ */
  IF ~~ THEN REPLY #67792 /* ~You stole something that isn't yours to begin with, Melissan!~ */ GOTO 2
  IF ~~ THEN REPLY #67793 /* ~You don't have all the essence of Bhaal... and you don't rule here alone.~ */ GOTO 3
  IF ~~ THEN REPLY #67794 /* ~You manipulated me, you deceitful harpy... and you will pay!~ */ GOTO 4
  IF ~~ THEN REPLY #67795 /* ~You should have remained true to Bhaal... only he could have saved you now!~ */ GOTO 4
  IF ~~ THEN REPLY #67796 /* ~I will stop you, Melissan. Any way I can.~ */ GOTO 4
  IF ~~ THEN REPLY #67797 /* ~Yeah, well, I suppose everybody has a dream. Psycho.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #67798 /* ~I lied to my master, Bhaal, and have scratched and clawed my way after his death to turning the essences of his children to serve me! I deserve to be a god, and you shall NOT stand in my way, I assure you!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #67799 /* ~True. More insightful than I would have expected from you, <CHARNAME>, but none of it will matter once you are dead and your essence is added to my power.~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.2 1.3 1.4 1.5
  SAY #67800 /* ~I am disappointed in you, <CHARNAME>. So much bluster, so much force. How you have managed to blunder your way through the realms and not perished sooner, I have no idea.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #67801 /* ~But it doesn't matter, in the long run. You've served me well enough... and now it is time for your essence to be added back to my power.~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END

IF ~Global("FinalFight","AR6200",2)
~ THEN BEGIN 6 // from:
  SAY #67802 /* ~I should not be wasting time on you. I still have to absorb the Bhaalspawn essences... and there is more than enough power in this plane to keep you busy.~ [FINMEL25] */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #67803 /* ~If you are wise, you will flee. Once I am done with the essences, I will not hesitate to gather your own as well.~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("cut233a")
~ EXIT
END

IF ~Global("FinalFight","AR6200",3)
~ THEN BEGIN 8 // from:
  SAY #67804 /* ~Enough! I have gathered enough essence to deal with you... I will wait no longer to end your pathetic life. Prepare to join your siblings!~ [FINMEL26] */
  IF ~~ THEN DO ~Enemy()~ EXIT
END

IF ~Global("FinalFight","AR6200",4)
~ THEN BEGIN 9 // from:
  SAY #67805 /* ~No! Ugh—too strong! Damn you! I must take more essence... I must have more power!~ [FINMEL27] */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("cut233e")
~ EXIT
END

IF ~Global("FinalFight","AR6200",7)
~ THEN BEGIN 10 // from:
  SAY #67806 /* ~So, you are stronger than even I imagined. So be it, <CHARNAME>. Your destiny versus mine... let's finish this now, once and for all. To the victor go the spoils!~ [FINMEL28] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #67811 /* ~Noooooo! I am a GOD! This is not over until *I* say it is!~ [FINMEL29] */
  IF ~~ THEN EXTERN ~FINSOL01~ 1
END

IF ~~ THEN BEGIN 12 // from:
  SAY #67813 /* ~No... the Bhaalspawn has NOT won! I refuse to believe it! Oh, I would die first!~ [FINMEL30] */
  IF ~~ THEN EXTERN ~FINSOL01~ 2
END

IF ~~ THEN BEGIN 13 // from:
  SAY #67815 /* ~No... no! I... *pant* I will kill... you... all!~ [FINMEL31] */
  IF ~~ THEN EXTERN ~FINSOL01~ 3
END
