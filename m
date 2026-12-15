Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797295995;
	b=5U7vviWXbALomdOfCSRJy0U7bPUqUd/je7fAFlB7B3kFXH9M/RqYe2vCeDq7TFF71+RD
	 CASBOVK+uqqAUYyKdN6nE3aJZO5lATZD3ATTLwRRGP0vF2Y4714zT9uGORG6pZC8i37gs
	 DBpGSvXKe2yEYmITxTFtvnCRvXGdi+XM9Croq57ef8mcSMqg4zqxmxeAtVcWIkhnHMyVR
	 dRzKwEmR12yhbsUE3BEGO9AvLij99g3Qt92E0I85+SB6UYRnmQdhbhBG18wmn9gZE0MIK
	 nPRItxlz0pF4nB7Q/tDyQWmqn+4W3U545/cegvSfVFHtAGSPZCcarfdQk3iXfug2BFQ==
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
	bh=X6qJ3tU6oH7CdFYHuwSNb0j0Tk7Qcp6OEh6ECAToe5A=;
	b=EJEIzv9vP0tydGom/kO2ewBRCiYHDHViZJLi9eB8JARQWGb740qU3XLLX0VUbbPEcYfW
	 tEbA9oIk958O93c9npOdQ/gxYSgaqoeKbg0lzBAidvwP++Zi2pQ+kbysWPi7V7d1YUYvS
	 ex9lTPQFui6jVmPeDgL02RxzSA/mzxgFS9oOi8wnCV/QzQXwtvi1FF13Gf2tcyl9w6uRd
	 L4yjQYEoxF8VdfcZ6beGHOiRGLnNRSiegEv8bmQjsfrDl372vhNwWP/7ksxbl00+0WHFm
	 kTqrskXdi6zrQB/KtyyIMZF7xNUfGV+quLzciOPlTkmJcp3LuVogmt+UK36Lbey7XoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=UEifRXOs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.8
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azolkn19012008.outbound.protection.outlook.com [52.103.23.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 430CA60A260C;
	Tue, 15 Dec 2026 00:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 430CA60A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=UEifRXOs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ehTvTCzHDzUcRNa05IoPHb863s3gibfm2bjwjAqoVLAa6XBZy/awC5MULCUO7vi0dsqUZ5qyNA74gUF5zROLdJ7GsbaV1w2RbqHOBZMzd0scxiQmdSkniuA4yMREU4z/ExisrTU0/q7D1nAP5pJJdc0fSn9Xr5h8H7KCq13yovKTuDIz1/nHCvUi5EUm9jbcxIXFD5PSmqw40j/6mBMm922CcQFiazFReGyceapB2zwtEhm6l2zSOY24S8chVgH2kA88USM+lLt+EvlEqfv4BgLepnQtHdCJhNxQQZJNSXsLu1WmIYAFghDZyDbCAViWXkBz+msVzrDrsMJeRoQUpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X6qJ3tU6oH7CdFYHuwSNb0j0Tk7Qcp6OEh6ECAToe5A=;
 b=lyf5+5TIXoCGnU10yiNz4WSYHPc3SIvHrfeWF8ocNcBK6T94zoQWts2jnXJIqZYX6ZhHxAVCd4LUFOnhuFq23nq7eYe6ubz3e5xAK+xO6FVlr61jh33006exOrFn2e+WQR8EJF4oZadH1XkpasQXyEXCSZQjN0IVDnzJ1xuOl38yEeGeWp9ehdZJ9Ws+ZUa8CZ2w/iQ8VCfAwBseHBeOjJ1kxYTel3Q4c+e7qT9RehrrUDMS9L/gZO1IcDtWn0tJT+ctvU9q8MqMsElA/wQROJD5/tG0foxXz0aXlYgm9SW8fIZbrt5B8ugrRnvgKOecd+cu4jZnefkOCzYjYEfOAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=X6qJ3tU6oH7CdFYHuwSNb0j0Tk7Qcp6OEh6ECAToe5A=;
 b=UEifRXOs292MtnukG3jY+v0U4UPoIrMJpPhWxKZk5dV1zW97kYua2eAGkAyGKUpS1qzSOTRYI6lnbLgkFdRXM4QR8bblTuiUz0mxOILizn5CUvUgvsTS5+FDmD4/Ub3tGX9ezHDmP5b6QBBVpQuVmDbs0K+B161FhBf+4Iy8okdWHf9kZh7P2Yvs9iHTL9WOfuoVKqp4jFZYzy4NagnupwcYPN6UbQjXIj9v6q/eulTzriefZcAQVhPDizh5dVMxrmcNiT8AMAmprS1qTNlE6Kh1Y4o4RSAtE0rDavDM7TawsnWnwjUiauTGO/DYTpiqBZX88h8L5Ql3GGp1ATG1Lw==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by IA4PR12MB957498.namprd12.prod.outlook.com (2603:10b6:207:100::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 00:53:14 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 00:53:14 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	linux-input@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>
Subject: [PATCH 09/10] hwmon: nzxt-smart2: remove initialization order workaround
Date: Mon, 14 Dec 2026 18:52:30 -0600
Message-ID:
 <SN1PR12MB2528AA857D65EA518DC965A8A55F2@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <SN1PR12MB2528477FB56F241E10893D71A55F2@SN1PR12MB2528.namprd12.prod.outlook.com>
References: <SN1PR12MB2528477FB56F241E10893D71A55F2@SN1PR12MB2528.namprd12.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0PR08CA0004.namprd08.prod.outlook.com
 (2603:10b6:610:33::9) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261215005236.14062-10-chernyakin.victor.j@outlook.com>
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
X-MS-Office365-Filtering-Correlation-Id: 9590c777-d40e-4e61-2165-08df5a45cc2b
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|16051099003|24021099003|51005399006|4140399003|25010399006|24121999003|22091999003|8060799015|41001999006|5072599009|260925184616899003|19110799012|15080799012|23021999003|40105399003|26121999007|261111164911599008|440099028|3412199025|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?IzPHURe1yBturokj7czImmQ6/JqN9kP6JZDoXUtSHJ3gjUKoDRGTeC+/w50g?=
 =?us-ascii?Q?5AVM+BRs0Q3//ggtZudaCW80o1wGAdUHfnZh0reb66IlfiNkNVdE9t1GC2D9?=
 =?us-ascii?Q?yH5XtGjjziRcx5ZTcMQmbk8qRSBURiXpMGUJ9cL6MMAKHN+R+KS85rfHrpXx?=
 =?us-ascii?Q?Au3HDeEa6em199c3xc206ZuIn+GYsuLCW1OHdzMC7lKFN5tPATJgjYYNHrBL?=
 =?us-ascii?Q?tRm27jcwszlzpFNoSfgWvdSJhqAz9O9udl7r29e9EhwLplQnV5FegW70LFen?=
 =?us-ascii?Q?Nbl1TgiG333Vd+cs7LK+VqdqswZL1eIGboaSCu3LS1KqHc1CZfX9sO4WlV3M?=
 =?us-ascii?Q?Yo70Jc/7DwSW39xtjx1tTysOgjhqPlsp6XtECBXAifWV9JTjHWiQjZQnFKOL?=
 =?us-ascii?Q?qUrEWS1qiTRAnB5ahN5GgiEW+k3h7rwAyEM+VKL4YVW0Aaq7WaZ2iygyG8Th?=
 =?us-ascii?Q?RroGdoT4VBLjUF4zn4eAd/AJlcyfqOP5Hle8j/AXDN2zVbqSP1dTuDEhYDNX?=
 =?us-ascii?Q?Jr8/6AhVCVmNBuiSwL5VCghgL8eGEbne2Lxv+FPrA+/YAgJ7/Y1SzLhfOQNN?=
 =?us-ascii?Q?FbUyFEOY0x6xVDewIO8CuVDqtypxHsb80VDRtOS5M5VeD++fRN8CSvh0p5er?=
 =?us-ascii?Q?qDoddnedJ58E//kjuDW/JfTnzfzmpb3CO7LphHl3OZoz5cffsScDqfdTH3b1?=
 =?us-ascii?Q?zonkhR1OoFWKl3bnTJHNJOCANdq2EjgD6kH1FirgSifqyHZVpg7OhJhP1wGC?=
 =?us-ascii?Q?9DPYYz9O+iOw4xV0SJ6warqWGt8STN7YZmzug22Ygid1cCY56X7VeO2qoK4B?=
 =?us-ascii?Q?RNTFspP/YhZwXh/rVkBrwfzQLI+CuFnsmzuFwlmGJgYv2+MxT55bYkPEMCOH?=
 =?us-ascii?Q?Xz7NaOBVBiEtnNZtYXkVFXqwaANpgpVKLH3iustJ0DyOFDq5kA9d4tEiwscg?=
 =?us-ascii?Q?o/TEzpT8KlIE7Yu+lFk0ozol48JPfbEKIHfZL3S9GLuYewtsMV0LNXp+BSb9?=
 =?us-ascii?Q?FAv3xhdRNylxIYQH8o/gGQQmeVUpVAHpDyiuzPPB9WGpZS7FF9JyGeWkGw6V?=
 =?us-ascii?Q?NLIaZxschhdEA0TSWSGjDN++h6vbNb/RIg4/RqoBVe9mHQ7Hcc5Mhet8RIpo?=
 =?us-ascii?Q?Ogyai45pmjvc?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?9sqNL0m2rMJt9agHW7wgrZQeFVyPFbal6Iu6pPhzSDwhAkY4iLW6AWdtHQB2?=
 =?us-ascii?Q?ERnWOQkUN9FiV6bj0cDrJX1BYkXkcMnQr4X/swLqasgAhOkaxVK6zvE6TaEx?=
 =?us-ascii?Q?TVEqx/oHevqGJJmiSRCeyNCs+TotSuYp5gTISEtVKLdUWUgKhPxZOUg8M150?=
 =?us-ascii?Q?ph0s5ChyNmGxggH+Rox4cLeSdWLtNbN5hn9WxFJ8dmPjkC9BWt4mIc62M5Bg?=
 =?us-ascii?Q?mY4jewdIIFfOCCsqnW3aqHW0NZ+0Vz608KxFaWXeIUw9BARRphrchz5NvbxY?=
 =?us-ascii?Q?DP9AQPomd7tx0gNW/hhrvA1aLmMDF+GO+Gq0d0oHhpjioMSyeiW8wIO+JLpL?=
 =?us-ascii?Q?ObttuT/07/0h9cqcAkP4053mmQ9QpAWwFyuShoxP67DV+wSMj3Hg7m2xcZ3r?=
 =?us-ascii?Q?T9PIgZJAzY9MNaEMtqnCvi4xBEYWoWTATMop87ihio1wFkoOS4C8cWUuUKn+?=
 =?us-ascii?Q?AoPVZ3hAa+rj6X2dq1tLf3dQOXUqNsn+fqb6kMqLaN7b6JJuPzlLs+5D5X5x?=
 =?us-ascii?Q?4Zk0k0Ruan+1hCFVH18n9u1DbQJtrmn/OHDtZQcdVOgXh3DYXZw5iRVkjtut?=
 =?us-ascii?Q?Oah7TG/2Oub3eyw42Lq/ejd7eMyhoxb+5teA94WQYa+P0p4OgI8aVXHLSBAf?=
 =?us-ascii?Q?00mtFFNKdKrSeOvs4tfCQUWCrpGTk9LyLv9b/QNj6TS1JnapI4O5rKUzRxKL?=
 =?us-ascii?Q?c7J9H0JGeGtOy/hPrw/S+2p0+5FpxC5Ksw+hIM6Z5j+3IPnsNpFdLFYNrSj6?=
 =?us-ascii?Q?L4ZCWvtGgxbkw+ID7w0Wz8jBMEMEKYq4gD8yclUW4tcs2LrWpmtZpz9BdC0W?=
 =?us-ascii?Q?Wame9C8kyZZwm7VvakMGXUOlkZeE+i6fs/Xsf+ZHjDkBkgjs27Tua4qjXLgE?=
 =?us-ascii?Q?l7PMR3zDA1BSRByx1qOi32kCTNoaKsiKpHU5Ra3zDBFIY/BI7qVayPIt510R?=
 =?us-ascii?Q?8FuaoyNP3u7PXYvuokpClf01INK/Hd/XZ7adru0kQ211gsP8LQeobByqTALT?=
 =?us-ascii?Q?p/RLtv+yn+XFtCTQNRRv5mvalkVmY2t1/WW1eRVa/H8rw6y6/y5EUr7Z93Gn?=
 =?us-ascii?Q?6WG3nw/bLMLQp44uB0poA67bScKBUulqayoEsCPfegB/E48PdhGqjWnCUHgj?=
 =?us-ascii?Q?Prvk1F93tOhjJGftFR7PgDZdfg1b095rXKLiSHx6QAJy+/sfq5Ohg/nQWwVQ?=
 =?us-ascii?Q?lSl/L0PCt0D0IMal5dLC1lGdvAU0zx+OiaxcZsr/toTlQMxL4AIzZJ0B3dqb?=
 =?us-ascii?Q?Jj/uR81JN77ACrr3KXgOYuXywFda9DIh4Fx4L7FOvCop3Exn+ElSpJJehoy9?=
 =?us-ascii?Q?zb+HOdIqie6gkUjfgxj3PX2c4BAq+TWiNoG/OxH90YAE1zXL0xpKlFYFznTy?=
 =?us-ascii?Q?0nkNQ2TcoFSJ/tzllj4SX4YEolLUvogGQuS+ZgVz6oBuYu3Oxg=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9590c777-d40e-4e61-2165-08df5a45cc2b
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 00:53:13.7662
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
 drivers/hwmon/nzxt-smart2.c | 20 +-------------------
 1 file changed, 1 insertion(+), 19 deletions(-)

diff --git a/drivers/hwmon/nzxt-smart2.c b/drivers/hwmon/nzxt-smart2.c
index bfc5fc85c729..ae5278ef41a2 100644
--- a/drivers/hwmon/nzxt-smart2.c
+++ b/drivers/hwmon/nzxt-smart2.c
@@ -809,27 +809,9 @@ static struct hid_driver nzxt_smart2_hid_driver = {
 	.raw_event = nzxt_smart2_hid_raw_event,
 	.reset_resume = pm_ptr(nzxt_smart2_hid_reset_resume),
 };
-
-static int __init nzxt_smart2_init(void)
-{
-	return hid_register_driver(&nzxt_smart2_hid_driver);
-}
-
-static void __exit nzxt_smart2_exit(void)
-{
-	hid_unregister_driver(&nzxt_smart2_hid_driver);
-}
+module_hid_driver(nzxt_smart2_hid_driver);
 
 MODULE_DEVICE_TABLE(hid, nzxt_smart2_hid_id_table);
 MODULE_AUTHOR("Aleksandr Mezin <mezin.alexander@gmail.com>");
 MODULE_DESCRIPTION("Driver for NZXT RGB & Fan Controller/Smart Device V2");
 MODULE_LICENSE("GPL");
-
-/*
- * With module_init()/module_hid_driver() and the driver built into the kernel:
- *
- * Driver 'nzxt_smart2' was unable to register with bus_type 'hid' because the
- * bus was not initialized.
- */
-late_initcall(nzxt_smart2_init);
-module_exit(nzxt_smart2_exit);
-- 
2.53.0

