# Odgovori

## Zadatak 1

Cassandra eksponira port 9042.

Port 9042 služi za CQL (Cassandra Query Language) komunikaciju između Cassandra baze i klijenata poput cqlsh alata i aplikacijskih drivera.

Cassandra nema web browser sučelje kao Neo4j jer je dizajnirana kao distribuirana NoSQL baza fokusirana na performanse i skalabilnost. Administracija i izvršavanje upita obavljaju se kroz CQL shell ili vanjske alate, a ne kroz ugrađeni web interface.

## Zadatak 2

Izbor partition key-a je kritičan u Cassandri jer određuje kako će se podaci raspodijeliti između čvorova u klasteru. Dobar partition key omogućuje ravnomjernu raspodjelu podataka i brze upite.

Ako svi zapisi imaju isti partition key, svi podaci završavaju u jednoj particiji i na jednom čvoru. To stvara hot partition problem gdje jedan čvor postaje preopterećen, što uzrokuje loše performanse i smanjuje skalabilnost sustava.

## Zadatak 4

Query sa ALLOW FILTERING je problematičan u produkciji jer Cassandra mora skenirati veliki broj particija i zapisa kako bi pronašla odgovarajuće podatke. To uzrokuje veliko opterećenje klastera i loše performanse na velikim tablicama.

Partition key određuje na kojem se čvoru i u kojoj particiji podaci nalaze. Clustering column određuje sortiranje podataka unutar particije i omogućuje range upite. U našoj tablici narudzbe korisnik_id je partition key, a created_at clustering column za sortiranje narudžbi po datumu.

## Zadatak 5

Tombstone u Cassandri je marker koji označava da je podatak obrisan. DELETE ne briše podatak odmah jer Cassandra koristi distribuirani sustav replikacije i mora osigurati da se brisanje propagira na sve čvorove.

Compaction proces kasnije trajno uklanja tombstone i stare podatke nakon određenog vremena. Na taj način Cassandra sprječava vraćanje obrisanih podataka iz zastarjelih replika.

## Zadatak 6

Secondary Index koristi se za jednostavno filtriranje po stupcima koji nisu partition key, posebno kada stupac ima mali broj različitih vrijednosti. Primjer je dostupnost proizvoda gdje često tražimo samo dostupne ili nedostupne proizvode.

Materialized View koristi se kada želimo potpuno novi pristupni obrazac s drugačijim primary key-em. U ovoj vježbi koristili smo Materialized View za efikasno pretraživanje narudžbi po statusu bez ALLOW FILTERING upita.
## Zadatak 7

Constrainti u Cassandri služe za validaciju podataka pri INSERT i UPDATE operacijama. Na taj način baza može spriječiti unos neispravnih vrijednosti poput negativne cijene ili ocjene izvan dozvoljenog raspona.

CHECK constrainti provjeravaju pravila integriteta nad stupcima, dok DESCRIBE naredbe omogućuju pregled sheme, primary key-eva, indexa i Materialized View objekata unutar keyspace-a.

## Završni zadatak — Online tečajevi

Za platformu online tečajeva Cassandra bi bila bolji izbor od PostgreSQL-a kada sustav ima vrlo velik broj korisnika i veliki write throughput, primjerice milijune upisa, pregleda lekcija i događaja dnevno. Cassandra je pogodna za globalno distribuirane aplikacije gdje korisnici pristupaju sustavu iz različitih regija i gdje je važna visoka dostupnost.

Partition key dizajn omogućuje vrlo brze upite po studentu ili tečaju bez skupih JOIN operacija. Cassandra također dobro podržava TTL funkcionalnost, što je korisno za trial pristupe koji automatski ističu nakon određenog vremena.

PostgreSQL bi bio bolji izbor za kompleksne relacijske upite i strogu ACID konzistentnost, ali bi teže skalirao horizontalno kod ogromnog volumena pisanja. Cassandra je optimizirana za distribuirano pisanje i kontinuirani rad bez jednog centralnog čvora.

Tablica upisi koristi student_id kao partition key jer je najčešći pristupni obrazac dohvat svih tečajeva određenog studenta. Tablica lekcije koristi tecaj_id kao partition key i redni_broj kao clustering column kako bi lekcije bile efikasno sortirane po redoslijedu izvođenja.