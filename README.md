## 3.1 How to build images

Use command:
```commandline
sudo docker build -t alpine-nc .
```
where: 
    - -t - 
    - alpine-nc is name of Docker-image name

## 3.2 Now to create network

Use command:
```commandline
sudo docker network create non-default_brigth-network
```
where: 
    - non-default_brigth-network - is custom bright-net

Possible to verify that the net created by command:
```commandline
sudo docker network ls
```
Expected result:
```commandline
NETWORK ID     NAME                     DRIVER    SCOPE
...
c21274c552cb   non-default-bright-net   bridge    local
...
```

## 3.3. How to run containers

Before run server and client containers need verify that client and server shell scrips have executable permissions.
```
-rwxrwxr-x  ... client.sh*
-rwxrwxr-x  ... server.sh*
```
If not use the following command:
```commandline
sudo chmod +x client.sh
sudo chmod +x server.sh
```

To run server container by command:
```commandline
sudo docker run -it --rm 
    --name server \
   --network non-default-bright-net \
   -v "$(pwd)":/scripts alpine-nc  \
   sh /scripts/server.sh
```

To run client container by command:
```commandline
sudo docker run -it --rm \ 
    --name client \
    --network non-default-bright-net \
    -v "$(pwd)":/scripts alpine-nc \ 
    sh /scripts/client.sh
```

## 3.4 Commands to verify containers connectivity between container
Verify ping between server and client container in both way by commands:
```commandline
docker exec -it client ping server
docker exec -it client ping client
```
Expected results: ping successfully

Verify the port 5000 availability on the server container by commands:
```commandline
docker exec -it client nc -vz server 5000
```

Expected result:
```commandline
Connection to server (172.19.0.2) 5000 port [tcp/*] succeeded!
```

## 3.5 Commands to verify netcat scripts

Run server in the first terminal by command:
```commandline
sudo docker run -it --rm \ 
   --name server \
   --network non-default-bright-net \
   -v "$(pwd)":/scripts alpine-nc  \
   sh /scripts/server.sh
```

Run the client in the second terminal with shell terminal:
```commandline
sudo docker run -it --rm \ 
    --name client \
    --network non-default-bright-net \
    -v "$(pwd)":/scripts alpine-nc \ 
    sh
```
Run command with netcat command:
```commandline
sudo docker exec -it client sh -c 'echo "test message" | nc server 5000'
```
