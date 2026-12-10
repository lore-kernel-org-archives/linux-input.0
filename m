Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796898875;
	b=rAXgcG2mxLKsExYXKv1kvGRMNMWeBkTdqtxp4elexoZ4DFhTSIewjR0Cj/P4R19Eia1E
	 96nAVP4kICJ1ArdjFoWooVOf7YCVsYlFSh8vxN2vcY3ktsxP/xJ6w7CKn/x+Bv4g8IjqJ
	 r8q7T5e0cNA069XBfJJ+WTS+Bs+SICly5xcB+bhlyvwg5qKW4SLH6CKbFmxp8D8K4BGdN
	 /cWZ9R2xYTKBcr80aV7Udg7UYN/2cufOOG/Vs819sRkYM8+oA0FylQEu41mKrjGYrh7Gs
	 5Nz7RN2q0kKCVgUYtQBWaKC7WRS9YaU5FNE6A4IKNcDdcAMJWc2o/6vpzQCcCYCx7iA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898875;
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
	bh=zbllN/7Smf7GKadUBioe+uFA8CW/0vhtVaeRK/kTWvE=;
	b=mFyiCeqIjfWIYFeIyHtqVwoggth2pyJjM8xDGVyeEUIQyX1QYxL4Mr1C+HutwWADeuH/
	 OUIh33cdEfz4owZkPvT2W1zfO4bjFjD76/GxEgbrLq92Cc2LYSAdBgPrfDdbwBoXebcm6
	 uwwT3ISLOBFcFoQOTk9SUw7Mnrz53zLW6Q+0QTLoECwd+F5FXv69Ofy+LxKgINQAdUdyS
	 Mia8IZGrnlWO1E8UN9qgdl3K5Z7A8uxEK7u4/87pnH+VjQDJ0BrParpigZFR5oQjZhABf
	 u5n0eCqubHBQYrcitLmyLBtShaRh5W5qSw4PvgJfXBpONFcza/83/XOx74smHHrpkDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=APL6ipyo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.49
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012049.outbound.protection.outlook.com [40.107.209.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E34A606A32D;
	Thu, 10 Dec 2026 10:34:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E34A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=APL6ipyo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hqcGxOq1NQ+FYif8xlVSNaujLvoQo9ysR+HsWqXXxPMrtjtI/jQeFCcGnim1tJkqrQTh7LHAQSF+l+l6Jds1/1o6ekhoIl9QaEAOIReNEkbEu4wVBlySjJIGAOGqa7YGs2iYLG9+SpQvnWNbKFVssMBA6hInXc5pJMIzv+VTWS5Ph1B5gbF4nbQUzMc6xVckIguM11KaoSkGgEHyfGI2Z5xoVtHpofAuwDolaWvzdW6sXNRs6Q2IQGstzoAazl8g4hBSkAgpwpbzpu7bsKxHphEd0kYUCCnRad2fgCueaGX/wZdsZ+zS0IctOQAd2iJcElnKFpHfzNe+roP1uX+F8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zbllN/7Smf7GKadUBioe+uFA8CW/0vhtVaeRK/kTWvE=;
 b=qp5FzUkfyTsg+yzrUd0R1fjJqz1CrcJ+Ilz8vXEp76tuv4W01Ub5ZNsYAVh5nPxUpNcupAvs0Nnd0RhTo9hFDmXKGTmHr/gIoT8jJuL4t7CbbeMLeT6fdsdwwDF/a9eUldiaWFo4bjZ2ZIP1n8RJtrYY+9QSriQj2KJMivyFfj3IxRZ1yzrpS7AcvoXFxCooLqsC/vj8KCaVkO6V+Vwf0dXZmJupK702UGgkrAvmMl46P5bId8OjDSFsgvdjypYsH3U4PVIvsZBAKw+dV64S1d5gKAzdUV2cVscSS7l1maHxkhriB2EntANh23B/epVuJnxOfB/AGdX7JptbHs/ETA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zbllN/7Smf7GKadUBioe+uFA8CW/0vhtVaeRK/kTWvE=;
 b=APL6ipyoe32j/a23C8WcYDn5lyvD+gBswcKqmL5WGFX39cthahxSOoNhmYdHobDW8GXx7teTKoPM+WIVV3b0S2VfUEDq8JBA8noYhcOzbO2nYsap7rf8nE0svaXe5UosUr4WL/kJdEwS8yCAmpqWRiKaudAU9MTO1xUU9Sf6v8F/1tci+oRurpN1/ukwKa2ZB12xlbuZRPGtcL/XfuXl3T3yTKjTftAEc+ymPw2Jp1x9Gm+m0M0opF2m2g6HZSsNMyPZRjocxbdt09KpMKt0LnEXmOcRtGoOeFeWzNj1YvHB/vqEXI1T4FbD8ireRbZuN/82pSHlbvL2lYsyplEjaA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by CH4PR12MB164784.namprd12.prod.outlook.com (2603:10b6:610:522::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 10:34:28 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%3]) with mapi id 15.21.0688.011; Thu, 10 Dec 2026
 10:34:28 +0000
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
Subject: [PATCH v2 3/6] leds: multicolor: Adopt guard() for mutex
Date: Thu, 10 Dec 2026 11:34:08 +0100
Message-ID: <20261210-leds-unregister-v2-3-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210-leds-unregister-v2-0-aambrozewicz@nvidia.com>
References: <20261210-leds-unregister-v2-0-aambrozewicz@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL2P290CA0015.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::18) To PH7PR12MB5974.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 5cbb561a-bf40-4c3e-31c5-08df56a92b27
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|23010399003|376014|1800799024|366016|10067099003|56012099006|261021123027099003|261102123227099003|261009223027099003|261021121427099003|261022113327099003|261026121527099003|261022075727099003|18002099003|22082099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	YEO65hDibY2U55NHYa/lCq/CCNuBjm9BW3aHKAHqUDDfQdXkP/MmlRGgSs1lXhGiN8SK1yKL6AkmgahpaQ/zSxy5z2EqOaY2DIRXlBDAjyD78CxKK6VnczHedZ9ZlCGr5XzdGKDwz6nEi5CrZXkJkzzW3he2rjw6PGyTvPLumqQUAeDNiq80rXNtXLP7wBrckZPXef8w/Km67Uretfe7NtuSuQeNeVSxAi1+fG56OuzIJaqGH86QWAXmjRUjdJ1uVkoVD8JeE4jS4nyEr8oudwLIPllXqVamrPnjSqh44/OIEiXkHk/9hJRpGl3aMUT8ShKDNaFa0pL8YdyEChQtCSWG2rWm66qmYtSANZgt2istuFpRyly4YQb7TaeMcsOmMkX1nZKPQE9v/8eoiuYHyTUAAO+cF7/uB/rxi9S6cIbDK/MQcuWhFcf+/r2RJkY7zGmG2XtBEShZflcI0ndlSsoRhYILmsdduIFkq0WgIQqQlOBFUYSGbSfIBCny1cc8RnU8BpfZGmiDLMRPlXKdSwsngKrqkvmMA9i/k0tWkwgwgUMcB6dFDfO5bVElj6rquaTTMMWV4772Nq61ADxYs75+I9T73xxUQAYHeFXIUNbkECkGuNpOf6SongatkbJrKhQLU7h2F1EfGchs7RTe6e0jXct7pysYIxZgz6GMF4E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(376014)(1800799024)(366016)(10067099003)(56012099006)(261021123027099003)(261102123227099003)(261009223027099003)(261021121427099003)(261022113327099003)(261026121527099003)(261022075727099003)(18002099003)(22082099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?9dz16pbkdyQrFFn+eW7OpByIyzof0rXtxY26Aos8BRpPlcGb8U1DagzTzfOU?=
 =?us-ascii?Q?9Hmcw26urfXbtQFPhERgePTEVLALBpObnOkp4V9jFX5AHDriZVf8jhGYaqtE?=
 =?us-ascii?Q?weWOvzmsa4299USfqXepGF20bzd/89WxgD1awEGEFt90ZQbJmLIU/VrSq9K8?=
 =?us-ascii?Q?FvNGlCzpSCFY3SQzAIZqREC6e+VEXg92aftga8gO6GrAaafUNWC6vnDyWsYS?=
 =?us-ascii?Q?D0R/LMKCNPAphrCSU5+MGfRL9730TV6zXastwxvCmdCOJmWrPPKsBmoOtbtv?=
 =?us-ascii?Q?f6Sz8yoM0Uchyj3DE9r8J3yYHpdFDHJuYJyUiRr10o6vWSGL9W6V0BMPOSJC?=
 =?us-ascii?Q?ak3lDM7KMUPQvMLiOAHO17FUKu7AdFPnjITnIBwjoswCCHDUmDu6m7AruZug?=
 =?us-ascii?Q?8afyWAt+57JQjLn4ywBG0phJitvWo/pzvf+LWvhQs3hsOL/Cj24WDiw5VGKJ?=
 =?us-ascii?Q?iUeBZq20JKTqIXqjqNFEAW/M6Y1wNG76Od4PIk2Zm0tGMV28MFXmedCLNcsv?=
 =?us-ascii?Q?Gqkx/63BN3EDrejv8iS01AEp5vm3+yJSRhmndLAPedhZgto7BMVlSW8YA5C2?=
 =?us-ascii?Q?UwCh5vG2RbViuMZUMwRLwuTGrp2V+s7hqL+e+Cxx4fR2vdwR/Wz57YfXPW+U?=
 =?us-ascii?Q?Gpf4jbc94Pb31SZ/fxM1MIfZswPYA/FYOFjt5cEZTFozBn86bhX1OK/6QG0k?=
 =?us-ascii?Q?VqpWUN44rPIFYL56DnSURAX85mLCoH9LGDfXs1Bb+bS1o4eW7FmXU4caFvVg?=
 =?us-ascii?Q?3rnk8GStqtFe1vxOuGNzZH2XzJ/g2LQvp1b/hMP+nd6+ifSEwFYQubX97DaY?=
 =?us-ascii?Q?Ddba1jtZdw2u+FY6As56MdXQOV3b9SD+LXpg8j1FwdoM9jtyjmdRns/Zh6G2?=
 =?us-ascii?Q?LepzKx08ruA4dvaZQjUwz0aYgNjiSaCRAlnPQIWq2fWrBbH7rRtrkBoAblVV?=
 =?us-ascii?Q?nqtOSMpwEGAhareruzKCkMUus09dUwKcvB/6PjgvkO5TMCbEm1mHMzR/fzj+?=
 =?us-ascii?Q?aa3u0Staryg4RQ0mlWIFFCp1DTCDSU2QRW+I06NhhhnZ0y/VBSVogxNPJUXm?=
 =?us-ascii?Q?EhDKYmWoIZI+kiS6qGwdMjzUbQlbaPyjFvyYK3P7Hl42GYUhkyQ44Swnd6DE?=
 =?us-ascii?Q?4KqeR/J1snWbmCcEeJJep/7gIPkqlzJHq/YOS4hYrUfRizJfDAAaMEI513XW?=
 =?us-ascii?Q?aRE6BngT0fdtnLc81lqCxI9MAIEcJyQ2YIDjY8hXn2tniSXGIcFxzRDKx6vl?=
 =?us-ascii?Q?nLJnh5tu7nfRPajkhIQLDIN1GLXKak9Y6e6MeVuhWs/n4zlicxlHhZXIqbDe?=
 =?us-ascii?Q?j1U7Jh51qmqmJzcYlZjNOqibWMQmdqDHrTGcUj91buvkTwsAXEjDToW1feok?=
 =?us-ascii?Q?xAHi/uslX9u3ax1SSlsJ//x/rDoJXr1mSdtnV6LVdD6j/DXcB0/q5pSXEcPO?=
 =?us-ascii?Q?S+IFmtWUKWQ0+rMTLMRGHpkKg+JD8vcM3xlbWbKVqdAAzq9/AFkswu3AAVRw?=
 =?us-ascii?Q?0GYnFXMurfRmjDgboU5tr80qOVMd9XoLZStC/YNd5VkRBhuVfTU3Gl68Nfkj?=
 =?us-ascii?Q?pAiklxCzpoV6SNA5fuFxkOOPr44RatQjueMKvnycXMP02s8ltijeMmlJg0k6?=
 =?us-ascii?Q?umgmrCIEgULtjTc408BINeOk1Enqs9Kyf4v1K3syly2/00RiuHIpyTefZhMJ?=
 =?us-ascii?Q?C90KHv4fXZH77+kTDJZzYdIwOUMKy2hutbG6tjC9AIK4N4iIQcCQDy8Zq7oT?=
 =?us-ascii?Q?WBkg+WG77A=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5cbb561a-bf40-4c3e-31c5-08df56a92b27
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 10:34:28.4321
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oV7b+V4owOUOgq6qRaKfvqnSpxM7lM6kA7+v75s3AFugHlFsJm8aN56OIX6nCH21qDH9vPpbCXcpkViNxrjWAw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR12MB164784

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
index 59d46f8a90d5..d33e618e43e7 100644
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
 #include <linux/uaccess.h>
 
@@ -78,23 +80,19 @@ static ssize_t multi_intensity_store(struct device *dev,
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
@@ -103,10 +101,8 @@ static ssize_t multi_intensity_store(struct device *dev,
 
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

