import { QuartzTransformerPlugin } from "../types"

export const FolderMocSlug: QuartzTransformerPlugin = () => {
  return {
    name: "FolderMocSlug",
    transform(ctx, file) {
      try {
        const slug = file.data.slug

        // Prevent slug path stacking: if it's an array, collapse to string
        if (slug && Array.isArray(slug)) {
          file.data.slug = slug.join("/")
        }

        // Optional: strip duplicate folder names if a MOC shares the folder name
        if (typeof file.data.slug === "string") {
          const parts = file.data.slug.split("/")
          const deduped = parts.filter((p, i) => p !== parts[i + 1])
          file.data.slug = deduped.join("/")
        }
      } catch (e) {
        // NEVER throw inside a transformer. Log and continue.
        console.error("[FolderMocSlug] transform error:", e)
      }
      return file
    },
  }
}