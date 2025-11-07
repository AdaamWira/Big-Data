# Praktikum Cassandra

## Instalasi Docker
```
docker run --name cassandra -d -p 9042:9042 cassandra:latest
docker exec -it cassandra cqlsh
```

## Query dasar
```
CREATE KEYSPACE praktikum WITH replication = {'class': 'SimpleStrategy', 'replication_factor': 1};
CREATE TABLE mahasiswa (nim text PRIMARY KEY, nama text, jurusan text);
INSERT INTO mahasiswa (nim, nama, jurusan) VALUES ('12345', 'Budi', 'Informatika');
SELECT * FROM mahasiswa;
```
