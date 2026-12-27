-- Columns the custom Api/Api2 code expects but no module install file defines
-- (added directly in the retired production DB). Inferred from the code;
-- extend as more endpoints are exercised locally.

ALTER TABLE engine4_whmedia_follow
  ADD COLUMN pending_approval tinyint(1) NOT NULL DEFAULT 0;

-- Hashtag follows. Every activity feed query UNIONs over this table, so the
-- home feed fails without it. Columns from Api/Api/Hashtag.php (follow_id,
-- hashtag_id, follower_id) and the feed queries (creation_date, never set on
-- insert by the code, hence the default).
CREATE TABLE IF NOT EXISTS engine4_whmedia_followhashtag (
  follow_id     int(10) unsigned NOT NULL AUTO_INCREMENT,
  hashtag_id    int(11) unsigned NOT NULL,
  follower_id   int(10) unsigned NOT NULL,
  creation_date datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (follow_id),
  UNIQUE KEY hashtag_follower (hashtag_id, follower_id),
  KEY follower_id (follower_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
