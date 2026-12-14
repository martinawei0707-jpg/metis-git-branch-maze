FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends git bash coreutils less ca-certificates \
    && rm -rf /var/lib/apt/lists/* \
    && useradd -m -s /bin/bash student
ENV LANG=C.UTF-8 LC_ALL=C.UTF-8
COPY --chown=student:student home/ /home/student/
COPY --chmod=755 scripts/build-repo.sh /tmp/build-repo.sh
RUN su -s /bin/bash student -c '/tmp/build-repo.sh /home/student/project' \
    && rm /tmp/build-repo.sh
USER student
WORKDIR /home/student
