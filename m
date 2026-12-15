Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797328609;
	b=tyFlFnhIDJtHOH16HSIfZruhUjmU8vdQLK1TUTu2IqS1AGApTOWEzz8OFRpGsl/PYElh
	 LVORQefqZA2ST4LCT60lY4Es8xNfrKAFoadcN/pyv6lyBNcKz1otM86BQklVt+3Ydd//R
	 0n/YTv+rrv461r0W129fJIx67l7vKAdSwyVRpWAexIca4sKE1po7awuWY0RIyWtsjMuTx
	 qwugf0Yo4bZSvQjGzBITpWzGKGrbSUaKm6/Prjk4grPXA1ruQzjDV4WgFhNiWDow9i+7T
	 KHOyhI+sr6dGaLWafkOIlfvovFe8crQzZWUS+JRrIzsLYkJDB3ySV+/iMUWtCta08tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328609;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=HwPyOSG5pjlRuEm7JFbTjQK8gnqY5YSlfexwcSdS9ao=;
	b=YMjalrf8MIMR4C9ukSQVveNsDlLdylTYfqG+gY+jUZJM3pm0iOXCNXcVVmdeeCzCC/hQ
	 7O2L4lkPx34biyQZsVEGJ9gyjOK+erhgQsAmawoONaCOpRRFIPM10JBdZNeUYIYRNo9ih
	 Ek6D8syWXta3peuPaKIDvDh8gFyr/rkn1Yf7nDM8YHDzjfaD43ZAJqzK59JvdXD8Lu8N6
	 2Gn4tUhAYlhn/nZyuRNYXUnMpIj50FQF2Wii+lbGMXhqtA2I59ckNnERIVpKc1l8L39oQ
	 nDno8Wo0rZJM7pk8w99px4YJBsnjrepCV7BY0K+bfkiImARVxUMX4w7c/7FYDP0SOOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=TzTdHcak;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.28
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011028.outbound.protection.outlook.com [52.101.52.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C12B606A32C;
	Tue, 15 Dec 2026 09:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C12B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=TzTdHcak
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M24ebZwxYOwja620RxJ25rxRxGTU9ksBJndAR09qWdfIOVGQEik2bvxUEmA/op9pCgALuSj8EtxbBtY/BIwT13gK7QnWiMohvb0Gh2r2a4BTwoRlgI9v6OFKFPAIAaWn9Hx9Z8TSttCEFJQsokln4HnmBKvqSf69pzOegdHh5zfUHoNYbpm6iqziKEKPRFhCj9nJDHytd1N6w/N2WG3mBrenKQOW9eFPpx6Yq9sqvET8mR6/JU1UXVLajxtsKcnd0BSY5RE5m6Gd0FM0TfFujzLdSheaYaKJ3QPs9MwRS9/WlkeTdOPjdh9LBsym7mWI6wMc+/tHVfLIr90xEcsbkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HwPyOSG5pjlRuEm7JFbTjQK8gnqY5YSlfexwcSdS9ao=;
 b=Z1SnUZAD/DCxstxBKQLZsJimSmRcikBzJ3OFVF5JjxRDnv77PCdGo95WTXVkuQ9/tXT9z9I0WRkgEPImz6e9R1Mi+r655VJQ/N80XZqIlM426lmp1mH2NNf+Eu99kO5LSay7hpRyxpaBduaem/9wUA5Qshn3K71mC0YvO6x6aNjxZsgScgbTHyh/D5wP+wYi3Pv8acLhoEszTyNcLzDAaxpA/oZnFsM0xcxrqLP8E9CoNuRxLIVIJr2rEAkSzk3vL9QCgqU02Hud5Qjzw/OP9qCAfe+oHQ4dlFQEO8vRCjWjA+5u0ufec//cDRHWGQNGEFKPDE1ROfcuRHCfSMHeyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HwPyOSG5pjlRuEm7JFbTjQK8gnqY5YSlfexwcSdS9ao=;
 b=TzTdHcakXi482mvecEOQfQoecmO4fYgvtEgga/ppsshwZ22Ioa/qhnGyig6MtctsflOgWvutKtxpkDiIbeo0ocjq4F1CbH7jt2UEfU4p/X+2wvnKZGlGRx+5eRq5rb54qZmjx9nfKUvljBJhDy+0kJS8T+5zWxr7I14jrnYvNOqUX3zs69Tcys45fnS528LIxMZFPhico+YtC/zeM65geljGokKPjVIPMYzdfgTBa02Dk/e75TEuZ/QF+8NyDsyrFzWu90RpvOYxGqaZRQItbtCRX/wzaqZhNVtO0n9yw9cunhSymz3c33dFTB+bqtUJ+VKVDW8jom3MXEQGitqhUQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by CY8PR12MB7681.namprd12.prod.outlook.com (2603:10b6:930:84::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 09:56:45 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%6]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 09:56:45 +0000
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
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/5] leds: Refuse sysfs writes and trigger attach during LED unregistration
Date: Tue, 15 Dec 2026 10:56:34 +0100
Message-ID: <20261215-leds-unregister-v3-0-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TLZP290CA0010.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:9::9)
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
X-MS-Office365-Filtering-Correlation-Id: b471249f-41ee-4200-958b-08df5a91ba7f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|23010399003|366016|18002099003|261028144727099003|10067099003|261026140227099003|261009223027099003|261022105027099003|261021123027099003|261022075727099003|261026121527099003|261021121427099003|261102123227099003|6133799003|56012099006|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info:
	Fb2yGa0htPlbXhXwVmSPbQD9aiuGzUe2KeiHgbkXbqjO5YUZOl2C7wOg6P0MB1mxu32FLhRCejMiPRUjdYddFtCY7xZ2zkUGLDflf6wK5y/hOlbmgztHTgU7RcHKOCWCFRE3z6V033GpidrGIIpCuLiNLSY9iN21ZgsMfvTa+l0C64nnLoKWna6OCD0w5MwrStR9NdQE85h20ddNSIOHb23X0latyAeho7FiO2pWOMgP4jQd79PfY1vfIzLGYXwNLuA0pW+SLRWbyF3vQIcayMihv4SoBKMo5855Bf3Ul6OsfulzR1UyU/S1vCGhMWbzCQk36e59Ghe6hR1KoiXAEQBwVajzePgx3l+SE2/qhbJN6Q6v5cAS/jXsBfZXFXhhpeZYQRIN6/hqhM423kc9aXCEEG1UhK1KAlG5Ahof8nrX9U/axOkiV5H4S7Cvur7GX4a+KOjIZrB8fzdHpMpC8MCtot3jxXo2gdtsprypAMj8fWgtJaJZD705QI4JCLklzquR3m1fCk7zM0ZATluuNGnm/kvjLLd/SscYDgP5Vhv4Ya4ll+SQmK0J6n5BlqQ5+CwYNpgfCsGR9wO9S16ElzewmCi+DMYaM9BB/IQUIrlqM66+kpzMZao4PFXv5IsFuiNGgCu2rKPtXs0jSxjjKzUVi2lDr38Zr0y4FoEl04I=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(366016)(18002099003)(261028144727099003)(10067099003)(261026140227099003)(261009223027099003)(261022105027099003)(261021123027099003)(261022075727099003)(261026121527099003)(261021121427099003)(261102123227099003)(6133799003)(56012099006)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?bHe0t6IOKho2DhADMNoGu2MQ7AEoe7itEmkYWPhkKIakP4xIGD/hNY1kd61/?=
 =?us-ascii?Q?+s9Wk3dCmr3igVrJG7z6B5ccpNhINd8l+qaEHK8WjOed38enAISGs9/nNcJv?=
 =?us-ascii?Q?Bl5v3TpglHQITWT7zPaNc76xMdc3coGsatAlHWWF5W0c6RpS+WxmUonUFEoj?=
 =?us-ascii?Q?hBHoDbIgjQRRzCYncSDuzielOSbPHte/6UxiMtAC1s1E4/kd/ONxoknkVC97?=
 =?us-ascii?Q?1F0KfiwDFNfbWtzpYfol36J+Ep8nrfIurZj/Y1PE4rKmOD6PLwL35sN/FxPo?=
 =?us-ascii?Q?UJW/dT8JNeTvQdxh4LFuZRH/tTWZtfHLXzr1mC3xVfV3PdNLYEJO7Fn1OjKB?=
 =?us-ascii?Q?zDaRLV7olxCjTMFmEnnENUCi5I1h9pK5byW7vmDlVSbkWaFdwXnDQ/O56blb?=
 =?us-ascii?Q?W39xu4418Hjm1m9bn2KNdXL1BVMq2MZvX6MRr+kzDUr6xDcfAC0jq9wDzPPt?=
 =?us-ascii?Q?j8Rhy7WoSGy1YLBynhIZWa2Xpic7S8dyU7MlqCkSjZjfGidDLC5yPvOWlXLd?=
 =?us-ascii?Q?M49ut08Ma0w9m9XsY2w/ToR8HZui3uWXe6x2wyH1SvCAcQdMXf64v8BNZce9?=
 =?us-ascii?Q?08S7h2wjIr4TS7dE90JgOfL63KhFjgynqzcoYr3thp7a1/0pmw11a5I88VDA?=
 =?us-ascii?Q?+OxvjsqSPFDSWjrx0LgFgVSCmj1LR06UqzO7olbyskHS68BkuA5Qz+mA4Lpz?=
 =?us-ascii?Q?QPTmH9FfqD1togIaTscshUAaNOylsDYgHQitw4Kr1z+wMA+jlhzl9IlVZ+7n?=
 =?us-ascii?Q?OVbgaN22AVnAO7sfojEi6QPE4eISo7XTskxGtY+TpbOePHbwQJxEIjXtx/UL?=
 =?us-ascii?Q?/R58rgZS0ODlttkTbIOPEv1z5ZAv09uSvlujCufM38HmEUh5q7u/XQegWPro?=
 =?us-ascii?Q?Gw4F3jCdA6vxkq2i/tcXZ/JPA8aFtXwBB9EeRL3I2T+Fb8BQs42wLe5NE70a?=
 =?us-ascii?Q?MP3smBzTOuGc+bCOZgjOiWU+atiF0DC18rbaTREVg2QfuLMcSxZJvH2FSAuO?=
 =?us-ascii?Q?rqaPGGdjUZa0sl1C9hliOiR4Hcoj3tb5ZvKLvXThwWVTM1DbQymWOKL2gd8n?=
 =?us-ascii?Q?xwjJkZtdzGQqS/pTX+Qzv5BJCBMqFsAFog8DQmdu4Wgr903X1fF9MheEgVAd?=
 =?us-ascii?Q?YTtktpkSnTVXEgV6KLYqNpJJVUz9zyIbmwfDFNvISI5mrivLKZ4rWcFck45O?=
 =?us-ascii?Q?mF/2RteS1SuFEvnRTo5hjg+ue0wUTyokPz548GuI8u/v98kBmp8pXpIsTr3T?=
 =?us-ascii?Q?CzQxeiv7BeqO9MCrPuLJu8zUG+besVeiD8Ia0FiB63DbuNbFPgmKwUQhu9Os?=
 =?us-ascii?Q?As7O2OpDqsBdxdKgRpYIv3GoXOPtfLkVC6JXNIG0/rC64FPDho1enkZ9weW5?=
 =?us-ascii?Q?M3bTKzgs2fx/NTFEWrmyLgTcbOFLCe0pxjRu4KnBitondt0G/mAQc1rERuRc?=
 =?us-ascii?Q?QRcFLXXDU+jL6n9AiP2LjESmUUzRPp7cIMAM+JojNt5KVnsaL5/4Nky6vaFp?=
 =?us-ascii?Q?dbOYEDE9BZWO1Ghayqjj4RKGspVZNvPlsgNPYRqPuc/mlIKCZ2wolOgv2dIR?=
 =?us-ascii?Q?16G299OmkR6tSPH1eDg2u8J82c0akZ3tV4OHXiVRwsH0hrbH9mNEeSo0Vps5?=
 =?us-ascii?Q?s10WGHQX9Hx4rxO2/aptrGKY2fDJccyJ3ZPg7/laI4SVufk/f6g3bNldMzd0?=
 =?us-ascii?Q?go1R2dJGIyQX/roiC9NU0DMDYpYfwsELPw4bqQGE6hI4X1dl5JxOEIem+qLf?=
 =?us-ascii?Q?x/mxtZ4Opw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b471249f-41ee-4200-958b-08df5a91ba7f
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:56:45.7074
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Xmnc1CxPiX81o0Pn8AYYJqCsJJS7vNw6YvRQwr/HIuGpontT2J7+3jDjKGBlQ1jN81pUmqY69qtQn3orKZScPQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7681

