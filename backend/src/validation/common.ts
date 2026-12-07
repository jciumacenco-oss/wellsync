import { z } from 'zod';

/** Data în format AAAA-LL-ZZ, calendaristic validă. */
export const dataSchema = (nume: string) =>
  z
    .string({ required_error: `${nume} este obligatorie.`, invalid_type_error: `${nume} trebuie să fie text.` })
    .regex(/^\d{4}-\d{2}-\d{2}$/, `${nume} trebuie să aibă formatul AAAA-LL-ZZ.`)
    .refine((v) => !Number.isNaN(Date.parse(v)) && new Date(v).toISOString().startsWith(v), `${nume} nu este o dată validă.`);

/** Oră în format HH:MM (sau HH:MM:SS). */
export const oraSchema = (nume: string) =>
  z
    .string({ required_error: `${nume} este obligatorie.`, invalid_type_error: `${nume} trebuie să fie text.` })
    .regex(/^([01]\d|2[0-3]):[0-5]\d(:[0-5]\d)?$/, `${nume} trebuie să aibă formatul HH:MM.`);

export const idUtilizatorSchema = z
  .number({ required_error: 'idUtilizator este obligatoriu.', invalid_type_error: 'idUtilizator trebuie să fie un număr.' })
  .int('idUtilizator trebuie să fie un număr întreg.')
  .min(1, 'idUtilizator trebuie să fie pozitiv.');
