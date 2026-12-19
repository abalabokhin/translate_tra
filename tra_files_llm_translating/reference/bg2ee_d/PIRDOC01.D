// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PIRDOC01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PIRDOC01~

IF ~RandomNum(5,1)~ THEN BEGIN 0 // from:
  SAY #54069 /* ~Hah! If ye're lookin' fer a good time, mate, ye might want to try some o' the locals o'er at the festhall. That Lady Galvena has a good show, aye?~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,2)~ THEN BEGIN 1 // from:
  SAY #54070 /* ~Business is good here in Brynnlaw... lots of ships comin' in to handle, ye know? Them folks in Spellhold don't care about th' town at all, which is fine by us.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,3)~ THEN BEGIN 2 // from:
  SAY #54072 /* ~Watch out fer Desharik an' his mates, if ye haven't run into 'em already. 'Tis a rowdy bunch, especially when they be aled up.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,4)~ THEN BEGIN 3 // from:
  SAY #54073 /* ~Ahhhr, me back is sore... an' with the bloody weather so wet, I've gone an' dropped two crates today already. The crewmaster'll have me arse in a sling if I drops another.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,5)~ THEN BEGIN 4 // from:
  SAY #54075 /* ~I been out here in the Nelanther o'er a decade now. 'Tis a grand place to be, if ye don't care fer laws an' such. Exiles and criminals... that's all which come 'ere now, it seems. Not all bad folks.~ */
  IF ~~ THEN EXIT
END
