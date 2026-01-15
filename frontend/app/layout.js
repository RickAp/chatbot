import './globals.css'

export const metadata = {
  title: 'ChatBot - Asistente Virtual',
  description: 'Bot conversacional inteligente',
}

export default function RootLayout({ children }) {
  return (
    <html lang="es">
      <body>{children}</body>
    </html>
  )
}

