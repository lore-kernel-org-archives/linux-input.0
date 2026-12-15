Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797328627;
	b=dp1BpN5MOb961Xcmfp3PIk0YHXGJWwZHP+BvcYAPSz+Y1JvRdbMimJNeqifzl5mkZz2H
	 B36Vf/IgIz8NnMyqYBwjrqk7S67MgGkYWf2YmFJwgrLl4omNxi3Sh6CfTrjF9dpxOk+oD
	 T9gtYpw68KhHs6WH2Fy1L9EsztQe7qojNWwy6CZbbnIYgHe3WG9dHsMdNDFC2CGgnpcCj
	 xpaVhSBj4OwfNVMZO9Ys02AEVu1egfknygd2TNtRRklSdEExji/ky2Ut2klUIJLxywc4+
	 f1IFK/sKFVF23eQQkch9diuF6XzJvcZoXI3eYbSeWT5IP+VvIakR9asTNkUu5k69XCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328627;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=0sWalBieNBgrlwGccv0aFs3Ngn1yy9j0taGvsHEn5y4=;
	b=MVc9r0a84bgtI8r6/B6ciOektaeeQ4jpEgDQmHDdAIINyt+1Dd7p/0EhOFYnwoJ9Iee6
	 DERDWLEqYjmYqQ40Eo64VgdItiHR7ROK2KAyD+zFYXhBFsT8uInyRmAezS6HN/8DOjXwt
	 RKx7mTlL8IRcQB1+e4YQIlsS18tLpjPU3+4B2L8arhzHRkzdbQ5rZ+Bocg+3SE/HPz2sM
	 ZeDVQYUwDfxYC1goNZe9+ezHxrdeR8rolnDy8sP+DbVGpgPAtiIdmpsMwX6Q8yibRKLyk
	 zICuew5tPXbMxwYkSbpxgZHDqETjux7vDysYE/uSwLzfvb6ZFd+Jarvy767c2NpRA3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NhpuOuRs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.9
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013009.outbound.protection.outlook.com [40.93.196.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65BD4606A6A9;
	Tue, 15 Dec 2026 09:57:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65BD4606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NhpuOuRs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FpcV382FiLqWzHhSrMpiahn7FDOD2NQOpab5i2jXirYrj80BGqZeUh22xpE0ocQDpFsc8aYMMWjT80j6F5sunEi5VKciT3EnNnQyzCckHNVX3eUxmR2YRabZY0xDxlltlU2YtD9VV1YSbWRUKA6o5N5NpXcTofqJHn+VmVu1AiA0NsbANkb0LR0QJmJrXqtTB1tkX/JztX92nj9NME6P9ElC0FDcHrMQaiPE5c3EPOkEwkmRB9wNBvlD3KW2VUqQbftKoLbDJohOf1m45a2UpJB8/J6kSLfBSantXyLbhlPBQeaT5pgUCAPIGRg3IY/UZzQWD7OHeUkXFs1B1xyFSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0sWalBieNBgrlwGccv0aFs3Ngn1yy9j0taGvsHEn5y4=;
 b=IbFBeqlxiNckE4h46ZZ8e496f059CeyWzQQYnD9aHCbK8L8mP8+sJ9MBGaw4tfBqFf+fZOZAXrIhHeb00r13r2HeWcWODKgscytINKZy4fOOVwkpNX9KtRFYKwNRwiiOX4k44XU/0PLyQgWNqVufmVd5s6jdsLxtjboPkShcrwYn1epbn3oMaw+gIQA/vaSKM5/ndGUcd9d5nR8waD8evg5PV94xXqulYRHnUpWOsYPm5JixBvEtFYXmI8MR0YxZo9hI4EOHpjV80OXOiOqaGYJW/SFAsDaujD+F74bvrdSly80Zd//wzEgww4LIhCxuBPWQgg6F8MmR1ifr//AG6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0sWalBieNBgrlwGccv0aFs3Ngn1yy9j0taGvsHEn5y4=;
 b=NhpuOuRsKOWihlT3Oumc4GwhJmB5SzphFulUqm6x+Uu/G7WTA5a1PrcybHhNQKeY6PGbsbUwdBOel+BvfVSz4HqqWzWEt2y2j0CGTGVVdNzNwJUs6bZK7IRzVB4q+4mrptA6jMpM8zLY2Ort74oS5oKl42/swuQoI0+PsOeVxO4vDYidaQLJkJBFybZVKBXnM3mY4w3TP47C8tduBchzUPcJnPRQLHbF73Boj8v5ZLQ38rn7Y37quTlac4oLjfHaJYO7BnBRZdcnocz3T/FvnecoXWIsyRUHLD31ajmPk+uUiF3HXlC7fjRiPgJtHxaw+kVIlsb5czu1mG/5CmBGig==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by CY8PR12MB7681.namprd12.prod.outlook.com (2603:10b6:930:84::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 09:57:03 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%6]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 09:57:03 +0000
From: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>,
	Hans de Goede <hansg@kernel.org>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Corentin Chary <corentin.chary@gmail.com>,
	"Luke D. Jones" <luke@ljones.dev>,
	Denis Benato <denis.benato@linux.dev>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	David Lee <david.lee@trailofbits.com>,
	Rong Zhang <i@rong.moe>,
	James Ye <jye836@gmail.com>,
	Armin Wolf <W_Armin@gmx.de>,
	Dominik 'Disconnect3d' Czarnota <dominik.czarnota@trailofbits.com>,
	linux-input@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-leds@vger.kernel.org,
	sashiko-reviews@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 4/5] leds: multicolor: Refuse multi_intensity writes while sysfs is disabled
