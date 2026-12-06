import type { Exercitiu } from '../types/exercitiu';

/**
 * STRATUL DE ACCES LA DATE.
 * Deocamdată datele sunt un array în memorie (mock). La perechea 7.2 se
 * înlocuiește DOAR acest fișier cu acces la PostgreSQL; rutele, controllerele
 * și serviciile rămân neschimbate.
 */
const exercitii: Exercitiu[] = [
  { id: 1, titlu: 'Respirație 4-7-8', descriere: 'Inspiră pe nas 4 secunde, ține aerul 7 secunde, expiră lent pe gură 8 secunde. Repetă de 4 ori, într-un ritm confortabil.', durataMinute: 5, categorie: 'Respirație' },
  { id: 2, titlu: 'Respirație pătrată', descriere: 'Inspiră 4 secunde, ține 4, expiră 4, ține 4. Imaginează-ți că urmărești laturile unui pătrat.', durataMinute: 4, categorie: 'Respirație' },
  { id: 3, titlu: 'Scanare corporală', descriere: 'Mută atenția lent de la picioare spre cap, observând fiecare zonă a corpului fără să o judeci.', durataMinute: 10, categorie: 'Mindfulness' },
  { id: 4, titlu: 'Mindfulness de 5 minute', descriere: 'Stai confortabil și observă senzațiile, sunetele și gândurile care apar, fără a încerca să le schimbi.', durataMinute: 5, categorie: 'Mindfulness' },
  { id: 5, titlu: 'Plimbare conștientă', descriere: 'Mergi în ritm lent și observă pașii, respirația și mediul din jur. Lasă telefonul în buzunar.', durataMinute: 15, categorie: 'Mișcare' },
  { id: 6, titlu: 'Întinderi ușoare', descriere: 'Câteva întinderi blânde pentru gât, umeri și spate, pentru a elibera tensiunea acumulată la birou.', durataMinute: 8, categorie: 'Mișcare' },
  { id: 7, titlu: 'Relaxare musculară progresivă', descriere: 'Încordează câte un grup de mușchi timp de câteva secunde, apoi relaxează-l complet, de la picioare spre față.', durataMinute: 12, categorie: 'Relaxare' },
  { id: 8, titlu: 'Jurnal de recunoștință', descriere: 'Notează trei lucruri mărunte pentru care ești recunoscător azi.', durataMinute: 6, categorie: 'Scriere' },
];

export const findAll = (): Exercitiu[] => exercitii;

export const findById = (id: number): Exercitiu | undefined =>
  exercitii.find((e) => e.id === id);
