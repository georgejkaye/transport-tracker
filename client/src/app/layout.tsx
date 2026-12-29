import type { Metadata } from "next"
import { Inter } from "next/font/google"
import "./globals.css"
import { UserProvider } from "./contexts/user"
import TopBar from "./components/TopBar"
import { ReactQueryClientProvider } from "./contexts/client"

const inter = Inter({ subsets: ["latin"] })

export const metadata: Metadata = {
  title: "Transport tracker",
  description: "Keep track of public transport journeys",
}

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode
}>) {
  return (
    <html lang="en">
      <head>
        <link
          href="https://unpkg.com/maplibre-gl@4.7.0/dist/maplibre-gl.css"
          rel="stylesheet"
        />
      </head>
      <body className={inter.className}>
        <ReactQueryClientProvider>
          <UserProvider>
            <TopBar />
            <main className="items-center flex flex-col justify-between p-4 flex">
              <div className="w-full lg:max-w-[92rem]">{children}</div>
            </main>
          </UserProvider>
        </ReactQueryClientProvider>
      </body>
    </html >
  )
}
