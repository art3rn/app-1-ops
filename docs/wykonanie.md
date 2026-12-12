# Pipeline 1–9 — opis wykonania

Źródło: https://porzuczek.pl/board/26DIMN5205/4hbgjqnad4fcnd, sekcja Pipeline.

1. Uruchomiono osobny Jenkins 2.580.1 z JDK 25 na macOS, pod adresem http://localhost:8080/. Ukończono kreator, instalację sugerowanych wtyczek i przejście jako admin. Plik WAR zweryfikowano sumą SHA-256 z oficjalnego serwera. Dane tego serwera są w osobnym katalogu, poza repozytorium.
2. Utworzono nowe publiczne repozytorium `art3rn/app-1-ops` z README. Początkowy `Jenkinsfile` zawierał Build, Test i Deploy zgodnie z przykładem spod lupy.
3. Utworzono `DIM-PIPELINE-1-9` jako Pipeline script from SCM. Git: `https://github.com/art3rn/app-1-ops.git`, gałąź `*/main`, ścieżka `Jenkinsfile`, bez danych uwierzytelniania do publicznego repozytorium. Build #2: SUCCESS.
4. Zapisano parametry `GREETING` (string, domyślnie Hello) i `BRANCH` (choice: master, dev) oraz etap Example.
5. Build #3: SUCCESS z Hello/master. Dodatkowy build #4: SUCCESS z Cześć/dev.
6. Dodano `DEPLOY` (boolean, domyślnie true). Etap Deploy ma `when { expression { params.DEPLOY } }`.
7. Sprawdzono wykonanie i pominięcie etapu Deploy; szczegółowe wyniki znajdują się w manifest.json i logach.
8. Dodano krok Git dla `https://github.com/PeterPorzuczek/TimeRiddle.git`, gałąź master. Kod jest pobierany do podkatalogu TimeRiddle, co zachowuje osobno pliki własnego repozytorium.
9. Końcowy build SCM i commit TimeRiddle są udokumentowane w manifest.json oraz logu końcowego uruchomienia.

`BRANCH` służy do demonstracji parametru w Example, zgodnie z zadaniem 4. Nie wybiera gałęzi Jenkinsfile ani TimeRiddle. Własny Jenkinsfile jest pobierany z main; TimeRiddle z master.

Build, Test i Deploy wykonują komunikaty echo z ćwiczenia. Ćwiczenie nie zawiera kompilacji, testów aplikacji ani wdrożenia na zewnętrzny serwer.

Pierwszy build #1 zakończył się błędem konfiguracji środowiska Gita (`GIT_CONFIG_VALUE_0`). Po uruchomieniu nowego procesu Jenkinsa bez odziedziczonych zmiennych `GIT_CONFIG_*`, build #2 przeszedł. Pełna historia została zachowana.
