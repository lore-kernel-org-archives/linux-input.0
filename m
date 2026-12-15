Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797328618;
	b=QwxxsqErSk0p7Pzq3VNz6mZgoZLFN9u/WpHGaWieKqGOx8mn4XP6Q0yny8JDI1mT7ECg
	 GKAwLqweSurhitOoJXXwE9avZcYgKXmkWl7ln+yXQ2emymaWR/38zL8OBNSUNyZWVQUzI
	 C6Xh3JyEOCaqCCcG+Gzz6HJ27Q3qFR4rte/xt5pQDWenxuMSbBxqzr52zu20R4KQIiTSe
	 uD7FaKcIWM8OFHls/zt+u8NGjuzRKBcX8perwWinHnuXPApYOE+fmmlARpVoO3xp6qFVj
	 bzS4s2Vw2RJtL+fFRShYWPPiZR815WCqUWC6yUhv0C3GCvUJrCqTa1XMIdD/XlqnQCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328618;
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
	bh=DQZSzp00vRX0++R7Xb4I36jCBecGr0QSwUOqWwtAJyk=;
	b=2lKTdf8x4iRkzVvqVWrOZ8/VPsN+0LdUmDtAPL4HlReWEPpx8K/c3QJTZ7LJTd1HjrtI
	 uG8d8/wb4Ufcx+rEZ3WWRLN0yMRmj9P2FzLxfg+pi2KtBB+y8Zu5BHyTxqUM1h/vTev0b
	 Rp3WJRr8A54mip4VE+ida6M1wFKYbk1FkaEh56x1dGCBAsRWw61hY1UwgGaNNCfYXhjXd
	 +480vS7L+uQdOl2NSpCi/yDNj6EhYKttgLFC6VknSDFcbhW11qWYpyMfqULw0zHuppUNu
	 Cyji+QwRu+n4CL+LZdMDaKZJkJ1mhdGDuJsRtsVfl+RHV9KPTDxnNe28h7X4YCakwMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CH6ZNxbD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.27
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011027.outbound.protection.outlook.com [40.107.208.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3140F606A33B;
	Tue, 15 Dec 2026 09:56:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3140F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CH6ZNxbD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=p2uIh/RyDGnnEifiDPoSWkkdQs9lglWo2ky47tXUJMNUu8fNhCOWKZ8R81yg0LTlr1eKorX5MKTociWvArvLSyc/5f+S5gKONX/+tQOE7U+qDjCkMSf6A+3h0jxWna66kwhbqU9M6thB8O/FQRyu/SS7VkJLCvZDYhT2rcvfBd2eAmp9Zf04faGtNDiStgUnoB2M13gKIc+QM3LAkqYzLz1Ta73WKMUss+II9P/0nZem9egLfbz5a0ojjkThfBS4KEcH4Sls4XlpiCYCIfGXq9nPBeV7xAZ2A8cnR/LFyD+0kz3j8hw3pbmsVnIHjYvy84RkrvxEJj9vJloUf+nLEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DQZSzp00vRX0++R7Xb4I36jCBecGr0QSwUOqWwtAJyk=;
 b=LjV8hAWDn7ftXi9Pb6oAm5ykLSfBRiHDg6iUc4NxNFlPlMwB5aJxt7YR7P5MYL6ho0Zi+0c+/cPwN//MKuYLzqF1M5NHvssRE/F9FR+hxYBMHH2Sxp7Z7QvHqdLrTnykPCsc9m1/xCOXgQxGPbgX3OBFpFxlOyW7K7zsE4rsaYZul8Zr2/avARiiWb0FdzgkSiHJPy7hZEQt8nkVf332vlMInBnp7Raj7arxYT6xy398L9d7RglzrGFgIWQoKRT7Z5nWyYDQxj6rfN+iQA+0T9IM/ydbr8Sc9J/1JYEObM18usvX/P5bL8n/Ra1yKEZRBxLu1ZKiNmW48iRgBEinww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DQZSzp00vRX0++R7Xb4I36jCBecGr0QSwUOqWwtAJyk=;
 b=CH6ZNxbDi6w2teWxLh9JEEt1e8xFWiOZwnwK3Y/RwS+w3hOiqXHCO7+CDlnGcgpgY4iNJ5jgpUjBKcZbaJV/Ob4MQHcrj6SFKMhQEWvOPg4p9+4dKyQfVG4Udws7eFuEZO0kZYgRlVKEa20mEqrhOkYCewf0/99mY9mZTx4p6Cq+GU4QWVK8lM57FYLHT3t33+Ncyi0Zngk96debqhxjM+MoIazlcKYy8CIqZc588b1rMUoVHmCsWLfXAXwXEk97jU1Ae2hZW9I8yohdhMVj+2kiWWRFByl0FMDORj4+fxGq1SOk8YcYkdDzi9cyDrlkoA2BogIsYFGTr3165dMqIw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by CY8PR12MB7681.namprd12.prod.outlook.com (2603:10b6:930:84::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 09:56:54 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%6]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 09:56:54 +0000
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
Subject: [PATCH v3 2/5] leds: trigger: Do not attach a trigger to an LED being unregistered
Date: Tue, 15 Dec 2026 10:56:36 +0100
Message-ID: <20261215-leds-unregister-v3-2-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215-leds-unregister-v3-0-aambrozewicz@nvidia.com>
References: <20261215-leds-unregister-v3-0-aambrozewicz@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL2P290CA0007.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:2::9)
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
X-MS-Office365-Filtering-Correlation-Id: e08d4560-4882-40ac-0853-08df5a91bfd9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|23010399003|366016|22082099003|18002099003|261102130727099003|10067099003|261009223027099003|261022075727099003|261026121527099003|261021121427099003|261102123227099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	Z6BktMuWTNKSg0WVzNFrI76Y7GUWbEmH2JdB7t1gWoZ88+hJZlUC8PjQHjPvx907c4ZOZ2zZibwgfgGBQx/djzX7GgjeDAZKPyB1UP77HgS+aBNqCuRSMspWiYxcEW8L5EoyT0pRnapZpZ2wiNQgBJGa2SW+iYiVhBtTOuqEN6vY4fpnZIRUkVsvRV/8ktRMrcN67gxQrkwE+iHw+MIJJsuJLpWtU0mgN1DbZVFtsASt3rh+rdnJQZsodCv3HkF51OMtoGy8nuzMLGgcyQMkc9DrvuZgwDVW2LO7YOHZ6TycE5Tit+dRYPsX8mwWb6gavWiWnl635hsbCgfZO9QaTCh5mos0Sgy8R3buv+At+ZZND7SIK5F+pznqyYBTri5/exqGVRYyJZRzkM9dEqnw9HA6JcESlOL5PIAY+WWZcArDo9/l2tJPgMG0bAkEfEIzq62kkL5vkR2OI7t7e8TuS32v/Ldyp+LoKk4qQWWI+pWgaEiMq4lT0TGNTqhJA/kqIgg8TpHS1vQChyUnP78Rw9xMT7ZtROqOJaFmmQUwrGXhDyL57Ny/CcUUFSgi30HMssvZs1GnmXK3/plHN6shSGgczW7fLrkRhJWSx4QRD2GdVLphUEUNqNJYpTxBgsJTRdvIbj1rTklB9QX4k/yvx7jcYQJfYRVyjKtBcoazJKc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(366016)(22082099003)(18002099003)(261102130727099003)(10067099003)(261009223027099003)(261022075727099003)(261026121527099003)(261021121427099003)(261102123227099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?3r/VcgrkmrG4jXxK9O7wEFsaeJ5FX7HQ5Gc9rqJlzB+cJ0zMs9uvo4Pgvp85?=
 =?us-ascii?Q?QMvDwidUE4kGtXlaBs5b91cqBj7zCkpOv71AqhIT4k6WcbQKO7TxGSCSgWtf?=
 =?us-ascii?Q?RkFuXvQfuZ4FAQKkRu3HHBSIf4o5ev71sryo+G2Nd3jp/JTnXSF85putpYNp?=
 =?us-ascii?Q?C/UCLs0BxGN/GAMjzGqHJOLdwIP6t5YYrAbe+SM5MeYVs2FjxFsoc69EOY48?=
 =?us-ascii?Q?QaMfiSc4VXqzzQqyYrBuLeiMky7Es6+dVKIkyVqHSQZPYikHe6zL5E7FPpts?=
 =?us-ascii?Q?7L150Ukz3NHBCJsXo/cZWCU5wRWQvqe9/l5Z4jvvCcM3iQtM/XGy2P8kulJC?=
 =?us-ascii?Q?A24sRXvdP7QrG6k61LotiEmLvu1r5VkWlMqF9F+qIS24DN3hhUc7F85GtrRz?=
 =?us-ascii?Q?phcwh22izA+zw65WKl/5EyFTVyof35G1FBQ1yzutuZq/5R0SVquSQro62+7N?=
 =?us-ascii?Q?PnVUp3HVT9uP/vf7LcguetlhzDqYmg4JBulxyH2MCVPE7jxIQg1zpMmP2wfg?=
 =?us-ascii?Q?QW3UPz4TuRxfIdtNOv0Y4CkcpKjkBDcErG46ghgBi1Gedlkui++9lcRP9ay0?=
 =?us-ascii?Q?p2pux2+vxYRA2/simLd4kKMiC/DhlYxaidOsrSMk+X3NVt/Z7CNZCqmUvowU?=
 =?us-ascii?Q?C5H1PPEaf8VIUspDL/Ud/k3CaWCXH8mXaFTKdwOflZ6BI0+mfxXTnxyUxtfx?=
 =?us-ascii?Q?EwQsagz7688Jo9qfbqYgF/dHMP091a0WfVFJvy/1qKOlp9DyOXFmoP0feesM?=
 =?us-ascii?Q?9RHTwbgtnOs4PgTvlyiamvzl7jPIgx847FXKbNv7Mdj5FUVuiCiLAqsGwwAP?=
 =?us-ascii?Q?GvIlszSg4m4Ma0f4jH5wIcQ+Y6M319kVqv9N5E+tsk7lq4304QVeHngCqM3X?=
 =?us-ascii?Q?t5b0P+Uh54M4a9uY+dv/cO0O1U/42Mlw8mJp0FijXDhVo+ba6FIrULwMK7Pj?=
 =?us-ascii?Q?WhlIPhLjjm3feU6T1Ez3dvc63W4C+sbdzBo7McoRdZWbjEXuHu95oiApBc9+?=
 =?us-ascii?Q?dV97jhMDwgX7J5l2zsYggv5/hAfA1H7Kk9UJjdg7pKMWLdb14noFYhgcfKUC?=
 =?us-ascii?Q?yoXepvP+u5Vxrb4fFmmsK9cdIQK9lLiF0j7e8F32zsHMqPv0Z+C6fu3XTAO3?=
 =?us-ascii?Q?GsZ/ppssMBaHcCkfRpQ0oJRof2wdF/aEE64eJpaNmGhoTFHweGFR/yiCfYtI?=
 =?us-ascii?Q?5Vnd1k95Bzl/1l6qXZePetCqjsM4wroByvhUjRg8fTlHZlwQuUb+QxjTQXAz?=
 =?us-ascii?Q?og13ThWGn3DtMttMcAWhpuy2o9fFaRux0FEs8fK8zAiIdb2NJZUtj3jwswui?=
 =?us-ascii?Q?ROnFvoMHR3Ngd6yl39yp5vBHBQ6hnlTnL6+bLMXPwKoSbzn0jsjegExta5TV?=
 =?us-ascii?Q?AKaEGYY46QT0FT8hEJ0UfcwVVgH6L3pG1qSV8im8IvtqhCKoj05W+X/pgGZJ?=
 =?us-ascii?Q?GOPorG28buiRUjfE8pUZv/R8l/e1Ed6PIn2BZKLP0fos04FPr3nSZ6+lLOke?=
 =?us-ascii?Q?TG+Vj/aEEcOhj8fHYs1bnbAdoylWKBA4o41f2bYtQP42/NCM8OTWZfDBmk01?=
 =?us-ascii?Q?fD9GwnAKxxKRDjuX32Sc6y7qg4/8h07NfMowcuO9VqZHMgwvh53VsfehWRrx?=
 =?us-ascii?Q?xj1PrL7OgvPuuZSi8fJ2DGpEm5a6VcXoHMOuO65ZtREmwTbktV83o0/WuQWO?=
 =?us-ascii?Q?AU92Gwne76SNyYIoi3/P08X3uQGKJjpX8xsfJ4UWKpyl5YwGNuKVQcxMWkFi?=
 =?us-ascii?Q?zg+oPxiz1Q=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e08d4560-4882-40ac-0853-08df5a91bfd9
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:56:54.7685
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9OmkhhyG6DFtB7Vo9vbDJAFouzpl9dBSaF4hMB6Ab9k/Tj9OVloswuzZYguTFIUYX8gN5amnj2qUci9uYPvcvA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7681

Registering a trigger can attach it to an LED on leds_list with a
matching default. led_classdev_unregister() removes the LED's trigger
before taking it off leds_list, so a trigger registered in between stays
attached to the freed LED.

Refuse a non-NULL trigger in __led_trigger_set() with -ENODEV once
LED_UNREGISTERING is set. Callers hold trigger_lock, under which
led_classdev_unregister() sets the flag before removing the trigger, so
an earlier attach is removed there and a later one refused. Skip an LED
being unregistered in led_match_default_trigger() too, so
led_trigger_register() does not write its flags while
led_classdev_unregister() reads them unlocked.

This patch depends on patch 1 of this series, "leds: class: Refuse sysfs
writes once unregistration has started", or, in trees without
led_classdev_init(), on a backport that sets LED_UNREGISTERING under
led_access and trigger_lock before removing the trigger and clears it on
registration.

In QEMU on for-leds-next, reloading a test driver's default trigger
module during a bind/unbind loop gave at least 2773 KASAN reports; none in
300 iterations with this series.

Sashiko found the race [1]; Claude helped reproduce it. Rong Zhang's
series had the refusal [2].

Fixes: c3bc9956ec52 ("[PATCH] LED: add LED trigger tupport")
Cc: stable@vger.kernel.org # see patch description, needs "leds: class: Refuse sysfs writes once unregistration has started"; before 6.9 check LED_UNREGISTERING in led_trigger_register() before it sets LED_INIT_DEFAULT_TRIGGER
Suggested-by: Rong Zhang <i@rong.moe>
Link: https://lore.kernel.org/linux-leds/20260709103011.60FE51F000E9@smtp.kernel.org/ [1]
Link: https://lore.kernel.org/linux-leds/20260821-leds-trigger-hw-changed-v5-8-3e00d6c4a936@rong.moe/ [2]
Signed-off-by: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
---
 drivers/leds/led-triggers.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/leds/led-triggers.c b/drivers/leds/led-triggers.c
index f16603b5ff44..b9c687531ddb 100644
--- a/drivers/leds/led-triggers.c
+++ b/drivers/leds/led-triggers.c
@@ -245,6 +245,10 @@ static int __led_trigger_set(struct led_classdev *led_cdev, struct led_trigger *
 	const char *name;
 	int ret;
 
+	/* A trigger attached while unregistering could outlive the LED. */
+	if (trig && (led_cdev->flags & LED_UNREGISTERING))
+		return -ENODEV;
+
 	if (!led_cdev->trigger && !trig)
 		return 0;
 
@@ -374,6 +378,10 @@ EXPORT_SYMBOL_GPL(led_trigger_remove_hw_control);
 static bool led_match_default_trigger(struct led_classdev *led_cdev,
 				      struct led_trigger *trig)
 {
+	/* Set no LED_INIT_DEFAULT_TRIGGER that no activate() will consume. */
+	if (led_cdev->flags & LED_UNREGISTERING)
+		return false;
+
 	if (!strcmp(led_cdev->default_trigger, trig->name) &&
 	    trigger_relevant(led_cdev, trig)) {
 		led_cdev->flags |= LED_INIT_DEFAULT_TRIGGER;
-- 
2.43.0

