import React, { startTransition } from 'react'
import { createRoot } from 'react-dom/client'
import { Analytics } from '@vercel/analytics/react'

import { ConfigProvider } from './components/config/context/ConfigProvider'
import { App } from './components/App'
import { watchInputType } from './components/config/inputType'
import { guardFileDrops } from './utils/fileDropGuard'
import { startupTimeline } from './visualization/perf/startup'

/** Mounts the UI into #root (index.tsx decides when). */
export const mountUi = (): void => {
  startupTimeline.mark('ui-start')
  watchInputType()
  guardFileDrops(window)
  const rootEl = document.getElementById('root')
  if (!rootEl) return
  const root = createRoot(rootEl)
  // A transition, so React renders the tree in slices between frames instead of holding the visuals for the whole render.
  startTransition(() => root.render(
    <ConfigProvider>
      <App />
    </ConfigProvider>,
    <Analytics />
  ))
}