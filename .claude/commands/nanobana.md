---
description: Generate images using Google's Nano Banana 2 (Gemini 3.1 Flash Image) model via OpenRouter API
allowed-tools: Bash(curl:*), Bash(python*), Bash(ls:*), Bash(mkdir:*), Read, Write
argument-hint: [options] <image description>
---

# Nano Banana 2 — Image Generation via OpenRouter

## API Configuration

- **API Key**: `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`
- **Endpoint**: `https://openrouter.ai/api/v1/chat/completions`
- **Default model**: `google/gemini-2.5-flash-image-preview` (fast, cost-effective)
- **Pro model**: `google/gemini-3-pro-image-preview` (best text rendering, highest fidelity)
- **Latest model (v2)**: `google/gemini-3.1-flash-image-preview` (Nano Banana 2 — fastest, best instruction following, extended aspect ratios)

## Rate Limits

- **RPM**: 80 requests/minute
- **RPD**: 2,000 requests/day

## Pricing

- Input: $0.50/M tokens | Output: $3.00/M tokens | Image output: $60/M tokens

## Input

The user provides: `$ARGUMENTS`

This can be:
1. A **text prompt** describing the image to generate
2. A **text prompt + options** like aspect ratio, size, model choice, output path

## Your Task

### Step 1 — Parse the user's request

