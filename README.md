# app-1-ops — Pipeline 1–9

Wykonanie ćwiczeń z [tablicy DevOps i mikrousługi](https://porzuczek.pl/board/26DIMN5205/4hbgjqnad4fcnd), sekcja **Pipeline**.

Nowe publiczne repozytorium i osobny Jenkins 2.580.1 na macOS. Właściwe zadanie: [DIM-PIPELINE-1-9](http://localhost:8080/job/DIM-PIPELINE-1-9/). Adres localhost działa na komputerze, na którym uruchomiono Jenkinsa.

| Zadania | Wykonanie i potwierdzenie |
| --- | --- |
| 1 | Uruchomienie Jenkinsa, kreator instalacji, sugerowane wtyczki i admin |
| 2–3 | Publiczne repo z README i początkowym Jenkinsfile; Pipeline from SCM; build #2 SUCCESS |
| 4–5 | GREETING string i BRANCH choice; #3 Hello/master oraz #4 Cześć/dev — SUCCESS |
| 6–7 | DEPLOY boolean i warunek when; #5 true wykonuje Deploy, #6 false pomija Deploy — SUCCESS |
| 8–9 | Pobranie TimeRiddle z master do podkatalogu; #7 SUCCESS, commit 4d101c5765c985069e0a4b04aeec36425b120e6f |

## Pliki i dowody

- [Końcowy Jenkinsfile](Jenkinsfile) zachowuje wszystkie parametry i krok Git.
- Wersje kolejnych ćwiczeń: [zadanie 2](wersje/Jenkinsfile-zadanie-2), [4](wersje/Jenkinsfile-zadanie-4), [6](wersje/Jenkinsfile-zadanie-6), [8](wersje/Jenkinsfile-zadanie-8).
- [Opis zadań 1–9](docs/wykonanie.md), [konfiguracja zadania SCM](jenkins-job.xml).
- [Manifest rzeczywistych buildów](wyniki/manifest.json), [walidacja wszystkich wersji](wyniki/walidacja.json).
- Logi: [#1](wyniki/build-1.txt), [#2](wyniki/build-2.txt), [#3](wyniki/build-3.txt), [#4](wyniki/build-4.txt), [#5](wyniki/build-5.txt), [#6](wyniki/build-6.txt), [#7](wyniki/build-7.txt).

Historia zawiera nieudaną próbę #1: proces Jenkinsa odziedziczył błędne zmienne środowiskowe Gita. Po poprawieniu uruchamiania build #2 i kolejne zakończyły się SUCCESS. W publicznych logach lokalne ścieżki zastąpiono oznaczeniami `${JENKINS_HOME}`, `${WORKSPACES}` i `${PIPELINE_DIR}`.

## Odtworzenie

1. Uruchom Jenkins 2.580.1 z JDK 25 (wersja użyta w tych ćwiczeniach) i wtyczkami Pipeline oraz Git. Skonfiguruj logowanie w kreatorze.
2. Utwórz nowy Pipeline: **Pipeline script from SCM**, SCM **Git**, URL `https://github.com/art3rn/app-1-ops.git`, Branch `*/main`, Script Path `Jenkinsfile`. Publiczny odczyt HTTPS nie wymaga tokenu ani SSH. Wzór konfiguracji: `jenkins-job.xml`.
3. Uruchom pierwszy build, aby Jenkins odczytał definicje parametrów. Następnie wybierz **Build with Parameters** i ustaw GREETING, BRANCH oraz DEPLOY. Dla DEPLOY=false etap Deploy zostanie pominięty.

`BRANCH` jest parametrem komunikatu Example zgodnie z ćwiczeniem, nie przełącza gałęzi Jenkinsfile ani TimeRiddle. Własny kod jest pobierany z main, TimeRiddle z master.

Etapy Build, Test i Deploy zawierają demonstracyjne echo z zadania. Nie wykonują kompilacji, testów aplikacji ani wdrożenia na zewnętrzny serwer. Repozytorium nie zawiera haseł, tokenów, kluczy ani danych JENKINS_HOME.
