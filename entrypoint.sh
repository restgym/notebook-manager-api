#!/usr/bin/env bash
# Starts NoteBook Manager in RESTgym: see /infrastructure/api/restgym-api.sh

source /infrastructure/api/restgym-api.sh
source /infrastructure/api/restgym-mysql.sh

# MySQL, with the database created when the image is built (database/init.sh); at its start, the API creates its table
# (Hibernate) and inserts its sample data (InitiateDatabaseRecords), as in the original repository
restgym_start_mysql

restgym_run_api 8080 \
    java -javaagent:/infrastructure/jacoco/org.jacoco.agent-0.8.12-runtime.jar=includes=*,output=tcpserver,port=12345,address=127.0.0.1 \
        -Dfile.encoding=UTF-8 \
        -Dserver.port=8080 \
        "-Dspring.datasource.url=jdbc:mysql://localhost:3306/notebook_manager?createDatabaseIfNotExist=true&useSSL=false&allowPublicKeyRetrieval=true" \
        -Dspring.datasource.username=root \
        -Dspring.datasource.password=root123 \
        -jar /api/notebook-manager-api.jar
