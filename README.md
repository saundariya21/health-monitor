# Server Health Monitor

Bash script that monitors disk and memory usage, counts errors in a log file and warns when disk or memory usage is above 80%.
Can be scheduled hourly with cron

## How to run 
```
chmod 755 health.sh
./health.sh
```
## Run with Docker

```
docker build -t health-monitor .
docker run --rm health-monitor
```
