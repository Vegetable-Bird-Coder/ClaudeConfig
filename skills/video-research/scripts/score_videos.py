#!/usr/bin/env python3
"""Score YouTube videos by quality, recency, and popularity."""

import json
import sys
from datetime import datetime, timezone

def calculate_score(video: dict) -> dict:
    """Calculate composite score for a video."""
    views = video.get('view_count', 0) or 0
    likes = video.get('like_count', 0) or 0
    upload_date = video.get('upload_date', '')
    followers = video.get('channel_follower_count', 0) or 0
    verified = video.get('channel_is_verified', False) or False

    # Like ratio
    like_ratio = likes / views if views > 0 else 0

    # Quality score (0-100, can go up to 120 with bonuses)
    if like_ratio > 0.05:
        quality = 100
    elif like_ratio > 0.03:
        quality = 80
    elif like_ratio > 0.01:
        quality = 60
    else:
        quality = 40
    if verified:
        quality += 10
    if followers > 100000:
        quality += 10
    quality = min(quality, 100)  # Cap at 100

    # Recency score
    days_old = 9999
    if upload_date and len(upload_date) == 8:
        try:
            upload = datetime.strptime(upload_date, '%Y%m%d')
            days_old = (datetime.now() - upload).days
        except:
            pass

    if days_old < 30:
        recency = 100
    elif days_old < 90:
        recency = 80
    elif days_old < 365:
        recency = 60
    elif days_old < 730:
        recency = 40
    else:
        recency = 20

    # Popularity score
    if views > 1000000:
        popularity = 100
    elif views > 100000:
        popularity = 80
    elif views > 10000:
        popularity = 60
    elif views > 1000:
        popularity = 40
    else:
        popularity = 20

    # Composite score: Quality 40%, Recency 35%, Popularity 25%
    score = int(quality * 0.4 + recency * 0.35 + popularity * 0.25)

    return {
        'title': video.get('title', ''),
        'url': video.get('webpage_url', ''),
        'channel': video.get('channel', ''),
        'duration': video.get('duration_string', ''),
        'views': views,
        'likes': likes,
        'date': upload_date,
        'like_ratio': round(like_ratio * 100, 1),
        'quality': quality,
        'recency': recency,
        'popularity': popularity,
        'score': score
    }

def main():
    # Read JSON lines from stdin
    videos = []
    for line in sys.stdin:
        line = line.strip()
        if line:
            try:
                video = json.loads(line)
                scored = calculate_score(video)
                videos.append(scored)
            except json.JSONDecodeError:
                continue

    # Sort by score descending
    videos.sort(key=lambda x: x['score'], reverse=True)

    # Output as JSON
    print(json.dumps(videos, ensure_ascii=False, indent=2))

if __name__ == '__main__':
    main()
