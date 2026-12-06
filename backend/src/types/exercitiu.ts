/** Entitatea Exercitiu din schema bazei de date (Laborator 3). */
export interface Exercitiu {
  id: number;
  titlu: string;
  descriere: string;
  durataMinute: number;
  categorie: string | null;
}
