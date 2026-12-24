CREATE SCHEMA "playlist_party";
--> statement-breakpoint
CREATE TABLE "playlist_party"."accounts" (
	"id" uuid PRIMARY KEY DEFAULT uuidv7() NOT NULL,
	"account_id" text NOT NULL,
	"provider_id" text NOT NULL,
	"access_token" text,
	"refresh_token" text,
	"id_token" text,
	"access_token_expires_at" timestamp,
	"refresh_token_expires_at" timestamp,
	"scope" text,
	"password" text,
	"created_at" timestamp DEFAULT now() NOT NULL,
	"updated_at" timestamp DEFAULT now() NOT NULL,
	"user_id" uuid NOT NULL
);
--> statement-breakpoint
CREATE TABLE "playlist_party"."artists" (
	"id" serial PRIMARY KEY NOT NULL,
	"resource_id" uuid DEFAULT uuidv7() NOT NULL,
	"name" text NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL,
	"updated_at" timestamp DEFAULT now() NOT NULL,
	"created_by" uuid NOT NULL,
	"updated_by" uuid NOT NULL,
	CONSTRAINT "artists_resource_id_unique" UNIQUE("resource_id")
);
--> statement-breakpoint
CREATE TABLE "playlist_party"."list_songs" (
	"id" serial PRIMARY KEY NOT NULL,
	"resource_id" uuid DEFAULT uuidv7() NOT NULL,
	"list_id" integer NOT NULL,
	"song_id" integer NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL,
	"updated_at" timestamp DEFAULT now() NOT NULL,
	"created_by" uuid NOT NULL,
	"updated_by" uuid NOT NULL,
	CONSTRAINT "list_songs_resource_id_unique" UNIQUE("resource_id")
);
--> statement-breakpoint
CREATE TABLE "playlist_party"."lists" (
	"id" serial PRIMARY KEY NOT NULL,
	"resource_id" uuid DEFAULT uuidv7() NOT NULL,
	"name" text NOT NULL,
	"extra_columns" text[] DEFAULT '{}' NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL,
	"updated_at" timestamp DEFAULT now() NOT NULL,
	"created_by" uuid NOT NULL,
	"updated_by" uuid NOT NULL,
	CONSTRAINT "lists_resource_id_unique" UNIQUE("resource_id")
);
--> statement-breakpoint
CREATE TABLE "playlist_party"."password_guesses" (
	"id" uuid PRIMARY KEY DEFAULT uuidv7() NOT NULL,
	"user_id" uuid NOT NULL,
	"guessed_at" timestamp NOT NULL
);
--> statement-breakpoint
CREATE TABLE "playlist_party"."production_types" (
	"id" serial PRIMARY KEY NOT NULL,
	"resource_id" uuid DEFAULT uuidv7() NOT NULL,
	"name" text NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL,
	"updated_at" timestamp DEFAULT now() NOT NULL,
	"created_by" uuid NOT NULL,
	"updated_by" uuid NOT NULL,
	CONSTRAINT "production_types_resource_id_unique" UNIQUE("resource_id")
);
--> statement-breakpoint
CREATE TABLE "playlist_party"."productions" (
	"id" serial PRIMARY KEY NOT NULL,
	"resource_id" uuid DEFAULT uuidv7() NOT NULL,
	"name" text NOT NULL,
	"release_year" integer NOT NULL,
	"type_id" integer NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL,
	"updated_at" timestamp DEFAULT now() NOT NULL,
	"created_by" uuid NOT NULL,
	"updated_by" uuid NOT NULL,
	CONSTRAINT "productions_resource_id_unique" UNIQUE("resource_id")
);
--> statement-breakpoint
CREATE TABLE "playlist_party"."rate_limits" (
	"id" uuid PRIMARY KEY DEFAULT uuidv7() NOT NULL,
	"key" text NOT NULL,
	"count" integer NOT NULL,
	"last_request" bigint NOT NULL,
	CONSTRAINT "rate_limits_key_unique" UNIQUE("key")
);
--> statement-breakpoint
CREATE TABLE "playlist_party"."sessions" (
	"id" uuid PRIMARY KEY DEFAULT uuidv7() NOT NULL,
	"token" text NOT NULL,
	"expires_at" timestamp NOT NULL,
	"ip_address" text,
	"user_agent" text,
	"created_at" timestamp DEFAULT now() NOT NULL,
	"updated_at" timestamp DEFAULT now() NOT NULL,
	"user_id" uuid NOT NULL,
	CONSTRAINT "sessions_token_unique" UNIQUE("token")
);
--> statement-breakpoint
CREATE TABLE "playlist_party"."song_advocates" (
	"id" serial PRIMARY KEY NOT NULL,
	"resource_id" uuid DEFAULT uuidv7() NOT NULL,
	"song_id" integer NOT NULL,
	"user_id" uuid NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL,
	"updated_at" timestamp DEFAULT now() NOT NULL,
	"created_by" uuid NOT NULL,
	"updated_by" uuid NOT NULL,
	CONSTRAINT "song_advocates_resource_id_unique" UNIQUE("resource_id"),
	CONSTRAINT "song_advocates_song_id_user_id_unique" UNIQUE("song_id","user_id")
);
--> statement-breakpoint
CREATE TABLE "playlist_party"."song_covers" (
	"id" serial PRIMARY KEY NOT NULL,
	"resource_id" uuid DEFAULT uuidv7() NOT NULL,
	"song_id" integer NOT NULL,
	"original_song_id" integer NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL,
	"updated_at" timestamp DEFAULT now() NOT NULL,
	"created_by" uuid NOT NULL,
	"updated_by" uuid NOT NULL,
	CONSTRAINT "song_covers_resource_id_unique" UNIQUE("resource_id"),
	CONSTRAINT "song_covers_song_id_original_song_id_unique" UNIQUE("song_id","original_song_id")
);
--> statement-breakpoint
CREATE TABLE "playlist_party"."song_featured_artists" (
	"id" serial PRIMARY KEY NOT NULL,
	"resource_id" uuid DEFAULT uuidv7() NOT NULL,
	"song_id" integer NOT NULL,
	"artist_id" integer NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL,
	"updated_at" timestamp DEFAULT now() NOT NULL,
	"created_by" uuid NOT NULL,
	"updated_by" uuid NOT NULL,
	CONSTRAINT "song_featured_artists_resource_id_unique" UNIQUE("resource_id"),
	CONSTRAINT "song_featured_artists_song_id_artist_id_unique" UNIQUE("song_id","artist_id")
);
--> statement-breakpoint
CREATE TABLE "playlist_party"."song_metadata" (
	"id" serial PRIMARY KEY NOT NULL,
	"resource_id" uuid DEFAULT uuidv7() NOT NULL,
	"song_id" integer NOT NULL,
	"status" text NOT NULL,
	"source" text,
	"source_track_id" text,
	"artwork_url" text,
	"album_name" text,
	"release_year" integer,
	"details_matched_by" text NOT NULL,
	"artwork_matched_by" text NOT NULL,
	"fetched_at" timestamp NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL,
	"updated_at" timestamp DEFAULT now() NOT NULL,
	"created_by" uuid NOT NULL,
	"updated_by" uuid NOT NULL,
	CONSTRAINT "song_metadata_resource_id_unique" UNIQUE("resource_id"),
	CONSTRAINT "song_metadata_song_id_unique" UNIQUE("song_id")
);
--> statement-breakpoint
CREATE TABLE "playlist_party"."song_productions" (
	"id" serial PRIMARY KEY NOT NULL,
	"resource_id" uuid DEFAULT uuidv7() NOT NULL,
	"song_id" integer NOT NULL,
	"production_id" integer NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL,
	"updated_at" timestamp DEFAULT now() NOT NULL,
	"created_by" uuid NOT NULL,
	"updated_by" uuid NOT NULL,
	CONSTRAINT "song_productions_resource_id_unique" UNIQUE("resource_id"),
	CONSTRAINT "song_productions_song_id_production_id_unique" UNIQUE("song_id","production_id")
);
--> statement-breakpoint
CREATE TABLE "playlist_party"."songs" (
	"id" serial PRIMARY KEY NOT NULL,
	"resource_id" uuid DEFAULT uuidv7() NOT NULL,
	"title" text NOT NULL,
	"artist_id" integer NOT NULL,
	"bio" text,
	"created_at" timestamp DEFAULT now() NOT NULL,
	"updated_at" timestamp DEFAULT now() NOT NULL,
	"created_by" uuid NOT NULL,
	"updated_by" uuid NOT NULL,
	CONSTRAINT "songs_resource_id_unique" UNIQUE("resource_id")
);
--> statement-breakpoint
CREATE TABLE "playlist_party"."users" (
	"id" uuid PRIMARY KEY DEFAULT uuidv7() NOT NULL,
	"email" text NOT NULL,
	"email_verified" boolean DEFAULT false NOT NULL,
	"name" text NOT NULL,
	"first_name" text,
	"last_name" text,
	"role" text DEFAULT 'user' NOT NULL,
	"bio" text,
	"image" text,
	"deactivated_at" timestamp,
	"created_at" timestamp DEFAULT now() NOT NULL,
	"updated_at" timestamp DEFAULT now() NOT NULL,
	"created_by" uuid,
	"updated_by" uuid,
	CONSTRAINT "users_email_unique" UNIQUE("email")
);
--> statement-breakpoint
CREATE TABLE "playlist_party"."verifications" (
	"id" uuid PRIMARY KEY DEFAULT uuidv7() NOT NULL,
	"identifier" text NOT NULL,
	"value" text NOT NULL,
	"expires_at" timestamp NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL,
	"updated_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
ALTER TABLE "playlist_party"."accounts" ADD CONSTRAINT "accounts_user_id_users_id_fk" FOREIGN KEY ("user_id") REFERENCES "playlist_party"."users"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."artists" ADD CONSTRAINT "artists_created_by_users_id_fk" FOREIGN KEY ("created_by") REFERENCES "playlist_party"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."artists" ADD CONSTRAINT "artists_updated_by_users_id_fk" FOREIGN KEY ("updated_by") REFERENCES "playlist_party"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."list_songs" ADD CONSTRAINT "list_songs_list_id_lists_id_fk" FOREIGN KEY ("list_id") REFERENCES "playlist_party"."lists"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."list_songs" ADD CONSTRAINT "list_songs_song_id_songs_id_fk" FOREIGN KEY ("song_id") REFERENCES "playlist_party"."songs"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."list_songs" ADD CONSTRAINT "list_songs_created_by_users_id_fk" FOREIGN KEY ("created_by") REFERENCES "playlist_party"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."list_songs" ADD CONSTRAINT "list_songs_updated_by_users_id_fk" FOREIGN KEY ("updated_by") REFERENCES "playlist_party"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."lists" ADD CONSTRAINT "lists_created_by_users_id_fk" FOREIGN KEY ("created_by") REFERENCES "playlist_party"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."lists" ADD CONSTRAINT "lists_updated_by_users_id_fk" FOREIGN KEY ("updated_by") REFERENCES "playlist_party"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."password_guesses" ADD CONSTRAINT "password_guesses_user_id_users_id_fk" FOREIGN KEY ("user_id") REFERENCES "playlist_party"."users"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."production_types" ADD CONSTRAINT "production_types_created_by_users_id_fk" FOREIGN KEY ("created_by") REFERENCES "playlist_party"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."production_types" ADD CONSTRAINT "production_types_updated_by_users_id_fk" FOREIGN KEY ("updated_by") REFERENCES "playlist_party"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."productions" ADD CONSTRAINT "productions_type_id_production_types_id_fk" FOREIGN KEY ("type_id") REFERENCES "playlist_party"."production_types"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."productions" ADD CONSTRAINT "productions_created_by_users_id_fk" FOREIGN KEY ("created_by") REFERENCES "playlist_party"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."productions" ADD CONSTRAINT "productions_updated_by_users_id_fk" FOREIGN KEY ("updated_by") REFERENCES "playlist_party"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."sessions" ADD CONSTRAINT "sessions_user_id_users_id_fk" FOREIGN KEY ("user_id") REFERENCES "playlist_party"."users"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."song_advocates" ADD CONSTRAINT "song_advocates_song_id_songs_id_fk" FOREIGN KEY ("song_id") REFERENCES "playlist_party"."songs"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."song_advocates" ADD CONSTRAINT "song_advocates_user_id_users_id_fk" FOREIGN KEY ("user_id") REFERENCES "playlist_party"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."song_advocates" ADD CONSTRAINT "song_advocates_created_by_users_id_fk" FOREIGN KEY ("created_by") REFERENCES "playlist_party"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."song_advocates" ADD CONSTRAINT "song_advocates_updated_by_users_id_fk" FOREIGN KEY ("updated_by") REFERENCES "playlist_party"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."song_covers" ADD CONSTRAINT "song_covers_song_id_songs_id_fk" FOREIGN KEY ("song_id") REFERENCES "playlist_party"."songs"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."song_covers" ADD CONSTRAINT "song_covers_original_song_id_songs_id_fk" FOREIGN KEY ("original_song_id") REFERENCES "playlist_party"."songs"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."song_covers" ADD CONSTRAINT "song_covers_created_by_users_id_fk" FOREIGN KEY ("created_by") REFERENCES "playlist_party"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."song_covers" ADD CONSTRAINT "song_covers_updated_by_users_id_fk" FOREIGN KEY ("updated_by") REFERENCES "playlist_party"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."song_featured_artists" ADD CONSTRAINT "song_featured_artists_song_id_songs_id_fk" FOREIGN KEY ("song_id") REFERENCES "playlist_party"."songs"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."song_featured_artists" ADD CONSTRAINT "song_featured_artists_artist_id_artists_id_fk" FOREIGN KEY ("artist_id") REFERENCES "playlist_party"."artists"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."song_featured_artists" ADD CONSTRAINT "song_featured_artists_created_by_users_id_fk" FOREIGN KEY ("created_by") REFERENCES "playlist_party"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."song_featured_artists" ADD CONSTRAINT "song_featured_artists_updated_by_users_id_fk" FOREIGN KEY ("updated_by") REFERENCES "playlist_party"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."song_metadata" ADD CONSTRAINT "song_metadata_song_id_songs_id_fk" FOREIGN KEY ("song_id") REFERENCES "playlist_party"."songs"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."song_metadata" ADD CONSTRAINT "song_metadata_created_by_users_id_fk" FOREIGN KEY ("created_by") REFERENCES "playlist_party"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."song_metadata" ADD CONSTRAINT "song_metadata_updated_by_users_id_fk" FOREIGN KEY ("updated_by") REFERENCES "playlist_party"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."song_productions" ADD CONSTRAINT "song_productions_song_id_songs_id_fk" FOREIGN KEY ("song_id") REFERENCES "playlist_party"."songs"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."song_productions" ADD CONSTRAINT "song_productions_production_id_productions_id_fk" FOREIGN KEY ("production_id") REFERENCES "playlist_party"."productions"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."song_productions" ADD CONSTRAINT "song_productions_created_by_users_id_fk" FOREIGN KEY ("created_by") REFERENCES "playlist_party"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."song_productions" ADD CONSTRAINT "song_productions_updated_by_users_id_fk" FOREIGN KEY ("updated_by") REFERENCES "playlist_party"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."songs" ADD CONSTRAINT "songs_artist_id_artists_id_fk" FOREIGN KEY ("artist_id") REFERENCES "playlist_party"."artists"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."songs" ADD CONSTRAINT "songs_created_by_users_id_fk" FOREIGN KEY ("created_by") REFERENCES "playlist_party"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."songs" ADD CONSTRAINT "songs_updated_by_users_id_fk" FOREIGN KEY ("updated_by") REFERENCES "playlist_party"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."users" ADD CONSTRAINT "users_created_by_users_id_fk" FOREIGN KEY ("created_by") REFERENCES "playlist_party"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."users" ADD CONSTRAINT "users_updated_by_users_id_fk" FOREIGN KEY ("updated_by") REFERENCES "playlist_party"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
CREATE INDEX "accounts_user_id_index" ON "playlist_party"."accounts" USING btree ("user_id");--> statement-breakpoint
CREATE INDEX "password_guesses_user_id_index" ON "playlist_party"."password_guesses" USING btree ("user_id");--> statement-breakpoint
CREATE INDEX "sessions_user_id_index" ON "playlist_party"."sessions" USING btree ("user_id");--> statement-breakpoint
CREATE INDEX "verifications_identifier_index" ON "playlist_party"."verifications" USING btree ("identifier");
CREATE TABLE "playlist_party"."song_notes" (
	"id" serial PRIMARY KEY NOT NULL,
	"resource_id" uuid DEFAULT uuidv7() NOT NULL,
	"song_id" integer NOT NULL,
	"body" text NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL,
	"updated_at" timestamp DEFAULT now() NOT NULL,
	"created_by" uuid NOT NULL,
	"updated_by" uuid NOT NULL,
	CONSTRAINT "song_notes_resource_id_unique" UNIQUE("resource_id")
);
--> statement-breakpoint
ALTER TABLE "playlist_party"."song_notes" ADD CONSTRAINT "song_notes_song_id_songs_id_fk" FOREIGN KEY ("song_id") REFERENCES "playlist_party"."songs"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."song_notes" ADD CONSTRAINT "song_notes_created_by_users_id_fk" FOREIGN KEY ("created_by") REFERENCES "playlist_party"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "playlist_party"."song_notes" ADD CONSTRAINT "song_notes_updated_by_users_id_fk" FOREIGN KEY ("updated_by") REFERENCES "playlist_party"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
CREATE INDEX "song_notes_song_id_idx" ON "playlist_party"."song_notes" USING btree ("song_id");
