FROM fleetdm/fleet:latest
# Fleet keeps uploaded installers on the Render disk at /var/lib/fleet (render.yaml). The image runs as fleet,
# and Render doesn't say who owns a disk, so start as root, give fleet the disk, then run Fleet as fleet.
# TMPDIR (render.yaml) is /var/lib/fleet/tmp: Fleet writes each installer it downloads to a temp file, and Render
# evicts an instance whose /tmp passes 2 GB. Emptied on each start, as /tmp was.
USER root
RUN apk add --no-cache su-exec
CMD rm -rf /var/lib/fleet/tmp && mkdir /var/lib/fleet/tmp && chown fleet:fleet /var/lib/fleet /var/lib/fleet/tmp && exec su-exec fleet sh -c 'fleet prepare --no-prompt=true db && exec fleet serve'
