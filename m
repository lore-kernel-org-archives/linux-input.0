Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798665643;
	b=UyRGOabCtXOIBVX/0DcEZ7cedCgIqrQ8pSP3UEZ+mzJRUkWP7HLmPXdEY+LVxoRw/DJW
	 JLeiDsGKt1ww3hik5WJWaVYNypewIiaUvbeEf1+YyMCNyfSgHFtp6+3sRiNQhXC4vxalq
	 gRZo+Vmrcgk8vULQJW+K8fpT/pmLtNsdzyajAWAPFuOBQS/ylEBgA3B/hTCo2+OeDyRmy
	 /RJj/G/C8qV7yVLPFhZAs9ASSTv/1IZ3//4ugurPvpjC5kQyy+7bVB7VyFH2ZmeH3BDHG
	 vMTLFjW9XWqyE/3Bhq5GT329lOb4SN6MYJ//hh12V2G/jAYoDsHYWa4xVCgaCnDzZdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798665643;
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
	bh=cg6q4+ksTXxCbMs9t0Il7OUrt482CtxKl4g71Cuu5xY=;
	b=i4oMidXv7LZ2uTEgsPYBHzWB0QIcERZLtflMctaGhCdEKIKcNiZHIlmhjaSrao6Ca5om
	 igwh6H7SfEMjFMPpRgufk49060tRmI0+3SY2fE9sSYwaQ5a6J4AwbEUVi/kzAiXnis5Tb
	 OY5lwy9zUWJot0L3aHi1DjkFhXN12VW4qFJlb0nntdBBd49lOFuNhbmcTzNJaA+ooSp/3
	 LMguOVoPiFnR8C+Hhy7hovUBe762Ve0ZG6bBZBjQ/RFNRqg13J661X5isEI/XDdiPU5tF
	 SEOJDdwVLMrUaNTzNfqvX3ifqz5p3cmULHFGeGMCZ6MZm3YGvAM5CxcW/eXxjemhaGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=NjStIbUG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.59
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazolkn19011059.outbound.protection.outlook.com [52.103.14.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6898C606A699;
	Wed, 30 Dec 2026 21:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6898C606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=NjStIbUG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CywE0qjBmWGnrvuVyEGae+ObAjK31hoMkn0/Ya3FsaLoRcF9yhlX5krdxGdogutOn+AKuJIK/dQxuFU6UI4CtAGnvFaqVeaCyEsczXqt1eDrFoX80QIYpOkag6YHlzXgVhsWYwCxEHiBtruzg+deQyzBZeWoqnvrAWHGtooArG8Aj0/6PVc0BDvivPDAR9EDPzuAp3qVrrfZQzBT4K/r87+DiY/K2/nWiyLw0088983/tXSxytnpjgClhxjQpQSe4DtjdpJJN37Hd1BIgyIk4q496BeL72o6aeV05cbPOb96m3LdBf0ug+2gh5MZgDIbta0vZl/sJ11PS0vKbYzSmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cg6q4+ksTXxCbMs9t0Il7OUrt482CtxKl4g71Cuu5xY=;
 b=TSSW1bMhx6bz60lvz6Juf2ZHFzqffFU95tpOL7aOb02IvJr5GqaUwnOYa0os3a11w2/bNo6H5yUTIbeuNjKi2h/HI51CLCyzWlrQ0ykRtraxM5RHdCo8A+0pCjcJ/K8GwPFNQYMuV3Tubypyl1xO/dEZXuTpmfpBWsV+7kI4VTncLdZlFczkYEXHrITtmMjOrA5iEbzLqcte5pY2lKqSRlXDYmhTlvLEy3EEUAtbioEaz2wUAdD5F14IGwzcftpsG7OzMVOYh1YsGerOYgIXZOegMHlE43E5qK8Ri019j9t7B6dVudeN/KycT1d6Wux4J+mRcA8awbx7RZ44Pat0aw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cg6q4+ksTXxCbMs9t0Il7OUrt482CtxKl4g71Cuu5xY=;
 b=NjStIbUGZPHLlJqkgIOIjwN1RUiMAJioZP4nmO5278r5mnjz6/fsA1U5z8uzAusUhnZHnjj0zqDqYuI9Y8ab1Wqpl4I2XN0V11iUvGVnN8Wd98blcF188NgyIxd7odeGkDdTMWWFM/XPqWJ2zeWZiE8Q5nfBv10yTcOv7XpZfiplUQibJbirCGKProAbRSzuN2GC8P3jRuAdTgJ5zNw9TscBVYXRdPR3K9sdVYWgHYUJn8j8gKfRlLcJlXMNbwGpdDuIDpLYC65N7N4xcyPfSXKvBn8vrx5hPqS00z/uLl2PrLSvvIlOTo4uxdn5/wet6x5CeCJ/b3qRTD4Q0SRv8g==
Received: from LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:408:2fb::15)
 by PH7PR84MB3808.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:510:322::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 21:20:40 +0000
