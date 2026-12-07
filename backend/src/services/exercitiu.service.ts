import { notFound } from '../errors/AppError';
import * as exercitiuRepository from '../repositories/exercitiu.repository';
import type { Exercitiu } from '../types/exercitiu';
import type { ExercitiuInput } from '../validation/exercitiu.schema';

/** STRATUL DE LOGICĂ: regulile aplicației, fără detalii HTTP sau SQL. */
export function list(): Promise<Exercitiu[]> {
  return exercitiuRepository.findAll();
}

export async function getById(id: number): Promise<Exercitiu> {
  const exercitiu = await exercitiuRepository.findById(id);
  if (!exercitiu) throw notFound('Exercițiul nu există.');
  return exercitiu;
}

export function create(data: ExercitiuInput): Promise<Exercitiu> {
  return exercitiuRepository.create(data);
}

export async function update(id: number, data: ExercitiuInput): Promise<Exercitiu> {
  const exercitiu = await exercitiuRepository.update(id, data);
  if (!exercitiu) throw notFound('Exercițiul nu există.');
  return exercitiu;
}

export async function remove(id: number): Promise<void> {
  const sters = await exercitiuRepository.remove(id);
  if (!sters) throw notFound('Exercițiul nu există.');
}
