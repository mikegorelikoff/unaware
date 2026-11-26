# Package a web app and SQLite API for one host

Use an installation whose `unaware --help` lists `package`. Run `unaware package` when you already have two verified factory deliveries and want to serve them together. The browser app runs at `/` and the WSGI service handles `/api` on the same origin. Design the frontend to call relative URLs such as `/api/bookings`. Packaging preserves the component bytes, so a frontend written to use browser storage will continue to use browser storage.

## Choose the deliveries

Use a completed `static-browser-v1` delivery for the web app, including compiled React where applicable, and a completed `python-wsgi-sqlite-v1` delivery for the API. Each directory must contain its original `application.zip` and passing `application-build.toon`. Use delivery directories from runs you trust. Assembly checks the profile, candidate identity and ZIP digest against each receipt.

## Build the archive

Download the pinned Waitress wheel into a cache. The first command requires package-index access. You can reuse the cached wheel for offline assembly.

```sh
python3 -m pip download --only-binary=:all: --no-deps waitress==3.0.2 -d ./wheel-cache
unaware package \
  --web path/to/browser/delivery \
  --api path/to/wsgi/delivery \
  --server-wheel ./wheel-cache/waitress-3.0.2-py3-none-any.whl \
  --output ./product.zip
```

Choose an unused output path. The packager checks the wheel's SHA-256 against `c56d67fd6e87c2ee598b76abdd4e96cfad1f24cacdea5078d382b1f9d7b5ed2e`. The archive includes the accepted component files, server wheel, startup script, component identities in `manifest.json`, operating instructions and a Linux systemd unit template. [Waitress 3.0.2 wheel and published checksum](https://pypi.org/project/waitress/3.0.2/#files)

## Run locally and retain data

Extract into a fresh directory. Read the API's Python and SQLite versions in the manifest and select a matching interpreter for the launch command. Keep the data directory outside the release directory so a replacement release can reopen the same database.

```sh
python3 -m zipfile -e product.zip my-release
python3 -m json.tool my-release/manifest.json
PRODUCT_STATE="$PWD/data" PRODUCT_PORT=8080 python3 -I -B my-release/serve.py
```

Open the app in a browser. In another terminal, run `curl --fail http://127.0.0.1:8080/healthz` to check that the process can read the database. The WSGI application receives the database path through `APP_DATABASE` and receives API paths with the `/api` prefix stripped. Stop the server before making an offline backup of its SQLite state. [Open the local product](http://127.0.0.1:8080/)

## What the integration trial exercised

On Apple silicon macOS, Chrome reserved a booking through a React frontend, observed a duplicate-booking rejection and reopened the booking from a fresh browser context after Waitress restarted. The trial used an authored Booking Desk client compiled by the factory verifier and a previously generated WSGI service. Two packaging calls produced identical ZIP bytes.

This workflow starts from two accepted components. Coordinated frontend and backend generation from one objective remains a separate capability. The launch trial ran locally. Deploying on a host still requires operator-managed provisioning, HTTPS, application authorization, monitoring and backups. The included Linux service unit is a template for target-host validation. [Verification and delivery](verification.md)
