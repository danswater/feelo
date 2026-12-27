-- Columns the custom Api/Api2 code expects but no module install file defines
-- (added directly in the retired production DB). Inferred from the code;
-- extend as more endpoints are exercised locally.

ALTER TABLE engine4_whmedia_follow
  ADD COLUMN pending_approval tinyint(1) NOT NULL DEFAULT 0;
