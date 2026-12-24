// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDBARREL.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDBARREL~

IF ~  Global("BDBARRE3","LOCALS",1)
~ THEN BEGIN 0 // from:
  SAY #45480 /* ~Эти пыльные дубовые бочки испускают резкий, пряный запах.~ */
  IF ~  Global("BD_TAKE_BARREL","BD0116",0)
Global("bd_irina_50_gold","GLOBAL",1)
~ THEN REPLY #46448 /* ~Похоже это подходящее вино. Я забираю его.~ */ DO ~SetGlobal("bd_disable_gold_rep_lose","BD0116",1)
SetGlobal("BD_BARREL_GOLD","BD0116",1)
SetGlobal("BD_TAKE_BARREL","BD0116",1)
GiveItemCreate("bdmisc12",Player1,0,0,0)
DestroySelf()
~ EXIT
  IF ~  Global("BD_TAKE_BARREL","BD0116",0)
Global("bd_irina_50_gold","GLOBAL",0)
~ THEN REPLY #46448 /* ~Похоже это подходящее вино. Я забираю его.~ */ DO ~SetGlobal("BD_TAKE_BARREL","BD0116",1)
GiveItemCreate("bdmisc12",Player1,0,0,0)
DestroySelf()
~ EXIT
  IF ~  Global("BD_TAKE_BARREL","BD0116",1)
~ THEN REPLY #46448 /* ~Похоже это подходящее вино. Я забираю его.~ */ DO ~GiveItemCreate("bdmisc12",Player1,0,0,0)
DestroySelf()
~ EXIT
  IF ~  Global("BD_BARREL_GOLD","BD0116",0)
Global("bd_irina_50_gold","GLOBAL",1)
PartyGoldGT(49)
~ THEN REPLY #46449 /* ~Я беру это вино и оплачу за него. 50 золотых должно быть достаточно.~ */ DO ~DialogueInterrupt(FALSE)
ActionOverride("Gold3",CreateItem("misc07",50,0,0))
SmallWait(3)
GiveItemCreate("bdmisc12",Player1,0,0,0)
TakePartyGold(50)
SetGlobal("BD_BARREL_GOLD","BD0116",1)
SetGlobal("Gold3","GLOBAL",1)
DestroySelf()
~ EXIT
  IF ~  Global("BD_BARREL_GOLD","BD0116",0)
Global("bd_irina_50_gold","GLOBAL",0)
PartyGoldGT(49)
~ THEN REPLY #46449 /* ~Я беру это вино и оплачу за него. 50 золотых должно быть достаточно.~ */ DO ~DialogueInterrupt(FALSE)
ActionOverride("Gold3",CreateItem("misc07",50,0,0))
SmallWait(3)
GiveItemCreate("bdmisc12",Player1,0,0,0)
TakePartyGold(50)
SetGlobal("BD_BARREL_GOLD","BD0116",1)
SetGlobal("Gold3","GLOBAL",1)
DestroySelf()
~ EXIT
  IF ~  Global("BD_BARREL_GOLD","BD0116",1)
PartyGoldGT(49)
~ THEN REPLY #46449 /* ~Я беру это вино и оплачу за него. 50 золотых должно быть достаточно.~ */ DO ~DialogueInterrupt(FALSE)
ActionOverride("Gold3",CreateItem("misc07",50,0,0))
SmallWait(3)
GiveItemCreate("bdmisc12",Player1,0,0,0)
TakePartyGold(50)
SetGlobal("Gold3","GLOBAL",1)
DestroySelf()
~ EXIT
  IF ~~ THEN REPLY #46450 /* ~Это не похоже на правильное вино.~ */ EXIT
END

IF ~  Global("BDBARRE2","LOCALS",1)
~ THEN BEGIN 1 // from:
  SAY #45478 /* ~Вино в этих дубовых бочках имеет глубокий фиолетовый оттенок.~ */
  IF ~  Global("BD_TAKE_BARREL","BD0116",0)
Global("bd_irina_50_gold","GLOBAL",1)
~ THEN REPLY #46448 /* ~Похоже это подходящее вино. Я забираю его.~ */ DO ~SetGlobal("bd_disable_gold_rep_lose","BD0116",1)
SetGlobal("BD_BARREL_GOLD","BD0116",1)
SetGlobal("BD_TAKE_BARREL","BD0116",1)
GiveItemCreate("bdmisc11",Player1,0,0,0)
DestroySelf()
~ EXIT
  IF ~  Global("BD_TAKE_BARREL","BD0116",0)
