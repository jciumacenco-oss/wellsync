import { notFound } from '../errors/AppError';
import type { Repository } from '../repositories/base.repository';
import type { ListParams } from '../utils/listQuery';

/**
 * STRATUL DE LOGICĂ (generic): aplică regulile comune (404 pentru element inexistent)
 * peste repository. Regulile speciale ale unei entități se adaugă în serviciul ei.
 */
export function createService<T = Record<string, unknown>>(repository: Repository<T>, notFoundMessage: string) {
  return {
    list: (params: ListParams) => repository.findPage(params),

    async getById(id: number): Promise<T> {
      const element = await repository.findById(id);
      if (!element) throw notFound(notFoundMessage);
      return element;
    },

    create: (data: unknown) => repository.create(data),

    async update(id: number, data: unknown): Promise<T> {
      const element = await repository.update(id, data);
      if (!element) throw notFound(notFoundMessage);
      return element;
    },

    async remove(id: number): Promise<void> {
      const sters = await repository.remove(id);
      if (!sters) throw notFound(notFoundMessage);
    },
  };
}

export type Service<T = Record<string, unknown>> = ReturnType<typeof createService<T>>;
