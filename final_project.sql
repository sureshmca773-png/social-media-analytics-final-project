-- SESSION 36 – FINAL PROJECT: SOCIAL MEDIA ANALYTICS

-- 1. Top Influencers (users with highest total engagement)

SELECT u.user_id, u.username,
COUNT(DISTINCT l.like_id) + COUNT(DISTINCT c.comment_id) AS total_engagement
FROM users u
LEFT JOIN posts p ON u.user_id = p.user_id
LEFT JOIN likes l ON p.post_id = l.post_id
LEFT JOIN comments c ON p.post_id = c.post_id
GROUP BY u.user_id, u.username
ORDER BY total_engagement DESC
LIMIT 5;


-- 2. Virality Report (posts with high engagement)

SELECT p.post_id, p.caption,
COUNT(DISTINCT l.like_id) + COUNT(DISTINCT c.comment_id) AS engagement
FROM posts p
LEFT JOIN likes l ON p.post_id = l.post_id
LEFT JOIN comments c ON p.post_id = c.post_id
GROUP BY p.post_id, p.caption
HAVING engagement > 50
ORDER BY engagement DESC;


-- 3. User Activity Timeline (daily posting)

SELECT DATE(posted_at) AS post_date,
COUNT(*) AS total_posts
FROM posts
GROUP BY DATE(posted_at)
ORDER BY post_date;


-- 4. Follower Growth (users with most followers)

SELECT user_id, COUNT(*) AS total_followers
FROM followers
GROUP BY user_id
ORDER BY total_followers DESC
LIMIT 5;


-- 5. Trending Hashtags (last 30 days)

SELECT hashtag, COUNT(*) AS usage_count
FROM hashtags
WHERE created_at >= CURDATE() - INTERVAL 30 DAY
GROUP BY hashtag
ORDER BY usage_count DESC
LIMIT 10;
