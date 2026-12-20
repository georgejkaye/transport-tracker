import type { Metadata } from "next"
import { Inter } from "next/font/google"
import "./globals.css"
import { ReactQueryClientProvider } from "./api/ReactQueryClientProvider"
import { UserProvider } from "./contexts/user"
import TopBar from "./components/TopBar"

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
    <ReactQueryClientProvider>
      <UserProvider>
        <html lang="en">
          <body className={inter.className}>
            <TopBar />
            <main className="items-center flex flex-col justify-between p-4 flex">
              <div className="w-full lg:max-w-[92rem]">{children}</div>
            </main>
            <link
              href="https://unpkg.com/maplibre-gl@4.7.0/dist/maplibre-gl.css"
              rel="stylesheet"
            />
          </body>
        </html>
      </UserProvider>
    </ReactQueryClientProvider>
  )
}