Global("bd_irina_50_gold","GLOBAL",0)
~ THEN REPLY #46448 /* ~Похоже это подходящее вино. Я забираю его.~ */ DO ~SetGlobal("BD_TAKE_BARREL","BD0116",1)
GiveItemCreate("bdmisc11",Player1,0,0,0)
DestroySelf()
~ EXIT
  IF ~  Global("BD_TAKE_BARREL","BD0116",1)
~ THEN REPLY #46448 /* ~Похоже это подходящее вино. Я забираю его.~ */ DO ~GiveItemCreate("bdmisc11",Player1,0,0,0)
DestroySelf()
~ EXIT
  IF ~  Global("BD_BARREL_GOLD","BD0116",0)
Global("bd_irina_50_gold","GLOBAL",1)
PartyGoldGT(49)
~ THEN REPLY #46449 /* ~Я беру это вино и оплачу за него. 50 золотых должно быть достаточно.~ */ DO ~DialogueInterrupt(FALSE)
ActionOverride("Gold2",CreateItem("misc07",50,0,0))
SmallWait(3)
GiveItemCreate("bdmisc11",Player1,0,0,0)
TakePartyGold(50)
SetGlobal("BD_BARREL_GOLD","BD0116",1)
SetGlobal("Gold2","GLOBAL",1)
DestroySelf()
~ EXIT
  IF ~  Global("BD_BARREL_GOLD","BD0116",0)
Global("bd_irina_50_gold","GLOBAL",0)
PartyGoldGT(49)
~ THEN REPLY #46449 /* ~Я беру это вино и оплачу за него. 50 золотых должно быть достаточно.~ */ DO ~DialogueInterrupt(FALSE)
ActionOverride("Gold2",CreateItem("misc07",50,0,0))
SmallWait(3)
GiveItemCreate("bdmisc11",Player1,0,0,0)
TakePartyGold(50)
SetGlobal("BD_BARREL_GOLD","BD0116",1)
SetGlobal("Gold2","GLOBAL",1)
DestroySelf()
~ EXIT
  IF ~  Global("BD_BARREL_GOLD","BD0116",1)
PartyGoldGT(49)
~ THEN REPLY #46449 /* ~Я беру это вино и оплачу за него. 50 золотых должно быть достаточно.~ */ DO ~DialogueInterrupt(FALSE)
ActionOverride("Gold2",CreateItem("misc07",50,0,0))
SmallWait(3)
GiveItemCreate("bdmisc11",Player1,0,0,0)
TakePartyGold(50)
SetGlobal("Gold2","GLOBAL",1)
DestroySelf()
~ EXIT
  IF ~~ THEN REPLY #46450 /* ~Это не похоже на правильное вино.~ */ EXIT
END

IF ~  Global("BDBARRE1","LOCALS",1)
~ THEN BEGIN 2 // from:
  SAY #45479 /* ~Эти пыльные дубовые бочки испускают сильный аромат винограда.~ */
  IF ~  Global("BD_TAKE_BARREL","BD0116",0)
Global("bd_irina_50_gold","GLOBAL",1)
~ THEN REPLY #46448 /* ~Похоже это подходящее вино. Я забираю его.~ */ DO ~SetGlobal("bd_disable_gold_rep_lose","BD0116",1)
SetGlobal("BD_BARREL_GOLD","BD0116",1)
SetGlobal("BD_TAKE_BARREL","BD0116",1)
GiveItemCreate("bdmisc11",Player1,0,0,0)
DestroySelf()
~ EXIT
  IF ~  Global("BD_TAKE_BARREL","BD0116",0)
Global("bd_irina_50_gold","GLOBAL",0)
~ THEN REPLY #46448 /* ~Похоже это подходящее вино. Я забираю его.~ */ DO ~SetGlobal("BD_TAKE_BARREL","BD0116",1)
GiveItemCreate("bdmisc11",Player1,0,0,0)
DestroySelf()
~ EXIT
  IF ~  Global("BD_TAKE_BARREL","BD0116",1)
~ THEN REPLY #46448 /* ~Похоже это подходящее вино. Я забираю его.~ */ DO ~GiveItemCreate("bdmisc11",Player1,0,0,0)
DestroySelf()
~ EXIT
  IF ~  Global("BD_BARREL_GOLD","BD0116",0)
