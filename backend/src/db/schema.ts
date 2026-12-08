import { relations, sql } from 'drizzle-orm';
import {
  boolean, check, date, index, integer, pgTable, real, serial, text, time, timestamp, varchar,
} from 'drizzle-orm/pg-core';

/**
 * Schema bazei de date WellSync = cele 8 entități din Laboratorul 3.
 * Din acest fișier se generează migrațiile (npm run db:generate).
 * Relațiile 1-N: Utilizator → (InregistrareStare, SesiuneSomn, ObiceiZilnic,
 * PerioadaAcademica, InsightCorelatie). Exercitiu și ResursaAjutor sunt conținut comun.
 */

export const utilizatori = pgTable('utilizatori', {
  id: serial('id').primaryKey(),
  nume: varchar('nume', { length: 100 }).notNull(),
  email: varchar('email', { length: 255 }).notNull().unique(),
  parolaHash: varchar('parola_hash', { length: 255 }).notNull(),
  varsta: integer('varsta'),
  oraCulcareImplicita: time('ora_culcare_implicita'),
  oraTrezireImplicita: time('ora_trezire_implicita'),
  notificariActivate: boolean('notificari_activate').notNull().default(true),
  dataInregistrare: timestamp('data_inregistrare', { withTimezone: true }).notNull().defaultNow(),
  /** Rolul decide ce rute poate folosi utilizatorul: 'client' (implicit) sau 'admin'. */
  rol: varchar('rol', { length: 20 }).notNull().default('client'),
}, (t) => [check('utilizatori_rol_valid', sql`${t.rol} in ('client', 'admin')`)]);

export const inregistrariStare = pgTable(
  'inregistrari_stare',
  {
    id: serial('id').primaryKey(),
    idUtilizator: integer('id_utilizator').notNull().references(() => utilizatori.id, { onDelete: 'cascade' }),
    data: date('data', { mode: 'string' }).notNull(),
    scorStare: integer('scor_stare').notNull(),
    notaText: text('nota_text'),
    scorSentiment: real('scor_sentiment'),
  },
  (t) => [
    check('inregistrari_scor_stare_1_5', sql`${t.scorStare} between 1 and 5`),
    index('inregistrari_utilizator_data_idx').on(t.idUtilizator, t.data),
  ],
);

export const sesiuniSomn = pgTable('sesiuni_somn', {
  id: serial('id').primaryKey(),
  idUtilizator: integer('id_utilizator').notNull().references(() => utilizatori.id, { onDelete: 'cascade' }),
  data: date('data', { mode: 'string' }).notNull(),
  oraIntrare: time('ora_intrare').notNull(),
  oraIesire: time('ora_iesire').notNull(),
  durataOre: real('durata_ore').notNull(),
});

export const obiceiuriZilnice = pgTable(
  'obiceiuri_zilnice',
  {
    id: serial('id').primaryKey(),
    idUtilizator: integer('id_utilizator').notNull().references(() => utilizatori.id, { onDelete: 'cascade' }),
    data: date('data', { mode: 'string' }).notNull(),
    pasi: integer('pasi'),
    minuteActivitate: integer('minute_activitate'),
    timpTelefonOre: real('timp_telefon_ore'),
    pahareApa: integer('pahare_apa'),
    interactiuneSociala: varchar('interactiune_sociala', { length: 10 }),
    wellbeingScore: integer('wellbeing_score'),
  },
  (t) => [
    check('obiceiuri_interactiune_valida', sql`${t.interactiuneSociala} in ('putin', 'mediu', 'mult')`),
    check('obiceiuri_wellbeing_0_100', sql`${t.wellbeingScore} between 0 and 100`),
  ],
);

export const perioadeAcademice = pgTable('perioade_academice', {
  id: serial('id').primaryKey(),
  idUtilizator: integer('id_utilizator').notNull().references(() => utilizatori.id, { onDelete: 'cascade' }),
  nume: varchar('nume', { length: 100 }).notNull(),
  dataInceput: date('data_inceput', { mode: 'string' }).notNull(),
  dataSfarsit: date('data_sfarsit', { mode: 'string' }).notNull(),
});

export const insighturiCorelatie = pgTable('insighturi_corelatie', {
  id: serial('id').primaryKey(),
  idUtilizator: integer('id_utilizator').notNull().references(() => utilizatori.id, { onDelete: 'cascade' }),
  dataGenerare: date('data_generare', { mode: 'string' }).notNull(),
  tipInsight: varchar('tip_insight', { length: 50 }).notNull(),
  textInsight: text('text_insight').notNull(),
});

export const exercitii = pgTable(
  'exercitii',
  {
    id: serial('id').primaryKey(),
    titlu: varchar('titlu', { length: 150 }).notNull().unique(),
    descriere: text('descriere').notNull(),
    durataMinute: integer('durata_minute').notNull(),
    categorie: varchar('categorie', { length: 50 }),
  },
  (t) => [check('exercitii_durata_pozitiva', sql`${t.durataMinute} > 0`)],
);

export const resurseAjutor = pgTable('resurse_ajutor', {
  id: serial('id').primaryKey(),
  titlu: varchar('titlu', { length: 150 }).notNull(),
  descriere: text('descriere'),
  tip: varchar('tip', { length: 30 }).notNull(),
  contact: varchar('contact', { length: 255 }),
});

// Relațiile (folosite pentru interogări cu relații în Drizzle)
export const utilizatoriRelations = relations(utilizatori, ({ many }) => ({
  inregistrari: many(inregistrariStare),
  sesiuniSomn: many(sesiuniSomn),
  obiceiuri: many(obiceiuriZilnice),
  perioade: many(perioadeAcademice),
  insighturi: many(insighturiCorelatie),
}));

export const inregistrariRelations = relations(inregistrariStare, ({ one }) => ({
  utilizator: one(utilizatori, { fields: [inregistrariStare.idUtilizator], references: [utilizatori.id] }),
}));
