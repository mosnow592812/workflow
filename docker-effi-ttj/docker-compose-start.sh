docker volume prune -f
docker network create "effi-external-net"
docker-compose build
docker-compose up
docker-compose start
