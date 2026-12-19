// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DRENDEN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DRENDEN~

IF ~False()~ THEN BEGIN 0 // from:
  SAY #1677 /* ~Jaheira is in dire straits. We have calmed her fevers, but she will die if not released from this spell. This curse was fashioned specifically for her. ~ */
  IF ~~ THEN REPLY #1678 /* ~How could it have affected her so quickly and totally? ~ */ GOTO 1
  IF ~~ THEN REPLY #1679 /* ~Why have you not been able to remove it? Surely there are druids of sufficient experience to deal with this?~ */ GOTO 2
  IF ~~ THEN REPLY #1680 /* ~Thank you for keeping her safe. I will do what I can to find the person who cursed her.~ */ GOTO 3
  IF ~~ THEN REPLY #1681 /* ~Well, if she is safe in your care, I have plenty of time to find the one who inflicted this curse upon her.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #1683 /* ~The caster must have a personal item of hers. The caster could remove the spell, or killing him might work. Perhaps even retrieving the item would help.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #1684 /* ~Some personal item of hers was used in the casting... the spell is specific to Jaheira. It will only end if the caster removes it or if her item is returned.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #1685 /* ~Hurry. The spell is meant to kill only Jaheira... a personal item was used in the casting. Only recovering it, or the caster himself, may end this. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #1686 /* ~Delay and she dies. Some personal item of hers was used to cast this. If this item were restored, the spell might fade... or the caster could end it himself. ~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 5 // from:
  SAY #1687 /* ~Hurry. Jaheira has not much time left.~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 6 // from:
  SAY #1688 /* ~Jaheira? Child, are you here for ascension rites? I was not aware your time had arrived yet, and I... What is wrong, you look pale?~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 88
END

IF ~~ THEN BEGIN 7 // from:
  SAY #1690 /* ~Say nothing more. You will come and be administered to immediately! No discussions; I know how obstinate you can be.~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 89
END

IF ~~ THEN BEGIN 8 // from:
  SAY #1692 /* ~No arguments? My dear, you must be on your very deathbed! You will lie down this instant. You, have you done this to her?~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 90
END

IF ~~ THEN BEGIN 9 // from:
  SAY #1694 /* ~She will remain here. Find the source of this curse and stop it. We must not lose this child of earth to this insidious thing. Go, and return quickly.~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 91
END

IF ~False()~ THEN BEGIN 10 // from:
  SAY #1698 /* ~Jaheira will not live long under this curse. If you know how to rid her of it, I suggest you do it quickly. We can only delay her fate. Hurry.~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 11 // from:
  SAY #1699 /* ~She is getting better. Whatever you did, it saved her life. The Earthmother thanks you for saving her child, as do all the citizens of nature.~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 12 // from:
  SAY #17488 /* ~Keep a thought in mind for our lost sister Jaheira... the balance is well kept in her hands wherever she roams. We wish this had ended differently.~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 13 // from:
  SAY #17491 /* ~This wood is well on its way to recovering the healthy balance it once possessed. We shall not falter again.~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 14 // from:
  SAY #24787 /* ~You have one of our brethren with you! We must resurrect her immediately and... what is wrong? I feel great ugliness around her... a foul curse! ~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #24788 /* ~We will keep her here in druidic hibernation. That will stave off the inevitable for a time. Find what has done this and remove the curse lest she not survive.~ */
  IF ~~ THEN EXIT
END
