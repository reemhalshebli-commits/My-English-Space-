import type { Config } from 'tailwindcss';
const config: Config = { content: ['./app/**/*.{ts,tsx}', './components/**/*.{ts,tsx}'], theme: { extend: { colors: { ink: '#28245E', lilac: '#7767E8', peach: '#FFB99E', mint: '#BCEBD9' }, boxShadow: { soft: '0 12px 40px rgba(52,45,120,.10)' } } }, plugins: [] }; export default config;
