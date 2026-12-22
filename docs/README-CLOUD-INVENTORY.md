![cdk-project: Cest](https://img.shields.io/badge/CSA--CEST-INSTALLATION--INSTRUCTIONS-blue?style=for-the-badge)

---

<img alt="cloudquery" height="" src="../img/cq.png" width="300"/>

**An open-source cloud asset inventory powered by SQL.**

CloudQuery extracts, transforms, and loads your cloud assets into PostgresSQL tables. 
It enables you to assess, audit, and monitor the configurations of your cloud assets.

CloudQuery key use-cases and features:

- **Search**: Use standard SQL to find any asset based on any configuration or relation to other assets.
- **Visualize**: Connect CloudQuery standard PostgreSQL database to your favorite BI/Visualization tool such as Grafana, QuickSight, etc...
- **Policy-as-Code**: Codify your security & compliance rules with SQL as the query engine.


# CloudQuery installation on OSX

[Getting Started with CloudQuery on AWS](https://docs.cloudquery.io/docs/getting-started/getting-started-with-aws)

```hcl
osx:        brew install cloudquery/tap/cloudquery
            [upgrade: brew upgrade cloudquery]
terminal:   cloudquery init aws
docker:     https://www.docker.com/products/docker-desktop/
docker:     docker run --name cloudquery_postgres -p 5432:5432 -e POSTGRES_PASSWORD=pass -d postgres
aws:        configure aws profiles in the cloudquery.yml:
            providers:
            - name: "aws"
            configuration:
            accounts:
            - name: "<YOUR_ID>"
            local_profile: "myprofile"
terminal:   cloudquery fetch
docker:     docker exec -it cloudquery_postgres psql -U postgres
query:      SELECT * FROM aws_ec2_images;
optional:   postgress db connection in Intellij or use pgAdmin https://www.pgadmin.org/download/
postgres:   https://www.postgresql.org/
app:        POSTGRES_HOME=/Applications/Postgres.app/Contents/Versions/latest export
path:       PATH=${POSTGRES_HOME}/bin:${PATH}
version:    psql --version

aws schema: https://hub.cloudquery.io/providers/cloudquery/aws/latest/schema
```

<img alt="cloudquery database" height="" src="../img/cloudquery_db.png" width="1200"/>
        

---


## To use Grafana dashboards:

```hcl
Execute this query in your postgres DB to add the aws_resources view (always check cq for the lstest!).
        
DROP VIEW IF EXISTS aws_resources;
do $$
declare
tbl text;
strSQL text = '';
begin
-- iterate over every table in our information_schema that has an `arn` column available
FOR tbl IN SELECT table_name from information_schema.columns where table_name like 'aws_%s' and COLUMN_NAME = 'account_id'
intersect
select table_name from information_schema.columns where table_name like 'aws_%s' and COLUMN_NAME = 'arn'
LOOP
-- UNION each table query to create one view
IF NOT (strSQL = ''::text) THEN
strSQL = strSQL || ' UNION ALL ';
END IF;
-- create an SQL query to select from table and transform it into our resources view schema
strSQL = strSQL || format('select  cq_id,  cq_meta, %L as cq_table, account_id, %s as region, arn, %s as tags,
COALESCE(%s, (cq_meta->>''last_updated'')::timestamp) as fetch_date
FROM %s', tbl,
CASE WHEN EXISTS (SELECT 1 FROM information_schema.columns WHERE column_name='region' AND table_name=tbl) THEN 'region' ELSE E'\'unavailable\'' END,
CASE WHEN EXISTS (SELECT 1 FROM information_schema.columns WHERE column_name='tags' AND table_name=tbl) THEN 'tags' ELSE '''{}''::jsonb' END,
CASE WHEN EXISTS (SELECT 1 FROM information_schema.columns WHERE column_name='fetch_date' AND table_name=tbl) THEN 'fetch_date' ELSE 'NULL::timestamp' END,
tbl);
END LOOP;
execute format('CREATE VIEW aws_resources AS (%s)', strSQL);
end $$;

Example:
Set DSN to your PostgreSQL populated by CloudQuery:
export DSN=postgres://postgres:pass@localhost:5432/postgres
Execute CIS V1.2.0 Policy
psql ${DSN} -f  ./foundational_security/policy.sql
psql ${DSN} -f  ./cis_v1.2.0/policy.sql
          [optional: Add the CloudQuery postgres DB as a data source to your IDE].

Inside Grafana add the CloudQuery postgres DB as a data source to Grafana.
Import the dashboards: dashboards/grafana/aws_asset_inventory.json into Grafana.

```

![cloudquery dashboard](../img/cloudquery_grafana.png)

---

<img alt="grafana" height="50" src="../img/grafana.png"/>

**Operational observability dashboards for your data.**

[Getting Started with Grafana on Docker](https://grafana.com/docs/grafana/next/setup-grafana/installation/docker/)

```hcl
To use dashboards with CloudQuery configure a Grafana Docker image
Run Grafana container with persistent storage (recommended)
        
docker volume create grafana-storage

Start grafana
docker run -d -p 3000:3000 -e "GF_LOG_MODE=console file" --name=grafana -v grafana-storage:/var/lib/grafana grafana/grafana-oss

Optional, run Grafana container using bind mounts:
mkdir -p data 
chmod -Rv 775 data
find userId: id -u
ID=$(id -u) 

Start grafana with your user id and using the data folder:
You can configure shared paths from Docker -> Preferences -> Resources -> File Sharing.
docker run -d --user $ID --volume "$PWD/data:/var/lib/grafana" -p 3000:3000 grafana/grafana-oss
docker run -ti --user root --volume "grafana-storage" --entrypoint bash grafana/grafana-oss
        
in the container you just started:
chown -R root:root /etc/grafana
chmod -R a+r /etc/grafana
chown -R grafana:root /var/lib/grafana
chown -R grafana:root /usr/share/grafana
        
Run Grafana:        
Sign in to Grafana
Open your web browser and go to http://localhost:3000/.
Enter admin for the username and password.
You will see a prompt to change the password.
Click OK and change your password.
Set up your db connection with postgres and use this connection string: host.docker.internal:5432

---
        
These hard-coded settings can only be overridden using env variables and not in grafana.ini:
GF_PATHS_CONFIG   	    /etc/grafana/grafana.ini
GF_PATHS_DATA	        /var/lib/grafana
GF_PATHS_HOME	        /usr/share/grafana
GF_PATHS_LOGS	        /var/log/grafana
GF_PATHS_PLUGINS	    /var/lib/grafana/plugins
GF_PATHS_PROVISIONING	/etc/grafana/provisioning        
        
---
        
Example setting admin password:
A secret gets mapped into /run/secrets/<name of secret>
Use the configuration options in conf/grafana.ini 
and set GF_<SectionName>_<KeyName>__FILE to the path of the file holding the secret.
Example:
Admin password secret: /run/secrets/admin_password
Environment variable: GF_SECURITY_ADMIN_PASSWORD__FILE=/run/secrets/admin_password
        
---

Configure AWS credentials for getting Cloudwatch data:

docker run -d -p 3000:3000 --name=grafana
-e "GF_AWS_PROFILES=default" \
-e "GF_AWS_default_ACCESS_KEY_ID=<HERE>" \
-e "GF_AWS_default_SECRET_ACCESS_KEY=<HERE>" \
-e "GF_AWS_default_REGION=eu-west-1" \

-e "GF_AWS_PROFILES=admin-144590576402-csa-css-build" \
-e "GF_AWS_default_ACCESS_KEY_ID=<HERE>" \
-e "GF_AWS_default_SECRET_ACCESS_KEY=<HERE>" \
-e "GF_AWS_default_REGION=eu-west-1" \
grafana/grafana-oss

---

Which OS: 'grep NAME /etc/*-release'
        
Grafana CLI commands:
grafana-cli -v
grafana-cli plugins list-remote
grafana-cli plugins ls
grafana-cli plugins install <plugin-id>
grafana-cli plugins update-all
grafana-cli admin
grafana-cli admin reset-admin-password <new password>
encrypt-datasource-passwords

```

---

<img alt="docker" height="85" src="../img/docker.png"/>

**The fastest way to containerize applications.**

```hcl
Commands to clean up stop and start Docker, use at your own risk!
        
docker ps -a -q | xargs docker kill 
docker ps -a -q | xargs docker rm 
docker network prune -f 
docker system prune -f 
docker volume prune -f
docker container kill
        
remove container:  
docker rm f6804f971443909a171e2231b003875543efb689ff68886edc63876285b56065
remove image: docker rmi cd0f3efb1eb1
rename container: docker rename CONTAINER NEW_NAME
List containers: docker ps
Inspect: docker inspect
        
launchctl list | grep docker
launchctl kill all Docker
open /Applications/Docker.app
docker ps -a
docker images
docker restart grafana
docker help

Use docker compose to restart Grafana.
Configure a docker-compose.yml file.
Start the Grafana server:
docker compose up
Restart:
docker compose restart grafana

```

---

## Build Your Custom Grafana Docker Image

**Build your own customized image that includes extras.**

```hcl
In the Grafana GitHub repository there is a folder called packaging/docker/custom/
It includes a Dockerfile that can be used to build a custom Grafana image. 
https://github.com/grafana/grafana/blob/main/packaging/docker/custom/Dockerfile
It accepts GRAFANA_VERSION, GF_INSTALL_PLUGINS, and GF_INSTALL_IMAGE_RENDERER_PLUGIN as build arguments.

Build with pre-installed plugins
If you need to specify the version of a plugin, you can add it to the GF_INSTALL_PLUGINS build argument. 
Otherwise, the latest will be assumed. 
For example: --build-arg "GF_INSTALL_PLUGINS=grafana-clock-panel 1.0.1,grafana-simple-json-datasource 1.3.5"
Another example: --build-arg "GF_INSTALL_IMAGE_RENDERER_PLUGIN=true"

Example of how to build and run:

cd docker/custom
docker build \
--build-arg "GRAFANA_VERSION=latest" \
--build-arg "GF_INSTALL_PLUGINS=grafana-clock-panel,grafana-piechart-panel,grafana-polystat-panel,grafana-worldmap-panel" \
--build-arg "GF_INSTALL_IMAGE_RENDERER_PLUGIN=true" \
-t grafana-custom -f Dockerfile . || exit

Run:
docker run -d -p 3000:3000 -e "GF_LOG_MODE=console file" --name=grafana -v grafana-storage:/var/lib/grafana grafana/grafana-oss
Open your preferred web browser and browse to http://localhost:3000/.
Enter 'admin' for the username and password.
You will see a prompt to change the password.
Click OK and change your password.   
```

---

# Steampipe installation on OSX
<img alt="steampipe" src="../img/steampipe.png" width="400"/>

[Getting Started with SteamPipe on AWS](https://steampipe.io/docs)

# SteamPipe installation on OSX

**Steampipe exposes APIs and services as a relational database which gives you the ability for writing SQL-based queries to explore your data.**
**SteamPipe Mods extend Steampipe's capabilities with dashboards, reports, and controls built with simple HCL.**

```hcl
Install Steampipe:
- brew tap turbot/tapbrew
- install steampipe
- steampipe -v (check if steampipe is on your sytem now, version)
- steampipe plugin install steampipe
- steampipe query "select name from steampipe_registry_plugin;" (to show all available plugins)
        
For AWS:
- steampipe plugin install aws
  - creates a config file (~/.steampipe/config/aws.spc) with your (optional) params.
  - all options are commented out, region and creds are resolved like AWS CLI does.
- run "aws ec2 describe-vpcs" if you get a nice table with your vpc info you're good.
- steampipe query (starts the steampipe shell).
- run .table (to list all available tables).
- run .inspect "table_name" to see what's in the table'.
- now get some queries going "select * from <table>"

```

![steampipe tables](../img/steampipe_tables.png)


## View Dashboard

```hcl
Steampipe plugins provide an easy way to query your configuration.
Steampipe mods allow you to create and share dashboards, reports, and controls.

Steampipe dashboards:
first clone the repo:
git clone https://github.com/turbot/steampipe-mod-aws-insights.git

cd steampipe-mod-aws-insights
steampipe dashboard

Dashboards (mods)
- git clone https://github.com/turbot/steampipe-mod-aws-insights.git
- cd steampipe-mod-aws-insights
- aws iam generate-credential-report
- steampipe dashboard
- the dashboard interface is launched in a new browser window at https://localhost:9194. 
```

![steampipe dashboards](../img/steampipe_dashboard.png)

---

<img alt="resoto" src="../img/resoto.png" width="200"/>

[Getting Started with Resoto on AWS](https://resoto.com/docs/getting-started)

# Resoto installation on OSX

```hcl
You can choose from 3 install options: Docker, Python or Kubernetes. This is for Docker.
        
git clone https://github.com/someengineering/resoto.git
cd resoto
git checkout tags/2.3.2
docker compose up -d
docker compose run --rm resotoshell (start the resoto shell)
    [update: docker compose up -d]
```

<img alt="resoto shell" src="../img/resoto_shell.png" width="800"/>

```hcl 
config edit resoto.worker
add 'aws' to the list of collectors
bind mount .aws:
docker run -d -it --name --mount type=bind,source=$HOME/.aws/,target=/home/resoto/.aws,readonly 5cc06f0dc63e:latest
        
Configure your AWS provider connection:
resoto shell: config edit resoto.worker
        
add aws to the config:
resotoworker:

# List of collectors to run
collector:
- 'aws'

Example search for a resource in the shell:
search "<search term here>"

Collected data is stored in a graph db.
```       

<img alt="resoto graph db" src="../img/resoto_graph_db.png" width="800"/>
        
```hcl
Connection properties for the ArangoDB can be found in the dockerV2 directory:
http://localhost:8529/_db/resoto/_admin/aardvark/index.html#login

```

---

## Technical Information

 * Grafana Open Source edition: grafana/grafana-oss: version 9.xx.
 * OS Image: Alpine Linux 3.15, see: https://docs.alpinelinux.org/user-handbook/0.1a/index.html.
 * Plugins: grafana-simple-json-datasource, grafana-image-rendering-plugin, grafana-piechart-panel.
 * Docker extensions: Snyk Container Scanning, Logs Explorer, Disk Usage.
 * Postgres DB version: 14.4
 * Postgres driver version: 42.4.0
 * OS Image: Debian Linux 11
