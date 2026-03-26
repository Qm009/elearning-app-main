// API Base URL - utilise la variable d'environnement en production, localhost en dev
export const API_BASE_URL = import.meta.env.VITE_API_BASE_URL || 'http://localhost:5050';
