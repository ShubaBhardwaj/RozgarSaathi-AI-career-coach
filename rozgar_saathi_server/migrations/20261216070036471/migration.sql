BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "job_application" (
    "id" bigserial PRIMARY KEY,
    "company" text NOT NULL,
    "role" text NOT NULL,
    "status" text NOT NULL,
    "link" text,
    "notes" text,
    "createdAt" timestamp without time zone NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "saved_analysis" (
    "id" bigserial PRIMARY KEY,
    "role" text NOT NULL,
    "score" bigint NOT NULL,
    "matchedSkills" text NOT NULL,
    "missingSkills" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);


--
-- MIGRATION VERSION FOR rozgar_saathi
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('rozgar_saathi', '20261216070036471', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261216070036471', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
