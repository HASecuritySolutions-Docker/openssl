FROM ubuntu:26.04

LABEL maintainer="Justin Henderson justin@hasecuritysolutions.com"

# The openssl user's home is the bind target for /home/openssl/.rnd. The base
# image's "ubuntu" user (uid 1000) is replaced so openssl keeps uid/gid 1000,
# as in earlier images.
RUN apt-get update \
    && apt-get upgrade -y \
    && apt-get install -y --no-install-recommends openssl \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/* \
    && (userdel -r ubuntu 2>/dev/null || true) \
    && groupadd -g 1000 openssl \
    && useradd -m -u 1000 -g openssl -s /bin/bash openssl

USER openssl

STOPSIGNAL SIGTERM

CMD ["/usr/bin/openssl"]
