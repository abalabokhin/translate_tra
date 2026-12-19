// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TAMOKO3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TAMOKO3~

IF ~~ THEN BEGIN 0 // from:
  SAY #1665 /* ~Bernard, please. I need to know where they found Belgrade. I also need to know if you have seen Baron Ployer.~ */
  IF ~~ THEN REPLY #1684 /* ~Some personal item of hers was used in the casting... the spell is specific to Jaheira. It will only end if the caster removes it or if her item is returned.~ */ JOURNAL #7168 /* ~Samia's plan foiled

Samia, the relic hunter in Firkraag's dungeon, was not what she seemed. She had sent me in to get the texts only to take them for herself with the aid of her companions and leave whoever aided her dead and buried. Fortunately, she paid for her arrogance.~ */ GOTO 2
  IF ~~ THEN REPLY #1685 /* ~Hurry. The spell is meant to kill only Jaheira... a personal item was used in the casting. Only recovering it, or the caster himself, may end this. ~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #1666 /* ~Found Belgrade in the east slums. Too many tracks to tell if he was dumped there. And Ployer? He ain't welcome here. Damn glad you exposed him, Jaheira.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #1667 /* ~I see... Thank you, Bernard. I... I really must be going now.~ */
  IF ~~ THEN DO ~EscapeArea()
~ JOURNAL #7169 /* ~Investigate the deaths in the Umar Hills

I have encountered Anath, a werewolf. It spun a tale of a "Shade Lord" arisen from a ruined temple to the east that belonged to the antiquated sun god Amaunator, but is now an unholy place of darkness. This Shade Lord killed her pack, turning them into shade wolves, and she desires nothing more than revenge against him. I allowed her to go on to claim revenge, and she bade me to meet her at the temple... but warned me to beware of the shadows and be prepared.~ */ EXIT
END

IF ~Global("TamokoMove","GLOBAL",1)
~ THEN BEGIN 3 // from:
  SAY #1668 /* ~You take care now. Please.~ */
  IF ~Global("RescuedEltan","GLOBAL",1)
~ THEN DO ~SetGlobal("TamokoMove","GLOBAL",3)
~ GOTO 4
  IF ~Global("RescuedEltan","GLOBAL",0)
~ THEN DO ~SetGlobal("TamokoMove","GLOBAL",3)
~ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #1669 /* ~What is it you wish? You are obviously out of place here, so unless you have pressing business, I am very busy and do not wish to be bothered by such as you.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 3.1
  SAY #1670 /* ~Might you help me? I have an interest in those taken by the Cowled Wizards. ~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 4.0 5.0
  SAY #1671 /* ~I'm looking for a mage, or a group of mages. They may wear green and black robes as a uniform.~ */
  IF ~~ THEN REPLY #1686 /* ~Delay and she dies. Some personal item of hers was used to cast this. If this item were restored, the spell might fade... or the caster could end it himself. ~ */ GOTO 9
  IF ~~ THEN REPLY #1687 /* ~Hurry. Jaheira has not much time left.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.1
  SAY #1672 /* ~I wonder if you might help me? Has a Baron Ployer sought the assistance of any of your members lately?~ */
  IF ~~ THEN REPLY #1688 /* ~Jaheira? Child, are you here for ascension rites? I was not aware your time had arrived yet, and I... What is wrong, you look pale?~ */ GOTO 9
  IF ~~ THEN REPLY #1689 /* ~Drenden, I... I am dying.~ */ GOTO 10
  IF ~~ THEN REPLY #1690 /* ~Say nothing more. You will come and be administered to immediately! No discussions; I know how obstinate you can be.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.2
  SAY #1673 /* ~What happens to those taken by the Cowled Wizards is not for decent people to know. No magic user goes unknown, and all may pass through here, but that information is not for you. Good day.~ */
  IF ~~ THEN REPLY #1691 /* ~No arguments from... from me.~ */ GOTO 10
  IF ~~ THEN REPLY #1692 /* ~No arguments? My dear, you must be on your very deathbed! You will lie down this instant. You, have you done this to her?~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 6.0 7.0 8.1
  SAY #1674 /* ~I know of no such robes, though it would not be your business if I did. The Cowled Wizards will deal with such people. Leave, and ask me no more of such things.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 7.1 8.0
  SAY #1675 /* ~We are not an employable organization. Ours is a mandate given by the state. All other interests are those of individual members, not the group. You will not find what you need here. Begone.~ */
  IF ~~ THEN DO ~SetGlobal("TamokoMove","GLOBAL",2)
EscapeArea()
~ JOURNAL #7170 /* ~The prophecy of Sekolah

High Priestess Senityili has asked me to go to the rebel, Prince Villynaty, and help him save the sahuagin from the mad king. She has given me an orb which I should keep in my possession when I leave the city, and the rebels will see it and bring me to the rebel prince to talk.~ */ EXIT
END

IF ~Global("TamokoMove","GLOBAL",2)
~ THEN BEGIN 11 // from:
  SAY #1676 /* ~Petrified Man~ */
  IF ~~ THEN REPLY #1693 /* ~Drenden, they have done nothing to me... I am... cursed. It cannot be removed. I cannot... I feel...~ */ DO ~SetGlobal("TamokoMove","GLOBAL",3)
~ GOTO 13
  IF ~~ THEN REPLY #1694 /* ~She will remain here. Find the source of this curse and stop it. We must not lose this child of earth to this insidious thing. Go, and return quickly.~ */ DO ~SetGlobal("TamokoMove","GLOBAL",3)
~ GOTO 12
  IF ~~ THEN REPLY #1695 /* ~It's... all right. Find... find Ployer and...~ */ DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 11.1
  SAY #1677 /* ~Jaheira is in dire straits. We have calmed her fevers, but she will die if not released from this spell. This curse was fashioned specifically for her. ~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 11.0
  SAY #1678 /* ~How could it have affected her so quickly and totally? ~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
