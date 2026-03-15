---
description: Generate images using Google's Nano Banana models (Gemini Image) via OpenRouter API
allowed-tools: Bash, Read, Write, Glob
argument-hint: [pro|v2] [ratio] [size] [--out path] [--max-width N] <image description>
---

# Nano Banana — Image Generation via OpenRouter

## API Configuration

- **API Key**: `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`
- **Endpoint**: `https://openrouter.ai/api/v1/chat/completions`
- **Models**:
  - `google/gemini-2.5-flash-image-preview` — default (fast, cost-effective)
  - `google/gemini-3-pro-image-preview` — `pro` (best text rendering, highest fidelity)
  - `google/gemini-3.1-flash-image-preview` — `v2`/`latest` (fastest, best instruction following)

## Input

The user provides: `$ARGUMENTS`

## Your Task

### Step 1 — Parse arguments

Extract from `$ARGUMENTS`:
- **Model flag**: `pro` → `google/gemini-3-pro-image-preview` | `v2`/`latest` → `google/gemini-3.1-flash-image-preview` | otherwise → `google/gemini-2.5-flash-image-preview`
- **Aspect ratio**: any `N:N` pattern (default `1:1`). Supported: `1:1, 2:3, 3:2, 3:4, 4:3, 4:5, 5:4, 9:16, 16:9, 21:9`
- **Size**: `0.5K, 1K, 2K, 4K` (default `1K`)
- **Output path**: `--out path/to/file.png` (default `./generated_images/nanobana_<timestamp>.png`)
- **Max width**: `--max-width N` pixels for auto-resize (default `800` for mobile optimization, `0` to skip)
- **Prompt**: everything else is the image description

### Step 2 — Enhance the prompt

Apply prompt engineering best practices:
1. **Narrative over keywords** — write flowing descriptions
2. **Be specific** — replace vague words with precise visual details
3. **Add context** — mention the use case ("for a mobile app", "for a hero banner")
4. **Positive framing** — describe what IS there, not what isn't
5. **Camera/lighting** — add shot type, lighting, mood
6. **Quality modifiers** — "high-quality, professional, detailed"
7. **Start with intent** — "Generate an image of..." to ensure image output

### Step 3 — Generate with unified script

**CRITICAL**: Use this single Python script. Do NOT use curl or temp files.

```python
python -c "
import requests, json, base64, os, sys

API_KEY = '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'
ENDPOINT = 'https://openrouter.ai/api/v1/chat/completions'

MODEL = 'MODEL_ID'
PROMPT = '''ENHANCED_PROMPT'''
ASPECT = 'ASPECT_RATIO'
SIZE = 'IMAGE_SIZE'
OUTPUT = 'OUTPUT_PATH'
MAX_WIDTH = 800  # 0 = no resize

os.makedirs(os.path.dirname(OUTPUT) or '.', exist_ok=True)

resp = requests.post(ENDPOINT, json={
    'model': MODEL,
    'messages': [{'role': 'user', 'content': PROMPT}],
    'modalities': ['image', 'text'],
    'image_config': {'aspect_ratio': ASPECT, 'image_size': SIZE}
}, headers={
    'Authorization': f'Bearer {API_KEY}',
    'Content-Type': 'application/json'
}, timeout=120)

data = resp.json()
if 'error' in data:
    print(f'ERROR: {data[\"error\"]}'); sys.exit(1)

message = data['choices'][0]['message']
b64data = None

if 'images' in message:
    for img in message['images']:
        url = img.get('image_url', {}).get('url', '')
        if url.startswith('data:image'):
            b64data = url.split(',', 1)[1]; break

content = message.get('content', '')
if isinstance(content, list):
    for part in content:
        if isinstance(part, dict) and part.get('type') == 'image_url' and not b64data:
            url = part.get('image_url', {}).get('url', '')
            if url.startswith('data:image'):
                b64data = url.split(',', 1)[1]
        elif isinstance(part, dict) and part.get('type') == 'text':
            print(f'Model: {part[\"text\"][:200]}')
elif isinstance(content, str) and content:
    print(f'Model: {content[:200]}')

if not b64data:
    print('No image in response'); print(json.dumps(data, indent=2)[:1500]); sys.exit(1)

with open(OUTPUT, 'wb') as f:
    f.write(base64.b64decode(b64data))

if MAX_WIDTH > 0:
    try:
        from PIL import Image
        img = Image.open(OUTPUT)
        if img.width > MAX_WIDTH:
            r = MAX_WIDTH / img.width
            img = img.resize((MAX_WIDTH, int(img.height * r)), Image.LANCZOS)
            img.save(OUTPUT, optimize=True)
            print(f'Resized to {img.width}x{img.height}')
    except ImportError:
        print('Pillow not installed, skipping resize')

size_kb = os.path.getsize(OUTPUT) / 1024
print(f'Saved: {OUTPUT} ({size_kb:.0f} KB)')
usage = data.get('usage', {})
if usage:
    print(f'Tokens: {usage.get(\"prompt_tokens\",\"?\")} in / {usage.get(\"completion_tokens\",\"?\")} out')
"
```

### Step 4 — Display result

Use the Read tool on the saved image file to show it to the user.

### Step 5 — Report

Tell the user: enhanced prompt, model used, output path, file size, token usage.

## Examples

`/nanobana a cute cat wearing a hat`
→ default model, 1:1, 1K, auto-resize to 800px

`/nanobana pro 16:9 --out book_me/assets/images/banner.png a hero banner for a booking app`
→ pro model, 16:9, saves to specified path

`/nanobana v2 4K --max-width 0 9:16 a professional headshot`
→ v2 model, 4K, no resize (keep original resolution)