A driver whose LEDs use brightness_set_blocking() can be unbound while
user space writes the LED's brightness or trigger.
led_classdev_unregister() flushes set_brightness_work, but sysfs files
stay writable until device_unregister(). A brightness write in between
leaves the work queued against the freed LED (a KASAN use-after-free since
v6.13); a trigger write attaches a trigger that nothing detaches.

This follows up on David Lee's patch [1] and its Sashiko review.
Patch 1 sets LED_UNREGISTERING first thing in led_classdev_unregister()
and makes led_sysfs_is_disabled() report it, so the existing store checks
refuse such writes. It does not use LED_SYSFS_DISABLE, which
v4l2_flash_close() clears. Patch 2 refuses to attach a trigger to an LED
being unregistered and skips it when matching default triggers; Rong
Zhang's hardware control series had the refusal [2]. Patch 4 adds the
missing check to multi_intensity_store().

Patches 3 and 5 are from Rong Zhang's multicolor series [5], in the
order he proposed [6]: patch 4 goes on top of his guard() conversion
(patch 3), so it is written once.

James Ye's patch [3] moves LED_UNREGISTERING before the trigger removal,
so the LED_OFF written there does not log "Setting an LED's brightness
failed" when a pluggable LED's setter returns -ENODEV; patch 1 has that
effect too.
hid-lg-g15 and the asus-wmi keyboard backlight, which ignore writes once
the flag is set, now also skip that LED_OFF.