Date: Tue, 15 Dec 2026 10:56:38 +0100
Message-ID: <20261215-leds-unregister-v3-4-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215-leds-unregister-v3-0-aambrozewicz@nvidia.com>
References: <20261215-leds-unregister-v3-0-aambrozewicz@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL0P290CA0006.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:5::9)
 To PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5974:EE_|CY8PR12MB7681:EE_
X-MS-Office365-Filtering-Correlation-Id: bd30e0bc-270b-4d84-6ba5-08df5a91c4ff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|23010399003|366016|22082099003|18002099003|261028144727099003|10067099003|261026140227099003|261009223027099003|261022105027099003|261022075727099003|261026121527099003|261021121427099003|261102123227099003|6133799003|56012099006|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info:
	7WzPWOSCF8WLSwSHWx8naki0Mm+wPaMF1h9dmmViXlo4rH1grRn2dVHm71W6L0whfKl51BY099Tjt/S4CNTJk+s2TijciwuO2+rr1cfMu4gG5rHvU5F7INTme9Au4ucp0HWMwwjIy7ofJuEhPqpfo+XEepPu2Pf6GdxSLLqJaL9Z0dl+bKBEPN5y87A5vEmcGKFH6Lgn0cLSF/GUT/j/fI2NGLtxxPnQ0raC0XeuUKNfo+x0MnyqBgLv8Umr8aGYGW37ZlV3tcszmq+UelDI4boPap4Dr+zmRzgHZj+61dVmt9BT2S1KFOzhnZllWwT24QapmFHHgYkS/FSfsiSAW7f8s01OWpzLKfD5Bi8f/UM8uHK3t+fEdGkveMPGXTwSK3Mi3vcDeaZpf/TwBC9poKM/Tn6JDtwCLH9hUS58KMnirtSRpoxnGwAD/QJnuxamkgY/0z92vWzLTQqKnMOAmI1QSCWwwlPqNW/foFl9fmubqhzGA8WTxDLvvAK0yPGdNT+JEmZgfaQORTpIs10bMxZydM3X8H8z7G3tb73gZg83aS+sIOZwaQ4Ec71v4J8iJjxSCRsqqd9EYcgYfXnCd/vp+U38Tt5RDWg/epBMyUuj7+fZEzfBGy2VUT3WfAtUAjpm3qhTnwJ1h5ZeuhAFZT/mcIfXMTSUnlZjk0Ic0zY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(366016)(22082099003)(18002099003)(261028144727099003)(10067099003)(261026140227099003)(261009223027099003)(261022105027099003)(261022075727099003)(261026121527099003)(261021121427099003)(261102123227099003)(6133799003)(56012099006)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?g23GpxsvnG4b4NKYjcEpVrdRyCUwGPaHQYYiwBYZNustKyovbalKmJzhOrhq?=
 =?us-ascii?Q?5YkwKtn5JrOd6s3gcNzUrorlShc5klu9/Wpgn8go5vQSvz1owJrdXFHniNNE?=
 =?us-ascii?Q?zSC1bpL8blnD7eE03oUPZiVBjFAjZGxGUe0dQHNVR8poa1SFVYDtAVvvEp/I?=
 =?us-ascii?Q?EFmcAS62VGEPrvyy5w+BFQ6SJ/MKV4lTISLshR3v/Li1P18g2KU/hF40xp36?=
 =?us-ascii?Q?TfMdRwmq+Kuwo1CLy/lOjYU7wnvrgk/jXoNgFvfwo37i2sWhkPccZKtd2Wxn?=
 =?us-ascii?Q?m1SKocoAXQfImpvnDWb6PyENVqhmvXtOsz5xcTVcS/3dmdpuEVfgpHH/tSHv?=
 =?us-ascii?Q?+b5dnEMJbuVJ9t94FG+seFjEmRH+aIjTF1g3MSujLoF2FoOLx4byPbCP8rqp?=
 =?us-ascii?Q?n5VxkdE19AIzpmiNi8KMrmfrK+8kZClgxZXruyBUllaWWzH7nNKYC0qx5uv3?=
 =?us-ascii?Q?i5xHCy+s7ijjlFcU3L9f6zcOcwI3EMMeTcrTNpIIvFAvCJomtOXWT4SX0pbz?=
 =?us-ascii?Q?LAkGzae5Sp/SreW9DKYwqvml4MmIK279Gxxn6+UECtJ3gCSMUUG6k4iSxSiv?=
 =?us-ascii?Q?klQl4CeyFrRkjvAwc4atC3jbfgDN0CT/Ek84ikwQdjO6/9/2PYpUJApoHJ9/?=
 =?us-ascii?Q?X4XPaKsGIBLApDBTYDLP42Z6K7GXW0IDXwJsNkuCAEEyV87tROFEAbOaAHsz?=
 =?us-ascii?Q?3WMEdDFvb9qsYZl+T/8uT7yFVWgEEesLK+SoXUtrSlDd8gq4UmpdNVFJeEpO?=
 =?us-ascii?Q?2eJhdZlWey2+ceIZW8+CiDR+lTMcwarGKZQQ71o/o3LDiOQTJJwBD/KA0QKc?=
 =?us-ascii?Q?42p9xowbDpkvHMgphDSHWkASSbEDybPj55xNcaBaJ+auojkSRjAJ5go5cGXR?=
 =?us-ascii?Q?BCoL4xIsXRNIjjdHUs8Dri0I+2kx06I9XqXtVxQ7WCj/bM/uubxObVBC9psB?=
 =?us-ascii?Q?OgHNmdF+0rabgDWEJWzN2eHRY7H3OB0xGzmgeRhbn+QQGVgwvtQrqaA6h85h?=
 =?us-ascii?Q?1rdFBaegIvmZUSbRyAdwcihNPF8N49szzADCs4tgGsf4FgmfOwlsKxRdj9Rh?=
 =?us-ascii?Q?Qy6gVRvmAjxzF9OYm+/0V9y5EaXKTkCr88+wqnSEw3A3b4ICcibaCt5LPU8i?=
 =?us-ascii?Q?iP0sDuolkBaSbm0I6jQACvCg13AklWCPgQtO+WodesZ52zQVqVEjsl9iKSfo?=
 =?us-ascii?Q?f8XyuSRAbNxTDjKrZWOxA1mhF27XlYODZL8zxSUP/oa+D0yeRjCcJZdZKoWb?=
 =?us-ascii?Q?1NB1o2pk50l+GyzBHFrYTgr0iftpjyW8Xaj+EqpOGzmqYByNyg26SwqzeIph?=
 =?us-ascii?Q?PkUq2ih3pxrb5ysUo/qVOZdN5BGXeKGsoe9YIE26YxnSRNGUZWOztTUGadc+?=
 =?us-ascii?Q?il5SQWBVtlbgCRxrzLKi838KkjjE9Bar55WjyY/bQveYk9eg0F+29ps49/9s?=
 =?us-ascii?Q?3/oM9rqB/2zuHTuoxU92JYY66RQVWC8lsZgoGFngY6OxFh46SBY/Y51aKpxY?=
 =?us-ascii?Q?xTi4evS55yAosTqHtmjnzdRPF0540J1zdjKhUGL/sEMzkG52pFhHAssPkK+/?=
 =?us-ascii?Q?bp0U1K9z8FWoE8hlzyU1HsEaSEqbg9jUXunvVLvsblh04MHIvCi2YtxGWAG9?=
 =?us-ascii?Q?QC+GEqGHmOFDqportoWxnbxCqFo2H+ZknvurJZk3L5Te7Prl37JLMnpq1c4u?=
 =?us-ascii?Q?6I+W6SKoI90TXIhPI5k3+FgjiEm9BJO53J1wtw3tr7ad6JYGu8Wj/UbpFaBd?=
 =?us-ascii?Q?VwyK/son/g=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bd30e0bc-270b-4d84-6ba5-08df5a91c4ff
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:57:03.4205
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: o98dr87eI+fJnpRto4oKpyF8ZVNsFJbydQCghHZbsXLixeIocleoAZ9l743Xaji3bx/iNcvilc+QaKQa5OSgtg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7681

