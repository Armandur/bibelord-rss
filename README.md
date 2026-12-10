# Bibelord RSS

Tjänsten visar Dagens bibelord som RSS på `/rss.xml` och som widget på `/widget`.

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
