document.querySelectorAll(".r-universe-count").forEach(async (slot) => {
  const { universe, prefix = "", exclude = "" } = slot.dataset;
  const skip = new Set(exclude.split(/\s+/));
  try {
    const response = await fetch(
      `https://${universe}.r-universe.dev/api/packages`,
    );
    if (!response.ok) return;
    const count = (await response.json()).filter(
      (p) => p.Title && p.Package.startsWith(prefix) && !skip.has(p.Package),
    ).length;
    if (count) slot.textContent = count;
  } catch {
    // The fallback wording stays.
  }
});
