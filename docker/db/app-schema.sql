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

-- Mobile push device registrations. Api_Library_MobileNotifier reads it on
-- every direct follow (and other notifications); empty locally, so no push is
-- sent. Columns from Api/Model/DbTable/PushNotifications.php (register,
-- unregister, getNotificationType); the primary key name is not referenced.
CREATE TABLE IF NOT EXISTS engine4_api_pushnotifications (
  pushnotification_id int(10) unsigned NOT NULL AUTO_INCREMENT,
  user_id             int(10) unsigned NOT NULL,
  device_id           varchar(255) NOT NULL,
  type                varchar(16) NOT NULL,
  unique_id           varchar(255) DEFAULT NULL,
  PRIMARY KEY (pushnotification_id),
  KEY user_id (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