Left as they are, both older: led_classdev_suspend() and
led_classdev_resume() change the flags without a lock (patch 1 takes
led_access and trigger_lock) and can lose LED_UNREGISTERING if they
overlap teardown; led_classdev_unregister() takes the LED off leds_list
after device_unregister().

Tested in QEMU (x86_64, 4 CPUs, KASAN, lockdep) on for-leds-next
0e99ba6ce299: no kernel report in 300 iterations of a bind/unbind loop on
test drivers under brightness, trigger or multi_intensity writers, or while
a default trigger's module was loaded and unloaded. Without the series, the
same tree logged 724 KASAN reports in 300 iterations under brightness
writers, at least 2773 in the module case (log cut), at least 1587 under
trigger writers (log cut) and at least 3131 under multi_intensity
writers (log cut).
With the series and GPIO LEDs on a sleeping GPIO chip, 2966 brightness
and 3027 trigger writes failed with -EBUSY during unregistration.

For stable: patch 1 fixes the trigger write in every tree and the
brightness write from v6.13, patch 2 in every tree and patch 4 from v5.9;
patch 2 needs patch 1, patch 4 needs patch 3, and patch 1 for its
unregistration case. Trees up to v7.4 have no led_classdev_init(), so
there patch 1 needs its context adjusted, and patch 2 must wait for that
backport. On the stable branches I checked, patches 3 and 4 apply in
order and patch 2 applies from 6.12.y. Patch 5 is not for stable.

