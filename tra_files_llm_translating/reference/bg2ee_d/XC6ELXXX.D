// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : XC6ELXXX.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~XC6ELXXX~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #53280 /* ~Lolth be praised.~ [DRFEM102] */
  IF ~~ THEN REPLY #53283 /* ~The destiny of the drow is to conquer all.~ [DRFEM103] */ GOTO 1
  IF ~~ THEN REPLY #53284 /* ~Do not cast your shadow upon me! I've much to accomplish, and none of it involves you.~ [DRFEM104] */ GOTO 1
  IF ~~ THEN REPLY #53285 /* ~~ [DRFEM106] */ GOTO 3
  IF ~~ THEN REPLY #53286 /* ~~ [DRFEM105] */ GOTO 2
  IF ~~ THEN REPLY #53292 /* ~Darkness take you! Enemies!~ [DRFEM107] */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #53293 /* ~Do not question the matron mothers.~ [DRMEN101] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.3
  SAY #53342 /* ~The path to supremacy for a male lies either in the bedchamber or the books of the mages.~ [DRMEN102] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 0.2 0.4 1.0 2.0
  SAY #53343 /* ~To walk apart from House and Queen is to walk into the grave.~ [DRMEN103] */
  IF ~~ THEN REPLY #53345 /* ~At your command!~ [DRMEN104] */ GOTO 4
  IF ~~ THEN REPLY #53346 /* ~The drow rule supreme!~ [DRMEN107] */ GOTO 4
  IF ~~ THEN REPLY #53347 /* ~~ [DRMEN105] */ GOTO 6
  IF ~~ THEN REPLY #53348 /* ~~ [DRMEN106] */ GOTO 4
  IF ~~ THEN REPLY #53358 /* ~Lolth be praised! All victory is her doing!~ [DRPRIS01] */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 3.0 3.1 3.3 5.0 6.0
  SAY #53367 /* ~Watch all about, warily, and the goddess may give you the gift of continued life!~ [DRPRIS02] */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 5 // from: 3.4
  SAY #53376 /* ~If the Queen of the Demonweb Pits calls for your heart, you shall surrender it gladly!~ [DRPRIS03] */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 6 // from: 3.2
  SAY #53379 /* ~All glory for the Dark Mother!~ [DRPRIS04] */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 7 // from: 4.0
  SAY #53382 /* ~None shall escape the wrath of the Dark Mother!~ [DRPRIS07] */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #53383 /* ~~ [DRPRIS05] */
  IF ~~ THEN REPLY #53388 /* ~I hail from a fallen House and am therefore without worth.~ [DRSLV101] */ GOTO 9
  IF ~~ THEN REPLY #53389 /* ~Would that things were different... alas, I have incurred the wrath of the Dark Mother.~ [DRSLV102] */ GOTO 9
  IF ~~ THEN REPLY #53390 /* ~Things... things could be worse. I could have been made into a... a drider.~ [DRSLV103] */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0 8.1 8.2
  SAY #53387 /* ~~ [DRPRIS06] */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #53481 /* ~I... I am here to serve.~ [DRSLV104] */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #53483 /* ~I cannot be controlled!~ [DPJON148] */
  IF ~~ THEN REPLY #53487 /* ~~ [DRSLV105] */ GOTO 12
  IF ~~ THEN REPLY #53488 /* ~~ [DRSLV106] */ GOTO 12
  IF ~~ THEN REPLY #53489 /* ~Understand this as you die, ever pathetic, ever fools! ~ [DPJON149] */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0 11.1 11.2
  SAY #53491 /* ~Elf~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #53512 /* ~Elf~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #53515 /* ~Wh-what has happened to the queen? She has been taken, hasn't she?!~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #53518 /* ~It is... it is the Exile! The Exile has returned!~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #53521 /* ~Monsters! There are monsters everywhere in Suldanessellar!~ */
  IF ~~ THEN REPLY #53539 /* ~Rillifane! Rillifane save us, I beg you!~ */ GOTO 17
  IF ~~ THEN REPLY #53540 /* ~~ */ GOTO 17
  IF ~~ THEN REPLY #53541 /* ~~ */ GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0 16.1 16.2
  SAY #53630 /* ~This is the Exile's doing!~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #53661 /* ~So... so many have died! So many!~ */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #53662 /* ~The Tree of Life! 'Tis the Tree that must be saved, before any of us!~ */
  IF ~~ THEN GOTO 29
