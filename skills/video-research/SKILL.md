---
name: video-research
description: Search and filter high-quality YouTube videos for research, then add to NotebookLM for content generation. Use when user wants to "search videos about X", "find tutorials on X", "research videos for X", or explicitly calls /video-research. Combines yt-dlp search with intelligent quality scoring (likes ratio, recency, views) and NotebookLM integration for generating podcasts, slides, mind maps from video content.
---

# Video Research Assistant

Search YouTube for high-quality videos on any topic, score them by quality/recency/popularity, and optionally add to NotebookLM for content generation.

## Prerequisites

- `yt-dlp` installed (`pip install yt-dlp`)
- `node` installed (for YouTube metadata extraction)
- `notebooklm-py` installed and authenticated (`notebooklm login`)

## Workflow

### Step 1: Search Videos

When user requests video research on a topic, parse the count (default 10):

```bash
# COUNT = user specified number or 10
# Search YouTube (fetch COUNT+5 candidates to filter down to best COUNT)
yt-dlp --flat-playlist -j "ytsearch$((COUNT+5)):<topic>" 2>/dev/null
```

### Step 2: Get Detailed Metadata

For each video from search results, fetch full metadata:

```bash
yt-dlp -j "<video_url>" 2>/dev/null | jq '{
  title, url: .webpage_url, channel, duration_string,
  view_count, like_count, upload_date,
  channel_follower_count, channel_is_verified
}'
```

### Step 3: Calculate Quality Score

Score each video (0-100) using this formula:

**Total Score = Quality(40%) + Recency(35%) + Popularity(25%)**

**Quality Score (0-100):**
- Like ratio = like_count / view_count
- ratio > 5% → 100, 3-5% → 80, 1-3% → 60, <1% → 40
- Verified channel: +10
- Followers > 100k: +10

**Recency Score (0-100):**
- Within 30 days → 100
- Within 90 days → 80
- Within 1 year → 60
- Within 2 years → 40
- Older → 20

**Popularity Score (0-100):**
- Views > 1M → 100
- 100k-1M → 80
- 10k-100k → 60
- 1k-10k → 40
- <1k → 20

### Step 4: Present Results

Display top 10 videos in a table:

| # | Title | Channel | Score | Duration | Views | Date |
|---|-------|---------|-------|----------|-------|------|
| 1 | ... | ... | 85 | 15:30 | 50k | 2025-01 |

Ask user which videos to use (e.g., "1,3,5" or "all" or "top 5").

### Step 5: Add to NotebookLM (if requested)

```bash
# Create or use existing notebook
notebooklm create "Research: <topic>"
notebooklm use <notebook_id>

# Add selected videos as sources
notebooklm source add "<video_url_1>"
notebooklm source add "<video_url_2>"
# ...
```

### Step 6: Generate Content (if requested)

Ask what to generate:
- Podcast: `notebooklm generate audio "focus on key insights"`
- Slides: `notebooklm generate slide-deck`
- Mind map: `notebooklm generate mind-map`
- Quiz: `notebooklm generate quiz`
- Summary: `notebooklm generate report --format study-guide`

## Example Usage

**User:** "Search videos about Rust programming for beginners"

**Response:**
1. Search YouTube for "Rust programming beginners tutorial"
2. Fetch metadata for top 15 results
3. Score and rank by quality
4. Present top 10 with scores
5. Ask which to add to NotebookLM
6. Add selected videos
7. Ask what content to generate

## Options

When user specifies options like "搜索 20 个" or "find 5 videos", parse and apply:

- **count N**: Number of videos to return (default: 10, max: 50)
  - Examples: "搜索 20 个视频", "find 5 videos about X", "top 15 results"
  - Search will fetch N+5 candidates to ensure enough quality results after filtering
- **lang zh/en**: Prefer specific language videos
- **min-duration**: Minimum video length (e.g., "至少 10 分钟")
- **max-age**: Maximum video age (e.g., "最近一年内")

## Scoring Script

Use the bundled Python script for reliable scoring:

```bash
# Full pipeline: search -> get metadata -> score
SKILL_DIR="$HOME/.claude/skills/video-research"
URLS=$(yt-dlp --flat-playlist --print url "ytsearch15:<topic>" 2>/dev/null)

# Collect JSON (use temp file for reliable pipeline)
TMPFILE=$(mktemp)
while IFS= read -r url; do
  yt-dlp -j "$url" 2>&1 | grep '^{' >> "$TMPFILE"
done <<< "$URLS"

# Score and output
python3 "$SKILL_DIR/scripts/score_videos.py" < "$TMPFILE"
rm "$TMPFILE"
```

The script outputs JSON with scored videos sorted by score descending.

## Notes

- YouTube search results are limited; for comprehensive research, consider multiple search queries with different keywords
- Video metadata fetching takes ~1-2 seconds per video
- NotebookLM can process YouTube videos directly as sources
- Rate limits may apply for bulk operations
