Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797295995;
	b=G+l7XRBWmsouNcE9DrRKiCCkuP9aslouFGv8D71paXzedkU3/AFLAEEuJBDdH5tAlp0c
	 rthurEN/oCFhwvRV3gngSCshqyVLarjOAk5RHbxLwru4ATpZWlc73DhLOjDfVboUrpaOe
	 JYb5jQJRWJeI9MdAgDdJS8WTr01BPH1rZvehWfBkQWo1PW0HInmWsIw99wQl8Q1Wrw2Uj
	 LFL2/ld6imdKJj7m5xcTnVqAeVTvp5gPKday3/9Sesa0HA6iIoMxjZcd3PndTmgxpfGGa
	 21ECPpaZdH9oxrODuL0PLzb7qy66zJkJoizS2J7TbINHYZyJyzkmxlOGILfWfsk/3KQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295995;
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
	bh=hf/Jo8knwwBzCy8b0fNhwuFukpf1GN78kvVfISNAAm0=;
	b=vBocC2FDNgKKYNEsotRkhCO1nIYCBwPsHlZqiqhwRhwiQfS/RtgFnhCEkV9E/DEle1Tq
	 41ho2qh0DOXG5GA1hNlyrtCjnBgLTXYgjOq4jEhhV7hMMYORyqTZ2Qs+5oJgf0gQ8N/Pf
	 Z1wT5xLkR131Qv0wNCsTVRU4wcyI5AZ5s3VLnxRKVIksxEvV3tsmM5ufpyRY8gM+aNaOo
	 IjMqpoCzYeDr23K1CVKGQU5FQnbGUWns5rD+0GuB15uChtmg66KnBZgkDgEwORaHyRlUv
	 mzWkUT+ZiWlWg/SMUNT65L2TxupOtrCOfAl9siWTj1KX6R7/JQ8Vo4/YHX/KqeptOng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=u4wpmBRx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.8
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azolkn19012008.outbound.protection.outlook.com [52.103.23.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D8C7606A68A;
	Tue, 15 Dec 2026 00:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D8C7606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=u4wpmBRx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PNpcKInV5Pb2BXTnFET39mcLCTzHATrlHGYQXXrOhqLMPWK9EvLqqJS5IFbHJrOzBbHeGffJj85iUt/+yQn9TVr6375A6it9eRCNCgfcQKJqmg5+j7KQVcAql4QBFIBjopT8mW1PM8jbrzcegbEBNXa5giJX41aIOiRp9UcDlhmcQgl4ltyr8jpSzuHKPPc1+nBljVRwyhMnUoJT/mEX1stn81qEq2io+wZFKGXCoUK+VM9XBUJHtOiengouWwFAzuZZfsxpWHi4ICMQ95YBsE8Bg32FLnNIwfxjPmSWFWMccaRYAqMTW5hi7RsvPmhEgFxUpHawyVBL4QMlAIg08w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hf/Jo8knwwBzCy8b0fNhwuFukpf1GN78kvVfISNAAm0=;
 b=Fl+cUZ8fJFJrIZ8GtZoG6XXd/ndOcxN5jz+yulj10Nu/Y36uXQ9x5pOBpsQ6gpdQa/mrzU/40S5kFUGorRz9jSrAijuuTRbwDtSeyKNZKe/gl7+Qs9NFqxgFnHpZzEJPST6SNElTSVly6fCNOdI2zbzI8DEP2E9VFYVuVV5NckmavR73wdeWu+5I5Djn7/xV1a57o03avL2QUerYf7FfC4hhcCmt6t2Jv4xNJSw5ocDysGI8Nj42OH2LESS73mTdCOh7XeYij8s+wBsYoIOsAA8qZsncub1n0RhrPEHZWrE0pmg6l79CskKQDMTlKpROSxU+5kz8cieeo9OCVRMQZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hf/Jo8knwwBzCy8b0fNhwuFukpf1GN78kvVfISNAAm0=;
 b=u4wpmBRxWbZSkTgAjpBXGF5Brwq3tBvh6ycphsTtgNEnYq5xeukGkRAZjBUbcvHh4rBsOz2UATueqf3Dm6iSj319hCbnhYM9/f72Pu11fK+OL1NmhFQ61pFNoZBsGiPKn8wJ2yjWmL0XV0oIrI5KPwmDRE1lsY0b6RSzRK6y4IiPmP53ImWBMSB0oPdDFsKxkEciLrH2Mh9nmoYX3Wdnv27rIVXbZogo6Qxg7pi2px4+oljhnt+eyAiwyZ8P+lx5KXUcETRMIGpzIP6e3fqeoqRssup8U9aZggIRnWStcr9WibEAOqB5iwgHV0QopA1iI8Sfir04j600sRq80pxg1A==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by IA4PR12MB957498.namprd12.prod.outlook.com (2603:10b6:207:100::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 00:53:13 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 00:53:13 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: Jonas Malaco <jonas@protocubo.io>,
	Aleksa Savic <savicaleksa83@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Cc: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	linux-input@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>
Subject: [PATCH 08/10] hwmon: nzxt-kraken3: remove initialization order workaround
Date: Mon, 14 Dec 2026 18:52:29 -0600
Message-ID:
 <SN1PR12MB2528CDC4AFE004324B715F91A55F2@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <SN1PR12MB2528477FB56F241E10893D71A55F2@SN1PR12MB2528.namprd12.prod.outlook.com>
References: <SN1PR12MB2528477FB56F241E10893D71A55F2@SN1PR12MB2528.namprd12.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0PR08CA0004.namprd08.prod.outlook.com
 (2603:10b6:610:33::9) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261215005236.14062-9-chernyakin.victor.j@outlook.com>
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
X-MS-Office365-Filtering-Correlation-Id: beac7271-4358-4e2b-4bac-08df5a45cbac
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|16051099003|24021099003|51005399006|4140399003|25010399006|24121999003|22091999003|8060799015|41001999006|5072599009|260925184616899003|19110799012|15080799012|23021999003|40105399003|26121999007|261111164911599008|440099028|3412199025|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?lHAiwoei5f6MUqep6AAsmNq4tixpjtS6xyQ+kxeJp9ilwFSj7meVGyEopukb?=
 =?us-ascii?Q?yTKRHxlwLRPluOaIN7E7gINjFDLbM/SDo3dRdfFWnmzUbrNV+jhAVSSfZ1JC?=
 =?us-ascii?Q?0gUHQmnzgJvECYoKFFYZSb/NFIBotdzTQB3SQY9OZV6hl54W6A0WE65pJEGq?=
 =?us-ascii?Q?vpX3gZXQAr83YZMmyHJ6cEbIbLr1ilW2zY/eY83QHtR0qhhWRHCPwFwqCaN/?=
 =?us-ascii?Q?56x1wtEypDlQ7OQ4Zpg/sBtCexrm565nPgzuum+bQ1w3UG8e9tAoYbH/dMtp?=
 =?us-ascii?Q?m58yfRUIBzhnnN/ycR6YytQQKtD25vtN/WsnhBFrltqZUk6ec5cN5a/xgEvV?=
 =?us-ascii?Q?S2al/1ccRyMM7RtWe5J/WVUxKG/KKLCXWmyo2D122xq6sgLcO35emf0Tw7tV?=
 =?us-ascii?Q?iPRB7cYVilKENg0BAU6dGPWLXKlrP1k+RXH5hzGLjhXxexBOyvVIQ2X6FS3e?=
 =?us-ascii?Q?/FXZxDdgd0xbPtHJG7oc46UaFI1M4tWfQ7cJvdIR0+862gwATQY9KlPWaKzx?=
 =?us-ascii?Q?nyQ3/vdeUZf8jENIRq9J1aLfqx6rZc/S45SpishV0KYAXtRrw1AoJlXJasvq?=
 =?us-ascii?Q?xGAplLjzmXf5cTgni42BMN9fvhlH4kGoZsirrZClB8f8Rc6p/7jcRpXOVRL+?=
 =?us-ascii?Q?hpetP8uDNlX/Pe5wpClwu3WjHIGgHYIY72bm8awyYfkXZfZ02Bg/6pzhxdwY?=
 =?us-ascii?Q?mPR41Ffu+nYBX2VWjrumGW5abvoURDl5r69m97XzQ9tWH6KMKGCNDxESuTup?=
 =?us-ascii?Q?bOnl71NOq7LU3iIum1+36A1719iZGQ3RM5c3vjRViUbJAe3j/1JErQa+6wvY?=
 =?us-ascii?Q?1bfuoqYSUxk8ANq0+x/3t3INmoKS3OdA09N4a+CY7AWnJt5l1cuUk39ACETL?=
 =?us-ascii?Q?LBoTfPCaW+6C0t5weWFxbUeFuaNFD/vAn7N0kTT2ao/V1NS6k52lNBsD8N1y?=
 =?us-ascii?Q?3qDQxbaXTeW48JfWjCp9n5KXnMNgLg0sH3J08QyO++hJ18s+4Y8eDNF2yalw?=
 =?us-ascii?Q?QMia+tINReJVBIuGv7bWIuuOqOoV/Yfa8gdzryc8zGiGcdRdJb5hD2XWv1Lx?=
 =?us-ascii?Q?mWMLjz866y/KnX3I8rGEtCUsdp9ZvhKb9whLHHWLWqAkwClNiKafe/5JzQul?=
 =?us-ascii?Q?FKbenmPf+lGl?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?XeINuezws6HXZ9jnx16ldVSNub7Zq6VXoUBsCWsnnH2ScwBOHCa1gyGRmzQN?=
 =?us-ascii?Q?5xw4ADTF/P+Ns0eYO7/UzjFxwRAkWjSiakzBoWGs9iOK9mcVm9rm9xKS29QZ?=
 =?us-ascii?Q?IFmUv1mkP3zAJtWm45v+qkSgERykufVLjYIc3NgvdANUMPiQ5gAYCCHplWVi?=
 =?us-ascii?Q?LPe6aWreEmgWVcNhOL250njFi2itRqRyd2SZvWM/pFZ8pauvJ/AzAJ/cqUC0?=
 =?us-ascii?Q?8rv90lw4vIqhVrSpMkWlBqZdNxfoI7lNT/faymlZL0hEBC3V88CkvIbp6vEF?=
 =?us-ascii?Q?/iutUPLSMzDP5pxffbTMthuWZYKqw8uTW0WufPrX68FcHg9Fm3CoJNxT8X3m?=
 =?us-ascii?Q?RWpAuWBsanymNBb1Gf9VqlDdV5p1CxsEeBv1RoKdlNkB7jwWMQ+zXVOfjdS4?=
 =?us-ascii?Q?EnUZRpVbApWO5gWC1ya1EFLh4kEbGbfHjl/pQxe0Acz7nXQ/UCRMUlNPyGO4?=
 =?us-ascii?Q?GcBfsIGHmhWLjHccnyHbRUaToFTu5QP3fac7B6PWWJGLq9BKAeYSYNNoKjg4?=
 =?us-ascii?Q?5pO0KKzjxUoJQDiIONtbqFO5WAVOLtBnz07/+5xpU1yW46a92/4tkn07rxZK?=
 =?us-ascii?Q?4nZxAaaPogclLeos2NCHD2jzHiRoxdmm9RSzjVlWB6DlWi/XNh08E1tqM04L?=
 =?us-ascii?Q?bhYmy0XUZCUoj4h4T9vYIyj9zTdnE8boQitn9nlLqZ8aiqV/fv2GAE9sb9Dq?=
 =?us-ascii?Q?LgMMaY+PYRcjeojgQEGxcxRzkXWxmQc4jyGWhOlo2rbdhG8LgjPUXWM9Z9HF?=
 =?us-ascii?Q?denAWO+2YEYazxBfNZAGKoFfAhth8gz/Sr754PXL9KMKQrBurj+JPG0ZhAXU?=
 =?us-ascii?Q?iIiPkv4fgZVFdh4VmCDrzJ4AMxBscVXKrY1rCm0NKXWepiqBtQI4dDAoNflU?=
 =?us-ascii?Q?0acih2Z3yhvWcbzEiBbuWiFoqQGi6UfVVk+7fBIERTImpiIUo/8YTSVAFQtC?=
 =?us-ascii?Q?UAoGHROxbeKNtTptK1Lj3LFpaCTHqbPRIk5xIIYDxSyLy5iKfz+xP2K3qcuk?=
 =?us-ascii?Q?GAl6ge1+sK6YPBzTkLPp4qKYUL+On/9rLi/RiEW1hMRtg0Zk+katlcKndqv2?=
 =?us-ascii?Q?L+XQ0s5VV7tcL5HGhf7Vvprm9VrPX3/PwrUiqFtVibTyTI2tm1cQQgoINBXi?=
 =?us-ascii?Q?eZ2PdTJ778dilKzyhN0f/ArnzieJnOhI3xbEuULPCmQ0SkVFRAJ7cB5P8CLc?=
 =?us-ascii?Q?dh73MAzZBDImvaSw0KPPFYGl/6L1Ak/8YKkyjZc4ZTxazrdC2rKnlb6LfJIw?=
 =?us-ascii?Q?dQ4TcxTNpN6bfpJeIFIUd4MAAZxNzmDTzEbtu90nb0ewoZfrc3t+tdyEOfPo?=
 =?us-ascii?Q?h0kWkB4D/qcHMynUa0GNAM3Cw0ack5ro1ZLKx3MffirhAPNBriNL4kng1zkJ?=
 =?us-ascii?Q?PxxuYwAxizOeh65tmvUDXyrA3tLL45Dqb+dSgFGn6J3Xk5aIGQ=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: beac7271-4358-4e2b-4bac-08df5a45cbac
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 00:53:12.9391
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
 drivers/hwmon/nzxt-kraken3.c | 15 +--------------
 1 file changed, 1 insertion(+), 14 deletions(-)

diff --git a/drivers/hwmon/nzxt-kraken3.c b/drivers/hwmon/nzxt-kraken3.c
index 7560684b4085..96ff68805516 100644
--- a/drivers/hwmon/nzxt-kraken3.c
+++ b/drivers/hwmon/nzxt-kraken3.c
@@ -1014,20 +1014,7 @@ static struct hid_driver kraken3_driver = {
 	.raw_event = kraken3_raw_event,
 	.reset_resume = pm_ptr(kraken3_reset_resume),
 };
-
-static int __init kraken3_init(void)
-{
-	return hid_register_driver(&kraken3_driver);
-}
-
-static void __exit kraken3_exit(void)
-{
-	hid_unregister_driver(&kraken3_driver);
-}
-
-/* When compiled into the kernel, initialize after the HID bus */
-late_initcall(kraken3_init);
-module_exit(kraken3_exit);
+module_hid_driver(kraken3_driver);
 
 MODULE_LICENSE("GPL");
 MODULE_AUTHOR("Jonas Malaco <jonas@protocubo.io>");
-- 
2.53.0