multi_intensity_store() takes led_access but, unlike the brightness and
trigger stores, never checks led_sysfs_is_disabled(). It ends in
led_set_brightness(), which queues set_brightness_work for an LED with
brightness_set_blocking(), so a write that races led_classdev_unregister()
can still leave the work queued against an LED its driver is about to
free. It also ignores led_sysfs_disable().

Refuse the write with -EBUSY, as the other LED class stores do. This
patch depends on patch 3 of this series, "leds: multicolor: Adopt guard()
for mutex", for the plain return, and for the unregistration case on
patch 1, "leds: class: Refuse sysfs writes once unregistration has
started".

Sashiko found this in a review of an earlier fix [1]; it was reproduced
with an AI coding assistant (Claude).

Fixes: 55d5d3b46b08 ("leds: multicolor: Introduce a multicolor class definition")
Cc: stable@vger.kernel.org # see patch description, needs "leds: multicolor: Adopt guard() for mutex"; the unregistration case also needs "leds: class: Refuse sysfs writes once unregistration has started"
Link: https://lore.kernel.org/linux-leds/20260709103011.60FE51F000E9@smtp.kernel.org/ [1]
Reviewed-by: Rong Zhang <i@rong.moe>
Signed-off-by: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
---
 drivers/leds/led-class-multicolor.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/leds/led-class-multicolor.c b/drivers/leds/led-class-multicolor.c
index 81b38697cbce..fa39e615ed5c 100644
--- a/drivers/leds/led-class-multicolor.c
+++ b/drivers/leds/led-class-multicolor.c
@@ -84,6 +84,8 @@ static ssize_t multi_intensity_store(struct device *dev,
 	ssize_t ret;
 
 	guard(mutex)(&led_cdev->led_access);
+	if (led_sysfs_is_disabled(led_cdev))
+		return -EBUSY;
 
 	for (i = 0; i < mcled_cdev->num_colors; i++) {
 		ret = sscanf(buf + offset, "%u%n",
-- 
2.43.0

