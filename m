Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796898888;
	b=rCjl0mkzWnk0X+PlYKeHExOj7y5ynsxDfyLCX42PpggL49WAr29EfPj/H7imYEapXDBH
	 vdxWMsmFOJVFCdKHwZ/o6DKsKXTtC3i65n82NFycXAaJuONJm9HJpYb4J3jeYOWfJSoYg
	 IcLO3EKw4dRHXRBzds2uERh1G6ek6C8X+C/X7czBMXfqjqcHU6Z9Ca0oalGrCsmLkF4zh
	 lkwgDBW7HQ6M7xJ/9tX+0n4cSDRq+9PI1AcQlCx5oO7C69ikblYi8ilBwIoFtWhOSqio/
	 +4iCljsdXRZPDq3WcWh3Zk+rxShXtz7xh3EF5vhtkJHVPmAChvAlZZJhA5irSEDRu4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898888;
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
	bh=1nA3qS+hxrOnFftNq4FBZmrfVKYrVAOFh1UJoc3qzRE=;
	b=0c88PxpOpCDM4W3xgFCCjQW2EVLtaKxksoqoyslQXjLtvywXmjy9GLcNHWnJqJYCXv34
	 f4Dlwqb1MBPVKyYLrQHbjjuD+uYjTjJZB+bEMun4Y4GPM23D2FPeE1exWPsw6cj+g5U2g
	 fbLBtuEY1hFOWyLA5inUCey2lCGCvVQTBEhTbvcXYVu10frzTDvrgAAzjg7uFubFmqeAM
	 DaGo+C/pwvTkR3BxpsgUxI6htWiWoJ1LJEW82LzXuJaV7sz/w9MvbEf/b9m6sjkkrYCC/
	 QukHgcdskHBkV2B1h/4fJLmJU0sifp9MTtGbprXvsPWgNVDrgwHMPXRRcNdEc7gftOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=S3Kwy4qG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.11
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011011.outbound.protection.outlook.com [52.101.52.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84275606A699;
	Thu, 10 Dec 2026 10:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84275606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=S3Kwy4qG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L12uvKc+WaPj+8X9KT8FV+Dgjwwku1Zx4f0K7KyDoNA7g/LHqeQD+/Ll+lOTPvjkPSEMDhYnvK0WwgUbWUu/DBDcGgO/0/IWbQJR+QaRZuETWLo3fgysmY53FBeH+79CWSQEGBklABwIxIhFRcK6KNqc2WNfxi+HcpnX0oiA/zvfP51scGowR2afNsilmQSMbfvVcrDzZ1BEEtf4z23lOrulyFoogfo+GVIFPotctmh/I8FlYbGdjmIZnOboxylx8q5JqOAg9MBnxk61i6nRKxDUhiVCNSd9n00TJjglpEA81IaeLGldfqB9ktU/9Iugfl5byAaSYa2UZx9z+fNe+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1nA3qS+hxrOnFftNq4FBZmrfVKYrVAOFh1UJoc3qzRE=;
 b=uU+caTyADmqp02ipuBYOOnTgHmOpwwIx83m9ypJBYB6kZr76szUcv/eoSaLtPBi7GC2jGHXJisTHpiJAsHXDkvYoHs43RQ2MQ2U48b1iNYceJUlZqSVR1QZB4gCimJsNJyNUorjoK8HFQAfvIRW23aHGQqqZ1xJNjVd644pw1lxJbPA8ukTSdokk8AUUC1cuBJ77RwrdXSGYFqRByG/EY4BhaigCNhrZ0HJbnEmPjQedylTiABb2p9ZNJVBtNj16iytkz2HGOt2qPAtQDO/19+IBKGXCrBL+HrUXeJOHrp5kllzJs2pq2v0r0YQbZOADGD9MQucWBFsXEjE3PCKJNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1nA3qS+hxrOnFftNq4FBZmrfVKYrVAOFh1UJoc3qzRE=;
 b=S3Kwy4qGCVpu6Fo3P4i7SsZI17z8iSGBmXe5T8oNC5bd5Riu+QjEhoMVGlQboj04KZnDTv/1NNZqRq0xj0r2w9/RRKSTPZgrXGnQzyKBhFLwKv9r9SL/A+SiVC4EzppzZEhThL8xT5fIJsAl5dYD/ls/sQUzOGmxyUMqcpUrDBJFP+Vsbx9DLOQeK/02IdNc6cmFzofDHMaJqpmDxj1Bg8wF3Aw0EmDnzPsPIYN3bnFYcle2QyL7vw0NYQDQeO8R77kwSqYNQQSV3Xb4ZL6aZG4IoDZXWB3fp1mPVOCpqxeaOGqhLsKruIdKWX9x0LaQigCELVXVHfEvXY5C13EBBQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by CH4PR12MB164784.namprd12.prod.outlook.com (2603:10b6:610:522::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 10:34:38 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%3]) with mapi id 15.21.0688.011; Thu, 10 Dec 2026
 10:34:38 +0000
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
Subject: [PATCH v2 5/6] leds: multicolor: Adopt sysfs_emit_at() everywhere
Date: Thu, 10 Dec 2026 11:34:10 +0100
Message-ID: <20261210-leds-unregister-v2-5-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210-leds-unregister-v2-0-aambrozewicz@nvidia.com>
References: <20261210-leds-unregister-v2-0-aambrozewicz@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL0P290CA0001.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::15) To PH7PR12MB5974.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: e6d3b5eb-db40-471c-e22f-08df56a930f8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|23010399003|376014|1800799024|366016|261022105027099003|261026140227099003|10067099003|56012099006|261021123027099003|261028144727099003|261102123227099003|261009223027099003|261021121427099003|261026121527099003|261022075727099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	QIEeEXfIavMevj2G+o6uwejO8HGeWQolB+XbFCW7zlb5xz+5a058OgJatCT3vdfHqbx0SOWi8oxXsJxaqftQf0/dT5SNaO49ddUcoPO/zUYHduukmDIMbb+T4cRVd2TnDEfqPSIcoGdLWc5sJ6cvzUKVhnQyoLHhUW1+re1wxK1mJmxctNtvKCOB2ktQCGcJSlChGWH4qdFXBDrBw8mp3UcmRvJ0mdhG1GKiW4gh1cnN19XXnqzpgzwYsdyG6sHfE58aclUUk9MLO5az1RqpFMtzeCLKBz5NvMxVwn84B78yvRiAFeFhe+87zXFVaUN6ymyPQShJg/D64fRjG/glCJsDROl5FzltVQniP4bm2E17301Cxgn6vSD1UNwB88rxo2nVIwbdZLk6urF8XTZJegDyWaZt2yrWB59DUcKt+Evdm3VeMYINHhKMiFCgjzc+PTEIglhFLkXKaWHUTl6Q0gEnlbiV6ATl0tYkd2GvJL3k57tHVsnNsheCqKMF/6t5oDOwR0iVm0NC8sKtAxFynOkt/3wKrVSbWzGmTJA1aPFeF0ToxisDWRcR57BOQSXSQKBoC+gQaJwUFR0wP8pAkp4qkkQ9/OGlICJxlV/USjtWC/qCti7LmqW+z94RhJ2UHLSx8xK0CkG119ECGwbIUz1CohGDgvENRh1vP7zcUNk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(376014)(1800799024)(366016)(261022105027099003)(261026140227099003)(10067099003)(56012099006)(261021123027099003)(261028144727099003)(261102123227099003)(261009223027099003)(261021121427099003)(261026121527099003)(261022075727099003)(18002099003)(22082099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?jwjeiNqWN8aotIPQVlLFSIAj8gTqg4gwv6oExNC/l7yv3buUspSUbYAncTTA?=
 =?us-ascii?Q?CBdnESfkhdzyISNFhmv7byAbV0ZSnkp0sMzeo75WIyQl3aiRkJ9ytAAopX4Q?=
 =?us-ascii?Q?0ulwhKqcMfdwGcbB2Pgm4spsM1OwTmZKFDfj+5/Xw40YJWMVXYq8nUyy8e0j?=
 =?us-ascii?Q?CcmqMd49YtfS90989o9pV5BmNetVjdmqYaUW3csIyS7oBVBlThWfgwpeYVzb?=
 =?us-ascii?Q?FHzA3R65Pot/okPwLjGNrY9bP8QRIYkKs+jQ7Yrb90i89jhbvnjQxYdfgQjJ?=
 =?us-ascii?Q?Dfz+AdgQDNaF/juCRWKbl3NPzTU7Hic1NPLvMo/mJtcNX7Z5cuTMnb2xP5Vg?=
 =?us-ascii?Q?yNYlHzESdx82p7up4KxuZfQW5SASS18GcpefOFi8utsANbP9u8oeV5qbj0OU?=
 =?us-ascii?Q?qZZtY0j6BgVErWt0dllX3ZHyJtRvG0Em4vY8sABy3CPPFqOX0bPUe7yPxwpt?=
 =?us-ascii?Q?i2e9Evf7ppK/XPEx84c9mfPUYWFyQ5Z3jNbKyDJySv2KAUZHHnR3qZiIxVzm?=
 =?us-ascii?Q?B2vdBlEjNztah3WDtOhaPqWiYoWVJG0sX89It7EC014INmwIf6I/5HQRqhFD?=
 =?us-ascii?Q?hdOkXd8eVDQm6mFWqdoLPzYrxdSNihkjXcO/xLN9ImLz38Cn+mKPnQgzMuMW?=
 =?us-ascii?Q?sFgVxjbMTMtKV24Wk0BVdbDRjTNK1MYbtk6UGObnlbm6+xcN9Ieu91efHsTZ?=
 =?us-ascii?Q?/mInGOPMHHq84u2o0lvW0uAeGmNqGeTYoC4hdCu4gbKhyXoZ/4G9Ka3xtXBL?=
 =?us-ascii?Q?WZtP9toEfdvqXq4epwzbayD+C1kooNpfQc9fsDa6lY34OQgfYE6i0e15lrK8?=
 =?us-ascii?Q?UqMXj9aVuel23KuRB1QPY3ZqhfpcP9pHl0BfZ3q3zD6ZD5c7nDaPcsM9hN1g?=
 =?us-ascii?Q?THoy9JbKNvuw1fpjA1fH7ejWgf9i/xLWqErB0xuhNix5gi2o6DcXJH27rrKX?=
 =?us-ascii?Q?dgF8EKHFKxzc7FpsLeXYExF3no6TZ5zFa6reRX6QEWRHmYg6b3V9yv0MYREe?=
 =?us-ascii?Q?ctBJ76J1iJfjyavco55ZKtbApWnbLdkLKIwz79F9KfXPdmmhj3uvs/RTzERJ?=
 =?us-ascii?Q?XMSOo/NWTZnghkhxryI9306V1+Huuje+Yf1JIVO2sQTGTD3g5G9PFhrcOlb0?=
 =?us-ascii?Q?fM1LJkvcXv3ez8undK/Gz/JuNto0Og8W6TZFMLR8RRGsmoQ8RhwJSlXMWkaT?=
 =?us-ascii?Q?SONrJmU1IiktJBNdW4p9Wt23oPb4QBO1SHelBhvcBbXJ6gKjIVSAHTtXyWRu?=
 =?us-ascii?Q?J33NqAaGsXSdBXLtbtD0oOh/J9+ESGBPzAHWcnbGzxkfwE0IJaXlVdp+VS3f?=
 =?us-ascii?Q?QRvoSZX1AIZIE4jq6dnP5cc7c73qLhrAZUJkLedPOJrmRxvj9SAnNsAc6yPr?=
 =?us-ascii?Q?e0e1YsTcTUeC7m1Ba7otUirOCFaB5/wnzembC3ysqxDz05pgVxvFwhm3veN2?=
 =?us-ascii?Q?uaOZYg+JKjnPiWyGN/3bFzj8/PkwWkg9WPtp1XH2HUjEfP47cQD4wTwhWApZ?=
 =?us-ascii?Q?YeNAtcnZS2E+c/ShHuxgi0Bibhnig4pjgg2gOSejEGn0OLVLAt12A0nk7Om4?=
 =?us-ascii?Q?QIhbrNBbozVO0jpS5lGePlIB7bVBgE10G8MDEadmOnEn9159tFDIpYgZHjTe?=
 =?us-ascii?Q?7yycvfNLjHZeANUo5NLa1XVOOYaSGQ6rqp8Pu5WUdp4O2ZKNEHuJvWoOc7Fs?=
 =?us-ascii?Q?nXGNa2LqqPm3l/SZvyYlGbhCBcgHfhr6kODolw3JVGnLvPC4aeZv3F5A/dR3?=
 =?us-ascii?Q?A+7x2ZVS3g=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e6d3b5eb-db40-471c-e22f-08df56a930f8
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 10:34:38.2379
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZJyyd2Q1jwtDn0fgvuceEKIk5wnw6tYLKtxXorai6WvakCsVDAXKAj3jlbK5U8oxXzoOgd3pCEB8h9jlBjl3uQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR12MB164784

From: Rong Zhang <i@rong.moe>

Most multicolor LED attribute's show callbacks use sprintf(), which is
not aware of PAGE_SIZE. It also assembles the string in an quite
inefficient way, where the whitespace separator is appended by another
conditional call to sprintf().

Adopt sysfs_emit_at() in every show callback, which emits the content
and whitespace separator at once. Once finished, the last whitespace
separator will be replaced with a line break, eliminating the said
conditional branch.

Note that mcled_cdev->num_colors <= 0 has been rejected during
registration, and a !CONFIG_SYSFS cannot reach the relevant callbacks,
so rewinding the buffer after the loop is always safe.

Also add the missing #include <linux/sysfs.h>.

Signed-off-by: Rong Zhang <i@rong.moe>
Signed-off-by: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
---
 drivers/leds/led-class-multicolor.c | 23 ++++++++---------------
 1 file changed, 8 insertions(+), 15 deletions(-)

diff --git a/drivers/leds/led-class-multicolor.c b/drivers/leds/led-class-multicolor.c
index a1286ce55918..040197d26401 100644
--- a/drivers/leds/led-class-multicolor.c
+++ b/drivers/leds/led-class-multicolor.c
@@ -12,6 +12,7 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/slab.h>
+#include <linux/sysfs.h>
 #include <linux/uaccess.h>
 
 static unsigned int led_mc_get_max_intensity(struct led_classdev_mc *mcled_cdev, size_t index)
@@ -58,12 +59,10 @@ static ssize_t multi_max_intensity_show(struct device *dev,
 
 	for (int i = 0; i < mcled_cdev->num_colors; i++) {
 		max_intensity = led_mc_get_max_intensity(mcled_cdev, i);
-		len += sysfs_emit_at(buf, len, "%u", max_intensity);
-		if (i < mcled_cdev->num_colors - 1)
-			len += sprintf(buf + len, " ");
+		len += sysfs_emit_at(buf, len, "%u ", max_intensity);
 	}
 
-	buf[len++] = '\n';
+	buf[len - 1] = '\n';
 	return len;
 }
 static DEVICE_ATTR_RO(multi_max_intensity);
@@ -116,14 +115,10 @@ static ssize_t multi_intensity_show(struct device *dev,
 	int len = 0;
 	int i;
 
-	for (i = 0; i < mcled_cdev->num_colors; i++) {
-		len += sprintf(buf + len, "%d",
-			       mcled_cdev->subled_info[i].intensity);
-		if (i < mcled_cdev->num_colors - 1)
-			len += sprintf(buf + len, " ");
-	}
+	for (i = 0; i < mcled_cdev->num_colors; i++)
+		len += sysfs_emit_at(buf, len, "%u ", mcled_cdev->subled_info[i].intensity);
 
-	buf[len++] = '\n';
+	buf[len - 1] = '\n';
 	return len;
 }
 static DEVICE_ATTR_RW(multi_intensity);
@@ -140,12 +135,10 @@ static ssize_t multi_index_show(struct device *dev,
 
 	for (i = 0; i < mcled_cdev->num_colors; i++) {
 		index = mcled_cdev->subled_info[i].color_index;
-		len += sprintf(buf + len, "%s", led_get_color_name(index));
-		if (i < mcled_cdev->num_colors - 1)
-			len += sprintf(buf + len, " ");
+		len += sysfs_emit_at(buf, len, "%s ", led_get_color_name(index));
 	}
 
-	buf[len++] = '\n';
+	buf[len - 1] = '\n';
 	return len;
 }
 static DEVICE_ATTR_RO(multi_index);
-- 
2.43.0