Received: from LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::9151:9e8:f98a:99e5]) by LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::9151:9e8:f98a:99e5%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 21:20:40 +0000
From: Perry Dale <techluddite@outlook.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Perry Dale <techluddite@outlook.com>
Subject: [PATCH 3/4] Input: joydev - free detached clients asynchronously via kfree_rcu()
Date: Wed, 30 Dec 2026 13:20:30 -0800
Message-ID:
 <LV5PR84MB402645136C2AF97C35F79786A720A@LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <LV5PR84MB402680EE58CB563C05E19A6EA720A@LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM>
References: <LV5PR84MB402680EE58CB563C05E19A6EA720A@LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BYAPR05CA0034.namprd05.prod.outlook.com
 (2603:10b6:a03:74::28) To LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM
 (2603:10b6:408:2fb::15)
X-Microsoft-Original-Message-ID:
 <20261230212031.3932439-4-techluddite@outlook.com>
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
X-MS-TrafficTypeDiagnostic: LV5PR84MB4026:EE_|PH7PR84MB3808:EE_
X-MS-Office365-Filtering-Correlation-Id: 28801921-b6e2-4732-144a-08df66bac17e
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|19110799012|8060799015|51005399006|261223233016899003|15080799012|23021999003|24021099003|41001999006|260925184616899003|25010399006|440099028|3412199025|11031999003|12091999003|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?OWshoCuOt26+Xj4Gpn7qKV3OKD/0iWnPOy2Z3Qw+cJYupVIqe6PJvQsEj0Dy?=
 =?us-ascii?Q?s6cGU0qk7LVHm6PrMbkaCz6Qh6UQJWAjO2fDz8jHtT/B/mBx50d5w5TVG7Ad?=
 =?us-ascii?Q?bpyMsPGNEX2ay8/7wlUS97w1VnBB/M7+fvdkaMAvjb0cL+HRqMPeRPAn3GSY?=
 =?us-ascii?Q?BsrAQ391rjIIBdq7rtThL3pGY8p/t2xyvdpP7f9flg+nXgBszog6nwtXgyJF?=
 =?us-ascii?Q?5tLti2waD3vvquxRre4mEGSx/RFDABvEp/j1dQj+Tv6Sw5iTcbQAOKCOBodf?=
 =?us-ascii?Q?pduJG5Isgax/R/oQcXhZPqVN3i5bZCxVXVk5XMLAqOJdF3AykUv8zj/vuHy8?=
 =?us-ascii?Q?9IdMqfUxAYMHtDjDY6JX1QQPxTUY0+DRxm7Q2IKCwE/sQM1ov8/Y9kgvJw9R?=
 =?us-ascii?Q?CtiR43rGuc0+KLus+IMCFLrvVogU7abupi3BwXInq3o1eYacRdRV1KGL+np3?=
 =?us-ascii?Q?mFnhQlFePE8+Yhv+MeSGUTdspWMPZkGYWGwMkol9tYyGnRi2OCudkoSXkrDO?=
 =?us-ascii?Q?//t66qT1Y+BvpS/prNNh9Si4MpBuyPom/KcjoHjq29NzfCV2j36+XvHsFIxH?=
 =?us-ascii?Q?i9cuKYt1aBmwaadxK4/ODfx0C6JogW13XHQOz+DIJMJwi8REo2vw6mSI6wtS?=
 =?us-ascii?Q?J70m9fZczsZprpg7uPx9jHyB70LBRbCazsrdVi6BoWKLqqVVMRbrq3gQ7BLn?=
 =?us-ascii?Q?qIo8sFnrPKNcc7RTsHOlNphHORLY9xr0ZjrOiI04Ti3EzBukzIX7+Mv0sQQJ?=
 =?us-ascii?Q?7MYk0I/LpjlYnAZb13a24D4bVS7FZfjhIBTwpHJ5oWED1LQ4txAZ+XCd7GGM?=
 =?us-ascii?Q?ysd8Cj4FXkvvS6Ly6Uv4+GBV2KX2pYRlStJLdcl/JGwBG8I0cL/INQGBHRjU?=
 =?us-ascii?Q?2ZUHSVcDZtOA+AF+y82cqYZdNzVLx5TQI8eR1BLVv2MWgLHh17/Vxoxd8E5k?=
 =?us-ascii?Q?kdAyplbqvHfOQNdZBZJ6Qdp5Dw8IayOJrEapCml07iSHKLCd3VMxYjgfnwTc?=
 =?us-ascii?Q?XgB1VJ0EGGbE+v2OSbtNG0ZU/jaDgLu86R+FzY4bfwu5tEO0FtElQ+65WjYz?=
 =?us-ascii?Q?MPzsyioA?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?7ni/xzbCkDxGFOLNyTvk2buikdfS5khDkf5BOxVWZ5urHknq+ogmbI7MXuWw?=
 =?us-ascii?Q?eJNT6VNIXULrhJzD5I5h0tNh5/5m8nkuIS2d0QpN0P/9wSHzyIR/RaoGfimD?=
 =?us-ascii?Q?0oBq1WQiJ/pGjguR3oj9crAzFgF74QxubZI34+ek2ic+z6RpP5aemNCKNxuD?=
 =?us-ascii?Q?0KUItr1og1j+d609mOtBB+BPP5inT+Exl3Dd8cUow+QBGNtLLIro22tYAT+a?=
 =?us-ascii?Q?mEoK/piuXyyg8O3hNVQprIAfwKoUq84tJZ6UzZLG1TesMd+SBKGo9QBzn8Em?=
 =?us-ascii?Q?9hEjG8StmBOvpzR9qIga9sgsdHbNrtOGlo/oJv1FVM3zcTofSdjoQC7JLFkK?=
 =?us-ascii?Q?a5ySwDlYddPkSIyZSlW1pa0LwpOyI/5stLjTWDlSL2+fR99MCZqeFQzf7oL0?=
 =?us-ascii?Q?sbrP5uL2KiHtkeN8MhX3RXwvgmzo1qlWkrpV/F0SQdyHwpZsH4Aib/Xv4ttX?=
 =?us-ascii?Q?UH9L1eMBrwJzi1a3QPLHl0jt8+NfE1c0yDu0/GKauUscpcuZGXipgV4OWvYV?=
 =?us-ascii?Q?oDM8N9hLoVnposa37hVbCAodq9jOBdITkjTgySiCccIRs67bJKB6EsBpO2Jd?=
 =?us-ascii?Q?Q+rc7Megy/MKfVkE2c3Rhtyor4kksQx+E35LbMVJvGbiaPeGK/8QbxmdtQ2m?=
 =?us-ascii?Q?mQOjSiKFBI/SbBTYeS1PtyHNqAH90Xrl9E3YdrtzdN6MqarqQMbrHmAtIJx8?=
 =?us-ascii?Q?ugmLEzBC6H5WijNXGh66sdvjH64k2fYlV97rdiSPcl8Gct9GdrZYT/MNNE3r?=
 =?us-ascii?Q?GlBIOKnJ3P1y/4EtlpkvbfPNVIBavsEqBjacWcjNaazFq5bxw7IFU2AXABC1?=
 =?us-ascii?Q?2gJyyLfSi8hFhG8rgQsyeRuUngnpeezYxyBThZdtvElQii7YOMaUHtBxUIaV?=
 =?us-ascii?Q?SAK4aY+LaPYTRcTwU9CzsDwphDAC8DLQUtM6j+AhM2kVP1PNOtgq4Qp8G7pw?=
 =?us-ascii?Q?k4faLdoiKYxn/Ikc3WDYEcu6UCHdKDA/whTpqHMEhtWxxru96Ck3G9gao6V6?=
 =?us-ascii?Q?EgSgrHsBR00QjjtJMBUcrEB5s41N7gi18wcjP3ZwKSaCRwLkifLJa4HQHtvk?=
 =?us-ascii?Q?ExwVw8iAms2aOsPZ1JrJJZ/ynu3S7GHvMQd0PXokXQMqDZa44wW6YHx0a9wg?=
 =?us-ascii?Q?RyCye6jJldDrlUMFp7b4RYxvqMCJ5qluxoOcMXT+2Bc+r8YJdY1g/1bfnq25?=
 =?us-ascii?Q?kgqdc9dhX3ib8d8bYkEnyaD6mCGr3aPMMG7KKXoXMTO6/VaaNScLK2MP4/At?=
 =?us-ascii?Q?GFmY9oDH/qn0pMKO7+sDOThKDd8rZpWiv3cB1ra4kwy0a0iOXgfOVFo3UG6x?=
 =?us-ascii?Q?TQ0lamssqUJTeyjz+sADzXR0ZxJHL3PSqVKBdlPEFvByPbu5KcWIHaJFw8B8?=
 =?us-ascii?Q?3m39/f9ylWuboVmUXQrEiR2t8z7D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 28801921-b6e2-4732-144a-08df66bac17e
