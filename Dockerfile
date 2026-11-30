FROM fleetdm/fleet:latest
# Fleet keeps uploaded installers on the Render disk at /var/lib/fleet (render.yaml). The image runs as fleet,
# and Render doesn't say who owns a disk, so start as root, give fleet the disk, then run Fleet as fleet.
USER root
RUN apk add --no-cache su-exec
CMD chown fleet:fleet /var/lib/fleet && exec su-exec fleet sh -c 'fleet prepare --no-prompt=true db && exec fleet serve'
