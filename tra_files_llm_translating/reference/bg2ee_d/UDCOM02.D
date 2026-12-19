// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDCOM02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDCOM02~

IF ~RandomNum(6,1)~ THEN BEGIN 0 // from:
  SAY #52898 /* ~I work for one of the merchant houses here in Ust Natha. Lolth does not favor us as much as the nobles, but we are just as necessary for the drow's prosperity.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(6,2)~ THEN BEGIN 1 // from:
  SAY #52899 /* ~My daughter is about to come of age, but there are no passages to the surface for the Blooding. We intend to buy a surfacer from the merchants and allow her to hunt it in the caverns, I think.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(6,3)~ THEN BEGIN 2 // from:
  SAY #52900 /* ~I have much work to do before the caverns are darked for the eve, <MALEFEMALE>... leave me be.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(6,4)~ THEN BEGIN 3 // from:
  SAY #52901 /* ~My mate recently discovered a valuable vein of adamantite, which has brought much wealth to our merchant house. We are very pleased.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(6,5)~ THEN BEGIN 4 // from:
  SAY #52902 /* ~I was part of a delegation last year to trade with the kuo-toa. Such disgusting creatures. Were it not for their industriousness, I would gladly call on Lolth to kill them all.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(6,6)~ THEN BEGIN 5 // from:
  SAY #52903 /* ~Begone, <MALEFEMALE>. I am sure there are many more things for you to concern yourself with other than myself.~ */
  IF ~~ THEN EXIT
END
