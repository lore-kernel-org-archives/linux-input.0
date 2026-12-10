Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796898861;
	b=jkWd977X7D1zxHPQsdE3epAuYiT31R56I9i8ZAm8upWZDMmV6ZsIaSnwIU1HKflQ+aLP
	 KSnI2D0i/qAXjAoXwV2rNU68DFSCsdsFM3UbYM+5cFL2DqTFlqljeL9a/M49HkGjUnsZ+
	 cTel30rUotL4BmS1xv7A5+f8OJGxXVSZzSMbLMtAeWAm57BlaypUpV9Hp5ijcSfmeJBbH
	 zaRzmhRFdL9mug0Z/qk3Zoe36PHUz/dFS7qGrvffYzx5v1LcnhbpYwdmIAAEyARpFYodc
	 pihW9tgR8xMNAPo3OAO/THlixB5gYwthKSHNKTpRnmkq6s6XGLWhqOocZJzN54qo4gg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898861;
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
	bh=WOiroQ2MS8fNk9rSvWA8bSTOMpt2w7k7lKyf3vd4RP0=;
	b=IZ9+r+MPWxAUaYiV+a1gR/w5ykS2YFIY+dgWHvm2IQ8BXAfmB2NkS4+xGU4tyGVXQxfG
	 4klZM4Eq9FGyaYD3/miVcHyy/ddwdHFKv3d7ByCIgpzqIfqgh3Jlpj2ryIABp31J/jOue
	 Xbhu1Vn85thlXG/lUz+g2yFDnPbmmGdF/Ufjp/upYbIanJL9c0TVMvC3Gyhz86alr+Yzj
	 QPgbDVkimFLdbNx3IlLW4KKWHpWjIov8AKfTRii4+kIKQDWdZqxBMyxl4IDq373Qtctdx
	 ZcxrRKU1lwo3hK7zDMsPhH9c50Pvml/pLV+0ido2uxAhrTCr8znf4XNTeNWIWFTitOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=H7z4iBQW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.58
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013058.outbound.protection.outlook.com [40.93.201.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB148606A31A;
	Thu, 10 Dec 2026 10:34:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB148606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=H7z4iBQW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mB7xhrscEugry6DpkNxC3gy96ksUwXIcwFQgxOpGSKwj8/OwrB8Y27l4eCH4ifO+hhYTkzEydYV2tA2JQxLC7W4DTvOTOpRZeVl9SAitoP7XcMlEeZDS4mcX0j5ucB7QQi6Wad/quQ1yh1zU6gUH2aAatv9ZDRV8BhRHELbp4+cNO0OVraerI7Cdz2UFtHNOrnG3k10W78DKl3T8mHvYF+PIFdRR4DrOl5IaUvPXuPei90p7vDfpyQlV2hD5MCQjdMRRyUQMk+pp/TSPARc1+m469zoz+tqZ55QTK6NoUW32awpqL19mq1/PDkqxrW0jdEed0n6vUXAxAePD05ccMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WOiroQ2MS8fNk9rSvWA8bSTOMpt2w7k7lKyf3vd4RP0=;
 b=CVKxhzyQcHl9H2Kx0N1kMt98EyaQOjAxx/JnUlepYCpIBLl6gJbFG/r9I53eS23WARryvWs+vRyS6H2cdBPYnItxLoMHLgc+ZYWF6gK5F+x4mf24y3UEfCWBbOPDoDX8cauuGvyiXPbgeWFWzpnOQYrTh5V6zhPb+9rJgRZli039O/Ys9NWOH/HC+CI9vOj2Zz2CYSMNXbPet06bmDD8QfVocYd4h6gX3vTmffojYnHgg80ExVI7HSPLjw635ccU0rgNzjTCjJb53wjlEgTA8ShP9EYsbYqGn3Oj0jv8wg/XSiaUiioHup89W1VhqXHAvMLHunauGJXe1AT1E0m0Ng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WOiroQ2MS8fNk9rSvWA8bSTOMpt2w7k7lKyf3vd4RP0=;
 b=H7z4iBQWa3TpcaIiq2diEOFkkXadmtlaxrqU8+LzzS79IlnYR//Ieocbo+FZZdVU2wKsoS/AV/lYxH2ezMt2rlHoVIpeGCy0WJTNcamQ/uDQIK+DvHJGKomak1lIQB/l1VuazZmuohH2w6Qgx/pbjillBHub5nWjY2geJBUB7k5XBfJ3JEIZZTkGOx3183rou7mWAQF+5Y4od+h5kTaxRUm8FpV6CJ9bLyb5jVIDL6Oe3F0qLpv3l1hYGsQgnUqXoNuTneP/0nCQtRiM7TREasCvhwHaZ7PAJSl7XFv6AXoc7XkDBWZlsZ86sphnUWqTVQ4eNBhEnrS/ieMyvgut1g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by CH4PR12MB164784.namprd12.prod.outlook.com (2603:10b6:610:522::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 10:34:15 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%3]) with mapi id 15.21.0688.011; Thu, 10 Dec 2026
 10:34:14 +0000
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
Subject: [PATCH v2 0/6] leds: Refuse sysfs writes and trigger attach during LED unregistration
Date: Thu, 10 Dec 2026 11:34:05 +0100
Message-ID: <20261210-leds-unregister-v2-0-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL0P290CA0011.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::13) To PH7PR12MB5974.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: cefe3357-d429-43b0-3b50-08df56a922ff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|23010399003|376014|1800799024|366016|261022105027099003|261026140227099003|10067099003|56012099006|261021123027099003|261028144727099003|261102123227099003|261009223027099003|261021121427099003|261026121527099003|261022075727099003|18002099003|11063799006|5023799004|6133799003;
X-Microsoft-Antispam-Message-Info:
	QH9BqMO7gDzbhVKNo+cv9SJSrAQweMmvVIE6gboLRzqvUvyTXVHwemOE+BHd+qVw+Xr9vp9YWF6m0Mlf19jVCun3ehCP6reBqOU7orXHGs+t8Pa1gMVrE6Ur8T2cHq62UAY6wwzCRjqnKfyUXbXy2NPWZKEMJf/mTenzZ4/SsRjdNDUQZRLx00P+OjzWP+r7BnBMDgGA3gLos9Ntfxw/XRv7ToCKrsoxxgVw0Ay1yiSDbriI7chanK5HJ2AzjxkWFvMBSbNjV4U2WtHAhGKHDNhoDRVES2iFVLwKwbALAP2+gNxTMRYL9Vg28hCMV2Vtl0rQFng2t6wnDLWDyxau4U5djncMRvBljNAkEVrPRoi3GfpqOg+U07agbAWEw3dVlYQQLJX5J1or9bK9qSCYycq73/v7ExJlMhXJMpJbU+pHT+TDm6qDR8eC7ebEpR4yw5SKESrVPFb/uPDDt+6BDNhMUW/8DhFEm85f7IfThkMgd4jsMuXIrnK/Y9iYeOcJtPsjnQLtQ1JGOYsuwhFVnY9dA3yxI4ZMhah7oDHt5ZAjq3ULQvkG/ZLGWE6c/jw05ql8gTwColOjoVJUTJ4djtcFSBDt+yvGViXjaOs+mXRgnwCI5aBvkbGjM56/S66VHsE1dX2VRY78Nwvmcjleyhyf8vCim+B0ZRPtoMF++Xk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(376014)(1800799024)(366016)(261022105027099003)(261026140227099003)(10067099003)(56012099006)(261021123027099003)(261028144727099003)(261102123227099003)(261009223027099003)(261021121427099003)(261026121527099003)(261022075727099003)(18002099003)(11063799006)(5023799004)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?wbWvvctHx7VWDwcVvJ7I1NItC+FUK/9tZRJ9qCsSZoRTqjBqwv6uhREEDVdp?=
 =?us-ascii?Q?Lvzv+XKLtdLPoC9lp965MBH8Vj/RpBVewDOj80mJImbpNFcaCAp4BXb4aHvt?=
 =?us-ascii?Q?FLmf81cs0wt3XDahUITqMf4782sG+OU/bhUK5vgwXJ3BCFQQT2xsMwFVyl/p?=
 =?us-ascii?Q?5ducv6HJY9Tc8oZBoYsxZ+1aAxxKwjJbrtVtXYjnsB7yYnueV2JmeHP0LRbU?=
 =?us-ascii?Q?h1hZO0E2MmCnMEMNUgDhSvkBDdnb4zrC5Q2xnTXouJXHS6xRMtpv/ibha7ru?=
 =?us-ascii?Q?Gd9hx7nknJB64d5ANxXxVTyQPf5cvtUB3Xp/ssDjlzGwO9/ovbQoJmBcAGzQ?=
 =?us-ascii?Q?R/aWOCMHprmlME3aYdl4jk3J6BtSD7gAWSmg9aWB660wh8jcH6q1t9xda8Zu?=
 =?us-ascii?Q?BWiyA8pgRZBB7bd7Ul8bwmELrsLV5FoZXwJX+Gf3p2onY6vUd5rnyYN1yea2?=
 =?us-ascii?Q?nlzGeDrW25BIHnFu2TD6mVvcu66cPqrgiexmw5p8mKV2HwNjpadTy9sTMPCU?=
 =?us-ascii?Q?ch2O1RWCubDXpmveko8XUPoPiqUAh3qaW/pq2p7gtWa3Yn89iCdVjyGcVgEC?=
 =?us-ascii?Q?o/cIMp6gIwp4Uh3zMD9npJsInmmf2m+A+dUfgtofLOH5NzeXEiScN8dsEYQ4?=
 =?us-ascii?Q?Um+XhTDlk89SZkKRKaX0SLFqCQFHqSVo3v8VikAo4Bo8PF2pcQ9vRSuWwAYH?=
 =?us-ascii?Q?5U+jUsRM8XSXzjOn42ehq2UO4HywJ2iZxiKOCXl+QjdzPYTMKThb7xwOW7pa?=
 =?us-ascii?Q?M2WW7y03PjKxXvUEQSqmk2se2VCBZv3VBYEsdwnPCgt2V4/ZIeHyhnyjm7Es?=
 =?us-ascii?Q?Fcf9pUnIJbyNmhQTewmxd8AGQi7IK9XvmT3wi8VhpupkKks8yIJUSJ/UFKkW?=
 =?us-ascii?Q?Zj8TQVTC8dz+huHi4o06YJE1e6CvX7Ab7iQrabpg1a1L1Rbsr8Lots2MXiON?=
 =?us-ascii?Q?yb6d38REg1X/QQIOD7UM2+Hz4s1LmGJush4bjaBSqtlG/iKzC92NAkqs9khx?=
 =?us-ascii?Q?w9Z5ovmH37YfLyIaMFZIPFSBPTWCMz0xy8yqKbmzFalIwlVQP0XWBBUHajjr?=
 =?us-ascii?Q?GtkNCg5Vch3ql3ieyFvnpWfakZ889/ZeKD3jnAuAl6iUwoeE94URCoW3PLf5?=
 =?us-ascii?Q?uFo35qaiSKJlUbxSFRMZSBUlDhnwIcf5QP7Dinu6C1RunAHGbtKI0PHxjXZr?=
 =?us-ascii?Q?YVuxrlfNy27cEddKcf8tzmvv90BZLH5YiSnsrsCP8LDa7VmGppIy6iLmLST9?=
 =?us-ascii?Q?TMRzUzsLgY4VZ0yBCRN8MV+MaUUBlmxvUW/rQqRlk3qZZWXfVUqIl3BteRK7?=
 =?us-ascii?Q?TxQwVC8EFqSmWrTNUnkl6G/K8H23awhCrPe2Bi4XF5cW3SWOUjBJ6nMVlr++?=
 =?us-ascii?Q?jYHrbCozHdvfMvKNLY9lW6+W6QsQxye/NjoVVgoDQ2yUYTTOtWS04ZmQvpkb?=
 =?us-ascii?Q?KMSLqbXPK3PfZwjvJDjBg+F4ylsI4zeEdl/D2A8rh5fNvsY6sTxLo9jIG8Wf?=
 =?us-ascii?Q?rTYNN6bmjsyFBpzFxAU7IaY6qF9xnSuDHUW0oCJ1q5ZUizfCsVzvSWSXZaqv?=
 =?us-ascii?Q?wzHhhOKTUBEE8NsajkXvgCM6dzVmzNyELHBnyl4bEe57pePPrCAaW0uIMErU?=
 =?us-ascii?Q?L69u0CAsltqkkbVXcqc9O1B3pm7jmD1Y5jePkRO6Ay1Olw4kr3JQU0D9+7J+?=
 =?us-ascii?Q?FZzdRNCe0i7Hn+uo9lRW0C1miszpKY9gYh1V/lNA/yhGp/+2ePJg5ZRGEyXR?=
 =?us-ascii?Q?VM9HA/JVeQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cefe3357-d429-43b0-3b50-08df56a922ff
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 10:34:14.7873
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: G04M4NQXTcI655Qr8zg9q/s+/GWo/ij1pa+fkj78nxLF5DcNeREh+I8LKDeJDx6V6ayIniNmUhgucSAZBq/2Tg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR12MB164784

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

