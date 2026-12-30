Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798665643;
	b=VVLcAM6leXfT8pln7kCuahBdqQh6aqnwufuSvsLsKZZBpPGDzKxQ5tL1VbYGy3VmICIo
	 P4TcelS8i+wmMQpaJ6+eB3DgoNvW/lB+xDXyhDJD745Yh1PyjariVuTFKkt9XGUde+eiy
	 8BdGE1Vj+K/CA9Ss0v6gc9TbwYR7lwsKncjRlwe/qB0+Ck9RJtvpnePRsIVj4gHgza0zK
	 ivgM3OLIwmeGW0j+bLw4Yr9PNI7aZv6+z8x14maH47vzZyqCziI7zCyUXI9qCRxseqgPQ
	 S5L6JoAUsvDrL63puKHfVft2XkaNT66PjXLi38ziqU8/oBlJbDONnvN2m9rxXn27ewQ==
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
	bh=Wg547V4YAdDUJlziy2nZ0nQwgU3E/4NrwvBKauiOawg=;
	b=0Dqvcy3pSZQXozlqcWJXV6gwWCxbGyqpiwNgwZdvgozBx8HjiPN4EygU2b+Opc65akan
	 tUtxKZnED9HWETOkuiZ/e+h3rqq4GIUPzak02vCFhn+Cv9BnYFVX2wP6tS8I97Yu1g10j
	 icuLSKCiJ8Q0ZsharGo2wnFW+BDp42gNrYaTqDipbV4l/fmPVxbvEXYggTMbhAjsszDfD
	 1kG8GBsSJfOcCPrkTj9hD/48KSEbgKuNe/kagUS9hL5GsvxeyjP3Z3osjJK3TgipNutW+
	 k7aNPpvNrrha2/liEcWn/pDtA5g0HrRCcZoX1yMAg7VxtVgV8iCJTNcGMaw/xYqACEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=KaDVg54M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.59
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazolkn19011059.outbound.protection.outlook.com [52.103.14.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7460606A68B;
	Wed, 30 Dec 2026 21:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7460606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=KaDVg54M
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rFK72zDOzXybXmx+fH1inJI6Ch9/ASfw+0uOrgNcEq9LXr/zt6zuI3XoDwtSSs8IJ7OtUn1XPKboyOeW+UWYyEmL5zRLI0X/FcguagBgC8/AB5T1peLmBi4UVsJlxXJyGDP0o1G4e8kZeffBx2GCdrkWSqBV0UNHl+voDmCqWUwHO77sUBT3XUnwxWZLph9zXDu6yrFFGyJLaMG7S79rmHo0a5B8bKfg+TPqBNpbNasKuzOcC1yN19qPna2J+w+1eHRJS/9hU9yyqNghUCsbhmRlfgZT7SLJFzeRTQTos/Ma260Lbo/GDCm0k+7AvF2INwS+htMLjSjdVzCpaZDVOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Wg547V4YAdDUJlziy2nZ0nQwgU3E/4NrwvBKauiOawg=;
 b=nz0QNhcIrwgBhWJTcrluxoTlCSE5Tzmb2gzKLwSet9sKyM3gZ5Ji0a7BFd+FX+t07nORbtR6F48STzY374cRehBpTvLZ57zH6yXPmLq7zO8SG4d+ZtS5A6Z94mwWr/rtmto2BoPXp9WY4buOHyXZIGThoY8aY0NeTP9z1nic0O2PDmXmbU7bJRrt6b4J2CfvIkSMg1Z4Zm/LGndQ32W68qO/JrrXA0yIrX19yUlvlvM5qyOsiQ8aZpuHAMNW/i/7jWs+5yMBFGu6FaGDKj3N7g0NBf/bgjScNKu+ip95wOxC+omwLTmWFgOeYQLGn40nenbg3An0WSaAQ0ZLtBASJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Wg547V4YAdDUJlziy2nZ0nQwgU3E/4NrwvBKauiOawg=;
 b=KaDVg54MjeNUXSkxJ6y8Tx75bHqekRWTMwi5NSOpC1ObciOT4/OeGPJTBkiCJOy47sKBBLbY+bqNG082EUgafNNXR2hVrck6t5Oy3qdGGz73l92zPK5tjHyHG6UmmzVJYsItKJy0OLJ6up0I8uIituHWaA+Xz0MJj91EaUyjfqHziEahzo0LqhMhES87Sa7p1SiX6z3f/A2sopw1I1ZwwiKy57BZzGqSHJNjifs/S21RL7UWyhwYES14MZ0IHy6sll1s3nKGcBevEZUA8VvsdZymZPTEL88OJbkMUMCZ6UUqBgtyEPyNllmyNINqcSSMr55fgA7aVGWgvp5BAGImJw==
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
Subject: [PATCH 2/4] Input: evdev - free detached clients asynchronously via kvfree_rcu()
Date: Wed, 30 Dec 2026 13:20:29 -0800
Message-ID:
 <LV5PR84MB4026E831227B348F9ABFC3D9A720A@LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <LV5PR84MB402680EE58CB563C05E19A6EA720A@LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM>
References: <LV5PR84MB402680EE58CB563C05E19A6EA720A@LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BYAPR05CA0034.namprd05.prod.outlook.com
 (2603:10b6:a03:74::28) To LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM
 (2603:10b6:408:2fb::15)
X-Microsoft-Original-Message-ID:
 <20261230212031.3932439-3-techluddite@outlook.com>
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
X-MS-Office365-Filtering-Correlation-Id: 65452df8-4600-485d-ec0b-08df66bac118
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|19110799012|8060799015|51005399006|261223233016899003|15080799012|23021999003|24021099003|41001999006|260925184616899003|25010399006|440099028|3412199025|11031999003|12091999003|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?eoTO98WOeNBl5C4Wh/JPTEUdABB8yQHENwT5ZHTOVX1mjqTTanhcOjdQUbfx?=
 =?us-ascii?Q?77+9n7xZqFu2a4fg7o9bBasNpc3IKuYcxHocbbfb5ihGlyL4fTAqpCI8GT8L?=
 =?us-ascii?Q?PeXHwPiyEc3wsCwB0ggX1BOJNHBXLBsRlthwr0uiWuF86Te9qGAD1azNIAUL?=
 =?us-ascii?Q?OugnDJQRzj43qSsKumGtifNGpp6vQQoUFA8Z9HEyqCizMpfBBbGF5xr4OM1m?=
 =?us-ascii?Q?aky0OiNKM/f4kDo9rj0xWHzIpYy0unjJoQ9eB9o8em7SG3Hil1mfloTM2VSt?=
 =?us-ascii?Q?5TC7PblACnqTEjAkV0VWtGyaWWqRieOqE8KQTzPT52sBTAZKtoG2Bin46WBK?=
 =?us-ascii?Q?iUiJC2FIKsmOyAjC5RUJfSMMv2Dj9rTe9Brva8YjESWTNU6+Oqh8FBPlnTKm?=
 =?us-ascii?Q?nkUUXl5vw5reqobWbFSJBlhweswOAkaQZs53/lB5LAzMzD2JDfeyB1QX1DML?=
 =?us-ascii?Q?bHuOcru2G8Z6d9S0MMAzg7cCdzH6FuD0I3p7an7ZdB7yudrUwphjAjmoMAtz?=
 =?us-ascii?Q?KruExU9l77XDHLOBQ+aV4GRSq+AZduyIAD01Yqd8rC1NkVv3mncIn5Z/kdJ5?=
 =?us-ascii?Q?HdKZ930DKp6V+PLG0R7yrDLt0f8aBotiETgHZYe8+tQk0VvlMPzTG0y/ri3j?=
 =?us-ascii?Q?7hTOHQXrK8KnNqe02vlpR+ou5VSaV3riqkcVRHPz7rBh4ifhEYpwe/93y8a8?=
 =?us-ascii?Q?+8edL9jwBZlV49fTtSAEScVqD8c2BXXJTjwENiwoRKOfn9NNtblWS/QisItH?=
 =?us-ascii?Q?cAAmO99wrd4jEe6cYallqkB1OHgBYiUpkN0XRhRfr7+47csimUHyaIULjsJy?=
 =?us-ascii?Q?o/91hVl1I+nM/sueG5alP+j6J9lz2kj0LvG2ZJietqPfvDutfNYPt2ze1A7C?=
 =?us-ascii?Q?hhqYtACF8i+NvQ5HIeIfSLMULid7vaV834jiHozhz6hfnt2w/UemPNnkxKuZ?=
 =?us-ascii?Q?8u4xdmkx5HbpQF45SGnULrFaWU2tPCTU2dKkpspuxqEHQMoHpC1E0K4yr3Cn?=
 =?us-ascii?Q?sVoiUKZLWWLPXlrBvxPOlC6sT6LreK/cWJ1conkpdurvI1q2pGU3A9KDdn8i?=
 =?us-ascii?Q?ySmu6R3S?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?eZh4bubDik10I/v7qJofkJuWC5kWJl2ktzbpKYOV5g0dFDqDWyWJcz9vT4DM?=
 =?us-ascii?Q?BSbNmVa85+BjqKsxML03lb4KkPv3FH/n/bFoGKRhezOKshULKSNmmTA09VVW?=
 =?us-ascii?Q?bIA0WWM9f60johIO7iUe8g4yoJGGCw/sGBETZPbC0HXttNI8Elzn3L4i7oBp?=
 =?us-ascii?Q?OGzEcDsAs6MGRP3rfus9DTZ5RZVbnnQ6myb38X5jGKGcV7gHixRcp2Y2UzMH?=
 =?us-ascii?Q?nAhB4a964pT38hyo6mPbu8fMavfzh8PPmSENED9bngaPP0IPEWJ1mO1BePtd?=
 =?us-ascii?Q?EXy1DfBmgu57iwvrI0Q1yZj5TH1lui0T0M5ndD+aASLdZRohISVer+9ClP6j?=
 =?us-ascii?Q?8e4BHQYcajX1TER4oWeU9eaVi6XfJjvwI1J0U1C1OYSdC4mugYq+uQdd4wlv?=
 =?us-ascii?Q?HstzGj1fyKo2lDkmG+wjmJquuMf574poOpVbxo3TDtxmQdgLmtZSG8HH+KmM?=
 =?us-ascii?Q?iRHOJ9Kqb0UJRBtedLTi2YRF3GaF7h2FY+pZsJLlkbMKDacPChHTUCfxHZ2A?=
 =?us-ascii?Q?TEPwOKYEdupWwk1SiRTrYYivpezQFScizjmn+oHU2USj4dCSXD9K1EcktGgw?=
 =?us-ascii?Q?Ph/WkVxxJfoIh9TnBFkioqQJH4vKvZZeTu61QX98PZizdeMNIUyPipDHUOx2?=
 =?us-ascii?Q?wONEUQ4LSHeJitzqNeVIYKaQY3810UCSlFtpGWkEfQH9ZM7KMilnYw/vQ7du?=
 =?us-ascii?Q?u+feU0HE94BUgC0fBrycjXY3Sq0B0oZv23AoYuvtYuvlKqESJQaVqLMeWqYW?=
 =?us-ascii?Q?TQQxweYyjbVK4NF7oIHgKA9U1Pz7JV7+p5V/QnUzA1rd52z1sezb24i5JSwh?=
 =?us-ascii?Q?lmuPF5S6lWypyi9/mRVXVrjHwmK8h1fCucFTcSHrATqw+B7ZeOAuDvKkz/bV?=
 =?us-ascii?Q?JFBa9pxcMad2morIRNf+mV9IjOm7q+rYebl/xBTcCojL4pOHYQkhlEPjfEpO?=
 =?us-ascii?Q?KsiU3fuyBfqw6Cd2MZ3oSrAtxjkv8/bL4nRARsnDhlYtC5nRfB6R0OP+xm8y?=
 =?us-ascii?Q?+WKC15G4mC6f+nvE0W0fW7Rt6HiONTgPWkfamHLF3TRvxbKvcyIY9XiupLt8?=
 =?us-ascii?Q?6TmB+Ulcua5BCTdOEn+a9PpPgyuJreckNjoTdaYx0cioL/jISKVnnKCACwth?=
 =?us-ascii?Q?MXwOgJzhZEmOo5jM83J4WQVvVNg0gG3LrcRqC5a+ObcPDH90lSUMN9bNTRMB?=
 =?us-ascii?Q?otegzSP0XpjjSWyqSRl7sjwFa/rjofPWJJuMjPicCTYMIZH36pVWAbzaSjSB?=
 =?us-ascii?Q?ax1w4YfCwJNu9q9l9TYPzTRS5M6BqnzLvNszMI3jtDQHPaqAQFZdzT0f6Yac?=
 =?us-ascii?Q?28Z0X34U1CoT4IE0RtOp8dZKoJh9Nk0wHn4XdkHdkyq1qTenvqV6jiHNr/KC?=
 =?us-ascii?Q?BbNqfrEL4PJ8Fsma3qL5QbfUkx8/?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 65452df8-4600-485d-ec0b-08df66bac118
X-MS-Exchange-CrossTenant-AuthSource: LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 21:20:40.0773
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR84MB3808

evdev_detach_client() currently calls synchronize_rcu() before freeing
the client's event masks and evdev_client structure. On CONFIG_HZ=250
PREEMPT_RCU kernels this stalls every close(/dev/input/event*) for a
full RCU grace period (~15-35 ms per close). When applications such as
SDL2 or Wine's winebus.sys probe all input devices at startup, dozens
of sequential closes stall launch by over a second.

Remove synchronize_rcu() from evdev_detach_client() and reclaim
evdev_client asynchronously via kvfree_rcu(). Because
evdev_pass_values() only reads client->evmasks[] while holding
client->buffer_lock, detach client->evmasks[] under buffer_lock in
evdev_release() and free the bitmaps synchronously outside the lock
before handing client to kvfree_rcu().

Lifetime and concurrency safety:
- evdev_hangup() holds evdev->client_lock, serializing with
  evdev_detach_client().
- __fput() invokes eventpoll_release() and f_op->fasync(-1, file, 0)
  before evdev_release(), so client->wait has no waiters and
  client->fasync is already torn down.
- evdev_ungrab() still synchronizes when a grabbing client exits.
- evdev_pass_values() accesses client strictly under rcu_read_lock()
  and never dereferences client->evdev.
- kvfree_rcu() uses core RCU reclamation, so no rcu_barrier() is
  needed in evdev_exit().

Tooling note: Investigated, drafted, and QEMU-tested with AI
assistance (Antigravity).

Signed-off-by: Perry Dale <techluddite@outlook.com>
---
 drivers/input/evdev.c | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/drivers/input/evdev.c b/drivers/input/evdev.c
index 1fcb05177cc0..c88d9c9e8e3d 100644
--- a/drivers/input/evdev.c
+++ b/drivers/input/evdev.c
@@ -13,6 +13,7 @@
 #define EVDEV_BUF_PACKETS	8
 
 #include <linux/poll.h>
+#include <linux/rcupdate.h>
 #include <linux/sched.h>
 #include <linux/slab.h>
 #include <linux/vmalloc.h>
@@ -47,6 +48,7 @@ struct evdev_client {
 	struct fasync_struct *fasync;
 	struct evdev *evdev;
 	struct list_head node;
+	struct rcu_head rcu;
 	enum input_clock_type clk_type;
 	bool revoked;
 	unsigned long *evmasks[EV_CNT];
@@ -379,7 +381,6 @@ static void evdev_detach_client(struct evdev *evdev,
 	spin_lock(&evdev->client_lock);
 	list_del_rcu(&client->node);
 	spin_unlock(&evdev->client_lock);
-	synchronize_rcu();
 }
 
 static int evdev_open_device(struct evdev *evdev)
@@ -432,6 +433,7 @@ static int evdev_release(struct inode *inode, struct file *file)
 {
 	struct evdev_client *client = file->private_data;
 	struct evdev *evdev = client->evdev;
+	unsigned long *evmasks[EV_CNT];
 	unsigned int i;
 
 	mutex_lock(&evdev->mutex);
@@ -444,10 +446,15 @@ static int evdev_release(struct inode *inode, struct file *file)
 
 	evdev_detach_client(evdev, client);
 
-	for (i = 0; i < EV_CNT; ++i)
-		bitmap_free(client->evmasks[i]);
+	spin_lock_irq(&client->buffer_lock);
+	memcpy(evmasks, client->evmasks, sizeof(evmasks));
+	memset(client->evmasks, 0, sizeof(client->evmasks));
+	spin_unlock_irq(&client->buffer_lock);
 
-	kvfree(client);
+	for (i = 0; i < EV_CNT; ++i)
+		bitmap_free(evmasks[i]);
+
+	kvfree_rcu(client, rcu);
 
 	evdev_close_device(evdev);
 
@@ -491,7 +498,7 @@ static int evdev_open(struct inode *inode, struct file *file)
 
  err_free_client:
 	evdev_detach_client(evdev, client);
-	kvfree(client);
+	kvfree_rcu(client, rcu);
 	return error;
 }
 
-- 
2.56.1

