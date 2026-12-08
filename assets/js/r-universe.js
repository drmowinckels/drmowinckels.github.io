document.querySelectorAll(".r-universe").forEach(async (box) => {
  const { universe, prefix = "", exclude = "" } = box.dataset;
  const skip = new Set(exclude.split(/\s+/));
  try {
    const response = await fetch(
      `https://${universe}.r-universe.dev/api/packages`,
    );
    if (!response.ok) return;
    const packages = (await response.json())
      .filter(
        (p) => p.Title && p.Package.startsWith(prefix) && !skip.has(p.Package),
      )
      .sort((a, b) => a.Package.localeCompare(b.Package));
    if (!packages.length) return;

    const count = document.createElement("p");
    count.className = "meta";
    count.textContent = `${packages.length} packages, live from r-universe`;

    const list = document.createElement("ul");
    list.className = "r-universe-list";
    for (const pkg of packages) {
      const item = list.appendChild(document.createElement("li"));
      const link = item.appendChild(document.createElement("a"));
      link.href = `https://${universe}.r-universe.dev/${pkg.Package}`;
      link.textContent = pkg.Package;
      const version = item.appendChild(document.createElement("span"));
      version.className = "tnum";
      version.textContent = ` v${pkg.Version}`;
      // Every title ends "… for the 'ggseg' Ecosystem"; the list says that already.
      item.append(
        ` · ${pkg.Title.replace(/\s+/g, " ").replace(/\s+for the .*$/i, "")}`,
      );
    }
    box.prepend(count, list);
  } catch {
    // The link to the universe stays as the fallback.
  }
});
