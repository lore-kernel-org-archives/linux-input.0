Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797328623;
	b=n2Z7+DGHHXhssNR3GasSMDLLZVEo6SgJyKTgwWBY2QTEvrGgame5FaQmGvIbInLiDa7s
	 PIx3MFCU0vD2BBk3FegIItyXKZk6Sp0+8soQOTzqDLaNDbaai+G1gQadc7glaAGENYrDM
	 shFVl76ddTGc8V7ZEvvnPy1qS35HWRvrg3Vx/8WgIS/qY3h6fFdCVEUxLdjPPe3w7LlOz
	 bVSxRxy4iR4TRZYgmCAy/Rn000w6ylkI8GP8dtcz8aDaxPj5ZkGXOocxyjVmN7j1eTgYh
	 uFf1Oy3JS/atZ4hXmfhFMd3hU3yykBGeuRx5TzxR+uRhxPIvMuRqZuboT/AJKHE9Nrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328623;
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
	bh=OW6cVt+/rTLSkX5dBHOCHl2KdZP+AiSR0gcoR85mwU8=;
	b=4YpwO4iv/x34H6OheoYbo+MjhqtNAIyYoerhLl3pGNcWXXVLzUkF5QLZNtwge6BF8ux9
	 EdMgV7mdGjfzXhIHTCGBM5J+lap7iMY9PSoXEW6+73ieX+o1Ff4PrXia4dRJf/FGdbSc+
	 CwrvNn8KFui9UKhH4K0WvwNcOPoeO+ZM/jj7aayiCfn5NM0s0m+OAX6G6gut1ws0Vf95v
	 72N+iRDL/BZ7B6sziTw2QRxpXSb8gdZVpVfiXgPgusd7XJuGpQfEBZbXVL+s2MPpZAjK3
	 fjLTQUq1ufhNk3Bsfozhv5Wf5wjTlqxZWVbUuLkRRzNzcsyLPKfMfTXBZpnX8h7JiNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Dx0ip35M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.62
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011062.outbound.protection.outlook.com [40.93.194.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAD0D606A693;
	Tue, 15 Dec 2026 09:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAD0D606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Dx0ip35M
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NvaQyn/LxFPgTKnz5IjiqYNfMjdSr6rKVqCekOnZjM+uYtVnVS91L8fh6bJotYJPpSxgpSGoZ5eQMkSW/XuYP9fd9s/finJvrXjKaLh4cir5+vW3vAyeEStTnDPe3GLrZyyGtSsK7NWuXgBCs5dnnjInHWcswaqvpkLS6OcSN1TzPYXBkJHqcgzQtHorEidpqv9GTf76z/nzhVmj0CqjQea561xvD/l2pCOLSlhJox9M5hRt/+7IQ2f47c+sVMR4dCcCek1dBLmRryCXXD5939yxJZgA0XZzM/YJK8pt1qVoTWIabs2mBK+z7nTovq4q7P+xoD+YXDId5EK1X2vrSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OW6cVt+/rTLSkX5dBHOCHl2KdZP+AiSR0gcoR85mwU8=;
 b=KLD7fZY3FRTdbx5X+B+tuiTBhvDajfn5uVFKdWAE75ZgmV6Ob4e2GI0OFHr0yYjTL79ryX85qkz5i2+QgZvWeLfa2LEjkAOZpPmuE3xG3MbGkOioIN7YQ/GVz+sV5EIA3uWbFgJAjselWM2c/EIji2hJjds4K/wdcfYovOFlhGuKenQTInOwylNCHBH3sqdekr9h9dKjwlh6vWHV1FM8hmu+u9papB1zcJNBOT3O/+QpIz3xf8BnSj8ve8HzsKmhaWP9ZyKXVN0k8WU/AW4CsGOBcd1EgR48Q2YzZtxDeqhJrrmXckVh7k7Ycwe2ciUW6xnEd/zyHfjeugqDI/cMkg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OW6cVt+/rTLSkX5dBHOCHl2KdZP+AiSR0gcoR85mwU8=;
 b=Dx0ip35Muh0ZGzYa50QveoxjHWQfNbcFUFm2oXiajwbuw5/sPc40cl5gF5MfjYQH05gAKyyt3xe9kTdOXX3pznaYms8LmFyRRB/bYAnLg1ffMfmFuIdRiiXsbcL40UHZbK1RALJ3FvdwR0g8XFLu0RjJVaOo8iTWwjbBhcw9wnm3ZcELLoOyFGx6RZsMtMB0m1Cu6llMNwXpZvGxFC23F0cOPvXjoITepZfX5quXQio0xuEAqizZPNV7vlsXjIEe/ZFRhbkB4U2BNUxaRSUogbmMolt/VltOBEgIlT4s0mNgRgA8aQb528obaSCS7WHxcu6/FzQVS1JxGjLt6SsRxg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by CY8PR12MB7681.namprd12.prod.outlook.com (2603:10b6:930:84::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 09:56:59 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%6]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 09:56:59 +0000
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
Subject: [PATCH v3 3/5] leds: multicolor: Adopt guard() for mutex
Date: Tue, 15 Dec 2026 10:56:37 +0100
Message-ID: <20261215-leds-unregister-v3-3-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215-leds-unregister-v3-0-aambrozewicz@nvidia.com>
References: <20261215-leds-unregister-v3-0-aambrozewicz@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL2P290CA0030.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::16) To PH7PR12MB5974.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB5974:EE_|CY8PR12MB7681:EE_
X-MS-Office365-Filtering-Correlation-Id: 096ed750-3e48-4495-efb6-08df5a91c29a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|23010399003|366016|22082099003|18002099003|10067099003|261009223027099003|261022113327099003|261021123027099003|261022075727099003|261026121527099003|261021121427099003|261102123227099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	3KHuGAhK2POBcR1IENYlBf2WPMuw+bkI9gU4K4c6TkJGR2O3QZ6eODE9HBtF7MRh9Sy4HnHG4lGULrBYRQdufZrVb1PK5Qvn1C2B6nEZO90210CT3jZS6OyStxAvh+SzoGzCs1kXO1vjFEPrJ/HAFHn33ZrsfUU2pxSNpKfx0slo7Yc3AoEj9TvEvyA8LhaeWmYfTEZoyfbtgNpx97bMpV1A64bsQ6iX4ZvnwCkwk0E0EMNUuMF/lpO1AEx2a/VW2okcGG5Lb+LVaE8SaySyGsoZKHem8tlpfP+0he/mZisn8KWjAcnPQd9cLSQMRUUfKMl3HE8MtclDh1GUN+cwUYTVXZS3E5K+x8oBs+F+BE6aCRE8IIDgFcdqR8WlZiHOFyKCS3xruoV13S0tprfHcQWavGXiBi4h3p+piKMtMkNIeo3N4uiIuCVtaeW/uiIyuc6pK8tV87e97qsy29uz4FWB/4TeMaWd6DcOfCHEowJNdufMBEtz2rKPd8oSmlUwrucpHaszUW6ISmeLOoI/w7ocleRKFo1BYwgII2bq7M22bdxsi5SO4Jxlg+s6dqJ5UDbqjh+OTPtxzg7cRvtGKc3SOMLRiZ1e1LjCNxT7FsK/tut3NcFtBPU5kgvDnFourBTKZJN2HfF0qhBBlCCeE9ItvesloUNQ5+B8nlWi/8o=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(366016)(22082099003)(18002099003)(10067099003)(261009223027099003)(261022113327099003)(261021123027099003)(261022075727099003)(261026121527099003)(261021121427099003)(261102123227099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ngkWanitP8cYdU2IA4YHxJQ2SLldt13B6M00BDrIRm2VqCw5LBLC1BCx52dI?=
 =?us-ascii?Q?WuTIouWNlAva7XmJM5It+F3tUF+cNGJy41UNk+jjk4FeL0yd6qzYT9Lo1n2h?=
 =?us-ascii?Q?d9sY+HdT9g4dPYNugGS9ov7l2sdRuRCCdI6KZwaeb7kOH/IGKJ7BzzT+giA1?=
 =?us-ascii?Q?F7YJSbm9BOy2NWtJvtgT8MOG8UAQ3sNCIpyMB5+xKiddjz4fXRj0rKscVcOL?=
 =?us-ascii?Q?+6EOU0TZvDIQlYM+YOHy0ixOf8GvOPFFf7Yi/eqMrF32/RCoxfpVK2Y7ME6G?=
 =?us-ascii?Q?kgKcrcHpDbVEOgHUCaRhSUQbPwt+7vPP/xft4Myb6nArFow38bDihQy66WRz?=
 =?us-ascii?Q?fACcnyLyRoO153YjHc6TH8/KUbxzQX5ChUl20bttk+ULUZNISBEdt7c0D/eh?=
 =?us-ascii?Q?/RRtbD8/pd3mbB+9VIBPQJyRH5IlJesHuXa4oT2wNpXkl+1Ezkm4xdUrE726?=
 =?us-ascii?Q?InwztK7Xr6oyzoh2qn4inoziOXjeHokx3oiWh5YO4XXAdKm0KdZMBRZCiMOF?=
 =?us-ascii?Q?of0GfX/DPROQKKT+DEQDMJecFH97AmoL1NzFVNX9tGl0yTlHSVaI+dAYGs9C?=
 =?us-ascii?Q?8coBLSVqAoTj6+r1Dwuq+ZRKIB04BYot1SUuZBTbzgcOdXBmgSBi7635vrXj?=
 =?us-ascii?Q?XSSUZ3y2fXFt3fEJMpwjFV02o3G0vnH0kksbVMIukXq1ZczpxjKp/p7VOXzY?=
 =?us-ascii?Q?ImgCFn06ngR7nEUrzUHgIE4En1yKNmyrMsV7/CubrrjRDkdkfbnAAlOyx/d3?=
 =?us-ascii?Q?ui5ohoUzhnCsWZlS8g8yHG46uu51CT13Jk6+pdt7sCoad6bnVhIgraq/IZ90?=
 =?us-ascii?Q?W6+Q2RCCFtZMr+w0KcZm/t3wc4w6ZAxn6pnaO5NgepNRyEriLOjgwWHUrb1L?=
 =?us-ascii?Q?T8UrxfQPDUu/oe3GRFgWU6jlq/EncJYcO4siLZZS7mfMfwXeCXe4KETV1a3B?=
 =?us-ascii?Q?D+n1X1ORI4bt+JB453cEiL7d0kap360H5bCLn+im3kVfkPdudAcyVTgietIG?=
 =?us-ascii?Q?CqIQwxO1c9O2aCfKckDMIXrfPckmJKKYdWxhNk6cKRQpz6HWLz17VRPyMGPo?=
 =?us-ascii?Q?4zg5upl8bYQUb21VF9lXwCpvIr4TdUpiwV8KwzjJjVDn6GpCXpYbXLZ+nc0/?=
 =?us-ascii?Q?23Umh1rfLAg1YUf+faETiuDzb70qOpRfLVjlSGC52S5r8Jr497Mw1i8AXPiv?=
 =?us-ascii?Q?GWHDE6E3cvpIqhH0Tna8c85IzZVzwRm42yQeTvse7R54NLOE07dd9RKGwoRm?=
 =?us-ascii?Q?+WlPeRblwqy1O0MzYrD9Sm5Ki7MuqC2fsIZz/NM47JCId2+XDnza6T50du5s?=
 =?us-ascii?Q?psIfPCTp0AvTn+79n4FTJXOdugAkB2lJKSfKTvvw/Quf8h5c5t/PNmlUj6k+?=
 =?us-ascii?Q?cZJ8N4lINDc/bIcQE3QkBrDUUWh1h3P/BtsAJj5BDN6CRP/uFoTLS0XbwUHQ?=
 =?us-ascii?Q?fPYu6yZLALd+pBRmRn6DrBtBOtbjmIWI4ol+s7uJXTmcRZ8FXM+NYn0WdQ+a?=
 =?us-ascii?Q?RHGlPhpEJi4hb1m9XldMT9jWZCXXr5fDFDF07Q5tjhixn+kWW4Xuhurn6Go1?=
 =?us-ascii?Q?bsxm1RbdW2NyH39k8msf+9jRFkr7zWlwHigeaXAJDs5trDA2CMxyEwaEDTHb?=
 =?us-ascii?Q?Wqjm1YKChDlo2Fob0SQ42yGYKZbKWBdg6b2FV3RhMrum8sySWldafee6ZvXU?=
 =?us-ascii?Q?u1rpV1KSYMa6NI9gcPR22zx7ehJcZ3DwKSPxNU+EqIUGh+PBLT716MNBAjp0?=
 =?us-ascii?Q?R1L+H0sjTA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 096ed750-3e48-4495-efb6-08df5a91c29a
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:56:59.3988
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hkMN/5Jp2BrQ6FviE1K75V7y+IxPXuzxDVpwawsKeiSznKSyndVXE41IEj/Ryz8eXKmNq9dFKGC//5CWcShuuQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7681

From: Rong Zhang <i@rong.moe>

Using guard() makes the code more readable and robust, as well as making
future changes easier, so adopt it.

Signed-off-by: Rong Zhang <i@rong.moe>
Cc: stable@vger.kernel.org # needed by "leds: multicolor: Refuse multi_intensity writes while sysfs is disabled"
Signed-off-by: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
---
 drivers/leds/led-class-multicolor.c | 22 +++++++++-------------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/drivers/leds/led-class-multicolor.c b/drivers/leds/led-class-multicolor.c
index 8a74334a801a..81b38697cbce 100644
--- a/drivers/leds/led-class-multicolor.c
+++ b/drivers/leds/led-class-multicolor.c
@@ -3,12 +3,14 @@
 // Copyright (C) 2019-20 Texas Instruments Incorporated - http://www.ti.com/
 // Author: Dan Murphy <dmurphy@ti.com>
 
+#include <linux/cleanup.h>
 #include <linux/device.h>
 #include <linux/init.h>
 #include <linux/led-class-multicolor.h>
 #include <linux/math.h>
 #include <linux/minmax.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/slab.h>
 #include <linux/sysfs.h>
 #include <linux/uaccess.h>
@@ -81,23 +83,19 @@ static ssize_t multi_intensity_store(struct device *dev,
 	int i;
 	ssize_t ret;
 
-	mutex_lock(&led_cdev->led_access);
+	guard(mutex)(&led_cdev->led_access);
 
 	for (i = 0; i < mcled_cdev->num_colors; i++) {
 		ret = sscanf(buf + offset, "%u%n",
 			     &intensity_value[i], &nrchars);
-		if (ret != 1) {
-			ret = -EINVAL;
-			goto err_out;
-		}
+		if (ret != 1)
+			return -EINVAL;
 		offset += nrchars;
 	}
 
 	offset++;
-	if (offset < size) {
-		ret = -EINVAL;
-		goto err_out;
-	}
+	if (offset < size)
+		return -EINVAL;
 
 	for (int i = 0; i < mcled_cdev->num_colors; i++) {
 		max_intensity = led_mc_get_max_intensity(mcled_cdev, i);
@@ -106,10 +104,8 @@ static ssize_t multi_intensity_store(struct device *dev,
 
 	if (!test_bit(LED_BLINK_SW, &led_cdev->work_flags))
 		led_set_brightness(led_cdev, led_cdev->brightness);
-	ret = size;
-err_out:
-	mutex_unlock(&led_cdev->led_access);
-	return ret;
+
+	return size;
 }
 
 static ssize_t multi_intensity_show(struct device *dev,
-- 
2.43.0