Patches 3, 5 and 6 are Rong Zhang's multicolor series [5], in the order
he proposed [6]: patch 4 goes on top of his guard() conversion (patch
3), so it is written once.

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

Patch 1 conflicts in one line with Armin Wolf's v4 series [4]: on top of
it, the flag clear belongs next to work_flags = 0 in led_classdev_init().
I can rebase if that goes first.

Tested in QEMU (x86_64, 4 CPUs, KASAN, lockdep) on for-leds-next: no
kernel report in 300 iterations of a bind/unbind loop on test drivers
under brightness, trigger or multi_intensity writers, or while a default
trigger's module was loaded and unloaded. Without the series, the same
tree logged 966 KASAN reports in 300 iterations under brightness
writers, at least 2752 in the module case (log cut), at least 1598 under
trigger writers (test stalled) and at least 3127 under multi_intensity
writers (log cut).
With v1 and GPIO LEDs on a sleeping GPIO chip, 2725 brightness and 2837
trigger writes failed with -EBUSY during unregistration.

For stable: patch 1 fixes the trigger write in every tree and the
brightness write from v6.13, patch 2 in every tree and patch 4 from v5.9;
patch 2 needs patch 1, patch 4 needs patch 3, and patch 1 for its
unregistration case. Before v7.4, patch 1 needs its context adjusted,
and patch 2 must wait for that backport; patches 3 and 4 apply, and
patch 2 applies from 6.12 with its refusal in led_trigger_set(). Patches
5 and 6 are not for stable.

