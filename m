Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798665644;
	b=tUeRY6cT+dVyzcCZu3rMpLJT2kL/KA0dmjqI5s8NS5e9wIQMpBtjhH94AtDfwLyEU+AW
	 IIuxOSJMTLqJjYeXFlllG2PTF64DYgIP55PPVkAo0LqmLpfWuSHWG34xqkl2KbWmG8CJz
	 HN8opju3Ovx/xdVIDuq2GpWhqzANQapeL/xkxXSkr1YQogrtHObJNFh+fl1Wv+OAAxv6I
	 SH/5TtIFOb1fAMIK9jAkSuwAgJ+JTKWHqZF/i/rWioyZQ+ihEJai3jM+lw123iP9w1ssd
	 7fOpNN3xT+asF0IzBaB1MqgMD1dCg0t+dop0IIW3SXUWL7eElomXEmPaDdtvM8IghpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798665644;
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
	bh=TiaBzvBGc7R8N02AiaBS9T29QXVoWHNvA5AEnZbyyis=;
	b=KHGQmnyAgyJFD6qA7KAZCV7BZIQkxFfCC6AqgdR4hpkUER79Dq3ROBIH590UMBVMjNsj
	 6ShpMtWO8//gv73CxMYtoM9KQM5jWRTZ0uatlzA9Rc8gvJ1eDCbbFsr9ddKAPtlGSxtJz
	 lAZzYNbFH4HtL882M2maMa3nGSRRAQWe7QdEg6ptouIpvuBvsYeLF+5yb9YRnB6OoaWVj
	 6ha1V5dw5wtrgl8JyM5sPjsfVbENDUilg/MO2UcV99BH43w6swCjmCpwau2WofsBTlKiM
	 iDwfGTbEXVDG155oj5wOOAVdL3PTYBrHxqHMviKd2cGMpPpuOxiDEdILjfm19BJKlyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Yih+5G58;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.59
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazolkn19011059.outbound.protection.outlook.com [52.103.14.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A76D606A6A7;
	Wed, 30 Dec 2026 21:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A76D606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Yih+5G58
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V4S4FsfusmpMFKZGDSWdQArSA1SZnCQg/PGJClJLmgxtEFxEo47RRs30vdwruvjta7acLZ9UUUTSQyC1LRiC+Kyx465FxB1KCQRBirqY7MTzXCoxPjqQTlY/qnCZlECFw2od5sdSnyi8UhhPObLA6/jZ7GPbb5ORCbOyyYK0gyXLCFsgKzTzzjo9jYbYs/5pZ/LKH7nTyFzjdXXBN48p5QxL+D9Yf/ofnTCqNtdRUBRtMrlbcBL9jHSZ/7XypV9P7YPqpDyHc5YuJMRHL9BQtTGC5NXas0XWqYd2VhQ7RYNyKIArraPqMLiW9s7MuP7OPDsBKO+AzyOf71qh2e1Fvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TiaBzvBGc7R8N02AiaBS9T29QXVoWHNvA5AEnZbyyis=;
 b=FHiaQpTaK4C1u17WgZDp/SkgsinrUnztWD6bb+4zYXuE9AcZ4fZO+Fm5qn8KdtpjiYEZE4l6ZJIidyHlpMDhamBXdcWYOixR+Fn3iVCATUGaawvqIKqJjfgVPoukgPwkkp3mqI9yTC9YERrLV1KDTf0tSucVCR1FUzXGqd0ymuuCKwTmHgoD51BleEnPn/NJSlr4zwOaV7ICEth6qV0kvOqP8sMnUt0JOgp4pEkleNpU1UmdptUti/SkPqroHzi2tC1V41NngA5GTfdaOjuGfpRalodyhdNLi7oNwi5qB8WVVdNcblE7hEhZylFejZcfCqMqmSDhvYqxEk1hPHjh8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TiaBzvBGc7R8N02AiaBS9T29QXVoWHNvA5AEnZbyyis=;
 b=Yih+5G58rSlrtbAu+/f7/vrHsyNkniMnfqt5DQ1vfSgV+Y0DaaGlN/hv8tdQVNl5B02CDlUW6ugDmO3wgmJCdHzgYt0W3qMv1N4YmqFM23Qb9vFJq4XzuTRAuPyLI9YlHqXf+zfYuFyfjI9WTIiaqrT6yTydnk5MS1sloLeOd+Lx96m0TSoR7vCMOvjqcHE66c4AVKUGeUf1ck/KW0Nf53TWMeuhNcqhNte6Mkt3ho2uu6/SLbLprXEfkrdIIQ57hyeK36Ok0d4apO8Mz0lg4IDbh7p2Ycd5ZzSe2jfLBfVeyKNkWCTz3XyyV+xeYOvQNakK8/PWEV4Q4UNxAPfHEA==
Received: from LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:408:2fb::15)
 by PH7PR84MB3808.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:510:322::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 21:20:41 +0000
