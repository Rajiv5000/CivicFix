BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "civic_complaints" (
    "id" bigserial PRIMARY KEY,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "category" text NOT NULL,
    "priority" text NOT NULL,
    "status" text NOT NULL,
    "location" text NOT NULL,
    "reporterName" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL,
    "duplicateKey" text NOT NULL
);

-- Indexes
CREATE INDEX "civic_complaints_created_at_idx" ON "civic_complaints" USING btree ("createdAt");
CREATE INDEX "civic_complaints_status_idx" ON "civic_complaints" USING btree ("status");
CREATE INDEX "civic_complaints_duplicate_key_idx" ON "civic_complaints" USING btree ("duplicateKey");


--
-- MIGRATION VERSION FOR civicfix
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('civicfix', '20261226162339159-civicfix-complaints', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261226162339159-civicfix-complaints', "timestamp" = now();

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
