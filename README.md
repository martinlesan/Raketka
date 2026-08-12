# Raketka

Raketka je moje vlastní 2D hra vytvořená v enginu Godot 4 pomocí GDScriptu. Hráč ovládá vesmírnou loď, těží suroviny z asteroidů a zároveň se musí bránit postupným vlnám nepřátel.

Projekt je stále ve vývoji, ale obsahuje funkční základní herní cyklus a hra je v současné podobě hratelná.

## Hlavní funkce

* Ovládání vesmírné lodi
* Těžba asteroidů
* Soubojový systém a několik typů zbraní
* Vlny nepřátel
* AI nepřátel
* Systém upgradů
* Základní herní menu

## AI a GOAP

Jednou z technicky nejnáročnějších částí projektu je vlastní implementace **GOAP (Goal-Oriented Action Planning)** systému pro rozhodování AI.

Systém jsem navrhl modulárně tak, aby bylo možné vytvářet různé cíle a akce AI a kombinovat je bez nutnosti vytvářet pevně dané sekvence chování.

Implementace GOAP byla jednou z částí projektu, na které jsem se nejvíce naučil pracovat s návrhem komplexnějších herních systémů a jejich rozdělením do samostatných komponent.

## Použité technologie

* Godot 4
* GDScript

## Grafika, hudba a zvuk

Veškerý obsah hry jsem vytvořil samostatně.

* Vlastní 2D grafika
* Vlastní soundtrack
* Vlastní sound design
* Programování herních systémů a AI

## Ukázky ze hry

![Ukázka ze hry](screenshots/gameplay.png)

![Particle efekty](screenshots/flying.png)

![Raketa v letu](screenshots/rocket.png)

## Stav projektu

Projekt je stále ve vývoji. V současné verzi je implementovaný základní herní cyklus a hra je hratelná.

## Spuštění

Zdrojový projekt je vytvořen pro **Godot 4.3**.

Pro otevření zdrojového projektu:

1. Nainstalujte Godot 4.3.
2. Stáhněte nebo naklonujte tento repozitář.
3. Otevřete soubor `project.godot` v Godotu.

Hotovou spustitelnou verzi hry pro Windows lze stáhnout v sekci **Releases** tohoto repozitáře.
