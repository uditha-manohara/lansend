import { StrictMode } from 'react';
import { createRoot } from 'react-dom/client';
import App from './App';
import './styles.css';

const requestedRoute = new URLSearchParams(window.location.search).get('route');
if (requestedRoute?.startsWith('/')) {
  const basePath = import.meta.env.BASE_URL === '/' ? '' : import.meta.env.BASE_URL.replace(/\/$/, '');
  window.history.replaceState({}, '', `${basePath}${requestedRoute}`);
}

createRoot(document.getElementById('root')!).render(
  <StrictMode>
    <App />
  </StrictMode>,
);
