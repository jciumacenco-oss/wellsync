import { z } from 'zod';

export const CATEGORII = ['Respirație', 'Mindfulness', 'Mișcare', 'Relaxare', 'Scriere'] as const;

/** Regulile pentru POST și PUT pe /exercitii. */
export const exercitiuSchema = z.object({
  titlu: z
    .string({ required_error: 'Titlul este obligatoriu.', invalid_type_error: 'Titlul trebuie să fie text.' })
    .trim()
    .min(3, 'Titlul trebuie să aibă cel puțin 3 caractere.')
    .max(150, 'Titlul poate avea cel mult 150 de caractere.'),
  descriere: z
    .string({ required_error: 'Descrierea este obligatorie.', invalid_type_error: 'Descrierea trebuie să fie text.' })
    .trim()
    .min(10, 'Descrierea trebuie să aibă cel puțin 10 caractere.'),
  durataMinute: z
    .number({ required_error: 'Durata este obligatorie.', invalid_type_error: 'Durata trebuie să fie un număr.' })
    .int('Durata trebuie să fie un număr întreg.')
    .min(1, 'Durata trebuie să fie între 1 și 120 de minute.')
    .max(120, 'Durata trebuie să fie între 1 și 120 de minute.'),
  categorie: z
    .enum(CATEGORII, { errorMap: () => ({ message: `Categoria trebuie să fie una dintre: ${CATEGORII.join(', ')}.` }) })
    .nullish()
    .transform((v) => v ?? null),
});

export type ExercitiuInput = z.infer<typeof exercitiuSchema>;