Received: from LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::9151:9e8:f98a:99e5]) by LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::9151:9e8:f98a:99e5%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 21:20:41 +0000
From: Perry Dale <techluddite@outlook.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Perry Dale <techluddite@outlook.com>
Subject: [PATCH 4/4] Input: mousedev - free detached clients asynchronously via kfree_rcu()
Date: Wed, 30 Dec 2026 13:20:31 -0800
Message-ID:
 <LV5PR84MB40261DEF223EF0134FCD07A6A720A@LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <LV5PR84MB402680EE58CB563C05E19A6EA720A@LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM>
References: <LV5PR84MB402680EE58CB563C05E19A6EA720A@LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BYAPR05CA0034.namprd05.prod.outlook.com
 (2603:10b6:a03:74::28) To LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM
 (2603:10b6:408:2fb::15)
X-Microsoft-Original-Message-ID:
 <20261230212031.3932439-5-techluddite@outlook.com>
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
X-MS-Office365-Filtering-Correlation-Id: 2c0efadc-843b-44fa-d5ad-08df66bac1dd
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|19110799012|8060799015|51005399006|261223233016899003|15080799012|23021999003|24021099003|41001999006|260925184616899003|25010399006|440099028|3412199025|11031999003|12091999003|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?KvPpEKXPPfcxW6qdQD6YQMhPJ7WViS7eT8DwJH6rQjL39w2kHABTJuui/tUL?=
 =?us-ascii?Q?rqOSOM52XVD+xF2me77cmZV4UVa+A0+tEr+ighDfBqB3gHhKnUQrWl1P9/Ck?=
 =?us-ascii?Q?CYzxpFfcn4RyGADVVrRKcWHPp/BZS+LQ8YRzpi02QLXtpet/oMLZcAlA+1M+?=
 =?us-ascii?Q?MLDQ53PWWAvChzMjq7R0HcCnANcb3PcsBJ8SzYVB0BxdPb8CC+01Dmi+Qau7?=
 =?us-ascii?Q?qDTPzKUkpOxZ1+mSVHKmEADEqLiTUM6YK7kA4nEu0srzoH03o1OeX5R0LBSh?=
 =?us-ascii?Q?S352UL+Tzc0nkD5DnWlVu7xe+3QPI5YID6wFeCye/ZP8InTVHG2qiVAPXM/C?=
 =?us-ascii?Q?N0ShH96HMWFq5Nbir78YGYFUmGrLaQSNcUZEkKXZF6svVVR2C1RFnDHCAg64?=
 =?us-ascii?Q?Ko8EaqEr0lwV2/9Fht/Xloy8u5jXrJdqlSd27e5uin8AUnxtRjc2Jkp1a2v4?=
 =?us-ascii?Q?YI5fLH5bpWlWbAbow9RKnCYXoPk4jG8l5ngDdYpFnpz3Naes9YbjS1Deq7KN?=
 =?us-ascii?Q?A+xEnhxE2/AJVPQSBIxHhmtck9GOAeZJNnUR3BXgYgyUIufKM36l3s4f2wFa?=
 =?us-ascii?Q?QP70jQXSh2Z5JymkU/VCAkV7r107GjyLm+64kBLiHyvm0X3A33NTTOhZGwZC?=
 =?us-ascii?Q?pFOTCKXke1wnpIMC/csXO7tqS5WC5MmblK9TWBGxgAaJWwfxbhsfElOjJGst?=
 =?us-ascii?Q?Fb1G+0DrZ/S6hsx9mBbaRKV0ea2kfqo0XyPGlfC8h8vtto5hr07Z/0sEKzV1?=
 =?us-ascii?Q?STNJKVCg/49cU/RdvPfnB+5gqoM1L9gG2XB2KNDb6ErFqpe8swU+oFicAloX?=
 =?us-ascii?Q?j7YXIM5/tydndgTa6YipnysRHildRPuo5psUgvys9tDdTvFpCpq2bG0eh7x9?=
 =?us-ascii?Q?DseVVWWwRh00/0079TNFvNAUv6flcJZkGQIhVD/+EPBU435P8EsNpvKBjX9v?=
 =?us-ascii?Q?8SLzQ30VwuMfo8dGN+HJGmVFaXGEyXYpCn/9I2ZY7+JHic0JVZ3N8FAFqrna?=
 =?us-ascii?Q?wBQd+dBO9bTlonGKeBZbPtEl1H3ZdroQ66a8rgC8WzdEZA4JS3RxhHq2cRPq?=
 =?us-ascii?Q?3K3hvW/a?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?IXGvTrJi8NKEV0ES3y7yJJv8nZhBnIAkx1rO893VBqdS1MK7W6tX6TR7X3ww?=
 =?us-ascii?Q?DYJc7cQ5YtyQUemIdEEkhI1Ge97rP4RiqFiQKsjauH4ISAvdtWzZv+JWtaFj?=
 =?us-ascii?Q?UhZqOACg9jZbViYtd7JVgZllA+ZKePhZAcG9zZP61kgMK2vdqKij68HX/qWq?=
 =?us-ascii?Q?Xc3+BZU39V+ODWm08Khl7zEcIeDZvwamj30OpQ3x90ZXXzL8a7lU4/z09bYu?=
 =?us-ascii?Q?p3WZRQvNg1NIOZBinVAzxRyfbCDhwvPi0mFJxZ28M1WShItUejBIF6VyLbRC?=
 =?us-ascii?Q?CPCodyv2vSvT8avpshlCw+jzPSCRA0iO7ntclVSWGxWA2Gbtch/xy/2ThRyV?=
 =?us-ascii?Q?js5s48Yvn1tP2JvRmAMbyc3HIavMrnD5LpxMUJehZpEt8WcjbOXlu/Qj2wD0?=
 =?us-ascii?Q?0xwr57uoiHdhd72iHylxlTZ/Ol3Jg/cSns5ofPJpi4rx9GnXgFeDexPwtJIF?=
 =?us-ascii?Q?6Il1yaVWLzA+W0b7vunjG54p3TKOxzQuORxQSS+B6s8ihndXqWdV7wHfuEFu?=
 =?us-ascii?Q?G3zV8EcOM6xwADMcDc69suNFVKNyPTZnUyTWxZeGxQoX1wSoJwKQgAnBf7om?=
 =?us-ascii?Q?/RX/pMilprp54E10RRp0Vz5qwCY6dcsk7QTkSoAAM+7FtkTTtORzy0e+rFQo?=
 =?us-ascii?Q?19X5Sg+ZMHHJGYI3Qn85IbfJTMoXKDByjUv5anUPnHWOYph4XWUaIQ1lrdZ3?=
 =?us-ascii?Q?qbjyIzhGjLYeGBGLmvzeJ0DdZc3f9Qae85S5QEkaOqWigzQRUwxJxBjaNhY0?=
 =?us-ascii?Q?R6KET3YPQ+oi5duYIt+CGhNEdy0XDvdNdB1FqIzKqsNzSMkUS9dkNEjLWuWv?=
 =?us-ascii?Q?uVDyAl9e3w82nS4s7PA8BKcCO4zfiVYWQb7MH2GOQa13o3oG89V27vvGUS8L?=
 =?us-ascii?Q?bfHmTnY7Uh03J7WRGKLKmUYVdni+gjxnUiw7llRh9IuYjRNuos5YNTh9yQV+?=
 =?us-ascii?Q?WifALXi6t3WTCQ6oZEaybf/8uwpZUpqMr2wABm2ypZC80Dl5N7S1VREH7fxK?=
 =?us-ascii?Q?yy3uWA/NSs4CdJNsUrq4km0Ziotm6ivzEuhUmRsMT4PFAHgquV2yxP5X0Spv?=
 =?us-ascii?Q?by5krxVE4aEE+jss5FudeUx/rLzwnLA/+wNjWDNMVKAWRz37htNt687LbMUt?=
 =?us-ascii?Q?YBY7alIK5rtMkfsxop7CcdPNrPUfpIFl/vOJO/rNnaMVg9Bj/zfODmpsD7J3?=
 =?us-ascii?Q?2WGH0mPBXL2NblEvaxgtQJ7Xb+IIAz66JxL2vGAMvYgSPd5b8Xx5BgQZvxhZ?=
 =?us-ascii?Q?ZH0WquHELt1e3ybpmZs6ThcMdU+v/9DoFUPUyEdpPvAk4i8ixztPbkCJ01fo?=
 =?us-ascii?Q?dc+W8kEG5YQ/lqXse6XzAJlqZpPtsaEEmeWekb/NaSrIRqOBkL3Opn+VaJxM?=
 =?us-ascii?Q?BZzJutTNqFGZACkuMZNLQfLRC3AE?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2c0efadc-843b-44fa-d5ad-08df66bac1dd
