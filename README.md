# Moteve Plates

**Moteve Plates** egy önálló World of Warcraft névtábla-addon a WoW Forever klienshez. Az ellenfelek fölött megjelenő névtáblákon életerőt, varázslást, saját debuffokat és szerepkörfüggő aggrojelzést mutat.

[Legfrissebb addon letöltése (ZIP)](https://github.com/zolesz05/PlaterAddon/releases/latest/download/MotevePlates.zip)

A link mindig a legújabb kiadás `MotevePlates.zip` fájlját tölti le, így frissítéskor ugyanaz a link használható. A korábbi verziók a [Releases oldalon](https://github.com/zolesz05/PlaterAddon/releases) maradnak elérhetők.

## Telepítés

1. Töltsd le és csomagold ki a fenti ZIP-et.
2. Másold a `MotevePlates` mappát a játék `Interface/AddOns/` könyvtárába.
3. A karakterválasztón engedélyezd a **Moteve Plates** addont, majd lépj be.
4. A beállításokat a `/mp` paranccsal nyithatod meg. Az ellenséges névtáblákat a játék `V` gombjával kapcsolhatod be.

```text
Interface/
└── AddOns/
    └── MotevePlates/
        ├── MotevePlates.toc
        ├── Core.lua
        ├── Plates.lua
        └── Fonts/
```

A mappanevet tartsd meg; ne kerüljön még egy almappa a `MotevePlates.toc` és a `MotevePlates` közé. Új addon telepítése után indítsd újra a klienst, ha a listában még nem jelenik meg. Meglévő addon frissítése után `/reload` használható. A `WTF` könyvtárban tárolt beállításokat tartsd meg.

## Funkciók

- Három azonnal váltható névtáblakinézet: **Minimal, Classic, Moteve**.
- Életerő és százalék, szint / elit jelzés, célpontkiemelés és raid marker. A szintszám a mob nehézségi színét kapja (szürke/zöld/sárga/narancs/piros), „??” mobnál piros.
- Tank és DPS/healer szerepkör szerint működő aggrojelzés, külön kapcsolható szöveggel, százalékkal és sávszínezéssel. A szöveges jelzés új telepítésnél alapból ki van kapcsolva.
- **DoT-sebzés előrejelzés** (új telepítésnél bekapcsolva, kikapcsolható): az életerősáv végén jelölő mutatja, mennyit sebeznek még a saját DoT-jaid.
- **Kombópontok** Rogue és Druid karakternél (új telepítésnél bekapcsolva, kikapcsolható): annak a mobnak a névtábláján, amelyiken a kombópontokat gyűjtötted, öt kis pötty mutatja őket, akkor is, ha közben másik célpontra váltasz.
- Cast és channel sáv varázslatikonnal és idővel.
- Saját debuffok és DoT-ok ikonnal, az ikonon belüli visszaszámlálóval és stackjelzéssel.
- Alapból legfeljebb **8 debuff**; a darabszám **1–12 között állítható**, hat ikon után új sorral.
- Küldetésmobok előtt apró, tompa arany **!**, nagy felirat vagy külön háttér nélkül.
- Állítható névtábla-távolság, méret, szélesség, sávmagasság és függőleges eltolás.
- A nem célzott ellenfelek halványítása, a baráti és saját névtáblák megtartása.

## Kinézetek

| Stílus | Megjelenés |
| --- | --- |
| Minimal | Vékony világos keret, sötét háttér, egyszerű betűk |
| Classic | Bronzszegély, texturált életerősáv, klasszikus címbetű |
| Moteve | Sötétkék felület, lila szegély és cián célpontjelzés |

Új telepítésnél az alapértelmezett a **Classic**. Meglévő telepítésnél a korábban mentett kinézet marad meg; az **Alapbeállítások** gomb Classicra áll vissza. A `/mp` panelen a kinézetek előnézeti kártyái kattinthatók, a választást megjegyzi.

## Aggrojelzés

| Szín | Tank módban | DPS / healer módban |
| --- | --- | --- |
| Zöld | Rajtad az aggro | Az ellenfél másra figyel |
| Sárga | Bizonytalan aggro | Magas fenyegetettség |
| Piros | Másra került az aggro | Téged támad |

A szöveges aggrojelzés („TÉGED TÁMAD”, „MAGAS AGGRO” stb.) új telepítésnél alapból **ki van kapcsolva**; az **Aggro szöveges jelzése** kapcsolóval kapcsolható be. Meglévő telepítésnél a korábban mentett beállítás marad meg. Az **Alapbeállítások** gomb ezt is kikapcsolja, a többi beállítással együtt.

Automatikus módban a játék által jelzett szerepkörből vagy az elérhető specializációból választ. Ha a kliens nem ad használható tankjelzést, válaszd kézzel a **Tank** módot. A DPS figyelmeztetés küszöbe alapból 85%, és 50–95% között állítható.

Harcon kívül az ellenséges mobok sávja **piros**, a semleges, maguktól nem támadó moboké **sárga**. Kikapcsolt aggro-színezésnél is ez a reakció szerinti alapszín marad. Harc közben az engedélyezett tank/DPS aggrojelzés elsőbbséget kap. Hiányzó vagy védett fenyegetettségi adat esetén az addon ismeretlen állapotot jelezhet; a fenyegetettségi százalékot a kliens szolgáltatja. Ez saját megvalósítású, Threat Plates-jellegű működés.

## DoT-előrejelzés

Új telepítésnél alapból **be van kapcsolva**; a `/mp` panelen a **DoT-sebzés előrejelzése** kapcsolóval kapcsolható ki. Meglévő telepítésnél a korábban mentett beállítás marad meg; az **Alapbeállítások** gomb ezt is visszakapcsolja. Bekapcsolva minden ellenséges névtábla életerősávján egy csíkos jelölő takarja azt a részt, amennyit a saját DoT-jaid még sebezni fognak. Ha az életerősáv vége a jelölőn belül van, a mob újabb varázslat nélkül is meghal. A jelölő a sáv bal szélénél levágódik, ha a DoT-ok többet sebeznének a hátralévő életerőnél.

A jelölő színe a kapcsoló melletti **DoT-szín** négyzetekkel választható. Az alapértelmezett **Skin szerint** (az „S” jelű négyzet) a skin saját színét használja: Minimal fehér, Classic lila, Moteve rózsaszín. Emellett fehér, lila, rózsaszín, zöld, sárga, türkiz és piros választható; a négyzet fölé víve az egeret megjelenik a szín neve. A zöld, a sárga és a piros világosabb az aggro-színezés árnyalatainál, így a jelölő a színezett sávon is elüt. A választás mentődik, azonnal látszik az élő névtáblákon és a skin-előnézeteken, az **Alapbeállítások** gomb pedig visszaállítja a Skin szerinti színt. Az átlátszóság nem állítható.

Az addon a saját varázslataidból, a varázslatleírásokból (angol és magyar kliensen) és a `UNIT_COMBAT` sebzésekből becsül; az első tickek után a valódi tickméretet tanulja meg és menti. Az életerőt nem hasonlítja össze és nem számol vele: a maximális életerőt és a becsült sebzést egy StatusBar kapja meg, a kirajzolást a kliens végzi. Követett DoT-ok: Warlock (Corruption, Curse/Bane of Agony, Immolate, Siphon Life), Priest (Shadow Word: Pain, Devouring Plague), Druid (Moonfire, Insect Swarm, Rake, Rip), Rogue (Rupture, Garrote), Hunter (Serpent Sting), Mage (Fireball és Pyroblast DoT-része), Shaman (Flame Shock), Warrior (Rend, Deep Wounds). A Deep Wounds cast nélkül, a saját debuffod megjelenésétől számít; tickméretét a talentszintből és a főkezes fegyver átlagsebzéséből becsli, és nem menti.

Korlátok:

- Csak a saját DoT-jaidat követi, és csak a kijelölt célpontra küldött varázslatokat; mouseover- és focus-castokat nem.
- Cast nélküli DoT-okat (Ignite, mérgek) és a mob gyógyulását nem számolja.
- Ha a kliens nem adja meg a kombópontokat, a Rip és a Rupture a legkisebb kombópontszámmal számol, így a becslés alacsonyabb lehet.
- Ha egy másik játékos ugyanolyan iskolájú sebzése összetéveszthető a tickjeiddel, a jelölő eltűnik, amíg a tickek újra egyértelműek. Csoportban ezért ritkábban látszik.
- A jelölő csak akkor számol egy DoT-tal, ha az bizonyíthatóan felkerült: látszik a saját debuffja, vagy beérkezett az első tickje. A resistelt, missed vagy immune DoT így egy pillanatra sem jelenik meg. Ha a saját debuffokat a kliens védett adatként adja, a DoT az első ticktől látszik.
- Ha a DoT debuffja lekerül (dispel vagy más eltávolítás), a DoT azonnal kiesik, és a jelölő frissül.
- Közvetlenül a cast után érkező miss, dodge, parry, resist vagy immune eldobja a DoT-ot, ahogy két elmaradt tick is. Újabb casttal a követés újraindul.
- A tanult tickméreteket a `/mp dotreset` törli.

A követés logikája a [DoesItDie](https://github.com/swirllyman/DoesItDie) addon (MIT-licenc, © 2026 Joe Greive) megközelítésén alapul; a licenc a `MotevePlates/LICENSE-DoesItDie.txt` fájlban található. A DoesItDie kinézetét az addon nem veszi át.

## Kombópontok

Rogue és Druid karakternél annak a mobnak a névtábláján, amelyiken a kombópontokat gyűjtötted, a név sorában jobbra öt kis pötty mutatja, hány kombópontod van rajta. A teli pötty a skin kiemelőszínét kapja (Minimal fehér, Classic arany, Moteve cián), a halvány pötty szabad helyet jelöl. A pöttyök a mobon maradnak akkor is, ha másik célpontra váltasz vagy törlöd a célpontot (Esc). Egyszerre csak egy mob tábláján látszanak: amint egy másik célponton legalább 1 pontot szerzel, a pöttyök oda kerülnek, és minden más táblán (a képernyőn kívül lévőkön is, amikor visszajönnek) eltűnnek. Ha a pontokat egy finisherrel elhasználod, a pöttyök eltűnnek. A sor csak legalább 1 pontnál látszik; amíg látszik, a név rövidebb helyet kap, így hosszú névnél sem fut a pöttyök alá. Más kasztnál semmi nem változik.

Új telepítésnél alapból **be van kapcsolva**; a `/mp` panel alján a **Kombópontok a célponton** kapcsolóval kapcsolható ki. A kapcsoló csak Rogue és Druid karakternél látszik, és bekapcsolva az előnézeti kártyákon 3 pötty jelenik meg. Meglévő telepítésnél a mentett beállítás marad; az **Alapbeállítások** gomb visszakapcsolja.

Druidnál a kombópontok csak macskaformában gyűlnek, ezért a pöttyök gyakorlatilag csak ott látszanak. Ha a kliens formából kilépve megtartja a pontokat, a pöttyök is maradnak, ugyanúgy, ahogy a játék saját célpontkerete mutatja.

Az érték a kliens `GetComboPoints("player","target")` válaszából jön, a mobot az `UnitGUID` azonosítja. Ha ez nem olvasható, a `UnitPower("player",4)` értékéből; ez a játékosé, nem a mobé, ezért ilyenkor a pöttyök csak a target tábláján látszanak, és nem kerülnek át másik mobra. Ha a mob azonosítója nem olvasható (védett vagy hiányzó érték), a pöttyök csak akkor látszanak rajta, amíg ő a target. Ha a pontok úgy járnak le, hogy a mob közben nem a target, a pöttyök addig maradnak, amíg újra ki nem jelölöd. Ha a kliens egyiket sem adja meg (védett vagy hiányzó érték), a pöttyök nem jelennek meg. Külön eseményt nem figyel, a névtáblák 0,1 másodperces frissítése követi a változást.

## Távolság és debuffok

A névtáblák kívánt megjelenítési távolsága **5–100 yard** között kérhető. A panel a kliensből visszaolvasott értéket is megmutatja. A játék vagy a szerver alacsonyabb korlátot szabhat; az addon ezen nem tud túllépni. Harc közben a módosítás a harc végéig vár.

A debuffokhoz a Forever kliens natív aura-megjelenítőjét használja, ha az elérhető. A hátralévő idő egyetlen számként, az ikonon belül látszik (a cooldown saját visszaszámlálója), az ikon alatt nincs külön időszöveg. Ez a szám a játék cooldown-szám beállításától függ: ha a „cooldown számok mutatása” ki van kapcsolva, az ikonon nem látszik idő. A hátralévő idő és a stackek megjelenése a kliens által biztosított adatoktól is függ. A debuffok száma és a saját aurák megjelenítése a `/mp` panelen állítható.

## Parancsok

| Parancs | Művelet |
| --- | --- |
| `/mp` | Beállítások megnyitása |
| `/mp skin minimal` | Minimal kinézet |
| `/mp skin classic` | Classic kinézet |
| `/mp skin moteve` | Moteve kinézet |
| `/mp tank` | Kézi tank mód |
| `/mp dps` | Kézi DPS / healer mód |
| `/mp auto` | Automatikus szerepkör |
| `/mp scale 0.85` | 85%-os méret |
| `/mp distance 40` | Kívánt megjelenítési távolság: 40 yard |
| `/mp on` / `/mp off` | Addon be- és kikapcsolása |
| `/mp auras` | Saját debuffok állapotának és az aktív aura-megjelenítőknek a kiírása |
| `/mp errors` | Az aktuális belépés alatt rögzített hibák kiírása |
| `/mp dotreset` | A DoT-előrejelzés tanult tickméreteinek törlése |
| `/mp raid` | A kijelölt célpont raid target markerének diagnosztikája: addon- és kliensverzió, a jel sorszámának fajtája, a Blizzard-jel kerete, láthatósága és mérete, az állapot és a láthatóság |

## Kompatibilitás

A célkliens **WoW Forever**, a TOC Interface-értéke **16001**. A beállítások a `MotevePlatesDB` változóban maradnak meg.

**A Plater telepítése nem szükséges.** A repository neve PlaterAddon, de az addon neve és telepítési mappája **MotevePlates**. A Questie opcionális: aktív küldetéscél-adataival segítheti a küldetésmobok felismerését. Más névtábla-addonok egyidejű használata megjelenítési ütközést okozhat.

A 0.2.0-s verzió új, alapból kikapcsolt DoT-sebzés előrejelzést hoz, és új telepítésnél alapból kikapcsolja a szöveges aggrojelzést. A `tools/test_dots.lua` helyi tesztjei a leírások angol és magyar feldolgozását mind a nyolc osztályra, a kombópontos finishereket, a tickek iskola, ritmus és méret szerinti párosítását, az eldobási és bizonytalansági szabályokat, valamint az események regisztrálását és a jelölő elrejtését ellenőrzik. Az élő kliens megjelenítését és harci viselkedését a feltöltéskor nem teszteltük; a magyar leírások mintái valódi magyar kliens nélkül készültek.

A 0.2.1-es verzióban a névtábla szintszáma és elit `+` jele a mob nehézségi színét kapja a kliens `GetQuestDifficultyColor` segédjéből; „??” (-1) szintű mobnál piros. Ha a kliens nem ad színt, vagy a szint védett, a skin kiemelőszíne marad. A `tools/test_level_color.lua` ezt helyi stubokkal ellenőrzi; hogy a WoW Forever kliens valóban ad-e nehézségi színt, élő kliensen még nem teszteltük.

A 0.2.2-es verzióban a saját debuff ikonokon a hátralévő idő csak egyszer, az ikonon belüli visszaszámlálóként látszik; az ikon alatti kis időszöveg kikerült, a natív és a tartalék aura-megjelenítőn egyaránt. A `/mp` panel előnézete is futó cooldownt mutat. A belső szám a játék cooldown-szám beállításától függ. A `tools/test_aura_timer.lua` ezt helyi stubokkal ellenőrzi; élő kliensen még nem teszteltük.

A 0.2.3-as verzióban a DoT-előrejelzés jelölőjének színe a `/mp` panelen választható: Skin szerint (alapérték, a korábbi színek) vagy hét előre megadott szín közül. A `tools/test_dot_color.lua` helyi stubokkal ellenőrzi a színfeloldást, a jelölő színezését és a mentett érték ellenőrzését; élő kliensen még nem teszteltük.

A 0.2.4-es verzióban a DoT-előrejelzés jelölője csak a ténylegesen felkerült DoT-okat mutatja: a saját debuff megjelenése vagy az első tick után. Resistnél a jelölő nem villan fel, a dispellelt DoT pedig azonnal kiesik. A `tools/test_dots.lua` helyi stubokkal ellenőrzi a megerősítetlen DoT rejtését, a saját debuffok beolvasását és a dispel utáni eldobást; élő kliensen még nem teszteltük.

A 0.2.5-ös verzióban új telepítésnél a **Classic** az alapértelmezett kinézet, és a DoT-sebzés előrejelzése bekapcsolva indul. A meglévő telepítések mentett kinézete és DoT-előrejelzés kapcsolója nem változik; az új alapértékeket az **Alapbeállítások** gomb állítja be. A `tools/test_defaults.lua` helyi stubokkal ellenőrzi, hogy üres `MotevePlatesDB` esetén Classic kinézet és bekapcsolt előrejelzés jön létre, a mentett Moteve kinézet és kikapcsolt előrejelzés megmarad, az érvénytelen mentett értékek helyére pedig az új alapértékek kerülnek. Élő kliensen még nem teszteltük.

A 0.2.6-os verzióban a Warrior Deep Wounds vérzése is bekerül a DoT-előrejelzés jelölőjébe. Cast nélkül, a saját debuffod megjelenésétől indul bármelyik névtáblán, egy újabb crit újraindítja, a debuff lekerülése vagy lejárta pedig eldobja. A tickméretet a talentszintből és a főkezes fegyver átlagsebzéséből becsli, utána a saját tickjeiből méri; ezt a méretet nem menti, mert a fegyverrel és a támadóerővel változik. Ha a becslés nem olvasható, a jelölő az első szoros ritmusú tick után jelenik meg. A `tools/test_dots.lua` helyi stubokkal ellenőrzi a debuffból indulást, mindkét méretágat, az újraindítást, a lekerülést és lejártát, a félúton látott debuffot, a magyar nevű debuffot és az eseménykezelést. Élő kliensen még nem teszteltük; a WoW Forever debuff-azonosítója (12721) sem ellenőrzött, ezért a kliens által adott debuffnév is egyezik.

A 0.2.7-es verzióban Rogue és Druid karakternél a kijelölt célpont névtábláján öt pötty mutatja a kombópontokat; a teli pötty a skin kiemelőszínét kapja, és a név addig rövidebb helyet kap. A `/mp` panel **Kombópontok a célponton** kapcsolója (új telepítésnél bekapcsolva) csak ennél a két kasztnál látszik. A `tools/test_combo_points.lua` helyi stubokkal ellenőrzi az alapértéket és a mentett érték ellenőrzését, a kasztszűrést, a `GetComboPoints` → `UnitPower` sorrendet, a védett, hiányzó és hibás értékeket, a pöttyök kitöltését és elrejtését, a név szélességét, a skinszínt és a panel kapcsolóját. Élő kliensen még nem teszteltük; hogy a WoW Forever kliens olvasható kombópontértéket ad-e, még nem ellenőrzött.

A 0.2.8-as verzióban a raid target marker (koponya, X és a többi) újra látszik mindhárom kinézeten. A jel saját keretben, a második debuffsor fölött jelenik meg, így a debuff ikonok nem takarják el. Ha a kliens nem adja ki a jel sorszámát (védett vagy hiányzó érték), az addon a Blizzard saját jelét emeli ki az elrejtett gyári névtáblából ugyanoda, és a névtábla elengedésekor visszateszi a helyére. A `tools/test_raid_marker.lua` helyi stubokkal ellenőrzi a jel keretének helyét, mind a nyolc jelet, a jel váltását és törlését, a Blizzard-jel átemelését és visszaadását, valamint a hiányzó vagy tiltott gyári keret esetét. Élő kliensen még nem teszteltük.

A 0.2.9-es verzióban a raid target marker a névtábla bal oldalára, az életerősáv mellé került, a célpontjelző nyíl elé, így a többi névtábla és a debuffsorok nem takarják el. Az új `/mp raid` parancs a kijelölt célpont névtábláján kiírja az addon verzióját, a jel sorszámának fajtáját (szám, védett, hiányzó vagy hibás), hogy a Blizzard-jel kerete elérhető-e, valamint hogy az addon melyik úton jár és hol akadt el (például `icon:8`, `native` vagy `unavailable:no-frame`). A védett értékeket a parancs nem alakítja szöveggé. Ha a jel nem jelenik meg, ennek a kimenetnek a bemásolása segít a következő javításban. A `tools/test_raid_marker.lua` helyi stubokkal ellenőrzi az új helyet, minden ág állapotkódját és a `/mp raid` kimenetét, védett sorszámmal is. Élő kliensen még nem teszteltük.

A 0.2.10-es verzióban a kombópontok pöttyei azon a mobon maradnak, amelyiken a pontokat gyűjtötted, akkor is, ha másik célpontra váltasz vagy törlöd a célpontot. Egyszerre csak egy mob a pontok gazdája: amint egy új célponton legalább 1 pontot szerzel, minden más tábla 0-ra áll, a finisher pedig törli a pöttyöket. A `tools/test_combo_points.lua` helyi stubokkal ellenőrzi a pöttyök maradását célpontváltáskor és célpont nélkül, az átkerülést új célpontra, a visszatérő régi névtáblát, a finishert, a `UnitPower` tartalékot, a védett vagy hiányzó azonosítót, valamint a kikapcsolt beállítást és a más kasztot. Élő kliensen még nem teszteltük.

A 0.2.11-es verzióban a raid target marker akkor is az addon saját ikonjával jelenik meg, ha a kliens védett (titkos) sorszámot ad: az addon a jel saját textúrafájlját (`UI-RaidTargetingIcon_<n>`) a sorszám kiolvasása nélkül, összefűzéssel választja ki. Ha a kliens ezt nem engedi, vagy nem erősíti meg, a Blizzard saját jelét is a jel keretébe emeli; ezt most két sarokponttal rögzíti, így a kölcsönvett jel akkor sem zsugorodik el, ha nincs saját mérete. A `/mp raid` ezentúl a kliens verzióját és interfészszámát, a Blizzard-jel láthatóságát és méretét, valamint a saját ikon eredményét (`loaded`, `unconfirmed`, `concat-failed`, `texture-failed`, `not-loaded`) is kiírja; új állapotok: `icon:secret` és `icon:secret+native`. A `tools/test_raid_marker.lua` helyi stubokkal ellenőrzi ezeket az ágakat. Élő kliensen még nem teszteltük; ha a jel továbbra sem látszik, a `/mp raid` kimenete kell a következő javításhoz.

A 0.2.12-es verzióban a Blizzard saját raid jele akkor is látszik, ha a kliens a jel keretének horgonyait sem adja ki (védett vagy hibás `GetNumPoints`/`GetPoint`, a `/mp raid` korábban `unavailable:points-unreadable` állapotot írt). Ilyenkor az addon a jelet nem mozgatja át, csak „csak alfa” módban figyelmen kívül hagyatja vele az elrejtett gyári névtábla átlátszóságát, így a jel az eredeti, Blizzard által adott helyén jelenik meg; és egy keretszinttel a saját jelkeret fölé emeli, hogy a saját névtábla ne takarja; a névtábla elengedésekor vagy sima sorszámnál csak ezt a jelzőt és a keretszintet állítja vissza (kiolvashatatlan keretszintnél azt nem módosítja). Ismert korlát: ebben a módban a jel nem a saját jelkeretben, hanem a Blizzard által adott helyen áll, így más névtábla vagy más réteg (strata) eltakarhatja. Új állapotok: `native-alpha` és `icon:secret+native-alpha`; a `/mp raid` ilyenkor „Átemelt Blizzard-jel: csak alfa” sort ír. A `tools/test_raid_marker.lua` helyi stubokkal ellenőrzi ezt az ágat. Élő kliensen még nem teszteltük. Ha a `/mp raid` kimenetében nincs „Titkos sorszám saját ikonja” sor, régebbi (0.2.11 előtti) verzió fut: telepítsd újra a fenti letöltési linkről.

A 0.2.13-as verzióban a saját debuffok (a DoT-ok) ikonjainak mérete a `/mp` panel **Debuff ikonméret** sorában 14 és 32 px között, 1 px-es lépésekben állítható (alapból a korábbi 19 px); az ikonok közti távolság a mérettel együtt nő, és továbbra is 6 ikon fér egy sorba. Az előnézet és a tartalék ikonok azonnal, a Blizzard `AuraContainer` ikonjai `/reload` után veszik fel az új méretet. 32 px-nél egy hatos sor (212 px) túllóghat a névtábla jobb szélén. Az **Alapbeállítások** gomb 19 px-re állítja vissza. A `tools/test_defaults.lua` és az új `tools/test_aura_layout.lua` helyi stubokkal ellenőrzi a mentett érték ellenőrzését, a közös elrendezést és mindkét aura-megjelenítő méretét. Élő kliensen még nem teszteltük.

A 0.2.14-es verzióban sűrű ellenséges csoportban a névtáblák nem csúsznak egymásra, hanem egymás fölé rendeződnek, mint a Blizzard „Stacking Nameplates” módjában. A `/mp` panel új **Névtáblák egymás fölé rendezése** kapcsolója (alapból bekapcsolva, frissítéskor is) belépéskor a `nameplateMotion` kliensbeállítást 1-re, kikapcsolva 0-ra (átfedő) állítja; ez felülírja a Blizzard felület Motion Type beállítását. A Blizzard alap-névtábla méretét (`C_NamePlate.SetNamePlateEnemySize`) akkorára állítja, amekkora az addon kerete a névvel, a debuffsorokkal, a cast sávval, az aggroszöveggel, a raid jellel, a méretaránnyal és a függőleges eltolással együtt (alapbeállítással 262×130), és a keretet a hely közepére igazítja, így a szomszédos névtáblák nem takarják egymást. Ez a gyári névtábla kattintási területét is megnöveli. Kikapcsolva, vagy ha az addon ki van kapcsolva, a Blizzard saját mérete áll vissza; kikapcsolt addonnál a `nameplateMotion` beállításhoz sem nyúl, a Blizzard Motion Type beállítása érvényes. Harc közben a módosítást elhalasztja a harc végéig. A kapcsoló alatti sor mutatja az állapotot, azt is, ha a kliens nem engedi a méretezést. A `tools/test_defaults.lua` és az új `tools/test_stacking.lua` helyi stubokkal ellenőrzi az alapértéket, a CVar írását és halasztását, a méret beállítását és visszaállítását, valamint a keret helyének számítását. Élő kliensen még nem teszteltük.

A 0.2.15-ös verzióban a saját debuff ikonok stackszáma (például a Sunder Armor „4”-e) a Blizzard célpontkeretéhez hasonlóan az ikon jobb alsó sarkában, a cooldown rajzolata és visszaszámlálója fölött látszik. Korábban az ikon jobb felső sarkában állt, a cooldown alatt, így a visszaszámláló eltakarta. A szám körvonalas, mérete az ikonmérettel nő (19 px-es ikonnál 10 px). A `/mp` panel előnézetének első ikonja minta-stackszámot mutat. A `tools/test_aura_layout.lua` helyi stubokkal ellenőrzi a natív és a tartalék ikonok stackszámának keretét, helyét és méretét. Élő kliensen még nem teszteltük.

A 0.2.16-os verzióban a megtámadható ellenséges játékosok (például PvP-jelölt ellenfelek) életerősávja a class színüket kapja (mage kék, rogue sárga, priest fehér stb.), így világ-PvP-ben ránézésre látszik a class. A `/mp` panel új **Ellenséges játékosok class színben** kapcsolója új telepítésnél és frissítéskor bekapcsolva indul; kikapcsolva a korábbi reakciószín (piros vagy sárga) áll vissza. A mobok aggro-, lefoglalt és semleges színe nem változik. A színt a kliens `RAID_CLASS_COLORS` táblájából veszi, ha az elérhető, különben a kilenc klasszikus class beépített színét használja. A `tools/test_class_color.lua` és a `tools/test_defaults.lua` helyi stubokkal ellenőrzi a színválasztást, a hibás vagy ismeretlen class esetét és az alapértéket; élő kliensen még nem teszteltük.

## Hibajelentés

Hibát az [Issues oldalon](https://github.com/zolesz05/PlaterAddon/issues) jelezhetsz. Add meg a kliens és az addon verzióját, a kiválasztott skint és szerepkört, valamint a reprodukálás lépéseit. A `/mp errors`, `/mp auras` és `/mp raid` kimenete, illetve egy képernyőkép segíthet.

## Forrás és csomagolás

A teljes addon a [MotevePlates](MotevePlates/) mappában található. A [részletes leírás](MotevePlates/README.txt) a működésről és a kliens korlátairól további információt tartalmaz. A Barlow és Marcellus betűtípusok SIL Open Font License fájljai a `MotevePlates/Fonts/` könyvtárban szerepelnek. A DoesItDie MIT-licence a `MotevePlates/LICENSE-DoesItDie.txt` fájlban van.

A telepíthető csomagot a `release` GitHub Actions munkafolyamat építi és teszi közzé: a `main` ágra érkező minden pushnál, ha a TOC verziójához még nincs `v<verzió>` tag, lefuttatja a teszteket, elkészíti a `MotevePlates.zip` fájlt, és `v<verzió>` néven kiadást hoz létre belőle. A kiadás leírása a `MotevePlates/README.txt` ELLENŐRZÉS szakaszának adott verzióhoz tartozó bejegyzése. A ZIP nem kerül a repositoryba.

Helyi próbaépítés a repository gyökeréből (alapból a git által figyelmen kívül hagyott `dist/MotevePlates.zip` fájlba ír, a `--out` más helyet ad meg):

```sh
python tools/package_addon.py
python tools/package_addon.py --out /tmp/MotevePlates.zip
```

A DoT-logika, a szintszín, a debuff-idő, a DoT-szín, az alapbeállítások, a kombópontok, a raid target marker és a debuff ikonméret tesztjei Lua 5.1 vagy újabb értelmezővel futtathatók a repository gyökeréből; hiba esetén nem nulla kóddal lépnek ki:

```sh
lua tools/test_dots.lua
lua tools/test_level_color.lua
lua tools/test_aura_timer.lua
lua tools/test_dot_color.lua
lua tools/test_defaults.lua
lua tools/test_combo_points.lua
lua tools/test_raid_marker.lua
lua tools/test_aura_layout.lua
```

A csomagoló ellenőrzi a TOC bejegyzéseit és a ZIP tartalmát; a ZIP minden bejegyzése a `MotevePlates/` mappában van. A `checks` munkafolyamat minden pull requestnél és a `main` ágra érkező pushnál lefuttatja a fenti Lua-teszteket (`lua5.1`), a verzióellenőrzést és egy próbaépítést.

### Verzióemelés

Ha egy pull request a `MotevePlates/` mappában bármit módosít, a verziót emelni kell, különben a `checks` munkafolyamat elbukik. Három helyen kell ugyanaz az `x.y.z` verzió:

- `MotevePlates/MotevePlates.toc`: `## Version: x.y.z`;
- `MotevePlates/README.txt` első sora: `Moteve Plates x.y.z – …`;
- `MotevePlates/README.txt` ELLENŐRZÉS szakasza: egy új, két szóközzel behúzott `  x.y.z:` sor (a bejegyzések időrendben, a legújabb a végén).

Az új verziónak számszerűen nagyobbnak kell lennie az alapág verziójánál (a 0.2.10 nagyobb, mint a 0.2.9). Helyi ellenőrzés:

```sh
python tools/check_version.py
python tools/check_version.py --base origin/main
python tools/check_version.py --notes
python tools/test_check_version.py
```