Extract from `$ARGUMENTS`:
- **Prompt**: The image description (required — everything that isn't an option flag)
- **Aspect ratio**: Default `1:1`. Supported: `1:1, 2:3, 3:2, 3:4, 4:3, 4:5, 5:4, 9:16, 16:9, 21:9`. Extended (v2 only): `1:4, 4:1, 1:8, 8:1`
- **Size**: Default `1K`. Options: `0.5K` (v2 only), `1K, 2K, 4K`
- **Model**: Default → `google/gemini-2.5-flash-image-preview`. Flags: `pro` → `google/gemini-3-pro-image-preview` | `latest` or `v2` → `google/gemini-3.1-flash-image-preview`
- **Output path**: Default `./generated_images/nanobana_<timestamp>.png`

### Step 2 — Enhance the prompt (CRITICAL)

Apply these best practices from Google's official documentation to improve the user's raw prompt:

**Prompt Engineering Rules:**

1. **Describe the scene narratively** — Don't just list keywords. Write a rich, flowing description.
2. **Be specific** — Instead of "fantasy armor", say "ornate elven plate armor, etched with silver leaf patterns, catching the light of a sunset".
3. **Provide context and intent** — Explain the purpose (e.g., "for a mobile app icon", "for a hero banner").
4. **Use positive language** — Describe what you WANT, not what you don't. Instead of "no cars", say "an empty, deserted street".
5. **Control the camera** — Use photographic terms: "wide-angle shot", "macro shot", "low-angle perspective", "bird's eye view".
6. **Add quality modifiers** — Append: "high-quality, professional, detailed, sharp focus, vivid colors" when appropriate.
7. **For photorealistic images** — Include: shot type, camera details, lighting, mood, lens specifications.
8. **For stylized/artistic images** — Specify: art style, color palette, line style, background treatment.
9. **For text in images** — Keep text under 25 characters, be explicit about font style, placement, spacing. Use `pro` model for best text rendering.
10. **Start with intent phrase** — Begin with "Generate an image of" or "Create an image of" to ensure image output.
11. **For complex scenes** — Split into layers: "First, the background shows... Then, in the foreground..."
12. **Iterative refinement** — If the user is unhappy, make small targeted changes to the prompt rather than rewriting entirely.

**Enhancement process:**
- Take the user's raw prompt
- Enrich it with descriptive details, quality modifiers, and camera/lighting terms
- Show the user both the **original** and **enhanced** prompt before generating
- Ask for confirmation or let them adjust

### Step 3 — Generate the image

Build and execute the curl command. Write the full JSON body to a temp file first to avoid shell escaping issues:

```bash
# Write request body to temp file
python -c "
import json, sys, time

prompt = '''ENHANCED_PROMPT_HERE'''

body = {
    'model': 'MODEL_ID',
    'messages': [
        {'role': 'user', 'content': prompt}
    ],
    'modalities': ['image', 'text'],
    'image_config': {
        'aspect_ratio': 'ASPECT_RATIO',
        'image_size': 'SIZE'
    }
}

with open('/tmp/nanobana_request.json', 'w') as f:
    json.dump(body, f)
print('Request body written')
"
```

Then call the API:

```bash
curl -s -X POST "https://openrouter.ai/api/v1/chat/completions" \
  -H "Authorization: Bearer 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" \
  -H "Content-Type: application/json" \
  -d @/tmp/nanobana_request.json \
  -o /tmp/nanobana_response.json
```

### Step 4 — Save the image

1. Create `./generated_images/` directory if it doesn't exist
2. Extract and decode the base64 image from the OpenRouter response
3. Save as PNG:

```bash
python -c "
import json, base64, sys, time, os

os.makedirs('generated_images', exist_ok=True)

with open('/tmp/nanobana_response.json', 'r') as f:
    response = json.load(f)

if 'error' in response:
    print(f'API ERROR: {response[\"error\"]}')
    sys.exit(1)

message = response['choices'][0]['message']
timestamp = int(time.time())
saved = False

# Check for images in the response
if 'images' in message:
    for i, img in enumerate(message['images']):
        url = img.get('image_url', {}).get('url', '')
        if url.startswith('data:image'):
            header, b64data = url.split(',', 1)
            ext = 'png'
            if 'jpeg' in header or 'jpg' in header:
                ext = 'jpg'
            path = f'generated_images/nanobana_{timestamp}_{i}.{ext}'
            with open(path, 'wb') as f:
                f.write(base64.b64decode(b64data))
            print(f'Image saved: {path}')
            saved = True

# Also check content if it's a list (some models return images in content array)
content = message.get('content', '')
if isinstance(content, list):
    for i, part in enumerate(content):
        if isinstance(part, dict) and part.get('type') == 'image_url':
            url = part.get('image_url', {}).get('url', '')
            if url.startswith('data:image'):
                header, b64data = url.split(',', 1)
                ext = 'png'
                if 'jpeg' in header or 'jpg' in header:
                    ext = 'jpg'
                path = f'generated_images/nanobana_{timestamp}_{i}.{ext}'
                with open(path, 'wb') as f:
                    f.write(base64.b64decode(b64data))
                print(f'Image saved: {path}')
                saved = True
        elif isinstance(part, dict) and part.get('type') == 'text':
            print(f'Model says: {part[\"text\"]}')

if isinstance(content, str) and content:
    print(f'Model says: {content}')

if not saved:
    print('WARNING: No image found in response. Full response:')
    print(json.dumps(response, indent=2)[:2000])
"
```

### Step 5 — Report results

Tell the user:
- The **enhanced prompt** used
- The **model** used
- The **output file path(s)**
- The **aspect ratio** and **size**
- Any **text response** from the model
- The **cost estimate** based on token usage if available in the response

### Step 6 — Open the image

After saving, use the Read tool to display the generated image to the user so they can see the result directly.

## Error Handling

- **Safety block**: Inform user, suggest rephrasing the prompt more specifically with artistic intent
- **Rate limited**: Inform about limits (80 RPM, 2000 RPD)
- **No image in response**: Verify `modalities` includes `"image"`, check if model supports image output
- **401 Unauthorized**: API key issue — check key validity
- **402 Payment Required**: Insufficient credits on OpenRouter

## Examples

User: `/nanobana a cute cat wearing a hat`
→ Model: google/gemini-2.5-flash-image-preview, Ratio: 1:1, Size: 1K
→ Enhanced: "Generate an image of an adorable fluffy tabby cat wearing a vintage knitted beanie hat, sitting on a sunlit wooden windowsill. Soft natural lighting, warm tones, shallow depth of field, high-quality, detailed fur texture, cozy atmosphere."

User: `/nanobana pro 16:9 a hero banner for a booking app`
→ Model: google/gemini-3-pro-image-preview, Ratio: 16:9, Size: 1K
→ Enhanced: "Generate an image of a modern, sleek hero banner for a premium booking and appointment scheduling mobile application. Clean gradient background transitioning from deep navy blue to soft teal. Abstract geometric shapes suggesting calendars and time. Minimalist style, professional, high-quality, sharp, suitable for a mobile app header."

User: `/nanobana v2 4K 9:16 a professional headshot`
→ Model: google/gemini-3.1-flash-image-preview, Ratio: 9:16, Size: 4K
→ Enhanced: "Generate an image of a professional corporate headshot portrait. Subject facing slightly off-camera with a confident, approachable expression. Studio lighting with soft key light and subtle rim light. Clean neutral gray background with slight gradient. Sharp focus on eyes, shallow depth of field, high-quality, photorealistic, suitable for LinkedIn or company website."