END

IF ~~ THEN BEGIN 20 // from: 29.0
  SAY #53663 /* ~Rillifane! Rillifane save us, I beg you!~ */
  IF ~~ THEN REPLY #53664 /* ~~ */ GOTO 21
  IF ~~ THEN REPLY #53665 /* ~~ */ GOTO 21
  IF ~~ THEN REPLY #53666 /* ~We shall never surrender the heartwoods.~ [ELSOL101] */ GOTO 21
  IF ~~ THEN REPLY #53667 /* ~For Queen Ellesime, we shall fight to the death.~ [ELSOL102] */ GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0 20.1 20.2 20.3
  SAY #53668 /* ~The dark ones shall never conquer us.~ [ELSOL103] */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #53669 /* ~The Seldarine watch over us... Victory shall be ours this day.~ [ELSOL104] */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #53670 /* ~~ [ELSOL107] */
  IF ~~ THEN REPLY #53671 /* ~~ [ELSOL106] */ GOTO 24
  IF ~~ THEN REPLY #53672 /* ~~ [ELSOL105] */ GOTO 24
  IF ~~ THEN REPLY #53673 /* ~Through destiny and might, we shall rule supreme!~ [DRSOL101] */ GOTO 24
  IF ~~ THEN REPLY #53674 /* ~At your command!~ [DRSOL102] */ GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.0 23.1 23.2 23.3
  SAY #53675 /* ~Victory for the Spider Queen!~ [DRSOL103] */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #53676 /* ~The best surfacer is a dead surfacer!~ [DRSOL104] */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #53677 /* ~In the name of Lolth, we fight!~ [DRSOL107] */
  IF ~~ THEN GOTO 31
END

IF ~~ THEN BEGIN 27 // from: 31.1 32.0
  SAY #53678 /* ~~ [DRSOL106] */
  IF ~~ THEN REPLY #53679 /* ~~ [DRSOL105] */ GOTO 28
  IF ~~ THEN REPLY #53680 /* ~Hello, me good smilin' friends!~ [FFBART01] */ GOTO 28
  IF ~~ THEN REPLY #53681 /* ~I've a beverage of every flavor available for your perusal at the Five Flagons, yes indeedy, I do!~ [FFBART02] */ GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 27.0 27.1 27.2
  SAY #53682 /* ~There's a theater downstairs if ya like... but don't forget a mug of spiced wine before ya go!~ [FFBART03] */
  IF ~GlobalLT("LensPlot","GLOBAL",8)~ THEN GOTO 30
  IF ~GlobalGT("LensPlot","GLOBAL",7)~ THEN GOTO 71
END

IF ~~ THEN BEGIN 29 // from: 19.0
  SAY #53683 /* ~At the Five Flagons, ticklin' your palate is our pleasure!~ [FFBART04] */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 30 // from: 28.0
  SAY #53684 /* ~~ [FFBART06] */
  IF ~~ THEN REPLY #53687 /* ~I am quite through with you for the moment.~ [ISAEAX01] */ GOTO 70
  IF ~~ THEN REPLY #53688 /* ~For the honor of my name!~ [ISAEAX03] */ GOTO 70
  IF ~~ THEN REPLY #53692 /* ~~ [ISAEAX04] */ GOTO 70
END

IF ~~ THEN BEGIN 31 // from: 26.0
  SAY #53685 /* ~~ [FFBART05] */
  IF ~GlobalLT("LensPlot","GLOBAL",8)~ THEN GOTO 32
  IF ~GlobalGT("LensPlot","GLOBAL",7)~ THEN GOTO 27
END

IF ~~ THEN BEGIN 32 // from: 31.0
  SAY #53686 /* ~Isaea Roenall~ */
  IF ~~ THEN GOTO 27
END

