# openjdk 24.0.2
needed for a project, didnt find the image on docker hub, so i created it myself

## Add this to your project and look like you know how to make docker images

```bash
git clone https://github.com/NikPlayAnon/openjdk24.git
```

## Build the image

```bash
cd openjdk24
docker build -t openjdk24:custom .
```