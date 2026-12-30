Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798665642;
	b=ho32fTSyJR2XpnjRX2VCohIS1YgJ6GR7DXb02mDI6XCc2zuQIRCiEtLPb/DUTRfSGDlF
	 AviX0pO7Frw3l84y+9tc1hGL4RcgdBrDPDEWZ6fBJZEcxzs/eohm852mp8lmUcmLA/zkO
	 1V6zE5M3AHK35sPHTtzkSRNrw402WIdA9oq3qQTtife3KjP2I1SOvks251eN3MJTjsdqR
	 U+OVlCQwNne2uwyJYQAoyLbStRD3pfATmUo8scKzS5AQWW4kz9dgAzzJCuO3J97C5s6+a
	 icpKqCh89EixTSbJGpMj0IVhpHu+w9TK/M0OpJuoFHrAyZA6dBrY0yKvLEkOiw/LtzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798665642;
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
	bh=xSk+4LBzpj25OIjYRgSUMzm1qz0lQI6gDL1jw55l/jQ=;
	b=mKdrRju3VAXyIWsqyHR5pYkaIbLHhds/Ovj08RSxsQS89U4VVKhFJcOdhTj7INj9cUIm
	 GN5clq8hLVMH0HSvy/BmEHktT33NKydLhGxYDMRgBz7aZALCNag1MnqgY77L7gl+JJLT2
	 ER0cVUEyaVeljGsHYJVCtfLQRpw1vz4AVAcAhuK6cSb26ctMSaI2In+IXNDiOWA8u/Gj/
	 QM42Xe2W15R2s7TxdwQdWdRZKDiR2o6LktiWM5mJVhB7usMkfCb5lmO2wnGvA1KiiaefN
	 2VVrGQXkrZ/XBVHNuNe21pjP5z0KoXRedK/MZevpeZTXu/Oo40QwL5QlQasiSR/7T7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=F8ulkQs7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.59
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazolkn19011059.outbound.protection.outlook.com [52.103.14.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F111606A685;
	Wed, 30 Dec 2026 21:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F111606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=F8ulkQs7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Qs8YLCSoLnqeN7gbpzAyLzyQPlv0nVjrlnLcd5ONlqK+rURNeDPZGaREi5Jm4cGPUIW8pw1yG8/LV3AncEtBiTmRlR+mPIff+VpEzoKeh8rVwi6qY12R1kfwJGKBqDkJHOw0N7Mc1ZL2vil5ezTUBCI0m39ztJCmYHploCt8QTbw7nWJJMcumiqCgHTW7MozYKVvORgHFpIVKR4G3pufGfFnYC0swtUgVJwrbIBw5d3OjEG7vbJ/Fnl4aTYQtFdrB90ovOfl39EnQXzhiupu6YmpQGKN7mQQynWCnJGiLwoPOWXqKDqLtK8zLsiTVbtrjjHkpSql97np6aWeCxCc4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xSk+4LBzpj25OIjYRgSUMzm1qz0lQI6gDL1jw55l/jQ=;
 b=hxIu8aweGbqM5PoAsaFKgsb60oCLBmB2/5Ogcq7Gk/z1mbjBwiyyJcTOd4XHP2fRl1R1jvjLAIoZaoCm7QsXaqdoE1hHvlIR7Wu3lAUB4vSjB1Hym3IF74Pk4LsczhGWA2Oa5l0sEuAQY9p2V3TIpqCHLQS0aN+n/obal9cMmfIvUNS/bmr0Xm7I6QYj+xnq3CDqqHs3mdKjK6fDv40mjZyHQUCi6VL6sbdBBex9OfCXBfkSECEzX0Psy8N06+Vdg1I1+A2/bu28RrLPwL1ftQukBwKZnatTU0zeeKshrUh9NtmPeV3HIoWWNTFSmwAoJNd1tch6A0gGkfI86XfnMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xSk+4LBzpj25OIjYRgSUMzm1qz0lQI6gDL1jw55l/jQ=;
 b=F8ulkQs7iFN2yBe4Gm5HVzUm81AiCbH4iOkG7GXS5a/2pa8MGoz8zQenZ6UyFCzHKA4LoZ9rwvReK00l7ZJqQeAxKQiTo0DI2h92KxFQ+Kp2pVYDVdfBSSe/lxXQAkI8CK89oUwJyNY1wo/8+oaxYVtB+HhKUmyohkXRLG4kNvwVT9BZfKlENzmiZDk6sSgM+kLfG1tyqV8ITq1b0GN6x79GirG5Q22ZqM67erkX7oTIQ423IbRXgx99q12cKgF2ArnsGuNY6yCOlt/SGpUKB+rD8KPxaua1HEXoP7Jc/ROuGyMM9npbgj0yYKIRXFPu/5O3qgP0S8hKrfUO47ThPA==
Received: from LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:408:2fb::15)
 by PH7PR84MB3808.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:510:322::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 21:20:39 +0000
