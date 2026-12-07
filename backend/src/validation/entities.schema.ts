import { z } from 'zod';
import { dataSchema, idUtilizatorSchema, oraSchema } from './common';

const numar = (nume: string) =>
  z.number({ invalid_type_error: `${nume} trebuie să fie un număr.` });

export const TIPURI_RESURSA = ['urgenta', 'telefon', 'consiliere', 'articol'] as const;

export const resursaSchema = z.object({
  titlu: z.string({ required_error: 'Titlul este obligatoriu.' }).trim().min(3, 'Titlul trebuie să aibă cel puțin 3 caractere.').max(150),
  descriere: z.string().trim().max(500, 'Descrierea poate avea cel mult 500 de caractere.').nullish().transform((v) => v ?? null),
  tip: z.enum(TIPURI_RESURSA, { errorMap: () => ({ message: `Tipul trebuie să fie unul dintre: ${TIPURI_RESURSA.join(', ')}.` }) }),
  contact: z.string().trim().max(255).nullish().transform((v) => v ?? null),
});

export const inregistrareSchema = z.object({
  idUtilizator: idUtilizatorSchema,
  data: dataSchema('Data'),
  scorStare: numar('Scorul de stare').int('Scorul de stare trebuie să fie întreg.').min(1, 'Scorul de stare trebuie să fie între 1 și 5.').max(5, 'Scorul de stare trebuie să fie între 1 și 5.'),
  notaText: z.string().trim().max(500, 'Nota poate avea cel mult 500 de caractere.').nullish().transform((v) => (v ? v : null)),
  scorSentiment: numar('Scorul de sentiment').min(-1, 'Sentimentul trebuie să fie între -1 și 1.').max(1, 'Sentimentul trebuie să fie între -1 și 1.').nullish().transform((v) => v ?? null),
});

export const sesiuneSomnSchema = z.object({
  idUtilizator: idUtilizatorSchema,
  data: dataSchema('Data'),
  oraIntrare: oraSchema('Ora de intrare'),
  oraIesire: oraSchema('Ora de ieșire'),
  durataOre: numar('Durata').min(0, 'Durata trebuie să fie între 0 și 24 de ore.').max(24, 'Durata trebuie să fie între 0 și 24 de ore.'),
});

export const obiceiSchema = z.object({
  idUtilizator: idUtilizatorSchema,
  data: dataSchema('Data'),
  pasi: numar('Pașii').int().min(0, 'Pașii nu pot fi negativi.').nullish().transform((v) => v ?? null),
  minuteActivitate: numar('Minutele de activitate').int().min(0, 'Minutele nu pot fi negative.').max(1440).nullish().transform((v) => v ?? null),
  timpTelefonOre: numar('Timpul pe telefon').min(0).max(24, 'Timpul pe telefon nu poate depăși 24 de ore.').nullish().transform((v) => v ?? null),
  pahareApa: numar('Paharele de apă').int().min(0, 'Paharele de apă nu pot fi negative.').max(50).nullish().transform((v) => v ?? null),
  interactiuneSociala: z.enum(['putin', 'mediu', 'mult'], { errorMap: () => ({ message: 'Interacțiunea socială trebuie să fie: putin, mediu sau mult.' }) }).nullish().transform((v) => v ?? null),
  wellbeingScore: numar('Scorul de wellbeing').int().min(0, 'Wellbeing trebuie să fie între 0 și 100.').max(100, 'Wellbeing trebuie să fie între 0 și 100.').nullish().transform((v) => v ?? null),
});

export const perioadaSchema = z
  .object({
    idUtilizator: idUtilizatorSchema,
    nume: z.string({ required_error: 'Numele este obligatoriu.' }).trim().min(2, 'Numele trebuie să aibă cel puțin 2 caractere.').max(100),
    dataInceput: dataSchema('Data de început'),
    dataSfarsit: dataSchema('Data de sfârșit'),
  })
  .refine((v) => v.dataSfarsit >= v.dataInceput, { path: ['dataSfarsit'], message: 'Data de sfârșit nu poate fi înaintea celei de început.' });

export const insightSchema = z.object({
  idUtilizator: idUtilizatorSchema,
  dataGenerare: dataSchema('Data generării'),
  tipInsight: z.string({ required_error: 'Tipul insight-ului este obligatoriu.' }).trim().min(2).max(50),
  textInsight: z.string({ required_error: 'Textul insight-ului este obligatoriu.' }).trim().min(5, 'Textul trebuie să aibă cel puțin 5 caractere.'),
});

/** Utilizatorii se modifică parțial (PATCH); crearea se face la /auth/register (7.4). */
export const utilizatorUpdateSchema = z
  .object({
    nume: z.string().trim().min(2, 'Numele trebuie să aibă cel puțin 2 caractere.').max(100),
    varsta: numar('Vârsta').int().min(10, 'Vârsta trebuie să fie între 10 și 120 de ani.').max(120, 'Vârsta trebuie să fie între 10 și 120 de ani.').nullable(),
    oraCulcareImplicita: oraSchema('Ora de culcare').nullable(),
    oraTrezireImplicita: oraSchema('Ora de trezire').nullable(),
    notificariActivate: z.boolean({ invalid_type_error: 'notificariActivate trebuie să fie true sau false.' }),
  })
  .partial()
  .refine((v) => Object.keys(v).length > 0, { message: 'Trimite cel puțin un câmp de modificat.' });