Prepared with Claude, which helped find the bugs, write the reproducer
and draft patches 1, 2 and 4; I reviewed every change and ran the tests
above.

[1] https://lore.kernel.org/linux-leds/20260709101210.104975-1-david.lee@trailofbits.com/
[2] https://lore.kernel.org/linux-leds/20260821-leds-trigger-hw-changed-v5-8-3e00d6c4a936@rong.moe/
[3] https://lore.kernel.org/linux-leds/20260503072643.2774762-7-jye836@gmail.com/
[4] https://lore.kernel.org/linux-leds/20261128135954.186682-1-W_Armin@gmx.de/
[5] https://lore.kernel.org/r/20261208-mcled-brightness-get-v1-0-d21cdff48269@rong.moe
[6] https://lore.kernel.org/r/875145c3aafc573cffe893080fca59de7b65e804.camel@rong.moe

---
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

Rong Zhang (3):
  leds: multicolor: Adopt guard() for mutex
  leds: multicolor: Adopt sysfs_emit_at() everywhere
  leds: multicolor: Update brightness when reading multi_intensity

 drivers/leds/led-class-multicolor.c | 51 +++++++++++++----------------
 drivers/leds/led-class.c            | 14 ++++++--
 drivers/leds/led-triggers.c         |  8 +++++
 include/linux/leds.h                |  5 +--
 4 files changed, 46 insertions(+), 32 deletions(-)


base-commit: 6881bcee6db3a7a3f9ff2b5ff01a1b43ee97bc83
--
2.43.0
