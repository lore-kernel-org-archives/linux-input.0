Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796652283;
	b=U/JG6cj83g93kJbkE26xa4m4qiaKLuxHhqmx9ELEpOMx12Bgz0bubw5hu1qO548OoARl
	 u0BUZ1ijjk+X7UvbNTlFkNuS1fLNF/vV7GkGGherY6WVNrXXqsS1I6MFbf6D7ZJKoApzQ
	 7VcPVl0OdhUJBgH7QODIpdpWCTvNVcQ0wHB6wk1dR3GTgW669Ucyb19U4PE4d+4fo//Lh
	 Bbh14biCTtHdZI/APd0MMWVGuYULEWqDW+PKCwBBNPr0fyfoiCL69Ay8gY5BbcfUv+aG+
	 GcA0c7RkvYvDe9GSXEUrDHldbQpSYuTbrLm0E52a8qiLA6oSz0mD9+T1baVT82LkckA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652283;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=titXRTOKTPr50gcAr9kWJRdhaapJ2ONIZbQkXl/+7FQ=;
	b=VM7endWBGa6inAqKyMjqaaXuHZg3b32p0f+mqsDVGqTacWpDRE/MJi6fy+MfxoVO9Hj/
	 6Rk3cgD9zMyx0fdj9hby/wiSuyNiwnFEfPNR/OSvQ/3zgA64C5E0F/mIwnr4YDuA21Z2L
	 raSDVnqMO6oYSyFDgs+OAayWwbfBlHoCVqrwBLnfdxpZIG8p8cFdlRiHJAkveZIjHm7A1
	 r00YfzYMbfFhmYixli82MvLyOlAbvqN/TIDPXvVUWk1vn9MX4+8V7XL3LUI0j+LgKNrf8
	 WHpqSBB4fwIFzwGk0LHV8bkeeza9j6EFQ9sZoOIFefB52TyIbCkNapmgC+LHh6pTDqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="JCgirVs/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.57
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012057.outbound.protection.outlook.com [52.101.53.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F267B606A322;
	Mon,  7 Dec 2026 14:04:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F267B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JCgirVs/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OKQQg6NsypmMoDirhC/Ghghgfz856x/71FnvY+v/+nWtxOrXn0N4HKIyciYCTEDE+WP1OaiArCM/NFBqEpxE6c6BpMPm1/WEApwwj+UJJ76nrp2rfsg8aAZg0qp1rESiGjo4po5d73UxMuWX2z94VDIuS4qn8zi2yq4z/ol8R0VGiB2Di9rQnnDU3IgfYrh6SwX/H6JzDczq3D6acHaXRxoinquruO1zQc+LR/9HwgtloJ70kK+38K7avpSIrvm4P7f/ASSkBOSUeism8q9itxZg2dmt2CfDEow0jMWpORc8F0RM/tAGnxoqp8Dj+YjHzMfE16rxzY5ieu40gHV2Nw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=titXRTOKTPr50gcAr9kWJRdhaapJ2ONIZbQkXl/+7FQ=;
 b=h9twov18YVPLoF2nfhGmzss9jBCJBFnp8wxPSonUqaS8i0UZeY6kpvpo50egbBVUP1g5uWdLEndrjb3nTUxpxrlFLkKW1LxSeKwg+eKvvdE+plAEJn9YiLfX9/QfMnKbkqDqa8Mgudyui0nTmIKdZqncAcswLCgwtG39VEYaPqjvvg7O6/FFL3YwCftZpHM5u2lZC7wC6cxni1oXQXiB300cUvwrRTdqo2CEjBoE3zDro6mytPJlbUuKM6oECWGCrUsWxTuTgOk6AjG7Dx8fP97cdFaekv/R3EUbgG9FiRAHv2WDGomscXyq5VakozUp+gZDpO0A7x8tj/7wqjQUng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=titXRTOKTPr50gcAr9kWJRdhaapJ2ONIZbQkXl/+7FQ=;
 b=JCgirVs/5V7rdWZu6zV46rC1p2Nih9AoaWf5HO4LSC0wOhlXQYUn0kTv2+nmJ+UN5g/sY9BPjohe/WqBcDHZRIctZPdoFR64vWXb57pQJmHCIGvllyKevjwhnVtvzU/MxA1sm2sfIJGY+ygDhOOnfURS8Scj7UXp9QKcdJzY8aSPjld5RLpp2x0vjDhLi0fNMTAZ6dee07UKXF6qO2C8Js+WnCNbTcfWQ7fKWAP2Z1PgWEFauyPx/M2CQ2iXSF0HrVKaKP/IZq7n9ZrpVTXO99oprJ3/+XEGow2XKFYGnFTvrXKACYIygf9ekREBgrUEUtcTgv/9rMqTHNi9il2nSA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by CH3PR12MB8186.namprd12.prod.outlook.com (2603:10b6:610:129::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 14:04:35 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%3]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 14:04:35 +0000
From: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>,
	Hans de Goede <hansg@kernel.org>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Corentin Chary <corentin.chary@gmail.com>,
	"Luke D. Jones" <luke@ljones.dev>,
	Denis Benato <denis.benato@linux.dev>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	David Lee <david.lee@trailofbits.com>,
	Rong Zhang <i@rong.moe>,
	James Ye <jye836@gmail.com>,
	Armin Wolf <W_Armin@gmx.de>,
	Dominik 'Disconnect3d' Czarnota <dominik.czarnota@trailofbits.com>,
	linux-input@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-leds@vger.kernel.org,
	sashiko-reviews@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 3/3] leds: trigger: Do not attach a trigger to an LED being unregistered
