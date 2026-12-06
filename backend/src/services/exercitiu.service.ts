import { notFound } from '../errors/AppError';
import * as exercitiuRepository from '../repositories/exercitiu.repository';
import type { Exercitiu } from '../types/exercitiu';

/** STRATUL DE LOGICĂ: regulile aplicației, fără detalii HTTP sau SQL. */
export function list(): Exercitiu[] {
  return exercitiuRepository.findAll();
}

export function getById(id: number): Exercitiu {
  const exercitiu = exercitiuRepository.findById(id);
  if (!exercitiu) throw notFound('Exercițiul nu există.');
  return exercitiu;
}
