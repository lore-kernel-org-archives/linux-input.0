Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796898869;
	b=FqBdnPOiphELCGeXh7UiH5Ke6fSvlaw9hd1NC+bpXA0PINj11/SOvqQrNLjNYlj3Mklb
	 82abLGul0w330ltnfQXuUzb78RYOMYKTt3vGS/h2SPcC4iugKOaf0imM2ZLHbeZdpEPYX
	 dd3ayculDL+EFy+oQnlMS7YlJY+Uh90g8fMP9e1iqcYXbDe+kax3bTsmmOI20WaHTSwdT
	 VMTndVdc4KgxUnmYfv6LQplLd2kpORlIw2/qJVgTd/uuCKYy+WbIArB0eFZSyWU7nvsRq
	 gowHJXBJ7rjztrpkLH2kMsYo50Pio2Oo/03pJ61k3lEo6EYQhDonSIl0iG881mvkpDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898869;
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
	bh=WGKFTr0pNlnjn6zFwgJw6qAsVp6kLvze819cfry0zW4=;
	b=cDm6qHO6gQ5OE1wU/FMpIjoONhldL6rEof23T3VeUlFeagqSXlE6x21OxRLRVs4fGrHW
	 m6rsP4yUhx3zG+96iS7xw1X+f2l2A3bLViddPNXHmtkslNHI3X3wNdGdq5JdsCRywIgVp
	 ZoDFJjwRK15w8vNZHQkqY4pJ4xhNKu1Gw8CcN8zOe/xsoAjjmYiYL6ALPNBD0ZPAKoLRM
	 dGFEPsbAvkvh5GdhGwrKiM7zZ84iEu0Tp7bzmhtf/fWgeMlKO2nsNd9k00ssDjVuOtHIT
	 wDjKJD8qrgNycn5TupmTeZ63wotxGKnVvlZV9u2ofW7yyqN9PgEqmPKYosYLTcMPxFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mp9UGkKQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.1
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013001.outbound.protection.outlook.com [40.107.201.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B0C8606A323;
	Thu, 10 Dec 2026 10:34:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B0C8606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mp9UGkKQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XLJ4qTJWNmS+RZEcHFLbSSseYTCi4a1iz6HNo+9wyORl2Q50rjgu4mx8S61uG5+Ed5zjk9UgNBG2HHTS821VaVp4KrlwRZzZ2xDlEypfjrD6S8c35rSw4bZfOpEUFUz7Zr9DaA3t53xLhQJqZr7uKAjocdJnIyMxeW3qFiqrI10HySBYa7wYoaWTLCgQToDHQ9VWNWRMnGEAwT5j71dECWtvBC8GwI+zpYw3eMJ0eSVQD3w9pdWb5puTlp58mrBG9SVx8He8iVQ+pzXpYFp0O3Za/wrDECGI+HjOR3KnNYRKSbZGmQ1yXybS8r+DIKjyM/5WaXORSarIRE8l+18iSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WGKFTr0pNlnjn6zFwgJw6qAsVp6kLvze819cfry0zW4=;
 b=Ya5lRqWYjEZTM7zm4YCKi9hVzsJZjMQoYaecr4uRBuRAAiOrqmJsEqj8uxyRYo+1rXzpnpDdvRjTNZ/p3N+3Lz9x0ozaAXtiodxAaj72o8Ph1EZPm40eD54FzuonjBHwBs9dIGJxiBsEWG1BbM6pp++CVbxzWoLeCH1OZNPZ55prV45AGBSJvHkJ+wEcEe3HjzXdxwLWgBttDkk1E5lS9z+/3Ym1/kZCFaWnUkgiYL4obFyQjxl1zNweXajRrE5g2r3/D7KGxO2pmTBotelMHSLkdkbvyFzjqB45B4gJJjqGDpQV+eFydVVV3bXD/ucPsOE14x2bvC5OIdsYASMKnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WGKFTr0pNlnjn6zFwgJw6qAsVp6kLvze819cfry0zW4=;
 b=mp9UGkKQTeB1tnHBLbUSqwgnEKgCuh8bOzXkNf2iClXshsXDALhzzxUkHEExt523llXpA/kcdU3oopJjGG3SWL+Ghu1g/n2lhSuJdAiAFisIv42awCESVrLJtFH8vWqji/UTxYSzsUSD9lZzpQrotYZ5HmKco8H2Ul0J9BDf5RdESdSeOhckW6+aXWJY5w+O6BgBbSDnJAgaOL23Kxh/BYfADzbq7zLS3nvzKEOjSBlstgWVvIDvT8hIES+9m3Br0JufBjoeA9jW3OmcqmvgHLbMGy3A0P5m9p1dnJvsV9Df0GPqT3a8/I/vztr2WpeRHk28VetL1okutnP0GMJ/Cw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by CH4PR12MB164784.namprd12.prod.outlook.com (2603:10b6:610:522::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 10:34:24 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%3]) with mapi id 15.21.0688.011; Thu, 10 Dec 2026
 10:34:23 +0000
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
Subject: [PATCH v2 2/6] leds: trigger: Do not attach a trigger to an LED being unregistered
Date: Thu, 10 Dec 2026 11:34:07 +0100
Message-ID: <20261210-leds-unregister-v2-2-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210-leds-unregister-v2-0-aambrozewicz@nvidia.com>
References: <20261210-leds-unregister-v2-0-aambrozewicz@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TLZP290CA0015.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::11) To PH7PR12MB5974.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: e299b8f1-c900-4350-b15f-08df56a92877
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|23010399003|376014|1800799024|366016|261102130727099003|10067099003|56012099006|261102123227099003|261009223027099003|261021121427099003|261026121527099003|261022075727099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	gyiyM9hEEleQDc2KHUTVqlhFNQZ/xfe9nL0Prc2/Ur801EwB5d0vd03IWTMiQ/3SZsOO00KAsMs6fyHrC3IelyU7YP4G1o0iKDjluvjEs7znezfO/3nlnaDgbj5DNFfNwkPniwGbZhYWURZqpoxlUXn44nPDeCExAh0EY+D5KzEV5aOfS2qopF7Wpt37aNaACA0lxR5k+ifvRcrKwzJGgzjiimZ5v5uA6fKbdRfXaSvNNa0L5J8ketX59jlp+vymeSUL/mey6z/eHzrQIHuFTMuZkHyFVGFPvSEmDK5wOhGMJo4nXEFqsUXTvwFNQpFDEiu9OCvNSJO/zyWC6hcTuv4up989LXSEultEYotst0JClcZ97APoJaLnt23IArl87I8Wrco3pzAx+OQKkfVeXmlTzoTj/SclFifan7yiR0a1IdhwopIUVE6a29zhY8Nat/CZrOgG+/JK2ppiFz44/nbqzSFBCacJmyneUDJOBhFe/nhgjlJKH4J5n18NVZERd/m7/T8zQYjrTBU+F7J+1TS9tAi6X2SQaMx4Rl9q5qjeFs8oD38X7Y3XOK8kZr0vPGQ0rfrxUduPLjl81afIk59ijhXJI3hr06d8qP2cVhQv0cKwPCl+p2hPY/RG09Q8gE1oEsP9JYMGsxu5+OpQh1Zym3eYeAkDtsioZZ9HZLo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(376014)(1800799024)(366016)(261102130727099003)(10067099003)(56012099006)(261102123227099003)(261009223027099003)(261021121427099003)(261026121527099003)(261022075727099003)(18002099003)(22082099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?awo9YIZwaBMW1tgGspM+kWAa/ze07sdDGA12jGf2E1H0cYfnTh30Zy+Kp3Ap?=
 =?us-ascii?Q?gijho3aIvDRrjua2qaVzAoJ/M6Cs+2ux7IGjVVO2sP3yj+lnQ0o0BWp8RmT3?=
 =?us-ascii?Q?Z3O5pCjuLZ9dEVS6mHpy0+unwbLiGsxlVGRQuRNo0BuGTxXyy7MyCExSm2aw?=
 =?us-ascii?Q?1qPV2VivalKQwPSs1octr4FSfbaH17S3BVYFLTiNu5G50qwkgnhVjpI83+BU?=
 =?us-ascii?Q?5xBgs870wPnyT2O7VO1ZT2RFe1AqN4pQKL4b+AFI0NrTDHElxK97+CfwSwhb?=
 =?us-ascii?Q?/abKvqkTeM+HdqjXRbIQJHW0TbvG3xs4H2HUY7zsT+biDv3wN7HIwCbqzUEG?=
 =?us-ascii?Q?DJFxiOcoZoNvnrFO7AtqTItb8yIJ8OI/8NP7VnyEilex2+aW4iCNwoGbfVdA?=
 =?us-ascii?Q?NIrqr/XlXNRGjw3NtaPvEV2PeGkqA7uP79hlfEkmPyCD7xrDKe/VTobTTX6x?=
 =?us-ascii?Q?mm07Z6wwqQ32l0Ly/eRY/TTtvVOfH0+8rp2+wXFQNekBl7ZX1SCpjmwBFuZJ?=
 =?us-ascii?Q?SUUfGhqk4Mx31CH/j/UxAFVK8p/NjPSw1R5On0y/OkVnlxC4mUPVgORSBpMa?=
 =?us-ascii?Q?VDaNmuwXMY4VIuBZRwUMORhNMpLQpMQBViFhG5BfoRaUMvx70M/9gcphNKd2?=
 =?us-ascii?Q?yAJeasZSE2RrH51i3cgr6PCMUhDRCdgvLi+B3Tfx3TmR/jaXWhRZz9s9YMXK?=
 =?us-ascii?Q?bJUnb872Z2OVpynn/Q2a/6Yky0Rak0bFL+DzFrqmAf6cUmlO7aTj69h5H4/n?=
 =?us-ascii?Q?xn1wWhWpGwAgNwAbuKzGSKxpuRTEzv1HStnd8ZjBE/lRj9BHAjrcInvpMpfg?=
 =?us-ascii?Q?ChbUml2mU+VFaZ0CjKIrgCPehm9pqCfsKmy4KaI4teTzmrV38gtM1KdRF0md?=
 =?us-ascii?Q?2gtjRpQDfWkfoAocMmNbWmXkqVTCOOPOff6JOtuxQIXIaHbiqfXI0bfz0JpH?=
 =?us-ascii?Q?pQyGqgHcSg/xYJVMdrJ7xEtQJh74eOQtbXP0VkgXI/W+as3LP5kAUbDINphg?=
 =?us-ascii?Q?ti0xKIaDnIAgXZo7YHqzz/Im1w7aQ56fB1vwq/Df14pdstZ4QwKPW9KPatpx?=
 =?us-ascii?Q?69SoeMoV0UWXmlXr4YMGs6oRx2IgFoq2pO30SLxBkF2Gz7plu+Ov0nXCUy+Z?=
 =?us-ascii?Q?tRLAZpdCRy3BeasmATuXJ7IshUcWLv9KIAazuBviLdYMKM9e8LZfRaLHvETi?=
 =?us-ascii?Q?gnMpxeW4mPTUPn4koOst2KSvpIKKTGd2GzWMJZm1qmfS1vyvmi9uH4s0m/Er?=
 =?us-ascii?Q?u21W0x/VW/2RdJsA1eM+ldi1ti4nww9X29RbuUCpLBgksCsXxg9lJ+TsbDli?=
 =?us-ascii?Q?D3SPbvVbhagw+jEkHxq2MV6wBm7n0Okvqv1h2EoYy7r7YaaRbvhFnEroerP/?=
 =?us-ascii?Q?XPTQ1WxgSHASws1es3qtX/yKt5NYg2gOf1sHEaz0mt1a1o1b6SVgCjvp/b0X?=
 =?us-ascii?Q?7iFFhdO3lXppegUn29R/qFA5BBrhfQI2AXMBL5HhcTrjxgND4T8lRlNJpPzi?=
 =?us-ascii?Q?7J4m9ZWKR9EhoXr2VTAGqD/TcwkQvKA1A8jfP7EY0lBPFdymzC2LQjeWKh/1?=
 =?us-ascii?Q?0vxxUX64of9FeEjaErYQGCKfPaO3fCXRxLDBzpAv4RE6UUDi0j+UFk2tODqA?=
 =?us-ascii?Q?7CCR270dLSmhJsw+MEVgEjT6VsKItb35Xgfs53FDFTZ/jA6KYFn3ijIzyrb7?=
 =?us-ascii?Q?3lFonIBz2xmmha99vCAQj2cioXJYoZ8eM+8DetJTEMufaxtVvw60w66aAkCq?=
 =?us-ascii?Q?o6ZB4/+yfw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e299b8f1-c900-4350-b15f-08df56a92877
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 10:34:23.9220
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: llgBL2lqS1bDzN1HbE4zdHA5Nft7wiLQOVifZ2F9Q4CAgcUq1xB4UwCp2V3ba1eHhh+ca6XXvEIQiMlufS7veQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR12MB164784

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
writes once unregistration has started", or before v7.4 on a backport
that sets LED_UNREGISTERING under led_access and trigger_lock before
removing the trigger and clears it on registration.

In QEMU on for-leds-next, unbinding a test driver while loading and
unloading its default trigger module gave at least 2752 KASAN reports;
with this series, 300 bind/unbind iterations gave none.

Sashiko found the race [1]; Claude helped reproduce it. Rong Zhang's
series had the refusal [2].

Fixes: c3bc9956ec52 ("[PATCH] LED: add LED trigger tupport")
Cc: stable@vger.kernel.org # see patch description, needs "leds: class: Refuse sysfs writes once unregistration has started"; before 6.9 the led_match_default_trigger() check goes into led_trigger_register()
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

