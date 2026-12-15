Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797295993;
	b=uVsyCHIdwRHF1nIcrYNV16d3ppJsZXeV7dZf/tihQx6I37WjB4gzpYeOUeuiRivkAsyT
	 reQJOfGlkKtMDvpn6vXgNZ/I3jYSU06Y3GJJmr6ehZV6h9EpksCbabTkaYilbpLCYEPvF
	 7z/6178lygGqHtTIWDpz1zXlm+r939t4LtF1K4Qmc9xhJE5PEIp+DU9oAUVQu3rTmGFMv
	 1O0iOjokqeuHWqRiTyGfzsdQbE9x82O8uGV2ON4x5qveijBOHnMdF8lkWPQ8bZBb00cPs
	 LZ+SaTIEjL4r5oMJfGJy9r0tLIeJ1Xyw2uJ1hQ4CUM+248yWiUMLRxM9js960aaCOLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295993;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=jGq+assaFPhg1cujsDuzUqJsYAvLBVp+fmtVjhSg5h8=;
	b=Ca4EBE18di5qBBWHdbTVFHzp/RJhSONpURysPzISJKre+M+IJl59ULjZ0m+pHqiAUeDm
	 a6LMcv1Tx2BGqZBt+xx7zZ7++/eyuKl3cj5A36/xj0diftR8M5a7ZTlVRSMIniRqmM4MX
	 Vrk7EIT+Om2PWa0r0PMXJLG5Z5bnnAAQ8h7Tf32323f8lvYCCZlYUJf/46LBf9xt7Frrc
	 2za573lQKdskiiNDL6fdlXwmzjxHMZ7x/kYqoAUvxEmXngDyqQ4gQRzoLEv4v0ffBWU4q
	 6YXLxtVrrsfAaa28zKQm3tb/lzp07usIN2mlAv27FY/3YWYKU//HlGodPd00oM6MToQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=fyJvG+sp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.8
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azolkn19012008.outbound.protection.outlook.com [52.103.23.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F14606A32C;
	Tue, 15 Dec 2026 00:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1F14606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=fyJvG+sp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RR4gE+DabCRJHkFWonH3jy29ggVxqnGmmWvLj/aZv9TDlP5z40SWDwJTsmsXrYrXdnXsYerttwZIvvAgqQF/QAJfBe/Rk4qC8AKPENihrIeF98KRn5qCkj+KwwOvwc4VjutVSHJi05QhJg5D+y0xU+bw2paPeDsufWdJfyX+SlnJfD+JjN2nl0nsov5WBw51WK7oTGtToPfuwRLJpoMYapIIw4aodtGOrgdEjaqyFt960CIdA0A0YoUIWX8upns7eeKrdtqWsPXNzHFToSa2A4wiPDpEUVFWR+Y3PMLbIjN/0zYgL1QN0x4cUBzrLjq0v5eB1hTumPOxSN9vCIsKYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jGq+assaFPhg1cujsDuzUqJsYAvLBVp+fmtVjhSg5h8=;
 b=spKu3sl3iTjnLG90zK4RMY/k1+6TRIh9NPNXRViko89+TUiv0elxFctGd1dCylJgAR32fxYo5aZuml1HIl2bzgnEkBZeIEjukMr1KNzy5u8SVTWPFR/bBuMVnCV+FWCa1xmskZLGN6OR/Iy10wV/krgoaxf5px3+ipYlMIlIMmWbsyS52eCmQkwH+FgsiZP8f1yZGdUrRipsZ2OaYk8thXE6mBRN7BLMmb8UkSKDrJ5XGBpLiwXmVAQgMRRAYQIhC78AeK7fUrE1xBrFrCQA0GjER7zfRnEBG9QaMy0q1lUyVgS5834RI5lLOzbXKquVIaYwJVIKOji+ZO5GIBIuIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jGq+assaFPhg1cujsDuzUqJsYAvLBVp+fmtVjhSg5h8=;
 b=fyJvG+spH83mhLJL75JKYOVBGhbXuQMrhb4Un4gXU/2D/mMkGRAjxVzWmLVmwG8bD6yYLbT4b5aQTRb5IL2VWSrA3XzIVJGGe7xH1aOFw21GRIHKv6dXQGtWRpQxOpaPbLoVHsvNOc2fIxvVJuZCdYKE9DP5CzsPtKec29O1aUtMUOUZhQJv92tzfLljgIyX1RN/RcP7TQHzOtFrqtKRdkfwIIfhLEiH2IfbVF8+/otPfbcmogZ3NlB6if7zSSesNO4a9jr2FI8Cjm4UJfKbQZ58IH+eB47DU+LacZfDPPTTrMhhE3Znnef3FuIkyLCi4p9SDeysY7An2xe3Q/y+Tg==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by IA4PR12MB957498.namprd12.prod.outlook.com (2603:10b6:207:100::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 00:53:10 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 00:53:10 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: Wilken Gottwalt <wilken.gottwalt@posteo.net>,
	Guenter Roeck <linux@roeck-us.net>
Cc: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	linux-input@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>
Subject: [PATCH 05/10] hwmon: corsair-psu: remove initialization order workaround
Date: Mon, 14 Dec 2026 18:52:26 -0600
Message-ID:
 <SN1PR12MB25287A3EBC8AF05656CC4233A55F2@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <SN1PR12MB2528477FB56F241E10893D71A55F2@SN1PR12MB2528.namprd12.prod.outlook.com>
References: <SN1PR12MB2528477FB56F241E10893D71A55F2@SN1PR12MB2528.namprd12.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0PR08CA0004.namprd08.prod.outlook.com
 (2603:10b6:610:33::9) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261215005236.14062-6-chernyakin.victor.j@outlook.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN1PR12MB2528:EE_|IA4PR12MB957498:EE_
X-MS-Office365-Filtering-Correlation-Id: 25068df9-252f-4400-851a-08df5a45c9ff
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|24021099003|51005399006|4140399003|25010399006|24121999003|22091999003|8060799015|41001999006|5072599009|260925184616899003|19110799012|15080799012|23021999003|40105399003|26121999007|261111164911599008|440099028|3412199025|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?UxS7iNf7HuFBiaQYq2KJFDb1YXdfSijTqVrs8kdNKfidb/tN+4aJqTFYy3yG?=
 =?us-ascii?Q?2HSxCejeWjFgEIX5EONKL3oKeX0QZhANJehoqsklhkKFESJyrarw/TLVhQtv?=
 =?us-ascii?Q?rmQjNp7vXjj47ksQ8CiGARFI3TSCPHUfP9Luld1K/j76WrOt8Qm+N4bPVUqW?=
 =?us-ascii?Q?2X2r3d+JSOrGcByQes6tUvu4I+qIytaRlOwsMXiRsIgLQMdX89l4qzeYuH7c?=
 =?us-ascii?Q?WmQcu4/eEU2G9AEo1wcPrcPnnYai464xgawOZ2SpAFUL1QKFoxbN77qJN3bz?=
 =?us-ascii?Q?1dgOy9FLBQjZNu7G7/o4ty/2Ijrq+L7Skl3jSXhtvd2nMeBeNBc0yOL6rdV2?=
 =?us-ascii?Q?9v0ELh2AKZ74jAJbcFmYRIgGsAp7V4byYZ6w1ZjOgorV93APWQNpx121bYrE?=
 =?us-ascii?Q?dWCMnF2rTsCWE1KfFijxYUSKd7jkiocA/bqhVl87XzdLEnV3yKLybicXnmmc?=
 =?us-ascii?Q?vUGNiT8j86LkF38NxPUzTO+ClVsTiS5FKwPBNKdb5K7cJmQlybaXfz3gzJXo?=
 =?us-ascii?Q?mC42HxZvwfJctWcx5+wrgROk7Ly4j3GrfktGTseK+sB6i0qt/MP/YdvegSpe?=
 =?us-ascii?Q?7rrINOwU3/8w9+Fs+f2+bIM114h5gE1MyY5aybQZobqvXHxqnNt3KNG+PUnN?=
 =?us-ascii?Q?Lxda3hYG0ZtHrmmjNRXI2y4/sRde+sUen70zVNWUa114S+lEMsEQTZo7I602?=
 =?us-ascii?Q?xtEdVy4nj08Gqlnqp1+Z5bkMV5JOyhx1ceumAS2cxF6J/TcNpjqa0ZRhBojr?=
 =?us-ascii?Q?b96SeCIajGd+QZHSWCWlkMAg4Xbcl8c84ZzYCCjn2VHuCL1RJV+F+GWEaX3A?=
 =?us-ascii?Q?8EMLy8QmJa/dyi/9pRrdFjKKCZ4sCkRljLqmYC/ZtSUNptWCG1CGw5cVAVGr?=
 =?us-ascii?Q?WTZ3VQCuTaAf3EGpe1kYFfLj9h2gpcuml8YlnU0+NdpCMLsbS/6BZ/+5x1NV?=
 =?us-ascii?Q?ydNU7yyVEalda5ZVWcVEDkCBrJn25+KKvFc5K2HlFl4lGk1WKQKkWcpPVqTA?=
 =?us-ascii?Q?xNAjRj45iEoQD08Nxj4h9nFZEVcQwI/juFTZ03cuU2DTKtqNJuddG3wkWQX+?=
 =?us-ascii?Q?ldi6cU6GV4rcgX0rDV7RaxCY8Ms4mw=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?mZSQrHyN81rDXOA7Z9NsDpT3whBUgYkyfDFfqLL2Qg9PQZFC8y4O3Fqd2eiB?=
 =?us-ascii?Q?Nkaq1lrZq7odqAjajarcMxwIJBOA1UIo4LAS8VrFgQJzZGIbgD60HAmKDIOS?=
 =?us-ascii?Q?xzJ4cYYvbsAsODwBO2DtAqWt7/ujNLH0iPPRDeMCMaol3ESyhHDV2HEgNEt5?=
 =?us-ascii?Q?6cz08HKd0nbjROcxFwP5nQt01oKtz84mYLOmk6wnCc2oFSSl4IY8mXOTGesT?=
 =?us-ascii?Q?bwamLqVwIV4va1m7+pRQCTQkrEiI+A9ziF7beAkwaw4fvRgdiE6YloDS5rYE?=
 =?us-ascii?Q?qKbTZ6jbBXOOGcZLEYmcuLSAqnW8c7GDqMvgu5/0m8FUo8VzbDJslAwlRzE+?=
 =?us-ascii?Q?1+rUtngdUumEcCMmBa9z/lgCbjTOpC6v4Rg1Wm9PeqmCE/FximGopUn+5LRI?=
 =?us-ascii?Q?v3ioz4IH5VndBUTbdz14nkMdosRK48EKsHqoWMIr6Atnyh79xryUy6WJO9B6?=
 =?us-ascii?Q?wa5Sm40YKw78SlraJVTvq5LC715N7F+xTXt6AKgjU7fJc8BJHk8HgFQk5cXC?=
 =?us-ascii?Q?mOsetJ8+IrFffVztLdjDaglAnRIdZSqcEfYogoexRCk6HAuglOSu6vnbZILd?=
 =?us-ascii?Q?jSd9HonkrlW+/Ar+gSOkLORu9xVx9X/PjpHsIKuaNYcc0gudeo3LyHPgAj7d?=
 =?us-ascii?Q?C0q7VIDKW5Ojw4iPE2rdcRvXmk7JwR2g31FZayw8sbIrnhkBdVkPx8rG2xDD?=
 =?us-ascii?Q?iXobTRsLlSYSYhfPyHDPP3q5btbMtMXXv5pUs8mqDMa6vkppzIVlF8TO9kVK?=
 =?us-ascii?Q?eufGYZobj3nv54FXWWmBNbrUyW/Q3uEICWAlPOzgBVIBzoeG6g/O/ZnrX+eo?=
 =?us-ascii?Q?NzOzUthGsheHI9xuJP76WpOt8un3hxa8hatGcRXyyy86k8aBOiPdtujzqx9N?=
 =?us-ascii?Q?JIViYODQD5xtOUU/Qqca8xuX6Iibe3vfieMq1lCVQfnBSMonnXGdQtr2h8l3?=
 =?us-ascii?Q?aNezw45tfAdke4Q94ThRX5SQ7RmeBxRGLP+3XfA3bhHf8Kzix95fHPo46vtJ?=
 =?us-ascii?Q?k+Ryz7C6VHcCz6YioJ9uRavP48xUJshjxdzY2rWvsgeuAWZ2mreUF1PkbPAY?=
 =?us-ascii?Q?h3E0EDcPaxy9rh/YSpiUE7N9drDpZeSobOmBCIHK9im4KfHm4MIClnLwm4NG?=
 =?us-ascii?Q?YKLC42fJIl0xztoL2e8i9e17qD/gs42YYGsoaTkG0s1Hdl1JyO6PGM3NAjrP?=
 =?us-ascii?Q?13Zq0TgNDuWBpLga5qkrwdP1aoInVfn/jefLMENvmwYKgaJj+v6aOCv5Y4Fr?=
 =?us-ascii?Q?0ICJh52dm5GOR47h99b454Y0xagqBvUUQBcG0uF6toL6PlBBh21+wUPqStix?=
 =?us-ascii?Q?vmtXGhvGyKsXUDt/bPqNGKet3t2u/4sZ5LG8wDwiWBg7qsq1MYq93twwRFBR?=
 =?us-ascii?Q?cvfXSx+qCLnkfxYACbttr2TjLPdsrHs/zLUzjE37Rf7sVrh2yA=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 25068df9-252f-4400-851a-08df5a45c9ff
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 00:53:10.1785
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB957498

This driver avoided using module_hid_driver() so that, when
built into the kernel, it wouldn't be initialized before the
HID bus has been registered. The init priority of the HID bus
has now been increased, making this workaround unnecessary.

Signed-off-by: Victor Chernyakin <chernyakin.victor.j@outlook.com>
---
 drivers/hwmon/corsair-psu.c | 18 +-----------------
 1 file changed, 1 insertion(+), 17 deletions(-)

diff --git a/drivers/hwmon/corsair-psu.c b/drivers/hwmon/corsair-psu.c
index 2d8c07131821..0184c5f10c16 100644
--- a/drivers/hwmon/corsair-psu.c
+++ b/drivers/hwmon/corsair-psu.c
@@ -898,23 +898,7 @@ static struct hid_driver corsairpsu_driver = {
 	.resume		= pm_ptr(corsairpsu_resume),
 	.reset_resume	= pm_ptr(corsairpsu_resume),
 };
-
-static int __init corsair_init(void)
-{
-	return hid_register_driver(&corsairpsu_driver);
-}
-
-static void __exit corsair_exit(void)
-{
-	hid_unregister_driver(&corsairpsu_driver);
-}
-
-/*
- * With module_init() the driver would load before the HID bus when
- * built-in, so use late_initcall() instead.
- */
-late_initcall(corsair_init);
-module_exit(corsair_exit);
+module_hid_driver(corsairpsu_driver);
 
 MODULE_LICENSE("GPL");
 MODULE_AUTHOR("Wilken Gottwalt <wilken.gottwalt@posteo.net>");
-- 
2.53.0

