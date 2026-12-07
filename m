Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796652270;
	b=AohSUjHRCqEvjU/V0ZxCB+APjnfx2W5E30iidvOfHVnT1UKJNBaQc95bCmkhRMoyQKpR
	 k1tV//zZ+SLQOqcxelXEVQ0SDqX3fhdqiR5BC+EWP2aQwtOyGgxI95ionwVmyQjZiE0Za
	 7TywiS5X8Pjnsgg9VuK6N3/mcfSjs22KxgETDpiVe5Zudt2q0X99JzL0+q/izcRSivaf/
	 03wgG8R/e5/my19LXFq6KE0as7t5NyfUuLJpRNv2xPStIZm1SZMwQ3sd7wsY5mVwf8S8p
	 af/Gi9dkp5Xwk5WhyHJaw9+yresZpgcbd5G3OsfI9l6WTeHaBlnqKV79341Z+3l1e6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652270;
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
	bh=R3BWCuI5JGy6SmTRkr80o+a4j1JafP24uOOQcVJzraY=;
	b=kur+7vRRQSHZNKeYf11duM3siGAMgggqEHYwC3bWU2zYDr0McuIlkSSnNBpzeEksKXWf
	 BRWbHwvcnJYxpG/SJBlwvnRHxDDJJNaergju2oKZlxKeAglx5L6cwTZmUu953sxsVolXo
	 4ECk5WzwpjQ0cNSElx5nSMikRobilazof8PJ+PZhXWIEWg1S020ayXU5PKTzN5HLWN5fo
	 TfIGbEmXOSXyre6CESnf8nqIO51gGBq/QOcjtucHTkqpp9l67AlaoJgdSGlhAlCuseZf5
	 WaR7VKIyF23IgXKBuh1+7Xq1GqN5ZP0tfhELnXkLcAM4MSFnPRS7YSEmABdS3Rx0zrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="pty/dZxz";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.0
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012000.outbound.protection.outlook.com [40.107.209.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E40B606A31D;
	Mon,  7 Dec 2026 14:04:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E40B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pty/dZxz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r0e1XMhdehGqyzV/ePq9zvAwxiR0QVCXC2O6ZaFFFICL+sKHe5aHPlnb8EdLDcP9RZ26tr7Lg/U5Iw9W84bj7qBlSLocSKRBSGvRErr9O0xbRUYaA+RX4br0Cz1oe3fKbibh0qi6J0b0MmezYi2U54O/J2Xwjv/gHvVKNnMCCdRKXbf8NpTirhMKWhoVWJaDLD5KG3qgLOQ9AFKjwkEged8MG0rmLXBcNCfpAsCNJ6B3PYHyrOfpqoG6SByMctCGuvJZp18v0T8lfNjZ9b1QXbXVWQr1isJe/y8fAH6l143uMs8WgK2LCbBhTjwnOgk78SKNzJLAvZZBK8TDe2w/zQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R3BWCuI5JGy6SmTRkr80o+a4j1JafP24uOOQcVJzraY=;
 b=Ehf8jE/ANCeJPQBP8ap2ulmR/BZx1M8nY3OPVW1fAjIdKemPG+jxFImvmgW0z5RcJyOuddK0oBuIKTlaHUSIqauu1Y6Erh/pN7nKJSUJX82DiqQbYpzmkF18PVI1nmaoyXwv4zV1UuyrrjwGWPVvBTpCdwEpcenH4Q1QLoIglhZbVX3M6mGxkPVCwIOKSzzk1baUnaktrBVByVxwERAsUGudinTb5xt08YD13wT72rdSTmzj8FpS+gTCg3a72Dg57t/wa9hmJpoCANXk6rWpo8YrXzAg/ueo2Kknzq4i8BQW5G9y0Dh5r3oX/4udFNi3atdTWHty+AuWYcWI3VMANA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R3BWCuI5JGy6SmTRkr80o+a4j1JafP24uOOQcVJzraY=;
 b=pty/dZxzRY+9rmUFB3EMmcQax1X3b5m8Hch3f3hFcziFgk6nO6aUmmFZSXatRad8lDZYASnD2KR/ZIjqQV60RsM5e+IBeP9zkePaqVSSoIRIA2TMRpkiVyy8ltqKjiYFb4FPSscx8ERc7jHcx/mti0gke6m2JCFfaOZjfT3M9UtcD7+pFwFd4o3S1UJmbJ/cNYGgGG0uTtjx0OhPiKnN4mdSrYaDbJxJ0z0kDTUbV0cYxIC/BU+ufEveBrJTNu6Q/SD1kAp9lMIwn/1EamByf5oGKHUjswwnJjyyD5bF3cOsk5JFtO+ib/fZB39S5pPxTDfEUj9tK2yPG/NcMwXoPg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by CH3PR12MB8186.namprd12.prod.outlook.com (2603:10b6:610:129::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 14:04:21 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%3]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 14:04:21 +0000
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
Subject: [PATCH 0/3] leds: Refuse sysfs writes and trigger attach during LED unregistration
Date: Mon,  7 Dec 2026 15:04:14 +0100
Message-ID: <20261207-leds-unregister-v1-0-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20260723112813.GA3363113@google.com>
References: <20260709101210.104975-1-david.lee@trailofbits.com> <20260709103011.60FE51F000E9@smtp.kernel.org> <20260723112813.GA3363113@google.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL0P290CA0012.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::12) To PH7PR12MB5974.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB5974:EE_|CH3PR12MB8186:EE_
X-MS-Office365-Filtering-Correlation-Id: 48dd6ce4-099c-438b-5961-08df546afd7f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|7416014|23010399003|366016|5023799004|11063799006|4143699003|6133799003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	G2fOq3t3dPCNf4qd4IBrk0wzRa68HwNEx2PEm0HUk3rBVH3Vr3mRvSqTZk1d9TczcRapkhX/JMrBHOrSX5tVNx9j6TJoeOlWYKDyXQr63q4QcU1WDhwvWKH2Jae8v4KlXzoTHtfBFWVqSZyIPqgY9pXLfOsSNzWxq68QY5e1NMChiQWdqfgr1W5Kts8TWAAAUTRHOZ3E/aqcshyLdc0Gex0N6vxypHGrHDkXTZ83luAESCezjFupH8VoUYMBNUyHRB7Cysw18vxbjPEXSWEGByTTtc5uNM8BNo6tTdj0R1QAz0rIISNCP1hfJ6upBoavQrf/ZzBT00eES+eg10hsTKB0bXEXGNYpfaplye0YgcVTAUYi1bYuvcpq2hhUVizw3e99rCbg2rjBxT/Pt0vhhIjjs/N5cRs9a5/1J6jFs6ZCSje+1uZ3i8I57F96kSKnTCDwyIkpEnI5L6PNV5b8Yck5kbD9q2tki+Y9R2tr6eU2oO/jE2kNCCigoHDwlK6C+4ssH59THWf/ZGk2pHq5gs438R1cNoMFz0A9kYsQebMbQo+IEoy5cLAhzB1t9js2E54ZNjhPTFz0ZV/Yuq43Jjum/Qq1S3Its8Zk6vSrpMOsL0VBa2OpKgQEHGlekVdG7UQujvntE5Gd9y/rdOsFt4WgMl+W6Vcf57UkvGqQSP4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(7416014)(23010399003)(366016)(5023799004)(11063799006)(4143699003)(6133799003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?hGCkQ9To70COmHdPalaD+ndzWTaHGLXDYW0+UNbVGTXxOHE/bclrnt0qWH0H?=
 =?us-ascii?Q?8terk2gul6N91533uEb2vEBdlPfUaed0ubJBeGoYhiiVQOqrBqK6baie+EUs?=
 =?us-ascii?Q?/JDcOSaHXi/p3k9EhZT2UBzxZHVyjOq3E7akBgLbmNIB/tQTPzMp5rnFlD8K?=
 =?us-ascii?Q?I73fxrIH1tE5Au63hu7jtdUJRjn3JK3CemdOnIv0pH+sNg5O5/dJRkFv8igo?=
 =?us-ascii?Q?ziCcN0zKhTU6HOcde830nQosf/gP2Ix/RYMYtjPhZ8T4WxqjHQ6EtU1zNVbB?=
 =?us-ascii?Q?0Gn+knyDowP43wZsVF43AUDgxs6VeTM7T2Qf5U0RqgH84BDoWMD5YymgEqWI?=
 =?us-ascii?Q?f2hkWZ4X/D4qewDBH5m6vvnK7XaqIb6jxs1Rz4T/5JiZtUJb8Z8K3S/ZgMTY?=
 =?us-ascii?Q?ZqblDQmU/XOSz5lBSwIw/uClnqmf/Ewvxqrx031ceLXEyxn3NAGkfs+anHI+?=
 =?us-ascii?Q?3RKOPwT9+HD8aQpL+yzmrysCamHQGSJrLFL1vTcqm25Nz2dYHnKkGT77Po51?=
 =?us-ascii?Q?4RbLYdp14svsmt5/fXEDVwSmapDiPie3WDaQK6vNmUmeNXiLM8dNYXMV/if6?=
 =?us-ascii?Q?GFkYmcy5EZdPjKBcORBMXvbpZN95irDz5H3R++Y+H/yi6XNR74CxvqCnFpX4?=
 =?us-ascii?Q?yqtPkFyiHdKUoEqutTjjwWTsrwTprlbazAb9qUvVyOPp4CzO2Ib3o/Y2f1oe?=
 =?us-ascii?Q?ZZi3sunJJSWRf18I+mVXxn7XKuRalBA9yLraFn1mKmmC7PQKpxeftmcVTS5M?=
 =?us-ascii?Q?eeln9FkooKRXBG5AoGduIK8OuvkT8XeaZowl0p58aWzMSrTHyOyOKM0KL95v?=
 =?us-ascii?Q?m9LVZiQSUA+HiQzNVkC9BZE2S5Eh1WH83EoZB3R9vd9icTew8Ml+Mww5eh68?=
 =?us-ascii?Q?wCzNT3OrtAky39RmeRllfz+PwWg9Og0zx1W1Nnv+QP9iersEqi2wyWp5HQOj?=
 =?us-ascii?Q?eB7dBESSsbj9B/AgcZRTuFZOBmq1FADLoG9qBBTWlwfvthq81bMfkQT6S2Y5?=
 =?us-ascii?Q?MBQ/xD/xWqyHKx1pxFQ64x9bHAoQCiL0KBVkUAqCqsfCycb8Y2cIEwvZLz4O?=
 =?us-ascii?Q?AIf25uy+ps8g45rGq4kaMq/ydhK6lPGTWDpankiymCJ+v2stxZ7jCdV6HVhf?=
 =?us-ascii?Q?bcamm/N0frzS3xq2+7QBWqHXPPEI3BS0bNYUDxgSf39nT5IurDH7AVhUm8cy?=
 =?us-ascii?Q?r/8/KRf+eSteU7o+vi7Omi3z9ENtGOXNl9dBiuW5UYXT4VezwvjquFqHfRv+?=
 =?us-ascii?Q?zX35CPrzNGojE8/pv9xA+U8QJFTaExL9i3aZWOpdEP+aEC8yh07vB6VN1bjV?=
 =?us-ascii?Q?pVdlaGYYVeW80ZErGlm1eDNUDp/b1iOfAG9ra4g/MVzh+k1gKGIhJlMuWoYb?=
 =?us-ascii?Q?gZll7IsZsS4pZwaL9LHmOyrOygZKzYkGyr+II0y/+CvM8X4my2kN/ei5nfEE?=
 =?us-ascii?Q?peAWKaNgkj7vkYrqVu3DuTLyCO1aJFHH4oDmt5e40lV+c/82aaAqo/BdZdIQ?=
 =?us-ascii?Q?dMKQh1eHwQyt1ui7tayiq0DeM6GMtNKFNn2F8SI22gE+WIE/nhxYJn4lbrwS?=
 =?us-ascii?Q?SYHheMs+KCORncCFJ+KiveT2EjV/jrv1X2NipMSUkBlsjjbpW+ydAcrFeA6D?=
 =?us-ascii?Q?SyP4yRhd/gXm6AJHheWKMvQ/46Gmv5SVJnuIEVoBn1M+Gjhnf/B6RGhXHiQ6?=
 =?us-ascii?Q?RXKpzmtzDs2w9UErS+R3jmXTz95tLMzGFgUdzcrSpdb9WOmesfQIBQhkqvOh?=
 =?us-ascii?Q?UGsqrC6QEA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 48dd6ce4-099c-438b-5961-08df546afd7f
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 14:04:21.0920
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Vo0FEufyQiGfQaU5m822vUrUWLMRVnoTBiB+fv1N7Q32yI/lqSgqCY7vbEg1iOvQGDwhTo1rPP10GYlU6ncVSQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8186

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
v4l2_flash_close() clears. Patch 2 adds the missing check to
multi_intensity_store(). Patch 3 refuses to attach a trigger to an LED
being unregistered, as when its default trigger's module is loaded
meanwhile; Rong Zhang's hardware control series had that check [2].
The review's point on trigger attributes and deactivate() was already
fixed by commit c0dc9adf9474 ("leds: trigger: Unregister sysfs attributes
before calling deactivate()").

James Ye's patch [3] moves LED_UNREGISTERING before the trigger removal,
so the LED_OFF written there does not log "Setting an LED's brightness
failed" for a device already gone; patch 1 has that effect too. hid-lg-g15
and asus-wmi, which ignore writes once the flag is set, now also skip that
LED_OFF.

Left as they are, both older: led_classdev_suspend() and
led_classdev_resume() change the flags without a lock (patch 1 takes
led_access and trigger_lock) and can lose LED_UNREGISTERING if they
overlap teardown; led_classdev_unregister() takes the LED off leds_list
after device_unregister().

The series is based on for-leds-next. Patch 1 conflicts in one line with
Armin Wolf's v4 series [4]: on top of it, the flag clear belongs next to
work_flags = 0 in led_classdev_init(). I can rebase if that goes first.

Tested in QEMU (x86_64, 4 CPUs, KASAN, lockdep) with 300 bind/unbind
cycles of test drivers under concurrent brightness, trigger and
multi_intensity writers, and while a default trigger's module was loaded
and unloaded: no kernel report with the series applied, on a v7.4-rc1
based tree. With GPIO LEDs on a sleeping GPIO chip, 2725 brightness and
2837 trigger writes failed with -EBUSY during unregistration. Without
the series, the same tree logged 646 KASAN reports in 300 cycles under
brightness writers, 1533 in 300 cycles in the module case, and at least
1902 under trigger writers and 3065 under multi_intensity writers before
the logs were cut. A backport to a downstream v6.12.110 based tree gave
no report in the trigger write, module and GPIO LED cases.

For stable: patch 1 fixes the trigger write in every tree and the
brightness write from v6.13, patch 2 from v5.9 and patch 3 in every tree;
patches 2 and 3 need patch 1. Before v7.4, patch 1 needs its context
adjusted, and patch 3 must wait for that backport; patches 2 and 3 apply,
patch 3 with its check in led_trigger_set().

Prepared with Claude Code, which helped find the bugs, write the
reproducer and draft the patches; I reviewed and tested every change
(QEMU, KASAN, lockdep).

[1] https://lore.kernel.org/linux-leds/20260709101210.104975-1-david.lee@trailofbits.com/
[2] https://lore.kernel.org/linux-leds/20260821-leds-trigger-hw-changed-v5-8-3e00d6c4a936@rong.moe/
[3] https://lore.kernel.org/linux-leds/20260503072643.2774762-7-jye836@gmail.com/
[4] https://lore.kernel.org/linux-leds/20261128135954.186682-1-W_Armin@gmx.de/
