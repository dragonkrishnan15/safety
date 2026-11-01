# Authentic Media Sourcing Reference

One of the most obvious AI tells is the absence of real imagery, leading models to substitute:
- Floating synthetic 3D plastic spheres.
- Stock photo clichés of smiling corporate teams around a MacBook.
- Unicode emojis placed inside button elements.

Human craftsmanship demands **authentic visual grounding**. This reference provides APIs and methods for embedding real, credited, copyright-safe media.

---

## 1. The Metropolitan Museum of Art Open Access API
- **License**: Public Domain (CC0)
- **Use Case**: Editorial landing pages, historical exhibits, luxury branding, architectural showcases.
- **Endpoint**: `https://collectionapi.metmuseum.org/public/collection/v1/`
- **Example Search**:
  ```http
  GET https://collectionapi.metmuseum.org/public/collection/v1/search?hasImages=true&q=astronomy
  ```
  Returns public domain high-resolution scans of astronomical drawings, historical navigation charts, and Renaissance prints.

---

## 2. Wikimedia Commons API
- **License**: Public Domain / CC BY / CC BY-SA
- **Use Case**: Technical diagrams, hardware components, scientific apparatus, cityscapes.
- **Endpoint**:
  ```http
  https://commons.wikimedia.org/w/api.php?action=query&generator=search&gsrsearch=particle+accelerator&gsrnamespace=6&prop=imageinfo&iiprop=url|extmetadata&format=json
  ```
- **Attribution Rule**: Always embed a subtle caption or footer credit:
  ```html
  <figure class="media-container">
    <img src="https://upload.wikimedia.org/..." alt="Superconducting magnet assembly" loading="lazy" />
    <figcaption>Photo: CERN / Wikimedia Commons (CC BY-SA 4.0)</figcaption>
  </figure>
  ```

---

## 3. Stroke-Matched Vector Icon Systems
Never use raw emojis (🚀, ✨, 🔥, ✦). Standardize on one vector icon system with uniform 1.5px or 2px stroke weights:
- **Lucide Icons**: `https://lucide.dev/` (Clean, modern, accessible)
- **Heroicons**: `https://heroicons.com/` (Tailwind-native, crisp geometry)
- **Phosphor Icons**: `https://phosphoricons.com/` (Highly customizable weights)

---

## 4. Product Screenshots & Synthetic Diagram Antidote
If you need to show software in action:
1. Generate an authentic interactive canvas/SVG wireframe or state diagram rather than a stock photo.
2. Use real data schemas (e.g. realistic JSON payloads with ISO timestamps, real HTTP status codes, and concrete database queries).
