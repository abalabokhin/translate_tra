// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDBART01.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDBART01~

IF ~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN BEGIN 0 // from:
  SAY #8330 /* ~Добро пожаловать, путешественн<MANWOMAN>. Надеюсь, ты будешь использовать оружие с умом и не станешь доставлять неприятностей во время своего пребывания здесь? Так будет лучше для всех. Пойми, большинство наших клиентов прекрасно вооружены и способны постоять за себя, а при необходимости, и за бар тоже. Могу я что-нибудь для тебя сделать?~ */
  IF ~  Global("BD_dwarf_recipe","BD0109",2)
~ THEN REPLY #15072 /* ~Да.~ */ DO ~StartStore("bd0109c",LastTalkedToBy(Myself))
~ EXIT
  IF ~  Global("BD_fake_ruby","BD0109",1)
~ THEN REPLY #15072 /* ~Да.~ */ DO ~StartStore("bd0109d",LastTalkedToBy(Myself))
~ EXIT
  IF ~  Global("BD_real_ruby","BD0109",1)
~ THEN REPLY #15072 /* ~Да.~ */ DO ~StartStore("bd0109b",LastTalkedToBy(Myself))
~ EXIT
  IF ~  GlobalLT("BD_SDD119_PLAY","GLOBAL",3)
~ THEN REPLY #15072 /* ~Да.~ */ DO ~StartStore("bd0109a",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15073 /* ~Нет.~ */ EXIT
END

IF ~  ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN BEGIN 1 // from:
  SAY #8331 /* ~Добро пожаловать, по крайней мере, до тех пор, пока ты в состоянии оплатить свой счет. Опасайся темных углов, стража закрывает глаза на многое из того, что происходит здесь. Могу я что-нибудь для тебя сделать?~ */
  IF ~  Global("BD_dwarf_recipe","BD0109",2)
~ THEN REPLY #15072 /* ~Да.~ */ DO ~StartStore("bd0109c",LastTalkedToBy(Myself))
~ EXIT
  IF ~  Global("BD_fake_ruby","BD0109",1)
~ THEN REPLY #15072 /* ~Да.~ */ DO ~StartStore("bd0109d",LastTalkedToBy(Myself))
~ EXIT
  IF ~  Global("BD_real_ruby","BD0109",1)
~ THEN REPLY #15072 /* ~Да.~ */ DO ~StartStore("bd0109b",LastTalkedToBy(Myself))
~ EXIT
  IF ~  GlobalLT("BD_SDD119_PLAY","GLOBAL",3)
~ THEN REPLY #15072 /* ~Да.~ */ DO ~StartStore("bd0109a",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15075 /* ~Нет.~ */ EXIT
END

IF ~  ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN BEGIN 2 // from:
  SAY #8332 /* ~Так, так, поглядите-ка, кого это выкинуло к нам из трюма. Предупреждаю тебя, можешь делать здесь всё, что хочешь, но если привлечешь к нам внимание городской стражи, очень скоро будешь плавать по морю без лодки, не говоря уж о парусе.~ */
  IF ~~ THEN EXIT
END