Prepared with Claude, which helped find the bugs, write the reproducer
and draft patches 1, 2 and 4; I reviewed every change and ran the tests
above.

[1] https://lore.kernel.org/linux-leds/20260709101210.104975-1-david.lee@trailofbits.com/
[2] https://lore.kernel.org/linux-leds/20260821-leds-trigger-hw-changed-v5-8-3e00d6c4a936@rong.moe/
[3] https://lore.kernel.org/linux-leds/20260503072643.2774762-7-jye836@gmail.com/
[4] https://lore.kernel.org/linux-leds/20261128135954.186682-1-W_Armin@gmx.de/
[5] https://lore.kernel.org/r/20261208-mcled-brightness-get-v1-0-d21cdff48269@rong.moe
[6] https://lore.kernel.org/r/875145c3aafc573cffe893080fca59de7b65e804.camel@rong.moe
[7] https://lore.kernel.org/r/9964ccaf406885e99e2a90d7e7f7ca412c299e9b.camel@rong.moe
[8] https://lore.kernel.org/r/20261211000300.2073871-3-aambrozewicz@nvidia.com

---
Changes in v3:
- Rebased on for-leds-next 0e99ba6ce299, which has Armin Wolf's series
  [4]; test counts from a rerun there.
- Patch 1: clear LED_UNREGISTERING in led_classdev_init(), next to
  work_flags = 0, where [4] moved the registration setup; otherwise
  unchanged, so Rong Zhang's Reviewed-by is kept.
