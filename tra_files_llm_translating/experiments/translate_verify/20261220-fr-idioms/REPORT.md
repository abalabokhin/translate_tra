# Forgotten Realms idioms in Russian translations — 2026-12-20

## Reference audit

The audited reference texts are the current local Russian localization mods and their aligned English TRA exports documented in the [translation workflow](../../../README.md#localized-spell-names). Both Russian variants were inspected where available. The counts below are substring/word-boundary searches followed by a contextual review of relevant examples. The corpus contains inherited dialogue, item descriptions, UI text and soundsets, so raw lexical hits include ordinary uses of «черта» (including IWD2 feats) and actual fiends or deities.

| Game | Russian checkout | English `damn*` variants | `damn*` variants with Russian чёрт-word candidates | Selected singular-God idiom candidates |
| --- | --- | ---: | ---: | ---: |
| BGEE | `BG1RUS-EET` `ff63655` | 111 | 0 | 0 |
| BG2EE | `BG2EE-russian` `e7addc1` | 355 | 157 | 36 |
| SoD | `sod_rus` `590daae` | 198 | 1 | 7 |
| IWDEE | `IWDEE-russian` `db66581` | 87 | 14 | 8 |
| IWD2 | `iwd2_rus` `96d0f9e` | 145 | 7 | 3 |

These counts cover Russian variants with aligned English entries. The singular-God scan includes «слава богу», «ради бога», «бог знает», «бог весть», «боже мой», «о боже», «господи» and similar formulas. They are candidate counts and do not constitute an exhaustive count of every unsuitable idiom in the games.

The original localization work confirms this was an intentional editorial convention:

- SoD commit `98bd9c1` (`remove черт mentioning`, May 18, 2022) changed 48 TRA lines. For example, @34704 replaced «черт возьми» with «во имя Девяти Адов», @35034 simplified «чертовски много» to «так много», @35392 replaced «к чертям» with «ко всем демонам», @35682 replaced «чёрт побери» with «во имя богов», and @36032 used «Проклятье!». @36457 changed «чёртова форта» to «проклятого форта».
- IWD2 commits `f455592` and `9875576` (`Get rid of черт`, March 31, 2023) include @7262 «Черт возьми, проваливайте отсюда» → «Проклятье, проваливай отсюда» and @7163 «Чёртов старый кошак» → «Старый кошак».
- Some historical edits substituted a singular devil as a curse (SoD @38525 and @44071, IWD2 @7253). The current editorial convention also excludes these generic Devil idioms, following the user's clarification.
- BG2EE commit `460a096` and IWDEE commit `87fb3da` specifically identify Belhifet as a devil. BG2EE commit `9597fd6` clarifies the terminology for demons and devils.

### Current localization examples

| Game and string | English expression | Current Russian expression | Assessment |
| --- | --- | --- | --- |
| BGEE @142 | Damn it, Jebadoh | Проклятье, Джебадо | Suitable exclamation |
| BGEE @146 | damnable iron shortage | проклятой нехватки железа | Suitable adjective |
| BGEE @17835 | damn good-looking | необычайно красивые | Natural intensifier |
| BGEE @432 | who the hell you are | кто ты вообще такой есть | Natural emphatic question |
| BGEE @1873 | Who the hell are these roustabouts?! | Что это за бродяга, бес тебя раздери?! | Setting-compatible oath |
| BGEE @22922 | Oh my god! | О боги! | Polytheistic oath |
| BGEE @97 | Thank the gods | Слава богам | Polytheistic thanksgiving |
| BGEE @756 | What in the Nine Hells | во имя Девяти Кругов Ада | Established planar terminology |
| BGEE @5030 | Go to Hell, you old bum. | Иди ты к дьяволу, старый бездельник! | Exclude the generic Devil idiom |
| SoD @34253 | Damn it, <CHARNAME>! | Бес бы тебя побрал, <CHARNAME>! | Setting-compatible oath |
| SoD @37117 | Thank the gods. | Слава богам. | Suitable |
| SoD @38358 | Do not let the devils take so much more than their due! | Не играйте на руку дьяволам! | Actual devils in Avernus |
| SoD @62786 | gods damn it! | черт возьми! | Missed historical correction |
| SoD @61559 | a good thing too | Слава богу | Exclude the singular-God formula |
| IWDEE @1132 | Gruumsh damn you! | Груумш тебя раздави! | Preserve a named deity |
| IWDEE @449 | Oh, thank the gods. | Ох, слава богам. | Suitable |
| IWDEE @1961 | Oh my god... | Боже мой… | Exclude the singular-God formula |
| IWD2 @28435 | It's damn good to see ye! | Как я рад тебя видеть! | Natural intensifier |
| IWD2 @1659 | hurts like the devil | Болит хуже гнилого зуба | Natural idiom |
| IWD2 @994 | Damn! | Проклятье! | Suitable exclamation |
| IWD2 @1459 | By the gods | Во имя богов | Suitable |
| IWD2 @8634 | Devil of a winter it's been. | Чертовски холодная зима. | Missed historical correction |
| BG2EE @146 | damned Mekrath | чёртова Мекрата | Exclude the чёрт-derived adjective |
| BG2EE @76 | Damn him | Раздери его демоны | Suitable |
| BG2EE @547 | By the heavens | О боги | Suitable |
| BG2EE @88412 | Demons & Devils | Демоны и дьяволы | Preserve the creature distinction |

BGEE is the strongest reference for the чёрт-word policy. SoD and IWD2 provide direct evidence from the historical cleanup commits. BG2EE and IWDEE contain numerous outdated forms. All five translations contain useful contextual examples, and the current policy also excludes the remaining generic Devil and singular-God expressions. The glossary's established name **Девять Кругов Ада** remains the translation of Nine Hells.

## Mod audit and scope

| Mod | Latest CSV folder | CSVs | Rows | Affected editable TRA entries | Affected CSVs |
| --- | --- | ---: | ---: | ---: | ---: |
| InkGallery | `russian_csv_sol62_high_reviewed` | 227 | 689 | 0 | 0 |
| Dendjelion | `russian_csv_sol62_high` | 96 | 1462 | 37 | 20 |

The audit covers both protagonist variants. Dendjelion has 36 physical entries with чёрт-derived expressions (including duplicated soundset strings) and one with «не бог весть какое открытие» (L#DENDJJ.TRA @384). The [affected entries](affected_before.csv) list the original English and both Russian variants. L#DENDJJ.TRA @573 «черта твоей натуры» is a legitimate ordinary noun.

InkGallery's actual devils are part of the Avernus tale (l#igb5.tra @0–3, @7, @10 and setup.tra @56, @72, @138). Its «небеса» and celestial references are also consistent with the English. The only explicit `damn` curse, l#igsta.tra @76, uses «Проклятая книга!». No editable rows require a rerun. The description of the glabrezu calls it a devil in the original English as well (setup.tra @72). The translation preserves that wording.

Dendjelion also has legitimate uses of «Девять Кругов Ада» (L#DENFIX.TRA @10 and DENDJELION.TRA @36), «дьяволы или демоны» (L#DENDJJ.TRA @514), and references to the specific god Bhaal. Two read-only CSV context rows contain BG2EE TLK @15486 «чёртовых гор». They are unchanged base-game text supplied to the model, outside the editable mod TRA.

## Prompt and real-dialogue pilot

The production prompt in [translate_dialogs.py](../../../translate_dialogs.py) now instructs the model to avoid all чёрт-based expressions, generic Christian-style religious formulas and generic singular Hell or Devil idioms. It preserves explicit deities, the Nine Hells, other named planes, and actual kinds of fiends. It directs the model to use contextual, register-appropriate intensifiers and oaths. For example, «проклятье», «проклятый», «какого беса», «во имя богов», «слава богам» and «понятия не имею».

The first live request used the existing Dendjelion source group `L#DENDJJ_dialogue_30.csv`, the reviewed glossary and actors, Codex `gpt-6.2-sol`, high effort, simultaneous male/female translation. It completed all 11 lines in 52.07 seconds with structural validation. The two affected entries changed as follows.

| Reference | Before | After |
| --- | --- | --- |
| @513 | чёртова магия … чёртов мир | проклятые колдовские штучки … проклятый мир |
| @517 | Чёрт возьми, я это заслужил. | Я её заслужил, ещё как. |

The model retained «дьявольским потом» and «дьяволы или демоны», and kept the named deity Баал. It preserved Dendjelion's forceful colloquial voice. [Pilot CSV](pilot/L%23DENDJJ_dialogue_30.csv) and request evidence are saved in this experiment. The first attempt ran inside the filesystem sandbox and failed before inference because the Codex CLI could not initialize its app server. The actual pilot was run with the user's approval outside that sandbox.

The user's clarification about «пошёл ты к дьяволу» arrived after the pilot and start of the full batch. The batch prompt already excludes generic singular Devil idioms. The production wording adds explicit examples of prohibited generic Devil expressions and possible alternatives.

All 307 offline tests pass after the initial prompt revision.

### Additional check of the clarified prompt

Six independent real base-game strings were passed through the final prompt at Sol high, in a single model request (53.83 seconds). Both protagonist variants passed structural validation and the manual check. The source and output CSVs are in [heldout_source](heldout_source) and [heldout](heldout).

| Reference | Result |
| --- | --- |
| BGEE @5030 | Катись ко всем демонам, старая развалина. |
| BGEE @22922 | О боги! Что это за адское место? … |
| SoD @54398 | Выше нос, ради богов. |
| SoD @38358 | Не дай дьяволам забрать куда больше, чем им причитается! |
| BGEE @756 | О чём ты, во имя Девяти Кругов Ада, говоришь? |
| BG2EE @35728 | Орден отверг меня, но моему богу виднее. |

The test confirms that the generic singular Devil and God formulas are avoided, while actual devils, specific deities and planar names remain. «Адское место» is an adjectival description of a place, consistent with the BGEE source translation, without a title or invocation of a unique Hell.

## Completed selective retranslation

All 20 affected Dendjelion CSVs were translated with Sol high using the same English sources, actor definitions, glossary, mechanics dictionary and simultaneous gender method as the preceding draft. The pilot supplied one accepted CSV, the primary batch supplied 16, and three independent tail CSVs used the final clarified prompt. All 20 live translation requests completed successfully. The two batches retained complete request evidence, including prompts, schemas, responses and usage records.

- All 37 affected physical entries pass the manual review of both variants. See [before and after](affected_after.csv).
- The revised prompt also produces natural intensifiers such as «на редкость очаровательное», «справился я на славу», «бойцы что надо» and «Да хоть потрахаться можем». Relative references to real fiends and to a particular god were checked in the complete output.
- The retranslation processed whole affected CSVs to maintain dialogue context. In total 489 CSV rows received revised wording, including the 37 targeted entries. All 76 unaffected CSVs are byte-identical to the previous draft.
- The complete revised Dendjelion export contains 96 CSVs and 1,462 rows. All source metadata and 214 read-only context rows match the baseline exactly.
- The final lexical scan found zero prohibited expressions in editable output. Two read-only occurrences of BG2EE TLK @15486 remain in the CSV context because the mod does not own them.
- The unmodified original Dendjelion TRA export was first reproduced byte for byte from the previous CSVs. The normal exporter then successfully generated all seven TRA files using the revised CSVs. Parsed physical entry numbers, sound references and both gender texts were verified against the 1,191 translated CSV references. One installer component title (DENDJELION.TRA @1) remains in English as in the original draft. Four TRA files changed, with 472 physical entries receiving revised wording. The other three files are byte-identical to the prior export.
- The complete latest InkGallery CSV and TRA exports were checked again. No prohibited expressions were found in its editable strings. All nine TRA entries containing a devil-related term are contextual references to actual creatures or the infernal nature of an item.
- All 307 offline unit tests passed again after the final prompt clarification.

The verified files are installed in [Dendjelion's latest CSV directory](../../../../work/dendjelion_translation/russian_csv_sol62_high) and [Russian TRA directory](../../../../work/dendjelion/translations/russian). The previous translation is available in Git history. No base-game localization files were edited.
