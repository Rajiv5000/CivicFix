BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "civic_admin_applications" (
    "id" bigserial PRIMARY KEY,
    "fullName" text NOT NULL,
    "email" text NOT NULL,
    "phone" text,
    "reason" text NOT NULL,
    "status" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "reviewedAt" timestamp without time zone,
    "reviewedBy" text
);

-- Indexes
CREATE INDEX "civic_admin_applications_email_idx" ON "civic_admin_applications" USING btree ("email");
CREATE INDEX "civic_admin_applications_status_idx" ON "civic_admin_applications" USING btree ("status");


--
-- MIGRATION VERSION FOR civicfix
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('civicfix', '20261227111847086-admin-applications', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261227111847086-admin-applications', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
