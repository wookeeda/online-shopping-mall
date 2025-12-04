import { Button } from '@shop/ui'
import type { Product } from '@shop/shared'

export default function Home() {
  return (
    <main className="min-h-screen p-24">
      <div className="max-w-5xl mx-auto">
        <h1 className="text-4xl font-bold mb-8">
          Welcome to Online Shopping Mall
        </h1>
        <p className="text-lg mb-4">
          This is a modern e-commerce platform built with:
        </p>
        <ul className="list-disc list-inside mb-8 space-y-2">
          <li>Next.js 14 (Frontend)</li>
          <li>NestJS (Backend)</li>
          <li>PostgreSQL + Redis</li>
          <li>pnpm Workspace (Monorepo)</li>
        </ul>
        <Button variant="primary" size="lg">
          Get Started
        </Button>
      </div>
    </main>
  )
}