X-MS-Exchange-CrossTenant-AuthSource: LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 21:20:40.7166
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR84MB3808

joydev_detach_client() currently calls synchronize_rcu() before
kfree(client), stalling every close(/dev/input/js*) for a full RCU
grace period on CONFIG_HZ=250 PREEMPT_RCU kernels.

Embed an rcu_head in struct joydev_client and defer reclamation via
kfree_rcu(), removing the blocking synchronize_rcu() from
joydev_detach_client().

Lifetime and concurrency safety:
- joydev_hangup() holds joydev->client_lock, serializing with
  joydev_detach_client().
- __fput() runs f_op->fasync(-1, file, 0) prior to joydev_release().
- joydev_disconnect() calls input_unregister_handle() (which invokes
  synchronize_rcu()) before put_device(&joydev->dev), ensuring joydev
  outlives any in-flight joydev_pass_event() dereferencing
  client->joydev.
- kfree_rcu() uses core RCU reclamation, so no rcu_barrier() is needed
  in joydev_exit().

Tooling note: Investigated, drafted, and QEMU-tested with AI
assistance (Antigravity).

Signed-off-by: Perry Dale <techluddite@outlook.com>
---
 drivers/input/joydev.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/input/joydev.c b/drivers/input/joydev.c
index 146df005cc0f..482ef24b5cbc 100644
--- a/drivers/input/joydev.c
+++ b/drivers/input/joydev.c
@@ -20,6 +20,7 @@
 #include <linux/mm.h>
 #include <linux/module.h>
 #include <linux/poll.h>
