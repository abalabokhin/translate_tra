// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SBSLUM01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SBSLUM01~

IF ~RandomNum(6,1)~ THEN BEGIN 0 // from:
  SAY #23645 /* ~The Sea's Bounty be a fine an' grand place. *hic* Hmm... where's my coin purse?~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(6,2)~ THEN BEGIN 1 // from:
  SAY #23647 /* ~Mother and Father would never let me come here if they knew! Hee hee!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(6,3)~ THEN BEGIN 2 // from:
  SAY #23648 /* ~This tavern has its own rather rustic charm, doesn't it? I daresay it's worth the risk to come here.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(6,4)~ THEN BEGIN 3 // from:
  SAY #23653 /* ~There's a lot of talk about the Docks District being run by the Shadow Thieves, but I think it's all a lot of unfounded rumor.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(6,5)~ THEN BEGIN 4 // from:
  SAY #23656 /* ~Someone told me once that there were Harpers here in the docks. How silly! Everyone knows that Harpers only associate with the rich!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(6,6)~ THEN BEGIN 5 // from:
  SAY #23657 /* ~There was a bard who was playing wonderfully ribald songs earlier. I think he passed out behind the bar. *sigh*~ */
  IF ~~ THEN EXIT
END