Received: from LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::9151:9e8:f98a:99e5]) by LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::9151:9e8:f98a:99e5%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 21:20:39 +0000
From: Perry Dale <techluddite@outlook.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Perry Dale <techluddite@outlook.com>
Subject: [PATCH 1/4] Input: synchronize handle->open with dev->event_lock
Date: Wed, 30 Dec 2026 13:20:28 -0800
Message-ID:
 <LV5PR84MB4026F519AE4BA0957E79C6D5A720A@LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <LV5PR84MB402680EE58CB563C05E19A6EA720A@LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM>
References: <LV5PR84MB402680EE58CB563C05E19A6EA720A@LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BYAPR05CA0034.namprd05.prod.outlook.com
 (2603:10b6:a03:74::28) To LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM
 (2603:10b6:408:2fb::15)
X-Microsoft-Original-Message-ID:
 <20261230212031.3932439-2-techluddite@outlook.com>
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
X-MS-Office365-Filtering-Correlation-Id: f25b79e2-630d-4262-100c-08df66bac0b1
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|19110799012|8060799015|261223233016899003|15080799012|23021999003|24021099003|41001999006|4140399003|260925184616899003|25010399006|440099028|3412199025|40105399003|52005399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?N4A1Sva8fgkPAtVbOTiVsVwGCE4HJFlNRTQeYB0VhtIyb00OS1WkVDT0BUoV?=
 =?us-ascii?Q?Xqf7HrKZLXaBHJQp7poGGYfW/TxtzsYwHYNpPEqNigAqGU660P0Njxx6Ox93?=
 =?us-ascii?Q?6d8viju+oG3JcBJW8elqIrxLyMxQrw8d71cYVN7C1SNQzWJnYw6j+XVMtd6e?=
 =?us-ascii?Q?CWtyzcbHo96fBhyYtVNH3ZZ97xamtBcozRAXW6Djhl35oMe+Y7gc0W8jIku4?=
 =?us-ascii?Q?HxVcCZO4xuV1TG4wdtYkRO6OlhNKu7RkChcDdQKrqqwH7pa3fpDoaQ2dtTPs?=
 =?us-ascii?Q?Jv8HlfV5xyAF8PiHncPav50TO2SdceUvXva7nGAZe+3fBsWVnni6OWvUl/i7?=
 =?us-ascii?Q?YfRdBSCOEAZSLcOTeoeWjr5dQ5fP3fhTLuq8dQnB7SH+aObgBLWhlS9dZvPN?=
 =?us-ascii?Q?6TroQjsH2Vu/SFSN75SquO/H2Vixvp6UF84+I71jTQBlLYseg6ByS38Rj83K?=
 =?us-ascii?Q?9hOP7Ie5WxP3wVSlJ7HIWefYazqC+wIUhv0ReV9RmkRn0fes7PAXhIo1lJfA?=
 =?us-ascii?Q?9tDDgfT56jd2QyfyDP6SqLja8LyAM384UXuShwYQ8e0OC7+85JPHk5+Wh4+E?=
 =?us-ascii?Q?Ah/dYeyazApEeyS0eFdGu0ddJggsnQ0VYpo7eDOANWkU+WTOTaHYYyTwHoqx?=
 =?us-ascii?Q?iwdaIE8cJWJXSY/5ZQvjZoOYhNUfNWMGHe9ld/Hcpr8cSXAQfmfeHIkjd8QT?=
 =?us-ascii?Q?RMmm3/VP8qMAGVc5lLvkrkOnl1ezCle4cN+je/PKgfYVjYLPJJgbbMgLAxl3?=
 =?us-ascii?Q?zWgZBk9q87Ax+IclcgZxS+A7p+2IVKg03r8ICP+BqZbiLZnebXwv0tE2p0SY?=
 =?us-ascii?Q?R3DMkiWe5AixefBHjbV4Q3yk/UxpAO6+CFFQIGQ82rz7aIw+r8Hp2BO8q1VS?=
 =?us-ascii?Q?dnLoW7xlnZ6TFajftM0OWYWtaxV9dLG+skocx0fSNxb1bb905giNWuW0VncP?=
 =?us-ascii?Q?9ATFxyc7lozfYSnXHvcSIYi//SrIQfWBrYHRGBSqpEpjzdFfCUXBdZtqOotN?=
 =?us-ascii?Q?Svce?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?neWoyGuv2CLRWOXSudAWm6fkKyhZ9Z0wBTV30s5HRp+97IywtiL/hl8u91Np?=
 =?us-ascii?Q?/XRvBg3V15zC/dO/Gqe9d+QxDh1nRTLim6velHhi8tPYWmNY8vj2UzJj2l2U?=
 =?us-ascii?Q?DvngmEp2/Lt/n97Ca6iIV1r/8xsLBQ/nWLW1kRoh/6kIkT5oDUacdtwnNKOL?=
 =?us-ascii?Q?lT6eB085Jgbn3oArmnNF/+YNQa6w6jec7NqbpSU7IDNA/lqU9rIw0fJLS3GD?=
 =?us-ascii?Q?tgwJTe5ktx+97aNo5hz6cCF85Tl0T+Pf3PbqIYigF4lfWTtdcb/WdITYHc+5?=
 =?us-ascii?Q?lZfpE4PACvSeUn8Xe0notxcOWR+C0fhXJh3FjJoahfvcjaE3enZBT2bNvZAP?=
 =?us-ascii?Q?NzeNOvMhsme1WiQ7arnnEYhhy5/bvPSC7Dnep5x72VTkhjn5eg9tPmB0j3Sj?=
 =?us-ascii?Q?Oj7jC/uL/arclS4b9VnmbTruDKIwkIj8rifFse6az5jf4dgMJXIIn66dYjhi?=
 =?us-ascii?Q?cPMPiMM12KpG9SMWAAnLBSxUuR69FcFwCzwd5u3ex+VhiR2lN6Cw9FYsD7l+?=
 =?us-ascii?Q?zuMg1whUTG0H8i7+BQjVl5oliOX1wrFayzTmGGleEZgVJjfNAuAGAO2M+usA?=
 =?us-ascii?Q?V3GlCT4vAcBbgY0RdpozK4b+SBesj9nxxuV3unwewPUjzGI1lFDwsvd05Jxv?=
 =?us-ascii?Q?TTAasvIs9BAc9oTCsRTjzKXuvSShB3mj4T0uz6t1YepRVeHfDnBw1/+ZEfnn?=
 =?us-ascii?Q?U0U9ZaHOHKcQFbutwU8RdW0rIvSZS+/U56vOcpwzuZCgAjd5GQpAsS+HRO4I?=
 =?us-ascii?Q?eaIyASryzaYrUBdQszaKB7omqsGYLxPVF4yBGAX/TPlNg4OnPA+yhP41rDFx?=
 =?us-ascii?Q?P0t+rsdnCwyb+33gAQpdRILvyGwub65DLXkeNaNUn8LVlROIUQDDFTg4eQIt?=
 =?us-ascii?Q?s3Gbdtp/XOlMnqNAdy9IHq4iHnQyVT0Z2mBHTgTj/CTDkWtgONFRUfI2JpVS?=
 =?us-ascii?Q?Twhvf/r0MIA4QEG/ZJ8adY9iDrEHI2rll6zbjtKl+ly9h5psPmoBADrG2Vq6?=
 =?us-ascii?Q?PLrkDvlqzLovuz7GlAueXJR7Ore1EluvznR4tgvRbUSWrlYM/zhfFiw8NVQ3?=
 =?us-ascii?Q?cI4WcPKxjVT0oFPd6Ow7c6gZORzY4Pr5v8qtfG8tImxV4FEdcf6gezWSMVUb?=
 =?us-ascii?Q?8rHiIxWh0IRygBLmpZBNmmDifVYZHWLfuCUuNkBRak8ne/Hoo6uhVsS6WdFo?=
 =?us-ascii?Q?ntulCD6OXuSSov3EEjATedhy5SKezMbMQqRa67NOoF4WYu+PDbmCqZxgaY4m?=
 =?us-ascii?Q?ri1yb/p/Ih//DWbib6ePlgzqlQeXr6IorAdAJdnLQw/RfLFpm/ROHiRt1rZI?=
 =?us-ascii?Q?ougkAZXfJcbuD21QfadxXLCJbKYvefvQ1tivlLCuj7Pi72m1hD7D7KlHezC6?=
 =?us-ascii?Q?W8n+WJhzYVdRyQtAQpKXEu2qgzH1?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f25b79e2-630d-4262-100c-08df66bac0b1
