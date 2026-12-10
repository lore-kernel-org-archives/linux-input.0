Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796898866;
	b=OD5+yM0fL1tkEW+Icwo8xjmWRP46oIP8q4TLctrIyheZvvJvxGhdyAuoacYR9RES/vjn
	 1lM8t/TVAA6/OJldXBqQ8Ekz2R7dhov0A7gEelyvLbdEr0NL9At7vVVNVHBbojtKd6jLL
	 zCOUXzYXoOWsiyM/SYHjAfAZ96cXP1hzR3or+TrlgOCRqLdcQj07pBE+9OZ2VOBbpkfCd
	 9NNui67uCHyNG7brUYP/0DLgBHKPOhaYqJtkf9rU4olkwetMrgJTiCZ/dU3GwN3EYXuXG
	 3+qGBWeP58e87ESlTGzSQG32dC6B2xuTWgEcJY/yqpilRwEf7WxYA+BzsjD6zjKxspw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898866;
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
	bh=fiJPY8LTYuy4ZbY3RDSJWOSLCdKkpwA9O6dYYzFowlY=;
	b=f2BLfSQKVkWVJTixs1qwjmgbQ0qLzNziyCwa0n+G2hYC8pMIDNM1i7crDhDWMJp2Dehq
	 O5FV6QRk1zhs9j3R2svBN6YHdcZO7jajAIjCui0Uhrjr8awQ5QvqC8j+eZEg5tJIrBikf
	 5i4cxPdg7fzj4LLYHd4BxJSALadtVFmnm8OXGdYpxPRofXPfqQR98wR0G52pbL4GDvi+Z
	 X60hvydjhSnCZ6g2jXV4HwmlJdHiW6BmEAj6G6/wPZClmffplYuKgIksFk7PDzYLqazIA
	 MIXZhoG3EljLRhn1hTCOoHY0iPf8lKKQd114YRijbPJue4TTx0anNSPGmizoYuR0NFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=K5r7qELd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.32
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013032.outbound.protection.outlook.com [40.107.201.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F25D5606A31D;
	Thu, 10 Dec 2026 10:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F25D5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=K5r7qELd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A+0kq5K9X7cLpWwWKbdMvHdfZiozgP8kGWX4v7FaosoP9de055UI/pz3J20fx6bll4JZ5sNWLKeBrIResrKS6KK6nKkS5POskREuONnakx5T6Vb7L5fA4yV602a9eCW2AL9YjKGlaEBEN1RJQF16qnqay7ch15HH+AI82Alo/8hTQu0c5I6gbrCAiGSy0Wma4TcVD3M5rKJ0pGdF8/5mTw654W0xM7es0/xouuvJT0ouCcRDoXk7uL/K+etUku3Hi96WGhcfTBbPVvjazBEr8xtgDrVD7TAmbzttvTya199r+9d1LJUNOIeFT7/umDcyPNi1LJbgwpd2Wm0U9YBckg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fiJPY8LTYuy4ZbY3RDSJWOSLCdKkpwA9O6dYYzFowlY=;
 b=HL1vV7WL7buK0eh+UPr6iIykDQ2u1EQfqjYfMlHxm74P4m6KOC8HZcDFvvWJa3xPXrloDwWwbuxC2s11Pufyf12Riykcdvq5SKH7ZdmMp5V7+WO+sgRxr/BR8n6WP7rP2H2sxnmphWrn/fkRUzAoOLptR0eZMvDG9EDo9vP6/3Fms12hU7jBBXEYzy5NXhxjVdiSX555pZaYtFP+SIQg3YkSl//yE6FRvweHxIRz7UE80r8ghivnRmQB1o/4vMY7EXjHMhWCXvSU8OCMn+VlxGTC3GcZhued+LfgmF/UTp8mZa4RSUkaNrlcf+CukafXMM+eLqcsM/1FNC/VJHdyHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fiJPY8LTYuy4ZbY3RDSJWOSLCdKkpwA9O6dYYzFowlY=;
 b=K5r7qELd0Xh0fzEE2t82DtcC2yo02E3RriH9SK9Ssbg2IVxpUqv/bkMwjUi6vpvYr88JzHuS88LnHovqbIwGLNovx/qv0I7kBs6Tk7+rc71NGrRN7kNGH/8OzSV0gmN9geqVwkl0f0r9+XhAkN97CiwPaW2mSS0PK3hiMZXmMFnAlY9oCTaCDgy3xkXA18bimMGW5Z9pNiZWZTB2fda04Vh5w/sPZiFZR8SI10F4YfmkJol9PqEbmtAbe9J1EwIpW7vw9TfUuBUkh6t2PijgPDJevhHAo/Ax63vXkOaaVpVpdFBTIaTen5q9P7iuZ2FDo+ExdvDSHgeNLCqXn90F4A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by CH4PR12MB164784.namprd12.prod.outlook.com (2603:10b6:610:522::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 10:34:19 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%3]) with mapi id 15.21.0688.011; Thu, 10 Dec 2026
 10:34:19 +0000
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
Subject: [PATCH v2 1/6] leds: class: Refuse sysfs writes once unregistration has started
Date: Thu, 10 Dec 2026 11:34:06 +0100
Message-ID: <20261210-leds-unregister-v2-1-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210-leds-unregister-v2-0-aambrozewicz@nvidia.com>
References: <20261210-leds-unregister-v2-0-aambrozewicz@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL2P290CA0018.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::17) To PH7PR12MB5974.namprd12.prod.outlook.com
 (2603:10b6:510:1d9::19)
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB5974:EE_|CH4PR12MB164784:EE_
X-MS-Office365-Filtering-Correlation-Id: 1b43f789-4454-444f-ab61-08df56a925aa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|23010399003|376014|1800799024|366016|261022105027099003|261026140227099003|10067099003|56012099006|261021123027099003|261028144727099003|261102123227099003|261009223027099003|261021121427099003|261026121527099003|261022075727099003|18002099003|22082099003|11063799006|5023799004|6133799003;
X-Microsoft-Antispam-Message-Info:
	GnbtQONrxlZw95/Ts9nDkwEA2lZckgcaujm2SI/JkC+5TS+EMwCKVF08nuz25LpgnNgMBWVPMuQEyhSFjCsY/cR9ljarES3PRAWr+ymc7WHvv8idCSpX8UTSztXaGKARgeeGLgQoFHPY388rvt1E6h5zAlEM+A2dfmxxpGUTlb71dhMzdX/c9O+L+vJmlMMJ4KiLDgJGaCx7IhFVdUEy9HfSpOyESh2SCOBZ3fGxSFrp7zFAe5Hnwvc3ir1MDTxn1IS46rShi/LlVYpyAGDcmML9UH3PrEpyxtf6XKxZ0377rN6WBB34W4wwB+BArbgNNyziWSpd6lHJ3bsUCofAPjYxTc48zXkQmyA9z+p8rBk96I2LBFfEQ3Xf9t+Zh2s3rkF6jWf9Qp7TdkpRsAbsYK56piUfaUI6pM4pIgC7mXlE8X2RY8rWVAd4T109XB5o5dXvvekhjh+NJhN1oZTDz1jR0lKwtgUb9aDOXilXcPQ3NdauPEomXzMtNYz6GiVWGRnUMn7URKD56VDUSMa+L7ImR/Q00P+vEhG24Bf+WSnYf+9JaNU4P3NeHqz3VifXcmUUZkFVD9y/hVBEoB3FzM1Vkf2ks6vEJxvjY0pcq/SewcUfwY42pvaJQh3EdB2EMNOtZ0LLYNW4Kq2E77lE/dLEyNamaaiBfeib4jTRwP4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(376014)(1800799024)(366016)(261022105027099003)(261026140227099003)(10067099003)(56012099006)(261021123027099003)(261028144727099003)(261102123227099003)(261009223027099003)(261021121427099003)(261026121527099003)(261022075727099003)(18002099003)(22082099003)(11063799006)(5023799004)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?CEg/v8qIyRHWqkr5/q9pxVxanyneD9uL3Ykwc9n9u2G0MSoG4MDymWtQcxJs?=
 =?us-ascii?Q?cW0/9EOk5XxJurKatiwq3G3q8ePIiDA7vk+qauRI+Q2sEqX74QYeE7h9Pb8e?=
 =?us-ascii?Q?X3hqHZ7ayp9R0HrJiZVjmy0c6sYxagycxngBQ7VJys7ud4P/rQjh7OJfhZwU?=
 =?us-ascii?Q?IWTvqxoFPySJI9Euwm0D5aWPQgtWf+n2OXQ+noHNpphJ8t0UDmeO3shCpPkB?=
 =?us-ascii?Q?C7vTDdpHrgQogGMINpUCl8xVFWCW4QdDtpQ9+AQRd65ujmfby1nj6Yeo0fl2?=
 =?us-ascii?Q?itB/sc1jfAMSbYccVO2LunHrTJFn6bYE3KSzBXNeCTkBgEuAWCkTYVUDDSFC?=
 =?us-ascii?Q?yYqvZDxn3O4dm55iypV8Ti3Nr5AdzgDIJjv1CirSBhOfoJVWzt1D7QaKRJXY?=
 =?us-ascii?Q?4MHtUMVVTA/TGEn/QXhg9G1IzyWs5UgL7h6khc4NX2M+3+p4AcN0iwRjow4O?=
 =?us-ascii?Q?OzExNnsuiCsvjN2LiWJb6J2ENw7B/pEqkqkDXPExZEeVWbKtf59YuGGgIJW2?=
 =?us-ascii?Q?nMb07gTLznet6VYS0a7jP2LDaciVepizlbAlLV/WzcKUMxaPRU4pi1/FsVmj?=
 =?us-ascii?Q?NhwWCU1Ro7t1GRyzbg6HXbxeeLEdpTMa7eCC7vcA/nO8HxEdfeliuI7iC4lM?=
 =?us-ascii?Q?yuW9v/Tdvp0I2T9EDFzt2X/O8jBBPjQF71lRGgs2ffc1i6No1KZiOuGd4xxB?=
 =?us-ascii?Q?9ZU5uzF4a0j45kMkp6PWz+7i6vrwUkJopgtS1YBfL6xJYQ9ccK0LiWW5v4MZ?=
 =?us-ascii?Q?ofv2b3dDq0FdL4sbblM7yLsiZexf4D5De+2k0C+kCUDJm9PaPgwMmQY7YLa5?=
 =?us-ascii?Q?5vOksXcPxoW3lXqpCSQWhhFhXGtpW96wPjOULOf14F+6GWRxyvOSAvVKti8D?=
 =?us-ascii?Q?Rha4YxqBpQN+Ngm4yTc+s9EUcUudYhhZloUsw6ZObMG90YsuDu42PfT7T5wC?=
 =?us-ascii?Q?ZcY1vkg3rQGnIblxQnQ6ELW06mR7mucyj0NMJYpfh+6QRdF/6QeUGhrYO0rw?=
 =?us-ascii?Q?NscMS0OE4E7qVQtMc5fOM7hNiiXhDDWsYrjxJ96xk0x5vajNrE6XxaSmkFY0?=
 =?us-ascii?Q?jsXeThhL6/PV2NVj+sMWdWqZGcfBLhjZ6hI26SNwcAGCpGUmUehVazhorKYA?=
 =?us-ascii?Q?POESctWAPg9mKWwHF7/Z1x2TJ+9n6DMTohStEQ8aRfjBA+sZPegDsSQ575Ez?=
 =?us-ascii?Q?7dr5wRhLDUgeb7dsMXG0yIdtiTKbYM++JaRV5zpfc9gEJbs0353psJ1VGEuG?=
 =?us-ascii?Q?bwzPfZ5AK3PCT7KlEmKyRetPWZo7QfBBxxy8A2QWmUBVX05jvo4Ryv56me2p?=
 =?us-ascii?Q?/B2nDa9HCEKGF2weGJPNlXKXGhHDW16znb/UwQsat7Bop9MUnyGGT15yazWi?=
 =?us-ascii?Q?qr6peTJfsnn52SQEr/6sSmimIS+Q2Hcu5atPn7AiCbr2Gz/NnWyqDzYnlTZU?=
 =?us-ascii?Q?d0XXOIlRb6+nQYL8TDPJEhzy/9OcdDsKTsykdgBxMFGvRQoLfS/99Y4C7+v2?=
 =?us-ascii?Q?2e7FM87KZGVpDr1eO0aY3k/BQqXGQOJCut3CVxr9zDMkmwSRB3+6XSSoQYlQ?=
 =?us-ascii?Q?ARkMvBr+YalvMLClciiAnmDmT4YDd/UBpdgEdnNPQEKvef9CxoZj2YygpjLq?=
 =?us-ascii?Q?BLtQGNhQQ3Q+YVHhuiBYd+YoUl0sn3aV/sYAxESZVJZQE9jIHpenvnrnwwe+?=
 =?us-ascii?Q?ZmMEMqd2vltc0xT0GT5IiQmYaqEsnbDoOWDXAjso5fBlNBE++fOrJJeMuXtZ?=
 =?us-ascii?Q?TTDNCIphzg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1b43f789-4454-444f-ab61-08df56a925aa
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 10:34:19.2028
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sjdkK2n5ZMX0uhYADRiwwqUMFVvE1stnVAL1TTrlpaVCn6QAb291gOB9xHwFa2+T5a4pyJ0ayO0CP1WY1i6YUg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR12MB164784

