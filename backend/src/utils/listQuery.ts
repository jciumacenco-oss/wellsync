import { AppError, type ErrorDetail } from '../errors/AppError';

export type FilterType = 'int' | 'string' | 'date';
export type SortOrder = 'asc' | 'desc';

export interface ListParams {
  page: number;
  limit: number;
  sort: string;
  order: SortOrder;
  q?: string;
  filters: Record<string, string | number>;
}

export interface ListQueryConfig {
  sortable: string[];
  defaultSort: { field: string; order: SortOrder };
  filters?: Record<string, FilterType>;
}

type RawQuery = Record<string, unknown>;

function text(v: unknown): string | undefined {
  if (typeof v !== 'string') return undefined;
  const t = v.trim();
  return t === '' ? undefined : t;
}

function intParam(raw: unknown, name: string, min: number, max: number, def: number, errors: ErrorDetail[]): number {
  const t = text(raw);
  if (t === undefined) return def;
  const n = Number(t);
  if (!Number.isInteger(n) || n < min || n > max) {
    errors.push({ field: name, message: `${name} trebuie să fie un număr întreg între ${min} și ${max}.` });
    return def;
  }
  return n;
}

/**
 * Citește și validează parametrii de listare din URL:
 * ?page=1&limit=10&sort=titlu&order=asc&q=text&<filtru>=valoare
 * Parametri greșiți → 400 cu lista câmpurilor greșite.
 */
export function parseListQuery(query: RawQuery, cfg: ListQueryConfig): ListParams {
  const errors: ErrorDetail[] = [];

  const page = intParam(query.page, 'page', 1, 1_000_000, 1, errors);
  const limit = intParam(query.limit, 'limit', 1, 100, 10, errors);

  let sort = cfg.defaultSort.field;
  const sortRaw = text(query.sort);
  if (sortRaw !== undefined) {
    if (cfg.sortable.includes(sortRaw)) sort = sortRaw;
    else errors.push({ field: 'sort', message: `sort trebuie să fie unul dintre: ${cfg.sortable.join(', ')}.` });
  }

  let order: SortOrder = sortRaw === undefined ? cfg.defaultSort.order : 'asc';
  const orderRaw = text(query.order)?.toLowerCase();
  if (orderRaw !== undefined) {
    if (orderRaw === 'asc' || orderRaw === 'desc') order = orderRaw;
    else errors.push({ field: 'order', message: 'order trebuie să fie asc sau desc.' });
  }

  const q = text(query.q);
  if (q !== undefined && q.length > 100) errors.push({ field: 'q', message: 'q poate avea cel mult 100 de caractere.' });

  const filters: Record<string, string | number> = {};
  for (const [name, type] of Object.entries(cfg.filters ?? {})) {
    const t = text(query[name]);
    if (t === undefined) continue;
    if (type === 'int') {
      const n = Number(t);
      if (!Number.isInteger(n)) errors.push({ field: name, message: `${name} trebuie să fie un număr întreg.` });
      else filters[name] = n;
    } else if (type === 'date') {
      if (!/^\d{4}-\d{2}-\d{2}$/.test(t)) errors.push({ field: name, message: `${name} trebuie să aibă formatul AAAA-LL-ZZ.` });
      else filters[name] = t;
    } else {
      filters[name] = t;
    }
  }

  if (errors.length) throw new AppError(400, 'VALIDATION_ERROR', 'Parametrii cererii nu sunt valizi.', errors);
  return { page, limit, sort, order, q, filters };
}
