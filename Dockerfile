# Wrapper over Plane's all-in-one community image, pinned by digest.
# Adds: admin seeded before the public port opens (closes the anonymous
# instance-admin claim), signup disabled, telemetry off, secrets stable.
FROM makeplane/plane-aio-community:v1.5.2@sha256:fdde0f440c8ef627de4a2679d970b3c594690f9adcef31410648d24727882f36

COPY railway-entrypoint.sh /railway-entrypoint.sh
COPY seed_admin.py /app/seed_admin.py
RUN chmod +x /railway-entrypoint.sh

# Signup closed and telemetry off by default (baked, not deployer-facing).
ENV ENABLE_SIGNUP=0

ENTRYPOINT ["/railway-entrypoint.sh"]