led_classdev_unregister() removes the trigger and flushes
set_brightness_work, but sysfs attributes stay writable until
device_unregister(). Since commit 32360bf6a5d4 ("leds: Introduce ordered
workqueue for LEDs events instead of system_wq"), brightness_store() does
not flush the queued work, so work queued in that window outlives the
LED:

  BUG: KASAN: slab-use-after-free in set_brightness_delayed+0x2e9/0x320
  Workqueue: leds set_brightness_delayed
  Freed by task 1:
   devres_release_all
   unbind_store
  Last potentially related work creation:
   brightness_store

A trigger write then leaves a trigger attached to the freed LED, since
commit 14b5d6dd40b3 ("leds: Fix race between LED device uevent and
actual attributes creation"). David Lee posted an earlier fix [1].

Make led_sysfs_is_disabled() report LED_UNREGISTERING too, and set the
flag under led_access before removing the trigger: a class store write
checking it either finished first, with its work drained during
teardown, or fails with -EBUSY. The trigger core changes led_cdev->flags
under trigger_lock alone, so take it too. Clear the flag on registration
so re-registered LEDs accept writes.

In QEMU on a v7.4-rc1 based tree, a bind/unbind loop on a test driver
gave 966 KASAN reports in 300 iterations under brightness writers and at
least 1598 under trigger writers before the test stalled; none in 300
with this series. Found with an AI coding assistant (Claude).

Fixes: 32360bf6a5d4 ("leds: Introduce ordered workqueue for LEDs events instead of system_wq")
Fixes: 14b5d6dd40b3 ("leds: Fix race between LED device uevent and actual attributes creation")
Cc: stable@vger.kernel.org # needs adjustments for <= 7.3
Link: https://lore.kernel.org/linux-leds/20260709101210.104975-1-david.lee@trailofbits.com/ [1]
Reviewed-by: Rong Zhang <i@rong.moe>
Signed-off-by: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
---
 drivers/leds/led-class.c | 14 ++++++++++++--
 include/linux/leds.h     |  5 +++--
 2 files changed, 15 insertions(+), 4 deletions(-)

diff --git a/drivers/leds/led-class.c b/drivers/leds/led-class.c
index c8529003dbe1..e461249f8535 100644
--- a/drivers/leds/led-class.c
+++ b/drivers/leds/led-class.c
@@ -557,6 +557,7 @@ int led_classdev_register_ext(struct device *parent,
 		}
 	}
 
+	led_cdev->flags &= ~LED_UNREGISTERING;
 	led_cdev->work_flags = 0;
 #ifdef CONFIG_LEDS_BRIGHTNESS_HW_CHANGED
 	led_cdev->brightness_hw_changed = -1;
@@ -604,6 +605,17 @@ void led_classdev_unregister(struct led_classdev *led_cdev)
 	if (IS_ERR_OR_NULL(led_cdev->dev))
 		return;
 
+	/*
+	 * The attributes stay until device_unregister(): fence writes now.
+	 * flags is also written under trigger_lock alone.
+	 */
+	scoped_guard(mutex, &led_cdev->led_access) {
+#ifdef CONFIG_LEDS_TRIGGERS
+		guard(rwsem_write)(&led_cdev->trigger_lock);
+#endif
+		led_cdev->flags |= LED_UNREGISTERING;
+	}
+
 #ifdef CONFIG_LEDS_TRIGGERS_HW_CHANGED
 	if (led_cdev->flags & LED_TRIG_HW_CHANGED)
 		disable_work_sync(&led_cdev->trigger_hw_changed_work);
@@ -616,8 +628,6 @@ void led_classdev_unregister(struct led_classdev *led_cdev)
 	up_write(&led_cdev->trigger_lock);
 #endif
 
-	led_cdev->flags |= LED_UNREGISTERING;
-
 	/* Stop blinking */
 	led_stop_software_blink(led_cdev);
 
diff --git a/include/linux/leds.h b/include/linux/leds.h
index beaf23993063..ba817a5794a1 100644
--- a/include/linux/leds.h
+++ b/include/linux/leds.h
@@ -468,11 +468,12 @@ const char *led_get_color_name(u8 color_id);
  * led_sysfs_is_disabled - check if LED sysfs interface is disabled
  * @led_cdev: the LED to query
  *
- * Returns: true if the led_cdev's sysfs interface is disabled.
+ * Returns: true if the led_cdev's sysfs interface is disabled, or if the
+ * led_cdev is being unregistered.
  */
 static inline bool led_sysfs_is_disabled(struct led_classdev *led_cdev)
 {
-	return led_cdev->flags & LED_SYSFS_DISABLE;
+	return led_cdev->flags & (LED_SYSFS_DISABLE | LED_UNREGISTERING);
 }
 
 /*
-- 
2.43.0