IF ~~ THEN BEGIN 33 // from:
  SAY #53693 /* ~~ [ISAEAX05] */
  IF ~~ THEN GOTO 37
END

IF ~~ THEN BEGIN 34 // from:
  SAY #53694 /* ~~ */
  IF ~~ THEN GOTO 36
END

IF ~~ THEN BEGIN 35 // from:
  SAY #53695 /* ~~ */
  IF ~~ THEN GOTO 36
END

IF ~~ THEN BEGIN 36 // from: 34.0 35.0 37.0 76.6 77.6 78.6 79.6 80.6 81.6 82.6
  SAY #53699 /* ~~ */
  IF ~~ THEN GOTO 38
END

IF ~~ THEN BEGIN 37 // from: 33.0
  SAY #53700 /* ~~ */
  IF ~~ THEN GOTO 36
END

IF ~~ THEN BEGIN 38 // from: 36.0 71.0
  SAY #53701 /* ~~ */
  IF ~~ THEN GOTO 39
END

IF ~~ THEN BEGIN 39 // from: 38.0
  SAY #53702 /* ~~ */
  IF ~~ THEN REPLY #53704 /* ~~ */ GOTO 41
  IF ~~ THEN REPLY #53705 /* ~~ */ GOTO 41
  IF ~~ THEN REPLY #53706 /* ~~ */ GOTO 40
  IF ~GlobalLT("LensPlot","GLOBAL",8)~ THEN REPLY #53708 /* ~~ */ GOTO 40
END

IF ~~ THEN BEGIN 40 // from: 39.2 39.3 41.0
  SAY #53707 /* ~~ */
  IF ~~ THEN GOTO 59
END

IF ~~ THEN BEGIN 41 // from: 39.0 39.1
  SAY #53709 /* ~~ */
  IF ~~ THEN GOTO 40
END

IF ~~ THEN BEGIN 42 // from: 60.0
  SAY #53711 /* ~I greet you.~ [MARIAX01] */
  IF ~OR(4)
Dead("Viconia")
!InParty("Viconia")
!See("Viconia")
StateCheck("Viconia",STATE_SLEEPING)~ THEN EXIT
  IF ~!Dead("VICONIA")
InParty("Viconia")
See("Viconia")
!StateCheck("Viconia",STATE_SLEEPING)~ THEN GOTO 43
END

IF ~~ THEN BEGIN 43 // from: 42.1
  SAY #53712 /* ~Do not do this, I beg of you!~ [MARIAX03] */
  IF ~~ THEN EXTERN ~VICONIJ~ 177
END

IF ~~ THEN BEGIN 44 // from:
  SAY #53714 /* ~~ [MARIAX05] */
  IF ~~ THEN REPLY #53715 /* ~~ */ EXTERN ~VICONIJ~ 178
  IF ~~ THEN REPLY #53716 /* ~~ */ GOTO 45
END

IF ~~ THEN BEGIN 45 // from: 44.1
  SAY #53718 /* ~~ */
  IF ~~ THEN EXTERN ~VICONIJ~ 179
END

IF ~~ THEN BEGIN 46 // from:
  SAY #53720 /* ~~ */
  IF ~~ THEN EXTERN ~VICONIJ~ 180
END

IF ~~ THEN BEGIN 47 // from:
  SAY #53722 /* ~~ */
  IF ~~ THEN EXTERN ~VICONIJ~ 181
END

IF ~~ THEN BEGIN 48 // from:
  SAY #53724 /* ~~ */
  IF ~~ THEN GOTO 49
END

IF ~~ THEN BEGIN 49 // from: 48.0
  SAY #53725 /* ~~ */
  IF ~~ THEN EXIT
END

IF ~Global("ElvenCityTree","GLOBAL",0)~ THEN BEGIN 50 // from:
  SAY #53726 /* ~~ */
  IF ~GlobalGT("PlayerNeedsPanes","GLOBAL",0)
!PartyHasItem("c6lantho")
!NumItemsParty("c6lens",3)~ THEN GOTO 51
  IF ~GlobalGT("PlayerNeedsPanes","GLOBAL",0)
