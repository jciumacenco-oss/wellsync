import { z } from 'zod';

const email = z
  .string({ required_error: 'E-mailul este obligatoriu.', invalid_type_error: 'E-mailul trebuie să fie text.' })
  .trim()
  .toLowerCase()
  .email('E-mailul nu are un format valid.')
  .max(255, 'E-mailul e prea lung.');

/** Parolă: 8-72 de caractere (72 = limita bcrypt), cu literă mare, literă mică și cifră. */
const parolaNoua = z
  .string({ required_error: 'Parola este obligatorie.', invalid_type_error: 'Parola trebuie să fie text.' })
  .min(8, 'Parola trebuie să aibă cel puțin 8 caractere.')
  .max(72, 'Parola poate avea cel mult 72 de caractere.')
  .regex(/[a-z]/, 'Parola trebuie să conțină cel puțin o literă mică.')
  .regex(/[A-Z]/, 'Parola trebuie să conțină cel puțin o literă mare.')
  .regex(/[0-9]/, 'Parola trebuie să conțină cel puțin o cifră.');

export const registerSchema = z.object({
  nume: z
    .string({ required_error: 'Numele este obligatoriu.' })
    .trim()
    .min(2, 'Numele trebuie să aibă cel puțin 2 caractere.')
    .max(100, 'Numele poate avea cel mult 100 de caractere.'),
  email,
  parola: parolaNoua,
  // `rol` nu există aici: un cont nou este întotdeauna „client”, iar câmpurile în plus sunt ignorate.
});

export const loginSchema = z.object({
  email,
  parola: z.string({ required_error: 'Parola este obligatorie.' }).min(1, 'Parola este obligatorie.').max(72, 'Parola e prea lungă.'),
});