X-MS-Exchange-CrossTenant-AuthSource: LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 21:20:41.3601
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR84MB3808

mousedev_detach_client() currently calls synchronize_rcu() before
kfree(client), stalling every close(/dev/input/mouse*) for a full RCU
grace period on CONFIG_HZ=250 PREEMPT_RCU kernels.

Embed an rcu_head in struct mousedev_client and defer reclamation via
kfree_rcu(), removing the blocking synchronize_rcu() from
mousedev_detach_client().

Lifetime and concurrency safety:
- mousedev_hangup() holds mousedev->client_lock, serializing with
  mousedev_detach_client().
- __fput() runs f_op->fasync(-1, file, 0) prior to mousedev_release().
- mousedev_destroy() and mousedev_exit() unregister handles
  (calling synchronize_rcu()) before freeing mousedev or mousedev_mix.
- kfree_rcu() uses core RCU reclamation, so no rcu_barrier() is needed
  in mousedev_exit().

Tooling note: Investigated, drafted, and QEMU-tested with AI
assistance (Antigravity).

Signed-off-by: Perry Dale <techluddite@outlook.com>
---
 drivers/input/mousedev.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/input/mousedev.c b/drivers/input/mousedev.c
index d5c9b0a09fcf..0a2b3f5276ac 100644
--- a/drivers/input/mousedev.c
+++ b/drivers/input/mousedev.c
@@ -16,6 +16,7 @@
 #include <linux/sched.h>
 #include <linux/slab.h>
 #include <linux/poll.h>
