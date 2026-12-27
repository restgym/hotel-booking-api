#!/usr/bin/env bash
# Starts Hotel Booking API in RESTgym: see /infrastructure/api/restgym-api.sh

source /infrastructure/api/restgym-api.sh
source /infrastructure/api/restgym-mysql.sh

RESTGYM_PROXY_SCRIPTS=(/api/scripts/auth.py)

# MySQL, with the database created when the image is built (database/init.sh)
restgym_start_mysql

restgym_run_api 8080 \
    java -javaagent:/infrastructure/jacoco/org.jacoco.agent-0.8.12-runtime.jar=includes=*,output=tcpserver,port=12345,address=127.0.0.1 \
        -Dfile.encoding=UTF-8 \
        "-Dspring.datasource.url=jdbc:mysql://127.0.0.1:3306/hotel_booking?useSSL=false&allowPublicKeyRetrieval=true" \
        -Dspring.datasource.username=root \
        -Dspring.datasource.password=very-secret-password \
        -Dapp.jwt.secret=very-secret-jwt-key-1234567890abcdef \
        -jar /api/hotel-booking-api.jar
