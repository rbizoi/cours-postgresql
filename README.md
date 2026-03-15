# Docker PostgreSQL (seul) + init SQL + chargement d'un fichier côté serveur

## Principe
- Les scripts dans `./init` sont montés dans `/docker-entrypoint-initdb.d` et sont exécutés **uniquement**
  au **premier démarrage** (quand le volume est vide).

## Démarrage
```bash
docker compose up -d
```

## Import
```bash
docker exec -it cours-postgres pg_restore -U stagiaire -d cours --no-owner --no-privileges --no-tablespaces --clean --if-exists /srv/backup/export_cours.backup.backup
```


## Tester
```bash
docker exec -it cours-postgres psql -U stagiaire -d cours -c "SELECT * FROM stagiaire.categories;"
```

## Rejouer l'init + recharger le CSV
```bash
docker compose down -v
docker compose up -d
```
