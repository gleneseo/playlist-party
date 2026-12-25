"use client";

import { notFound } from "next/navigation";
import { useSyncExternalStore } from "react";

const subscribe = () => () => undefined;

/**
 * Shows the not-found page in place of the page it is rendered on. Use it
 * instead of `notFound()` anywhere under a `<Suspense>`.
 *
 * Calling `notFound()` there makes the server give up on a section it has
 * already begun to stream, which React reports in the browser as error #419
 * whenever hydration reaches the section first. Here the server finishes the
 * section, and `notFound()` is only called in the browser, once hydrated.
 */
function MissingPage() {
  const hydrated = useSyncExternalStore(
    subscribe,
    () => true,
    () => false,
  );

  if (hydrated) {
    notFound();
  }

  return null;
}

export { MissingPage };
