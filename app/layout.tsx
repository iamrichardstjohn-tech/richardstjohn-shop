import type { ReactNode } from 'react';
import './globals.css';
export const metadata={title:'Richard St John | Collection 01',description:'Built on legacy. Designed for greatness.'};
export default function Layout({children}:{children:ReactNode}){return <html lang="en"><body>{children}</body></html>}