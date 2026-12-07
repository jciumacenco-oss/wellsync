CREATE TABLE "exercitii" (
	"id" serial PRIMARY KEY NOT NULL,
	"titlu" varchar(150) NOT NULL,
	"descriere" text NOT NULL,
	"durata_minute" integer NOT NULL,
	"categorie" varchar(50),
	CONSTRAINT "exercitii_titlu_unique" UNIQUE("titlu"),
	CONSTRAINT "exercitii_durata_pozitiva" CHECK ("exercitii"."durata_minute" > 0)
);
--> statement-breakpoint
CREATE TABLE "inregistrari_stare" (
	"id" serial PRIMARY KEY NOT NULL,
	"id_utilizator" integer NOT NULL,
	"data" date NOT NULL,
	"scor_stare" integer NOT NULL,
	"nota_text" text,
	"scor_sentiment" real,
	CONSTRAINT "inregistrari_scor_stare_1_5" CHECK ("inregistrari_stare"."scor_stare" between 1 and 5)
);
--> statement-breakpoint
CREATE TABLE "insighturi_corelatie" (
	"id" serial PRIMARY KEY NOT NULL,
	"id_utilizator" integer NOT NULL,
	"data_generare" date NOT NULL,
	"tip_insight" varchar(50) NOT NULL,
	"text_insight" text NOT NULL
);
--> statement-breakpoint
CREATE TABLE "obiceiuri_zilnice" (
	"id" serial PRIMARY KEY NOT NULL,
	"id_utilizator" integer NOT NULL,
	"data" date NOT NULL,
	"pasi" integer,
	"minute_activitate" integer,
	"timp_telefon_ore" real,
	"pahare_apa" integer,
	"interactiune_sociala" varchar(10),
	"wellbeing_score" integer,
	CONSTRAINT "obiceiuri_interactiune_valida" CHECK ("obiceiuri_zilnice"."interactiune_sociala" in ('putin', 'mediu', 'mult')),
	CONSTRAINT "obiceiuri_wellbeing_0_100" CHECK ("obiceiuri_zilnice"."wellbeing_score" between 0 and 100)
);
--> statement-breakpoint
CREATE TABLE "perioade_academice" (
	"id" serial PRIMARY KEY NOT NULL,
	"id_utilizator" integer NOT NULL,
	"nume" varchar(100) NOT NULL,
	"data_inceput" date NOT NULL,
	"data_sfarsit" date NOT NULL
);
--> statement-breakpoint
CREATE TABLE "resurse_ajutor" (
	"id" serial PRIMARY KEY NOT NULL,
	"titlu" varchar(150) NOT NULL,
	"descriere" text,
	"tip" varchar(30) NOT NULL,
	"contact" varchar(255)
);
--> statement-breakpoint
CREATE TABLE "sesiuni_somn" (
	"id" serial PRIMARY KEY NOT NULL,
	"id_utilizator" integer NOT NULL,
	"data" date NOT NULL,
	"ora_intrare" time NOT NULL,
	"ora_iesire" time NOT NULL,
	"durata_ore" real NOT NULL
);
--> statement-breakpoint
CREATE TABLE "utilizatori" (
	"id" serial PRIMARY KEY NOT NULL,
	"nume" varchar(100) NOT NULL,
	"email" varchar(255) NOT NULL,
	"parola_hash" varchar(255) NOT NULL,
	"varsta" integer,
	"ora_culcare_implicita" time,
	"ora_trezire_implicita" time,
	"notificari_activate" boolean DEFAULT true NOT NULL,
	"data_inregistrare" timestamp with time zone DEFAULT now() NOT NULL,
	CONSTRAINT "utilizatori_email_unique" UNIQUE("email")
);
--> statement-breakpoint
ALTER TABLE "inregistrari_stare" ADD CONSTRAINT "inregistrari_stare_id_utilizator_utilizatori_id_fk" FOREIGN KEY ("id_utilizator") REFERENCES "public"."utilizatori"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "insighturi_corelatie" ADD CONSTRAINT "insighturi_corelatie_id_utilizator_utilizatori_id_fk" FOREIGN KEY ("id_utilizator") REFERENCES "public"."utilizatori"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "obiceiuri_zilnice" ADD CONSTRAINT "obiceiuri_zilnice_id_utilizator_utilizatori_id_fk" FOREIGN KEY ("id_utilizator") REFERENCES "public"."utilizatori"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "perioade_academice" ADD CONSTRAINT "perioade_academice_id_utilizator_utilizatori_id_fk" FOREIGN KEY ("id_utilizator") REFERENCES "public"."utilizatori"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "sesiuni_somn" ADD CONSTRAINT "sesiuni_somn_id_utilizator_utilizatori_id_fk" FOREIGN KEY ("id_utilizator") REFERENCES "public"."utilizatori"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
CREATE INDEX "inregistrari_utilizator_data_idx" ON "inregistrari_stare" USING btree ("id_utilizator","data");