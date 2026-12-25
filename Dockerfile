FROM liquibase/liquibase:4.32
RUN lpm add mysql --global
COPY changelog-master.xml /liquibase/changelog/changelog-master.xml
COPY migrations/ /liquibase/changelog/migrations/
WORKDIR /liquibase