+#include <linux/rcupdate.h>
 #include <linux/init.h>
 #include <linux/device.h>
 #include <linux/cdev.h>
@@ -63,6 +64,7 @@ struct joydev_client {
 	struct fasync_struct *fasync;
 	struct joydev *joydev;
 	struct list_head node;
+	struct rcu_head rcu;
 };
 
 static int joydev_correct(int value, struct js_corr *corr)
@@ -184,7 +186,6 @@ static void joydev_detach_client(struct joydev *joydev,
 	spin_lock(&joydev->client_lock);
 	list_del_rcu(&client->node);
 	spin_unlock(&joydev->client_lock);
-	synchronize_rcu();
 }
 
 static void joydev_refresh_state(struct joydev *joydev)
@@ -252,7 +253,7 @@ static int joydev_release(struct inode *inode, struct file *file)
 	struct joydev *joydev = client->joydev;
 
 	joydev_detach_client(joydev, client);
-	kfree(client);
+	kfree_rcu(client, rcu);
 
 	joydev_close_device(joydev);
 
@@ -285,7 +286,7 @@ static int joydev_open(struct inode *inode, struct file *file)
 
  err_free_client:
 	joydev_detach_client(joydev, client);
-	kfree(client);
+	kfree_rcu(client, rcu);
 	return error;
 }
 
-- 
2.56.1

