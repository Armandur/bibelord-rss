# Bibelord RSS

Tjänsten visar Dagens bibelord som RSS på `/rss.xml` och som widget på `/widget`.

## Färg och typsnitt på widgeten

Välj bakgrund med `?farg=<namn>`. Widgeten använder beige om parametern saknas
eller har ett tomt eller okänt värde.

| `farg` | Bakgrund | Text som standard |
| --- | --- | --- |
| `beige` | `#FFEBE1` | Svart |
| `rosa` | `#FFC3AA` | Svart |
| `vinrod` | `#7D0037` | Beige |
| `ljuslila` | `#CDC3FF` | Svart |
| `ljusgron` | `#BEE1C8` | Svart |
| `morklila` | `#412B72` | Beige |
| `morkgron` | `#00554B` | Beige |

Lägg till `&text=vit` för vit text på vinröd, mörklila eller mörkgrön bakgrund.
På ljusa bakgrunder behåller widgeten svart text.
Exempel på en adress med vit text är `/widget?farg=vinrod&text=vit`.

Välj `?typsnitt=dm` för versen i DM Sans Regular och hänvisningen i Spectral Italic.
Med `?typsnitt=spectral` visar widgeten både versen och hänvisningen i Spectral.
Widgeten använder också Spectral om parametern saknas eller har ett tomt eller okänt värde.
Du kan kombinera typsnitt och färg, till exempel `/widget?farg=vinrod&text=vit&typsnitt=dm`.

## Bygg och publicering

GitHub Actions kör proven vid pull requests och pushar till `main`.
När proven passerar på en push till `main` bygger GitHub Actions imagen för `linux/amd64`.
Bygget publicerar `ghcr.io/armandur/bibelord-rss` med taggarna `main` och `sha-<kort>`.
Den senare taggen innehåller de första sju tecknen i commitens SHA.

Gör GHCR-paketet publikt i paketets inställningar på GitHub efter den första publiceringen.
Då kan servern hämta imagen utan inloggning.

## Hitta digesten

Öppna byggets sammanfattning under **Actions** på GitHub.
Under **Publicerad image** finns hela referensen `ghcr.io/armandur/bibelord-rss@sha256:…`.
Använd den referensen när du anger vilken image servern ska köra.

Du kan också slå upp digesten från en viss commit med Docker Buildx.
Byt ut `abcdef0` mot den korta SHA:n och läs fältet `Digest` i svaret.

```sh
docker buildx imagetools inspect ghcr.io/armandur/bibelord-rss:sha-abcdef0
```