Global("bd_irina_50_gold","GLOBAL",1)
PartyGoldGT(49)
~ THEN REPLY #46449 /* ~Я беру это вино и оплачу за него. 50 золотых должно быть достаточно.~ */ DO ~DialogueInterrupt(FALSE)
ActionOverride("Gold1",CreateItem("misc07",50,0,0))
SmallWait(3)
GiveItemCreate("bdmisc11",Player1,0,0,0)
TakePartyGold(50)
SetGlobal("BD_BARREL_GOLD","BD0116",1)
SetGlobal("Gold1","GLOBAL",1)
DestroySelf()
~ EXIT
  IF ~  Global("BD_BARREL_GOLD","BD0116",0)
Global("bd_irina_50_gold","GLOBAL",0)
PartyGoldGT(49)
~ THEN REPLY #46449 /* ~Я беру это вино и оплачу за него. 50 золотых должно быть достаточно.~ */ DO ~DialogueInterrupt(FALSE)
ActionOverride("Gold1",CreateItem("misc07",50,0,0))
SmallWait(3)
GiveItemCreate("bdmisc11",Player1,0,0,0)
TakePartyGold(50)
SetGlobal("BD_BARREL_GOLD","BD0116",1)
SetGlobal("Gold1","GLOBAL",1)
DestroySelf()
~ EXIT
  IF ~  Global("BD_BARREL_GOLD","BD0116",1)
PartyGoldGT(49)
~ THEN REPLY #46449 /* ~Я беру это вино и оплачу за него. 50 золотых должно быть достаточно.~ */ DO ~DialogueInterrupt(FALSE)
ActionOverride("Gold1",CreateItem("misc07",50,0,0))
SmallWait(3)
GiveItemCreate("bdmisc11",Player1,0,0,0)
TakePartyGold(50)
SetGlobal("Gold1","GLOBAL",1)
DestroySelf()
~ EXIT
  IF ~~ THEN REPLY #46450 /* ~Это не похоже на правильное вино.~ */ EXIT
END

IF ~  Global("BDBARRE4","LOCALS",1)
~ THEN BEGIN 3 // from:
  SAY #45481 /* ~Эти пыльные дубовые бочки содержат фруктовую, ароматную жидкость.~ */
  IF ~  Global("BD_TAKE_BARREL","BD0116",0)
Global("bd_irina_50_gold","GLOBAL",1)
~ THEN REPLY #46448 /* ~Похоже это подходящее вино. Я забираю его.~ */ DO ~SetGlobal("bd_disable_gold_rep_lose","BD0116",1)
SetGlobal("BD_BARREL_GOLD","BD0116",1)
SetGlobal("BD_TAKE_BARREL","BD0116",1)
GiveItemCreate("bdmisc11",Player1,0,0,0)
DestroySelf()
~ EXIT
  IF ~  Global("BD_TAKE_BARREL","BD0116",0)
Global("bd_irina_50_gold","GLOBAL",0)
~ THEN REPLY #46448 /* ~Похоже это подходящее вино. Я забираю его.~ */ DO ~SetGlobal("BD_TAKE_BARREL","BD0116",1)
GiveItemCreate("bdmisc11",Player1,0,0,0)
DestroySelf()
~ EXIT
  IF ~  Global("BD_TAKE_BARREL","BD0116",1)
~ THEN REPLY #46448 /* ~Похоже это подходящее вино. Я забираю его.~ */ DO ~GiveItemCreate("bdmisc11",Player1,0,0,0)
DestroySelf()
~ EXIT
  IF ~  Global("BD_BARREL_GOLD","BD0116",0)
Global("bd_irina_50_gold","GLOBAL",1)
PartyGoldGT(49)
~ THEN REPLY #46449 /* ~Я беру это вино и оплачу за него. 50 золотых должно быть достаточно.~ */ DO ~DialogueInterrupt(FALSE)
ActionOverride("Gold4",CreateItem("misc07",50,0,0))
SmallWait(3)
GiveItemCreate("bdmisc11",Player1,0,0,0)
TakePartyGold(50)
SetGlobal("BD_BARREL_GOLD","BD0116",1)
SetGlobal("Gold4","GLOBAL",1)
DestroySelf()
~ EXIT
  IF ~  Global("BD_BARREL_GOLD","BD0116",0)
Global("bd_irina_50_gold","GLOBAL",0)
PartyGoldGT(49)
~ THEN REPLY #46449 /* ~Я беру это вино и оплачу за него. 50 золотых должно быть достаточно.~ */ DO ~DialogueInterrupt(FALSE)
ActionOverride("Gold4",CreateItem("misc07",50,0,0))
SmallWait(3)
GiveItemCreate("bdmisc11",Player1,0,0,0)
TakePartyGold(50)
SetGlobal("BD_BARREL_GOLD","BD0116",1)
SetGlobal("Gold4","GLOBAL",1)
DestroySelf()
~ EXIT
  IF ~  Global("BD_BARREL_GOLD","BD0116",1)
