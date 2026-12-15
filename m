Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797295994;
	b=TX4OpdzKGwKWpF0e6AoeqpWAu3wGA6MPRpEjSwS2L+fHJCtjezuFleBoFP3+x6zhqopX
	 dCfsSpaUW+ivu6FEX7ojtn+FY9gFmBULg96Mkpu5iJByT3SG5qrc8zD8+dFZ9QfDXLg16
	 s6gQonkcZyNrJlasaNZ+C2fOVrnv2voWoThCmk/PS0u2yJt19+Z5gZe2HrWmgMg0EIdzA
	 83sWZXlWcIIdtJhXUOAeO9JpICMj2ylPSCTSEoQJlCOu+4tepGZKrnB16I6IU0mRRYVuF
	 4fR0fmMy6Tz5YYaxnzAWJYQMn8HXbMzdAf7QMHcZuXJXzYYs7fy8XaSd35uh30jzg/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295994;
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
	bh=Hyx+Kz2R7QHzQiltm/Wp2P4oC0xCxJHXkWITbxEnpMM=;
	b=eaiPjRpdXp/miGN9+maHq/VEvi0rTWXx/D5Q693UspSs8EIGcSsuGsn2INBdgTlbKR9o
	 WVzhx1GemkV5idAb6TXN6cd8+JYQ3pqEVuZN8lkSc15kMdrDDoMnNseuAfJ+MKcKIR9q6
	 A5psd0NovYegBAgBMwD+dyrrhzZJfqFnDtgs9q0vDlLZLx3fTchehYWzqsqQ3lP2f5IxC
	 m6FgLnGs2zLij8EbzlI3TOJO58cBSDfkk5pU4etUKx8KmLs2we0cz4mnFkWVjPxSstRXM
	 MXpMYw5qTiElY+590tBtl7uYNReOIVXDCyNs9EFIQFr9QuIYJOGfed7XeiSz/u6tIUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=kcDnPaIB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.8
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azolkn19012008.outbound.protection.outlook.com [52.103.23.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02354606A6AE;
	Tue, 15 Dec 2026 00:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02354606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=kcDnPaIB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AKbsXdJGluvCf+pMWGR4hlorpEy1IrbUQInjzcbZduDkA7RB2ttC0d+aIj3g9rWnw8WsPq9/ApYwLkPuohKiLn/GjqzCGjx16OFqjHltBxTpQuvS1jZxT+PqHWO8E/Z1r2PtWvhtTeMRWGxm6z8mvgsHuVh1o/l8z0LUnLli0CWu7eCzCsimJdQpb11JgenuQhV//6KPbO3Jw7diOx9RrcWlBwKX3JXz806WjVL+3vlM/u6j50FcoKukte8SC6eV6/OJcHZSHV95BTd7j8qo0wO1bBx76yAjrZJskMvS2/AG7Cgarci93v/2PHJsly1DWoF+/fi2QkbWT1masv08Qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Hyx+Kz2R7QHzQiltm/Wp2P4oC0xCxJHXkWITbxEnpMM=;
 b=mrr1Ot7Y10BN/0njhgRy8gDCaZkPgtS3yw5Y/roFMHhxcMJNcNlYIvHlaId/CXPE57vvj78GiP7+VZq+gMMdmTPLwZjfP/huHH2SkR2cfr4c3Koxtv5nQn9VKpVlzX2dxGOP/z3LK3SfxBR7LlJx4jmzzjaNxs7WyXQWiXlnMLMFg8oh1JQeBxiXoJDexrm3f+2PYGjeNugcdvtxdY5ULlTITnO+/C1YVhaL0pVdcTtJdTxDpmPUJXBhd89HC5MoWPjEoXOwH7vBSUmof3uKPNAVDvmqVh8NUzXrkE/PoGANdkU/AcGLRF5am2dieHzNqLI3Jll/ATeVYdSi13Bz+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Hyx+Kz2R7QHzQiltm/Wp2P4oC0xCxJHXkWITbxEnpMM=;
 b=kcDnPaIBu24xTFsQIpnP4xjKXYNeHoqVZOd65Ae1KQRmEv7FnDpMaxGJBM7SKzM1AHI1FWCcgqDKX8jfgc3IktDRSqKxN1tjCOvrWRL+5tYxFzJlNFkL2Ft/gSLMC0Qsjsv2JiyPgX6RZMEaNdBjYVWFJi5RZXu0nok1LCI94RYIdz4/5usCw/IinNHNjV86L/eAW9wHXoWD1nKBF4mdH+G0VFt6Rg07YKNZ0oK+deEo/T4+5LE/Ue0CPmYpsoaqKJ0IOnNFk74k6x6AgYzzkrpIdcOkkKCEAOOFcM9JSn8kHtU2BEQNYRWfaibBe3Fa8RQ7DLNwEknELn0bvBjt5A==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by IA4PR12MB957498.namprd12.prod.outlook.com (2603:10b6:207:100::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 00:53:12 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 00:53:12 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: Jonas Malaco <jonas@protocubo.io>,
	Guenter Roeck <linux@roeck-us.net>
Cc: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	linux-input@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>
Subject: [PATCH 07/10] hwmon: nzxt-kraken2: remove initialization order workaround
Date: Mon, 14 Dec 2026 18:52:28 -0600
Message-ID:
 <SN1PR12MB25280C8A84F53027CADC9F4FA55F2@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <SN1PR12MB2528477FB56F241E10893D71A55F2@SN1PR12MB2528.namprd12.prod.outlook.com>
References: <SN1PR12MB2528477FB56F241E10893D71A55F2@SN1PR12MB2528.namprd12.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0PR08CA0004.namprd08.prod.outlook.com
 (2603:10b6:610:33::9) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261215005236.14062-8-chernyakin.victor.j@outlook.com>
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
X-MS-Office365-Filtering-Correlation-Id: 3d984a58-ab0b-487d-fe87-08df5a45cb17
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|16051099003|24021099003|51005399006|4140399003|25010399006|24121999003|22091999003|8060799015|41001999006|5072599009|260925184616899003|19110799012|15080799012|23021999003|40105399003|26121999007|261111164911599008|440099028|3412199025|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?gMTntySG8PUUbP4yOgz6eosIsX3lISMntq2gEN+sz2lf1uwvTWICnj2yW6VG?=
 =?us-ascii?Q?lQWxvxYeaTYY7/zIYNJH8sb3KyIDzbZto6nmmriTJmyUQLhSUxxWLrXa1YUZ?=
 =?us-ascii?Q?tV6M0iZ4wkxrtHSdLMnT/liHhXvmJRLARgNhiGiK2de1UN8TIFgBtkXGsXms?=
 =?us-ascii?Q?CChkqY8g/+hAdI/oR7HGrDo0bmoVxiilHcZ1LTwmmzADn6Pg8Fy7f8+KTl2c?=
 =?us-ascii?Q?Ft10okjYld8Ywb6Tlxj4rmwFpV/cPA9LOM9wCmORPo/DDx0/TWODDNmCWOrS?=
 =?us-ascii?Q?CuDxcg/XKpRHvwpbQKJfUko+Dy2VgZBpuexCeRXQQ9XvtEIp2GxSBTbLfxcI?=
 =?us-ascii?Q?lxQuLt4Ulz2UdWKVffuJb1qfwkFmNVd93+ZtEsEwPRrq3UjKMfRLdzFVSzkw?=
 =?us-ascii?Q?y//8tienAoIDpMtg+OnfU4Q/0Z+HauU8sTQDi5gjTg+07dD+uejuxsPeFJyt?=
 =?us-ascii?Q?v01T3DC2SsePeSxc857D5hP5oIXsnPNaVitT7OiZB05rAEyZ3eactpToxbEF?=
 =?us-ascii?Q?BWZhVQ4zyAFlHsHZNxOvi1LvU8Yfn8Ek2pad/eH77ipMGCH6ddxQzqgP1RyE?=
 =?us-ascii?Q?j0HgcTa91DE79ELMHlreRY/Jcwj5SfNxipAgEcDb+nk19f0Rp2Bpx1+kAMeb?=
 =?us-ascii?Q?C8V6r7lSIZDc4PoiPNNuw6BAgalKj8QiyoiVujMxoXEFihBzkigq2KkJsRpo?=
 =?us-ascii?Q?QCKHQQG8CgVVQwIgQfSy/dRa0a4NjYWjFNjinzf34sO8giF2VMws13s5Z0s0?=
 =?us-ascii?Q?A/fxIDY4ANDZHGFn/zwUdY+0Q5hYIMVabiykPsl0KO2AaKYVMgCdv4eLvPpr?=
 =?us-ascii?Q?BriHz03qdjfc2LkvqoDInTC6i767gukgApa+YxisQ2tiprwrHyW9otosAMed?=
 =?us-ascii?Q?IEzA2fcMQ8j/MEGXX9konb1D0NWwrXWSQtDHAI71S4lM1xBj7jz4cKXr18mo?=
 =?us-ascii?Q?wT1vJXlTXrcFgHXmOIYzw8+/rAhN7xIhLe2UQ9YyJ61m5Yd7l0Y1O+FYJ+lY?=
 =?us-ascii?Q?YdJMD/2Ys3uNkU5mu+9dmyjqiV8UZu3z5F0KSM4MmLtH2U0NWDmznHAnywua?=
 =?us-ascii?Q?vXP31rgF1EYTQbtNsqX4YyY//AafSGQaZmknt1UcZ8dVEOyBywajXTUVZte0?=
 =?us-ascii?Q?xl3lGcmQONMy?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?sHIXEd7eMRjsTQqPkw5AgG5GARXoVysxY3U3n96s53YP7qIQARdhjA75bmOR?=
 =?us-ascii?Q?sqLuuAWJWkM3/qVpHcvaKNWzURTsZCv6zZInPFj91USlvJFg20OeLj0qa3yY?=
 =?us-ascii?Q?oEfvFS3arsxALdev1vdlU+BJIyxSrTXm2BY/B93PKdBxqZfs4MDDIXVSNB4E?=
 =?us-ascii?Q?1Q3FR+2f5jBUIP2Y63sQnOosAAHJh7YxYIEAZMuAODavxy97I5oXe5BCeKOB?=
 =?us-ascii?Q?Nqq789pIJlhEoJdeFvcoR9CxzSzx96+6rBvMUpBzSDYDAwaJLaDbC045c14K?=
 =?us-ascii?Q?qZQgG0Mf21bVg8stOun/mOT2L2J/bS2jGgZFrFTZA4fLRaeouBgXNscHCn7T?=
 =?us-ascii?Q?1135ZRVrIxawTL8cfa5SAEEvy/3QxgWiHL+dW3ryYT03F1WLEfloHg+ZW2wZ?=
 =?us-ascii?Q?riW99eqAefCUiYHh5MbHOfXrdZDQO1pp42j/xREpx2gQi9me8XxhiYjcssas?=
 =?us-ascii?Q?M83NupGyQEpQ/bcHYnfv9XnTvDygZtz0OhT75Eta2mY+gZE0fZK8UCsePZf0?=
 =?us-ascii?Q?7sU/3XIvV/qigZDUPTqXSg1gqlh2guZ/0STlnrPm+1hp8ghwGDRILKn1uXEU?=
 =?us-ascii?Q?9koeQG37ZLk4j8X4aXTqzi2m5BR6UcdCPBM7bpt5KRoaVRirN53BAMGPOfUt?=
 =?us-ascii?Q?nJTFDobWu63ueu+JYC+ZK8rrIgrPbi2ySZ9/9CknQm4DsedyIQaoVeI5NSwP?=
 =?us-ascii?Q?BYbmgQ3Bwzo6Z0D83xIJaR9Z1lGtLbQB1aJCSkKfJrVpezKaOoaKmihHoWUI?=
 =?us-ascii?Q?RmrAHAR+tihBLvIqYH9C+jmk35Vwz4yGJ+phScjS7KC+TWdEG+ko1jn93TVw?=
 =?us-ascii?Q?hG1q2mzGcfjd8ZGls7cCXxSqcxLaDScn0fVSxCm08bgwMyGTrNTc0R1VM5cq?=
 =?us-ascii?Q?MI6cIboGn8p+hnCTxW44QNEm+WOaXf5P58ErkABdcRi6aUJ4WCewo+sfoZ65?=
 =?us-ascii?Q?y9kbxiJk78h96auPXg6NRDsTHms2ZXy8KXH0uBuUfJxFQhgBBRLPGnVUI0+1?=
 =?us-ascii?Q?+dGUaX3gNP17xDHkenRwJPifhu/4OUuGVn0UrWYLXgks2Qd3/DjNzWAaW1X5?=
 =?us-ascii?Q?QNClxZd8jwp4BGkfLtba/BkLtu5JvgFHK6BA5+0AqLYerMXkCLHVlye7MnSc?=
 =?us-ascii?Q?ePrWQ23xCFubbeeuVHMzTNy7QjSx5WEGyHKtp5FfTSF6cjKXybGebCHLn15Z?=
 =?us-ascii?Q?rgx/k/e7HLUvwxKp+DqnZp+mhOuUBRkoFZlyhjtYajlDg/DFSZcrfEQrXpdl?=
 =?us-ascii?Q?+8miG+2R3Fy1BaJRH917PRvdEk/4K0biju4IIt9/bL6PWQoGhZmHadeoCHte?=
 =?us-ascii?Q?jegXQRbn3jvI/IqMNd0oecj2XA+F2Od7yrDu31PnqF46CkyP77cpUOdnkBDp?=
 =?us-ascii?Q?e5VJb6+SOofVHIB9eXJpZ7rdXDSXyjpaX8K5nBZRJwo/e00FAw=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d984a58-ab0b-487d-fe87-08df5a45cb17
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 00:53:11.9429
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
 drivers/hwmon/nzxt-kraken2.c | 17 +----------------
 1 file changed, 1 insertion(+), 16 deletions(-)

diff --git a/drivers/hwmon/nzxt-kraken2.c b/drivers/hwmon/nzxt-kraken2.c
index 034698232758..8813d7d0131f 100644
--- a/drivers/hwmon/nzxt-kraken2.c
+++ b/drivers/hwmon/nzxt-kraken2.c
@@ -205,22 +205,7 @@ static struct hid_driver kraken2_driver = {
 	.remove = kraken2_remove,
 	.raw_event = kraken2_raw_event,
 };
-
-static int __init kraken2_init(void)
-{
-	return hid_register_driver(&kraken2_driver);
-}
-
-static void __exit kraken2_exit(void)
-{
-	hid_unregister_driver(&kraken2_driver);
-}
-
-/*
- * When compiled into the kernel, initialize after the hid bus.
- */
-late_initcall(kraken2_init);
-module_exit(kraken2_exit);
+module_hid_driver(kraken2_driver);
 
 MODULE_LICENSE("GPL");
 MODULE_AUTHOR("Jonas Malaco <jonas@protocubo.io>");
-- 
2.53.0