+#include <linux/rcupdate.h>
 #include <linux/module.h>
 #include <linux/init.h>
 #include <linux/input.h>
@@ -95,6 +96,7 @@ struct mousedev_client {
 	struct fasync_struct *fasync;
 	struct mousedev *mousedev;
 	struct list_head node;
+	struct rcu_head rcu;
 
 	struct mousedev_motion packets[PACKET_QUEUE_LEN];
 	unsigned int head, tail;
@@ -514,7 +516,6 @@ static void mousedev_detach_client(struct mousedev *mousedev,
 	spin_lock(&mousedev->client_lock);
 	list_del_rcu(&client->node);
 	spin_unlock(&mousedev->client_lock);
-	synchronize_rcu();
 }
 
 static int mousedev_release(struct inode *inode, struct file *file)
@@ -523,7 +524,7 @@ static int mousedev_release(struct inode *inode, struct file *file)
 	struct mousedev *mousedev = client->mousedev;
 
 	mousedev_detach_client(mousedev, client);
-	kfree(client);
+	kfree_rcu(client, rcu);
 
 	mousedev->close_device(mousedev);
 
@@ -564,7 +565,7 @@ static int mousedev_open(struct inode *inode, struct file *file)
 
  err_free_client:
 	mousedev_detach_client(mousedev, client);
-	kfree(client);
+	kfree_rcu(client, rcu);
 	return error;
 }
 
-- 
2.56.1

