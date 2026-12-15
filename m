Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797295990;
	b=XSYNxSxPLdwOQ040E5Adm6+9V3c0DcG/g9NLHEveqmjqPsth8TxVSE3/ha35hvumOKJd
	 dMBwG5OrabjgzYg2brqkjT0lIvCZY7nbW5XGElDtrXOR8FlJjTVZQkU2yL+NwMNQ/qEVc
	 SaNQtGcu73J+l1tCUP+3CYIkZ6nG7G6L0vprbQUwBzY7pWc8RW9aElKONfCNsORgLl3F7
	 XNTP6I9Jdt+XUvh83bfXYhFIV++h5e1VGuZi1DTESUYvkyPZ48PRZtX7OhwbdsWN5NId3
	 7TM5g4/nTUAjH7LoF/4/BiTMiImYH22wEJaidSocG+L4tbp2QDqkYGZOqEEdJKbdC6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295990;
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
	bh=cUP8j9heWP5bwzfJDyGxX07W8jz4Q/KULmQbmgM2k84=;
	b=xB4SZLIcWyB2lpTeF8jJS8qDFTMYOKIcoWgd77kCIr57gycTb6XHFshFqhVyfIoRQeCG
	 aY+tX+LnfaGs5N94tNuKe/wvNwSxfi3hFnjT594EZUsQc21rNiXiv3EIskv/IwqiU68bc
	 8966cf0TMXpaez1qreJXSu1UwebVvhoHScV72oWTZuNjpqoaX/gaRBhfb+LAaEFQWRmeH
	 7D3ES5NmAafatiNCFwGIBN6A8Gh2hf40kMUd4Jyw7mtYODPoQXMFDwxdxvEvM4T6VwxZt
	 RSZOtoAxBfJ88SD8IDjRmPdHexYPmioKsHHx8Q2nIEvv5JZSlh8NeEww7K8vVJTslkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=lufOzMSI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.36
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azolkn19012036.outbound.protection.outlook.com [52.103.23.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 949F7606A31F;
	Tue, 15 Dec 2026 00:53:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 949F7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=lufOzMSI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ow7H+GG6ZNy9UOJOu0DYjQf4+dBpxOo2tXkV5zEUMfdL22c2viAA2gnC7hlg/T4dCMeaEFz+BTGbDCUCQdN3XBx0kygoAQG7fmzMtIM5Y+ecOi1YQI7hhOMbXnB7aCEEMu0W8tRAbr/1nyKW7stacBSQYbV3o1wInVk52sw9BFktyCazlZu3t2ACuoLujxSSgg3yzZ0tJrGpGCzAuT5luDwVxINQyW/VqGz/B88qDAAJq5hjegs8COnQLL0urzXp+k4kOvexiVKxLTT7JBnizRXPQu9OJSIGLy7TBFSi1EfPbqrSmi9uew5QI4oCCwWksI1i9OUxR706yYle0D8f9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cUP8j9heWP5bwzfJDyGxX07W8jz4Q/KULmQbmgM2k84=;
 b=C0h1OTBhAHn2ZemZRimjROQBYIM7EbmNo5/Yo6YDKpfwCTRFfN4M1dujPATRO20t5SmkCJk6LVJymcMB92doJ9/21Ck9h0ywazzhphozNyIA4SCdPLlVNpLTTvMYO7829M+M1vqF0IQeP0C/wmaZi3qWFcVr3B73asFNgvU064LXeiBu3q5CyPnMuHVi+bIEwKWvWqm8zmbqO5u7xvSddlzXXXUYtN35kNGj1RzpeBonlT2malmClid4Ey7osQhWzCiWFo5I9l+QC0zhcPeXtlxaEkMo2SsxeupwJjafb/P9p4m6jUfyddRf+6SkA/N+Lnu/Y6lnLO9VZtqlTLqnYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cUP8j9heWP5bwzfJDyGxX07W8jz4Q/KULmQbmgM2k84=;
 b=lufOzMSIWmtoMrVDxHPP6y9Y6BoZ2mQoIC4MaTqiGq+PYynMWzKoOx197yzsYyOsXU6mRK8l62UVGkledlV/Ch74iuCEFMKXqVb4Xj/J9q0FokOJ2pw85shN3GPS+LB9FQsnWK1gYUrq+GTjFA7VW6V4IKAOHlnkOiH8oVX4yh9vPQeF0nugbIR53YmCN1hedgEzqGKrBMW6oj+NKrhqhYDxNdF5ueciowyZphEYsXXRqXCPdCzp7uQsQelVLVaLyR+WZLZWlhmBxuO4IZkHpnx7pshFL9wUcJiVceoWtqTHMyroykwZTsZsR7YSiB+VCW9gMHhLyjNAov3i7b5VUQ==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by IA4PR12MB957498.namprd12.prod.outlook.com (2603:10b6:207:100::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 00:53:08 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 00:53:08 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: Aleksa Savic <savicaleksa83@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Cc: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	linux-input@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>
Subject: [PATCH 03/10] hwmon: asus_rog_ryujin: remove initialization order workaround
Date: Mon, 14 Dec 2026 18:52:24 -0600
Message-ID:
 <SN1PR12MB2528845F9088571C26F23021A55F2@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <SN1PR12MB2528477FB56F241E10893D71A55F2@SN1PR12MB2528.namprd12.prod.outlook.com>
References: <SN1PR12MB2528477FB56F241E10893D71A55F2@SN1PR12MB2528.namprd12.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0PR08CA0004.namprd08.prod.outlook.com
 (2603:10b6:610:33::9) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261215005236.14062-4-chernyakin.victor.j@outlook.com>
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
X-MS-Office365-Filtering-Correlation-Id: 0ee4e195-f449-4a95-f4d7-08df5a45c8d7
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|24021099003|51005399006|4140399003|25010399006|24121999003|22091999003|8060799015|41001999006|5072599009|260925184616899003|19110799012|15080799012|23021999003|40105399003|26121999007|440099028|3412199025|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?tFJIlbtNkwQLYrdIHmlQ8uovwQb1/XJj23XbKhDWOdo5dOsY3tZ1cmYk4tbC?=
 =?us-ascii?Q?kzOBrcqDoj1HdYkVWrmTxAZyaXsIlHJRYFkj/g/nz5NQZDXIQ5DBKh9N/NCg?=
 =?us-ascii?Q?ZoIeksWTnC0cm/6cnEQrba7UeeIrf4kDfUOemUEefkDwhwzDcUYRpvtzkddr?=
 =?us-ascii?Q?5CzZJ0stEyIrUS42RiQNXuy+tghCfa6nL0rGEuQney3idrc0orHgFThbWWtz?=
 =?us-ascii?Q?WulDF8j0ETZE9yRneANNKQCWVXuE1W0syy18FRmdF2k40gxZv6/4L0WUPmQJ?=
 =?us-ascii?Q?Soki8BAKdNrutdba+V1i9kLvpkB9aRlIlDA5lp40LhUcQWmc0LMUkI8jMQ0o?=
 =?us-ascii?Q?u0qNc8dzbEUDK7OYHwPHr4jOpQwZ92Ah9WKQZkZiNDfI9cvDtJY+JGLiXE2h?=
 =?us-ascii?Q?Ba8JELnva+ST+PBAtKXpZV7nSnj9y70cAV3Fbszfr71ugvCfFhO0Q+AAK99l?=
 =?us-ascii?Q?iv0uyPJKQyz57pg4DABcf9e/2zST0Losf34m/Rxgu4uIJbC1uDdABLQm/9qA?=
 =?us-ascii?Q?L+YsULXhIU++iOxYywK/odOXXtZAKJmLMefyHoL8MQBKgfh0Kb9prSC57vil?=
 =?us-ascii?Q?V1Sn50nbydfXW95WBNKCf1iC6DCUA1QWl0Yppm1jrF0azCNlDUZ8NrfcP0lL?=
 =?us-ascii?Q?pXlEhmQEaXYZBFjvIitOSHyMq058PVTjaALoTKjME8VRbftt81rtFq84Go4t?=
 =?us-ascii?Q?zvpzXHk+RrLb2AjXnesJvEiVpyKkvTgaBvYSX0rEjnWYfzpMLwMK7YWG4zG6?=
 =?us-ascii?Q?hwjM6YusmyckaE7GLOCgYjc4XM+Pe+VcoqflD2Wp3btpySzztnvPNa0FxJRS?=
 =?us-ascii?Q?YO/9QpEO7PgEocL9E/Quizynf/lrZby2o4MIh8IuWTZVOOqNt6pEkj2eJYeO?=
 =?us-ascii?Q?gIgxldysWsd+b5KItzMF/H84tvaGSqW1bRnqgoBPZy59INo2NpfTWYLf5w13?=
 =?us-ascii?Q?c8S3wP6wQLqZ5MR5WF1T4hZU52EwwTFJRI02vVzzQpB1qfI4n28DKvMTgXHg?=
 =?us-ascii?Q?K8fYcatu4saiOkgH8JtT7e0b1L8ltikDZkw3eutsFXvxMs1gKPIuOeLi4TBD?=
 =?us-ascii?Q?7hE+6MUz3eiIpwInaVYxHbf6OIhJ7g=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?hkhtrCN9ykqr1NFv8gbtcsBq7P9zMUFyP11b3HVcN7VU3p9YMnHZm2rp5KNf?=
 =?us-ascii?Q?c8110LTRFykIp2mWHQgKgHHAhZLjUT4VEkLjLtb2PWyz0j6nedrk1NFgFebn?=
 =?us-ascii?Q?jmfzqPJx6QvcxKBH5/1BkJTel/4UgbDryr60x4zboGKpY7INKn9VJioevcLh?=
 =?us-ascii?Q?37jBkFfpvEVL9+IeQQvBK8jECdvvrhCBgDX/XT660BlNZ/3ErJuVa3tNMCNH?=
 =?us-ascii?Q?TSAj59N49MjnqkFpT3uQco2W2T0VPHbndlbzQQ/jbWa/K7QZcuMAlLxrCj8S?=
 =?us-ascii?Q?TJcnmgQFws21S/qRpk6O9vPwZSJfMXC3WxkN7SFYNVLvTwqcX5uktgD/Iwlw?=
 =?us-ascii?Q?P6KFbnQIMeAV30V9gdLn4uItER4UBllF4LAcxmrzf++gY/3ibupqVR4n3x6h?=
 =?us-ascii?Q?W0KpHFIOaKbdTQIsnUkuDYQSR1Le+DeciBKdofSEPMSS00ZWto8fImeFR6fS?=
 =?us-ascii?Q?Vr1jgc62eVeMnfF5PTW1jtY+t61Pjcey/jF9i+XCsv8Ka5x9qRmjPa1RSibB?=
 =?us-ascii?Q?Caws4sJxlAqw6NYz2h2AXgYKDvCkMwVQp2n+RgMC7x3FKLLgvgRU98sKbZFM?=
 =?us-ascii?Q?ffJ6zLjdzvsvuDjo/8bb6MpSlXpu88HXgs5NmZ4graTawe2dk6Fzm0r66sjK?=
 =?us-ascii?Q?3JQolwEeYzqlHhZ5OCnsGAD2WbyRIk8vDFclN5PzlOfO7EYCrbwQOMc+7WOR?=
 =?us-ascii?Q?Rvv1H/pr0NVan4wB0k9E4DuZaAhPRrX3Axva/Y/LRskH+cDG2b7i1xDgDour?=
 =?us-ascii?Q?BuOMmg33FVic1QZm2yTlRnsmmMfodC201gXIawOSr5uswGwSXJcA+hvdTcfK?=
 =?us-ascii?Q?qOEfJcKeb/MVWj4/8IaDlrt5C93KjRM/yFcGC/1+kT6CBVlCYcpb675fy5cn?=
 =?us-ascii?Q?1O4ADXOPHnM3O4d4oWhs5bdnVhLYgnHBM4cTytO9bxdo9jA40+Nxc4Xn30ue?=
 =?us-ascii?Q?GzyNcwyanBYhNgZHAQDWXncFkBrwklpzp5qdwM/cHTR4ULV1AyldbvgQk0zQ?=
 =?us-ascii?Q?oKmJvowrirkMASIsx60afT+TDcl04aK+InomrFyzCb54iG+7xIUnXsRs2wXv?=
 =?us-ascii?Q?1PtPzCiJeWLprhKe32DUuj5qM6R+ZExfBGAnaEGXtNKNuciWAox3UKO3uPgG?=
 =?us-ascii?Q?vrtiltcidVfJJU/BHENPxfspBJ/bEnQ+DyKQxYijMhSg7E2UFqiiSk6AUnf/?=
 =?us-ascii?Q?Zw0TqB36Nle0JScF18vQ95JqyKfq0xmoD+q1/yeJhl0/bfbeuQPAq/rLehcR?=
 =?us-ascii?Q?1qZ5ye6ubjMm5TX05ObZips8Rw3S58z3q3+L/i9Bl2rumFeiuqHd8a9F1Ued?=
 =?us-ascii?Q?nV30iBwkMx3fmZQaJcKwlG5SAk/p2w49cZMGUrhe/2KKM6xTKxEjYNRbn/wt?=
 =?us-ascii?Q?tRYm+UNgiZn9cit15MglIDD9A0F5A3MKO5noAldzum1mAO9hGA=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0ee4e195-f449-4a95-f4d7-08df5a45c8d7
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 00:53:08.2412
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
 drivers/hwmon/asus_rog_ryujin.c | 15 +--------------
 1 file changed, 1 insertion(+), 14 deletions(-)

diff --git a/drivers/hwmon/asus_rog_ryujin.c b/drivers/hwmon/asus_rog_ryujin.c
index e297557ca346..fc623d4c4bbd 100644
--- a/drivers/hwmon/asus_rog_ryujin.c
+++ b/drivers/hwmon/asus_rog_ryujin.c
@@ -625,20 +625,7 @@ static struct hid_driver rog_ryujin_driver = {
 	.remove = rog_ryujin_remove,
 	.raw_event = rog_ryujin_raw_event,
 };
-
-static int __init rog_ryujin_init(void)
-{
-	return hid_register_driver(&rog_ryujin_driver);
-}
-
-static void __exit rog_ryujin_exit(void)
-{
-	hid_unregister_driver(&rog_ryujin_driver);
-}
-
-/* When compiled into the kernel, initialize after the HID bus */
-late_initcall(rog_ryujin_init);
-module_exit(rog_ryujin_exit);
+module_hid_driver(rog_ryujin_driver);
 
 MODULE_LICENSE("GPL");
 MODULE_AUTHOR("Aleksa Savic <savicaleksa83@gmail.com>");
-- 
2.53.0

