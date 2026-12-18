

Harjoituksen tavoitteena oli automatisoida AWS pilviympäristön luominen Terraformin avulla sekä asentaa Docker ja käynnistää verkkosovellus automaattisesti EC2 palvelimella.


Terraformilla loin seuraavat AWS resurssit:

VPC (10.0.0.0/16)
Julkinen aliverkko (10.0.1.0/24)
Internet Gateway
Route Table
Route Table Association
Security Group
Ubuntu EC2-instanssi (t3.micro)

Security Groupissa sallin HTTP liikenteen porttiin 80 ja rajasin SSH yhteyden porttiin 22 omaan IP osoitteeseeni. Ulosmenevä liikenne sallittiin kokonaan.

EC2 instanssin käynnistyessä cloudinit päivittää pakettiluettelon, asentaa dockerin, käynnistää docker palvelun ja lataa verkkosovelluksen docker hubista. Lopuksi sovellus käynnistetään docker kontissa.


Hyödynsin aikaisemmassa docker harjoituksessa 2.5 tekemääni docker kuvaa.

Sovelluksessa käyttäjä voi painaa painiketta, jolloin painalluksen ajankohta tallentuu SQLite tietokantaan.

Rakensin Docker kuvan uudelleen linux/amd64-arkkitehtuurille, koska käytössäni oleva Mac käyttää ARM64-arkkitehtuuria ja AWS:n t3.micro-instanssi käyttää x86-64-arkkitehtuuria.

Julkaisin kuvan Docker Hubiin ja korvasin esimerkissä käytetyn Nginx-kuvan omalla Docker-kuvallani.

Docker-kuva: `r3n5/rails-aws:v1`
Palvelimen portti: 80
Kontin portti: 3000

(https://hub.docker.com/r/r3n5/rails-aws)



Alustin Terraform projektin ja tarkistin konfiguraation toimivuuden ennen AWS-resurssien luomista.

Käyttöönotossa käytin seuraavia komentoja:

- `terraform init`
- `terraform fmt`
- `terraform validate`
- `terraform plan`
- `terraform apply`

Terraform loi onnistuneesti seitsemän aws resurssia ja tulosti muun muassa palvelimen julkisen ip osoitteen sekä verkkosovelluksen osoitteen.

Kuva löytyy @kuvat


Avasin verkkosovelluksen selaimessa terraformin tulostaman julkisen ip osoitteen avulla.

Testasin sovelluksen toimintaa painamalla Create Press painiketta. Sovellus tallensi painalluksen ajankohdan ja näytti ilmoituksen onnistuneesta tallennuksesta.

kuva löytyy @kuvat

Lopetus:

Testauksen jälkeen poistin kaikki seitsemän terraformilla luotua aws resurssia komennolla `terraform destroy`.


1. Mitä hyötyjä Infrastructure as Code tuo verrattuna käsin tehtäviin asennuksiin?

Infrastructure as Code nopeuttaa ympäristön rakentamista ja vähentää käsin tehtävien virheiden mahdollisuutta. Saman ympäristön voi luoda uudelleen samalla koodilla. Lisäksi muutoksia voidaan seurata versionhallinnan avulla.

2. Mitkä osat ympäristöstä automatisoitiin?

Terraformilla automatisoitiin verkkoympäristön, reitityksen, Security Groupin ja EC2-instanssin luominen. Cloud-initin avulla automatisoitiin Dockerin asentaminen, Docker-kuvan lataaminen ja verkkosovelluksen käynnistäminen.

3. Mitä tapahtuu Terraform State -tiedostossa?

Terraform tallentaa State-tiedostoon tiedot hallitsemistaan resursseista ja niiden tunnisteista. Näiden tietojen avulla Terraform pystyy yhdistämään koodissa määritetyt resurssit AWS:ssä oleviin resursseihin ja selvittämään, mitä muutoksia tarvitaan.

4. Millaisia riskejä liittyy Terraform State -tiedoston hallintaan?

Statetiedosto voi sisältää arkaluontoisia tietoja, joten sitä ei tule julkaista GitHubissa. Tiedoston katoaminen tai vioittuminen voi vaikeuttaa resurssien hallintaa. Myös usean käyttäjän samanaikaiset muutokset voivat aiheuttaa ongelmia. Riskejä voidaan vähentää käyttöoikeuksilla, varmuuskopioinnilla ja tiedoston lukituksella.

5. Miten tämä harjoitus liittyy DevOps- ja CI/CD-ajatteluun?

Harjoituksessa infrastruktuurin luominen ja sovelluksen käyttöönotto automatisoitiin. Sama toteutus voidaan myöhemmin yhdistää GitHub Actionsiin, jolloin Docker-kuvan rakentaminen, julkaiseminen Docker Hubiin ja infrastruktuurin hallinta voidaan toteuttaa automaattisena julkaisuprosessina.