Date: Mon,  7 Dec 2026 15:04:17 +0100
Message-ID: <20261207-leds-unregister-v1-3-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207-leds-unregister-v1-0-aambrozewicz@nvidia.com>
References: <20260709101210.104975-1-david.lee@trailofbits.com> <20260709103011.60FE51F000E9@smtp.kernel.org> <20260723112813.GA3363113@google.com>
 <20261207-leds-unregister-v1-0-aambrozewicz@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL2P290CA0009.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::10) To PH7PR12MB5974.namprd12.prod.outlook.com
 (2603:10b6:510:1d9::19)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5974:EE_|CH3PR12MB8186:EE_
X-MS-Office365-Filtering-Correlation-Id: 2857fc8a-dda2-4832-2a3d-08df546b066f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|7416014|23010399003|366016|11063799006|4143699003|6133799003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261009223027099003|261026121527099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	jtJex8dAl1vkAFG8/Xg1HBrboQESu+nlIIkf68XS6Qr76WBAlqYI4cLujPL0FIUBhLTEtJl0t2DPW7gGuJuIgBr/qG2BiitzWD3QEpl0RpmlU9dKRZoOYQtBzEesqpkbRa0z0pGwhWjC3AsPVEdzS+fFDJ2HRYyrUWN8IGiOzzfYuCgUMj41RtZxe9XBeiiog9bJ2Mukl4mwWEBqFh+XRioJw4GzjvQXYui02L4i1JaP2SHHiLNMKnIasgzSueob41EDoJ1iTIcf0mWU0rwFCRT4WgZ5Utuv7g126tIX+gyP/g9iq9irH6eWVLulWyZBEiN5DALH5us8bvDOpXe9/U0ppyOfsBwCJ0fn4tuBXkhDk1NHmh9uS3AF2PRrc0xdxpiSJwym/ddbL52qRptwhfrZH0tBdRJM5Cx+j/p3xrJdw3keHpH37otD2EZK75gwMbkpQq5j9r4KITSYE8RL/sg8XXdWFz2Vki71FaUXTNLghmeQpqfIkhvWJIATwbYi2NJIvTQ8vyg2GPMivW4JOUrlBDnSyKlcZnC2eCLXgW5DTY2MMYQpI+Yrlq3lZGtAtxIcLkEeVktQ21IZpRqk0kwwBTCImb6tFRhD+fYqicfyyGzcjfeKzJcalIn5ObthhyJEdo/iRkT5RtwTFWDD1eD4DnXHVgWr7+xgrxj8FWk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(7416014)(23010399003)(366016)(11063799006)(4143699003)(6133799003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261009223027099003)(261026121527099003)(261021121427099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?5RYDsr8smTGtAvr8XQy+dwW4LQ8Ijd39PbPxS8NXRkXErSlQ6PJcIAW4zKq2?=
 =?us-ascii?Q?ggAxpSVYI2prwxc7oMiDY7JCKnVpoi2xv9MR/QM4qP81MCEcTbF3GZagIDU9?=
 =?us-ascii?Q?zopDLI207L434pR1sJTllGo6T8cJ8MwrPG8DR/tZmpTnP3q1r8CH+BEb1FZc?=
 =?us-ascii?Q?aGeLS1NbHpSBvqafEAzp96A40K5Pq4Rgsm+8MNoTreF6Ba90vnfVLfCQKeB3?=
 =?us-ascii?Q?e3boYu9M24gmRYjMQ6gHb4xSP3JgsNDL0WwD11lnNF88Dl7gSInNsZJLQD1v?=
 =?us-ascii?Q?UYajR+hHWwiM1COV7QbpMMhVjMbC/Nbtcoq4KgowL+Jwh47QxfoC7NlGxIBp?=
 =?us-ascii?Q?LKHYRKrQrlMVa+y1hC+0C+1pSVXEv1nWf2kBeUtaE+4lIaQ5bPV/Xe5/Or9s?=
 =?us-ascii?Q?yFsdbAVbK+jE1mrx64UV7CFVERdhuVt6zRg3hxrD2pOf0Krvwbgyvtzb6rAg?=
 =?us-ascii?Q?m1UdJb9mzFpp2/MAEr4VNOzAW5onh/5Kahhj3MfrUPaZUYD7Vw2b7kzWG6pB?=
 =?us-ascii?Q?neR9l2zc7qGAPLaTZXMM4Td892ot0wVX0wgau9BTWjIZ4pgLFRypdXpzEsay?=
 =?us-ascii?Q?gPhL6uJBj0sZbd/ILEeMnMo4y2AZJGTwGrplEZPEHORXwXDENlNIYSs5ZMzU?=
 =?us-ascii?Q?cEyDal9LJvV7qhhQuDz3/JCVN9kI9ANNK2J67OvrgIyyAKYZWweU4Lpv+gOZ?=
 =?us-ascii?Q?M1jGyrY4COadOvvza79ZLO4L/UXU2H5AIrRm9Fjo5efCFJZKegWor+eQJK+O?=
 =?us-ascii?Q?pqVlPRraWyZEbSVaK1vAVp4wGhAqwIiES64WkI0qbK+LTDoFtuEBMLgKgaGj?=
 =?us-ascii?Q?1oiOBPZ0C72jd7w0haXMua9NGeC5Xlo9CtZKKRQBwDtr3d82MtrAC2f1+bY0?=
 =?us-ascii?Q?+Sy9oT48r/lbjm4fYRzn57JrQTVUZqqVqdtI6hV0li7PjTy9ZcCMwxclYJUf?=
 =?us-ascii?Q?wxbn9orGvgq8VAPBgYQ3T8fcPk1fsUBAnmzQyHDaxvvSF/jsFFCseJ8W+9/P?=
 =?us-ascii?Q?JvcJk0hp0nwnZdWWFLnIf9D5wsQQFVTxbZHLwtWCsRdU4GdH9qUwe6dKVu7t?=
 =?us-ascii?Q?HWBhKeMUD7iJ+1yJHd/x95L+pEuo4oFVvSAupBySc3vTgMI9Aobjv+kppx6E?=
 =?us-ascii?Q?ExWg245eGweyksn9AF0uVk6Vbi7nEwaaBKGqri5ip+H7Itxa8gGVvL+gSrMj?=
 =?us-ascii?Q?MlAbgpUx8HgehLHEyS7/h0aFRdNfyMjqta/hBuvK5RxV9DDL+vvoD6QWmrWX?=
 =?us-ascii?Q?GocQhgVLM9yX6+ksRG0LZh2Ts30iHVnHOB1KJcOIQTpxQ0llyH982P3vlZ6Q?=
 =?us-ascii?Q?8GcZRwOO8obpLSRzVczUHkbjrMwVZUs4BThGj4DMcriEuMDI3tdxZfgzxcZf?=
 =?us-ascii?Q?YtVaMJaKwNqgiYDWMoKvXKX10msj4KSPM6ozV790PXH01Wm5kM8kKyHl5b7c?=
 =?us-ascii?Q?neC90YB0cnL9sRI5LxRnB59JhPcp9iudPtqx5xNJy64ejS4YOymgg2BmP2uT?=
 =?us-ascii?Q?pw/94aaK1vI0GNCZtbYc14RR11Ln/kqLlgziPITnNNbfbn6WqnvsEUEv4TGM?=
 =?us-ascii?Q?LOil0T+OZfKALOUA2yzNrNR9sKj8FqZwSZEURxWpuVo1X/9QepO1iUbdcVbR?=
 =?us-ascii?Q?0RumCR5hER2xGVRbelITvjtXo6LReoOtfcpAjc46xDIB6YGtNx1vSKpgen4D?=
 =?us-ascii?Q?ZtJUJ5pNf9A0lFCILDBJhG/8lS4UT8yt09aIxo5iMTYDHJs/BOVHd3B6DMwy?=
 =?us-ascii?Q?enPIY9Zviw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2857fc8a-dda2-4832-2a3d-08df546b066f
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 14:04:35.7608
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mA/HUD1X4MHEiz2AToJajZSLnL6NREoLUTk7YsPod8TaqrlHXMZcwOLH99R5TSM8RJhwpcmf6pdzNm3aL5MSIA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8186

Registering a trigger can attach it to an LED on leds_list with a
matching default. led_classdev_unregister() removes the LED's trigger
before taking it off leds_list, so a trigger registered in between is
attached to an LED about to be freed and never detached.

Refuse a non-NULL trigger in __led_trigger_set() with -ENODEV once
LED_UNREGISTERING is set. Callers hold trigger_lock, under which
led_classdev_unregister() sets the flag before removing the trigger, so
an earlier attach is removed there and a later one refused. Also clear
LED_INIT_DEFAULT_TRIGGER, which led_match_default_trigger() set, so a
re-registered LED does not pass it to a later activate().

This patch depends on patch 1 of this series. Before v7.4, apply only
after a backport of "leds: class: Refuse sysfs writes once unregistration
has started" setting LED_UNREGISTERING under led_access and trigger_lock
before removing the trigger, and clearing it on registration.

Rong Zhang's series had this check [1], dropped before merging.

In QEMU on a v7.4-rc1 based tree, unbinding a test driver while loading
and unloading its LEDs' default trigger module gave 1533 KASAN reports in
300 cycles; none with this series.

Fixes: c3bc9956ec52 ("[PATCH] LED: add LED trigger tupport")
Cc: stable@vger.kernel.org # see patch description, needs "leds: class: Refuse sysfs writes once unregistration has started"
Suggested-by: Rong Zhang <i@rong.moe>
Link: https://lore.kernel.org/linux-leds/20260821-leds-trigger-hw-changed-v5-8-3e00d6c4a936@rong.moe/ [1]
Signed-off-by: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
---
 drivers/leds/led-triggers.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/leds/led-triggers.c b/drivers/leds/led-triggers.c
index f16603b5ff4..8cd85f7ebca 100644
--- a/drivers/leds/led-triggers.c
+++ b/drivers/leds/led-triggers.c
@@ -245,6 +245,13 @@ static int __led_trigger_set(struct led_classdev *led_cdev, struct led_trigger *
 	const char *name;
 	int ret;
 
+	/* A trigger attached while unregistering could outlive the LED. */
+	if (trig && (led_cdev->flags & LED_UNREGISTERING)) {
+		/* No activate() will consume it. */
+		led_cdev->flags &= ~LED_INIT_DEFAULT_TRIGGER;
+		return -ENODEV;
+	}
+
 	if (!led_cdev->trigger && !trig)
 		return 0;
 
-- 
2.43.0

