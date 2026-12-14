docker run --rm \
  -v devops-learn-jenkins_pgdata:/var/lib/postgresql/data \
  -v "$(pwd)":/backup \
  alpine sh -c "rm -rf /var/lib/postgresql/data/* /var/lib/postgresql/data/.[!.]* && tar -xzf /backup/pgdata-backup.tar.gz -C /var/lib/postgresql/data"