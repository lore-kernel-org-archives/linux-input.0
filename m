Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797295996;
	b=ZObuo7HXJCpFrXp0ZaQfIgFlT3o6ELNr1B/sBAdY+M0Q0VqkCVJ/b6jCNWkP3gz8IpB7
	 LfwbGZzMTM7tB6rx5frFGgUD//dyg6Vd3dQ1sBCO9rt38V2++5iVGecWgf7u7isXcgZdF
	 qYS3xiZ6RyRZjm56uKDQQILhnjzPCxzpTpUFQQide2qaTvX0BF6p+2UOmkmODZf/frRp1
	 PdC/3gAVUMs8kiF6Mv7Qr8MMcOoSpJJwpOFP2tBQfceI0KXKDo1h9B6PDC4t4Ng+QPDBS
	 f6SMXq76KuqiYyonuK0xMCr18qaAApGZWqta1cyFAuh9fjrwWfzoL9Ma7SkMW9P8fsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295996;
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
	bh=7rG9axnVvyJquH/KL6wN1mKVwkErdPRyGYTeQx4hG2s=;
	b=OvjV7R5+vKHL9QjiEjzGatDRe8LBvMmS2G+W5weIL9x+RvTh3Ffs8weHVTs1Mi0gJdVM
	 DtvCmkISxn1z8RAmkYzVpMy2EEc9EKBfvabT3lDYv2D3WRLiKrf1W8dN7QPhdNbc1ADpL
	 iLyKy6AaYPbLrp4ZeZXdPvMP+Pi+lV3F8H8AlpzFWT87Cn9DH2CwtDjKJcl/4kJjPrF70
	 P3cdvylbjKfXUEbAxv27n8blZ6W0BDUqSQf+XUXJOhavGNRjdY87w59HiFqzAkNWe+fV1
	 +ALmI/Q04yJEoPFDiOftSdjJI4ulOgigZyBnFHXY2F7KXJvQqgcjjclawCNX1t3XSCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b="NZY/ZAUz";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.8
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azolkn19012008.outbound.protection.outlook.com [52.103.23.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB1E760A261E;
	Tue, 15 Dec 2026 00:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB1E760A261E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=NZY/ZAUz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GXWISF4HVm7dhRaZUdA4XR70FLZ7CfpquM8kj2RHpHuxtgx7J87h0bnsx6/y6qMTxDDbikNlQkttIn0ooIgBzKVP/goz+IHHtgyJYttm5QbGcG0xWPyJway6uBBqn1mTEV8kCxijdXicx1XJXFuKOElV9tW2yS+J2y4q3wMT8E5c8dRdVKHPFgfT4l7YIWi1sCBTcLAysPxFZMH2xpOpynPGmJVtYSbJTbZLGnc94IQidnMhgy8iscG4CTUf0n1DqLxXumbITcsGf7LZ1XO77fhaPtpF0P+jzy+KcSgtZn3YpCDVthuCOJUG0Wnl8ZCd3LsUuTzeEKQTP19e/vWd1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7rG9axnVvyJquH/KL6wN1mKVwkErdPRyGYTeQx4hG2s=;
 b=cN4Lj9TwaFrr2NvGUWw9ChLPW1AYq/Wjl1wDr7mFAtCK56iFS8VsFBj9+7K40qzoRHFurt1jeq8kbSyM6ll50xujoxkglJEgsb9whTxZoo0ZwqB38PvJV1uNTq8ZjjknyhkPMTFON0uoMxxDYOBVXu/U84xeEwMe1hpenR5iQ66ZqeAzf91UUx7jiuz1minM0uR/T/Uh5X9dpOMEBpDzQKQA52pHHHGD0bWleSj3VwTfZQSQ/3FCRz7IRlDjQWOvlCV0/eXsUvYb3tScYd8lqkpIiNLx/WtLzs/1lki5axte6cvX1uDkeG46X896FYJawqRbzI6YIFz93eOSIlPYyw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7rG9axnVvyJquH/KL6wN1mKVwkErdPRyGYTeQx4hG2s=;
 b=NZY/ZAUzPFW985K5MXc53drxagYQUDQr4lNmmJgm3spApV7y/WRk7UwtiKR6xC2mgrqjjs92otXtEUHjqRgOK67hmJo+F5RbdZo3eMOeD6E4HEUycUI3skb4BfDwzjfXzh/vaGi0iPp+eSUoEehb6ySE7LYuKkiS0saP6s2pa+PirswZFsrog68SxVc9Qry1CgW3+Mjj5uXJFWVdYsu6TpgMzARPFvLqJitF97cZpEAvCqBm9qel0rOgPuRKImRhPI5t/PJKcpjmtlwkdqBDDzVgibNut7As1wYdEIlLSnneW1APfwPZ3TEXliXoVZR8H4Olt6hJcbflN16mIQsbaw==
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
Subject: [PATCH 10/10] hwmon: razer_pwm_pc_fan_controller: remove initialization order workaround
Date: Mon, 14 Dec 2026 18:52:31 -0600
Message-ID:
 <SN1PR12MB2528B58EC18FF5A881298289A55F2@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <SN1PR12MB2528477FB56F241E10893D71A55F2@SN1PR12MB2528.namprd12.prod.outlook.com>
References: <SN1PR12MB2528477FB56F241E10893D71A55F2@SN1PR12MB2528.namprd12.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0PR08CA0004.namprd08.prod.outlook.com
 (2603:10b6:610:33::9) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261215005236.14062-11-chernyakin.victor.j@outlook.com>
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
X-MS-Office365-Filtering-Correlation-Id: 5cfe58ef-9dc1-4653-a6a2-08df5a45ccaa
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|16051099003|24021099003|51005399006|4140399003|25010399006|24121999003|22091999003|8060799015|41001999006|5072599009|260925184616899003|19110799012|15080799012|23021999003|40105399003|26121999007|261111164911599008|440099028|3412199025|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?BLf5clY8DI3sfDjRrtW4yg4GpnmFjXh62xP3CZP7xVvVo777w8yxY+9HiRA8?=
 =?us-ascii?Q?SWGaQzEmZP8Fm1FhOrl2ngwhjLT72eKnnCbajZ4jQ0DdOd2RIB37iTzS3xVI?=
 =?us-ascii?Q?Pnf06CoW0cdz3ixMYSepISoCtmpfqKGiRY3vQBNqiOMp7lH4nq9TRXA55tIo?=
 =?us-ascii?Q?Zui7wkiIxHyuQIosAKXYZQSWNVNcnEj/kH5nPeO24Iki9jPf2U/uD02YLNEc?=
 =?us-ascii?Q?4A+GpQhtMSb4IPX5nzQVJGOlpp3Ur7fPkVDfRI8EtxO4gyZtXmyWslo1OQsn?=
 =?us-ascii?Q?ogdbIjWq2kUJcDx9usxwyuUAtPxLm49APsBkLukTpsUNLHRmngJCa8+zbFfK?=
 =?us-ascii?Q?2u1/2aGB+UyCwDNcBoHCl0L64lurR3MmBumiLi24NQDG/sgCQEwuaH2+ENL4?=
 =?us-ascii?Q?5gk5lfdodpGxdA1ooAAnvl5S8pagXS9GepEzn3qQJpArWzQKAyUWuwGEqKYD?=
 =?us-ascii?Q?NyW0TBYEZzItC5FQwjwv2eUqx3bf3wXJ7PSYGu8wow+u5SDVfQP+lrEHM7MB?=
 =?us-ascii?Q?KrqeBhsY4xWLnBXx8CXaXr/aWWTfskhoVimzpaUAeEvoZMKJmWjIg8geWAuJ?=
 =?us-ascii?Q?I7NB/yiPFlficCvzNpHFl2F1tYPACDMH+yHkcH/zQKed+SghY8mLeTNQ/TZf?=
 =?us-ascii?Q?sAMwNlcEhKgyIGpeXwjcOB0RcRMP55jkSuSxBGlRp1J1NrlRNyrB8WkBmVdW?=
 =?us-ascii?Q?qPw6eysyurhCTm180iN8zK49q3tfOpnhIGXs9oNuzB6Z7cGH+lserecbiFt3?=
 =?us-ascii?Q?xlGid+DV/EoVwjA/gTliscSJYrYo7inz4LsstS4Y5omAB0GbNkIWniNy1nZ7?=
 =?us-ascii?Q?7RPl5rj8YrpxGmek/oXMGFnUyFxl6TrMhHYZPQa0qDeQ2Tc6DFoaZIp/Wda7?=
 =?us-ascii?Q?U5ImmERDbSKhB9IHnuteewoeIskoUsAkyZr3oylljRwnKf+Hq2UrIFF8snwv?=
 =?us-ascii?Q?hTXeNZbTD5CCvDvyRyXSaGwE6gyBkhDUkDzs1dalPRZDfP+EJncav/yip7PQ?=
 =?us-ascii?Q?Wnk0TK/ENQg79Nd6c8P6eZRo6aIjswTHzNVPjHk50x5ZfWbBSaiR8pJpWS/3?=
 =?us-ascii?Q?xU72NDnI/6ObbrTsbUXp1a+nKQEUREm0pjgpQki1W4clAeAGvzJG4fKQ9dze?=
 =?us-ascii?Q?RjLOV/UPu9RN?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?rytNtFcI9vukZMGGf+n5qZ6m/HXAo+0JjRTQVIafWg8sP3UzIZHQ3MahEilh?=
 =?us-ascii?Q?ffT7vYvl73j9fTjCuCEC93FY/9AvHk1RNL8T1FHEhGCx78rKjcAGRrYX4cPk?=
 =?us-ascii?Q?awjMwJA07+jIJZn43yyxtW/qa9xd7EA7DhinvAWmCg2C4/K5o6M8iUeq/S8f?=
 =?us-ascii?Q?dZ4ym0xMsuWqoh/MTaNMNHF8R6xjlC0xAI5ZtXh2ESHHBT7iLaASU+LVL7Ic?=
 =?us-ascii?Q?DnX8YcTPjmu+L1+ySI7GjUE1nZDep05aqUALPRVeHckYLtT+JxSgl09f7JbU?=
 =?us-ascii?Q?PLTTTQRZ9MjNZ9juOqW735U25M9epH3Ti+Mi9gR21jRjsMb+fo+3XN/aWRUn?=
 =?us-ascii?Q?jRRTZOWI/vcXj16hA87DT3ipFmezIhGJVLbhPLI44v+g67NrpadXiw+/vHD+?=
 =?us-ascii?Q?FBWXjRISfzGo1AhcfHuzPVEy9+r6EZHw2cZKudTmDjNf6OnU40NpN9poLCMH?=
 =?us-ascii?Q?QCvAEXJJHLJ5ZwdLjUMkX+t9YEQJ4E/YCHN2oQ0FhlrjedVw8iUOciM0/qE1?=
 =?us-ascii?Q?4cGT0sW6TFFZHmR3SG2qWqedAi0XxTNnV+9cPVBT0/OBby0ufShN8rvzOf/t?=
 =?us-ascii?Q?EqM4rrBX1XVbj4rBCX/5doiX2vY7Q0mcYMbWSVoE4P82zZyXwnKAzuNeT4tG?=
 =?us-ascii?Q?9wpYYSzKTIu9oTkVHeG615BGyMeH1BSfDiy+LCM4Ab6Kv3ZeezsbgGQH5kdb?=
 =?us-ascii?Q?7HFpFnrerF/hoBiSxH+/APUBpmVTJ4esFBRxOAT1JwKd29kFOq7X0T1L0WUV?=
 =?us-ascii?Q?SL3UaWcRHDjvQf9ynws9hXkIAG0ETerO2lHaGq1mjK43PUFlyzsgWT46oK2F?=
 =?us-ascii?Q?Dh75+MxPa0+5X5VM+0Fwij/arV8hui2Az9gvDmdHaGaGn6B/DWjLb10N+eKb?=
 =?us-ascii?Q?YxvMMmksLxuSn7VkAUAn9qQC6jyjB26NMfRaLvaAlTm3Z0pa/yXZtU6RQeET?=
 =?us-ascii?Q?HI751/a1BCrlQ5f+QBayCc7WnuhZWv9Idq6pn4fIpqL6YynZ9jypLcUlrMo1?=
 =?us-ascii?Q?scxRVgkgtZStaoFMQBMrMXmQFEFsBw8kTOquFk0BFbL9QgHkAUvDlKsi3vUm?=
 =?us-ascii?Q?zZYYMavpa99Za5+gg6Arg3vDjEkqWcPeO5f5GAEkVKZD71KN1gZ8qsQLIDa8?=
 =?us-ascii?Q?CYEOpAOvIsEUzLFo10kgXvhietT70LM/kdq+XCTKP5E4R3ZhbOsrDPzxMFI2?=
 =?us-ascii?Q?3bYk3vXA+yWYR9enLQSBOX4ScNkmQkWLFc/BDzHPwStOGsCGJFXMpnmLAOBf?=
 =?us-ascii?Q?7+ZaW7zIs5xP7D1X5zEX35EesnvDocPXneAnCqWyNTD4puVt9Zk2NuVGyt3U?=
 =?us-ascii?Q?0bGAa0s3LJtDgk1drwYrlf50ibWlFjLL2xKAr9LQzuRH/fNkVobQ3GrMQQfG?=
 =?us-ascii?Q?HW/JP/oc94KLVs9aEPXW9nmh8mhsiRANTud0CafDB3C7fP30dA=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5cfe58ef-9dc1-4653-a6a2-08df5a45ccaa
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 00:53:14.5593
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
 drivers/hwmon/razer_pwm_pc_fan_controller.c | 15 +--------------
 1 file changed, 1 insertion(+), 14 deletions(-)

diff --git a/drivers/hwmon/razer_pwm_pc_fan_controller.c b/drivers/hwmon/razer_pwm_pc_fan_controller.c
index 8e2aab6663f0..9c401fc5c5d4 100644
--- a/drivers/hwmon/razer_pwm_pc_fan_controller.c
+++ b/drivers/hwmon/razer_pwm_pc_fan_controller.c
@@ -546,20 +546,7 @@ static struct hid_driver razer_pwm_driver = {
 	.resume = pm_ptr(razer_pwm_resume),
 	.reset_resume = pm_ptr(razer_pwm_resume),
 };
-
-static int __init razer_pwm_init(void)
-{
-	return hid_register_driver(&razer_pwm_driver);
-}
-
-static void __exit razer_pwm_exit(void)
-{
-	hid_unregister_driver(&razer_pwm_driver);
-}
-
-/* When compiled into the kernel, initialize after the HID bus. */
-late_initcall(razer_pwm_init);
-module_exit(razer_pwm_exit);
+module_hid_driver(razer_pwm_driver);
 
 MODULE_AUTHOR("Victor Chernyakin <chernyakin.victor.j@outlook.com>");
 MODULE_DESCRIPTION("Razer PWM PC Fan Controller driver");
-- 
2.53.0
