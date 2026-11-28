# Wrapper over Plane's all-in-one community image, pinned by digest.
# Adds: admin seeded before the public port opens (closes the anonymous
# instance-admin claim), signup disabled, telemetry off, secrets stable.
FROM makeplane/plane-aio-community:v1.5.1@sha256:b372e7a087962d32b32be5f9488ce0f2dab5732dd8077f528a6ea5f8f3c5c9a1

COPY railway-entrypoint.sh /railway-entrypoint.sh
COPY seed_admin.py /app/seed_admin.py
RUN chmod +x /railway-entrypoint.sh

# Signup closed and telemetry off by default (baked, not deployer-facing).
ENV ENABLE_SIGNUP=0

ENTRYPOINT ["/railway-entrypoint.sh"]