PartyHasItem("c6lantho")
!NumItemsParty("c6lens",3)~ THEN GOTO 54
  IF ~GlobalGT("PlayerNeedsPanes","GLOBAL",0)
!PartyHasItem("c6lantho")
NumItemsParty("c6lens",3)~ THEN GOTO 55
  IF ~GlobalGT("PlayerNeedsPanes","GLOBAL",0)
PartyHasItem("c6lantho")
NumItemsParty("c6lens",3)~ THEN GOTO 57
  IF ~Global("PlayerNeedsPanes","GLOBAL",0)
PartyHasItem("c6lantho")
~ THEN GOTO 85
  IF ~Global("PlayerNeedsPanes","GLOBAL",0)
!PartyHasItem("c6lantho")
~ THEN GOTO 83
END

IF ~~ THEN BEGIN 51 // from: 50.0
  SAY #53727 /* ~The will of Talos is all-important. Heed... or die.~ [YARRYL01] */
  IF ~~ THEN GOTO 52
END

IF ~~ THEN BEGIN 52 // from: 51.0
  SAY #53728 /* ~The Stormlord take ye!~ [YARRYL03] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 53 // from:
  SAY #53729 /* ~~ [YARRYL04] */
  IF ~~ THEN GOTO 54
END

IF ~~ THEN BEGIN 54 // from: 50.1 53.0
  SAY #53730 /* ~~ [YARRYL05] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 55 // from: 50.2
  SAY #53731 /* ~~ */
  IF ~~ THEN GOTO 56
END

IF ~~ THEN BEGIN 56 // from: 55.0
  SAY #53732 /* ~~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 57 // from: 50.3
  SAY #53733 /* ~~ */
  IF ~~ THEN DO ~TakePartyItem("c6lantho")
TakePartyItem("c6lens")
TakePartyItem("c6lens")
TakePartyItem("c6lens")~ GOTO 58
END

IF ~~ THEN BEGIN 58 // from: 57.0 85.0
  SAY #53734 /* ~~ */
  IF ~~ THEN GOTO 61
END

IF ~~ THEN BEGIN 59 // from: 40.0
  SAY #53735 /* ~~ */
  IF ~~ THEN DO ~GiveItemCreate("miscAU",Player1,3,0,0)~ GOTO 60
END

IF ~~ THEN BEGIN 60 // from: 59.0
  SAY #53736 /* ~~ */
  IF ~~ THEN GOTO 42
END

IF ~~ THEN BEGIN 61 // from: 58.0
  SAY #53737 /* ~~ */
  IF ~~ THEN GOTO 62
END

IF ~~ THEN BEGIN 62 // from: 61.0
  SAY #53738 /* ~~ */
  IF ~~ THEN REPLY #53739 /* ~~ */ GOTO 63
  IF ~~ THEN REPLY #53740 /* ~~ */ GOTO 63
  IF ~~ THEN REPLY #53741 /* ~~ */ GOTO 63
END

IF ~~ THEN BEGIN 63 // from: 62.0 62.1 62.2
  SAY #53743 /* ~~ */
  IF ~~ THEN DO ~SetGlobal("ElvenCityTree","GLOBAL",1)
StartCutSceneMode()
StartCutScene("cut50a")~ EXIT
END

IF ~Global("ElvenCityTree","GLOBAL",1)~ THEN BEGIN 64 // from:
  SAY #53744 /* ~The Morninglord welcomes you to his sight.~ [SAINXX01] */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 65 // from:
  SAY #53746 /* ~The dawn rejects you! Die in darkness!~ [SAINXX03] */
  IF ~!Race(Player1,ELF)
~ THEN GOTO 69
  IF ~Race(Player1,ELF)
~ THEN GOTO 67
END

IF ~~ THEN BEGIN 66 // from: 67.0 69.0
  SAY #53747 /* ~~ [SAINXX04] */
  IF ~OR(4)
Dead("Viconia")
!InParty("Viconia")
!See("Viconia")
StateCheck("Viconia",STATE_SLEEPING)~ THEN EXIT
  IF ~!Dead("Viconia")
