# Praktikum MongoDB

## Instalasi MongoDB
```
docker run -d -p 27017:27017 --name mongo mongo:latest
docker exec -it mongo mongosh
```
## Query dasar
```
use praktikum
db.mahasiswa.insertOne({ nim: "12345", nama: "Andi", jurusan:"Informatika" })
db.mahasiswa.find()
```