- Patch 1: stable note "<= 7.4" (was "<= 7.3"); patch 2: its dependency
  note names trees without led_classdev_init() (was "before v7.4"), and
  its stable note says where the check goes before 6.9.
- Patch 5: the <linux/sysfs.h> include and its sentence dropped, since
  [4] added it (97893d4e6f5a); noted above my Signed-off-by.
- Patch 6 dropped, at Rong Zhang's request [7].
- Patches 3 and 4: stable tags kept; guard(mutex) is in the 5.10, 5.15
  and 6.1 stable trees [8].
- Link to v2: https://lore.kernel.org/r/20261210-leds-unregister-v2-0-aambrozewicz@nvidia.com

Changes in v2:
- Rebased on for-leds-next 6881bcee6db3; test counts from a rerun there.
- Patch 1: Fixes: 14b5d6dd40b3, not c3bc9956ec52, for the trigger write
  (Sashiko).
- Patch 1: scoped_guard() and guard() for the flag (Rong Zhang).
- Patch 2 (was 3/3): skip an LED being unregistered in
  led_match_default_trigger() and drop the LED_INIT_DEFAULT_TRIGGER
  clear (Sashiko, Rong Zhang).
- Patch 2: stable note for trees before 6.9.
- Patch 4 (was 2/3): a plain return under patch 3's guard() (Rong Zhang).
- Patches 3, 5 and 6: Rong Zhang's series [5] added in his order [6];
  patch 6 reduced to led_update_brightness() under led_access, without
  Fixes: (Rong Zhang).
- Patches 1, 2 and 4: say which tool found each bug.
- Patches 1 and 4: Rong Zhang's Reviewed-by.
- Link to v1: https://lore.kernel.org/r/20261207-leds-unregister-v1-0-aambrozewicz@nvidia.com

---
Adrian Ambrozewicz (3):
  leds: class: Refuse sysfs writes once unregistration has started
  leds: trigger: Do not attach a trigger to an LED being unregistered
  leds: multicolor: Refuse multi_intensity writes while sysfs is
    disabled

Rong Zhang (2):
  leds: multicolor: Adopt guard() for mutex
  leds: multicolor: Adopt sysfs_emit_at() everywhere

 drivers/leds/led-class-multicolor.c | 46 +++++++++++------------------
 drivers/leds/led-class.c            | 14 +++++++--
 drivers/leds/led-triggers.c         |  8 +++++
 include/linux/leds.h                |  5 ++--
 4 files changed, 41 insertions(+), 32 deletions(-)


base-commit: 0e99ba6ce299a80dee3bc03c5f1789ae3aacfca0
--
2.43.0