InParty("Viconia")
See("Viconia")
!StateCheck("Viconia",STATE_SLEEPING)~ THEN GOTO 68
END

IF ~~ THEN BEGIN 67 // from: 65.1
  SAY #53748 /* ~~ [SAINXX05] */
  IF ~~ THEN GOTO 66
END

IF ~~ THEN BEGIN 68 // from: 66.1
  SAY #53749 /* ~~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 69 // from: 65.0
  SAY #54306 /* ~~ */
  IF ~~ THEN GOTO 66
END

IF ~~ THEN BEGIN 70 // from: 30.0 30.1 30.2
  SAY #54852 /* ~~ */
  IF ~GlobalLT("LensPlot","GLOBAL",5)~ THEN GOTO 72
  IF ~Global("LensPlot","GLOBAL",5)~ THEN GOTO 73
  IF ~Global("LensPlot","GLOBAL",6)~ THEN GOTO 74
END

IF ~~ THEN BEGIN 71 // from: 28.1
  SAY #54856 /* ~~ */
  IF ~~ THEN GOTO 38
END

IF ~~ THEN BEGIN 72 // from: 70.0
  SAY #54971 /* ~~ */
  IF ~~ THEN DO ~SetGlobal("PlayerNeedsPanes","GLOBAL",3)
SetGlobal("PlayerToldOfPlot","GLOBAL",0)
~ GOTO 75
END

IF ~~ THEN BEGIN 73 // from: 70.1
  SAY #54972 /* ~~ */
  IF ~~ THEN DO ~SetGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerNeedsPanes","GLOBAL",2)~ GOTO 75
END

IF ~~ THEN BEGIN 74 // from: 70.2
  SAY #54973 /* ~~ */
  IF ~~ THEN DO ~SetGlobal("PlayerToldOfPlot","GLOBAL",2)
SetGlobal("PlayerNeedsPanes","GLOBAL",1)~ GOTO 75
END

IF ~~ THEN BEGIN 75 // from: 72.0 73.0 74.0
  SAY #55050 /* ~~ */
  IF ~!Dead("TROLLENS")~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfTrollMound","GLOBAL",1)~ GOTO 76
  IF ~!Dead("UnseeingEye")~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfUnseeingEye","GLOBAL",1)~ GOTO 77
  IF ~!Dead("TORGAL")~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfTorgal","GLOBAL",1)~ GOTO 78
  IF ~!Dead("SAMIA")~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfSamia","GLOBAL",1)~ GOTO 79
  IF ~!Dead("MAEVAR")~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfMaeVar","GLOBAL",1)~ GOTO 80
  IF ~OR(2)
!Dead("mekrath")
!Global("MekrathLeft","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfMekrath","GLOBAL",1)~ GOTO 81
  IF ~!Dead("SHADEL")~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfShadelord","GLOBAL",1)~ GOTO 82
END

IF ~~ THEN BEGIN 76 // from: 75.0 77.0 78.0 79.0 80.0 81.0 82.0
  SAY #55057 /* ~~ */
  IF ~!Dead("UnseeingEye")
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfUnseeingEye","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfUnseeingEye","GLOBAL",1)~ GOTO 77
  IF ~!Dead("TORGAL")
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfTorgal","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfTorgal","GLOBAL",1)~ GOTO 78
  IF ~!Dead("SAMIA")
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfSamia","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfSamia","GLOBAL",1)~ GOTO 79
  IF ~!Dead("MAEVAR")
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfMaeVar","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfMaeVar","GLOBAL",1)~ GOTO 80
  IF ~OR(2)
!Dead("mekrath")
!Global("MekrathLeft","GLOBAL",1)
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfMekrath","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfMekrath","GLOBAL",1)~ GOTO 81
  IF ~!Dead("SHADEL")
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfShadelord","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfShadelord","GLOBAL",1)~ GOTO 82
  IF ~GlobalGT("PlayerToldOfPlot","GLOBAL",2)~ THEN GOTO 36
END