PartyGoldGT(49)
~ THEN REPLY #46449 /* ~Я беру это вино и оплачу за него. 50 золотых должно быть достаточно.~ */ DO ~DialogueInterrupt(FALSE)
ActionOverride("Gold4",CreateItem("misc07",50,0,0))
SmallWait(3)
GiveItemCreate("bdmisc11",Player1,0,0,0)
TakePartyGold(50)
SetGlobal("Gold4","GLOBAL",1)
DestroySelf()
~ EXIT
  IF ~~ THEN REPLY #46450 /* ~Это не похоже на правильное вино.~ */ EXIT
END

IF ~  Global("BDBARRE5","LOCALS",1)
~ THEN BEGIN 4 // from:
  SAY #45482 /* ~Эти пыльные дубовые бочки содержат темно-красную, высококонцентрированную жидкость.~ */
  IF ~  Global("BD_TAKE_BARREL","BD0116",0)
Global("bd_irina_50_gold","GLOBAL",1)
~ THEN REPLY #46448 /* ~Похоже это подходящее вино. Я забираю его.~ */ DO ~SetGlobal("bd_disable_gold_rep_lose","BD0116",1)
SetGlobal("BD_BARREL_GOLD","BD0116",1)
SetGlobal("BD_TAKE_BARREL","BD0116",1)
GiveItemCreate("bdmisc11",Player1,0,0,0)
DestroySelf()
~ EXIT
  IF ~  Global("BD_TAKE_BARREL","BD0116",0)
Global("bd_irina_50_gold","GLOBAL",0)
~ THEN REPLY #46448 /* ~Похоже это подходящее вино. Я забираю его.~ */ DO ~SetGlobal("BD_TAKE_BARREL","BD0116",1)
GiveItemCreate("bdmisc11",Player1,0,0,0)
DestroySelf()
~ EXIT
  IF ~  Global("BD_TAKE_BARREL","BD0116",1)
~ THEN REPLY #46448 /* ~Похоже это подходящее вино. Я забираю его.~ */ DO ~GiveItemCreate("bdmisc11",Player1,0,0,0)
DestroySelf()
~ EXIT
  IF ~  Global("BD_BARREL_GOLD","BD0116",0)
Global("bd_irina_50_gold","GLOBAL",1)
PartyGoldGT(49)
~ THEN REPLY #46449 /* ~Я беру это вино и оплачу за него. 50 золотых должно быть достаточно.~ */ DO ~DialogueInterrupt(FALSE)
ActionOverride("Gold5",CreateItem("misc07",50,0,0))
SmallWait(3)
GiveItemCreate("bdmisc11",Player1,0,0,0)
TakePartyGold(50)
SetGlobal("BD_BARREL_GOLD","BD0116",1)
SetGlobal("Gold5","GLOBAL",1)
DestroySelf()
~ EXIT
  IF ~  Global("BD_BARREL_GOLD","BD0116",0)
Global("bd_irina_50_gold","GLOBAL",0)
PartyGoldGT(49)
~ THEN REPLY #46449 /* ~Я беру это вино и оплачу за него. 50 золотых должно быть достаточно.~ */ DO ~DialogueInterrupt(FALSE)
ActionOverride("Gold5",CreateItem("misc07",50,0,0))
SmallWait(3)
GiveItemCreate("bdmisc11",Player1,0,0,0)
TakePartyGold(50)
SetGlobal("BD_BARREL_GOLD","BD0116",1)
SetGlobal("Gold5","GLOBAL",1)
DestroySelf()
~ EXIT
  IF ~  Global("BD_BARREL_GOLD","BD0116",1)
PartyGoldGT(49)
~ THEN REPLY #46449 /* ~Я беру это вино и оплачу за него. 50 золотых должно быть достаточно.~ */ DO ~DialogueInterrupt(FALSE)
ActionOverride("Gold5",CreateItem("misc07",50,0,0))
SmallWait(3)
GiveItemCreate("bdmisc11",Player1,0,0,0)
TakePartyGold(50)
SetGlobal("Gold5","GLOBAL",1)
DestroySelf()
~ EXIT
  IF ~~ THEN REPLY #46450 /* ~Это не похоже на правильное вино.~ */ EXIT
END
