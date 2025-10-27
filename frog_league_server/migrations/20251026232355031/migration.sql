BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "leagues" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "eventDate" timestamp without time zone NOT NULL,
    "location" text,
    "clubId" text,
    "players" json NOT NULL,
    "courts" json NOT NULL,
    "games" json NOT NULL,
    "completedGames" json NOT NULL
);


--
-- MIGRATION VERSION FOR frog_league
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('frog_league', '20251026232355031', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20251026232355031', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20240516151843329', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20240516151843329', "timestamp" = now();


COMMIT;
