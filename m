Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797295993;
	b=KmzqCdhWaKAvRsqWuRzVK2PVSppTppsD/3veI47kPTeoNYX7hBKBKF1P3RLSTb1cvf+m
	 esdraM8HRK/8u8TG8fk1121+XQWBaqovtlNyl8fr9UXka207Z793zllYqjQDriMI1NcaY
	 iLnpdcG+CUFjBW/OL2A+aCl1yuhlaQoFDw6PkY5hbGSGSRtWLrpNnonBQpyYvlE7tp4P0
	 pU3GvSsFLDbnGVHCju2ua+F88/0gtJ6nUVfYiNeKnvXOgeNVcSL6k9+HP3CKMuBOpvs4K
	 kHWX8OhD49lgGNN54djEoaq3nl+6KvY2GQM9ioshVdQlfyLwoimIMQh5yaHV9ThUrjw==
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
	bh=Z3/7Ek9ZRm5vVRFVrh19cJHCtdfzivko9WxcVsvbZ/4=;
	b=fh3cN/x5UgBHWB0UKuW/SBKFOzvB+gGRhD2o5MG7vDB4uy+c0cUnVh4uN8DHAwb2muaa
	 anH1+qtSzk2YZfsEeTBBj/jjMsJ1rwcy99GhOXp/9xGnAGwRFppYQsIXCXRHn08JN0MDn
	 taCEUnWydB6WMWQAj/Pc3l6z4gsBfjr7V5kMZDqmBfAMcDP8/huRju0rnMBRyg0ShfK3L
	 YTtBE5U2hHmRxwtfh3UsQw9MZSFoVtAgMRB5c4+bYpgoqvCBmMDOdRdvUUyG0GNX1Cy2h
	 NyM+CJn7FNAOH7GPrho80V3ZBo0KyfAVq74xEiMxEqcXp+j8x47WBXm404nMOxwFeXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=tDTkrNMj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.8
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azolkn19012008.outbound.protection.outlook.com [52.103.23.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58BFF606A683;
	Tue, 15 Dec 2026 00:53:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58BFF606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=tDTkrNMj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fbLRL1hiOkU04zD0UdNZVlefCtvRuskxmpu6+Hmw60TVh+Ey9JE8741VwYixpJUkQ6ADdYlR9Udn9WNRL5ry+B0m0mDkj6f4IekivoaujKyznLivdgx6S49NElfl7c2LRZDoXbR1d0Wv4FkIWUVUYX/iXeJpyd2AO9RyOPSdkkaL8sjwEs4r1TsMXEoDN9D8k+9fzbHyQ08As0fxPwMGXT784woKCqePyMW0xvikHM2md5t/jOcicA7h9nkEQTQ1ERcMxl/rcH3bTAkQOeAkVKNANmYhoheUJoy0d3Jql+FLfdBJSHRTWCEPdhDnlNUux9EaQ9LKwr6uuHQThngKUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z3/7Ek9ZRm5vVRFVrh19cJHCtdfzivko9WxcVsvbZ/4=;
 b=PK9+3Gnnf7+w1SFmtPlLcC3RKvYtHA209pa9BqGRjlRaPC2aMO0c8XulOmjX0w6fffJAO9yfEvvxdW8RPlt4X95oBRQZ3N4t5i3QIXpd8ECKVlOfPhbKCntkjaTCNIVjocjRz1k4L9BKEf3kOtH0kwpY+bKKtXjNHw02IdMdNTp8EccIeHf7Y8AAIZTJw9q+n3v0Dhc1HkWlIi7XBB/UdDB/zQqa+i780vnpPn5IolaY8Sgz7wNc/vkojVe3LUMIHQmwaFNyIacmK8PKuTecr5Ww0JXCcZ6FAAO/2n3MIGLVncCjqCFdoOxMSL7RwiUwt6vitbRRa9I1nvUJQNwoKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z3/7Ek9ZRm5vVRFVrh19cJHCtdfzivko9WxcVsvbZ/4=;
 b=tDTkrNMjVmzc78Tc2GLxm7YUSbb8/xLe/Z/PlLdLQS2+/hDGOgbAPtyiZa/TFHEB//G5qUZyuTCGOOBYFDD0BUU5hp/A6wKrmM7WJmJr3PEFK8TBEyH6rox4VIDcmV5qFrHDmEKZmtHQqA5s9oPHnaY5gKL0Szb4L5whodRshrCRneBFxQhHDjGPgRRcegM9shAQArl3dLBvncSkiRj48+KbhYaTFL6ydUM+yxBNztNKNBaAv5Ob5glEOPRvBb8+zrFKiXkF/oYsDMg31fAY79K4gTrn4T6JHRu3NiYegXbyeZultFy64Ij/mADOcKyO99fVdLXGhxCM99waa7uMhg==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by IA4PR12MB957498.namprd12.prod.outlook.com (2603:10b6:207:100::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 00:53:11 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 00:53:11 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: Aleksa Savic <savicaleksa83@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Cc: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	linux-input@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>
Subject: [PATCH 06/10] hwmon: gigabyte_waterforce: remove initialization order workaround
Date: Mon, 14 Dec 2026 18:52:27 -0600
Message-ID:
 <SN1PR12MB2528B7401D86F3580CB65172A55F2@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <SN1PR12MB2528477FB56F241E10893D71A55F2@SN1PR12MB2528.namprd12.prod.outlook.com>
References: <SN1PR12MB2528477FB56F241E10893D71A55F2@SN1PR12MB2528.namprd12.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0PR08CA0004.namprd08.prod.outlook.com
 (2603:10b6:610:33::9) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261215005236.14062-7-chernyakin.victor.j@outlook.com>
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
X-MS-Office365-Filtering-Correlation-Id: d9fbe574-f0d5-41ab-f725-08df5a45ca8c
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|16051099003|24021099003|51005399006|4140399003|25010399006|24121999003|22091999003|8060799015|41001999006|5072599009|260925184616899003|19110799012|15080799012|23021999003|40105399003|26121999007|440099028|3412199025|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?Pdsv1HOMaZExfIgzBKdBuemdYN8CEWAyXSJB6tJrtl39fPMXXAIkCt/tmmB0?=
 =?us-ascii?Q?K7s9YfcLXePq6afgLUIA7GkIr1qf6/MYL79qEKsuzGMo779iju9VoRt/yPwo?=
 =?us-ascii?Q?BpdOen3xaJzSS/ldYP/K8aLZv1Ya7HSudTzI5sGKIuBKOjvViPy5Pioacbe0?=
 =?us-ascii?Q?0P+hIuFTewsY0CI7NOs9V4WCvwszPOwR/KLpOggargLE7K8Ff1BvFGQuxUm1?=
 =?us-ascii?Q?Y9AZeOuCdc+dz96SxseqzLla99MuLSd6jAs+gfGaaloSsKFlxSMQRUs9JV30?=
 =?us-ascii?Q?IoMs3/eLXgpCMs30BHPG9v0JcU7iqd7aLN+VFZSKDk88czAfXfTY6tXvFwaO?=
 =?us-ascii?Q?DU5vKFAB5ODRBfaJbP36kHaVvcNJqMkdQFCqsQQKMcmm26HJ/2VTmM887Rx5?=
 =?us-ascii?Q?mKgVwkxb52Zq1AfJvVBpbwZ4wz2J9ADe3Rokr6vPu6dNk4GSjxD3RHERv/GY?=
 =?us-ascii?Q?8wvPfWtFwq4Zm6XZsU5DEg8BgcUSqJ/Mp8pSIvXPyy6uAiIj8iPLmLyqJdNk?=
 =?us-ascii?Q?ZG2EFvXeoJNnVZ2Es4rZldtYvBbIFUBHk+aC473PfrKpnK/0XMHKHwMDSyjd?=
 =?us-ascii?Q?ee/0W6D+2DZhVn70DL7tOod5GyP7Gv2556J1+JE/55NEqAT3cUrg7nEOb4HS?=
 =?us-ascii?Q?Sw0gmZ0O5Hilyi/4XCqGGmf3ZNMC1GQ7EYUf0RPtMiRFaJT1U3ovzyqGd2yZ?=
 =?us-ascii?Q?POqykK3Za1MC/USJUhaQW3OsmSCeuUyj/5IPiNtzY16z1/+af4tvTCW4YK4l?=
 =?us-ascii?Q?eMU53BLmCSyZf9ZGjY+jc5aEUWoSyQvIlIMVXJbLGLGbyGU3DLap6zr/23ar?=
 =?us-ascii?Q?bBec3A3FiZE9Hw3VuOXS55+0XWjMxp1z+fNnPyElB6ExgmeFNf5hhZNS+JK8?=
 =?us-ascii?Q?sgpc1dW12tRcdmdw9gv9FPyKwxoyzPEQyhG3MyCR80qo3nj0Y7YCDTjYeTGp?=
 =?us-ascii?Q?r753d/1kFWZtV/S7fJp31mTOqa+a0NJBRfkFC0sPJB98zo0eRE7L5i5mcszK?=
 =?us-ascii?Q?G6u2/uSyMjoxFLxaM5UnF6COZol2LPMORK3v8yVmPp1bA565Zx0s3Kvb5SHR?=
 =?us-ascii?Q?dm5UDXJCpPUKquIjRzYyBOKL9u7I6ue9HdEybwtTf5oYgyiBO5k7csVsmJI/?=
 =?us-ascii?Q?AHY4y8cqyWHu?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?SSRSxkcOds0tN7zpovPrAkgUedSpgwLtDZyAohZL3Q+FE7CwEoVNFts35Uef?=
 =?us-ascii?Q?7M19N7D0vKLDeb35l/ASDLuEQXMJKOcoKrY2Ym2XvBMfvGeq1VqWSzFLFMHB?=
 =?us-ascii?Q?irmcXDJ3gsUm/HvaZ8ww/U4/CJ7NDrtIzuvnVBDAo7wmJc0tT5tOBF9/UIrs?=
 =?us-ascii?Q?9i1c1vxX7uyXPEDu7MQcGH5HzCdlMeerIH7MlcF/m6I1fhuZ2n9W8Vwd/zPh?=
 =?us-ascii?Q?XEaHdbF8zrng9kLWoJgwnlHLXkKE6DCoTufHlFFNPWGhb9gDq5MDkauoEmmE?=
 =?us-ascii?Q?vAMSjjp65jYzTZKqTIrH4l6geKrWhzYl6kNAUGIwGti6qDJVD41yYS9x4eg7?=
 =?us-ascii?Q?7WhH6UVGsjBFzsC1mTNu3y6WBfbH6jY6DiemEgsNqRRdCeDvjlgkmQXXhN76?=
 =?us-ascii?Q?g0wiCUNiT6MS4rk27OsIdajeUS2CVbjq3BiZk1RaT4uGMs8I0uoatXC1mYKg?=
 =?us-ascii?Q?PiFmfDMyEOTd6Aoxc62QkI/b80R79sBdqunxcB6DNbqZWqMNE9ywLR6lJedO?=
 =?us-ascii?Q?wQcQLDEawlS/Jp0BBywKaiUSKhwDco156v2631/t9TBaNTizHYPaKlgkXbC3?=
 =?us-ascii?Q?CZ4sQIhi9HYIX6Lrkrc/An1XIIVo6YVibTHllc7k+3MHEo+f04QWRVb2dXvx?=
 =?us-ascii?Q?fbjeBQ/Tgf0PWc66gIXHJWvEFQ/Dwhmw/11ge//stUeaVOA8doACrQUQYVDW?=
 =?us-ascii?Q?Q8T9f/W1+KeR/FDZwcoF5kve7g8yl3X1gbHJoYn0bfQtYOaZf+uA9344zPgs?=
 =?us-ascii?Q?WMZGSoLEL7Bn17HhGcn97ZwKPoefTwac0PbCSGQLLWkjPfKXrUId9piBkwzy?=
 =?us-ascii?Q?gpbwbMFmGVl2ELsHOENI+XKpkmoFwZJWl2h5ZO/VKCvoDmeT639tCpCqQOOL?=
 =?us-ascii?Q?l2gYLLrOQ9Pgp9DD7WXyUCAulvN9qXr/83gTkuZYN74j/cUEmTWVdDpsfPEi?=
 =?us-ascii?Q?4PsiTMOtBk/TkJX7R4bYj+WeJIRdUwZfJUnamun1Yvdwjlkpt0GoH8Rn2ggL?=
 =?us-ascii?Q?20y2WuUMpVJ9cRWObOcMaWqaQls3o9Y4EdAbTmJdKVBX/IsBXs6fmR/7GUuP?=
 =?us-ascii?Q?FKYK/8yW8PrZ2sRMZw/pVXY7e8HrQ4rJDMCiZ/U4hT7Vq5fW405Lg+fCH1co?=
 =?us-ascii?Q?B7xXVT/BFwNY6G2AIpPons4amMwQpSWJRTbeGeCRHsmIENAT3747HDHP2OS3?=
 =?us-ascii?Q?oGo8F0HtbqPp7kLsREPEKfCR83LZy/SgQVO5uL8dM9gl3dm1oNJ4CCTC81SD?=
 =?us-ascii?Q?/GR8P2kZDTfHaRg5TvvKNWb99AIba+e3A8uF0Re8G2kuOlIeNNPaHpG1oa/q?=
 =?us-ascii?Q?cguvw3XvJDQl7i6QQuJZB0ZtWNhNm5Uc0bsvgS4uG5qdjl1zqTck6Ncs1kx3?=
 =?us-ascii?Q?Z2Ht1eRWw5N9rptz8E/8LkN+azH++Rgzuwdq6DIJFOoJzVVnsg=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d9fbe574-f0d5-41ab-f725-08df5a45ca8c
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 00:53:11.0647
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
 drivers/hwmon/gigabyte_waterforce.c | 15 +--------------
 1 file changed, 1 insertion(+), 14 deletions(-)

diff --git a/drivers/hwmon/gigabyte_waterforce.c b/drivers/hwmon/gigabyte_waterforce.c
index 4eea05f8b569..065ee94cd3ed 100644
--- a/drivers/hwmon/gigabyte_waterforce.c
+++ b/drivers/hwmon/gigabyte_waterforce.c
@@ -412,20 +412,7 @@ static struct hid_driver waterforce_driver = {
 	.remove = waterforce_remove,
 	.raw_event = waterforce_raw_event,
 };
-
-static int __init waterforce_init(void)
-{
-	return hid_register_driver(&waterforce_driver);
-}
-
-static void __exit waterforce_exit(void)
-{
-	hid_unregister_driver(&waterforce_driver);
-}
-
-/* When compiled into the kernel, initialize after the HID bus */
-late_initcall(waterforce_init);
-module_exit(waterforce_exit);
+module_hid_driver(waterforce_driver);
 
 MODULE_LICENSE("GPL");
 MODULE_AUTHOR("Aleksa Savic <savicaleksa83@gmail.com>");
-- 
2.53.0

