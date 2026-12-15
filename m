Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797295989;
	b=qlA+yaRdosjC/lY+thJkBqX32ZcJpcMDbhkfbEhENlXPKde2MGRHlyNZHR3qd9FtMY0s
	 4rujfhQxcKASpIafx4c3TL4KYDkY5MW5BC35/zalpJiNNCN6ZIpMRlWqkwpuzGfPmYCXz
	 x3PwqropJ8Bxz+azjV5uyA/C3YyMmjXOSZFNbmu406hqeV8CKDfQmoVKvNeWHIOrWQKUF
	 GNwvTwhEDKY2xzTbX6byWCpuNUardPz60eO8k4HDmwyJLhtr2Lu8WIJ/2atTadWn4ldoX
	 FkC+Q5voF3jhmBI0YqvjejPdci28ZdjlQ7L9W0Z4p0or5qzlBDF0FzrFfo6ZV3tBeKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295989;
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
	bh=ikO23g454xXT/O/FLZkA/J2STN3BTaUddlJ4MfX1xeE=;
	b=kbxVm475XRADNnP+DrmZWqLYBe4nagV9Z+SpEFSxaFgsl6ECHheJrZvVSp3v5Q6kBkR4
	 lBivbY+RxpSdX/k4/Y8BxX/h9wArxErBrQLQQdUJWQbWPmK3wanoGCAzfpdDAcsyV+sHu
	 rDCAh70naCwdiF3oHynBLP2EVjLu5ygYIHmMhnG6ZVFPPMqc4VsiyxUTMUh8N2gfcRThf
	 lMDZhomw3qskUzNNKV3j0SF8T7AlO7hIqEZY6EUTc7vB3bja9jKzeDcfezjRHDVNQ8iP6
	 lX20uacbT9bDCdyLJ6bUSXQ//JXBMeus13jjITm9HNcFH+X/H4anzDiw7Qy3KRFFRcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=QBdK9OUz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.36
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azolkn19012036.outbound.protection.outlook.com [52.103.23.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECA1A606A332;
	Tue, 15 Dec 2026 00:53:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECA1A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=QBdK9OUz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YCUWru1yaU03+bo85mLTUd/ozygGho9SbLua6prqI/3mCm1MdHS33rLFERKHp1oZXbCS2KyfSwzwGqUGgAUKNMxzrN66VCjZ2HvGnzdedu18YDfxOtj52NkJwl0HZEucEwZndyOgadP+BNNVtbdf/TH9s2P8KfEb7gLw1yKWEhP/Oo3zP6JqucAoMVIMLDNK/uMqXnfSPn+CSWlBsl8/Mq1jJMBPf77F9XDf5y0aafU+5sSfGsNahyY6rvlYbJTsEpLaZV6uRZcVdXuxsLZFjZVckKC7oAej5MMutW9ba6rD1aq/Ipw4bm1q+nhAYn8OnD0XxYJ9V6ZJEb3/T5VBVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ikO23g454xXT/O/FLZkA/J2STN3BTaUddlJ4MfX1xeE=;
 b=sKgb9uImoDFTqzIGDDPFYp8utnvBvmqVKcemav3rX76c+WLdN3V9vvi5JQAnnfh/IpPCrgN8qk0MzeCQjw3JcoQ6geGydifhp2dsRZ5bA3W39/BmL/h2jTOFaYmGIm2vz5T4/xL86ahewL3N5tc0b3qNvoyo97dtM8scjXvIC+VGt5XdsDf4kIr56+40l0K/N/LIMQlFp5HLYyg0ABDzbyMt8/sV3fpA8A9KXrFdJgT/q1Ox3Nuv4RR6NiokuXC7Jovn6KqKpLkLSxpmTuPl1+RNttJ/mSFZTmgHWezGgCFehcxAgUIcrqn9HNmbg45NBPReJg6zv7WZqbMfooVXbw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ikO23g454xXT/O/FLZkA/J2STN3BTaUddlJ4MfX1xeE=;
 b=QBdK9OUznxsjjBrInVxaytryQP1LY3gkwyyhSMGkxKrFWnQsRWcsWxSBbva1tCYQ+OCcBOuCYUB5FLUEBnaieFn/pbH6wCtEQzJmMipOGTTF/ma0v5UUldxAZxJ0uyXsNPfqfhERZ/Q4YaFLVIBa1df5Ja1HLXVI5DK4+jYea921RZNOnBOaijxS6zG2KMQkEdZ9wl5ffaRyTdLiqr2NatLHDnAToUgk52pTw/e8NOrrg2jp5kkr8GvPu4ZOM2sVPkWJC32/2Qr71JpH+B2Ecj1dXXT1wjB22lb5Oo8GxBM5w3W2ZOQSXFq3YKZXF9NhmSuIsOkw9RZpnzAuXkq3dg==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by IA4PR12MB957498.namprd12.prod.outlook.com (2603:10b6:207:100::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 00:53:07 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 00:53:07 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: Aleksa Savic <savicaleksa83@gmail.com>,
	Jack Doan <me@jackdoan.com>,
	Guenter Roeck <linux@roeck-us.net>
Cc: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	linux-input@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>
Subject: [PATCH 02/10] hwmon: aquacomputer_d5next: remove initialization order workaround
Date: Mon, 14 Dec 2026 18:52:23 -0600
Message-ID:
 <SN1PR12MB25289A47D1CDA359D7799496A55F2@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <SN1PR12MB2528477FB56F241E10893D71A55F2@SN1PR12MB2528.namprd12.prod.outlook.com>
References: <SN1PR12MB2528477FB56F241E10893D71A55F2@SN1PR12MB2528.namprd12.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0PR08CA0004.namprd08.prod.outlook.com
 (2603:10b6:610:33::9) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261215005236.14062-3-chernyakin.victor.j@outlook.com>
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
X-MS-Office365-Filtering-Correlation-Id: 49e3afeb-f096-4fe9-e6cc-08df5a45c84e
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|24021099003|51005399006|4140399003|25010399006|24121999003|22091999003|8060799015|41001999006|5072599009|260925184616899003|19110799012|15080799012|23021999003|40105399003|26121999007|261111164911599008|440099028|3412199025|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?Edz9LKg2qM1gnvTlbhzW/PM0o6plDOFPbwIv4NCgeAb7GHGyunzf9OiY0YTn?=
 =?us-ascii?Q?VYAJQ5E/vk/t909kyVrkIJi89sFHpFPdOzA3nVnTLeA83aL5PRzzXp6p3rXa?=
 =?us-ascii?Q?XFYiH0H3qE1gSPQsayPvVH0d4Z3m5OpH1owAlubZqkvu/8cUVb2XgXBO15SD?=
 =?us-ascii?Q?47e0ZXXALed5pN4B1UxxGyF0gDnkL157P2SJPu3p3DrLvfx6d0IoLMWr2J52?=
 =?us-ascii?Q?6C8B8NsAFRUTQXU4agt2x2AVsGon2rM0mFaeVfFw0qK6ZnqMZnwZBG9AdNXf?=
 =?us-ascii?Q?Eu1T9paU2a+q80AxBJPM86y3RPC5dl62Oy8hJ/SlvjiwQyLj5ZcVy4nEBRNJ?=
 =?us-ascii?Q?2ysYG8ilkfvygMbVlg7g9TFFaf69xsp2GyF0Sm6DcNHtk9eNCuNNcFuiNNti?=
 =?us-ascii?Q?3nP80JY2SiAeNKiQ7xHAXbYZfp0C7QsBErF6ngDrOy9u4xMj3jtmSC8Bi7r1?=
 =?us-ascii?Q?8/LgLHlpYYfWaBUgJ81JjhjS393Y5goXG5wnB4Hn188+KVGOUu86fWAHnvtC?=
 =?us-ascii?Q?jSfNa26z3xFXKxGGEJPZPgNqVgaH3Vr3pN809QvXPJXVPwR3QhhZsf8dEYZe?=
 =?us-ascii?Q?ztzz90eN8fpY6CZpVvUODFKTapHc8v5h+0zoGXX8DbhFgMeOayP+mp36WO6q?=
 =?us-ascii?Q?9xnt8CBahMmkKuiCcuQhqJTNxff6Qhjr42IzUrGI3IcDPMxq5LZp99A/bj9H?=
 =?us-ascii?Q?keyaa3RJZ//1gK0uVByimsYmHlaznUkLxiQIjBEWdMulkcTjY1lsVhNtTN9i?=
 =?us-ascii?Q?87SQboc82aQkvDoYMtZZdMf0PPn8FbVGVEzqgHDl3aCPRNxNWJiHu+Yqe8uE?=
 =?us-ascii?Q?I0MpzOXc5sfjQf12cmC7ZVYmVztdEYTB3zYseB201x1YlmTZp4NpeM6PYbAz?=
 =?us-ascii?Q?VmmyqpqC2iqGDFe0RleNTiM5ZomNyx+A4/VDvW4woP8qknEePApZTsA+KTT1?=
 =?us-ascii?Q?Dehc8LJdufYgn5BS4tiirkc4TPvVNav3c+1RGqJmGZXCX5XqQjo6w0hTeDpV?=
 =?us-ascii?Q?4D3q6W7TTv7wS3Gy7wXcqndliUixC+ZU4OxZb7JPTSi61t2KUieLvnYfd33v?=
 =?us-ascii?Q?huat3BIw6Cr8xehW+/eTmc5PG/zyRw=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?4ldZgbEq6tNzy0Cv8nEhnCmdD406RM6uJTjnuVtAYt2/XMLBpeBiw9ZyYnDI?=
 =?us-ascii?Q?T2WWVzsqnbyWpjoCwyzbYM0Dxrlca+nMdiaD+T8mWK34Yzq/6Yt5o/1TwLlA?=
 =?us-ascii?Q?mTS3aKlYjWxQB+qrZaJuVLp6b5pPWol4Oifru0ISXe3arqEcW2ZALRE2Y6IS?=
 =?us-ascii?Q?R8jDb69AByuxqX7lluxNCJsmTGuUDUc/cBYmMx1zV+D4NNOi2Pd1vSqQK+yr?=
 =?us-ascii?Q?CqgPeWA3jXgmfKzGA49YFiRAe/9kzY0Lt7XSHIZq/HLxXbBlI5qlWTxoDZ4O?=
 =?us-ascii?Q?XYJsQG8FFaBBR2MH+UeuiOBohfsl0UMoUhpCpPTFtDi9NQIwOIBgIjBMDGNE?=
 =?us-ascii?Q?LtFH2lyugek72rsMifluwD78gpznekYx8gvajyiTjH/Ni0wVyEtxbtPuypVY?=
 =?us-ascii?Q?1quRXMBORDk9JX/En1SQOUPVrenT5/KuvffX9Z8tWYQBoiNZXJT7Kc46vPe8?=
 =?us-ascii?Q?zeuk9+FP4TqCxxaG9tzSJlAABUbO1RMqkmKNBJ0sZ08AdSprV5dpHkhJMqDq?=
 =?us-ascii?Q?WCeKZupGH4WhB0RneuVVlREnUEKLrkZvTG5i9FhDWjzfcxBajp5dsOv6/hsK?=
 =?us-ascii?Q?v+KEDXuxd28NKOCf5SmLzfK5duDz6jpuH/G26VbaDtJP9xsT0TimwOoELFn4?=
 =?us-ascii?Q?vmbdW8QSOuyizgO9PQO3+DWBGa0PmfGedenaPWPJFTkbUH2s3fv3cr8ksYbP?=
 =?us-ascii?Q?ltuX7FKwBTOk+NrKJYOWNYW8QPlgAM7NSZnDmvt/I91YvUswgG9Cn3EAU+uA?=
 =?us-ascii?Q?C+y3B7mpONxJivOJhZC6pBiAgsUnseC37gU7LwRZ7W4V0mOkW10WPsmJY3RS?=
 =?us-ascii?Q?LyvK5HSHJpv8iDX5DyJz1fzP1TN2i8I0OtLhRPTaw4RoYpLFGBv8S4KXFGfe?=
 =?us-ascii?Q?3AJwPLNvV1t54/9y2QTAJ9XYs34G2Ff4pOJN5teP7jlu36/S+1sTWeM26HQZ?=
 =?us-ascii?Q?2RRgygELeMsYidxsb8CSkdjwcJ4rF7yY0VY54lZHjm9KJnJKhZF8nMVGD27K?=
 =?us-ascii?Q?Rbk5VCpvitcUpBGbdZROuJWa1gIQePwtpSi1kVVOOj4CCssiGemzXEV+ddXP?=
 =?us-ascii?Q?BiWeszqpM09MLUoiDS6Ti8HNSdWMQmO65KTxRLyehU+e2ndV9e2zKfg5zt65?=
 =?us-ascii?Q?xb5a88GdK5EosClWWggFPu1f6sf0S79dNAKb67CnZhngQX8QmrxUt4QLGocr?=
 =?us-ascii?Q?DFdmqsli+5J8v0V2T0Nm+9WWKN4C9CCuu3PCM264Dehi5IH+kQqOnwpreRlr?=
 =?us-ascii?Q?he5zxeQfissLCOSWvZwN6ZizQ7Agj3mg26d3JC2Kh/Psydzn6LvxLi1Zkigz?=
 =?us-ascii?Q?SSSL1nfR7T9l4vi1OR6Ml2eQ9yoQ7LKhri0hXugXJU9sId9lvzCNDKRU8PVQ?=
 =?us-ascii?Q?hSQ1L4BnGfz8HJnxLmiq/AzrnoB1AQredHrTh7N+UsMzVF4p9A=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 49e3afeb-f096-4fe9-e6cc-08df5a45c84e
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 00:53:07.2587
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
 drivers/hwmon/aquacomputer_d5next.c | 15 +--------------
 1 file changed, 1 insertion(+), 14 deletions(-)

diff --git a/drivers/hwmon/aquacomputer_d5next.c b/drivers/hwmon/aquacomputer_d5next.c
index 1ca70e726298..68974108e595 100644
--- a/drivers/hwmon/aquacomputer_d5next.c
+++ b/drivers/hwmon/aquacomputer_d5next.c
@@ -1902,20 +1902,7 @@ static struct hid_driver aqc_driver = {
 	.remove = aqc_remove,
 	.raw_event = aqc_raw_event,
 };
-
-static int __init aqc_init(void)
-{
-	return hid_register_driver(&aqc_driver);
-}
-
-static void __exit aqc_exit(void)
-{
-	hid_unregister_driver(&aqc_driver);
-}
-
-/* Request to initialize after the HID bus to ensure it's not being loaded before */
-late_initcall(aqc_init);
-module_exit(aqc_exit);
+module_hid_driver(aqc_driver);
 
 MODULE_LICENSE("GPL");
 MODULE_AUTHOR("Aleksa Savic <savicaleksa83@gmail.com>");
-- 
2.53.0

