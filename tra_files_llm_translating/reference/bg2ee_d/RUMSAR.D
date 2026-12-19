// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : RUMSAR.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~RUMSAR~

IF ~RandomNum(10,1)~ THEN BEGIN 0 // from:
  SAY #67187 /* ~When Gromnir Il-Khan arrived with the remnants of his army, he quickly drove out Count Santele and his forces. The count wasn't missed... at least not until Gromnir proved to be worse.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(10,2)~ THEN BEGIN 1 // from:
  SAY #67188 /* ~A few tales have been circulating that Count Santele is amassing a Tethyrian army a day's march away that will soon attack the giant's army... and execute Gromnir once that is complete.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(10,3)~ THEN BEGIN 2 // from:
  SAY #67191 /* ~Most people in Saradush wish that mage, Melissan, who cares for the Bhaalspawn as Elminster watches over Those Who Harp, had brought her charges elsewhere for their safety.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(10,4)~ THEN BEGIN 3 // from:
  SAY #67194 /* ~Gromnir has had his wizards seal off the castle gates magically, and not even the servants have been able to come and go. There are some who claim that there is still a secret entrance inside, however.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(10,5)~ THEN BEGIN 4 // from:
  SAY #67195 /* ~Several sources claim that a section of the old underground jail was sealed off somehow because it is full of monsters. How they got there no one is sure.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(10,6)~ THEN BEGIN 5 // from:
  SAY #67196 /* ~There are many wild tales of vampires being loose in the city, though no one seems to have any details. Who would notice victims going missing in all this chaos?~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(10,7)~ THEN BEGIN 6 // from:
  SAY #67198 /* ~It is said the king and queen of Tethyr have been extremely busy gathering their own army to counter at least two others which have been ravaging the countryside, not including Gromnir's and the giant's forces. Destruction has been widespread.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(10,8)~ THEN BEGIN 7 // from:
  SAY #67200 /* ~Many Bhaalspawn have been put to the torch elsewhere. In Calimport, one warrior god-child was hunted in the streets by the forces of a local sultan. Bounties have been placed on many others as well.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(10,9)~ THEN BEGIN 8 // from:
  SAY #67203 /* ~It is said that the town of Starmantle was half burned to the ground by an unknown army over a month ago, all to get at a Bhaalspawn wizard in his tower. He was beheaded, so the story goes.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(10,10)~ THEN BEGIN 9 // from:
  SAY #67206 /* ~The sewer system of the city has been completely sealed off from entry. Rumor has it that the army outside tried to invade through the underground tunnels.~ */
  IF ~~ THEN EXIT
END
