// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BDPRST01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BDPRST01~

IF ~Global("BardPlot1","GLOBAL",13)~ THEN BEGIN 0 // from:
  SAY #41418 /* ~All an' well hails to ye. May de Bright Lady shine upon our meeting today.~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 96
END

IF ~~ THEN BEGIN 1 // from:
  SAY #41420 /* ~You be dealin' with bad magic, I see. Bad magic come callin' upon this place... you be crossin' de oldest one, aye? Like de other fools, putting on mummeries to cross 'im?~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 97
END

IF ~~ THEN BEGIN 2 // from:
  SAY #41422 /* ~Shvanana can stave off de oldest one's anger for a while, to save you mummers, but dusts is costly, an' so is Shvanana's time. 1,000 golders, an' I do it.~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 98
END

IF ~~ THEN BEGIN 3 // from:
  SAY #41424 /* ~Shvanana's time, it be limited as well as valuable... you be making up your minds now, yes?~ */
  IF ~PartyGoldGT(999)~ THEN REPLY #41425 /* ~Very well... I'll pay you the 1,000 gold if you'll do this.~ */ DO ~IncrementGlobal("playquality","GLOBAL",1)
AddexperienceParty(11500)
TakePartyGold(1000)~ GOTO 4
  IF ~PartyGoldGT(499)
CheckStatLT(Player1,17,CHR)~ THEN REPLY #41426 /* ~I'll pay you 500 gold, Shvanana... no more.~ */ GOTO 5
  IF ~PartyGoldGT(499)
CheckStatGT(Player1,16,CHR)~ THEN REPLY #41427 /* ~I'll pay you 500 gold, Shvanana... no more.~ */ DO ~AddexperienceParty(11500)
TakePartyGold(500)~ GOTO 6
  IF ~OR(3)
InParty("Viconia")
InParty("Aerie")
InParty("Anomen")~ THEN REPLY #41428 /* ~I have a companion in my party who is a cleric as well. They can rid the play of this curse just as easily as you can.~ */ GOTO 8
  IF ~~ THEN REPLY #41429 /* ~I'll not deal with a charlatan... this curse is only in your mind, Higgold. Send the priestess away and tell the actors to ignore their fears and get on with the show!~ */ DO ~IncrementGlobal("playquality","GLOBAL",-2)~ GOTO 9
  IF ~PartyGoldLT(500)
CheckStatLT(Player1,18,CHR)~ THEN REPLY #41463 /* ~I cannot afford to pay this priestess, Higgold. Best you send her on her way and tell the actors that they must face their fears as best they can.~ */ DO ~IncrementGlobal("playquality","GLOBAL",-2)~ GOTO 9
  IF ~PartyGoldLT(500)
CheckStatGT(Player1,17,CHR)~ THEN REPLY #41464 /* ~I cannot afford to pay this priestess, Higgold. Best you send her on her way and tell the actors that they must face their fears as best they can.~ */ DO ~IncrementGlobal("playquality","GLOBAL",1)
AddexperienceParty(11500)~ GOTO 12
END

IF ~~ THEN BEGIN 4 // from: 3.0 5.0 8.0
  SAY #41430 /* ~Then I will be doing it, an' you mummers will be protected. Shvanana must go now and collect de dusts that be needed. Shvanana will return soon, and you will see.~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 99
END

IF ~~ THEN BEGIN 5 // from: 3.1 8.1
  SAY #41436 /* ~Does ye be seein' a merchant here before ye, patron-of-mummers? Shvanana is not one to bargain. I says that this is what the rituals cost, and this is what they cost.~ */
  IF ~PartyGoldGT(999)~ THEN REPLY #41437 /* ~Then I suppose I will have to pay you the 1,000 gold.~ */ DO ~IncrementGlobal("playquality","GLOBAL",1)
TakePartyGold(1000)~ GOTO 4
  IF ~OR(3)
InParty("Viconia")
InParty("Aerie")
InParty("Anomen")~ THEN REPLY #41439 /* ~Well, I don't need you, really. I have a companion who is a cleric, and who can dispel the curse as easily as you.~ */ GOTO 8
  IF ~~ THEN REPLY #41444 /* ~I'll not deal with a charlatan, then... this curse is only in your mind, Higgold. Send the priestess away and tell the actors to ignore their fears and get on with the show!~ */ DO ~IncrementGlobal("playquality","GLOBAL",-2)~ GOTO 9
END

IF ~~ THEN BEGIN 6 // from: 3.2 8.2
  SAY #41446 /* ~Hmm-mmmh. All right, then. Shvanana will be doing as you ask, but only because Shvanana thinks you have great need. Ye mummers should not cross de oldest one if ye does not be needin' to.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #41447 /* ~Shvanana must be going now, to collect de dusts and prepare. But Shvanana will be comin' back soon, not to be worryin'.~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 99
END

IF ~~ THEN BEGIN 8 // from: 3.3 5.1
  SAY #41448 /* ~They can be tryin', if it be makin' ye feel better. But I am sure they not be Turmish, aye? And they be knowin' nothing of the oldest one? Well, then. They can certainly be tryin'.~ */
  IF ~PartyGoldGT(999)~ THEN REPLY #41449 /* ~Fine, I get your point. Here is 1,000 gold, then.~ */ DO ~IncrementGlobal("playquality","GLOBAL",1)
TakePartyGold(1000)~ GOTO 4
  IF ~PartyGoldGT(499)
CheckStatLT(Player1,17,CHR)~ THEN REPLY #41450 /* ~I'll offer you 500 gold to do this, then... no more.~ */ GOTO 5
  IF ~PartyGoldGT(499)
CheckStatGT(Player1,16,CHR)~ THEN REPLY #41451 /* ~I'll offer you 500 gold to do this, then... no more.~ */ DO ~AddexperienceParty(11500)
TakePartyGold(500)~ GOTO 6
  IF ~~ THEN REPLY #41452 /* ~And they will try... and I trust them a lot more than I do a priestess from some strange Turmish cult. Off you go.~ */ DO ~IncrementGlobal("playquality","GLOBAL",-1)~ GOTO 11
  IF ~~ THEN REPLY #41453 /* ~I'll not deal with a charlatan... this curse is only in your mind, Higgold. Send the priestess away and tell the actors to ignore their fears and get on with the show!~ */ DO ~IncrementGlobal("playquality","GLOBAL",-2)~ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 3.4 3.5 5.2 8.4
  SAY #41454 /* ~As ye wish. Shvanana did not be comin' here on her own. Shvanana was asked, she was. And she can just as easily be leavin'.~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 100
END

IF ~~ THEN BEGIN 10 // from:
  SAY #41456 /* ~I do not be thinkin' so, boyee. Yer patron-of-mummers has said <PRO_HISHER> word, an' so it be. Shvanana does be wishin' you well.~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 101
END

IF ~~ THEN BEGIN 11 // from: 8.3
  SAY #41458 /* ~If that be your wish. Your cleric can be tryin' to match th' power of de oldest one, Shvanana is sure. Shvanana was asked to come; she did not be comin' here on her own.~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 102
END

IF ~~ THEN BEGIN 12 // from: 3.6
  SAY #41465 /* ~*sigh* You be lookin' like a good sort. Perhaps Shvanana will make an exception this one time. Shvanana will go now and collect de dusts she be needin'... but she be back soon.~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 99
END