X-MS-Exchange-CrossTenant-AuthSource: LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 21:20:39.3967
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR84MB3808

input_close_device() currently calls synchronize_rcu() when handle->open
drops to zero, and the error path of input_open_device() calls
synchronize_rcu() unconditionally after handle->open--, to ensure no
in-flight input_pass_values() call is still delivering events through
the handle.

Because input_pass_values() always runs under dev->event_lock (enforced
by lockdep_assert_held(&dev->event_lock)) and is the sole caller of
handle->handle_events(), updating handle->open under dev->event_lock in
both input_open_device() and input_close_device() provides the same
exclusion synchronously without waiting for an RCU grace period, and
aligns handle->open locking with input_disconnect_device() and
input_pass_values() (eliminating KCSAN data races on handle->open).

On CONFIG_HZ=250 PREEMPT_RCU kernels this avoids a 10-30 ms stall on
every final close of an idle /dev/input/* node, which adds up to
hundreds of milliseconds when applications such as SDL or Wine probe
input devices at startup.

Tooling note: Investigated, drafted, and QEMU-tested with AI
assistance (Antigravity).

Signed-off-by: Perry Dale <techluddite@outlook.com>
---
 drivers/input/input.c | 27 ++++++++++++++-------------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/drivers/input/input.c b/drivers/input/input.c
index a5af72836fba..5fd3702e80db 100644
--- a/drivers/input/input.c
+++ b/drivers/input/input.c
@@ -653,17 +653,19 @@ int input_open_device(struct input_handle *handle)
 		if (dev->going_away)
 			return -ENODEV;
 
-		handle->open++;
+		scoped_guard(spinlock_irq, &dev->event_lock)
+			handle->open++;
 
 		if (!handle->handler->passive_observer) {
 			error = input_start_device(dev);
 			if (error) {
-				handle->open--;
 				/*
-				 * Make sure we are not delivering any more
-				 * events through this handle.
+				 * Synchronize with input_pass_values() (which
+				 * runs under dev->event_lock) so no more events
+				 * are delivered through this handle.
 				 */
-				synchronize_rcu();
+				scoped_guard(spinlock_irq, &dev->event_lock)
+					handle->open--;
 				return error;
 			}
 		}
@@ -719,14 +721,13 @@ void input_close_device(struct input_handle *handle)
 		}
 	}
 
-	if (!--handle->open) {
-		/*
-		 * synchronize_rcu() makes sure that input_pass_values()
-		 * completed and that no more input events are delivered
-		 * through this handle
-		 */
-		synchronize_rcu();
-	}
+	/*
+	 * Synchronize with input_pass_values() (which runs under
+	 * dev->event_lock) so that once handle->open reaches 0 no more
+	 * input events are delivered through this handle.
+	 */
+	scoped_guard(spinlock_irq, &dev->event_lock)
+		handle->open--;
 }
 EXPORT_SYMBOL(input_close_device);
 
-- 
2.56.1

