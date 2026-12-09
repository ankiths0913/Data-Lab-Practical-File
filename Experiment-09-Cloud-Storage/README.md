# Experiment 9: Cloud-Based or Equivalent Open-Source Object Storage

## Aim

Deploy an open-source cloud storage platform and demonstrate folder creation,
dataset upload, and listing operations through WebDAV.

## Setup

```bash
chmod +x setup.sh demo.sh
./setup.sh
```

Nextcloud provides:

- Web interface at `http://localhost:8080`
- WebDAV API at `http://localhost:8080/remote.php/dav/files/datalab`
- Username: `datalab`
- Password: `datalab123`

## Demonstration

```bash
./demo.sh
```

The demonstration creates a `data-lake` folder, creates `data-lake/raw`,
uploads `sample-sales.csv`, and verifies the stored object through WebDAV.

Open the Nextcloud web interface manually for graphical folder and file management.

## Operations Performed

- Create folders
- Upload objects
- Organize objects under folders
- List objects through WebDAV
- Persist objects in a Docker volume

## Cleanup

```bash
docker rm -f datalab-nextcloud
docker volume rm datalab-nextcloud-data
```

## Result

The open-source Nextcloud platform stored and managed the sample sales dataset
through folders and its WebDAV API.
