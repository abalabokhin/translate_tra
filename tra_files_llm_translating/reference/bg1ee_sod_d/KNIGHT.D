// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : KNIGHT.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~KNIGHT~

IF ~  !PartyHasItem("MISC82")
~ THEN BEGIN 0 // from:
  SAY #17528 /* ~Вместе войдем... Вместе падем... Такова была клятва... Никто не уйдет, пока все не станут одним... Такова остается клятва... Мы должны быть, как один...~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27213 /* ~Призрачные рыцари в руинах Фаервайна
Странные призрачные рыцари в руинах Фаервайна говорили что-то о том, что они не могут уйти, пока «все не станут как один». Может быть, один из них потерялся много лет назад?~ */ EXIT
END

IF ~  PartyHasItem("MISC82")
~ THEN BEGIN 1 // from:
  SAY #17533 /* ~Так было... Так есть... Вместе вошли... Вместе пали... Собрат-предатель завершил это... Вместе свободны...~ */
  IF ~~ THEN DO ~TakePartyItem("MISC82")
SetGlobal("bd_knight_quest","GLOBAL",1)
AddexperienceParty(1500)
EraseJournalEntry(27213)
ActionOverride("Knight1",DestroySelf())
ActionOverride("Knight2",DestroySelf())
ActionOverride("Knight3",DestroySelf())
ActionOverride("Knight4",DestroySelf())
ActionOverride("Knight5",DestroySelf())
ActionOverride("Knight6",DestroySelf())
~ SOLVED_JOURNAL #27216 /* ~Призрачные рыцари в руинах Фаервайна
Получив древний доспех, призрачные рыцари были удовлетворены. Судя по их словам, похоже, они наконец-то освободились от своего многовекового проклятия.~ */ EXIT
END