IF ~~ THEN BEGIN 77 // from: 75.1 76.0 78.1 79.1 80.1 81.1 82.1
  SAY #55058 /* ~~ */
  IF ~!Dead("TROLLENS")
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfTrollMound","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfTrollMound","GLOBAL",1)~ GOTO 76
  IF ~!Dead("TORGAL")
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfTorgal","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfTorgal","GLOBAL",1)~ GOTO 78
  IF ~!Dead("SAMIA")
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfSamia","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfSamia","GLOBAL",1)~ GOTO 79
  IF ~!Dead("MAEVAR")
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfMaeVar","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfMaeVar","GLOBAL",1)~ GOTO 80
  IF ~OR(2)
!Dead("mekrath")
!Global("MekrathLeft","GLOBAL",1)
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfMekrath","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfMekrath","GLOBAL",1)~ GOTO 81
  IF ~!Dead("SHADEL")
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfShadelord","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfShadelord","GLOBAL",1)~ GOTO 82
  IF ~GlobalGT("PlayerToldOfPlot","GLOBAL",2)~ THEN GOTO 36
END

IF ~~ THEN BEGIN 78 // from: 75.2 76.1 77.1 79.2 80.2 81.2 82.2
  SAY #55059 /* ~~ */
  IF ~!Dead("TROLLENS")
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfTrollMound","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfTrollMound","GLOBAL",1)~ GOTO 76
  IF ~!Dead("UnseeingEye")
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfUnseeingEye","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfUnseeingEye","GLOBAL",1)~ GOTO 77
  IF ~!Dead("SAMIA")
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfSamia","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfSamia","GLOBAL",1)~ GOTO 79
  IF ~!Dead("MAEVAR")
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfMaeVar","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfMaeVar","GLOBAL",1)~ GOTO 80
  IF ~OR(2)
!Dead("mekrath")
!Global("MekrathLeft","GLOBAL",1)
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfMekrath","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfMekrath","GLOBAL",1)~ GOTO 81
  IF ~!Dead("SHADEL")
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfShadelord","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfShadelord","GLOBAL",1)~ GOTO 82
  IF ~GlobalGT("PlayerToldOfPlot","GLOBAL",2)~ THEN GOTO 36
END

IF ~~ THEN BEGIN 79 // from: 75.3 76.2 77.2 78.2 80.3 81.3 82.3
  SAY #55060 /* ~"In the lair of a crimson wyrm, but not a trinket in the hoard; a liar points the way to treasure, though she knows not the one she holds." I am sorry, but my sages could not speak clearer than this.~ */
  IF ~!Dead("TROLLENS")
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfTrollMound","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfTrollMound","GLOBAL",1)~ GOTO 76
  IF ~!Dead("UnseeingEye")
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfUnseeingEye","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfUnseeingEye","GLOBAL",1)~ GOTO 77
  IF ~!Dead("TORGAL")
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfTorgal","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfTorgal","GLOBAL",1)~ GOTO 78
  IF ~!Dead("MAEVAR")
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfMaeVar","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfMaeVar","GLOBAL",1)~ GOTO 80
  IF ~OR(2)
!Dead("mekrath")
!Global("MekrathLeft","GLOBAL",1)
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfMekrath","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfMekrath","GLOBAL",1)~ GOTO 81
  IF ~!Dead("SHADEL")
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfShadelord","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfShadelord","GLOBAL",1)~ GOTO 82
  IF ~GlobalGT("PlayerToldOfPlot","GLOBAL",2)~ THEN GOTO 36
END

IF ~~ THEN BEGIN 80 // from: 75.4 76.3 77.3 78.3 79.3 81.4 82.4
  SAY #55061 /* ~"A traitor among the thieves, he seeks the height of leadership within a guild anew, not knowing the prize he holds." I'm sorry this is unclear, but I think sages make a habit of being confusing on purpose.~ */
  IF ~!Dead("TROLLENS")
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfTrollMound","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfTrollMound","GLOBAL",1)~ GOTO 76
  IF ~!Dead("UnseeingEye")
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfUnseeingEye","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfUnseeingEye","GLOBAL",1)~ GOTO 77
  IF ~!Dead("TORGAL")
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfTorgal","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfTorgal","GLOBAL",1)~ GOTO 78
  IF ~!Dead("SAMIA")
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfSamia","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfSamia","GLOBAL",1)~ GOTO 79
  IF ~OR(2)
