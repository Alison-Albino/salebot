SET 
  SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET 
  time_zone = "+00:00";
CREATE TABLE `activity_logs` (
  `id` bigint UNSIGNED NOT NULL, 
  `user_id` bigint UNSIGNED DEFAULT NULL, 
  `url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `method` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `ip` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `browser` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `platform` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
INSERT INTO `activity_logs` (
  `id`, `user_id`, `url`, `method`, `ip`, 
  `browser`, `platform`, `created_at`, 
  `updated_at`
) 
VALUES 
  (
    15, 4, 'https://tester.local/login', 
    'POST', '127.0.0.1', 'Google Chrome', 
    'windows', '2025-05-19 04:47:47', 
    '2025-05-19 04:47:47'
  ), 
  (
    16, 1, 'https://tester.local/login', 
    'POST', '127.0.0.1', 'Google Chrome', 
    'windows', '2025-05-19 04:51:50', 
    '2025-05-19 04:51:50'
  );
CREATE TABLE `addons` (
  `id` bigint UNSIGNED NOT NULL, 
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `addon_identifier` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `activation_code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '100', 
  `version` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `description` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `image` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `status` tinyint(1) NOT NULL DEFAULT '1', 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `api_keys` (
  `id` bigint UNSIGNED NOT NULL, 
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '0 inactive, 1 active', 
  `user_id` bigint UNSIGNED DEFAULT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `api_key_languages` (
  `id` bigint UNSIGNED NOT NULL, 
  `api_key_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `title` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `lang` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'en', 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `bot_groups` (
  `id` bigint UNSIGNED NOT NULL, 
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `group_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `super` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `client_setting_id` bigint UNSIGNED NOT NULL, 
  `client_id` bigint UNSIGNED DEFAULT NULL, 
  `is_admin` enum('0', '1') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0', 
  `type` enum('whatsapp', 'telegram') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'telegram', 
  `group_type` enum(
    'private', 'public', 'supergroup'
  ) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'public', 
  `supergroup_subscriber_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `status` tinyint(1) NOT NULL DEFAULT '1', 
  `created_by` bigint UNSIGNED DEFAULT NULL, 
  `updated_by` bigint UNSIGNED DEFAULT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL, 
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `bot_replies` (
  `id` bigint UNSIGNED NOT NULL, 
  `client_id` bigint UNSIGNED DEFAULT NULL, 
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `reply_type` enum(
    'canned_response', 'exact_match', 
    'contains'
  ) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'contains', 
  `reply_using_ai` tinyint DEFAULT '0', 
  `reply_text` text COLLATE utf8mb4_unicode_ci, 
  `keywords` text COLLATE utf8mb4_unicode_ci, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL, 
  `status` tinyint(1) NOT NULL DEFAULT '1', 
  `type` enum('messenger', 'whatsapp') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'whatsapp', 
  `created_by` bigint UNSIGNED DEFAULT NULL, 
  `updated_by` bigint UNSIGNED DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `bot_replie_templates` (
  `id` bigint UNSIGNED NOT NULL, 
  `bot_reply_id` bigint UNSIGNED DEFAULT NULL, 
  `template_id` bigint UNSIGNED DEFAULT NULL, 
  `header_text` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT '', 
  `footer_text` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT '', 
  `header_image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT '', 
  `header_audio` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `header_video` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT '', 
  `header_location` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT '', 
  `header_document` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT '', 
  `components` text COLLATE utf8mb4_unicode_ci NOT NULL, 
  `buttons` text COLLATE utf8mb4_unicode_ci, 
  `component_header` text COLLATE utf8mb4_unicode_ci, 
  `component_body` text COLLATE utf8mb4_unicode_ci, 
  `component_buttons` text COLLATE utf8mb4_unicode_ci, 
  `message_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'text', 
  `status` tinyint(1) NOT NULL DEFAULT '1', 
  `source` enum('whatsapp', 'telegram') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'whatsapp', 
  `created_by` bigint UNSIGNED DEFAULT NULL, 
  `updated_by` bigint UNSIGNED DEFAULT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `bot_reply_error_logs` (
  `id` bigint UNSIGNED NOT NULL, 
  `flow_id` bigint UNSIGNED DEFAULT NULL, 
  `message_id` bigint UNSIGNED DEFAULT NULL, 
  `contact_id` bigint UNSIGNED DEFAULT NULL, 
  `error_message` text COLLATE utf8mb4_unicode_ci NOT NULL, 
  `error_trace` text COLLATE utf8mb4_unicode_ci, 
  `status_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `type` enum(
    'whatsapp', 'telegram', 'messenger', 
    'instagram'
  ) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'whatsapp', 
  `occurred_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `campaigns` (
  `id` bigint UNSIGNED NOT NULL, 
  `client_setting_id` bigint UNSIGNED DEFAULT NULL, 
  `campaign_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `total_contact` int NOT NULL DEFAULT '0', 
  `total_sent` int NOT NULL DEFAULT '0', 
  `total_delivered` int NOT NULL DEFAULT '0', 
  `total_read` int NOT NULL DEFAULT '0', 
  `total_failed` int NOT NULL DEFAULT '0', 
  `media_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `url_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `campaign_type` enum(
    'whatsapp', 'telegram', 'messenger'
  ) COLLATE utf8mb4_unicode_ci DEFAULT 'whatsapp', 
  `status` enum(
    'active', 'inactive', 'canceled', 
    'complete', 'hold', 'queued', 'stopped', 
    'processed', 'executed'
  ) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active', 
  `schedule_at` timestamp NULL DEFAULT NULL, 
  `errors` text COLLATE utf8mb4_unicode_ci, 
  `template_id` bigint UNSIGNED DEFAULT NULL, 
  `contact_list_id` bigint UNSIGNED DEFAULT NULL, 
  `segment_id` bigint UNSIGNED DEFAULT NULL, 
  `client_id` bigint UNSIGNED DEFAULT NULL, 
  `created_by` bigint UNSIGNED DEFAULT NULL, 
  `updated_by` bigint UNSIGNED DEFAULT NULL, 
  `deleted_at` timestamp NULL DEFAULT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL, 
  `contact_list_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin, 
  `segment_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin
);
CREATE TABLE `cities` (
  `id` bigint UNSIGNED NOT NULL, 
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `country_id` bigint UNSIGNED DEFAULT NULL, 
  `state_id` bigint UNSIGNED DEFAULT NULL, 
  `latitude` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `longitude` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `cost` double NOT NULL DEFAULT '0', 
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '0 inactive, 1 active', 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `clients` (
  `id` bigint UNSIGNED NOT NULL, 
  `company_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `logo` text COLLATE utf8mb4_unicode_ci, 
  `slug` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `country_id` bigint UNSIGNED NOT NULL, 
  `timezone` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `address` text COLLATE utf8mb4_unicode_ci, 
  `payment_method` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `payment_details` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `stripe_customer_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `paddle_customer_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `webhook_verify_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Generated By System: for webhook request verification', 
  `api_key` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Generated By System: for API request verification', 
  `whatsapp_external_webhook_url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `messenger_external_webhook_url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `telegram_external_webhook_url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `open_ai_key` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `is_enable_ai_reply` tinyint(1) NOT NULL DEFAULT '0', 
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '0 inactive, 1 active', 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL, 
  `billing_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `billing_email` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `billing_address` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `billing_city` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `billing_state` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `billing_zip_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `billing_country` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `billing_phone` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
INSERT INTO `clients` (
  `id`, `company_name`, `logo`, `slug`, 
  `country_id`, `timezone`, `address`, 
  `payment_method`, `payment_details`, 
  `stripe_customer_id`, `paddle_customer_id`, 
  `webhook_verify_token`, `api_key`, 
  `whatsapp_external_webhook_url`, 
  `messenger_external_webhook_url`, 
  `telegram_external_webhook_url`, 
  `open_ai_key`, `is_enable_ai_reply`, 
  `status`, `created_at`, `updated_at`, 
  `billing_name`, `billing_email`, 
  `billing_address`, `billing_city`, 
  `billing_state`, `billing_zip_code`, 
  `billing_country`, `billing_phone`
) 
VALUES 
  (
    3, 'Tester', NULL, 'tester', 0, 'Europe/Andorra', 
    NULL, NULL, NULL, NULL, NULL, '6clnizI6cUaitqxR9tvuN8xLTxDIKi', 
    'tLUXumncI4PtT4bJaiHbTVbiMVLJsb', 
    NULL, NULL, NULL, NULL, 0, 1, '2025-05-19 04:46:01', 
    '2025-05-19 04:46:01', NULL, NULL, 
    NULL, NULL, NULL, NULL, NULL, NULL
  );
CREATE TABLE `client_settings` (
  `id` bigint UNSIGNED NOT NULL, 
  `client_id` bigint UNSIGNED DEFAULT NULL, 
  `user_id` bigint UNSIGNED DEFAULT NULL, 
  `access_token` text COLLATE utf8mb4_unicode_ci COMMENT 'whatsapp user access token: https://business.facebook.com/settings/system-users/', 
  `app_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `phone_number_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'In the facebook app, in Whatsapp -> API setup, you will find your Phone number ID', 
  `business_account_id` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'In the facebook app, in Whatsapp -> API setup, you will find your WhatsApp Business Account ID', 
  `business_account_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `is_connected` tinyint NOT NULL DEFAULT '0' COMMENT 'Is WhatsApp Connected: 0 No, 1 Yes', 
  `type` enum(
    'whatsapp', 'telegram', 'messenger', 
    'instagram'
  ) COLLATE utf8mb4_unicode_ci DEFAULT 'whatsapp', 
  `bot_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'telegram bot id', 
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'telegram bot name', 
  `username` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'telegram bot username', 
  `webhook_verified` tinyint(1) NOT NULL DEFAULT '0', 
  `scopes` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin COMMENT 'Permissions', 
  `granular_scopes` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin, 
  `data_access_expires_at` datetime DEFAULT NULL, 
  `expires_at` datetime DEFAULT NULL, 
  `fb_user_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `token_verified` tinyint(1) NOT NULL DEFAULT '0', 
  `json_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin, 
  `status` tinyint(1) NOT NULL DEFAULT '1', 
  `created_by` bigint UNSIGNED DEFAULT NULL, 
  `updated_by` bigint UNSIGNED DEFAULT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL, 
  `deleted_at` timestamp NULL DEFAULT NULL
);
CREATE TABLE `client_setting_details` (
  `id` bigint UNSIGNED NOT NULL, 
  `client_setting_id` bigint UNSIGNED NOT NULL, 
  `verified_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `phone_number_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `display_phone_number` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `name_status` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `certificate` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `new_certificate` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `quality_rating` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `code_verification_status` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `messaging_limit_tier` int DEFAULT NULL, 
  `number_status` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `profile_info` text COLLATE utf8mb4_unicode_ci, 
  `status` tinyint NOT NULL DEFAULT '1', 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `client_staff` (
  `id` bigint UNSIGNED NOT NULL, 
  `user_id` bigint UNSIGNED DEFAULT NULL, 
  `client_id` bigint UNSIGNED DEFAULT NULL, 
  `slug` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
INSERT INTO `client_staff` (
  `id`, `user_id`, `client_id`, `slug`, 
  `created_at`, `updated_at`
) 
VALUES 
  (
    3, NULL, 3, 'tester-pddk3', '2025-05-19 04:46:01', 
    '2025-05-19 04:46:01'
  );
CREATE TABLE `client_tags` (
  `id` bigint UNSIGNED NOT NULL, 
  `title` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `client_id` bigint UNSIGNED DEFAULT NULL, 
  `created_by` bigint UNSIGNED DEFAULT NULL, 
  `updated_by` bigint UNSIGNED DEFAULT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `contacts` (
  `id` bigint UNSIGNED NOT NULL, 
  `contact_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'This contact_id column from source like:whatsapp,facebook', 
  `client_setting_id` bigint UNSIGNED DEFAULT NULL, 
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `username` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `avatar` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `phone` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `images` text COLLATE utf8mb4_unicode_ci, 
  `country_id` bigint UNSIGNED DEFAULT NULL, 
  `client_id` bigint UNSIGNED DEFAULT NULL, 
  `assignee_id` bigint UNSIGNED DEFAULT NULL, 
  `group_chat_id` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'for telegram group chat id', 
  `group_id` bigint UNSIGNED DEFAULT NULL COMMENT 'for telegram', 
  `created_by` bigint UNSIGNED DEFAULT NULL, 
  `updated_by` bigint UNSIGNED DEFAULT NULL, 
  `type` enum(
    'whatsapp', 'telegram', 'messenger', 
    'instagram'
  ) COLLATE utf8mb4_unicode_ci DEFAULT 'whatsapp', 
  `status` tinyint(1) NOT NULL DEFAULT '1', 
  `bot_reply` tinyint(1) NOT NULL DEFAULT '1' COMMENT 'Indicates if the bot has replied', 
  `is_blacklist` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0', 
  `is_verified` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'Is Verified WhatsApp Number.', 
  `last_conversation_at` datetime DEFAULT NULL, 
  `has_conversation` tinyint(1) NOT NULL DEFAULT '0', 
  `has_unread_conversation` tinyint(1) NOT NULL DEFAULT '0', 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL, 
  `deleted_at` timestamp NULL DEFAULT NULL, 
  `email` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `address` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `city` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `state` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `zipcode` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `birthdate` date DEFAULT NULL, 
  `gender` enum('male', 'female', 'other') COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `occupation` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `company` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `notes` text COLLATE utf8mb4_unicode_ci, 
  `source` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `rating` enum('1', '2', '3', '4') COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `contacts_flows` (
  `id` bigint UNSIGNED NOT NULL, 
  `contact_id` bigint UNSIGNED NOT NULL, 
  `flow_id` bigint UNSIGNED NOT NULL, 
  `campaign_id` bigint UNSIGNED DEFAULT NULL, 
  `status` tinyint(1) NOT NULL DEFAULT '1', 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL, 
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `contacts_lists` (
  `id` bigint UNSIGNED NOT NULL, 
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `status` tinyint(1) NOT NULL DEFAULT '1', 
  `client_id` bigint UNSIGNED NOT NULL, 
  `created_by` bigint UNSIGNED DEFAULT NULL, 
  `updated_by` bigint UNSIGNED DEFAULT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `contact_attributes` (
  `id` bigint UNSIGNED NOT NULL, 
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `type` enum(
    'text', 'number', 'email', 'url', 'date', 
    'time'
  ) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'text', 
  `client_id` bigint UNSIGNED DEFAULT NULL, 
  `status` enum('0', '1') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1', 
  `deleted_at` timestamp NULL DEFAULT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `contact_attribute_values` (
  `id` bigint UNSIGNED NOT NULL, 
  `attr_value` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `contact_id` bigint UNSIGNED DEFAULT NULL, 
  `attribute_id` bigint UNSIGNED DEFAULT NULL, 
  `status` enum('0', '1') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1', 
  `deleted_at` timestamp NULL DEFAULT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `contact_flow_states` (
  `id` bigint UNSIGNED NOT NULL, 
  `contact_id` bigint UNSIGNED NOT NULL, 
  `flow_id` bigint UNSIGNED NOT NULL, 
  `current_node_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `is_end` tinyint(1) NOT NULL DEFAULT '0', 
  `last_interaction_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `contact_notes` (
  `id` bigint UNSIGNED NOT NULL, 
  `contact_id` bigint UNSIGNED NOT NULL, 
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `details` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `status` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1', 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `contact_relation_lists` (
  `id` bigint UNSIGNED NOT NULL, `contact_id` bigint UNSIGNED DEFAULT NULL, 
  `contact_list_id` bigint UNSIGNED DEFAULT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `contact_relation_segments` (
  `id` bigint UNSIGNED NOT NULL, `contact_id` bigint UNSIGNED DEFAULT NULL, 
  `segment_id` bigint UNSIGNED DEFAULT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `contact_tags` (
  `id` bigint UNSIGNED NOT NULL, 
  `contact_id` bigint UNSIGNED NOT NULL, 
  `tag_id` bigint UNSIGNED DEFAULT NULL, 
  `status` tinyint(1) NOT NULL DEFAULT '0'
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `conversations` (
  `id` bigint UNSIGNED NOT NULL, 
  `unique_id` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `contact_id` bigint UNSIGNED DEFAULT NULL, 
  `client_id` bigint UNSIGNED DEFAULT NULL, 
  `subscription_id` bigint UNSIGNED DEFAULT NULL, 
  `expiration_time` timestamp NULL DEFAULT NULL, 
  `created_by` bigint UNSIGNED DEFAULT NULL, 
  `updated_by` bigint UNSIGNED DEFAULT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL, 
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `countries` (
  `id` bigint UNSIGNED NOT NULL, 
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `iso3` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `iso2` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `phonecode` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `currency` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `currency_symbol` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `latitude` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `longitude` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '0 inactive, 1 active', 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
INSERT INTO `countries` (
  `id`, `name`, `iso3`, `iso2`, `phonecode`, 
  `currency`, `currency_symbol`, `latitude`, 
  `longitude`, `status`, `created_at`, 
  `updated_at`
) 
VALUES 
  (
    1, 'Afghanistan', 'AFG', 'AF', '93', 
    'AFN', '؋', '33.00000000', '65.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    2, 'Aland Islands', 'ALA', 'AX', '+358-18', 
    'EUR', '€', '60.11666700', '19.90000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    3, 'Albania', 'ALB', 'AL', '355', 'ALL', 
    'Lek', '41.00000000', '20.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    4, 'Algeria', 'DZA', 'DZ', '213', 'DZD', 
    'دج', '28.00000000', '3.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    5, 'American Samoa', 'ASM', 'AS', '+1-684', 
    'USD', '$', '-14.33333333', '-170.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    6, 'Andorra', 'AND', 'AD', '376', 'EUR', 
    '€', '42.50000000', '1.50000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    7, 'Angola', 'AGO', 'AO', '244', 'AOA', 
    'Kz', '-12.50000000', '18.50000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    8, 'Anguilla', 'AIA', 'AI', '+1-264', 
    'XCD', '$', '18.25000000', '-63.16666666', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    9, 'Antarctica', 'ATA', 'AQ', '672', 
    'AAD', '$', '-74.65000000', '4.48000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    10, 'Antigua And Barbuda', 'ATG', 
    'AG', '+1-268', 'XCD', '$', '17.05000000', 
    '-61.80000000', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    11, 'Argentina', 'ARG', 'AR', '54', 
    'ARS', '$', '-34.00000000', '-64.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    12, 'Armenia', 'ARM', 'AM', '374', 'AMD', 
    '֏', '40.00000000', '45.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    13, 'Aruba', 'ABW', 'AW', '297', 'AWG', 
    'ƒ', '12.50000000', '-69.96666666', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    14, 'Australia', 'AUS', 'AU', '61', 
    'AUD', '$', '-27.00000000', '133.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    15, 'Austria', 'AUT', 'AT', '43', 'EUR', 
    '€', '47.33333333', '13.33333333', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    16, 'Azerbaijan', 'AZE', 'AZ', '994', 
    'AZN', 'm', '40.50000000', '47.50000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    17, 'Bahamas The', 'BHS', 'BS', '+1-242', 
    'BSD', 'B$', '24.25000000', '-76.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    18, 'Bahrain', 'BHR', 'BH', '973', 'BHD', 
    '.د.ب', '26.00000000', '50.55000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    19, 'Bangladesh', 'BGD', 'BD', '880', 
    'BDT', '৳', '24.00000000', '90.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    20, 'Barbados', 'BRB', 'BB', '+1-246', 
    'BBD', 'Bds$', '13.16666666', '-59.53333333', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    21, 'Belarus', 'BLR', 'BY', '375', 'BYN', 
    'Br', '53.00000000', '28.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    22, 'Belgium', 'BEL', 'BE', '32', 'EUR', 
    '€', '50.83333333', '4.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    23, 'Belize', 'BLZ', 'BZ', '501', 'BZD', 
    '$', '17.25000000', '-88.75000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    24, 'Benin', 'BEN', 'BJ', '229', 'XOF', 
    'CFA', '9.50000000', '2.25000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    25, 'Bermuda', 'BMU', 'BM', '+1-441', 
    'BMD', '$', '32.33333333', '-64.75000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    26, 'Bhutan', 'BTN', 'BT', '975', 'BTN', 
    'Nu.', '27.50000000', '90.50000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    27, 'Bolivia', 'BOL', 'BO', '591', 'BOB', 
    'Bs.', '-17.00000000', '-65.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    28, 'Bosnia and Herzegovina', 'BIH', 
    'BA', '387', 'BAM', 'KM', '44.00000000', 
    '18.00000000', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    29, 'Botswana', 'BWA', 'BW', '267', 
    'BWP', 'P', '-22.00000000', '24.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    30, 'Bouvet Island', 'BVT', 'BV', '0055', 
    'NOK', 'kr', '-54.43333333', '3.40000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    31, 'Brazil', 'BRA', 'BR', '55', 'BRL', 
    'R$', '-10.00000000', '-55.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    32, 'British Indian Ocean Territory', 
    'IOT', 'IO', '246', 'USD', '$', '-6.00000000', 
    '71.50000000', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    33, 'Brunei', 'BRN', 'BN', '673', 'BND', 
    'B$', '4.50000000', '114.66666666', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    34, 'Bulgaria', 'BGR', 'BG', '359', 
    'BGN', 'Лв.', '43.00000000', '25.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    35, 'Burkina Faso', 'BFA', 'BF', '226', 
    'XOF', 'CFA', '13.00000000', '-2.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    36, 'Burundi', 'BDI', 'BI', '257', 'BIF', 
    'FBu', '-3.50000000', '30.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    37, 'Cambodia', 'KHM', 'KH', '855', 
    'KHR', 'KHR', '13.00000000', '105.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    38, 'Cameroon', 'CMR', 'CM', '237', 
    'XAF', 'FCFA', '6.00000000', '12.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    39, 'Canada', 'CAN', 'CA', '1', 'CAD', 
    '$', '60.00000000', '-95.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    40, 'Cape Verde', 'CPV', 'CV', '238', 
    'CVE', '$', '16.00000000', '-24.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    41, 'Cayman Islands', 'CYM', 'KY', 
    '+1-345', 'KYD', '$', '19.50000000', 
    '-80.50000000', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    42, 'Central African Republic', 'CAF', 
    'CF', '236', 'XAF', 'FCFA', '7.00000000', 
    '21.00000000', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    43, 'Chad', 'TCD', 'TD', '235', 'XAF', 
    'FCFA', '15.00000000', '19.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    44, 'Chile', 'CHL', 'CL', '56', 'CLP', 
    '$', '-30.00000000', '-71.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    45, 'China', 'CHN', 'CN', '86', 'CNY', 
    '¥', '35.00000000', '105.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    46, 'Christmas Island', 'CXR', 'CX', 
    '61', 'AUD', '$', '-10.50000000', 
    '105.66666666', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    47, 'Cocos (Keeling) Islands', 'CCK', 
    'CC', '61', 'AUD', '$', '-12.50000000', 
    '96.83333333', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    48, 'Colombia', 'COL', 'CO', '57', 'COP', 
    '$', '4.00000000', '-72.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    49, 'Comoros', 'COM', 'KM', '269', 'KMF', 
    'CF', '-12.16666666', '44.25000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    50, 'Congo', 'COG', 'CG', '242', 'XAF', 
    'FC', '-1.00000000', '15.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    51, 'Democratic Republic of the Congo', 
    'COD', 'CD', '243', 'CDF', 'FC', '0.00000000', 
    '25.00000000', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    52, 'Cook Islands', 'COK', 'CK', '682', 
    'NZD', '$', '-21.23333333', '-159.76666666', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    53, 'Costa Rica', 'CRI', 'CR', '506', 
    'CRC', '₡', '10.00000000', '-84.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    54, 'Cote D\'Ivoire (Ivory Coast)', 
    'CIV', 'CI', '225', 'XOF', 'CFA', '8.00000000', 
    '-5.00000000', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    55, 'Croatia', 'HRV', 'HR', '385', 'HRK', 
    'kn', '45.16666666', '15.50000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    56, 'Cuba', 'CUB', 'CU', '53', 'CUP', 
    '$', '21.50000000', '-80.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    57, 'Cyprus', 'CYP', 'CY', '357', 'EUR', 
    '€', '35.00000000', '33.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    58, 'Czech Republic', 'CZE', 'CZ', 
    '420', 'CZK', 'Kč', '49.75000000', 
    '15.50000000', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    59, 'Denmark', 'DNK', 'DK', '45', 'DKK', 
    'Kr.', '56.00000000', '10.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    60, 'Djibouti', 'DJI', 'DJ', '253', 
    'DJF', 'Fdj', '11.50000000', '43.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    61, 'Dominica', 'DMA', 'DM', '+1-767', 
    'XCD', '$', '15.41666666', '-61.33333333', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    62, 'Dominican Republic', 'DOM', 'DO', 
    '+1-809 and 1-829', 'DOP', '$', '19.00000000', 
    '-70.66666666', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    63, 'East Timor', 'TLS', 'TL', '670', 
    'USD', '$', '-8.83333333', '125.91666666', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    64, 'Ecuador', 'ECU', 'EC', '593', 'USD', 
    '$', '-2.00000000', '-77.50000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    65, 'Egypt', 'EGY', 'EG', '20', 'EGP', 
    'ج.م', '27.00000000', '30.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    66, 'El Salvador', 'SLV', 'SV', '503', 
    'USD', '$', '13.83333333', '-88.91666666', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    67, 'Equatorial Guinea', 'GNQ', 'GQ', 
    '240', 'XAF', 'FCFA', '2.00000000', 
    '10.00000000', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    68, 'Eritrea', 'ERI', 'ER', '291', 'ERN', 
    'Nfk', '15.00000000', '39.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    69, 'Estonia', 'EST', 'EE', '372', 'EUR', 
    '€', '59.00000000', '26.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    70, 'Ethiopia', 'ETH', 'ET', '251', 
    'ETB', 'Nkf', '8.00000000', '38.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    71, 'Falkland Islands', 'FLK', 'FK', 
    '500', 'FKP', '£', '-51.75000000', 
    '-59.00000000', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    72, 'Faroe Islands', 'FRO', 'FO', '298', 
    'DKK', 'Kr.', '62.00000000', '-7.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    73, 'Fiji Islands', 'FJI', 'FJ', '679', 
    'FJD', 'FJ$', '-18.00000000', '175.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    74, 'Finland', 'FIN', 'FI', '358', 'EUR', 
    '€', '64.00000000', '26.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    75, 'France', 'FRA', 'FR', '33', 'EUR', 
    '€', '46.00000000', '2.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    76, 'French Guiana', 'GUF', 'GF', '594', 
    'EUR', '€', '4.00000000', '-53.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    77, 'French Polynesia', 'PYF', 'PF', 
    '689', 'XPF', '₣', '-15.00000000', 
    '-140.00000000', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    78, 'French Southern Territories', 
    'ATF', 'TF', '262', 'EUR', '€', '-49.25000000', 
    '69.16700000', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    79, 'Gabon', 'GAB', 'GA', '241', 'XAF', 
    'FCFA', '-1.00000000', '11.75000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    80, 'Gambia The', 'GMB', 'GM', '220', 
    'GMD', 'D', '13.46666666', '-16.56666666', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    81, 'Georgia', 'GEO', 'GE', '995', 'GEL', 
    'ლ', '42.00000000', '43.50000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    82, 'Germany', 'DEU', 'DE', '49', 'EUR', 
    '€', '51.00000000', '9.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    83, 'Ghana', 'GHA', 'GH', '233', 'GHS', 
    'GH₵', '8.00000000', '-2.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    84, 'Gibraltar', 'GIB', 'GI', '350', 
    'GIP', '£', '36.13333333', '-5.35000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    85, 'Greece', 'GRC', 'GR', '30', 'EUR', 
    '€', '39.00000000', '22.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    86, 'Greenland', 'GRL', 'GL', '299', 
    'DKK', 'Kr.', '72.00000000', '-40.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    87, 'Grenada', 'GRD', 'GD', '+1-473', 
    'XCD', '$', '12.11666666', '-61.66666666', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    88, 'Guadeloupe', 'GLP', 'GP', '590', 
    'EUR', '€', '16.25000000', '-61.58333300', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    89, 'Guam', 'GUM', 'GU', '+1-671', 'USD', 
    '$', '13.46666666', '144.78333333', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    90, 'Guatemala', 'GTM', 'GT', '502', 
    'GTQ', 'Q', '15.50000000', '-90.25000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    91, 'Guernsey and Alderney', 'GGY', 
    'GG', '+44-1481', 'GBP', '£', '49.46666666', 
    '-2.58333333', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    92, 'Guinea', 'GIN', 'GN', '224', 'GNF', 
    'FG', '11.00000000', '-10.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    93, 'Guinea-Bissau', 'GNB', 'GW', '245', 
    'XOF', 'CFA', '12.00000000', '-15.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    94, 'Guyana', 'GUY', 'GY', '592', 'GYD', 
    '$', '5.00000000', '-59.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    95, 'Haiti', 'HTI', 'HT', '509', 'HTG', 
    'G', '19.00000000', '-72.41666666', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    96, 'Heard Island and McDonald Islands', 
    'HMD', 'HM', '672', 'AUD', '$', '-53.10000000', 
    '72.51666666', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    97, 'Honduras', 'HND', 'HN', '504', 
    'HNL', 'L', '15.00000000', '-86.50000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    98, 'Hong Kong S.A.R.', 'HKG', 'HK', 
    '852', 'HKD', '$', '22.25000000', 
    '114.16666666', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    99, 'Hungary', 'HUN', 'HU', '36', 'HUF', 
    'Ft', '47.00000000', '20.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    100, 'Iceland', 'ISL', 'IS', '354', 
    'ISK', 'kr', '65.00000000', '-18.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    101, 'India', 'IND', 'IN', '91', 'INR', 
    '₹', '20.00000000', '77.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    102, 'Indonesia', 'IDN', 'ID', '62', 
    'IDR', 'Rp', '-5.00000000', '120.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    103, 'Iran', 'IRN', 'IR', '98', 'IRR', 
    '﷼', '32.00000000', '53.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    104, 'Iraq', 'IRQ', 'IQ', '964', 'IQD', 
    'د.ع', '33.00000000', '44.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    105, 'Ireland', 'IRL', 'IE', '353', 
    'EUR', '€', '53.00000000', '-8.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    106, 'Israel', 'ISR', 'IL', '972', 'ILS', 
    '₪', '31.50000000', '34.75000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    107, 'Italy', 'ITA', 'IT', '39', 'EUR', 
    '€', '42.83333333', '12.83333333', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    108, 'Jamaica', 'JAM', 'JM', '+1-876', 
    'JMD', 'J$', '18.25000000', '-77.50000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    109, 'Japan', 'JPN', 'JP', '81', 'JPY', 
    '¥', '36.00000000', '138.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    110, 'Jersey', 'JEY', 'JE', '+44-1534', 
    'GBP', '£', '49.25000000', '-2.16666666', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    111, 'Jordan', 'JOR', 'JO', '962', 'JOD', 
    'ا.د', '31.00000000', '36.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    112, 'Kazakhstan', 'KAZ', 'KZ', '7', 
    'KZT', 'лв', '48.00000000', '68.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    113, 'Kenya', 'KEN', 'KE', '254', 'KES', 
    'KSh', '1.00000000', '38.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    114, 'Kiribati', 'KIR', 'KI', '686', 
    'AUD', '$', '1.41666666', '173.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    115, 'North Korea', 'PRK', 'KP', '850', 
    'KPW', '₩', '40.00000000', '127.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    116, 'South Korea', 'KOR', 'KR', '82', 
    'KRW', '₩', '37.00000000', '127.50000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    117, 'Kuwait', 'KWT', 'KW', '965', 'KWD', 
    'ك.د', '29.50000000', '45.75000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    118, 'Kyrgyzstan', 'KGZ', 'KG', '996', 
    'KGS', 'лв', '41.00000000', '75.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    119, 'Laos', 'LAO', 'LA', '856', 'LAK', 
    '₭', '18.00000000', '105.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    120, 'Latvia', 'LVA', 'LV', '371', 'EUR', 
    '€', '57.00000000', '25.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    121, 'Lebanon', 'LBN', 'LB', '961', 
    'LBP', '£', '33.83333333', '35.83333333', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    122, 'Lesotho', 'LSO', 'LS', '266', 
    'LSL', 'L', '-29.50000000', '28.50000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    123, 'Liberia', 'LBR', 'LR', '231', 
    'LRD', '$', '6.50000000', '-9.50000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    124, 'Libya', 'LBY', 'LY', '218', 'LYD', 
    'د.ل', '25.00000000', '17.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    125, 'Liechtenstein', 'LIE', 'LI', 
    '423', 'CHF', 'CHf', '47.26666666', 
    '9.53333333', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    126, 'Lithuania', 'LTU', 'LT', '370', 
    'EUR', '€', '56.00000000', '24.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    127, 'Luxembourg', 'LUX', 'LU', '352', 
    'EUR', '€', '49.75000000', '6.16666666', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    128, 'Macau S.A.R.', 'MAC', 'MO', '853', 
    'MOP', '$', '22.16666666', '113.55000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    129, 'Macedonia', 'MKD', 'MK', '389', 
    'MKD', 'ден', '41.83333333', '22.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    130, 'Madagascar', 'MDG', 'MG', '261', 
    'MGA', 'Ar', '-20.00000000', '47.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    131, 'Malawi', 'MWI', 'MW', '265', 'MWK', 
    'MK', '-13.50000000', '34.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    132, 'Malaysia', 'MYS', 'MY', '60', 
    'MYR', 'RM', '2.50000000', '112.50000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    133, 'Maldives', 'MDV', 'MV', '960', 
    'MVR', 'Rf', '3.25000000', '73.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    134, 'Mali', 'MLI', 'ML', '223', 'XOF', 
    'CFA', '17.00000000', '-4.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    135, 'Malta', 'MLT', 'MT', '356', 'EUR', 
    '€', '35.83333333', '14.58333333', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    136, 'Man (Isle of)', 'IMN', 'IM', 
    '+44-1624', 'GBP', '£', '54.25000000', 
    '-4.50000000', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    137, 'Marshall Islands', 'MHL', 'MH', 
    '692', 'USD', '$', '9.00000000', '168.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    138, 'Martinique', 'MTQ', 'MQ', '596', 
    'EUR', '€', '14.66666700', '-61.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    139, 'Mauritania', 'MRT', 'MR', '222', 
    'MRO', 'MRU', '20.00000000', '-12.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    140, 'Mauritius', 'MUS', 'MU', '230', 
    'MUR', '₨', '-20.28333333', '57.55000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    141, 'Mayotte', 'MYT', 'YT', '262', 
    'EUR', '€', '-12.83333333', '45.16666666', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    142, 'Mexico', 'MEX', 'MX', '52', 'MXN', 
    '$', '23.00000000', '-102.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    143, 'Micronesia', 'FSM', 'FM', '691', 
    'USD', '$', '6.91666666', '158.25000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    144, 'Moldova', 'MDA', 'MD', '373', 
    'MDL', 'L', '47.00000000', '29.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    145, 'Monaco', 'MCO', 'MC', '377', 'EUR', 
    '€', '43.73333333', '7.40000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    146, 'Mongolia', 'MNG', 'MN', '976', 
    'MNT', '₮', '46.00000000', '105.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    147, 'Montenegro', 'MNE', 'ME', '382', 
    'EUR', '€', '42.50000000', '19.30000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    148, 'Montserrat', 'MSR', 'MS', '+1-664', 
    'XCD', '$', '16.75000000', '-62.20000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    149, 'Morocco', 'MAR', 'MA', '212', 
    'MAD', 'DH', '32.00000000', '-5.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    150, 'Mozambique', 'MOZ', 'MZ', '258', 
    'MZN', 'MT', '-18.25000000', '35.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    151, 'Myanmar', 'MMR', 'MM', '95', 'MMK', 
    'K', '22.00000000', '98.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    152, 'Namibia', 'NAM', 'NA', '264', 
    'NAD', '$', '-22.00000000', '17.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    153, 'Nauru', 'NRU', 'NR', '674', 'AUD', 
    '$', '-0.53333333', '166.91666666', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    154, 'Nepal', 'NPL', 'NP', '977', 'NPR', 
    '₨', '28.00000000', '84.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    155, 'Bonaire, Sint Eustatius and Saba', 
    'BES', 'BQ', '599', 'USD', '$', '12.15000000', 
    '-68.26666700', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    156, 'Netherlands', 'NLD', 'NL', '31', 
    'EUR', '€', '52.50000000', '5.75000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    157, 'New Caledonia', 'NCL', 'NC', 
    '687', 'XPF', '₣', '-21.50000000', 
    '165.50000000', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    158, 'New Zealand', 'NZL', 'NZ', '64', 
    'NZD', '$', '-41.00000000', '174.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    159, 'Nicaragua', 'NIC', 'NI', '505', 
    'NIO', 'C$', '13.00000000', '-85.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    160, 'Niger', 'NER', 'NE', '227', 'XOF', 
    'CFA', '16.00000000', '8.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    161, 'Nigeria', 'NGA', 'NG', '234', 
    'NGN', '₦', '10.00000000', '8.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    162, 'Niue', 'NIU', 'NU', '683', 'NZD', 
    '$', '-19.03333333', '-169.86666666', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    163, 'Norfolk Island', 'NFK', 'NF', 
    '672', 'AUD', '$', '-29.03333333', 
    '167.95000000', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    164, 'Northern Mariana Islands', 
    'MNP', 'MP', '+1-670', 'USD', '$', 
    '15.20000000', '145.75000000', 1, 
    '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    165, 'Norway', 'NOR', 'NO', '47', 'NOK', 
    'kr', '62.00000000', '10.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    166, 'Oman', 'OMN', 'OM', '968', 'OMR', 
    '.ع.ر', '21.00000000', '57.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    167, 'Pakistan', 'PAK', 'PK', '92', 
    'PKR', '₨', '30.00000000', '70.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    168, 'Palau', 'PLW', 'PW', '680', 'USD', 
    '$', '7.50000000', '134.50000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    169, 'Palestinian Territory Occupied', 
    'PSE', 'PS', '970', 'ILS', '₪', '31.90000000', 
    '35.20000000', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    170, 'Panama', 'PAN', 'PA', '507', 'PAB', 
    'B/.', '9.00000000', '-80.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    171, 'Papua new Guinea', 'PNG', 'PG', 
    '675', 'PGK', 'K', '-6.00000000', 
    '147.00000000', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    172, 'Paraguay', 'PRY', 'PY', '595', 
    'PYG', '₲', '-23.00000000', '-58.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    173, 'Peru', 'PER', 'PE', '51', 'PEN', 
    'S/.', '-10.00000000', '-76.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    174, 'Philippines', 'PHL', 'PH', '63', 
    'PHP', '₱', '13.00000000', '122.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    175, 'Pitcairn Island', 'PCN', 'PN', 
    '870', 'NZD', '$', '-25.06666666', 
    '-130.10000000', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    176, 'Poland', 'POL', 'PL', '48', 'PLN', 
    'zł', '52.00000000', '20.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    177, 'Portugal', 'PRT', 'PT', '351', 
    'EUR', '€', '39.50000000', '-8.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    178, 'Puerto Rico', 'PRI', 'PR', '+1-787 and 1-939', 
    'USD', '$', '18.25000000', '-66.50000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    179, 'Qatar', 'QAT', 'QA', '974', 'QAR', 
    'ق.ر', '25.50000000', '51.25000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    180, 'Reunion', 'REU', 'RE', '262', 
    'EUR', '€', '-21.15000000', '55.50000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    181, 'Romania', 'ROU', 'RO', '40', 'RON', 
    'lei', '46.00000000', '25.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    182, 'Russia', 'RUS', 'RU', '7', 'RUB', 
    '₽', '60.00000000', '100.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    183, 'Rwanda', 'RWA', 'RW', '250', 'RWF', 
    'FRw', '-2.00000000', '30.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    184, 'Saint Helena', 'SHN', 'SH', '290', 
    'SHP', '£', '-15.95000000', '-5.70000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    185, 'Saint Kitts And Nevis', 'KNA', 
    'KN', '+1-869', 'XCD', '$', '17.33333333', 
    '-62.75000000', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    186, 'Saint Lucia', 'LCA', 'LC', '+1-758', 
    'XCD', '$', '13.88333333', '-60.96666666', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    187, 'Saint Pierre and Miquelon', 
    'SPM', 'PM', '508', 'EUR', '€', '46.83333333', 
    '-56.33333333', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    188, 'Saint Vincent And The Grenadines', 
    'VCT', 'VC', '+1-784', 'XCD', '$', 
    '13.25000000', '-61.20000000', 1, 
    '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    189, 'Saint-Barthelemy', 'BLM', 'BL', 
    '590', 'EUR', '€', '18.50000000', 
    '-63.41666666', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    190, 'Saint-Martin (French part)', 
    'MAF', 'MF', '590', 'EUR', '€', '18.08333333', 
    '-63.95000000', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    191, 'Samoa', 'WSM', 'WS', '685', 'WST', 
    'SAT', '-13.58333333', '-172.33333333', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    192, 'San Marino', 'SMR', 'SM', '378', 
    'EUR', '€', '43.76666666', '12.41666666', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    193, 'Sao Tome and Principe', 'STP', 
    'ST', '239', 'STD', 'Db', '1.00000000', 
    '7.00000000', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    194, 'Saudi Arabia', 'SAU', 'SA', '966', 
    'SAR', '﷼', '25.00000000', '45.00000000', 
    1, '2018-07-20 11:11:03', '2021-09-26 04:09:09'
  ), 
  (
    195, 'Senegal', 'SEN', 'SN', '221', 
    'XOF', 'CFA', '14.00000000', '-14.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    196, 'Serbia', 'SRB', 'RS', '381', 'RSD', 
    'din', '44.00000000', '21.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    197, 'Seychelles', 'SYC', 'SC', '248', 
    'SCR', 'SRe', '-4.58333333', '55.66666666', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    198, 'Sierra Leone', 'SLE', 'SL', '232', 
    'SLL', 'Le', '8.50000000', '-11.50000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    199, 'Singapore', 'SGP', 'SG', '65', 
    'SGD', '$', '1.36666666', '103.80000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    200, 'Slovakia', 'SVK', 'SK', '421', 
    'EUR', '€', '48.66666666', '19.50000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    201, 'Slovenia', 'SVN', 'SI', '386', 
    'EUR', '€', '46.11666666', '14.81666666', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    202, 'Solomon Islands', 'SLB', 'SB', 
    '677', 'SBD', 'Si$', '-8.00000000', 
    '159.00000000', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    203, 'Somalia', 'SOM', 'SO', '252', 
    'SOS', 'Sh.so.', '10.00000000', '49.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    204, 'South Africa', 'ZAF', 'ZA', '27', 
    'ZAR', 'R', '-29.00000000', '24.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    205, 'South Georgia', 'SGS', 'GS', 
    '500', 'GBP', '£', '-54.50000000', 
    '-37.00000000', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    206, 'South Sudan', 'SSD', 'SS', '211', 
    'SSP', '£', '7.00000000', '30.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    207, 'Spain', 'ESP', 'ES', '34', 'EUR', 
    '€', '40.00000000', '-4.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    208, 'Sri Lanka', 'LKA', 'LK', '94', 
    'LKR', 'Rs', '7.00000000', '81.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    209, 'Sudan', 'SDN', 'SD', '249', 'SDG', 
    '.س.ج', '15.00000000', '30.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    210, 'Suriname', 'SUR', 'SR', '597', 
    'SRD', '$', '4.00000000', '-56.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    211, 'Svalbard And Jan Mayen Islands', 
    'SJM', 'SJ', '47', 'NOK', 'kr', '78.00000000', 
    '20.00000000', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    212, 'Swaziland', 'SWZ', 'SZ', '268', 
    'SZL', 'E', '-26.50000000', '31.50000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    213, 'Sweden', 'SWE', 'SE', '46', 'SEK', 
    'kr', '62.00000000', '15.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    214, 'Switzerland', 'CHE', 'CH', '41', 
    'CHF', 'CHf', '47.00000000', '8.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    215, 'Syria', 'SYR', 'SY', '963', 'SYP', 
    'LS', '35.00000000', '38.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    216, 'Taiwan', 'TWN', 'TW', '886', 'TWD', 
    '$', '23.50000000', '121.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    217, 'Tajikistan', 'TJK', 'TJ', '992', 
    'TJS', 'SM', '39.00000000', '71.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    218, 'Tanzania', 'TZA', 'TZ', '255', 
    'TZS', 'TSh', '-6.00000000', '35.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    219, 'Thailand', 'THA', 'TH', '66', 
    'THB', '฿', '15.00000000', '100.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    220, 'Togo', 'TGO', 'TG', '228', 'XOF', 
    'CFA', '8.00000000', '1.16666666', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    221, 'Tokelau', 'TKL', 'TK', '690', 
    'NZD', '$', '-9.00000000', '-172.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    222, 'Tonga', 'TON', 'TO', '676', 'TOP', 
    '$', '-20.00000000', '-175.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    223, 'Trinidad And Tobago', 'TTO', 
    'TT', '+1-868', 'TTD', '$', '11.00000000', 
    '-61.00000000', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    224, 'Tunisia', 'TUN', 'TN', '216', 
    'TND', 'ت.د', '34.00000000', '9.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    225, 'Turkey', 'TUR', 'TR', '90', 'TRY', 
    '₺', '39.00000000', '35.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    226, 'Turkmenistan', 'TKM', 'TM', '993', 
    'TMT', 'T', '40.00000000', '60.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    227, 'Turks And Caicos Islands', 
    'TCA', 'TC', '+1-649', 'USD', '$', 
    '21.75000000', '-71.58333333', 1, 
    '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    228, 'Tuvalu', 'TUV', 'TV', '688', 'AUD', 
    '$', '-8.00000000', '178.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    229, 'Uganda', 'UGA', 'UG', '256', 'UGX', 
    'USh', '1.00000000', '32.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    230, 'Ukraine', 'UKR', 'UA', '380', 
    'UAH', '₴', '49.00000000', '32.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    231, 'United Arab Emirates', 'ARE', 
    'AE', '971', 'AED', 'إ.د', '24.00000000', 
    '54.00000000', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    232, 'United Kingdom', 'GBR', 'GB', 
    '44', 'GBP', '£', '54.00000000', 
    '-2.00000000', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    233, 'United States', 'USA', 'US', 
    '1', 'USD', '$', '38.00000000', '-97.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    234, 'United States Minor Outlying Islands', 
    'UMI', 'UM', '1', 'USD', '$', '0.00000000', 
    '0.00000000', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    235, 'Uruguay', 'URY', 'UY', '598', 
    'UYU', '$', '-33.00000000', '-56.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    236, 'Uzbekistan', 'UZB', 'UZ', '998', 
    'UZS', 'лв', '41.00000000', '64.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    237, 'Vanuatu', 'VUT', 'VU', '678', 
    'VUV', 'VT', '-16.00000000', '167.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    238, 'Vatican City State (Holy See)', 
    'VAT', 'VA', '379', 'EUR', '€', '41.90000000', 
    '12.45000000', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    239, 'Venezuela', 'VEN', 'VE', '58', 
    'VEF', 'Bs', '8.00000000', '-66.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    240, 'Vietnam', 'VNM', 'VN', '84', 'VND', 
    '₫', '16.16666666', '107.83333333', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    241, 'Virgin Islands (British)', 
    'VGB', 'VG', '+1-284', 'USD', '$', 
    '18.43138300', '-64.62305000', 1, 
    '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    242, 'Virgin Islands (US)', 'VIR', 
    'VI', '+1-340', 'USD', '$', '18.34000000', 
    '-64.93000000', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    243, 'Wallis And Futuna Islands', 
    'WLF', 'WF', '681', 'XPF', '₣', '-13.30000000', 
    '-176.20000000', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    244, 'Western Sahara', 'ESH', 'EH', 
    '212', 'MAD', 'MAD', '24.50000000', 
    '-13.00000000', 1, '2018-07-20 11:11:03', 
    '2021-08-01 05:37:27'
  ), 
  (
    245, 'Yemen', 'YEM', 'YE', '967', 'YER', 
    '﷼', '15.00000000', '48.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    246, 'Zambia', 'ZMB', 'ZM', '260', 'ZMW', 
    'ZK', '-15.00000000', '30.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    247, 'Zimbabwe', 'ZWE', 'ZW', '263', 
    'ZWL', '$', '-20.00000000', '30.00000000', 
    1, '2018-07-20 11:11:03', '2021-08-01 05:37:27'
  ), 
  (
    248, 'Kosovo', 'XKX', 'XK', '383', 'EUR', 
    '€', '42.56129090', '20.34030350', 
    1, '2020-08-15 06:33:50', '2021-08-01 05:37:57'
  ), 
  (
    249, 'Curaçao', 'CUW', 'CW', '599', 
    'ANG', 'ƒ', '12.11666700', '-68.93333300', 
    1, '2020-10-25 06:54:20', '2021-08-01 05:37:27'
  ), 
  (
    250, 'Sint Maarten (Dutch part)', 
    'SXM', 'SX', '1721', 'ANG', 'ƒ', '18.03333300', 
    '-63.05000000', 1, '2020-12-05 05:03:39', 
    '2021-08-01 05:37:27'
  );
CREATE TABLE `currencies` (
  `id` bigint UNSIGNED NOT NULL, 
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `symbol` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `exchange_rate` double NOT NULL DEFAULT '0', 
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '0 inactive, 1 active', 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
INSERT INTO `currencies` (
  `id`, `name`, `symbol`, `code`, `exchange_rate`, 
  `status`, `created_at`, `updated_at`
) 
VALUES 
  (
    1, 'USD', '$', 'USD', 1, 1, '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    2, 'Brazilian Real', 'R$', 'BRL', 5.2, 
    1, '2024-10-27 21:42:53', '2024-10-27 21:42:53'
  );
CREATE TABLE `custom_notifications` (
  `id` bigint UNSIGNED NOT NULL, 
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL, 
  `images` text COLLATE utf8mb4_unicode_ci, 
  `action_for` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `status` tinyint(1) NOT NULL DEFAULT '1', 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `departments` (
  `id` bigint UNSIGNED NOT NULL, 
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `status` tinyint(1) NOT NULL DEFAULT '1', 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
INSERT INTO `departments` (
  `id`, `title`, `status`, `created_at`, 
  `updated_at`
) 
VALUES 
  (
    1, 'Billing', 1, '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  );
CREATE TABLE `department_languages` (
  `id` bigint UNSIGNED NOT NULL, 
  `department_id` bigint UNSIGNED NOT NULL, 
  `lang` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'en', 
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `email_templates` (
  `id` bigint UNSIGNED NOT NULL, 
  `subject` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `identifier` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `title` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `body` longtext COLLATE utf8mb4_unicode_ci, 
  `short_codes` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `email_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '0 inactive, 1 active', 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
INSERT INTO `email_templates` (
  `id`, `subject`, `identifier`, `title`, 
  `body`, `short_codes`, `email_type`, 
  `status`, `created_at`, `updated_at`
) 
VALUES 
  (
    1, 'SMTP Configuration Test', 'test_email', 
    'SMTP Test Mail', 'Great News!!Email is working Perfectly.', 
    '{name},{email},{site_name},{login_link}', 
    'system', 1, '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    2, 'Confirm your email', 'confirmation_email', 
    'Email Confirmation', '<p>Hi {name},</p><p>Please confirm your email by clicking the link below:</p><p>{confirmation_link}</p><p><br></p><p>Thanks</p><p>{site_name}</p>', 
    '{name},{email},{site_name},{confirmation_link}', 
    'user', 1, '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    3, 'Welcome to', 'welcome_email', 
    'Welcome Email', 'Welcome to {site_name}', 
    '{name},{email},{site_name},{login_link}', 
    'user', 1, '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    4, 'Reset your password', 'password_reset_email', 
    'password_reset', 'Hi {name},<br>Reset your password using below link:{reset_link}', 
    '{name},{email},{site_name},{reset_link}', 
    'user', 1, '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    5, 'Your password has been changed', 
    'recovery_email', 'recovery_mail', 
    'Hi {name},\r\n            <p>Your password has been successfully changed.</p>\r\n            <p>If you did not request this change, please contact us immediately.</p>\r\n            <p> Best regards,</p>\r\n            {site_name}', 
    '{name},{email},{site_name},{login_link}', 
    'user', 1, '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  );
CREATE TABLE `email_verifications` (
  `id` bigint UNSIGNED NOT NULL, 
  `email` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `otp` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '0=not verify, 1= verified', 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL, 
  `uuid` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL, 
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL, 
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL, 
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL, 
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `faqs` (
  `id` bigint UNSIGNED NOT NULL, 
  `question` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `answer` text COLLATE utf8mb4_unicode_ci NOT NULL, 
  `ordering` int NOT NULL DEFAULT '0', 
  `status` tinyint(1) NOT NULL DEFAULT '1', 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `faq_languages` (
  `id` bigint UNSIGNED NOT NULL, 
  `lang` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `question` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `answer` text COLLATE utf8mb4_unicode_ci NOT NULL, 
  `faq_id` bigint UNSIGNED DEFAULT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `flag_icons` (
  `id` bigint UNSIGNED NOT NULL, 
  `image` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `title` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
INSERT INTO `flag_icons` (
  `id`, `image`, `title`, `created_at`, 
  `updated_at`
) 
VALUES 
  (
    1, 'images/flags/ad.png', 'AD', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    2, 'images/flags/ae.png', 'AE', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    3, 'images/flags/af.png', 'AF', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    4, 'images/flags/ag.png', 'AG', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    5, 'images/flags/ai.png', 'AI', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    6, 'images/flags/al.png', 'AL', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    7, 'images/flags/am.png', 'AM', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    8, 'images/flags/ao.png', 'AO', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    9, 'images/flags/ar.png', 'AR', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    10, 'images/flags/as.png', 'AS', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    11, 'images/flags/at.png', 'AT', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    12, 'images/flags/au.png', 'AU', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    13, 'images/flags/aw.png', 'AW', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    14, 'images/flags/ax.png', 'AX', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    15, 'images/flags/az.png', 'AZ', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    16, 'images/flags/ba.png', 'BA', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    17, 'images/flags/bb.png', 'BB', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    18, 'images/flags/bd.png', 'BD', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    19, 'images/flags/be.png', 'BE', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    20, 'images/flags/bf.png', 'BF', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    21, 'images/flags/bg.png', 'BG', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    22, 'images/flags/bh.png', 'BH', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    23, 'images/flags/bi.png', 'BI', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    24, 'images/flags/bj.png', 'BJ', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    25, 'images/flags/bm.png', 'BM', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    26, 'images/flags/bn.png', 'BN', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    27, 'images/flags/bo.png', 'BO', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    28, 'images/flags/br.png', 'BR', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    29, 'images/flags/bs.png', 'BS', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    30, 'images/flags/bt.png', 'BT', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    31, 'images/flags/bv.png', 'BV', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    32, 'images/flags/bw.png', 'BW', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    33, 'images/flags/by.png', 'BY', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    34, 'images/flags/bz.png', 'BZ', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    35, 'images/flags/ca.png', 'CA', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    36, 'images/flags/cc.png', 'CC', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    37, 'images/flags/cd.png', 'CD', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    38, 'images/flags/cf.png', 'CF', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    39, 'images/flags/cg.png', 'CG', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    40, 'images/flags/ch.png', 'CH', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    41, 'images/flags/ci.png', 'CI', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    42, 'images/flags/ck.png', 'CK', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    43, 'images/flags/cl.png', 'CL', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    44, 'images/flags/cm.png', 'CM', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    45, 'images/flags/cn.png', 'CN', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    46, 'images/flags/co.png', 'CO', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    47, 'images/flags/cr.png', 'CR', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    48, 'images/flags/cv.png', 'CV', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    49, 'images/flags/cv.png', 'CV', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    50, 'images/flags/cx.png', 'CX', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    51, 'images/flags/cy.png', 'CY', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    52, 'images/flags/cz.png', 'CZ', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    53, 'images/flags/de.png', 'DE', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    54, 'images/flags/dj.png', 'DJ', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    55, 'images/flags/dk.png', 'DK', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    56, 'images/flags/dm.png', 'DM', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    57, 'images/flags/do.png', 'DO', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    58, 'images/flags/dz.png', 'DZ', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    59, 'images/flags/ec.png', 'EC', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    60, 'images/flags/ee.png', 'EE', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    61, 'images/flags/eg.png', 'EG', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    62, 'images/flags/eh.png', 'EH', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    63, 'images/flags/er.png', 'ER', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    64, 'images/flags/es.png', 'ES', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    65, 'images/flags/et.png', 'ET', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    66, 'images/flags/fi.png', 'FI', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    67, 'images/flags/fj.png', 'FJ', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    68, 'images/flags/fk.png', 'FK', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    69, 'images/flags/fm.png', 'FM', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    70, 'images/flags/fo.png', 'FO', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    71, 'images/flags/fr.png', 'FR', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    72, 'images/flags/ga.png', 'GA', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    73, 'images/flags/gb.png', 'GB', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    74, 'images/flags/gd.png', 'GD', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    75, 'images/flags/ge.png', 'GE', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    76, 'images/flags/gf.png', 'GF', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    77, 'images/flags/gh.png', 'GH', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    78, 'images/flags/gi.png', 'GI', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    79, 'images/flags/gl.png', 'GL', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    80, 'images/flags/gm.png', 'GM', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    81, 'images/flags/gn.png', 'GN', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    82, 'images/flags/gn.png', 'GN', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    83, 'images/flags/gp.png', 'GP', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    84, 'images/flags/gq.png', 'GQ', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    85, 'images/flags/gr.png', 'GR', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    86, 'images/flags/gs.png', 'GS', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    87, 'images/flags/gt.png', 'GT', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    88, 'images/flags/gu.png', 'GU', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    89, 'images/flags/gw.png', 'GW', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    90, 'images/flags/gy.png', 'GY', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    91, 'images/flags/hk.png', 'HK', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    92, 'images/flags/hm.png', 'HM', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    93, 'images/flags/hn.png', 'HN', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    94, 'images/flags/hr.png', 'HR', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    95, 'images/flags/ht.png', 'HT', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    96, 'images/flags/hu.png', 'HU', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    97, 'images/flags/id.png', 'ID', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    98, 'images/flags/ie.png', 'IE', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    99, 'images/flags/il.png', 'IL', '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    100, 'images/flags/in.png', 'IN', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    101, 'images/flags/io.png', 'IO', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    102, 'images/flags/iq.png', 'IQ', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    103, 'images/flags/ir.png', 'IR', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    104, 'images/flags/is.png', 'IS', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    105, 'images/flags/it.png', 'IT', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    106, 'images/flags/jm.png', 'JM', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    107, 'images/flags/jo.png', 'JO', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    108, 'images/flags/jp.png', 'JP', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    109, 'images/flags/ke.png', 'KE', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    110, 'images/flags/kg.png', 'KG', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    111, 'images/flags/kh.png', 'KH', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    112, 'images/flags/ki.png', 'KI', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    113, 'images/flags/km.png', 'KM', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    114, 'images/flags/kn.png', 'KN', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    115, 'images/flags/kp.png', 'KP', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    116, 'images/flags/kr.png', 'KR', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    117, 'images/flags/kw.png', 'KW', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    118, 'images/flags/ky.png', 'KY', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    119, 'images/flags/kz.png', 'KZ', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    120, 'images/flags/la.png', 'LA', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    121, 'images/flags/lb.png', 'LB', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    122, 'images/flags/lc.png', 'LC', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    123, 'images/flags/li.png', 'LI', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    124, 'images/flags/lk.png', 'LK', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    125, 'images/flags/lr.png', 'LR', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    126, 'images/flags/ls.png', 'LS', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    127, 'images/flags/lt.png', 'LT', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    128, 'images/flags/lu.png', 'LU', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    129, 'images/flags/lv.png', 'LV', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    130, 'images/flags/ly.png', 'LY', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    131, 'images/flags/ma.png', 'MA', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    132, 'images/flags/mc.png', 'MC', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    133, 'images/flags/md.png', 'MD', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    134, 'images/flags/me.png', 'ME', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    135, 'images/flags/mg.png', 'MG', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    136, 'images/flags/mh.png', 'MH', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    137, 'images/flags/mk.png', 'MK', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    138, 'images/flags/ml.png', 'ML', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    139, 'images/flags/mm.png', 'MM', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    140, 'images/flags/mn.png', 'MN', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    141, 'images/flags/mo.png', 'MO', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    142, 'images/flags/mp.png', 'MP', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    143, 'images/flags/mq.png', 'MQ', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    144, 'images/flags/mr.png', 'MR', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    145, 'images/flags/ms.png', 'MS', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    146, 'images/flags/mt.png', 'MT', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    147, 'images/flags/mu.png', 'MU', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    148, 'images/flags/mv.png', 'MV', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    149, 'images/flags/mw.png', 'MW', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    150, 'images/flags/mx.png', 'MX', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    151, 'images/flags/my.png', 'MY', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    152, 'images/flags/mz.png', 'MZ', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    153, 'images/flags/na.png', 'NA', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    154, 'images/flags/nc.png', 'NC', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    155, 'images/flags/ne.png', 'NE', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    156, 'images/flags/nf.png', 'NF', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    157, 'images/flags/ng.png', 'NG', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    158, 'images/flags/ni.png', 'NI', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    159, 'images/flags/nl.png', 'NL', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    160, 'images/flags/no.png', 'NO', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    161, 'images/flags/np.png', 'NP', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    162, 'images/flags/nr.png', 'NR', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    163, 'images/flags/nu.png', 'NU', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    164, 'images/flags/nz.png', 'NZ', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    165, 'images/flags/om.png', 'OM', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    166, 'images/flags/pa.png', 'PA', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    167, 'images/flags/pe.png', 'PE', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    168, 'images/flags/pf.png', 'PF', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    169, 'images/flags/pg.png', 'PG', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    170, 'images/flags/ph.png', 'PH', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    171, 'images/flags/pk.png', 'PK', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    172, 'images/flags/pl.png', 'PL', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    173, 'images/flags/pm.png', 'PM', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    174, 'images/flags/pn.png', 'PN', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    175, 'images/flags/pr.png', 'PR', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    176, 'images/flags/ps.png', 'PS', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    177, 'images/flags/pt.png', 'PT', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    178, 'images/flags/pw.png', 'PW', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    179, 'images/flags/py.png', 'PY', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    180, 'images/flags/qa.png', 'QA', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    181, 'images/flags/re.png', 'RE', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    182, 'images/flags/ro.png', 'RO', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    183, 'images/flags/rs.png', 'RS', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    184, 'images/flags/ru.png', 'RU', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    185, 'images/flags/rw.png', 'RW', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    186, 'images/flags/sa.png', 'SA', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    187, 'images/flags/sb.png', 'SB', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    188, 'images/flags/sc.png', 'SC', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    189, 'images/flags/sd.png', 'SD', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    190, 'images/flags/se.png', 'SE', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    191, 'images/flags/sg.png', 'SG', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    192, 'images/flags/sh.png', 'SH', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    193, 'images/flags/si.png', 'SI', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    194, 'images/flags/sj.png', 'SJ', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    195, 'images/flags/sk.png', 'SK', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    196, 'images/flags/sl.png', 'SL', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    197, 'images/flags/sm.png', 'SM', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    198, 'images/flags/sn.png', 'SN', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    199, 'images/flags/so.png', 'SO', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    200, 'images/flags/sr.png', 'SR', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    201, 'images/flags/st.png', 'ST', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    202, 'images/flags/sv.png', 'SV', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    203, 'images/flags/sy.png', 'SY', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    204, 'images/flags/sz.png', 'SZ', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    205, 'images/flags/tc.png', 'TC', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    206, 'images/flags/td.png', 'TD', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    207, 'images/flags/tf.png', 'TF', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    208, 'images/flags/tg.png', 'TG', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    209, 'images/flags/th.png', 'TH', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    210, 'images/flags/tj.png', 'TJ', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    211, 'images/flags/tk.png', 'TK', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    212, 'images/flags/tl.png', 'TL', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    213, 'images/flags/tm.png', 'TM', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    214, 'images/flags/tn.png', 'TN', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    215, 'images/flags/to.png', 'TO', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    216, 'images/flags/tr.png', 'TR', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    217, 'images/flags/tt.png', 'TT', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    218, 'images/flags/tv.png', 'TV', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    219, 'images/flags/tw.png', 'TW', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    220, 'images/flags/tz.png', 'TZ', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    221, 'images/flags/ua.png', 'UA', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    222, 'images/flags/us.png', 'US', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    223, 'images/flags/ug.png', 'UG', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    224, 'images/flags/um.png', 'UM', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    225, 'images/flags/uy.png', 'UY', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    226, 'images/flags/uz.png', 'UZ', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    227, 'images/flags/va.png', 'VA', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    228, 'images/flags/vc.png', 'VC', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    229, 'images/flags/ve.png', 'VE', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    230, 'images/flags/vg.png', 'VG', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    231, 'images/flags/vi.png', 'VI', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    232, 'images/flags/vn.png', 'VN', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    233, 'images/flags/vu.png', 'VU', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    234, 'images/flags/wf.png', 'WF', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    235, 'images/flags/ws.png', 'WS', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    236, 'images/flags/ye.png', 'YE', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    237, 'images/flags/yt.png', 'YT', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    238, 'images/flags/za.png', 'ZA', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    239, 'images/flags/zm.png', 'ZM', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    240, 'images/flags/zw.png', 'ZW', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  );
CREATE TABLE `flows` (
  `id` bigint UNSIGNED NOT NULL, 
  `client_id` bigint UNSIGNED NOT NULL, 
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `keywords` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `matching_type` enum('exacts', 'contains') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'contains', 
  `flow_for` enum(
    'whatsapp', 'telegram', 'fb', 'instagram'
  ) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'whatsapp', 
  `flow_type` enum('generic', 'campaign') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'generic', 
  `contact_list_id` bigint UNSIGNED DEFAULT NULL, 
  `segment_id` bigint UNSIGNED DEFAULT NULL, 
  `exclude_list_id` bigint UNSIGNED DEFAULT NULL, 
  `exclude_segment_id` bigint UNSIGNED DEFAULT NULL, 
  `status` tinyint(1) NOT NULL DEFAULT '1', 
  `data` text COLLATE utf8mb4_unicode_ci NOT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `flow_builder_files` (
  `id` bigint UNSIGNED NOT NULL, 
  `flow_template_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `file` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `flow_template_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `flow_edges` (
  `id` bigint UNSIGNED NOT NULL, 
  `flow_id` bigint UNSIGNED NOT NULL, 
  `edge_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `source` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `target` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `sourceHandle` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `data` text COLLATE utf8mb4_unicode_ci NOT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `flow_nodes` (
  `id` bigint UNSIGNED NOT NULL, 
  `flow_id` bigint UNSIGNED NOT NULL, 
  `node_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `position` text COLLATE utf8mb4_unicode_ci NOT NULL, 
  `data` text COLLATE utf8mb4_unicode_ci NOT NULL, 
  `connections` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin, 
  `client_id` bigint UNSIGNED DEFAULT NULL, 
  `created_by` bigint UNSIGNED DEFAULT NULL, 
  `updated_by` bigint UNSIGNED DEFAULT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
);
CREATE TABLE `group_subscribers` (
  `id` bigint UNSIGNED NOT NULL, 
  `client_setting_id` bigint UNSIGNED DEFAULT NULL, 
  `unique_id` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'subscriber id from fb,telegram or others', 
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `username` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `avatar` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `phone` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `client_id` bigint UNSIGNED DEFAULT NULL, 
  `group_chat_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'for telegram', 
  `group_subscriber_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'for telegram', 
  `group_id` bigint UNSIGNED DEFAULT NULL COMMENT 'for telegram', 
  `is_bot` tinyint(1) NOT NULL DEFAULT '0', 
  `is_admin` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'is administrator', 
  `scopes` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin COMMENT 'Subscriber access scopes', 
  `is_left_group` tinyint(1) NOT NULL DEFAULT '0', 
  `created_by` bigint UNSIGNED DEFAULT NULL, 
  `updated_by` bigint UNSIGNED DEFAULT NULL, 
  `type` enum('whatsapp', 'telegram') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'telegram', 
  `status` tinyint(1) NOT NULL DEFAULT '1', 
  `is_blacklist` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0', 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL, 
  `deleted_at` timestamp NULL DEFAULT NULL
);
CREATE TABLE `languages` (
  `id` bigint UNSIGNED NOT NULL, 
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `locale` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `flag` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `text_direction` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT 'ltr', 
  `status` tinyint NOT NULL DEFAULT '1', 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
INSERT INTO `languages` (
  `id`, `name`, `locale`, `flag`, `text_direction`, 
  `status`, `created_at`, `updated_at`
) 
VALUES 
  (
    1, 'English', 'en', 'images/flags/us.png', 
    'ltr', 1, '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  );
CREATE TABLE `messages` (
  `id` bigint UNSIGNED NOT NULL, 
  `message_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'message id from API', 
  `context_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `contact_id` bigint UNSIGNED DEFAULT NULL, 
  `client_id` bigint UNSIGNED DEFAULT NULL, 
  `conversation_id` bigint UNSIGNED DEFAULT NULL, 
  `template_id` bigint UNSIGNED DEFAULT NULL, 
  `group_subscriber_id` bigint UNSIGNED DEFAULT NULL, 
  `contacts` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT '', 
  `header_text` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT '', 
  `footer_text` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT '', 
  `header_image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT '', 
  `header_audio` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `header_video` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT '', 
  `header_location` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT '', 
  `header_document` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT '', 
  `file_info` text COLLATE utf8mb4_unicode_ci, 
  `caption` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `buttons` text COLLATE utf8mb4_unicode_ci, 
  `value` text COLLATE utf8mb4_unicode_ci, 
  `component_header` text COLLATE utf8mb4_unicode_ci, 
  `component_body` text COLLATE utf8mb4_unicode_ci, 
  `component_buttons` text COLLATE utf8mb4_unicode_ci, 
  `error` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `message_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'text', 
  `message_by` enum('contact', 'agent', 'bot') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'contact', 
  `status` enum(
    'scheduled', 'sending', 'sent', 'delivered', 
    'read', 'failed'
  ) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'sending', 
  `source` enum(
    'whatsapp', 'telegram', 'messenger', 
    'instagram'
  ) COLLATE utf8mb4_unicode_ci DEFAULT 'whatsapp', 
  `schedule_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP, 
  `components` text COLLATE utf8mb4_unicode_ci, 
  `campaign_id` bigint UNSIGNED DEFAULT NULL, 
  `is_contact_msg` tinyint(1) NOT NULL DEFAULT '0', 
  `is_campaign_msg` tinyint(1) NOT NULL DEFAULT '0', 
  `created_by` bigint UNSIGNED DEFAULT NULL, 
  `updated_by` bigint UNSIGNED DEFAULT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL, 
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL, 
  `migration` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `batch` int NOT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
INSERT INTO `migrations` (`id`, `migration`, `batch`) 
VALUES 
  (
    1, '2014_01_02_112613_create_timezones_table', 
    1
  ), 
  (
    2, '2014_10_12_000000_create_users_table', 
    1
  ), 
  (
    3, '2014_10_12_100000_create_password_resets_table', 
    1
  ), 
  (
    4, '2019_08_19_000000_create_failed_jobs_table', 
    1
  ), 
  (
    5, '2019_12_14_000001_create_personal_access_tokens_table', 
    1
  ), 
  (
    6, '2023_01_29_044814_create_roles_table', 
    1
  ), 
  (
    7, '2023_01_29_045732_create_permissions_table', 
    1
  ), 
  (
    8, '2023_01_29_050544_create_currencies_table', 
    1
  ), 
  (
    9, '2023_01_29_051134_create_languages_table', 
    1
  ), 
  (
    10, '2023_01_29_051611_create_settings_table', 
    1
  ), 
  (
    11, '2023_01_29_052118_create_email_templates_table', 
    1
  ), 
  (
    12, '2023_01_29_053213_create_media_libraries_table', 
    1
  ), 
  (
    13, '2023_02_02_035230_create_clients_table', 
    1
  ), 
  (
    14, '2023_02_02_103959_create_notifications_table', 
    1
  ), 
  (
    15, '2023_02_02_104516_create_subscribers_table', 
    1
  ), 
  (
    16, '2023_02_02_105815_create_activity_logs_table', 
    1
  ), 
  (
    17, '2023_02_02_111008_create_api_keys_table', 
    1
  ), 
  (
    18, '2023_02_02_111527_create_api_key_languages_table', 
    1
  ), 
  (
    19, '2023_02_02_111739_create_countries_table', 
    1
  ), 
  (
    20, '2023_02_02_112140_create_cities_table', 
    1
  ), 
  (
    21, '2023_02_02_112738_create_offline_methods_table', 
    1
  ), 
  (
    22, '2023_02_02_113133_create_offline_method_languages_table', 
    1
  ), 
  (
    23, '2023_02_05_053956_create_email_verifications_table', 
    1
  ), 
  (
    24, '2023_02_05_054220_create_phone_verifications_table', 
    1
  ), 
  (
    25, '2023_02_12_040457_create_pages_table', 
    1
  ), 
  (
    26, '2023_02_12_042334_create_page_languages_table', 
    1
  ), 
  (
    27, '2023_02_26_033301_create_addons_table', 
    1
  ), 
  (
    28, '2023_03_02_113712_create_flag_icons_table', 
    1
  ), 
  (
    29, '2023_03_11_034029_create_testimonial_languages_table', 
    1
  ), 
  (
    30, '2023_03_15_094043_create_password_requests_table', 
    1
  ), 
  (
    31, '2023_04_02_034916_create_tickets_table', 
    1
  ), 
  (
    32, '2023_04_02_035137_create_departments_table', 
    1
  ), 
  (
    33, '2023_04_02_042554_create_ticket_replies_table', 
    1
  ), 
  (
    34, '2023_04_02_044233_create_department_languages_table', 
    1
  ), 
  (
    35, '2023_04_03_101442_create_custom_notifications_table', 
    1
  ), 
  (
    36, '2023_04_29_111855_create_plans_table', 
    1
  ), 
  (
    37, '2023_06_25_085130_create_payment_methods_table', 
    1
  ), 
  (
    38, '2023_07_22_082947_create_faqs_table', 
    1
  ), 
  (
    39, '2023_07_22_083009_create_faq_languages_table', 
    1
  ), 
  (
    40, '2023_08_01_090607_create_client_staff_table', 
    1
  ), 
  (
    41, '2023_10_15_141150_add_created_by_columns_to_notifications', 
    1
  ), 
  (
    42, '2024_01_29_114743_create_templates_table', 
    1
  ), 
  (
    43, '2024_01_30_063457_create_segments_table', 
    1
  ), 
  (
    44, '2024_01_30_105943_create_contacts_lists_table', 
    1
  ), 
  (
    45, '2024_01_30_105944_create_contacts_table', 
    1
  ), 
  (
    46, '2024_02_04_063628_create_campaigns_table', 
    1
  ), 
  (
    47, '2024_02_11_072210_create_client_settings_table', 
    1
  ), 
  (
    48, '2024_02_12_111645_create_conversations_table', 
    1
  ), 
  (
    49, '2024_02_12_111646_create_messages_table', 
    1
  ), 
  (
    50, '2024_02_13_104242_create_bot_replies_table', 
    1
  ), 
  (
    51, '2024_02_14_043714_create_subscriptions_table', 
    1
  ), 
  (
    52, '2024_02_17_061547_add_columns_to_subscriptions_table', 
    1
  ), 
  (
    53, '2024_02_17_071022_create_website_stories_table', 
    1
  ), 
  (
    54, '2024_02_17_071134_create_website_unique_features_table', 
    1
  ), 
  (
    55, '2024_02_17_071148_create_website_features_table', 
    1
  ), 
  (
    56, '2024_02_17_104620_create_plan_credentials_table', 
    1
  ), 
  (
    57, '2024_02_17_112644_add_stripe_customer_id_to_clients_table', 
    1
  ), 
  (
    58, '2024_02_17_113759_create_stripe_sessions_table', 
    1
  ), 
  (
    59, '2024_02_18_061019_create_website_advantages_table', 
    1
  ), 
  (
    60, '2024_02_19_052855_create_after_campaign_table_update_trigger', 
    1
  ), 
  (
    61, '2024_02_21_081940_create_contact_attributes_table', 
    1
  ), 
  (
    62, '2024_02_21_082156_create_contact_attribute_values_table', 
    1
  ), 
  (
    63, '2024_02_22_100729_create_website_partner_logos_table', 
    1
  ), 
  (
    64, '2024_02_22_100749_create_website_testimonials_table', 
    1
  ), 
  (
    65, '2024_02_24_074437_create_website_advantage_languages_table', 
    1
  ), 
  (
    66, '2024_02_24_074608_create_website_c_t_a_languages_table', 
    1
  ), 
  (
    67, '2024_02_24_074642_create_website_feature_languages_table', 
    1
  ), 
  (
    68, '2024_02_24_074800_create_website_unique_feature_languages_table', 
    1
  ), 
  (
    69, '2024_02_24_074837_create_website_story_languages_table', 
    1
  ), 
  (
    70, '2024_02_24_074942_create_website_partner_logo_languages_table', 
    1
  ), 
  (
    71, '2024_02_24_075111_create_website_title_subtitle_languages_table', 
    1
  ), 
  (
    72, '2024_02_24_080824_add_paddle_customer_id_to_clients_table', 
    1
  ), 
  (
    73, '2024_02_24_103226_add_canceled_at_to_subscriptions_table', 
    1
  ), 
  (
    74, '2024_02_27_053231_create_contact_relation_lists_table', 
    1
  ), 
  (
    75, '2024_02_27_053414_create_contact_relation_segments_table', 
    1
  ), 
  (
    76, '2024_02_29_070451_create_bot_groups_table', 
    1
  ), 
  (
    77, '2024_03_02_033140_create_one_signal_tokens_table', 
    1
  ), 
  (
    78, '2024_03_03_043433_create_group_subscribers_table', 
    1
  ), 
  (
    79, '2024_03_10_090420_change_onesignal_player_id_column', 
    1
  ), 
  (
    80, '2024_03_17_080701_add_assignee_id_to_contacts_table', 
    1
  ), 
  (
    81, '2024_03_17_100732_create_contact_notes_table', 
    1
  ), 
  (
    82, '2024_03_17_100754_create_contact_tags_table', 
    1
  ), 
  (
    83, '2024_03_18_103123_add_soft_delete_to_conversations_table', 
    1
  ), 
  (
    84, '2024_03_18_103235_add_soft_delete_to_group_subscribers_table', 
    1
  ), 
  (
    85, '2024_03_18_103359_add_soft_delete_to_messages_table', 
    1
  ), 
  (
    86, '2024_03_18_103926_add_soft_delete_to_client_settings_table', 
    1
  ), 
  (
    87, '2024_03_18_113037_add_soft_delete_to_bot_groups_table', 
    1
  ), 
  (
    88, '2024_03_18_113242_add_soft_delete_to_contacts_table', 
    1
  ), 
  (
    89, '2024_03_19_122005_rename_message_limit_to_conversation_limit_in_subscriptions_table', 
    1
  ), 
  (
    90, '2024_03_19_122059_rename_message_remaining_to_conversation_remaining_in_subscriptions_table', 
    1
  ), 
  (
    91, '2024_03_21_114415_add_unique_constraint_to_group_chat_id_in_contacts_table', 
    1
  ), 
  (
    92, '2024_03_23_104335_add_timezone_to_clients_table', 
    1
  ), 
  (
    93, '2024_03_23_161713_update_email_template_body', 
    1
  ), 
  (
    94, '2024_03_24_111606_add_template_id_to_messages_table', 
    1
  ), 
  (
    95, '2024_03_25_143056_add_errors_to_campaigns_table', 
    1
  ), 
  (
    96, '2024_03_25_155330_add_is_primary_to_users_table', 
    1
  ), 
  (
    97, '2024_03_31_114236_add_file_info_to_messages_table', 
    1
  ), 
  (
    98, '2024_04_02_153159_update_campaigns_enum_values', 
    1
  ), 
  (
    99, '2024_04_15_144453_add_schedule_at_to_campaigns_table', 
    1
  ), 
  (
    100, '2024_04_15_144454_drop_activations_table', 
    1
  ), 
  (
    101, '2024_04_15_210302_add_message_by_column_to_messages_table', 
    1
  ), 
  (
    102, '2024_04_17_162312_add_billing_details_to_subscriptions_table', 
    1
  ), 
  (
    103, '2024_04_17_170150_add_billing_details_to_clients_table', 
    1
  ), 
  (
    104, '2024_04_18_205127_create_subscription_transaction_logs_table', 
    1
  ), 
  (
    105, '2024_04_24_194524_add_errors__to_templates_table', 
    1
  ), 
  (
    106, '2024_04_27_183405_add_open_ai_key_to_client_settings_table', 
    1
  ), 
  (
    107, '2024_04_27_184854_remove_ai_credit_remaining_from_subscriptions_table', 
    1
  ), 
  (
    108, '2024_04_27_185148_remove_ai_credit_from_plans_table', 
    1
  ), 
  (
    109, '2024_04_29_132014_add_created_by_and_updated_by_to_bot_replies_table', 
    1
  ), 
  (
    110, '2024_04_30_183612_add_app_id_to_client_settings_table', 
    1
  ), 
  (
    111, '2024_05_02_163249_add_status_to_bot_replies_table', 
    1
  ), 
  (
    112, '2024_05_02_204510_add_open_ai_key_to_clients_table', 
    1
  ), 
  (
    113, '2024_05_02_223614_add_header_media_to_templates_table', 
    1
  ), 
  (
    114, '2024_05_12_084816_create_flow_builder_files_table', 
    1
  ), 
  (
    115, '2024_05_13_173929_add_columns_to_contacts_table', 
    1
  ), 
  (
    116, '2024_05_14_095032_add_is_free_to_plans_table', 
    1
  ), 
  (
    117, '2024_05_22_170842_add_icon_to_website_features_table', 
    1
  ), 
  (
    118, '2024_05_27_114207_add_array_fields_to_campaigns_table', 
    1
  ), 
  (
    119, '2024_05_27_153452_update_user_permissions', 
    1
  ), 
  (
    120, '2024_05_29_170253_add_chatwidget_columns_to_plans_table', 
    1
  ), 
  (
    121, '2024_05_30_121145_create_bot_replie_templates_table', 
    1
  ), 
  (
    122, '2024_06_06_122616_update_campaigns_table', 
    1
  ), 
  (
    123, '2024_06_23_073254_create_flows_table', 
    1
  ), 
  (
    124, '2024_06_23_080537_create_flow_nodes_table', 
    1
  ), 
  (
    125, '2024_06_23_080601_create_flow_edges_table', 
    1
  ), 
  (
    126, '2024_06_26_115206_add_scopes_to_client_settings', 
    1
  ), 
  (
    127, '2024_07_01_161848_add_bot_reply_to_contacts_table', 
    1
  ), 
  (
    128, '2024_07_01_171306_create_contacts_flows_table', 
    1
  ), 
  (
    129, '2024_07_02_195005_drop_columns_from_client_settings_table', 
    1
  ), 
  (
    130, '2024_07_03_103147_add_fields_to_flows_table', 
    1
  ), 
  (
    131, '2024_07_07_113932_create_contact_flow_states_table', 
    1
  ), 
  (
    132, '2024_07_09_101239_add_columns_to_flow_nodes_table', 
    1
  ), 
  (
    133, '2024_07_11_182624_add_context_id_to_messages_table', 
    1
  ), 
  (
    134, '2024_07_11_183032_add_user_id_to_contacts_table', 
    1
  ), 
  (
    135, '2024_07_14_121251_remove_unique_constraint_from_contacts_table', 
    1
  ), 
  (
    136, '2024_07_14_154432_increase_group_chat_id_length_in_contacts', 
    1
  ), 
  (
    137, '2024_07_14_180603_add_is_admin_and_scopes_to_group_subscribers_table', 
    1
  ), 
  (
    138, '2024_07_15_103940_add_group_type_to_bot_groups_table', 
    1
  ), 
  (
    139, '2024_07_15_195706_make_phone_nullable_in_group_subscribers_table', 
    1
  ), 
  (
    140, '2024_07_18_143214_create_client_tags_table', 
    1
  ), 
  (
    141, '2024_07_18_143743_add_tag_id_to_contact_tags', 
    1
  ), 
  (
    142, '2024_07_18_153044_add_client_setting_id_to_templates_table', 
    1
  ), 
  (
    143, '2024_07_18_154313_add_client_setting_id_to_contacts_table', 
    1
  ), 
  (
    144, '2024_07_18_155559_add_client_setting_id_to_campaigns_table', 
    1
  ), 
  (
    145, '2024_07_24_122311_add_caption_to_messages_table', 
    1
  ), 
  (
    146, '2024_08_04_195349_change_content_column_type_in_pages_table', 
    1
  ), 
  (
    147, '2024_08_06_183606_add_exclude_list_ids_and_exclude_segment_ids_to_flows_table', 
    1
  ), 
  (
    148, '2024_08_07_114612_create_bot_reply_error_logs_table', 
    1
  ), 
  (
    149, '2024_08_07_125959_add_status_to_contacts_flows_table', 
    1
  ), 
  (
    150, '2024_08_07_163459_add_fb_user_id_to_client_settings_table', 
    1
  ), 
  (
    151, '2024_08_10_133201_update_flows_table_for_foreign_keys', 
    1
  ), 
  (
    152, '2024_08_11_150502_make_description_nullable_in_website_unique_features_tables', 
    2
  ), 
  (
    153, '2024_08_11_171723_add_expiration_time_to_conversations_table', 
    2
  ), 
  (
    154, '2024_08_20_015603_add_max_flow_builder_and_max_bot_reply_to_plans_table', 
    2
  ), 
  (
    155, '2024_08_27_020319_update_clients_table', 
    3
  ), 
  (
    156, '2024_08_29_021908_add_tag_id_to_contact_tags_table', 
    3
  ), 
  (
    157, '2024_08_29_022643_migrate_contact_tags_to_client_tags', 
    3
  ), 
  (
    158, '2024_08_31_081240_add_type_to_contact_attributes_table', 
    4
  ), 
  (
    159, '2024_08_31_090212_remove_assigned_to_from_contacts', 
    4
  ), 
  (
    160, '2024_08_31_115227_drop_media_libraries_table', 
    4
  ), 
  (
    161, '2024_09_12_132630_add_client_setting_id_to_group_subscribers_table', 
    4
  ), 
  (
    162, '2024_09_12_133255_rename_subscribers_to_website_subscribers', 
    4
  ), 
  (
    163, '2024_09_17_071956_add_whatsapp_business_account_to_client_settings_table', 
    4
  ), 
  (
    164, '2024_09_17_082810_create_client_setting_details_table', 
    4
  ), 
  (
    165, '2024_09_19_123440_add_json_data_to_client_settings_table', 
    4
  ), 
  (
    166, '2024_09_21_085658_add_keywords_to_flows_table', 
    4
  ), 
  (
    167, '2024_09_21_115336_add_token_to_users_table', 
    4
  ), 
  (
    168, '2024_09_23_120449_add_limits_to_subscriptions_table', 
    4
  ), 
  (
    169, '2024_09_23_125907_change_column_types_in_subscriptions_table', 
    4
  ), 
  (
    170, '2024_09_23_143903_add_brazilian_currency_to_currencies_table', 
    4
  ), 
  (
    171, '2024_09_24_121948_update_subscription_columns', 
    4
  ), 
  (
    172, '2024_09_25_082011_add_whatsapp_callback_token_to_settings_table', 
    4
  ), 
  (
    173, '2024_10_24_090812_update_user_permissions', 
    5
  ), 
  (
    174, '2024_10_27_105636_update_permissions_for_client_staff_role', 
    5
  ), 
  (
    175, '2024_12_09_050243_add_unique_key_to_message_id_column_in_messages_table', 
    6
  ), 
  (
    176, '2024_12_09_051007_add_unique_constraint_to_phone_in_contacts_table', 
    6
  ), 
  (
    177, '2024_12_17_065238_change_message_id_nullable_table', 
    7
  ), 
  (
    178, '2024_12_23_101423_add_messenger_setting_info_to_setting_table', 
    8
  ), 
  (
    179, '2024_12_23_103624_add_messenger_type_to_client_setting_table', 
    8
  ), 
  (
    180, '2024_12_26_122244_update_india_timezone_offset', 
    8
  ), 
  (
    181, '2025_01_05_153455_add_messenger_type_to_messages_table', 
    8
  ), 
  (
    182, '2025_01_05_161230_add_messenger_type_to_contact_table', 
    8
  ), 
  (
    183, '2025_01_07_183836_add_messenger_access_to_plans_table', 
    8
  ), 
  (
    184, '2025_01_11_121139_add_messenger_access_to_subscriptions_table', 
    8
  ), 
  (
    185, '2025_01_11_124411_update_user_permissions_table', 
    8
  ), 
  (
    186, '2025_01_13_161657_add_type_to_bot_reply_table', 
    8
  ), 
  (
    187, '2025_01_15_122425_add_messenger_type_to_templates_table', 
    8
  ), 
  (
    188, '2025_01_19_165522_add_campaign_type_messenger_in_campaigns_table', 
    8
  ), 
  (
    189, '2025_02_16_195347_add_external_webhook_urls_to_clients_table', 
    9
  ), 
  (
    190, '2025_03_15_090659_create_use_cases_table', 
    9
  ), 
  (
    191, '2025_03_15_101414_create_website_use_case_languages_table', 
    9
  ), 
  (
    192, '2025_03_16_062106_create_website_nav_mores_table', 
    9
  ), 
  (
    193, '2025_03_16_062139_create_website_nav_more_languages_table', 
    9
  ), 
  (
    194, '2025_03_17_071813_create_website_highlighted_features_table', 
    9
  ), 
  (
    195, '2025_03_17_071846_create_website_highlighted_feature_languages_table', 
    9
  ), 
  (
    196, '2025_03_18_060250_create_website_small_title_languages_table', 
    9
  ), 
  (
    197, '2025_03_18_060316_create_website_small_titles_table', 
    9
  ), 
  (
    198, '2025_03_18_062511_create_website_flow_builders_table', 
    9
  ), 
  (
    199, '2025_03_18_064724_create_website_flow_builder_languages_table', 
    9
  ), 
  (
    200, '2025_03_24_064642_add_instagram_type_to_client_setting_table', 
    10
  ), 
  (
    201, '2025_04_15_083621_add_instagram_type_to_contact_table', 
    10
  ), 
  (
    202, '2025_04_15_083933_add_instagram_type_to_messages_table', 
    10
  ), 
  (
    203, '2025_04_16_055056_add_instagram_access_to_plans_table', 
    10
  ), 
  (
    204, '2025_04_16_055405_add_instagram_access_to_subscriptions_table', 
    10
  ), 
  (
    205, '2025_04_17_063343_add_instagram_access_permission_to_permissions_column_in_users_table', 
    11
  ), 
  (
    206, '2025_04_21_083206_update_permissions_for_client_staff_role', 
    12
  ), 
  (
    207, '2025_05_10_072145_alter_message_id_length_in_messages_table', 
    12
  );
CREATE TABLE `notifications` (
  `id` bigint UNSIGNED NOT NULL, 
  `title` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `description` text COLLATE utf8mb4_unicode_ci, 
  `is_read` tinyint NOT NULL DEFAULT '0' COMMENT '1=read, 0=unread', 
  `url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `user_id` bigint UNSIGNED DEFAULT NULL, 
  `created_by` bigint DEFAULT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `offline_methods` (
  `id` bigint UNSIGNED NOT NULL, 
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `instructions` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `image` text COLLATE utf8mb4_unicode_ci, 
  `offline_method_media_id` bigint UNSIGNED DEFAULT NULL, 
  `bank_details` text COLLATE utf8mb4_unicode_ci, 
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '0 inactive, 1 active', 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `offline_method_languages` (
  `id` bigint UNSIGNED NOT NULL, 
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `lang` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `instructions` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `offline_method_id` bigint UNSIGNED DEFAULT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `one_signal_tokens` (
  `id` bigint UNSIGNED NOT NULL, 
  `client_id` bigint UNSIGNED NOT NULL, 
  `subscription_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `token` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `pages` (
  `id` bigint UNSIGNED NOT NULL, 
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `content` longtext COLLATE utf8mb4_unicode_ci, 
  `type` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `email` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `meta_title` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `meta_keywords` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `meta_description` text COLLATE utf8mb4_unicode_ci, 
  `meta_image_id` bigint UNSIGNED DEFAULT NULL, 
  `meta_image` text COLLATE utf8mb4_unicode_ci, 
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '1=Active, 0=Inactive', 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `page_languages` (
  `id` bigint UNSIGNED NOT NULL, 
  `page_id` bigint UNSIGNED DEFAULT NULL, 
  `lang` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `title` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `content` longtext COLLATE utf8mb4_unicode_ci, 
  `meta_title` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `meta_keywords` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `meta_description` text COLLATE utf8mb4_unicode_ci, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `password_requests` (
  `id` bigint UNSIGNED NOT NULL, `user_id` bigint UNSIGNED NOT NULL, 
  `otp` int NOT NULL, `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `password_resets` (
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `token` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `payment_methods` (
  `id` bigint UNSIGNED NOT NULL, 
  `trx_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `api_token` text COLLATE utf8mb4_unicode_ci, 
  `guest_id` tinyint NOT NULL DEFAULT '0', 
  `amount` double NOT NULL DEFAULT '0', 
  `type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `permissions` (
  `id` bigint UNSIGNED NOT NULL, 
  `name` varchar(151) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `attribute` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `keywords` mediumtext COLLATE utf8mb4_unicode_ci, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
INSERT INTO `permissions` (
  `id`, `name`, `attribute`, `keywords`, 
  `created_at`, `updated_at`
) 
VALUES 
  (
    1, 'dashboard', 'dashboard', '{\"dashboard\":\"admin.dashboard\",\"dashboard statistics\":\"dashboard_statistic\"}', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    2, 'manage client', 'manage_client', 
    '{\"view\":\"client.index\",\"create\":\"client.create\",\"edit\":\"client.edit\",\"delete\":\"client.destroy\",\"client_log_in\":\"client.log_in\"}', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    3, 'price plans', 'price_plans', '{\"view\":\"price_plans.index\",\"create\":\"price_plans.create\",\"edit\":\"price_plans.edit\",\"delete\":\"price_plans.destroy\"}', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    4, 'Staff', 'Staff', '{\"create\":\"staffs.create\",\"view\":\"staffs.index\",\"edit\":\"staffs.edit\",\"roles\":\"roles.index\",\"staff_delete\":\"staffs.delete\",\"change_role\":\"staffs.change-role\"}', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    5, 'roles', 'roles', '{\"view\":\"roles.index\",\"create\":\"roles.create\",\"edit\":\"roles.edit\",\"delete\":\"roles.destroy\"}', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    6, 'ai assistant', 'ai_assistant', 
    '{\"ai_writer\":\"ai.writer\",\"ai_setting\":\"ai.setting\"}', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    7, 'payment methods', 'payment_methods', 
    '{\"view\":\"payment_methods.index\",\"edit\":\"payment_methods.edit\"}', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    8, 'subscription', 'subscription', 
    '{\"view\":\"subscription.index\",\"edit\":\"subscription.edit\",\"delete\":\"subscription.destroy\"}', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    9, 'Notification', 'Notification', 
    '{\"view\":\"custom-notification.index\",\"create\":\"custom-notification.create\",\"edit\":\"custom-notification.edit\",\"delete\":\"custom-notification.destroy\"}', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    10, 'Support System', 'Support System', 
    '{\"view\":\"tickets.index\",\"create\":\"tickets.create\",\"edit\":\"tickets.edit\",\"ticket_reply\":\"ticket.reply\",\"ticket_reply_edit\":\"ticket.reply.edit\",\"ticket_reply_delete\":\"ticket.reply.delete\"}', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    11, 'departments', 'departments', 
    '{\"view\":\"departments.index\",\"create\":\"departments.create\",\"edit\":\"departments.edit\",\"delete\":\"departments.destroy\"}', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    12, 'website setting', 'website setting', 
    '{\"website_themes\":\"website.themes\",\"section_title\":\"section.title\",\"hero_section\":\"hero.section\",\"ai_chat\":\"ai.chat\",\"call_to_action\":\"website.cta\",\"footer_content\":\"footer.content\",\"website_seo\":\"website_setting.seo\",\"custom_js\":\"website_setting.custom_js\",\"custom_css\":\"website_setting.custom_css\",\"google_setup\":\"website_setting.google_setup\",\"facebook_pixel\":\"website_setting.fb_pixel\"}', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    13, 'partner logo', 'partner_logo', 
    '{\"view\":\"partner_logo.index\",\"create\":\"partner_logo.create\",\"edit\":\"partner_logo.edit\",\"delete\":\"partner_logo.destroy\"}', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    14, 'story section', 'story_section', 
    '{\"view\":\"story_section.index\",\"create\":\"story_section.create\",\"edit\":\"story_section.edit\",\"delete\":\"story_section.destroy\"}', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    15, 'unique feature', 'unique_feature', 
    '{\"view\":\"unique_feature.index\",\"create\":\"unique_feature.create\",\"edit\":\"unique_feature.edit\",\"delete\":\"unique_feature.destroy\"}', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    16, 'feature', 'feature', '{\"view\":\"feature.index\",\"create\":\"feature.create\",\"edit\":\"feature.edit\",\"delete\":\"feature.destroy\"}', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    17, 'testimonials', 'testimonials', 
    '{\"view\":\"testimonials.index\",\"create\":\"testimonials.create\",\"edit\":\"testimonials.edit\",\"delete\":\"testimonials.destroy\"}', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    18, 'advantage', 'advantage', '{\"view\":\"advantage.index\",\"create\":\"advantage.create\",\"edit\":\"advantage.edit\",\"delete\":\"advantage.destroy\"}', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    19, 'faqs', 'faqs', '{\"view\":\"faqs.index\",\"create\":\"faqs.create\",\"edit\":\"faqs.edit\",\"delete\":\"faqs.destroy\"}', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    20, 'email setting', 'email_setting', 
    '{\"server_configuration\":\"email.server_configuration\",\"edit_server_configuration\":\"email.server_configuration.edit\",\"email_template\":\"email.template\",\"edit_template\":\"email_template.edit\"}', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    21, 'users', 'users', '{\"users_verified\":\"user.verified\",\"users_ban\":\"user.ban\",\"user_status\":\"status\",\"users_delete\":\"delete\"}', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    22, 'system setting', 'system_setting', 
    '{\"general_setting\":\"general.setting\",\"preference\":\"preference\",\"cache\":\"admin.cache\",\"admin_panel_setting\":\"admin.panel-setting\",\"firebase\":\"admin.firebase\",\"storage_setting\":\"storage.setting\",\"chat_messenger\":\"chat.messenger\",\"miscellaneous_setting\":\"miscellaneous.setting\",\"cron_setting\":\"cron.setting\",\"pusher_notification\":\"pusher.notification\",\"one_signal_notification\":\"onesignal.notification\"}', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    23, 'currencies', 'currencies', '{\"view\":\"currencies.index\",\"create\":\"currencies.create\",\"edit\":\"currencies.edit\",\"delete\":\"currencies.destroy\",\"default currency\":\"currencies.default-currency\",\"set currency format\":\"set.currency.format\"}', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    24, 'languages', 'languages', '{\"view\":\"languages.index\",\"create\":\"languages.create\",\"edit\":\"languages.edit\",\"delete\":\"languages.destroy\",\"language_translations\":\"language.translations.page\",\"update_translations\":\"admin.language.key.update\"}', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    25, 'countries', 'countries', '{\"view\":\"countries.index\",\"create\":\"countries.create\",\"edit\":\"countries.edit\",\"delete\":\"countries.destroy\"}', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    26, 'addons', 'addons', '{\"view\":\"addon.index\",\"create\":\"addon.create\",\"edit\":\"addon.edit\",\"delete\":\"addon.destroy\"}', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    27, 'utility', 'utility', '{\"system_update\":\"system.update\",\"server_information\":\"server.info\",\"extension_library\":\"extension.library\",\"file_system_permission\":\"file.system.permission\"}', 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  );
CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL, 
  `tokenable_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `tokenable_id` bigint UNSIGNED NOT NULL, 
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `abilities` text COLLATE utf8mb4_unicode_ci, 
  `last_used_at` timestamp NULL DEFAULT NULL, 
  `expires_at` timestamp NULL DEFAULT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `phone_verifications` (
  `id` bigint UNSIGNED NOT NULL, 
  `first_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `last_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `phone` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `otp` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '0=not verify, 1= verified', 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `plans` (
  `id` bigint UNSIGNED NOT NULL, 
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `description` text COLLATE utf8mb4_unicode_ci, 
  `price` double NOT NULL DEFAULT '0', 
  `is_free` tinyint(1) NOT NULL DEFAULT '0', 
  `billing_period` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `contact_limit` int DEFAULT NULL, 
  `campaigns_limit` int DEFAULT NULL, 
  `featured` tinyint(1) NOT NULL DEFAULT '0' COMMENT '1=yes, 0=no', 
  `conversation_limit` int DEFAULT NULL, 
  `team_limit` int DEFAULT NULL, 
  `color` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#E0E8F9', 
  `telegram_access` tinyint(1) NOT NULL DEFAULT '0', 
  `messenger_access` tinyint(1) NOT NULL DEFAULT '0' COMMENT '1=yes, 0=no', 
  `instagram_access` tinyint(1) NOT NULL DEFAULT '0' COMMENT '1=yes, 0=no', 
  `access_chatwidget` tinyint NOT NULL DEFAULT '0', 
  `max_chatwidget` int NOT NULL DEFAULT '0', 
  `max_flow_builder` int DEFAULT NULL, 
  `max_bot_reply` int DEFAULT NULL, 
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '0 inactive, 1 active', 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
INSERT INTO `plans` (
  `id`, `name`, `description`, `price`, 
  `is_free`, `billing_period`, `contact_limit`, 
  `campaigns_limit`, `featured`, `conversation_limit`, 
  `team_limit`, `color`, `telegram_access`, 
  `messenger_access`, `instagram_access`, 
  `access_chatwidget`, `max_chatwidget`, 
  `max_flow_builder`, `max_bot_reply`, 
  `status`, `created_at`, `updated_at`
) 
VALUES 
  (
    1, 'Advance', 'Advance Plan', 0, 1, 
    'monthly', 1000, 10, 0, 4000, 2, '#e0e8f9', 
    1, 0, 0, 0, 1, 2, 10, 1, '2024-08-13 18:41:06', 
    '2024-08-13 18:50:09'
  ), 
  (
    2, 'Pro', '', 5, 0, 'monthly', 10000, 
    100, 1, 40000, 20, '#E0E8F9', 0, 0, 0, 
    0, 1, 2, 10, 0, '2024-08-13 18:41:06', 
    '2024-08-13 18:43:04'
  ), 
  (
    3, 'Advance Pro', '', 25, 0, 'yearly', 
    10000, 100, 0, 40000, 20, '#E0E8F9', 
    0, 0, 0, 0, 1, 2, 10, 0, '2024-08-13 18:41:06', 
    '2024-08-13 18:43:05'
  ), 
  (
    4, 'Premium', '', 45, 0, 'yearly', 10000, 
    100, 0, 40000, 20, '#E0E8F9', 1, 0, 0, 
    0, 1, 2, 10, 0, '2024-08-13 18:41:06', 
    '2024-08-13 18:43:06'
  );
CREATE TABLE `plan_credentials` (
  `id` bigint UNSIGNED NOT NULL, 
  `plan_id` bigint UNSIGNED NOT NULL, 
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `value` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
INSERT INTO `plan_credentials` (
  `id`, `plan_id`, `title`, `value`, 
  `created_at`, `updated_at`
) 
VALUES 
  (
    1, 2, 'stripe', 'price_1OmLoXJUxq2pPEOHfvBIVgmt', 
    '2024-08-13 18:41:07', '2024-08-13 18:41:07'
  ), 
  (
    2, 3, 'stripe', 'price_1Ol70AJUxq2pPEOH9iYo69nr', 
    '2024-08-13 18:41:07', '2024-08-13 18:41:07'
  ), 
  (
    3, 5, 'stripe', 'price_1OmLq4JUxq2pPEOHJiIwCcTP', 
    '2024-08-13 18:41:07', '2024-08-13 18:41:07'
  ), 
  (
    4, 6, 'stripe', 'price_1OmK7ZJUxq2pPEOHiAgV690p', 
    '2024-08-13 18:41:07', '2024-08-13 18:41:07'
  ), 
  (
    5, 6, 'paddle', 'pri_01hq5k3xh0qag89kq0fd6x0yyg', 
    '2024-08-13 18:41:07', '2024-08-13 18:41:07'
  ), 
  (
    6, 6, 'paypal', 'P-3D044458N8455713HMWGAJII', 
    '2024-08-13 18:41:07', '2024-08-13 18:41:07'
  );
CREATE TABLE `roles` (
  `id` bigint UNSIGNED NOT NULL, 
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `slug` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `permissions` text COLLATE utf8mb4_unicode_ci, 
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '0 inactive, 1 active', 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
INSERT INTO `roles` (
  `id`, `name`, `slug`, `permissions`, 
  `status`, `created_at`, `updated_at`
) 
VALUES 
  (
    1, 'Admin', 'admin', '[\"admin.dashboard\",\"dashboard_statistic\",\"client.index\",\"client.create\",\"client.edit\",\"client.destroy\",\"client.log_in\",\"price_plans.index\",\"price_plans.create\",\"price_plans.edit\",\"price_plans.destroy\",\"staffs.create\",\"staffs.edit\",\"delete\",\"staffs.change-role\",\"ai.writer\",\"ai.setting\",\"payment_methods.index\",\"payment_methods.edit\",\"subscription.index\",\"subscription.create\",\"subscription.edit\",\"subscription.destroy\",\"pusher.notification\",\"onesignal.notification\",\"tickets.index\",\"tickets.create\",\"tickets.edit\",\"ticket.reply\",\"ticket.reply.edit\",\"ticket.reply.delete\",\"departments.index\",\"departments.create\",\"departments.edit\",\"departments.destroy\",\"website.themes\",\"section.title\",\"hero.section\",\"ai.chat\",\"website.cta\",\"footer.content\",\"website_setting.seo\",\"website_setting.custom_js\",\"website_setting.custom_css\",\"website_setting.google_setup\",\"website_setting.fb_pixel\",\"partner_logo.index\",\"partner_logo.create\",\"partner_logo.edit\",\"partner_logo.destroy\",\"story_section.index\",\"story_section.create\",\"story_section.edit\",\"story_section.destroy\",\"unique_feature.index\",\"unique_feature.create\",\"unique_feature.edit\",\"unique_feature.destroy\",\"feature.index\",\"feature.create\",\"feature.edit\",\"feature.destroy\",\"testimonials.index\",\"testimonials.create\",\"testimonials.edit\",\"testimonials.destroy\",\"advantage.index\",\"advantage.create\",\"advantage.edit\",\"advantage.destroy\",\"faqs.index\",\"faqs.create\",\"faqs.edit\",\"faqs.destroy\",\"email.server_configuration\",\"email.server_configuration.update\",\"email.template\",\"email_template.update\",\"verified\",\"ban\",\"status\",\"delete\",\"general.setting\",\"preference\",\"admin.cache\",\"admin.panel-setting\",\"admin.firebase\",\"storage.setting\",\"chat.messenger\",\"miscellaneous.setting\",\"cron.setting\",\"currencies.index\",\"currencies.create\",\"currencies.edit\",\"currencies.destroy\",\"currencies.update\",\"currencies.default-currency\",\"set.currency.format\",\"languages.index\",\"languages.create\",\"languages.edit\",\"languages.destroy\",\"languages.update\",\"language.translations.page\",\"admin.language.key.update\",\"countries.index\",\"countries.create\",\"countries.edit\",\"countries.destroy\",\"addon.index\",\"addon.create\",\"addon.edit\",\"addon.destroy\",\"system.update\",\"server.info\",\"system.info\",\"extension.library\",\"file.system.permission\"]', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    2, 'Staff', 'staff', '[\"admin.dashboard\",\"dashboard_statistic\",\"client.index\",\"client.create\",\"client.edit\",\"client.destroy\",\"client.log_in\",\"price_plans.index\",\"price_plans.create\",\"price_plans.edit\",\"price_plans.destroy\",\"staffs.create\",\"staffs.index\",\"staffs.edit\",\"roles.index\",\"delete\",\"staffs.change-role\",\"ai.writer\",\"ai.setting\",\"payment_methods.index\",\"payment_methods.edit\",\"subscription.index\",\"subscription.create\",\"subscription.edit\",\"subscription.destroy\",\"pusher.notification\",\"onesignal.notification\",\"tickets.index\",\"tickets.create\",\"tickets.edit\",\"ticket.reply\",\"ticket.reply.edit\",\"ticket.reply.delete\",\"departments.index\",\"departments.create\",\"departments.edit\",\"departments.destroy\",\"website.themes\",\"section.title\",\"hero.section\",\"ai.chat\",\"website.cta\",\"footer.content\",\"website_setting.seo\",\"website_setting.custom_js\",\"website_setting.custom_css\",\"website_setting.google_setup\",\"website_setting.fb_pixel\",\"partner_logo.index\",\"partner_logo.create\",\"partner_logo.edit\",\"partner_logo.destroy\",\"story_section.index\",\"story_section.create\",\"story_section.edit\",\"story_section.destroy\",\"unique_feature.index\",\"unique_feature.create\",\"unique_feature.edit\",\"unique_feature.destroy\",\"feature.index\",\"feature.create\",\"feature.edit\",\"feature.destroy\",\"testimonials.index\",\"testimonials.create\",\"testimonials.edit\",\"testimonials.destroy\",\"advantage.index\",\"advantage.create\",\"advantage.edit\",\"advantage.destroy\",\"faqs.index\",\"faqs.create\",\"faqs.edit\",\"faqs.destroy\",\"email.server_configuration\",\"email.server_configuration.update\",\"email.template\",\"email_template.update\",\"verified\",\"ban\",\"status\",\"delete\",\"general.setting\",\"preference\",\"admin.cache\",\"admin.panel-setting\",\"admin.firebase\",\"storage.setting\",\"chat.messenger\",\"miscellaneous.setting\",\"cron.setting\",\"currencies.index\",\"currencies.create\",\"currencies.edit\",\"currencies.destroy\",\"currencies.update\",\"currencies.default-currency\",\"set.currency.format\",\"custom-notification.index\",\"custom-notification.create\",\"custom-notification.edit\",\"custom-notification.destroy\"]', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    3, 'Client-staff', 'Client-staff', 
    '[\"manage_whatsapp\",\"manage_telegram\",\"manage_ai_writer\",\"manage_team\",\"manage_chat\",\"manage_campaigns\",\"manage_ticket\",\"manage_setting\",\"manage_widget\",\"manage_template\",\"manage_flow\",\"manage_sms_marketing\",\"manage_messenger\",\"manage_instagram\"]', 
    1, '2024-08-13 18:41:06', '2025-05-18 17:07:47'
  );
CREATE TABLE `segments` (
  `id` bigint UNSIGNED NOT NULL, 
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `status` tinyint(1) NOT NULL DEFAULT '1', 
  `client_id` bigint UNSIGNED NOT NULL, 
  `created_by` bigint UNSIGNED DEFAULT NULL, 
  `updated_by` bigint UNSIGNED DEFAULT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `settings` (
  `id` bigint UNSIGNED NOT NULL, 
  `lang` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'en', 
  `title` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `value` mediumtext COLLATE utf8mb4_unicode_ci, 
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '0 inactive, 1 active', 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
INSERT INTO `settings` (
  `id`, `lang`, `title`, `value`, `status`, 
  `created_at`, `updated_at`
) 
VALUES 
  (
    1, 'en', 'system_name', '\"SaleBot\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    2, 'en', 'company_name', '\"SpaGreen Creative\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    3, 'en', 'default_language', '\"en\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    4, 'en', 'default_currency', '\"USD\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    5, 'en', 'default_country', '\"19\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    6, 'en', 'phone_country_id', '\"19\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    7, 'en', 'themes', '\"1\"', 1, '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    8, 'en', 'header_font', '\"jost\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    9, 'en', 'header_font_size', '\"28\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    10, 'en', 'body_font', '\"poppins\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    11, 'en', 'body_font_size', '\"14\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    12, 'en', 'primary_color', '\"#354ABF\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    13, 'en', 'secondary_color', '\"#333333\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    14, 'en', 'link_color', '\"#354ABF\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    15, 'en', 'hover_color', '\"#333333\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    16, 'en', 'footer', '\"footer_one\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    17, 'en', 'newsletter_title', '\"Subscribe Now To Get Special Features!\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    18, 'en', 'show_newsletter', '\"1\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    19, 'en', 'currency_symbol_format', 
    '\"symbol_amount\"', 1, '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    20, 'en', 'decimal_separator', '\".\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    21, 'en', 'no_of_decimals', '\"2\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    22, 'en', 'live_api_currency', '\"0\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    23, 'en', 'useful_link_title', '\"Useful Links\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    24, 'en', 'resource_link_title', '\"Resources\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    25, 'en', 'quick_link_title', '\"Quick Links\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    26, 'en', 'show_copyright', '\"1\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    27, 'en', 'copyright_title', '\"Copyright @ 2024 All Rights Reserved to SpaGreen\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    28, 'en', 'show_useful_link', '\"1\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    29, 'en', 'show_quick_link', '\"1\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    30, 'en', 'hero_main_action_btn_url', 
    '\"#\"', 1, '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    31, 'en', 'secondary_btn_url', '\"#\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    32, 'en', 'version_code', '\"3.4.0\"', 
    1, '2024-08-13 18:41:06', '2025-05-18 17:07:47'
  ), 
  (
    33, 'en', 'current_version', '\"330\"', 
    1, '2024-08-13 18:41:06', '2025-05-18 17:07:47'
  ), 
  (
    34, 'en', 'paginate', '\"10\"', 1, '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    35, 'en', 'theme_color', '\"default\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    36, 'en', 'disable_email_confirmation', 
    '\"1\"', 1, '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    37, 'en', 'disable_otp_verification', 
    '\"1\"', 1, '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    38, 'en', 'header_menu', '\"a:3:{i:0;a:2:{s:5:\\\"label\\\";s:4:\\\"Home\\\";s:3:\\\"url\\\";s:1:\\\"\\/\\\";}i:1;a:2:{s:5:\\\"label\\\";s:5:\\\"Price\\\";s:3:\\\"url\\\";s:8:\\\"#pricing\\\";}i:2;a:2:{s:5:\\\"label\\\";s:8:\\\"Features\\\";s:3:\\\"url\\\";s:9:\\\"#features\\\";}}\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    39, 'en', 'email_address', '\"sales@spagreen.net\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    40, 'en', 'phone', '\"+8801400620055\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    41, 'en', 'mail_server', '\"smtp\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    42, 'en', 'smtp_server_address', '\"smtp.elasticemail.com\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    43, 'en', 'smtp_user_name', '', 1, '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    44, 'en', 'smtp_password', '', 1, '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    45, 'en', 'smtp_mail_port', '\"465\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    46, 'en', 'smtp_encryption_type', 
    '\"ssl\"', 1, '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    47, 'en', 'smtp_mail_from_name', '\"SaleBot\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    48, 'en', 'mail_from_address', '', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    49, 'en', 'mail_signature', '\"<p>Thanks</p><p>SaleBot</p>\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    50, 'en', 'is_offline_activated', 
    '\"1\"', 1, '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    51, 'en', 'offline_payment_instruction', 
    '\"<p>Please deposit to our bank account at:<\\/p><p>11111-1 CC 22222-2<\\/p>\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:42:47'
  ), 
  (
    52, 'en', 'stripe_key', '\"pk_test_2ttZXh7jmC7V9JKQENaq7SVH\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    53, 'en', 'stripe_secret', '\"sk_test_2qDzEY6o64liVUfurzLosjbM\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    54, 'en', 'is_stripe_activated', '\"0\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:42:28'
  ), 
  (
    55, 'en', 'payment_method', '\"offline\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:42:47'
  ), 
  (
    56, 'en', 'paypal_client_id', '\"ARVXzUnLw-7OmHzIVqqUe_otKVpgoYhv1lFv1SG3OZpUF6cUhDmS-DPawzUsSImQm8ezKo7W0cX0yCjc\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    57, 'en', 'paypal_client_secret', 
    '\"EA8fXJIkp6xHHG9iJmDbiKkuGvaicoDSqI4TIvwRmGy8zdRcKx--3vV3SGNWfySBI_W3a_kNnhCnddRQ\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    58, 'en', 'is_paypal_sandbox_mode_activated', 
    '\"1\"', 1, '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    59, 'en', 'is_paypal_activated', '\"0\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:42:26'
  ), 
  (
    60, 'en', 'paddle_api_key', '\"3dacf9f5b8f8285caab1a7e0a181fec1756af9db9de6c6625a \"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    61, 'en', 'paddle_client_token', '\"test_ee6ed044679e6efb75700af5ad5\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    62, 'en', 'is_paddle_sandbox_mode_activated', 
    '\"1\"', 1, '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    63, 'en', 'is_paddle_activated', '\"0\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:42:25'
  ), 
  (
    64, 'en', 'is_paypal_activated', '\"1\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    65, 'en', 'is_razorpay_activated', 
    '\"1\"', 1, '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    66, 'en', 'razorpay_key', '\"rzp_test_0TxiJynxZFTbwx\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    67, 'en', 'razorpay_secret', '\"3WTWGfrzVjwTcVMgzy8phSpJ\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    68, 'en', 'cron_key', '\"66bb7e92417c1\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    69, 'en', 'last_cron_run_at', '\"2024-08-13 21:41:06\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    70, 'en', 'api_documentation_url', 
    '\"#\"', 1, '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    71, 'en', 'show_default_menu_link', 
    '\"1\"', 1, '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    72, 'en', 'hero_title', '\"Enhance Your WhatsApp & Telegram Marketing\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    73, 'en', 'hero_description', '\"SaleBot, developed by SpaGreen Creative, is a WhatsApp and Telegram Marketing Software as a Service (SaaS) script available for purchase on the Codecanyon marketplace.Hero Description\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    74, 'en', 'hero_main_action_btn_enable', 
    '\"1\"', 1, '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    75, 'en', 'hero_main_action_btn_label', 
    '\"Try It Now\"', 1, '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    76, 'en', 'ai_title', '\"Test the AI Chat System\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    77, 'en', 'ai_description', '\"Scan the QR code or click on the button and it will open your whatsapp or telegram. Then start a chat with the bot.\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    78, 'en', 'ai_main_action_btn_label', 
    '\"Get Started Now\"', 1, '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    79, 'en', 'ai_main_action_btn_url', 
    '\"#\"', 1, '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    80, 'en', 'contact_email', '\"sales@spagreen.net\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    81, 'en', 'contact_phone', '\"+8801400620055\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    82, 'en', 'high_lighted_text', '\"Empower your business with SaleBot, Contact with us\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    83, 'en', 'cta_title', '\"Say hello to Whatsapp and Telegram Marketing\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    84, 'en', 'cta_main_action_btn_label', 
    '\"Get Started Now\"', 1, '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    85, 'en', 'cta_main_action_btn_url', 
    '\"#\"', 1, '2024-08-13 18:41:06', 
    '2024-08-13 18:41:06'
  ), 
  (
    86, 'en', 'cta_enable', '\"1\"', 1, 
    '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    87, 'en', 'footer_useful_link_menu', 
    '\"a:5:{i:0;a:3:{s:5:\\\"label\\\";s:10:\\\"Price Plan\\\";s:3:\\\"url\\\";s:8:\\\"#pricing\\\";s:9:\\\"mega_menu\\\";N;}i:1;a:3:{s:5:\\\"label\\\";s:4:\\\"FAQs\\\";s:3:\\\"url\\\";s:4:\\\"#faq\\\";s:9:\\\"mega_menu\\\";N;}i:2;a:3:{s:5:\\\"label\\\";s:8:\\\"Features\\\";s:3:\\\"url\\\";s:9:\\\"#features\\\";s:9:\\\"mega_menu\\\";N;}i:3;a:3:{s:5:\\\"label\\\";s:5:\\\"Store\\\";s:3:\\\"url\\\";s:8:\\\"#stories\\\";s:9:\\\"mega_menu\\\";N;}i:4;a:3:{s:5:\\\"label\\\";s:12:\\\"Testimonials\\\";s:3:\\\"url\\\";s:13:\\\"#testimonials\\\";s:9:\\\"mega_menu\\\";N;}}\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    88, 'en', 'footer_quick_link_menu', 
    '\"a:4:{i:0;a:3:{s:5:\\\"label\\\";s:14:\\\"Privacy Policy\\\";s:3:\\\"url\\\";s:1:\\\"#\\\";s:9:\\\"mega_menu\\\";N;}i:1;a:3:{s:5:\\\"label\\\";s:18:\\\"Terms & Conditions\\\";s:3:\\\"url\\\";s:1:\\\"#\\\";s:9:\\\"mega_menu\\\";N;}i:2;a:3:{s:5:\\\"label\\\";s:9:\\\"Community\\\";s:3:\\\"url\\\";s:1:\\\"#\\\";s:9:\\\"mega_menu\\\";N;}i:3;a:3:{s:5:\\\"label\\\";s:7:\\\"Contact\\\";s:3:\\\"url\\\";s:1:\\\"#\\\";s:9:\\\"mega_menu\\\";N;}}\"', 
    1, '2024-08-13 18:41:06', '2024-08-13 18:41:06'
  ), 
  (
    89, 'en', 'activation_code', '\"spagreen6670900761d48\"', 
    1, '2024-08-13 18:41:10', '2024-08-13 18:41:10'
  ), 
  (
    90, 'en', 'client_section_title', 
    '\"Trusted by the fastest growing brands in rapidly developing countries\"', 
    1, '2024-03-16 08:16:13', '2024-03-16 08:16:13'
  ), 
  (
    91, 'en', 'story_section_title', '\"Our Success Story\"', 
    1, '2024-03-16 08:16:13', '2024-03-16 08:16:13'
  ), 
  (
    92, 'en', 'unique_feature_section_title', 
    '\"Our Unique Features\"', 1, '2024-03-16 08:16:13', 
    '2024-03-16 08:16:13'
  ), 
  (
    93, 'en', 'feature_section_title', 
    '\"Say hello to Whatsapp & Telegram marketing\"', 
    1, '2024-03-16 08:16:13', '2024-03-16 08:16:13'
  ), 
  (
    94, 'en', 'testimonial_section_title', 
    '\"Testimonial Section Title\"', 
    1, '2024-03-16 08:16:13', '2024-03-16 08:16:13'
  ), 
  (
    95, 'en', 'pricing_section_title', 
    '\"Simple Pricing For Everyone\"', 
    1, '2024-03-16 08:16:13', '2024-03-16 08:16:13'
  ), 
  (
    96, 'en', 'advantage_section_title', 
    '\"Choose the SaleBot advantage\"', 
    1, '2024-03-16 08:16:13', '2024-03-16 08:16:13'
  ), 
  (
    97, 'en', 'faq_section_title', '\"Frequently Asked Questions\"', 
    1, '2024-03-16 08:16:13', '2024-03-16 08:16:13'
  ), 
  (
    98, 'en', 'story_section_subtitle', 
    '\"Story Section Subtitle\"', 1, 
    '2024-03-16 08:16:13', '2024-03-16 08:16:13'
  ), 
  (
    99, 'en', 'testimonial_section_subtitle', 
    '\"Testimonial Section Subtitle\"', 
    1, '2024-03-16 08:16:13', '2024-03-16 08:16:13'
  ), 
  (
    100, 'en', 'pricing_section_subtitle', 
    '\"Affordable pricing with zero setup fees\"', 
    1, '2024-03-16 08:16:13', '2024-03-16 08:16:13'
  ), 
  (
    101, 'en', 'advantage_section_subtitle', 
    '\"Use SaleBot to engage your prospects through the Whatsapp business API\"', 
    1, '2024-03-16 08:16:13', '2024-03-16 08:16:13'
  ), 
  (
    102, 'en', 'faq_section_subtitle', 
    '\"Still need help? Reach out to our dedicated support team anytime.\"', 
    1, '2024-03-16 08:16:13', '2024-03-16 08:16:13'
  ), 
  (
    103, 'en', 'contact_email', '\"sales@spagreen.net\"', 
    1, '2024-03-16 08:42:16', '2024-03-16 08:42:16'
  ), 
  (
    104, 'en', 'contact_phone', '\"+8801400620055\"', 
    1, '2024-03-16 08:42:16', '2024-03-16 08:42:16'
  ), 
  (
    105, 'en', 'high_lighted_text', '\"Empower you sale with SaleBot\"', 
    1, '2024-03-16 08:42:16', '2024-03-16 08:42:16'
  ), 
  (
    106, 'en', 'lang', '\"\"', 1, '2024-03-16 08:42:56', 
    '2024-03-16 08:42:56'
  ), 
  (
    107, 'en', 'footer_useful_link_menu', 
    '\"a:2:{i:0;a:3:{s:5:\\\"label\\\";s:14:\\\"Privacy Policy\\\";s:3:\\\"url\\\";s:1:\\\"#\\\";s:9:\\\"mega_menu\\\";N;}i:1;a:3:{s:5:\\\"label\\\";s:18:\\\"Terms & Conditions\\\";s:3:\\\"url\\\";s:1:\\\"#\\\";s:9:\\\"mega_menu\\\";N;}}\"', 
    1, '2024-03-16 08:42:56', '2024-03-16 08:42:56'
  ), 
  (
    108, 'en', 'footer_quick_link_menu', 
    '\"a:3:{i:0;a:3:{s:5:\\\"label\\\";s:11:\\\"Contacts Us\\\";s:3:\\\"url\\\";s:1:\\\"#\\\";s:9:\\\"mega_menu\\\";N;}i:1;a:3:{s:5:\\\"label\\\";s:8:\\\"Features\\\";s:3:\\\"url\\\";s:1:\\\"#\\\";s:9:\\\"mega_menu\\\";N;}i:2;a:3:{s:5:\\\"label\\\";s:7:\\\"Pricing\\\";s:3:\\\"url\\\";s:1:\\\"#\\\";s:9:\\\"mega_menu\\\";N;}}\"', 
    1, '2024-03-16 08:43:52', '2024-03-16 08:43:52'
  ), 
  (
    109, 'en', 'show_payment_method_banner', 
    '\"1\"', 1, '2024-03-16 08:43:59', 
    '2024-03-16 08:43:59'
  ), 
  (
    110, 'en', 'is_modal', '\"0\"', 1, '2024-03-16 08:45:27', 
    '2024-03-16 08:45:27'
  ), 
  (
    111, 'en', 'cta_title', '\"Say hello to Whatsapp & Telegram Marketing\"', 
    1, '2024-03-16 08:45:27', '2024-03-16 08:45:27'
  ), 
  (
    112, 'en', 'cta_main_action_btn_label', 
    '\"Get Started Now\"', 1, '2024-03-16 08:45:27', 
    '2024-03-16 08:45:27'
  ), 
  (
    113, 'en', 'cta_main_action_btn_url', 
    '\"#\"', 1, '2024-03-16 08:45:27', 
    '2024-03-16 08:45:27'
  ), 
  (
    114, 'en', 'cta_enable', '\"1\"', 1, 
    '2024-03-16 08:45:27', '2024-03-16 08:45:27'
  ), 
  (
    115, 'en', 'webhook_verify_token', 
    '\"1WZKgqfr20241027234253\"', 1, 
    '2024-10-27 21:42:53', '2024-10-27 21:42:53'
  ), 
  (
    116, 'en', 'webhook_verifed_status', 
    '0', 1, '2024-10-27 21:42:53', '2024-10-27 21:42:53'
  );
CREATE TABLE `stripe_sessions` (
  `id` bigint UNSIGNED NOT NULL, 
  `plan_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `stripe_session_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `client_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `subscriptions` (
  `id` bigint UNSIGNED NOT NULL, 
  `client_id` bigint UNSIGNED DEFAULT NULL, 
  `plan_id` bigint UNSIGNED DEFAULT NULL, 
  `is_recurring` tinyint(1) NOT NULL DEFAULT '1', 
  `conversation_remaining` int DEFAULT '0', 
  `campaign_remaining` int DEFAULT '0', 
  `status` tinyint(1) NOT NULL DEFAULT '0' COMMENT '0:pending,1:active,2:rejected,3:inactive', 
  `purchase_date` datetime DEFAULT NULL, 
  `expire_date` date DEFAULT NULL, 
  `canceled_at` datetime DEFAULT NULL, 
  `price` double NOT NULL DEFAULT '0', 
  `package_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `contact_limit` int NOT NULL DEFAULT '0', 
  `campaign_limit` int NOT NULL DEFAULT '0', 
  `conversation_limit` int NOT NULL DEFAULT '0', 
  `team_limit` int NOT NULL DEFAULT '0', 
  `max_chatwidget` int NOT NULL DEFAULT '0', 
  `max_flow_builder` int NOT NULL DEFAULT '0', 
  `max_bot_reply` int NOT NULL DEFAULT '0', 
  `ai_credit` bigint UNSIGNED NOT NULL DEFAULT '0', 
  `telegram_access` tinyint(1) NOT NULL DEFAULT '0', 
  `messenger_access` tinyint(1) NOT NULL DEFAULT '0' COMMENT '1=yes, 0=no', 
  `instagram_access` tinyint(1) NOT NULL DEFAULT '0' COMMENT '1=yes, 0=no', 
  `trx_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `payment_method` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `payment_details` text COLLATE utf8mb4_unicode_ci NOT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL, 
  `billing_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `billing_email` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `billing_address` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `billing_city` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `billing_state` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `billing_zip_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `billing_country` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `billing_phone` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `subscription_transaction_logs` (
  `id` bigint UNSIGNED NOT NULL, `description` longtext COLLATE utf8mb4_unicode_ci, 
  `client_id` bigint UNSIGNED DEFAULT NULL, 
  `created_by` bigint UNSIGNED DEFAULT NULL, 
  `updated_by` bigint UNSIGNED DEFAULT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `templates` (
  `id` bigint UNSIGNED NOT NULL, 
  `template_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `header_media` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `components` text COLLATE utf8mb4_unicode_ci NOT NULL, 
  `category` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `language` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `client_id` bigint UNSIGNED DEFAULT NULL, 
  `type` enum(
    'whatsapp', 'telegram', 'messenger'
  ) COLLATE utf8mb4_unicode_ci DEFAULT 'whatsapp', 
  `created_by` bigint UNSIGNED DEFAULT NULL, 
  `updated_by` bigint UNSIGNED DEFAULT NULL, 
  `status` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'APPROVED', 
  `deleted_at` timestamp NULL DEFAULT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL, 
  `errors` text COLLATE utf8mb4_unicode_ci, 
  `client_setting_id` bigint UNSIGNED DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `testimonial_languages` (
  `id` bigint UNSIGNED NOT NULL, 
  `testimonial_id` bigint UNSIGNED NOT NULL, 
  `lang` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `designation` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `description` text COLLATE utf8mb4_unicode_ci, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `tickets` (
  `id` bigint UNSIGNED NOT NULL, 
  `client` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `client_staff` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `subject` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `department_id` bigint UNSIGNED NOT NULL, 
  `priority` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `status` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `ticket_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `viewed` tinyint(1) NOT NULL DEFAULT '0', 
  `client_viewed` tinyint(1) NOT NULL DEFAULT '0', 
  `images` text COLLATE utf8mb4_unicode_ci, 
  `body` text COLLATE utf8mb4_unicode_ci, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `ticket_replies` (
  `id` bigint UNSIGNED NOT NULL, 
  `ticket_id` bigint UNSIGNED NOT NULL, 
  `user_id` bigint UNSIGNED NOT NULL, 
  `type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `images` text COLLATE utf8mb4_unicode_ci, 
  `viewed` tinyint(1) NOT NULL DEFAULT '1', 
  `reply` text COLLATE utf8mb4_unicode_ci, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `timezones` (
  `id` bigint UNSIGNED NOT NULL, 
  `country_code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `timezone` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `gmt_offset` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `dst_offset` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `raw_offset` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
INSERT INTO `timezones` (
  `id`, `country_code`, `timezone`, 
  `gmt_offset`, `dst_offset`, `raw_offset`, 
  `created_at`, `updated_at`
) 
VALUES 
  (
    1, 'AD', 'Europe/Andorra', '1.00', 
    '2.00', '1.00', NULL, NULL
  ), 
  (
    2, 'AE', 'Asia/Dubai', '4.00', '4.00', 
    '4.00', NULL, NULL
  ), 
  (
    3, 'AF', 'Asia/Kabul', '4.50', '4.50', 
    '4.50', NULL, NULL
  ), 
  (
    4, 'AG', 'America/Antigua', '-4.00', 
    '-4.00', '-4.00', NULL, NULL
  ), 
  (
    5, 'AI', 'America/Anguilla', '-4.00', 
    '-4.00', '-4.00', NULL, NULL
  ), 
  (
    6, 'AL', 'Europe/Tirane', '1.00', '2.00', 
    '1.00', NULL, NULL
  ), 
  (
    7, 'AM', 'Asia/Yerevan', '4.00', '4.00', 
    '4.00', NULL, NULL
  ), 
  (
    8, 'AO', 'Africa/Luanda', '1.00', '1.00', 
    '1.00', NULL, NULL
  ), 
  (
    9, 'AQ', 'Antarctica/Casey', '8.00', 
    '8.00', '8.00', NULL, NULL
  ), 
  (
    10, 'AQ', 'Antarctica/Davis', '7.00', 
    '7.00', '7.00', NULL, NULL
  ), 
  (
    11, 'AQ', 'Antarctica/DumontDUrville', 
    '10.00', '10.00', '10.00', NULL, NULL
  ), 
  (
    12, 'AQ', 'Antarctica/Mawson', '5.00', 
    '5.00', '5.00', NULL, NULL
  ), 
  (
    13, 'AQ', 'Antarctica/McMurdo', '13.00', 
    '12.00', '12.00', NULL, NULL
  ), 
  (
    14, 'AQ', 'Antarctica/Palmer', '-3.00', 
    '-4.00', '-4.00', NULL, NULL
  ), 
  (
    15, 'AQ', 'Antarctica/Rothera', '-3.00', 
    '-3.00', '-3.00', NULL, NULL
  ), 
  (
    16, 'AQ', 'Antarctica/South_Pole', 
    '13.00', '12.00', '12.00', NULL, NULL
  ), 
  (
    17, 'AQ', 'Antarctica/Syowa', '3.00', 
    '3.00', '3.00', NULL, NULL
  ), 
  (
    18, 'AQ', 'Antarctica/Vostok', '6.00', 
    '6.00', '6.00', NULL, NULL
  ), 
  (
    19, 'AR', 'America/Argentina/Buenos_Aires', 
    '-3.00', '-3.00', '-3.00', NULL, NULL
  ), 
  (
    20, 'AR', 'America/Argentina/Catamarca', 
    '-3.00', '-3.00', '-3.00', NULL, NULL
  ), 
  (
    21, 'AR', 'America/Argentina/Cordoba', 
    '-3.00', '-3.00', '-3.00', NULL, NULL
  ), 
  (
    22, 'AR', 'America/Argentina/Jujuy', 
    '-3.00', '-3.00', '-3.00', NULL, NULL
  ), 
  (
    23, 'AR', 'America/Argentina/La_Rioja', 
    '-3.00', '-3.00', '-3.00', NULL, NULL
  ), 
  (
    24, 'AR', 'America/Argentina/Mendoza', 
    '-3.00', '-3.00', '-3.00', NULL, NULL
  ), 
  (
    25, 'AR', 'America/Argentina/Rio_Gallegos', 
    '-3.00', '-3.00', '-3.00', NULL, NULL
  ), 
  (
    26, 'AR', 'America/Argentina/Salta', 
    '-3.00', '-3.00', '-3.00', NULL, NULL
  ), 
  (
    27, 'AR', 'America/Argentina/San_Juan', 
    '-3.00', '-3.00', '-3.00', NULL, NULL
  ), 
  (
    28, 'AR', 'America/Argentina/San_Luis', 
    '-3.00', '-3.00', '-3.00', NULL, NULL
  ), 
  (
    29, 'AR', 'America/Argentina/Tucuman', 
    '-3.00', '-3.00', '-3.00', NULL, NULL
  ), 
  (
    30, 'AR', 'America/Argentina/Ushuaia', 
    '-3.00', '-3.00', '-3.00', NULL, NULL
  ), 
  (
    31, 'AS', 'Pacific/Pago_Pago', '-11.00', 
    '-11.00', '-11.00', NULL, NULL
  ), 
  (
    32, 'AT', 'Europe/Vienna', '1.00', 
    '2.00', '1.00', NULL, NULL
  ), 
  (
    33, 'AU', 'Antarctica/Macquarie', 
    '11.00', '11.00', '11.00', NULL, NULL
  ), 
  (
    34, 'AU', 'Australia/Adelaide', '10.50', 
    '9.50', '9.50', NULL, NULL
  ), 
  (
    35, 'AU', 'Australia/Brisbane', '10.00', 
    '10.00', '10.00', NULL, NULL
  ), 
  (
    36, 'AU', 'Australia/Broken_Hill', 
    '10.50', '9.50', '9.50', NULL, NULL
  ), 
  (
    37, 'AU', 'Australia/Currie', '11.00', 
    '10.00', '10.00', NULL, NULL
  ), 
  (
    38, 'AU', 'Australia/Darwin', '9.50', 
    '9.50', '9.50', NULL, NULL
  ), 
  (
    39, 'AU', 'Australia/Eucla', '8.75', 
    '8.75', '8.75', NULL, NULL
  ), 
  (
    40, 'AU', 'Australia/Hobart', '11.00', 
    '10.00', '10.00', NULL, NULL
  ), 
  (
    41, 'AU', 'Australia/Lindeman', '10.00', 
    '10.00', '10.00', NULL, NULL
  ), 
  (
    42, 'AU', 'Australia/Lord_Howe', '11.00', 
    '10.50', '10.50', NULL, NULL
  ), 
  (
    43, 'AU', 'Australia/Melbourne', '11.00', 
    '10.00', '10.00', NULL, NULL
  ), 
  (
    44, 'AU', 'Australia/Perth', '8.00', 
    '8.00', '8.00', NULL, NULL
  ), 
  (
    45, 'AU', 'Australia/Sydney', '11.00', 
    '10.00', '10.00', NULL, NULL
  ), 
  (
    46, 'AW', 'America/Aruba', '-4.00', 
    '-4.00', '-4.00', NULL, NULL
  ), 
  (
    47, 'AX', 'Europe/Mariehamn', '2.00', 
    '3.00', '2.00', NULL, NULL
  ), 
  (
    48, 'AZ', 'Asia/Baku', '4.00', '5.00', 
    '4.00', NULL, NULL
  ), 
  (
    49, 'BA', 'Europe/Sarajevo', '1.00', 
    '2.00', '1.00', NULL, NULL
  ), 
  (
    50, 'BB', 'America/Barbados', '-4.00', 
    '-4.00', '-4.00', NULL, NULL
  ), 
  (
    51, 'BD', 'Asia/Dhaka', '6.00', '6.00', 
    '6.00', NULL, NULL
  ), 
  (
    52, 'BE', 'Europe/Brussels', '1.00', 
    '2.00', '1.00', NULL, NULL
  ), 
  (
    53, 'BF', 'Africa/Ouagadougou', '0.00', 
    '0.00', '0.00', NULL, NULL
  ), 
  (
    54, 'BG', 'Europe/Sofia', '2.00', '3.00', 
    '2.00', NULL, NULL
  ), 
  (
    55, 'BH', 'Asia/Bahrain', '3.00', '3.00', 
    '3.00', NULL, NULL
  ), 
  (
    56, 'BI', 'Africa/Bujumbura', '2.00', 
    '2.00', '2.00', NULL, NULL
  ), 
  (
    57, 'BJ', 'Africa/Porto-Novo', '1.00', 
    '1.00', '1.00', NULL, NULL
  ), 
  (
    58, 'BL', 'America/St_Barthelemy', 
    '-4.00', '-4.00', '-4.00', NULL, NULL
  ), 
  (
    59, 'BM', 'Atlantic/Bermuda', '-4.00', 
    '-3.00', '-4.00', NULL, NULL
  ), 
  (
    60, 'BN', 'Asia/Brunei', '8.00', '8.00', 
    '8.00', NULL, NULL
  ), 
  (
    61, 'BO', 'America/La_Paz', '-4.00', 
    '-4.00', '-4.00', NULL, NULL
  ), 
  (
    62, 'BQ', 'America/Kralendijk', '-4.00', 
    '-4.00', '-4.00', NULL, NULL
  ), 
  (
    63, 'BR', 'America/Araguaina', '-3.00', 
    '-3.00', '-3.00', NULL, NULL
  ), 
  (
    64, 'BR', 'America/Bahia', '-3.00', 
    '-3.00', '-3.00', NULL, NULL
  ), 
  (
    65, 'BR', 'America/Belem', '-3.00', 
    '-3.00', '-3.00', NULL, NULL
  ), 
  (
    66, 'BR', 'America/Boa_Vista', '-4.00', 
    '-4.00', '-4.00', NULL, NULL
  ), 
  (
    67, 'BR', 'America/Campo_Grande', 
    '-3.00', '-4.00', '-4.00', NULL, NULL
  ), 
  (
    68, 'BR', 'America/Cuiaba', '-3.00', 
    '-4.00', '-4.00', NULL, NULL
  ), 
  (
    69, 'BR', 'America/Eirunepe', '-5.00', 
    '-5.00', '-5.00', NULL, NULL
  ), 
  (
    70, 'BR', 'America/Fortaleza', '-3.00', 
    '-3.00', '-3.00', NULL, NULL
  ), 
  (
    71, 'BR', 'America/Maceio', '-3.00', 
    '-3.00', '-3.00', NULL, NULL
  ), 
  (
    72, 'BR', 'America/Manaus', '-4.00', 
    '-4.00', '-4.00', NULL, NULL
  ), 
  (
    73, 'BR', 'America/Noronha', '-2.00', 
    '-2.00', '-2.00', NULL, NULL
  ), 
  (
    74, 'BR', 'America/Porto_Velho', '-4.00', 
    '-4.00', '-4.00', NULL, NULL
  ), 
  (
    75, 'BR', 'America/Recife', '-3.00', 
    '-3.00', '-3.00', NULL, NULL
  ), 
  (
    76, 'BR', 'America/Rio_Branco', '-5.00', 
    '-5.00', '-5.00', NULL, NULL
  ), 
  (
    77, 'BR', 'America/Santarem', '-3.00', 
    '-3.00', '-3.00', NULL, NULL
  ), 
  (
    78, 'BR', 'America/Sao_Paulo', '-2.00', 
    '-3.00', '-3.00', NULL, NULL
  ), 
  (
    79, 'BS', 'America/Nassau', '-5.00', 
    '-4.00', '-5.00', NULL, NULL
  ), 
  (
    80, 'BT', 'Asia/Thimphu', '6.00', '6.00', 
    '6.00', NULL, NULL
  ), 
  (
    81, 'BW', 'Africa/Gaborone', '2.00', 
    '2.00', '2.00', NULL, NULL
  ), 
  (
    82, 'BY', 'Europe/Minsk', '3.00', '3.00', 
    '3.00', NULL, NULL
  ), 
  (
    83, 'BZ', 'America/Belize', '-6.00', 
    '-6.00', '-6.00', NULL, NULL
  ), 
  (
    84, 'CA', 'America/Atikokan', '-5.00', 
    '-5.00', '-5.00', NULL, NULL
  ), 
  (
    85, 'CA', 'America/Blanc-Sablon', 
    '-4.00', '-4.00', '-4.00', NULL, NULL
  ), 
  (
    86, 'CA', 'America/Cambridge_Bay', 
    '-7.00', '-6.00', '-7.00', NULL, NULL
  ), 
  (
    87, 'CA', 'America/Creston', '-7.00', 
    '-7.00', '-7.00', NULL, NULL
  ), 
  (
    88, 'CA', 'America/Dawson', '-8.00', 
    '-7.00', '-8.00', NULL, NULL
  ), 
  (
    89, 'CA', 'America/Dawson_Creek', 
    '-7.00', '-7.00', '-7.00', NULL, NULL
  ), 
  (
    90, 'CA', 'America/Edmonton', '-7.00', 
    '-6.00', '-7.00', NULL, NULL
  ), 
  (
    91, 'CA', 'America/Glace_Bay', '-4.00', 
    '-3.00', '-4.00', NULL, NULL
  ), 
  (
    92, 'CA', 'America/Goose_Bay', '-4.00', 
    '-3.00', '-4.00', NULL, NULL
  ), 
  (
    93, 'CA', 'America/Halifax', '-4.00', 
    '-3.00', '-4.00', NULL, NULL
  ), 
  (
    94, 'CA', 'America/Inuvik', '-7.00', 
    '-6.00', '-7.00', NULL, NULL
  ), 
  (
    95, 'CA', 'America/Iqaluit', '-5.00', 
    '-4.00', '-5.00', NULL, NULL
  ), 
  (
    96, 'CA', 'America/Moncton', '-4.00', 
    '-3.00', '-4.00', NULL, NULL
  ), 
  (
    97, 'CA', 'America/Montreal', '-5.00', 
    '-4.00', '-5.00', NULL, NULL
  ), 
  (
    98, 'CA', 'America/Nipigon', '-5.00', 
    '-4.00', '-5.00', NULL, NULL
  ), 
  (
    99, 'CA', 'America/Pangnirtung', '-5.00', 
    '-4.00', '-5.00', NULL, NULL
  ), 
  (
    100, 'CA', 'America/Rainy_River', 
    '-6.00', '-5.00', '-6.00', NULL, NULL
  ), 
  (
    101, 'CA', 'America/Rankin_Inlet', 
    '-6.00', '-5.00', '-6.00', NULL, NULL
  ), 
  (
    102, 'CA', 'America/Regina', '-6.00', 
    '-6.00', '-6.00', NULL, NULL
  ), 
  (
    103, 'CA', 'America/Resolute', '-6.00', 
    '-5.00', '-6.00', NULL, NULL
  ), 
  (
    104, 'CA', 'America/St_Johns', '-3.50', 
    '-2.50', '-3.50', NULL, NULL
  ), 
  (
    105, 'CA', 'America/Swift_Current', 
    '-6.00', '-6.00', '-6.00', NULL, NULL
  ), 
  (
    106, 'CA', 'America/Thunder_Bay', 
    '-5.00', '-4.00', '-5.00', NULL, NULL
  ), 
  (
    107, 'CA', 'America/Toronto', '-5.00', 
    '-4.00', '-5.00', NULL, NULL
  ), 
  (
    108, 'CA', 'America/Vancouver', '-8.00', 
    '-7.00', '-8.00', NULL, NULL
  ), 
  (
    109, 'CA', 'America/Whitehorse', '-8.00', 
    '-7.00', '-8.00', NULL, NULL
  ), 
  (
    110, 'CA', 'America/Winnipeg', '-6.00', 
    '-5.00', '-6.00', NULL, NULL
  ), 
  (
    111, 'CA', 'America/Yellowknife', 
    '-7.00', '-6.00', '-7.00', NULL, NULL
  ), 
  (
    112, 'CC', 'Indian/Cocos', '6.50', 
    '6.50', '6.50', NULL, NULL
  ), 
  (
    113, 'CD', 'Africa/Kinshasa', '1.00', 
    '1.00', '1.00', NULL, NULL
  ), 
  (
    114, 'CD', 'Africa/Lubumbashi', '2.00', 
    '2.00', '2.00', NULL, NULL
  ), 
  (
    115, 'CF', 'Africa/Bangui', '1.00', 
    '1.00', '1.00', NULL, NULL
  ), 
  (
    116, 'CG', 'Africa/Brazzaville', '1.00', 
    '1.00', '1.00', NULL, NULL
  ), 
  (
    117, 'CH', 'Europe/Zurich', '1.00', 
    '2.00', '1.00', NULL, NULL
  ), 
  (
    118, 'CI', 'Africa/Abidjan', '0.00', 
    '0.00', '0.00', NULL, NULL
  ), 
  (
    119, 'CK', 'Pacific/Rarotonga', '-10.00', 
    '-10.00', '-10.00', NULL, NULL
  ), 
  (
    120, 'CL', 'America/Santiago', '-3.00', 
    '-4.00', '-4.00', NULL, NULL
  ), 
  (
    121, 'CL', 'Pacific/Easter', '-5.00', 
    '-6.00', '-6.00', NULL, NULL
  ), 
  (
    122, 'CM', 'Africa/Douala', '1.00', 
    '1.00', '1.00', NULL, NULL
  ), 
  (
    123, 'CN', 'Asia/Chongqing', '8.00', 
    '8.00', '8.00', NULL, NULL
  ), 
  (
    124, 'CN', 'Asia/Harbin', '8.00', '8.00', 
    '8.00', NULL, NULL
  ), 
  (
    125, 'CN', 'Asia/Kashgar', '8.00', 
    '8.00', '8.00', NULL, NULL
  ), 
  (
    126, 'CN', 'Asia/Shanghai', '8.00', 
    '8.00', '8.00', NULL, NULL
  ), 
  (
    127, 'CN', 'Asia/Urumqi', '8.00', '8.00', 
    '8.00', NULL, NULL
  ), 
  (
    128, 'CO', 'America/Bogota', '-5.00', 
    '-5.00', '-5.00', NULL, NULL
  ), 
  (
    129, 'CR', 'America/Costa_Rica', '-6.00', 
    '-6.00', '-6.00', NULL, NULL
  ), 
  (
    130, 'CU', 'America/Havana', '-5.00', 
    '-4.00', '-5.00', NULL, NULL
  ), 
  (
    131, 'CV', 'Atlantic/Cape_Verde', 
    '-1.00', '-1.00', '-1.00', NULL, NULL
  ), 
  (
    132, 'CW', 'America/Curacao', '-4.00', 
    '-4.00', '-4.00', NULL, NULL
  ), 
  (
    133, 'CX', 'Indian/Christmas', '7.00', 
    '7.00', '7.00', NULL, NULL
  ), 
  (
    134, 'CY', 'Asia/Nicosia', '2.00', 
    '3.00', '2.00', NULL, NULL
  ), 
  (
    135, 'CZ', 'Europe/Prague', '1.00', 
    '2.00', '1.00', NULL, NULL
  ), 
  (
    136, 'DE', 'Europe/Berlin', '1.00', 
    '2.00', '1.00', NULL, NULL
  ), 
  (
    137, 'DE', 'Europe/Busingen', '1.00', 
    '2.00', '1.00', NULL, NULL
  ), 
  (
    138, 'DJ', 'Africa/Djibouti', '3.00', 
    '3.00', '3.00', NULL, NULL
  ), 
  (
    139, 'DK', 'Europe/Copenhagen', '1.00', 
    '2.00', '1.00', NULL, NULL
  ), 
  (
    140, 'DM', 'America/Dominica', '-4.00', 
    '-4.00', '-4.00', NULL, NULL
  ), 
  (
    141, 'DO', 'America/Santo_Domingo', 
    '-4.00', '-4.00', '-4.00', NULL, NULL
  ), 
  (
    142, 'DZ', 'Africa/Algiers', '1.00', 
    '1.00', '1.00', NULL, NULL
  ), 
  (
    143, 'EC', 'America/Guayaquil', '-5.00', 
    '-5.00', '-5.00', NULL, NULL
  ), 
  (
    144, 'EC', 'Pacific/Galapagos', '-6.00', 
    '-6.00', '-6.00', NULL, NULL
  ), 
  (
    145, 'EE', 'Europe/Tallinn', '2.00', 
    '3.00', '2.00', NULL, NULL
  ), 
  (
    146, 'EG', 'Africa/Cairo', '2.00', 
    '2.00', '2.00', NULL, NULL
  ), 
  (
    147, 'EH', 'Africa/El_Aaiun', '0.00', 
    '0.00', '0.00', NULL, NULL
  ), 
  (
    148, 'ER', 'Africa/Asmara', '3.00', 
    '3.00', '3.00', NULL, NULL
  ), 
  (
    149, 'ES', 'Africa/Ceuta', '1.00', 
    '2.00', '1.00', NULL, NULL
  ), 
  (
    150, 'ES', 'Atlantic/Canary', '0.00', 
    '1.00', '0.00', NULL, NULL
  ), 
  (
    151, 'ES', 'Europe/Madrid', '1.00', 
    '2.00', '1.00', NULL, NULL
  ), 
  (
    152, 'ET', 'Africa/Addis_Ababa', '3.00', 
    '3.00', '3.00', NULL, NULL
  ), 
  (
    153, 'FI', 'Europe/Helsinki', '2.00', 
    '3.00', '2.00', NULL, NULL
  ), 
  (
    154, 'FJ', 'Pacific/Fiji', '13.00', 
    '12.00', '12.00', NULL, NULL
  ), 
  (
    155, 'FK', 'Atlantic/Stanley', '-3.00', 
    '-3.00', '-3.00', NULL, NULL
  ), 
  (
    156, 'FM', 'Pacific/Chuuk', '10.00', 
    '10.00', '10.00', NULL, NULL
  ), 
  (
    157, 'FM', 'Pacific/Kosrae', '11.00', 
    '11.00', '11.00', NULL, NULL
  ), 
  (
    158, 'FM', 'Pacific/Pohnpei', '11.00', 
    '11.00', '11.00', NULL, NULL
  ), 
  (
    159, 'FO', 'Atlantic/Faroe', '0.00', 
    '1.00', '0.00', NULL, NULL
  ), 
  (
    160, 'FR', 'Europe/Paris', '1.00', 
    '2.00', '1.00', NULL, NULL
  ), 
  (
    161, 'GA', 'Africa/Libreville', '1.00', 
    '1.00', '1.00', NULL, NULL
  ), 
  (
    162, 'GB', 'Europe/London', '0.00', 
    '1.00', '0.00', NULL, NULL
  ), 
  (
    163, 'GD', 'America/Grenada', '-4.00', 
    '-4.00', '-4.00', NULL, NULL
  ), 
  (
    164, 'GE', 'Asia/Tbilisi', '4.00', 
    '4.00', '4.00', NULL, NULL
  ), 
  (
    165, 'GF', 'America/Cayenne', '-3.00', 
    '-3.00', '-3.00', NULL, NULL
  ), 
  (
    166, 'GG', 'Europe/Guernsey', '0.00', 
    '1.00', '0.00', NULL, NULL
  ), 
  (
    167, 'GH', 'Africa/Accra', '0.00', 
    '0.00', '0.00', NULL, NULL
  ), 
  (
    168, 'GI', 'Europe/Gibraltar', '1.00', 
    '2.00', '1.00', NULL, NULL
  ), 
  (
    169, 'GL', 'America/Danmarkshavn', 
    '0.00', '0.00', '0.00', NULL, NULL
  ), 
  (
    170, 'GL', 'America/Godthab', '-3.00', 
    '-2.00', '-3.00', NULL, NULL
  ), 
  (
    171, 'GL', 'America/Scoresbysund', 
    '-1.00', '0.00', '-1.00', NULL, NULL
  ), 
  (
    172, 'GL', 'America/Thule', '-4.00', 
    '-3.00', '-4.00', NULL, NULL
  ), 
  (
    173, 'GM', 'Africa/Banjul', '0.00', 
    '0.00', '0.00', NULL, NULL
  ), 
  (
    174, 'GN', 'Africa/Conakry', '0.00', 
    '0.00', '0.00', NULL, NULL
  ), 
  (
    175, 'GP', 'America/Guadeloupe', '-4.00', 
    '-4.00', '-4.00', NULL, NULL
  ), 
  (
    176, 'GQ', 'Africa/Malabo', '1.00', 
    '1.00', '1.00', NULL, NULL
  ), 
  (
    177, 'GR', 'Europe/Athens', '2.00', 
    '3.00', '2.00', NULL, NULL
  ), 
  (
    178, 'GS', 'Atlantic/South_Georgia', 
    '-2.00', '-2.00', '-2.00', NULL, NULL
  ), 
  (
    179, 'GT', 'America/Guatemala', '-6.00', 
    '-6.00', '-6.00', NULL, NULL
  ), 
  (
    180, 'GU', 'Pacific/Guam', '10.00', 
    '10.00', '10.00', NULL, NULL
  ), 
  (
    181, 'GW', 'Africa/Bissau', '0.00', 
    '0.00', '0.00', NULL, NULL
  ), 
  (
    182, 'GY', 'America/Guyana', '-4.00', 
    '-4.00', '-4.00', NULL, NULL
  ), 
  (
    183, 'HK', 'Asia/Hong_Kong', '8.00', 
    '8.00', '8.00', NULL, NULL
  ), 
  (
    184, 'HN', 'America/Tegucigalpa', 
    '-6.00', '-6.00', '-6.00', NULL, NULL
  ), 
  (
    185, 'HR', 'Europe/Zagreb', '1.00', 
    '2.00', '1.00', NULL, NULL
  ), 
  (
    186, 'HT', 'America/Port-au-Prince', 
    '-5.00', '-4.00', '-5.00', NULL, NULL
  ), 
  (
    187, 'HU', 'Europe/Budapest', '1.00', 
    '2.00', '1.00', NULL, NULL
  ), 
  (
    188, 'ID', 'Asia/Jakarta', '7.00', 
    '7.00', '7.00', NULL, NULL
  ), 
  (
    189, 'ID', 'Asia/Jayapura', '9.00', 
    '9.00', '9.00', NULL, NULL
  ), 
  (
    190, 'ID', 'Asia/Makassar', '8.00', 
    '8.00', '8.00', NULL, NULL
  ), 
  (
    191, 'ID', 'Asia/Pontianak', '7.00', 
    '7.00', '7.00', NULL, NULL
  ), 
  (
    192, 'IE', 'Europe/Dublin', '0.00', 
    '1.00', '0.00', NULL, NULL
  ), 
  (
    193, 'IL', 'Asia/Jerusalem', '2.00', 
    '3.00', '2.00', NULL, NULL
  ), 
  (
    194, 'IM', 'Europe/Isle_of_Man', '0.00', 
    '1.00', '0.00', NULL, NULL
  ), 
  (
    195, 'IN', 'Asia/Kolkata', '5.3', '5.3', 
    '5.3', NULL, '2025-05-18 17:06:29'
  ), 
  (
    196, 'IO', 'Indian/Chagos', '6.00', 
    '6.00', '6.00', NULL, NULL
  ), 
  (
    197, 'IQ', 'Asia/Baghdad', '3.00', 
    '3.00', '3.00', NULL, NULL
  ), 
  (
    198, 'IR', 'Asia/Tehran', '3.50', '4.50', 
    '3.50', NULL, NULL
  ), 
  (
    199, 'IS', 'Atlantic/Reykjavik', '0.00', 
    '0.00', '0.00', NULL, NULL
  ), 
  (
    200, 'IT', 'Europe/Rome', '1.00', '2.00', 
    '1.00', NULL, NULL
  ), 
  (
    201, 'JE', 'Europe/Jersey', '0.00', 
    '1.00', '0.00', NULL, NULL
  ), 
  (
    202, 'JM', 'America/Jamaica', '-5.00', 
    '-5.00', '-5.00', NULL, NULL
  ), 
  (
    203, 'JO', 'Asia/Amman', '2.00', '3.00', 
    '2.00', NULL, NULL
  ), 
  (
    204, 'JP', 'Asia/Tokyo', '9.00', '9.00', 
    '9.00', NULL, NULL
  ), 
  (
    205, 'KE', 'Africa/Nairobi', '3.00', 
    '3.00', '3.00', NULL, NULL
  ), 
  (
    206, 'KG', 'Asia/Bishkek', '6.00', 
    '6.00', '6.00', NULL, NULL
  ), 
  (
    207, 'KH', 'Asia/Phnom_Penh', '7.00', 
    '7.00', '7.00', NULL, NULL
  ), 
  (
    208, 'KI', 'Pacific/Enderbury', '13.00', 
    '13.00', '13.00', NULL, NULL
  ), 
  (
    209, 'KI', 'Pacific/Kiritimati', '14.00', 
    '14.00', '14.00', NULL, NULL
  ), 
  (
    210, 'KI', 'Pacific/Tarawa', '12.00', 
    '12.00', '12.00', NULL, NULL
  ), 
  (
    211, 'KM', 'Indian/Comoro', '3.00', 
    '3.00', '3.00', NULL, NULL
  ), 
  (
    212, 'KN', 'America/St_Kitts', '-4.00', 
    '-4.00', '-4.00', NULL, NULL
  ), 
  (
    213, 'KP', 'Asia/Pyongyang', '9.00', 
    '9.00', '9.00', NULL, NULL
  ), 
  (
    214, 'KR', 'Asia/Seoul', '9.00', '9.00', 
    '9.00', NULL, NULL
  ), 
  (
    215, 'KW', 'Asia/Kuwait', '3.00', '3.00', 
    '3.00', NULL, NULL
  ), 
  (
    216, 'KY', 'America/Cayman', '-5.00', 
    '-5.00', '-5.00', NULL, NULL
  ), 
  (
    217, 'KZ', 'Asia/Almaty', '6.00', '6.00', 
    '6.00', NULL, NULL
  ), 
  (
    218, 'KZ', 'Asia/Aqtau', '5.00', '5.00', 
    '5.00', NULL, NULL
  ), 
  (
    219, 'KZ', 'Asia/Aqtobe', '5.00', '5.00', 
    '5.00', NULL, NULL
  ), 
  (
    220, 'KZ', 'Asia/Oral', '5.00', '5.00', 
    '5.00', NULL, NULL
  ), 
  (
    221, 'KZ', 'Asia/Qyzylorda', '6.00', 
    '6.00', '6.00', NULL, NULL
  ), 
  (
    222, 'LA', 'Asia/Vientiane', '7.00', 
    '7.00', '7.00', NULL, NULL
  ), 
  (
    223, 'LB', 'Asia/Beirut', '2.00', '3.00', 
    '2.00', NULL, NULL
  ), 
  (
    224, 'LC', 'America/St_Lucia', '-4.00', 
    '-4.00', '-4.00', NULL, NULL
  ), 
  (
    225, 'LI', 'Europe/Vaduz', '1.00', 
    '2.00', '1.00', NULL, NULL
  ), 
  (
    226, 'LK', 'Asia/Colombo', '5.50', 
    '5.50', '5.50', NULL, NULL
  ), 
  (
    227, 'LR', 'Africa/Monrovia', '0.00', 
    '0.00', '0.00', NULL, NULL
  ), 
  (
    228, 'LS', 'Africa/Maseru', '2.00', 
    '2.00', '2.00', NULL, NULL
  ), 
  (
    229, 'LT', 'Europe/Vilnius', '2.00', 
    '3.00', '2.00', NULL, NULL
  ), 
  (
    230, 'LU', 'Europe/Luxembourg', '1.00', 
    '2.00', '1.00', NULL, NULL
  ), 
  (
    231, 'LV', 'Europe/Riga', '2.00', '3.00', 
    '2.00', NULL, NULL
  ), 
  (
    232, 'LY', 'Africa/Tripoli', '2.00', 
    '2.00', '2.00', NULL, NULL
  ), 
  (
    233, 'MA', 'Africa/Casablanca', '0.00', 
    '0.00', '0.00', NULL, NULL
  ), 
  (
    234, 'MC', 'Europe/Monaco', '1.00', 
    '2.00', '1.00', NULL, NULL
  ), 
  (
    235, 'MD', 'Europe/Chisinau', '2.00', 
    '3.00', '2.00', NULL, NULL
  ), 
  (
    236, 'ME', 'Europe/Podgorica', '1.00', 
    '2.00', '1.00', NULL, NULL
  ), 
  (
    237, 'MF', 'America/Marigot', '-4.00', 
    '-4.00', '-4.00', NULL, NULL
  ), 
  (
    238, 'MG', 'Indian/Antananarivo', 
    '3.00', '3.00', '3.00', NULL, NULL
  ), 
  (
    239, 'MH', 'Pacific/Kwajalein', '12.00', 
    '12.00', '12.00', NULL, NULL
  ), 
  (
    240, 'MH', 'Pacific/Majuro', '12.00', 
    '12.00', '12.00', NULL, NULL
  ), 
  (
    241, 'MK', 'Europe/Skopje', '1.00', 
    '2.00', '1.00', NULL, NULL
  ), 
  (
    242, 'ML', 'Africa/Bamako', '0.00', 
    '0.00', '0.00', NULL, NULL
  ), 
  (
    243, 'MM', 'Asia/Rangoon', '6.50', 
    '6.50', '6.50', NULL, NULL
  ), 
  (
    244, 'MN', 'Asia/Choibalsan', '8.00', 
    '8.00', '8.00', NULL, NULL
  ), 
  (
    245, 'MN', 'Asia/Hovd', '7.00', '7.00', 
    '7.00', NULL, NULL
  ), 
  (
    246, 'MN', 'Asia/Ulaanbaatar', '8.00', 
    '8.00', '8.00', NULL, NULL
  ), 
  (
    247, 'MO', 'Asia/Macau', '8.00', '8.00', 
    '8.00', NULL, NULL
  ), 
  (
    248, 'MP', 'Pacific/Saipan', '10.00', 
    '10.00', '10.00', NULL, NULL
  ), 
  (
    249, 'MQ', 'America/Martinique', '-4.00', 
    '-4.00', '-4.00', NULL, NULL
  ), 
  (
    250, 'MR', 'Africa/Nouakchott', '0.00', 
    '0.00', '0.00', NULL, NULL
  ), 
  (
    251, 'MS', 'America/Montserrat', '-4.00', 
    '-4.00', '-4.00', NULL, NULL
  ), 
  (
    252, 'MT', 'Europe/Malta', '1.00', 
    '2.00', '1.00', NULL, NULL
  ), 
  (
    253, 'MU', 'Indian/Mauritius', '4.00', 
    '4.00', '4.00', NULL, NULL
  ), 
  (
    254, 'MV', 'Indian/Maldives', '5.00', 
    '5.00', '5.00', NULL, NULL
  ), 
  (
    255, 'MW', 'Africa/Blantyre', '2.00', 
    '2.00', '2.00', NULL, NULL
  ), 
  (
    256, 'MX', 'America/Bahia_Banderas', 
    '-6.00', '-5.00', '-6.00', NULL, NULL
  ), 
  (
    257, 'MX', 'America/Cancun', '-6.00', 
    '-5.00', '-6.00', NULL, NULL
  ), 
  (
    258, 'MX', 'America/Chihuahua', '-7.00', 
    '-6.00', '-7.00', NULL, NULL
  ), 
  (
    259, 'MX', 'America/Hermosillo', '-7.00', 
    '-7.00', '-7.00', NULL, NULL
  ), 
  (
    260, 'MX', 'America/Matamoros', '-6.00', 
    '-5.00', '-6.00', NULL, NULL
  ), 
  (
    261, 'MX', 'America/Mazatlan', '-7.00', 
    '-6.00', '-7.00', NULL, NULL
  ), 
  (
    262, 'MX', 'America/Merida', '-6.00', 
    '-5.00', '-6.00', NULL, NULL
  ), 
  (
    263, 'MX', 'America/Mexico_City', 
    '-6.00', '-5.00', '-6.00', NULL, NULL
  ), 
  (
    264, 'MX', 'America/Monterrey', '-6.00', 
    '-5.00', '-6.00', NULL, NULL
  ), 
  (
    265, 'MX', 'America/Ojinaga', '-7.00', 
    '-6.00', '-7.00', NULL, NULL
  ), 
  (
    266, 'MX', 'America/Santa_Isabel', 
    '-8.00', '-7.00', '-8.00', NULL, NULL
  ), 
  (
    267, 'MX', 'America/Tijuana', '-8.00', 
    '-7.00', '-8.00', NULL, NULL
  ), 
  (
    268, 'MY', 'Asia/Kuala_Lumpur', '8.00', 
    '8.00', '8.00', NULL, NULL
  ), 
  (
    269, 'MY', 'Asia/Kuching', '8.00', 
    '8.00', '8.00', NULL, NULL
  ), 
  (
    270, 'MZ', 'Africa/Maputo', '2.00', 
    '2.00', '2.00', NULL, NULL
  ), 
  (
    271, 'NA', 'Africa/Windhoek', '2.00', 
    '1.00', '1.00', NULL, NULL
  ), 
  (
    272, 'NC', 'Pacific/Noumea', '11.00', 
    '11.00', '11.00', NULL, NULL
  ), 
  (
    273, 'NE', 'Africa/Niamey', '1.00', 
    '1.00', '1.00', NULL, NULL
  ), 
  (
    274, 'NF', 'Pacific/Norfolk', '11.50', 
    '11.50', '11.50', NULL, NULL
  ), 
  (
    275, 'NG', 'Africa/Lagos', '1.00', 
    '1.00', '1.00', NULL, NULL
  ), 
  (
    276, 'NI', 'America/Managua', '-6.00', 
    '-6.00', '-6.00', NULL, NULL
  ), 
  (
    277, 'NL', 'Europe/Amsterdam', '1.00', 
    '2.00', '1.00', NULL, NULL
  ), 
  (
    278, 'NO', 'Europe/Oslo', '1.00', '2.00', 
    '1.00', NULL, NULL
  ), 
  (
    279, 'NP', 'Asia/Kathmandu', '5.75', 
    '5.75', '5.75', NULL, NULL
  ), 
  (
    280, 'NR', 'Pacific/Nauru', '12.00', 
    '12.00', '12.00', NULL, NULL
  ), 
  (
    281, 'NU', 'Pacific/Niue', '-11.00', 
    '-11.00', '-11.00', NULL, NULL
  ), 
  (
    282, 'NZ', 'Pacific/Auckland', '13.00', 
    '12.00', '12.00', NULL, NULL
  ), 
  (
    283, 'NZ', 'Pacific/Chatham', '13.75', 
    '12.75', '12.75', NULL, NULL
  ), 
  (
    284, 'OM', 'Asia/Muscat', '4.00', '4.00', 
    '4.00', NULL, NULL
  ), 
  (
    285, 'PA', 'America/Panama', '-5.00', 
    '-5.00', '-5.00', NULL, NULL
  ), 
  (
    286, 'PE', 'America/Lima', '-5.00', 
    '-5.00', '-5.00', NULL, NULL
  ), 
  (
    287, 'PF', 'Pacific/Gambier', '-9.00', 
    '-9.00', '-9.00', NULL, NULL
  ), 
  (
    288, 'PF', 'Pacific/Marquesas', '-9.50', 
    '-9.50', '-9.50', NULL, NULL
  ), 
  (
    289, 'PF', 'Pacific/Tahiti', '-10.00', 
    '-10.00', '-10.00', NULL, NULL
  ), 
  (
    290, 'PG', 'Pacific/Port_Moresby', 
    '10.00', '10.00', '10.00', NULL, NULL
  ), 
  (
    291, 'PH', 'Asia/Manila', '8.00', '8.00', 
    '8.00', NULL, NULL
  ), 
  (
    292, 'PK', 'Asia/Karachi', '5.00', 
    '5.00', '5.00', NULL, NULL
  ), 
  (
    293, 'PL', 'Europe/Warsaw', '1.00', 
    '2.00', '1.00', NULL, NULL
  ), 
  (
    294, 'PM', 'America/Miquelon', '-3.00', 
    '-2.00', '-3.00', NULL, NULL
  ), 
  (
    295, 'PN', 'Pacific/Pitcairn', '-8.00', 
    '-8.00', '-8.00', NULL, NULL
  ), 
  (
    296, 'PR', 'America/Puerto_Rico', 
    '-4.00', '-4.00', '-4.00', NULL, NULL
  ), 
  (
    297, 'PS', 'Asia/Gaza', '2.00', '3.00', 
    '2.00', NULL, NULL
  ), 
  (
    298, 'PS', 'Asia/Hebron', '2.00', '3.00', 
    '2.00', NULL, NULL
  ), 
  (
    299, 'PT', 'Atlantic/Azores', '-1.00', 
    '0.00', '-1.00', NULL, NULL
  ), 
  (
    300, 'PT', 'Atlantic/Madeira', '0.00', 
    '1.00', '0.00', NULL, NULL
  ), 
  (
    301, 'PT', 'Europe/Lisbon', '0.00', 
    '1.00', '0.00', NULL, NULL
  ), 
  (
    302, 'PW', 'Pacific/Palau', '9.00', 
    '9.00', '9.00', NULL, NULL
  ), 
  (
    303, 'PY', 'America/Asuncion', '-3.00', 
    '-4.00', '-4.00', NULL, NULL
  ), 
  (
    304, 'QA', 'Asia/Qatar', '3.00', '3.00', 
    '3.00', NULL, NULL
  ), 
  (
    305, 'RE', 'Indian/Reunion', '4.00', 
    '4.00', '4.00', NULL, NULL
  ), 
  (
    306, 'RO', 'Europe/Bucharest', '2.00', 
    '3.00', '2.00', NULL, NULL
  ), 
  (
    307, 'RS', 'Europe/Belgrade', '1.00', 
    '2.00', '1.00', NULL, NULL
  ), 
  (
    308, 'RU', 'Asia/Anadyr', '12.00', 
    '12.00', '12.00', NULL, NULL
  ), 
  (
    309, 'RU', 'Asia/Irkutsk', '9.00', 
    '9.00', '9.00', NULL, NULL
  ), 
  (
    310, 'RU', 'Asia/Kamchatka', '12.00', 
    '12.00', '12.00', NULL, NULL
  ), 
  (
    311, 'RU', 'Asia/Khandyga', '10.00', 
    '10.00', '10.00', NULL, NULL
  ), 
  (
    312, 'RU', 'Asia/Krasnoyarsk', '8.00', 
    '8.00', '8.00', NULL, NULL
  ), 
  (
    313, 'RU', 'Asia/Magadan', '12.00', 
    '12.00', '12.00', NULL, NULL
  ), 
  (
    314, 'RU', 'Asia/Novokuznetsk', '7.00', 
    '7.00', '7.00', NULL, NULL
  ), 
  (
    315, 'RU', 'Asia/Novosibirsk', '7.00', 
    '7.00', '7.00', NULL, NULL
  ), 
  (
    316, 'RU', 'Asia/Omsk', '7.00', '7.00', 
    '7.00', NULL, NULL
  ), 
  (
    317, 'RU', 'Asia/Sakhalin', '11.00', 
    '11.00', '11.00', NULL, NULL
  ), 
  (
    318, 'RU', 'Asia/Ust-Nera', '11.00', 
    '11.00', '11.00', NULL, NULL
  ), 
  (
    319, 'RU', 'Asia/Vladivostok', '11.00', 
    '11.00', '11.00', NULL, NULL
  ), 
  (
    320, 'RU', 'Asia/Yakutsk', '10.00', 
    '10.00', '10.00', NULL, NULL
  ), 
  (
    321, 'RU', 'Asia/Yekaterinburg', '6.00', 
    '6.00', '6.00', NULL, NULL
  ), 
  (
    322, 'RU', 'Europe/Kaliningrad', '3.00', 
    '3.00', '3.00', NULL, NULL
  ), 
  (
    323, 'RU', 'Europe/Moscow', '4.00', 
    '4.00', '4.00', NULL, NULL
  ), 
  (
    324, 'RU', 'Europe/Samara', '4.00', 
    '4.00', '4.00', NULL, NULL
  ), 
  (
    325, 'RU', 'Europe/Volgograd', '4.00', 
    '4.00', '4.00', NULL, NULL
  ), 
  (
    326, 'RW', 'Africa/Kigali', '2.00', 
    '2.00', '2.00', NULL, NULL
  ), 
  (
    327, 'SA', 'Asia/Riyadh', '3.00', '3.00', 
    '3.00', NULL, NULL
  ), 
  (
    328, 'SB', 'Pacific/Guadalcanal', 
    '11.00', '11.00', '11.00', NULL, NULL
  ), 
  (
    329, 'SC', 'Indian/Mahe', '4.00', '4.00', 
    '4.00', NULL, NULL
  ), 
  (
    330, 'SD', 'Africa/Khartoum', '3.00', 
    '3.00', '3.00', NULL, NULL
  ), 
  (
    331, 'SE', 'Europe/Stockholm', '1.00', 
    '2.00', '1.00', NULL, NULL
  ), 
  (
    332, 'SG', 'Asia/Singapore', '8.00', 
    '8.00', '8.00', NULL, NULL
  ), 
  (
    333, 'SH', 'Atlantic/St_Helena', '0.00', 
    '0.00', '0.00', NULL, NULL
  ), 
  (
    334, 'SI', 'Europe/Ljubljana', '1.00', 
    '2.00', '1.00', NULL, NULL
  ), 
  (
    335, 'SJ', 'Arctic/Longyearbyen', 
    '1.00', '2.00', '1.00', NULL, NULL
  ), 
  (
    336, 'SK', 'Europe/Bratislava', '1.00', 
    '2.00', '1.00', NULL, NULL
  ), 
  (
    337, 'SL', 'Africa/Freetown', '0.00', 
    '0.00', '0.00', NULL, NULL
  ), 
  (
    338, 'SM', 'Europe/San_Marino', '1.00', 
    '2.00', '1.00', NULL, NULL
  ), 
  (
    339, 'SN', 'Africa/Dakar', '0.00', 
    '0.00', '0.00', NULL, NULL
  ), 
  (
    340, 'SO', 'Africa/Mogadishu', '3.00', 
    '3.00', '3.00', NULL, NULL
  ), 
  (
    341, 'SR', 'America/Paramaribo', '-3.00', 
    '-3.00', '-3.00', NULL, NULL
  ), 
  (
    342, 'SS', 'Africa/Juba', '3.00', '3.00', 
    '3.00', NULL, NULL
  ), 
  (
    343, 'ST', 'Africa/Sao_Tome', '0.00', 
    '0.00', '0.00', NULL, NULL
  ), 
  (
    344, 'SV', 'America/El_Salvador', 
    '-6.00', '-6.00', '-6.00', NULL, NULL
  ), 
  (
    345, 'SX', 'America/Lower_Princes', 
    '-4.00', '-4.00', '-4.00', NULL, NULL
  ), 
  (
    346, 'SY', 'Asia/Damascus', '2.00', 
    '3.00', '2.00', NULL, NULL
  ), 
  (
    347, 'SZ', 'Africa/Mbabane', '2.00', 
    '2.00', '2.00', NULL, NULL
  ), 
  (
    348, 'TC', 'America/Grand_Turk', '-5.00', 
    '-4.00', '-5.00', NULL, NULL
  ), 
  (
    349, 'TD', 'Africa/Ndjamena', '1.00', 
    '1.00', '1.00', NULL, NULL
  ), 
  (
    350, 'TF', 'Indian/Kerguelen', '5.00', 
    '5.00', '5.00', NULL, NULL
  ), 
  (
    351, 'TG', 'Africa/Lome', '0.00', '0.00', 
    '0.00', NULL, NULL
  ), 
  (
    352, 'TH', 'Asia/Bangkok', '7.00', 
    '7.00', '7.00', NULL, NULL
  ), 
  (
    353, 'TJ', 'Asia/Dushanbe', '5.00', 
    '5.00', '5.00', NULL, NULL
  ), 
  (
    354, 'TK', 'Pacific/Fakaofo', '13.00', 
    '13.00', '13.00', NULL, NULL
  ), 
  (
    355, 'TL', 'Asia/Dili', '9.00', '9.00', 
    '9.00', NULL, NULL
  ), 
  (
    356, 'TM', 'Asia/Ashgabat', '5.00', 
    '5.00', '5.00', NULL, NULL
  ), 
  (
    357, 'TN', 'Africa/Tunis', '1.00', 
    '1.00', '1.00', NULL, NULL
  ), 
  (
    358, 'TO', 'Pacific/Tongatapu', '13.00', 
    '13.00', '13.00', NULL, NULL
  ), 
  (
    359, 'TR', 'Europe/Istanbul', '2.00', 
    '3.00', '2.00', NULL, NULL
  ), 
  (
    360, 'TT', 'America/Port_of_Spain', 
    '-4.00', '-4.00', '-4.00', NULL, NULL
  ), 
  (
    361, 'TV', 'Pacific/Funafuti', '12.00', 
    '12.00', '12.00', NULL, NULL
  ), 
  (
    362, 'TW', 'Asia/Taipei', '8.00', '8.00', 
    '8.00', NULL, NULL
  ), 
  (
    363, 'TZ', 'Africa/Dar_es_Salaam', 
    '3.00', '3.00', '3.00', NULL, NULL
  ), 
  (
    364, 'UA', 'Europe/Kiev', '2.00', '3.00', 
    '2.00', NULL, NULL
  ), 
  (
    365, 'UA', 'Europe/Simferopol', '2.00', 
    '4.00', '4.00', NULL, NULL
  ), 
  (
    366, 'UA', 'Europe/Uzhgorod', '2.00', 
    '3.00', '2.00', NULL, NULL
  ), 
  (
    367, 'UA', 'Europe/Zaporozhye', '2.00', 
    '3.00', '2.00', NULL, NULL
  ), 
  (
    368, 'UG', 'Africa/Kampala', '3.00', 
    '3.00', '3.00', NULL, NULL
  ), 
  (
    369, 'UM', 'Pacific/Johnston', '-10.00', 
    '-10.00', '-10.00', NULL, NULL
  ), 
  (
    370, 'UM', 'Pacific/Midway', '-11.00', 
    '-11.00', '-11.00', NULL, NULL
  ), 
  (
    371, 'UM', 'Pacific/Wake', '12.00', 
    '12.00', '12.00', NULL, NULL
  ), 
  (
    372, 'US', 'America/Adak', '-10.00', 
    '-9.00', '-10.00', NULL, NULL
  ), 
  (
    373, 'US', 'America/Anchorage', '-9.00', 
    '-8.00', '-9.00', NULL, NULL
  ), 
  (
    374, 'US', 'America/Boise', '-7.00', 
    '-6.00', '-7.00', NULL, NULL
  ), 
  (
    375, 'US', 'America/Chicago', '-6.00', 
    '-5.00', '-6.00', NULL, NULL
  ), 
  (
    376, 'US', 'America/Denver', '-7.00', 
    '-6.00', '-7.00', NULL, NULL
  ), 
  (
    377, 'US', 'America/Detroit', '-5.00', 
    '-4.00', '-5.00', NULL, NULL
  ), 
  (
    378, 'US', 'America/Indiana/Indianapolis', 
    '-5.00', '-4.00', '-5.00', NULL, NULL
  ), 
  (
    379, 'US', 'America/Indiana/Knox', 
    '-6.00', '-5.00', '-6.00', NULL, NULL
  ), 
  (
    380, 'US', 'America/Indiana/Marengo', 
    '-5.00', '-4.00', '-5.00', NULL, NULL
  ), 
  (
    381, 'US', 'America/Indiana/Petersburg', 
    '-5.00', '-4.00', '-5.00', NULL, NULL
  ), 
  (
    382, 'US', 'America/Indiana/Tell_City', 
    '-6.00', '-5.00', '-6.00', NULL, NULL
  ), 
  (
    383, 'US', 'America/Indiana/Vevay', 
    '-5.00', '-4.00', '-5.00', NULL, NULL
  ), 
  (
    384, 'US', 'America/Indiana/Vincennes', 
    '-5.00', '-4.00', '-5.00', NULL, NULL
  ), 
  (
    385, 'US', 'America/Indiana/Winamac', 
    '-5.00', '-4.00', '-5.00', NULL, NULL
  ), 
  (
    386, 'US', 'America/Juneau', '-9.00', 
    '-8.00', '-9.00', NULL, NULL
  ), 
  (
    387, 'US', 'America/Kentucky/Louisville', 
    '-5.00', '-4.00', '-5.00', NULL, NULL
  ), 
  (
    388, 'US', 'America/Kentucky/Monticello', 
    '-5.00', '-4.00', '-5.00', NULL, NULL
  ), 
  (
    389, 'US', 'America/Los_Angeles', 
    '-8.00', '-7.00', '-8.00', NULL, NULL
  ), 
  (
    390, 'US', 'America/Menominee', '-6.00', 
    '-5.00', '-6.00', NULL, NULL
  ), 
  (
    391, 'US', 'America/Metlakatla', '-8.00', 
    '-8.00', '-8.00', NULL, NULL
  ), 
  (
    392, 'US', 'America/New_York', '-5.00', 
    '-4.00', '-5.00', NULL, NULL
  ), 
  (
    393, 'US', 'America/Nome', '-9.00', 
    '-8.00', '-9.00', NULL, NULL
  ), 
  (
    394, 'US', 'America/North_Dakota/Beulah', 
    '-6.00', '-5.00', '-6.00', NULL, NULL
  ), 
  (
    395, 'US', 'America/North_Dakota/Center', 
    '-6.00', '-5.00', '-6.00', NULL, NULL
  ), 
  (
    396, 'US', 'America/North_Dakota/New_Salem', 
    '-6.00', '-5.00', '-6.00', NULL, NULL
  ), 
  (
    397, 'US', 'America/Phoenix', '-7.00', 
    '-7.00', '-7.00', NULL, NULL
  ), 
  (
    398, 'US', 'America/Shiprock', '-7.00', 
    '-6.00', '-7.00', NULL, NULL
  ), 
  (
    399, 'US', 'America/Sitka', '-9.00', 
    '-8.00', '-9.00', NULL, NULL
  ), 
  (
    400, 'US', 'America/Yakutat', '-9.00', 
    '-8.00', '-9.00', NULL, NULL
  ), 
  (
    401, 'US', 'Pacific/Honolulu', '-10.00', 
    '-10.00', '-10.00', NULL, NULL
  ), 
  (
    402, 'UY', 'America/Montevideo', '-2.00', 
    '-3.00', '-3.00', NULL, NULL
  ), 
  (
    403, 'UZ', 'Asia/Samarkand', '5.00', 
    '5.00', '5.00', NULL, NULL
  ), 
  (
    404, 'UZ', 'Asia/Tashkent', '5.00', 
    '5.00', '5.00', NULL, NULL
  ), 
  (
    405, 'VA', 'Europe/Vatican', '1.00', 
    '2.00', '1.00', NULL, NULL
  ), 
  (
    406, 'VC', 'America/St_Vincent', '-4.00', 
    '-4.00', '-4.00', NULL, NULL
  ), 
  (
    407, 'VE', 'America/Caracas', '-4.50', 
    '-4.50', '-4.50', NULL, NULL
  ), 
  (
    408, 'VG', 'America/Tortola', '-4.00', 
    '-4.00', '-4.00', NULL, NULL
  ), 
  (
    409, 'VI', 'America/St_Thomas', '-4.00', 
    '-4.00', '-4.00', NULL, NULL
  ), 
  (
    410, 'VN', 'Asia/Ho_Chi_Minh', '7.00', 
    '7.00', '7.00', NULL, NULL
  ), 
  (
    411, 'VU', 'Pacific/Efate', '11.00', 
    '11.00', '11.00', NULL, NULL
  ), 
  (
    412, 'WF', 'Pacific/Wallis', '12.00', 
    '12.00', '12.00', NULL, NULL
  ), 
  (
    413, 'WS', 'Pacific/Apia', '14.00', 
    '13.00', '13.00', NULL, NULL
  ), 
  (
    414, 'YE', 'Asia/Aden', '3.00', '3.00', 
    '3.00', NULL, NULL
  ), 
  (
    415, 'YT', 'Indian/Mayotte', '3.00', 
    '3.00', '3.00', NULL, NULL
  ), 
  (
    416, 'ZA', 'Africa/Johannesburg', 
    '2.00', '2.00', '2.00', NULL, NULL
  ), 
  (
    417, 'ZM', 'Africa/Lusaka', '2.00', 
    '2.00', '2.00', NULL, NULL
  ), 
  (
    418, 'ZW', 'Africa/Harare', '2.00', 
    '2.00', '2.00', NULL, NULL
  );
CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL, 
  `first_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `last_name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `email_verified_at` timestamp NULL DEFAULT NULL, 
  `phone_country_id` bigint UNSIGNED DEFAULT NULL, 
  `phone` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `client_id` bigint UNSIGNED DEFAULT NULL, 
  `password` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `token_valid_until` timestamp NULL DEFAULT NULL, 
  `permissions` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin, 
  `user_type` enum('admin', 'stuff', 'client-staff') COLLATE utf8mb4_unicode_ci NOT NULL, 
  `firebase_auth_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'this is for mobile app.', 
  `language_id` bigint UNSIGNED DEFAULT NULL, 
  `currency_id` bigint UNSIGNED DEFAULT NULL, 
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '0 inactive, 1 active', 
  `is_primary` tinyint(1) NOT NULL DEFAULT '0', 
  `images` text COLLATE utf8mb4_unicode_ci, 
  `last_login` timestamp NULL DEFAULT NULL, 
  `last_password_change` timestamp NULL DEFAULT NULL, 
  `is_user_banned` tinyint NOT NULL DEFAULT '0' COMMENT '0 not banned, 1 banned', 
  `is_deleted` tinyint NOT NULL DEFAULT '0' COMMENT '0 not delete, 1 deleted', 
  `role_id` bigint UNSIGNED DEFAULT NULL, 
  `address` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `country_id` bigint UNSIGNED DEFAULT NULL, 
  `about` text COLLATE utf8mb4_unicode_ci, 
  `is_newsletter_enabled` tinyint NOT NULL DEFAULT '0' COMMENT '1=newsletter enable, 0= not newsletter enable', 
  `is_notification_enabled` tinyint NOT NULL DEFAULT '0' COMMENT '1=Notification enable, 0= not Notification enable', 
  `onesignal_player_id` text COLLATE utf8mb4_unicode_ci, 
  `is_onesignal_subscribed` tinyint(1) NOT NULL DEFAULT '0', 
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
);
INSERT INTO `users` (
  `id`, `first_name`, `last_name`, `email`, 
  `email_verified_at`, `phone_country_id`, 
  `phone`, `client_id`, `password`, 
  `token`, `token_valid_until`, `permissions`, 
  `user_type`, `firebase_auth_id`, 
  `language_id`, `currency_id`, `status`, 
  `is_primary`, `images`, `last_login`, 
  `last_password_change`, `is_user_banned`, 
  `is_deleted`, `role_id`, `address`, 
  `country_id`, `about`, `is_newsletter_enabled`, 
  `is_notification_enabled`, `onesignal_player_id`, 
  `is_onesignal_subscribed`, `remember_token`, 
  `created_at`, `updated_at`
) 
VALUES 
  (
    1, 'SaleBot', 'SaleBot', 'admin@admin.com', 
    '2024-04-07 09:15:07', NULL, '017111131111', 
    NULL, '$2y$10$YIKdsZT/nAdN0g1FULpQAuXo4I1T3o9XrREEOPY0a/DNHldz8a/ly', 
    NULL, NULL, '[\"admin.dashboard\",\"dashboard_statistic\",\"client.index\",\"client.create\",\"client.edit\",\"client.destroy\",\"client.log_in\",\"price_plans.index\",\"price_plans.create\",\"price_plans.edit\",\"price_plans.destroy\",\"staffs.create\",\"staffs.index\",\"staffs.edit\",\"roles.index\",\"staffs.delete\",\"staffs.change-role\",\"roles.index\",\"roles.create\",\"roles.edit\",\"roles.destroy\",\"ai.writer\",\"ai.setting\",\"payment_methods.index\",\"payment_methods.edit\",\"subscription.index\",\"subscription.edit\",\"subscription.destroy\",\"custom-notification.index\",\"custom-notification.create\",\"custom-notification.edit\",\"custom-notification.destroy\",\"tickets.index\",\"tickets.create\",\"tickets.edit\",\"ticket.reply\",\"ticket.reply.edit\",\"ticket.reply.delete\",\"departments.index\",\"departments.create\",\"departments.edit\",\"departments.destroy\",\"website.themes\",\"section.title\",\"hero.section\",\"ai.chat\",\"website.cta\",\"footer.content\",\"website_setting.seo\",\"website_setting.custom_js\",\"website_setting.custom_css\",\"website_setting.google_setup\",\"website_setting.fb_pixel\",\"partner_logo.index\",\"partner_logo.create\",\"partner_logo.edit\",\"partner_logo.destroy\",\"story_section.index\",\"story_section.create\",\"story_section.edit\",\"story_section.destroy\",\"unique_feature.index\",\"unique_feature.create\",\"unique_feature.edit\",\"unique_feature.destroy\",\"feature.index\",\"feature.create\",\"feature.edit\",\"feature.destroy\",\"testimonials.index\",\"testimonials.create\",\"testimonials.edit\",\"testimonials.destroy\",\"advantage.index\",\"advantage.create\",\"advantage.edit\",\"advantage.destroy\",\"faqs.index\",\"faqs.create\",\"faqs.edit\",\"faqs.destroy\",\"email.server_configuration\",\"email.server_configuration.edit\",\"email.template\",\"email_template.edit\",\"user.verified\",\"user.ban\",\"status\",\"delete\",\"general.setting\",\"preference\",\"admin.cache\",\"admin.panel-setting\",\"admin.firebase\",\"storage.setting\",\"chat.messenger\",\"miscellaneous.setting\",\"cron.setting\",\"pusher.notification\",\"onesignal.notification\",\"currencies.index\",\"currencies.create\",\"currencies.edit\",\"currencies.destroy\",\"currencies.default-currency\",\"set.currency.format\",\"languages.index\",\"languages.create\",\"languages.edit\",\"languages.destroy\",\"language.translations.page\",\"admin.language.key.update\",\"countries.index\",\"countries.create\",\"countries.edit\",\"countries.destroy\",\"addon.index\",\"addon.create\",\"addon.edit\",\"addon.destroy\",\"system.update\",\"server.info\",\"extension.library\",\"file.system.permission\"]', 
    'admin', NULL, NULL, NULL, 1, 1, NULL, 
    NULL, NULL, 0, 0, 1, 'Dhaka, Bangladesh', 
    NULL, '', 0, 0, NULL, 0, NULL, '2024-04-07 09:15:07', 
    '2024-04-07 09:15:09'
  );
CREATE TABLE `use_cases` (
  `id` bigint UNSIGNED NOT NULL, 
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `description` longtext COLLATE utf8mb4_unicode_ci NOT NULL, 
  `image` text COLLATE utf8mb4_unicode_ci NOT NULL, 
  `link` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `status` enum('0', '1') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1', 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
INSERT INTO `use_cases` (
  `id`, `title`, `description`, `image`, 
  `link`, `status`, `created_at`, `updated_at`
) 
VALUES 
  (
    1, 'Retargetting', '[\"Retarget your existing customers\"]', 
    '{\"storage\":\"local\",\"original_image\":\"images/seeder/1.svg\"}', 
    '#', '1', '2025-05-18 17:06:43', 
    '2025-05-18 17:06:43'
  ), 
  (
    2, 'Founders', '[\"Reach more people & create awareness\"]', 
    '{\"storage\":\"local\",\"original_image\":\"images/seeder/2.svg\"}', 
    '#', '1', '2025-05-18 17:06:43', 
    '2025-05-18 17:06:43'
  ), 
  (
    3, 'Influencers', '[\"Build strong community and sale\"]', 
    '{\"storage\":\"local\",\"original_image\":\"images/seeder/3.svg\"}', 
    '#', '1', '2025-05-18 17:06:43', 
    '2025-05-18 17:06:43'
  ), 
  (
    4, 'Ecommerce stores', '[\"Scale sales by mass marketing\"]', 
    '{\"storage\":\"local\",\"original_image\":\"images/seeder/4.svg\"}', 
    '#', '1', '2025-05-18 17:06:43', 
    '2025-05-18 17:06:43'
  ), 
  (
    5, 'Youtubers', '[\"Increase your video views\"]', 
    '{\"storage\":\"local\",\"original_image\":\"images/seeder/5.svg\"}', 
    '#', '1', '2025-05-18 17:06:43', 
    '2025-05-18 17:06:43'
  ), 
  (
    6, 'Digital sellers', '[\"Sell any digital goods\"]', 
    '{\"storage\":\"local\",\"original_image\":\"images/seeder/6.svg\"}', 
    '#', '1', '2025-05-18 17:06:43', 
    '2025-05-18 17:06:43'
  ), 
  (
    7, 'Facebook sellers', '[\"Retarget your factbook customer\"]', 
    '{\"storage\":\"local\",\"original_image\":\"images/seeder/7.svg\"}', 
    '#', '1', '2025-05-18 17:06:43', 
    '2025-05-18 17:06:43'
  ), 
  (
    8, 'SME', '[\"Reach out & start getting first customers\"]', 
    '{\"storage\":\"local\",\"original_image\":\"images/seeder/8.svg\"}', 
    '#', '1', '2025-05-18 17:06:43', 
    '2025-05-18 17:06:43'
  ), 
  (
    9, 'Enterprises', '[\"Mass marketing and grow on scale\"]', 
    '{\"storage\":\"local\",\"original_image\":\"images/seeder/9.svg\"}', 
    '#', '1', '2025-05-18 17:06:43', 
    '2025-05-18 17:06:43'
  ), 
  (
    10, 'Marketers', '[\"Run marketing campaigns for your agency\"]', 
    '{\"storage\":\"local\",\"original_image\":\"images/seeder/10.svg\"}', 
    '#', '1', '2025-05-18 17:06:43', 
    '2025-05-18 17:06:43'
  ), 
  (
    11, 'Coaches', '[\"Sell e-book or courses\"]', 
    '{\"storage\":\"local\",\"original_image\":\"images/seeder/11.svg\"}', 
    '#', '1', '2025-05-18 17:06:43', 
    '2025-05-18 17:06:43'
  ), 
  (
    12, 'Hotels', '[\"Run promotion on off season for guests\"]', 
    '{\"storage\":\"local\",\"original_image\":\"images/seeder/12.svg\"}', 
    '#', '1', '2025-05-18 17:06:43', 
    '2025-05-18 17:06:43'
  ), 
  (
    13, 'Restaurants', '[\"Offer coupons for growing sales\"]', 
    '{\"storage\":\"local\",\"original_image\":\"images/seeder/13.svg\"}', 
    '#', '1', '2025-05-18 17:06:43', 
    '2025-05-18 17:06:43'
  ), 
  (
    14, 'Flight booking', '[\"Sell tickets promoting offers\"]', 
    '{\"storage\":\"local\",\"original_image\":\"images/seeder/14.svg\"}', 
    '#', '1', '2025-05-18 17:06:43', 
    '2025-05-18 17:06:43'
  ), 
  (
    15, 'SAAS products', '[\"Launch promotion or get early adopters\"]', 
    '{\"storage\":\"local\",\"original_image\":\"images/seeder/15.svg\"}', 
    '#', '1', '2025-05-18 17:06:43', 
    '2025-05-18 17:06:43'
  ), 
  (
    16, 'Consultation service', '[\"Reachout personally and provide services\"]', 
    '{\"storage\":\"local\",\"original_image\":\"images/seeder/16.svg\"}', 
    '#', '1', '2025-05-18 17:06:43', 
    '2025-05-18 17:06:43'
  ), 
  (
    17, 'Ride sharing', '[\"Run promotional offers to retain customers\"]', 
    '{\"storage\":\"local\",\"original_image\":\"images/seeder/17.svg\"}', 
    '#', '1', '2025-05-18 17:06:43', 
    '2025-05-18 17:06:43'
  ), 
  (
    18, 'And More', '[\"Use SaleBot for any and every use cases\"]', 
    '{\"storage\":\"local\",\"original_image\":\"images/seeder/18.svg\"}', 
    '#', '1', '2025-05-18 17:06:43', 
    '2025-05-18 17:06:43'
  );
CREATE TABLE `website_advantages` (
  `id` bigint UNSIGNED NOT NULL, 
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `image` text COLLATE utf8mb4_unicode_ci NOT NULL, 
  `description` longtext COLLATE utf8mb4_unicode_ci NOT NULL, 
  `status` enum('0', '1') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1', 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `website_advantage_languages` (
  `id` bigint UNSIGNED NOT NULL, 
  `website_advantage_id` bigint UNSIGNED NOT NULL, 
  `lang` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `description` longtext COLLATE utf8mb4_unicode_ci NOT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `website_c_t_a_languages` (
  `id` bigint UNSIGNED NOT NULL, 
  `website_advantage_id` bigint UNSIGNED NOT NULL, 
  `lang` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `description` longtext COLLATE utf8mb4_unicode_ci NOT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `website_features` (
  `id` bigint UNSIGNED NOT NULL, 
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `icon` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `image` text COLLATE utf8mb4_unicode_ci NOT NULL, 
  `description` longtext COLLATE utf8mb4_unicode_ci NOT NULL, 
  `type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `status` enum('0', '1') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1', 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
INSERT INTO `website_features` (
  `id`, `title`, `icon`, `image`, `description`, 
  `type`, `status`, `created_at`, `updated_at`
) 
VALUES 
  (
    1, 'Broadcast', NULL, '', '\"[\\\\\\\"Launch your marketing campaigns and connect with your audience through WhatsApp messages that give high engagement rates of up to 98%.\\\\r\\\\\\\",\\\\\\\"Organize your contacts by tagging them, grouping them into specific categories, and reaching out with customized messages designed to appeal to each group. you can also schedule the sending time according to your list category.\\\\r\\\\\\\",\\\\\\\"Send unlimited bulk WhatsApp message notifications to contact listsen\\\\\\\"]\"', 
    'whatsapp', '1', '2024-08-13 18:41:07', 
    '2024-08-13 18:41:07'
  );
CREATE TABLE `website_feature_languages` (
  `id` bigint UNSIGNED NOT NULL, 
  `website_feature_id` bigint UNSIGNED NOT NULL, 
  `lang` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `description` longtext COLLATE utf8mb4_unicode_ci NOT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `website_flow_builders` (
  `id` bigint UNSIGNED NOT NULL, 
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `description` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `image` text COLLATE utf8mb4_unicode_ci NOT NULL, 
  `status` enum('0', '1') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1', 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
INSERT INTO `website_flow_builders` (
  `id`, `title`, `description`, `image`, 
  `status`, `created_at`, `updated_at`
) 
VALUES 
  (
    1, 'Flow Builder', '[\"Create next-level engaging chat flow UI flow bilder\"]', 
    '{\"storage\":\"local\",\"original_image\":\"images\\/seeder\\/flow-builder.svg\"}', 
    '1', '2025-05-18 17:06:43', '2025-05-18 17:06:43'
  );
CREATE TABLE `website_flow_builder_languages` (
  `id` bigint UNSIGNED NOT NULL, 
  `website_flow_builder_id` bigint UNSIGNED NOT NULL DEFAULT '1', 
  `lang` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `description` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
INSERT INTO `website_flow_builder_languages` (
  `id`, `website_flow_builder_id`, 
  `lang`, `title`, `description`, `created_at`, 
  `updated_at`
) 
VALUES 
  (
    1, 1, 'en', 'Flow Builder', '[\"Create next-level engaging chat flow UI flow bilder\"]', 
    '2025-05-18 17:06:43', '2025-05-18 17:06:43'
  );
CREATE TABLE `website_highlighted_features` (
  `id` bigint UNSIGNED NOT NULL, 
  `logo` text COLLATE utf8mb4_unicode_ci NOT NULL, 
  `mini_title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `description` longtext COLLATE utf8mb4_unicode_ci NOT NULL, 
  `lable` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `link` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `image` text COLLATE utf8mb4_unicode_ci NOT NULL, 
  `status` enum('0', '1') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1', 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `website_highlighted_feature_languages` (
  `id` bigint UNSIGNED NOT NULL, 
  `website_highlighted_feature_id` bigint UNSIGNED NOT NULL, 
  `lang` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `mini_title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `description` longtext COLLATE utf8mb4_unicode_ci NOT NULL, 
  `lable` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `website_nav_mores` (
  `id` bigint UNSIGNED NOT NULL, 
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `description` longtext COLLATE utf8mb4_unicode_ci NOT NULL, 
  `image` text COLLATE utf8mb4_unicode_ci NOT NULL, 
  `link` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `status` enum('0', '1') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1', 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
INSERT INTO `website_nav_mores` (
  `id`, `title`, `description`, `image`, 
  `link`, `status`, `created_at`, `updated_at`
) 
VALUES 
  (
    1, 'Features', '[\"All the features you need to grow\"]', 
    '{\"storage\":\"local\",\"original_image\":\"images/seeder/19.svg\"}', 
    '#', '1', '2025-05-18 17:06:43', 
    '2025-05-18 17:06:43'
  ), 
  (
    2, 'FAQ', '[\"Frequently Asked Questions\"]', 
    '{\"storage\":\"local\",\"original_image\":\"images/seeder/20.svg\"}', 
    '#', '1', '2025-05-18 17:06:43', 
    '2025-05-18 17:06:43'
  ), 
  (
    3, 'Documentations', '[\"Get started with SaleBot\"]', 
    '{\"storage\":\"local\",\"original_image\":\"images/seeder/21.svg\"}', 
    '#', '1', '2025-05-18 17:06:43', 
    '2025-05-18 17:06:43'
  ), 
  (
    4, 'Blogs', '[\"All the features you need to grow\"]', 
    '{\"storage\":\"local\",\"original_image\":\"images/seeder/22.svg\"}', 
    '#', '1', '2025-05-18 17:06:43', 
    '2025-05-18 17:06:43'
  ), 
  (
    5, 'Roadmaps', '[\"Check your upcoming features\"]', 
    '{\"storage\":\"local\",\"original_image\":\"images/seeder/23.svg\"}', 
    '#', '1', '2025-05-18 17:06:43', 
    '2025-05-18 17:06:43'
  ), 
  (
    6, 'Upcoming Updates', '[\"Let’s find out future facilities\"]', 
    '{\"storage\":\"local\",\"original_image\":\"images/seeder/24.svg\"}', 
    '#', '1', '2025-05-18 17:06:43', 
    '2025-05-18 17:06:43'
  ), 
  (
    7, 'Community', '[\"Connect with big network\"]', 
    '{\"storage\":\"local\",\"original_image\":\"images/seeder/25.svg\"}', 
    '#', '1', '2025-05-18 17:06:43', 
    '2025-05-18 17:06:43'
  );
CREATE TABLE `website_nav_more_languages` (
  `id` bigint UNSIGNED NOT NULL, 
  `website_nav_more_id` bigint UNSIGNED NOT NULL, 
  `lang` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `description` longtext COLLATE utf8mb4_unicode_ci NOT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
INSERT INTO `website_nav_more_languages` (
  `id`, `website_nav_more_id`, `lang`, 
  `title`, `description`, `created_at`, 
  `updated_at`
) 
VALUES 
  (
    1, 1, 'en', 'Features', '[\"All the features you need to grow\"]', 
    '2025-05-18 17:06:43', '2025-05-18 17:06:43'
  ), 
  (
    2, 2, 'en', 'FAQ', '[\"Frequently Asked Questions\"]', 
    '2025-05-18 17:06:43', '2025-05-18 17:06:43'
  ), 
  (
    3, 3, 'en', 'Documentations', '[\"Get started with SaleBot\"]', 
    '2025-05-18 17:06:43', '2025-05-18 17:06:43'
  ), 
  (
    4, 4, 'en', 'Blogs', '[\"All the features you need to grow\"]', 
    '2025-05-18 17:06:43', '2025-05-18 17:06:43'
  ), 
  (
    5, 5, 'en', 'Roadmaps', '[\"Check your upcoming features\"]', 
    '2025-05-18 17:06:43', '2025-05-18 17:06:43'
  ), 
  (
    6, 6, 'en', 'Upcoming Updates', '[\"Let’s find out future facilities\"]', 
    '2025-05-18 17:06:43', '2025-05-18 17:06:43'
  ), 
  (
    7, 7, 'en', 'Community', '[\"Connect with big network\"]', 
    '2025-05-18 17:06:43', '2025-05-18 17:06:43'
  );
CREATE TABLE `website_partner_logos` (
  `id` bigint UNSIGNED NOT NULL, 
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `image` text COLLATE utf8mb4_unicode_ci NOT NULL, 
  `status` enum('0', '1') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1', 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
INSERT INTO `website_partner_logos` (
  `id`, `name`, `image`, `status`, `created_at`, 
  `updated_at`
) 
VALUES 
  (
    1, 'Google', '', '1', '2024-08-13 18:41:07', 
    '2024-08-13 18:41:07'
  ), 
  (
    2, 'Facebook', '', '1', '2024-08-13 18:41:07', 
    '2024-08-13 18:41:07'
  ), 
  (
    3, 'Twitter', '', '1', '2024-08-13 18:41:07', 
    '2024-08-13 18:41:07'
  ), 
  (
    4, 'Linkedin', '', '1', '2024-08-13 18:41:07', 
    '2024-08-13 18:41:07'
  ), 
  (
    5, 'Youtube', '', '1', '2024-08-13 18:41:07', 
    '2024-08-13 18:41:07'
  ), 
  (
    6, 'OpenAI', '', '1', '2024-08-13 18:41:07', 
    '2024-08-13 18:41:07'
  ), 
  (
    7, 'Instagram', '', '1', '2024-08-13 18:41:07', 
    '2024-08-13 18:41:07'
  ), 
  (
    8, 'Meta', '', '1', '2024-08-13 18:41:07', 
    '2024-08-13 18:41:07'
  );
CREATE TABLE `website_partner_logo_languages` (
  `id` bigint UNSIGNED NOT NULL, 
  `website_partner_logo_id` bigint UNSIGNED NOT NULL, 
  `lang` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `website_small_titles` (
  `id` bigint UNSIGNED NOT NULL, 
  `section` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `image` text COLLATE utf8mb4_unicode_ci NOT NULL, 
  `status` enum('0', '1') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1', 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
INSERT INTO `website_small_titles` (
  `id`, `section`, `title`, `image`, 
  `status`, `created_at`, `updated_at`
) 
VALUES 
  (
    1, 'Hero Section', 'Meta Compliant Software', 
    '{\"storage\":\"local\",\"original_image\":\"images/seeder/meta-icon.svg\"}', 
    '1', '2025-05-18 17:06:43', '2025-05-18 17:06:43'
  ), 
  (
    2, 'Features Section', 'Features', 
    '{\"storage\":\"local\",\"original_image\":\"images/seeder/advantage-icon.svg\"}', 
    '1', '2025-05-18 17:06:43', '2025-05-18 17:06:43'
  ), 
  (
    3, 'Advantages Section', 'Advantages', 
    '{\"storage\":\"local\",\"original_image\":\"images/seeder/advantage-icon.svg\"}', 
    '1', '2025-05-18 17:06:43', '2025-05-18 17:06:43'
  ), 
  (
    4, 'Chat Flow Section', 'Chat Flows', 
    '{\"storage\":\"local\",\"original_image\":\"images/seeder/flow-icon.svg\"}', 
    '1', '2025-05-18 17:06:43', '2025-05-18 17:06:43'
  ), 
  (
    5, 'Pricing Section', 'Pricing', '{\"storage\":\"local\",\"original_image\":\"images/seeder/faq-icon.svg\"}', 
    '1', '2025-05-18 17:06:43', '2025-05-18 17:06:43'
  ), 
  (
    6, 'FAQ Section', 'FAQ', '{\"storage\":\"local\",\"original_image\":\"images/seeder/faq-icon.svg\"}', 
    '1', '2025-05-18 17:06:43', '2025-05-18 17:06:43'
  );
CREATE TABLE `website_small_title_languages` (
  `id` bigint UNSIGNED NOT NULL, 
  `website_small_title_id` bigint UNSIGNED NOT NULL DEFAULT '1', 
  `lang` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `section` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
INSERT INTO `website_small_title_languages` (
  `id`, `website_small_title_id`, `lang`, 
  `section`, `title`, `created_at`, 
  `updated_at`
) 
VALUES 
  (
    1, 1, 'en', 'Hero Section', 'Meta Compliant Software', 
    '2025-05-18 17:06:43', '2025-05-18 17:06:43'
  ), 
  (
    2, 2, 'en', 'Features Section', 'Features', 
    '2025-05-18 17:06:43', '2025-05-18 17:06:43'
  ), 
  (
    3, 3, 'en', 'Advantages Section', 'Advantages', 
    '2025-05-18 17:06:43', '2025-05-18 17:06:43'
  ), 
  (
    4, 4, 'en', 'Chat Flow Section', 'Chat Flows', 
    '2025-05-18 17:06:43', '2025-05-18 17:06:43'
  ), 
  (
    5, 5, 'en', 'Pricing Section', 'Pricing', 
    '2025-05-18 17:06:43', '2025-05-18 17:06:43'
  ), 
  (
    6, 6, 'en', 'FAQ Section', 'FAQ', '2025-05-18 17:06:43', 
    '2025-05-18 17:06:43'
  );
CREATE TABLE `website_stories` (
  `id` bigint UNSIGNED NOT NULL, 
  `description` longtext COLLATE utf8mb4_unicode_ci NOT NULL, 
  `image` text COLLATE utf8mb4_unicode_ci NOT NULL, 
  `status` enum('0', '1') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1', 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
INSERT INTO `website_stories` (
  `id`, `description`, `image`, `status`, 
  `created_at`, `updated_at`
) 
VALUES 
  (
    1, '', '', '1', '2024-08-13 18:41:07', 
    '2024-08-13 18:41:07'
  ), 
  (
    2, '', '', '1', '2024-08-13 18:41:07', 
    '2024-08-13 18:41:07'
  ), 
  (
    3, '', '', '1', '2024-08-13 18:41:07', 
    '2024-08-13 18:41:07'
  );
CREATE TABLE `website_story_languages` (
  `id` bigint UNSIGNED NOT NULL, 
  `website_story_id` bigint UNSIGNED NOT NULL, 
  `lang` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `description` longtext COLLATE utf8mb4_unicode_ci NOT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
INSERT INTO `website_story_languages` (
  `id`, `website_story_id`, `lang`, 
  `description`, `created_at`, `updated_at`
) 
VALUES 
  (
    1, 1, 'en', 'Got 10X sales within a week by reaching out to 10,000 potential clients on WhatsApp and Telegram', 
    '2024-08-13 18:41:07', '2024-08-13 18:41:07'
  ), 
  (
    2, 2, 'en', 'SaleBot bulk sender helped me expand my network on WhatsApp, leading to a significant boost in my subscriber base', 
    '2024-08-13 18:41:07', '2024-08-13 18:41:07'
  ), 
  (
    3, 3, 'en', 'With SaleBot assistance, I effortlessly sent updates and promotions to my customers on WhatsApp and Telegram, driving 95% engagement and repeat purchases', 
    '2024-08-13 18:41:07', '2024-08-13 18:41:07'
  );
CREATE TABLE `website_subscribers` (
  `id` bigint UNSIGNED NOT NULL, 
  `email` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '0 inactive, 1 active', 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `website_testimonials` (
  `id` bigint UNSIGNED NOT NULL, 
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `title` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `designation` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `description` longtext COLLATE utf8mb4_unicode_ci, 
  `media_id` bigint UNSIGNED DEFAULT NULL, 
  `image` text COLLATE utf8mb4_unicode_ci, 
  `rating` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL, 
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '0 inactive, 1 active', 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `website_title_subtitle_languages` (
  `id` bigint UNSIGNED NOT NULL, `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
CREATE TABLE `website_unique_features` (
  `id` bigint UNSIGNED NOT NULL, 
  `icon` text COLLATE utf8mb4_unicode_ci NOT NULL, 
  `image` text COLLATE utf8mb4_unicode_ci NOT NULL, 
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `description` text COLLATE utf8mb4_unicode_ci, 
  `status` enum('0', '1') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1', 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
INSERT INTO `website_unique_features` (
  `id`, `icon`, `image`, `title`, `description`, 
  `status`, `created_at`, `updated_at`
) 
VALUES 
  (
    1, '', '', 'User-Friendly Interface to Easy Use', 
    'Experience seamless navigation with our robust UI/UX design, made for effortless user interaction.en', 
    '1', '2024-08-13 18:41:07', '2024-08-13 18:41:07'
  ), 
  (
    2, '', '', 'User-Friendly Interface to Easy Use', 
    'Experience seamless navigation with our robust UI/UX design, made for effortless user interaction.en', 
    '1', '2024-08-13 18:41:07', '2024-08-13 18:41:07'
  ), 
  (
    3, '', '', 'User-Friendly Interface to Easy Use', 
    'Experience seamless navigation with our robust UI/UX design, made for effortless user interaction.en', 
    '1', '2024-08-13 18:41:07', '2024-08-13 18:41:07'
  ), 
  (
    4, '', '', 'User-Friendly Interface to Easy Use', 
    'Experience seamless navigation with our robust UI/UX design, made for effortless user interaction.en', 
    '1', '2024-08-13 18:41:07', '2024-08-13 18:41:07'
  ), 
  (
    5, '', '', 'User-Friendly Interface to Easy Use', 
    'Experience seamless navigation with our robust UI/UX design, made for effortless user interaction.en', 
    '1', '2024-08-13 18:41:07', '2024-08-13 18:41:07'
  );
CREATE TABLE `website_unique_feature_languages` (
  `id` bigint UNSIGNED NOT NULL, 
  `website_unique_feature_id` bigint UNSIGNED NOT NULL, 
  `lang` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `description` text COLLATE utf8mb4_unicode_ci, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
INSERT INTO `website_unique_feature_languages` (
  `id`, `website_unique_feature_id`, 
  `lang`, `title`, `description`, `created_at`, 
  `updated_at`
) 
VALUES 
  (
    1, 1, 'en', 'User-Friendly Interface to Easy Use', 
    'Experience seamless navigation with our robust UI/UX design, made for effortless user interaction.en', 
    '2024-08-13 18:41:07', '2024-08-13 18:41:07'
  ), 
  (
    2, 2, 'en', 'User-Friendly Interface to Easy Use', 
    'Experience seamless navigation with our robust UI/UX design, made for effortless user interaction.en', 
    '2024-08-13 18:41:07', '2024-08-13 18:41:07'
  ), 
  (
    3, 3, 'en', 'User-Friendly Interface to Easy Use', 
    'Experience seamless navigation with our robust UI/UX design, made for effortless user interaction.en', 
    '2024-08-13 18:41:07', '2024-08-13 18:41:07'
  ), 
  (
    4, 4, 'en', 'User-Friendly Interface to Easy Use', 
    'Experience seamless navigation with our robust UI/UX design, made for effortless user interaction.en', 
    '2024-08-13 18:41:07', '2024-08-13 18:41:07'
  ), 
  (
    5, 5, 'en', 'User-Friendly Interface to Easy Use', 
    'Experience seamless navigation with our robust UI/UX design, made for effortless user interaction.en', 
    '2024-08-13 18:41:07', '2024-08-13 18:41:07'
  );
CREATE TABLE `website_use_case_languages` (
  `id` bigint UNSIGNED NOT NULL, 
  `use_case_id` bigint UNSIGNED NOT NULL, 
  `lang` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL, 
  `description` longtext COLLATE utf8mb4_unicode_ci NOT NULL, 
  `created_at` timestamp NULL DEFAULT NULL, 
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
INSERT INTO `website_use_case_languages` (
  `id`, `use_case_id`, `lang`, `title`, 
  `description`, `created_at`, `updated_at`
) 
VALUES 
  (
    1, 1, 'en', 'Retargetting', '[\"Retarget your existing customers\"]', 
    '2025-05-18 17:06:43', '2025-05-18 17:06:43'
  ), 
  (
    2, 2, 'en', 'Founders', '[\"Reach more people & create awareness\"]', 
    '2025-05-18 17:06:43', '2025-05-18 17:06:43'
  ), 
  (
    3, 3, 'en', 'Influencers', '[\"Build strong community and sale\"]', 
    '2025-05-18 17:06:43', '2025-05-18 17:06:43'
  ), 
  (
    4, 4, 'en', 'Ecommerce stores', '[\"Scale sales by mass marketing\"]', 
    '2025-05-18 17:06:43', '2025-05-18 17:06:43'
  ), 
  (
    5, 5, 'en', 'Youtubers', '[\"Increase your video views\"]', 
    '2025-05-18 17:06:43', '2025-05-18 17:06:43'
  ), 
  (
    6, 6, 'en', 'Digital sellers', '[\"Sell any digital goods\"]', 
    '2025-05-18 17:06:43', '2025-05-18 17:06:43'
  ), 
  (
    7, 7, 'en', 'Facebook sellers', '[\"Retarget your factbook customer\"]', 
    '2025-05-18 17:06:43', '2025-05-18 17:06:43'
  ), 
  (
    8, 8, 'en', 'SME', '[\"Reach out & start getting first customers\"]', 
    '2025-05-18 17:06:43', '2025-05-18 17:06:43'
  ), 
  (
    9, 9, 'en', 'Enterprises', '[\"Mass marketing and grow on scale\"]', 
    '2025-05-18 17:06:43', '2025-05-18 17:06:43'
  ), 
  (
    10, 10, 'en', 'Marketers', '[\"Run marketing campaigns for your agency\"]', 
    '2025-05-18 17:06:43', '2025-05-18 17:06:43'
  ), 
  (
    11, 11, 'en', 'Coaches', '[\"Sell e-book or courses\"]', 
    '2025-05-18 17:06:43', '2025-05-18 17:06:43'
  ), 
  (
    12, 12, 'en', 'Hotels', '[\"Run promotion on off season for guests\"]', 
    '2025-05-18 17:06:43', '2025-05-18 17:06:43'
  ), 
  (
    13, 13, 'en', 'Restaurants', '[\"Offer coupons for growing sales\"]', 
    '2025-05-18 17:06:43', '2025-05-18 17:06:43'
  ), 
  (
    14, 14, 'en', 'Flight booking', '[\"Sell tickets promoting offers\"]', 
    '2025-05-18 17:06:43', '2025-05-18 17:06:43'
  ), 
  (
    15, 15, 'en', 'SAAS products', '[\"Launch promotion or get early adopters\"]', 
    '2025-05-18 17:06:43', '2025-05-18 17:06:43'
  ), 
  (
    16, 16, 'en', 'Consultation service', 
    '[\"Reachout personally and provide services\"]', 
    '2025-05-18 17:06:43', '2025-05-18 17:06:43'
  ), 
  (
    17, 17, 'en', 'Ride sharing', '[\"Run promotional offers to retain customers\"]', 
    '2025-05-18 17:06:43', '2025-05-18 17:06:43'
  ), 
  (
    18, 18, 'en', 'And More', '[\"Use SaleBot for any and every use cases\"]', 
    '2025-05-18 17:06:43', '2025-05-18 17:06:43'
  );
ALTER TABLE 
  `activity_logs` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `addons` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `api_keys` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `api_key_languages` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `bot_groups` 
ADD 
  PRIMARY KEY (`id`), 
ADD 
  UNIQUE KEY `bot_groups_supergroup_subscriber_id_unique` (`supergroup_subscriber_id`), 
ADD 
  KEY `bot_groups_client_id_foreign` (`client_id`), 
ADD 
  KEY `bot_groups_created_by_foreign` (`created_by`), 
ADD 
  KEY `bot_groups_updated_by_foreign` (`updated_by`);
ALTER TABLE 
  `bot_replies` 
ADD 
  PRIMARY KEY (`id`), 
ADD 
  UNIQUE KEY `bot_replies_name_client_id_unique` (`name`, `client_id`), 
ADD 
  KEY `bot_replies_client_id_foreign` (`client_id`), 
ADD 
  KEY `bot_replies_created_by_foreign` (`created_by`), 
ADD 
  KEY `bot_replies_updated_by_foreign` (`updated_by`);
ALTER TABLE 
  `bot_replie_templates` 
ADD 
  PRIMARY KEY (`id`), 
ADD 
  KEY `bot_replie_templates_bot_reply_id_foreign` (`bot_reply_id`), 
ADD 
  KEY `bot_replie_templates_template_id_foreign` (`template_id`), 
ADD 
  KEY `bot_replie_templates_created_by_foreign` (`created_by`), 
ADD 
  KEY `bot_replie_templates_updated_by_foreign` (`updated_by`);
ALTER TABLE 
  `bot_reply_error_logs` 
ADD 
  PRIMARY KEY (`id`), 
ADD 
  KEY `bot_reply_error_logs_flow_id_foreign` (`flow_id`), 
ADD 
  KEY `bot_reply_error_logs_message_id_foreign` (`message_id`), 
ADD 
  KEY `bot_reply_error_logs_contact_id_foreign` (`contact_id`);
ALTER TABLE 
  `campaigns` 
ADD 
  PRIMARY KEY (`id`), 
ADD 
  KEY `campaigns_template_id_foreign` (`template_id`), 
ADD 
  KEY `campaigns_contact_list_id_foreign` (`contact_list_id`), 
ADD 
  KEY `campaigns_segment_id_foreign` (`segment_id`), 
ADD 
  KEY `campaigns_client_id_foreign` (`client_id`), 
ADD 
  KEY `campaigns_created_by_foreign` (`created_by`), 
ADD 
  KEY `campaigns_updated_by_foreign` (`updated_by`), 
ADD 
  KEY `campaigns_client_setting_id_foreign` (`client_setting_id`);
ALTER TABLE 
  `cities` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `clients` 
ADD 
  PRIMARY KEY (`id`), 
ADD 
  UNIQUE KEY `clients_webhook_verify_token_unique` (`webhook_verify_token`), 
ADD 
  UNIQUE KEY `clients_api_key_unique` (`api_key`);
ALTER TABLE 
  `client_settings` 
ADD 
  PRIMARY KEY (`id`), 
ADD 
  KEY `client_settings_client_id_foreign` (`client_id`), 
ADD 
  KEY `client_settings_user_id_foreign` (`user_id`), 
ADD 
  KEY `client_settings_created_by_foreign` (`created_by`), 
ADD 
  KEY `client_settings_updated_by_foreign` (`updated_by`);
ALTER TABLE 
  `client_setting_details` 
ADD 
  PRIMARY KEY (`id`), 
ADD 
  KEY `client_setting_details_client_setting_id_foreign` (`client_setting_id`);
ALTER TABLE 
  `client_staff` 
ADD 
  PRIMARY KEY (`id`), 
ADD 
  KEY `client_staff_user_id_foreign` (`user_id`), 
ADD 
  KEY `client_staff_client_id_foreign` (`client_id`);
ALTER TABLE 
  `client_tags` 
ADD 
  PRIMARY KEY (`id`), 
ADD 
  KEY `client_tags_client_id_foreign` (`client_id`), 
ADD 
  KEY `client_tags_created_by_foreign` (`created_by`), 
ADD 
  KEY `client_tags_updated_by_foreign` (`updated_by`);
ALTER TABLE 
  `contacts` 
ADD 
  PRIMARY KEY (`id`), 
ADD 
  UNIQUE KEY `contacts_email_client_id_unique` (`email`, `client_id`), 
ADD 
  UNIQUE KEY `contacts_phone_client_unique` (`phone`, `client_id`), 
ADD 
  KEY `contacts_country_id_foreign` (`country_id`), 
ADD 
  KEY `contacts_client_id_foreign` (`client_id`), 
ADD 
  KEY `contacts_created_by_foreign` (`created_by`), 
ADD 
  KEY `contacts_updated_by_foreign` (`updated_by`), 
ADD 
  KEY `contacts_client_setting_id_foreign` (`client_setting_id`);
ALTER TABLE 
  `contacts_flows` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `contacts_lists` 
ADD 
  PRIMARY KEY (`id`), 
ADD 
  KEY `contacts_lists_created_by_foreign` (`created_by`), 
ADD 
  KEY `contacts_lists_updated_by_foreign` (`updated_by`);
ALTER TABLE 
  `contact_attributes` 
ADD 
  PRIMARY KEY (`id`), 
ADD 
  KEY `contact_attributes_client_id_foreign` (`client_id`);
ALTER TABLE 
  `contact_attribute_values` 
ADD 
  PRIMARY KEY (`id`), 
ADD 
  KEY `contact_attribute_values_contact_id_foreign` (`contact_id`), 
ADD 
  KEY `contact_attribute_values_attribute_id_foreign` (`attribute_id`);
ALTER TABLE 
  `contact_flow_states` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `contact_notes` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `contact_relation_lists` 
ADD 
  PRIMARY KEY (`id`), 
ADD 
  KEY `contact_relation_lists_contact_id_foreign` (`contact_id`), 
ADD 
  KEY `contact_relation_lists_contact_list_id_foreign` (`contact_list_id`);
ALTER TABLE 
  `contact_relation_segments` 
ADD 
  PRIMARY KEY (`id`), 
ADD 
  KEY `contact_relation_segments_contact_id_foreign` (`contact_id`), 
ADD 
  KEY `contact_relation_segments_segment_id_foreign` (`segment_id`);
ALTER TABLE 
  `contact_tags` 
ADD 
  PRIMARY KEY (`id`), 
ADD 
  KEY `contact_tags_tag_id_foreign` (`tag_id`);
ALTER TABLE 
  `conversations` 
ADD 
  PRIMARY KEY (`id`), 
ADD 
  KEY `conversations_contact_id_foreign` (`contact_id`), 
ADD 
  KEY `conversations_client_id_foreign` (`client_id`), 
ADD 
  KEY `conversations_created_by_foreign` (`created_by`), 
ADD 
  KEY `conversations_updated_by_foreign` (`updated_by`);
ALTER TABLE 
  `countries` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `currencies` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `custom_notifications` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `departments` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `department_languages` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `email_templates` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `email_verifications` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `failed_jobs` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `faqs` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `faq_languages` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `flag_icons` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `flows` 
ADD 
  PRIMARY KEY (`id`), 
ADD 
  KEY `flows_contact_list_id_foreign` (`contact_list_id`), 
ADD 
  KEY `flows_segment_id_foreign` (`segment_id`), 
ADD 
  KEY `flows_exclude_list_id_foreign` (`exclude_list_id`), 
ADD 
  KEY `flows_exclude_segment_id_foreign` (`exclude_segment_id`);
ALTER TABLE 
  `flow_builder_files` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `flow_edges` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `flow_nodes` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `group_subscribers` 
ADD 
  PRIMARY KEY (`id`), 
ADD 
  UNIQUE KEY `group_subscribers_group_subscriber_id_unique` (`group_subscriber_id`), 
ADD 
  KEY `group_subscribers_client_id_foreign` (`client_id`), 
ADD 
  KEY `group_subscribers_created_by_foreign` (`created_by`), 
ADD 
  KEY `group_subscribers_updated_by_foreign` (`updated_by`), 
ADD 
  KEY `group_subscribers_client_setting_id_foreign` (`client_setting_id`);
ALTER TABLE 
  `languages` 
ADD 
  PRIMARY KEY (`id`), 
ADD 
  UNIQUE KEY `languages_locale_unique` (`locale`), 
ADD 
  KEY `languages_name_index` (`name`);
ALTER TABLE 
  `messages` 
ADD 
  PRIMARY KEY (`id`), 
ADD 
  UNIQUE KEY `unique_message_client` (`message_id`, `client_id`), 
ADD 
  KEY `messages_contact_id_foreign` (`contact_id`), 
ADD 
  KEY `messages_conversation_id_foreign` (`conversation_id`), 
ADD 
  KEY `messages_client_id_foreign` (`client_id`), 
ADD 
  KEY `messages_campaign_id_foreign` (`campaign_id`), 
ADD 
  KEY `messages_created_by_foreign` (`created_by`), 
ADD 
  KEY `messages_updated_by_foreign` (`updated_by`), 
ADD 
  KEY `messages_template_id_foreign` (`template_id`);
ALTER TABLE 
  `migrations` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `notifications` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `offline_methods` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `offline_method_languages` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `one_signal_tokens` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `pages` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `page_languages` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `password_requests` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `password_resets` 
ADD 
  PRIMARY KEY (`email`);
ALTER TABLE 
  `payment_methods` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `permissions` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `personal_access_tokens` 
ADD 
  PRIMARY KEY (`id`), 
ADD 
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`), 
ADD 
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (
    `tokenable_type`, `tokenable_id`
  );
ALTER TABLE 
  `phone_verifications` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `plans` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `plan_credentials` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `roles` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `segments` 
ADD 
  PRIMARY KEY (`id`), 
ADD 
  KEY `segments_client_id_foreign` (`client_id`), 
ADD 
  KEY `segments_created_by_foreign` (`created_by`), 
ADD 
  KEY `segments_updated_by_foreign` (`updated_by`);
ALTER TABLE 
  `settings` 
ADD 
  PRIMARY KEY (`id`), 
ADD 
  KEY `settings_title_index` (`title`);
ALTER TABLE 
  `stripe_sessions` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `subscriptions` 
ADD 
  PRIMARY KEY (`id`), 
ADD 
  KEY `subscriptions_client_id_foreign` (`client_id`);
ALTER TABLE 
  `subscription_transaction_logs` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `templates` 
ADD 
  PRIMARY KEY (`id`), 
ADD 
  KEY `templates_client_id_foreign` (`client_id`), 
ADD 
  KEY `templates_created_by_foreign` (`created_by`), 
ADD 
  KEY `templates_updated_by_foreign` (`updated_by`), 
ADD 
  KEY `templates_client_setting_id_foreign` (`client_setting_id`);
ALTER TABLE 
  `testimonial_languages` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `tickets` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `ticket_replies` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `timezones` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `users` 
ADD 
  PRIMARY KEY (`id`), 
ADD 
  UNIQUE KEY `users_email_unique` (`email`);
ALTER TABLE 
  `use_cases` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `website_advantages` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `website_advantage_languages` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `website_c_t_a_languages` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `website_features` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `website_feature_languages` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `website_flow_builders` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `website_flow_builder_languages` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `website_highlighted_features` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `website_highlighted_feature_languages` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `website_nav_mores` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `website_nav_more_languages` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `website_partner_logos` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `website_partner_logo_languages` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `website_small_titles` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `website_small_title_languages` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `website_stories` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `website_story_languages` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `website_subscribers` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `website_testimonials` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `website_title_subtitle_languages` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `website_unique_features` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `website_unique_feature_languages` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `website_use_case_languages` 
ADD 
  PRIMARY KEY (`id`);
ALTER TABLE 
  `activity_logs` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, 
  AUTO_INCREMENT = 17;
ALTER TABLE 
  `addons` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `api_keys` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `api_key_languages` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `bot_groups` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `bot_replies` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `bot_replie_templates` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `bot_reply_error_logs` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `campaigns` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `cities` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `clients` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, 
  AUTO_INCREMENT = 4;
ALTER TABLE 
  `client_settings` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `client_setting_details` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `client_staff` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, 
  AUTO_INCREMENT = 4;
ALTER TABLE 
  `client_tags` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `contacts` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `contacts_flows` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `contacts_lists` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `contact_attributes` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `contact_attribute_values` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `contact_flow_states` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `contact_notes` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `contact_relation_lists` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `contact_relation_segments` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `contact_tags` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `conversations` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `countries` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, 
  AUTO_INCREMENT = 251;
ALTER TABLE 
  `currencies` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, 
  AUTO_INCREMENT = 3;
ALTER TABLE 
  `custom_notifications` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `departments` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, 
  AUTO_INCREMENT = 2;
ALTER TABLE 
  `department_languages` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `email_templates` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, 
  AUTO_INCREMENT = 6;
ALTER TABLE 
  `email_verifications` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `failed_jobs` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `faqs` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `faq_languages` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `flag_icons` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, 
  AUTO_INCREMENT = 241;
ALTER TABLE 
  `flows` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, 
  AUTO_INCREMENT = 3;
ALTER TABLE 
  `flow_builder_files` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, 
  AUTO_INCREMENT = 2;
ALTER TABLE 
  `flow_edges` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, 
  AUTO_INCREMENT = 6;
ALTER TABLE 
  `flow_nodes` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `group_subscribers` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `languages` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, 
  AUTO_INCREMENT = 2;
ALTER TABLE 
  `messages` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `migrations` MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, 
  AUTO_INCREMENT = 208;
ALTER TABLE 
  `notifications` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, 
  AUTO_INCREMENT = 4;
ALTER TABLE 
  `offline_methods` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `offline_method_languages` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `one_signal_tokens` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `pages` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `page_languages` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `password_requests` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `payment_methods` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `permissions` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, 
  AUTO_INCREMENT = 28;
ALTER TABLE 
  `personal_access_tokens` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `phone_verifications` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `plans` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, 
  AUTO_INCREMENT = 5;
ALTER TABLE 
  `plan_credentials` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, 
  AUTO_INCREMENT = 7;
ALTER TABLE 
  `roles` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, 
  AUTO_INCREMENT = 4;
ALTER TABLE 
  `segments` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `settings` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, 
  AUTO_INCREMENT = 117;
ALTER TABLE 
  `stripe_sessions` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `subscriptions` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, 
  AUTO_INCREMENT = 4;
ALTER TABLE 
  `subscription_transaction_logs` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, 
  AUTO_INCREMENT = 4;
ALTER TABLE 
  `templates` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `testimonial_languages` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `tickets` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `ticket_replies` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `timezones` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, 
  AUTO_INCREMENT = 419;
ALTER TABLE 
  `users` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `use_cases` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, 
  AUTO_INCREMENT = 19;
ALTER TABLE 
  `website_advantages` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `website_advantage_languages` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `website_c_t_a_languages` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `website_features` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, 
  AUTO_INCREMENT = 2;
ALTER TABLE 
  `website_feature_languages` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `website_flow_builders` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, 
  AUTO_INCREMENT = 2;
ALTER TABLE 
  `website_flow_builder_languages` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, 
  AUTO_INCREMENT = 2;
ALTER TABLE 
  `website_highlighted_features` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `website_highlighted_feature_languages` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `website_nav_mores` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, 
  AUTO_INCREMENT = 8;
ALTER TABLE 
  `website_nav_more_languages` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, 
  AUTO_INCREMENT = 8;
ALTER TABLE 
  `website_partner_logos` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, 
  AUTO_INCREMENT = 9;
ALTER TABLE 
  `website_partner_logo_languages` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `website_small_titles` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, 
  AUTO_INCREMENT = 7;
ALTER TABLE 
  `website_small_title_languages` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, 
  AUTO_INCREMENT = 7;
ALTER TABLE 
  `website_stories` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, 
  AUTO_INCREMENT = 4;
ALTER TABLE 
  `website_story_languages` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, 
  AUTO_INCREMENT = 4;
ALTER TABLE 
  `website_subscribers` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `website_testimonials` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `website_title_subtitle_languages` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
ALTER TABLE 
  `website_unique_features` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, 
  AUTO_INCREMENT = 6;
ALTER TABLE 
  `website_unique_feature_languages` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, 
  AUTO_INCREMENT = 6;
ALTER TABLE 
  `website_use_case_languages` MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, 
  AUTO_INCREMENT = 19;
ALTER TABLE 
  `bot_groups` 
ADD 
  CONSTRAINT `bot_groups_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE 
SET 
  NULL, 
ADD 
  CONSTRAINT `bot_groups_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE 
SET 
  NULL, 
ADD 
  CONSTRAINT `bot_groups_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE 
SET 
  NULL;
ALTER TABLE 
  `bot_replies` 
ADD 
  CONSTRAINT `bot_replies_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE, 
ADD 
  CONSTRAINT `bot_replies_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE 
SET 
  NULL, 
ADD 
  CONSTRAINT `bot_replies_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE 
SET 
  NULL;
ALTER TABLE 
  `bot_replie_templates` 
ADD 
  CONSTRAINT `bot_replie_templates_bot_reply_id_foreign` FOREIGN KEY (`bot_reply_id`) REFERENCES `bot_replies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE, 
ADD 
  CONSTRAINT `bot_replie_templates_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE 
SET 
  NULL, 
ADD 
  CONSTRAINT `bot_replie_templates_template_id_foreign` FOREIGN KEY (`template_id`) REFERENCES `templates` (`id`) ON DELETE CASCADE ON UPDATE 
SET 
  NULL, 
ADD 
  CONSTRAINT `bot_replie_templates_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE 
SET 
  NULL;
ALTER TABLE 
  `bot_reply_error_logs` 
ADD 
  CONSTRAINT `bot_reply_error_logs_contact_id_foreign` FOREIGN KEY (`contact_id`) REFERENCES `contacts` (`id`) ON DELETE CASCADE, 
ADD 
  CONSTRAINT `bot_reply_error_logs_flow_id_foreign` FOREIGN KEY (`flow_id`) REFERENCES `flows` (`id`) ON DELETE CASCADE, 
ADD 
  CONSTRAINT `bot_reply_error_logs_message_id_foreign` FOREIGN KEY (`message_id`) REFERENCES `messages` (`id`) ON DELETE CASCADE;
ALTER TABLE 
  `campaigns` 
ADD 
  CONSTRAINT `campaigns_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE, 
ADD 
  CONSTRAINT `campaigns_client_setting_id_foreign` FOREIGN KEY (`client_setting_id`) REFERENCES `client_settings` (`id`) ON DELETE CASCADE, 
ADD 
  CONSTRAINT `campaigns_contact_list_id_foreign` FOREIGN KEY (`contact_list_id`) REFERENCES `contacts_lists` (`id`) ON DELETE CASCADE ON UPDATE CASCADE, 
ADD 
  CONSTRAINT `campaigns_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE 
SET 
  NULL, 
ADD 
  CONSTRAINT `campaigns_segment_id_foreign` FOREIGN KEY (`segment_id`) REFERENCES `segments` (`id`) ON DELETE CASCADE ON UPDATE 
SET 
  NULL, 
ADD 
  CONSTRAINT `campaigns_template_id_foreign` FOREIGN KEY (`template_id`) REFERENCES `templates` (`id`) ON DELETE CASCADE ON UPDATE 
SET 
  NULL, 
ADD 
  CONSTRAINT `campaigns_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE 
SET 
  NULL;
ALTER TABLE 
  `client_settings` 
ADD 
  CONSTRAINT `client_settings_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE 
SET 
  NULL, 
ADD 
  CONSTRAINT `client_settings_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE 
SET 
  NULL, 
ADD 
  CONSTRAINT `client_settings_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE 
SET 
  NULL, 
ADD 
  CONSTRAINT `client_settings_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE 
SET 
  NULL;
ALTER TABLE 
  `client_setting_details` 
ADD 
  CONSTRAINT `client_setting_details_client_setting_id_foreign` FOREIGN KEY (`client_setting_id`) REFERENCES `client_settings` (`id`) ON DELETE CASCADE;
ALTER TABLE 
  `client_staff` 
ADD 
  CONSTRAINT `client_staff_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE 
SET 
  NULL, 
ADD 
  CONSTRAINT `client_staff_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE 
SET 
  NULL;
ALTER TABLE 
  `client_tags` 
ADD 
  CONSTRAINT `client_tags_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE 
SET 
  NULL, 
ADD 
  CONSTRAINT `client_tags_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE 
SET 
  NULL, 
ADD 
  CONSTRAINT `client_tags_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE 
SET 
  NULL;
ALTER TABLE 
  `contacts` 
ADD 
  CONSTRAINT `contacts_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE, 
ADD 
  CONSTRAINT `contacts_client_setting_id_foreign` FOREIGN KEY (`client_setting_id`) REFERENCES `client_settings` (`id`) ON DELETE CASCADE, 
ADD 
  CONSTRAINT `contacts_country_id_foreign` FOREIGN KEY (`country_id`) REFERENCES `countries` (`id`) ON DELETE CASCADE ON UPDATE CASCADE, 
ADD 
  CONSTRAINT `contacts_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE 
SET 
  NULL, 
ADD 
  CONSTRAINT `contacts_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE 
SET 
  NULL;
ALTER TABLE 
  `contacts_lists` 
ADD 
  CONSTRAINT `contacts_lists_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE 
SET 
  NULL, 
ADD 
  CONSTRAINT `contacts_lists_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE 
SET 
  NULL;
ALTER TABLE 
  `contact_attributes` 
ADD 
  CONSTRAINT `contact_attributes_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE 
  `contact_attribute_values` 
ADD 
  CONSTRAINT `contact_attribute_values_attribute_id_foreign` FOREIGN KEY (`attribute_id`) REFERENCES `contact_attributes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE, 
ADD 
  CONSTRAINT `contact_attribute_values_contact_id_foreign` FOREIGN KEY (`contact_id`) REFERENCES `contacts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE 
  `contact_relation_lists` 
ADD 
  CONSTRAINT `contact_relation_lists_contact_id_foreign` FOREIGN KEY (`contact_id`) REFERENCES `contacts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE, 
ADD 
  CONSTRAINT `contact_relation_lists_contact_list_id_foreign` FOREIGN KEY (`contact_list_id`) REFERENCES `contacts_lists` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE 
  `contact_relation_segments` 
ADD 
  CONSTRAINT `contact_relation_segments_contact_id_foreign` FOREIGN KEY (`contact_id`) REFERENCES `contacts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE, 
ADD 
  CONSTRAINT `contact_relation_segments_segment_id_foreign` FOREIGN KEY (`segment_id`) REFERENCES `segments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE 
  `contact_tags` 
ADD 
  CONSTRAINT `contact_tags_tag_id_foreign` FOREIGN KEY (`tag_id`) REFERENCES `client_tags` (`id`) ON DELETE CASCADE;
ALTER TABLE 
  `conversations` 
ADD 
  CONSTRAINT `conversations_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE 
SET 
  NULL, 
ADD 
  CONSTRAINT `conversations_contact_id_foreign` FOREIGN KEY (`contact_id`) REFERENCES `contacts` (`id`) ON DELETE 
SET 
  NULL, 
ADD 
  CONSTRAINT `conversations_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE 
SET 
  NULL, 
ADD 
  CONSTRAINT `conversations_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE 
SET 
  NULL;
ALTER TABLE 
  `flows` 
ADD 
  CONSTRAINT `flows_contact_list_id_foreign` FOREIGN KEY (`contact_list_id`) REFERENCES `contacts_lists` (`id`) ON DELETE 
SET 
  NULL, 
ADD 
  CONSTRAINT `flows_exclude_list_id_foreign` FOREIGN KEY (`exclude_list_id`) REFERENCES `contacts_lists` (`id`) ON DELETE 
SET 
  NULL, 
ADD 
  CONSTRAINT `flows_exclude_segment_id_foreign` FOREIGN KEY (`exclude_segment_id`) REFERENCES `segments` (`id`) ON DELETE 
SET 
  NULL, 
ADD 
  CONSTRAINT `flows_segment_id_foreign` FOREIGN KEY (`segment_id`) REFERENCES `segments` (`id`) ON DELETE 
SET 
  NULL;
ALTER TABLE 
  `group_subscribers` 
ADD 
  CONSTRAINT `group_subscribers_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE, 
ADD 
  CONSTRAINT `group_subscribers_client_setting_id_foreign` FOREIGN KEY (`client_setting_id`) REFERENCES `client_settings` (`id`) ON DELETE CASCADE, 
ADD 
  CONSTRAINT `group_subscribers_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE 
SET 
  NULL, 
ADD 
  CONSTRAINT `group_subscribers_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE 
SET 
  NULL;
ALTER TABLE 
  `messages` 
ADD 
  CONSTRAINT `messages_campaign_id_foreign` FOREIGN KEY (`campaign_id`) REFERENCES `campaigns` (`id`) ON DELETE 
SET 
  NULL, 
ADD 
  CONSTRAINT `messages_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE 
SET 
  NULL, 
ADD 
  CONSTRAINT `messages_contact_id_foreign` FOREIGN KEY (`contact_id`) REFERENCES `contacts` (`id`) ON DELETE 
SET 
  NULL, 
ADD 
  CONSTRAINT `messages_conversation_id_foreign` FOREIGN KEY (`conversation_id`) REFERENCES `conversations` (`id`) ON DELETE 
SET 
  NULL, 
ADD 
  CONSTRAINT `messages_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE 
SET 
  NULL, 
ADD 
  CONSTRAINT `messages_template_id_foreign` FOREIGN KEY (`template_id`) REFERENCES `templates` (`id`) ON DELETE CASCADE ON UPDATE 
SET 
  NULL, 
ADD 
  CONSTRAINT `messages_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE 
SET 
  NULL;
ALTER TABLE 
  `segments` 
ADD 
  CONSTRAINT `segments_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE, 
ADD 
  CONSTRAINT `segments_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE 
SET 
  NULL, 
ADD 
  CONSTRAINT `segments_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE 
SET 
  NULL;
ALTER TABLE 
  `subscriptions` 
ADD 
  CONSTRAINT `subscriptions_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE 
  `templates` 
ADD 
  CONSTRAINT `templates_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE, 
ADD 
  CONSTRAINT `templates_client_setting_id_foreign` FOREIGN KEY (`client_setting_id`) REFERENCES `client_settings` (`id`) ON DELETE CASCADE, 
ADD 
  CONSTRAINT `templates_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE 
SET 
  NULL, 
ADD 
  CONSTRAINT `templates_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE 
SET 
  NULL;
COMMIT;
