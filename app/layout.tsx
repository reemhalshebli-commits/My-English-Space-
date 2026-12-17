import './globals.css';
import type { Metadata } from 'next';
export const metadata: Metadata = { title: 'My English Space | Learn English', description: 'Learn English through stories, listening, vocabulary and practice. تعلّم الإنجليزية بالقصص والتدريب.' };
export default function RootLayout({children}:{children:React.ReactNode}) { return <html lang="en"><body>{children}</body></html>; }
