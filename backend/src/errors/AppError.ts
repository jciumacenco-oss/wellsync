export interface ErrorDetail {
  field: string;
  message: string;
}

/** Eroare "așteptată" a aplicației: are cod HTTP, cod intern și mesaj pentru client. */
export class AppError extends Error {
  constructor(
    public readonly status: number,
    public readonly code: string,
    message: string,
    public readonly details?: ErrorDetail[],
  ) {
    super(message);
    this.name = 'AppError';
  }
}

export const notFound = (message: string) => new AppError(404, 'NOT_FOUND', message);
export const badRequest = (message: string) => new AppError(400, 'BAD_REQUEST', message);
export const conflict = (message: string) => new AppError(409, 'CONFLICT', message);