!Dead("mekrath")
!Global("MekrathLeft","GLOBAL",1)
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfMekrath","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfMekrath","GLOBAL",1)~ GOTO 81
  IF ~!Dead("SHADEL")
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfShadelord","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfShadelord","GLOBAL",1)~ GOTO 82
  IF ~GlobalGT("PlayerToldOfPlot","GLOBAL",2)~ THEN GOTO 36
END

IF ~~ THEN BEGIN 81 // from: 75.5 76.4 77.4 78.4 79.4 80.4 82.5
  SAY #55062 /* ~"Jailor of the tiefling, he knows not what he has. On the path of minstrels and troubadours lies a prize within the altar." I hope this has meaning for you, <CHARNAME>. ~ */
  IF ~!Dead("TROLLENS")
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfTrollMound","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfTrollMound","GLOBAL",1)~ GOTO 76
  IF ~!Dead("UnseeingEye")
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfUnseeingEye","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfUnseeingEye","GLOBAL",1)~ GOTO 77
  IF ~!Dead("TORGAL")
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfTorgal","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfTorgal","GLOBAL",1)
~ GOTO 78
  IF ~!Dead("SAMIA")
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfSamia","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfSamia","GLOBAL",1)~ GOTO 79
  IF ~!Dead("MAEVAR")
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfMaeVar","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfMaeVar","GLOBAL",1)~ GOTO 80
  IF ~!Dead("SHADEL")
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfShadelord","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfShadelord","GLOBAL",1)~ GOTO 82
  IF ~GlobalGT("PlayerToldOfPlot","GLOBAL",2)~ THEN GOTO 36
END

IF ~~ THEN BEGIN 82 // from: 75.6 76.5 77.5 78.5 79.5 80.5 81.5
  SAY #55063 /* ~"In the hand of a beast of shadow amidst the ruins of light near witches and hills. The pane is a curiosity, but he knows its power not." My sages could be no more specific than this.~ */
  IF ~!Dead("TROLLENS")
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfTrollMound","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfTrollMound","GLOBAL",1)~ GOTO 76
  IF ~!Dead("UnseeingEye")
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfUnseeingEye","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfUnseeingEye","GLOBAL",1)~ GOTO 77
  IF ~!Dead("TORGAL")
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfTorgal","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfTorgal","GLOBAL",1)~ GOTO 78
  IF ~!Dead("SAMIA")
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfSamia","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfSamia","GLOBAL",1)~ GOTO 79
  IF ~!Dead("MAEVAR")
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfMaeVar","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfMaeVar","GLOBAL",1)~ GOTO 80
  IF ~OR(2)
!Dead("mekrath")
!Global("MekrathLeft","GLOBAL",1)
GlobalLT("PlayerToldOfPlot","GLOBAL",3)
!Global("PlayerToldOfMekrath","GLOBAL",1)~ THEN DO ~IncrementGlobal("PlayerToldOfPlot","GLOBAL",1)
SetGlobal("PlayerToldOfMekrath","GLOBAL",1)~ GOTO 81
  IF ~GlobalGT("PlayerToldOfPlot","GLOBAL",2)~ THEN GOTO 36
END

IF ~~ THEN BEGIN 83 // from: 50.5
  SAY #55064 /* ~My sages detected no artifact when you arrived. You have not secured the Lanthorn yet? Remember, I suggested getting help if you fear confronting Bodhi on your own.~ */
  IF ~~ THEN GOTO 84
END

IF ~~ THEN BEGIN 84 // from: 83.0
  SAY #55123 /* ~Return to Athkatla and recover the Lanthorn. It is our only chance to find and defeat Irenicus.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 85 // from: 50.4
  SAY #55126 /* ~You have the Lanthorn! It is in the hands of the murderous Bodhi no longer! I feel the tide of this crisis is certainly changing.~ */
  IF ~~ THEN GOTO 58
END
