Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796898889;
	b=btZM4mCUVHhXZAmxCcl5O9KPdsbBPJffTH3E1lnPdzDs8SqDzpfnL4iYvejGlkTEurLI
	 PHaM5UvriZtRYDm8qCYzZ9Hgnh6De8WJntVTwlHuKbxL30vjwDQkDpNvVU1nKH8a0NgJ+
	 GQB8+wsRTQZxaGB+q3retPfH8JQRT9h6sQr9x9MPrVkqXvXqaKvI1FEbJcNZsMPDAQG68
	 JXqJruHuDYN6omArz5nfhFj9n1iFIm1l9ZKqC82bsmcc8WCZXJ0f8kuSkI2BcN63hSw+H
	 F9xeoGM7/xnn/uEE6VAVJoye/YygLLJ6XnX9ik3A7N0tuHoojLKbZQ+2VoU/eyjfH3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898889;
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
	bh=4Yk/+rLUnlvxejpY5Yz8SifKcvpn5l3kWawTOVm765U=;
	b=heIZ7Yatmg+ZVdkOsPDK7OgZgjnZYEEUyqt5TVh0HWo+LcYIxIIptEwqQ16Z6aRBpqwK
	 MI+PDuOo/s2yTcrRztWihx5gYO2KNhf6tgRJh/SK8J0i0SUKKCgoFmkxe2VenaNq+tLQy
	 q1nvix0JQ6uNA6iRS73M1C2keVwAIqPQkP+m0LMMc0bJmN5qLry79sq+1HPXA5h9/QSVn
	 FfUEnd8H6uPdkGNFKY42LWvgs7MMgSQPkfp6ZwUypwPCWzluOKCDcC3NAB0GI7BuRdI4q
	 77Q4ZBUgahoyZW+Nr8+PWzFDtBmzcQBcAysVIsfBugjXle0Wvf9Zphgp5KMKTl8UtuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NuRjcZzC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.11
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011011.outbound.protection.outlook.com [52.101.52.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01BB5606A686;
	Thu, 10 Dec 2026 10:34:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01BB5606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NuRjcZzC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H1bbx/l6tUmAU8AF7446Hn7Vl+mdwu3PLUO2l8SiXBEmJcsjVcDbKMt9qGqJQEjVpbXrzPv2Km/N03BpT04Lsbe2ApmnUzOUhHcw+6TPrXLJRFj/2JHyELh9D9/q430sPAaEDJFWn10UDvNlCph7K1DuepNh1x8AWVHSuAjUXIHVGqH5Vyu3t9BM82HcBRQ/+wLQuh16qrevpVfVqt3ldsC5FcTbcUZYnhHwArzDdHvKS/sN6NB7NgsnX+77i/3Zw81EJHfsMARUssjRoJEq5ZJ7lmbeAdhEaDot/+3q5/WHF4KTlQkswrlfYJv1JDVgildVNcBGT8MEV/TJ/vvC/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4Yk/+rLUnlvxejpY5Yz8SifKcvpn5l3kWawTOVm765U=;
 b=RpWPkw9iSTwISdKvYmoxD5BEETcF7+RVQkLpA91prQJ1fK0e61/dnU3Is6ISgkbnV8lj8jiy69VIZM3LaKSoSYfrtSIV1mISYI2goszJ3Do9rUAK7ME261IcW8MH9FMYMZd8vBNZhk3tI6MFa5btfmDNnt3IixSNfXkXiyPLRf30ol5ewMJXWCO1WP0thexIE7oVX8b+Vwv1tbaKzrcVqVPdshqKz9K/zNgP9wqauJLn4BlgkhE6JvTd4/3qFyO+gMIf397Y2dMz77BRZLy0Dw5PabQYDYtK6jNlr5lOECZrlNMFbDHGewT6Ye9uwjBSTroF5vK9KxtVe8bG15LeVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4Yk/+rLUnlvxejpY5Yz8SifKcvpn5l3kWawTOVm765U=;
 b=NuRjcZzCJfKWvt0i1Pp0F7irf1gVKr29sPEB5B57oq5+OCJw58D2KQB5xujs3C2IQUdlR1EiPeBuHZt9ZOE2Frv1R5UfR3g7ME6Y6f1JQ4N8jYV/l27puOvMZZ+2BXryf6AJykBnKtWqDtF/OrQrpXeA3Vj17xuvhEC91PrPGpECjsqyp75GStSuHfk/v9OP3DlHpFH2i7R3bDNGEELlIS7TKk2GXSE/e/sD42LUlpszATUSJnHw2RVCL7f0CrhgE+TdV2k0Evb4kKq9eL2R192/i2M5fH/SxNp8dfpmk0FhDJizyIPxCe5/Lf9VzipH1SfANovjY8Um6/XI995Y8g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by CH4PR12MB164784.namprd12.prod.outlook.com (2603:10b6:610:522::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 10:34:43 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%3]) with mapi id 15.21.0688.011; Thu, 10 Dec 2026
 10:34:43 +0000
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
Subject: [PATCH v2 6/6] leds: multicolor: Update brightness when reading multi_intensity
Date: Thu, 10 Dec 2026 11:34:11 +0100
Message-ID: <20261210-leds-unregister-v2-6-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210-leds-unregister-v2-0-aambrozewicz@nvidia.com>
References: <20261210-leds-unregister-v2-0-aambrozewicz@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TLZP290CA0008.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::20) To PH7PR12MB5974.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB5974:EE_|CH4PR12MB164784:EE_
X-MS-Office365-Filtering-Correlation-Id: 29323ed0-7bd6-4ab8-9778-08df56a93409
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|23010399003|376014|1800799024|366016|261022105027099003|261026140227099003|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261021121427099003|261026121527099003|18002099003|22082099003|11063799006|5023799004|6133799003;
X-Microsoft-Antispam-Message-Info:
	rnBoV+mp91Z4GS3Iy0EITHNdl+UitJceEQ9dQSHX9yzd88WTyDMRcbo6m3/whxH7MyvZ9cE0JVZAnjYGfwRxMyyNThQfKjuhJrTr/b+8/uI84OYm0QfAS66TDbTfSO1CwYpoFvwd++Kf47ciDrPwiGxVoPIlQczFWTrktSZ+odMpi+mQhCIh/wxa4qnjuprzAtZKC9VBz5QcnnTa2inIEvkjxAEYGljd1pIQ4kI1QO4RgXDWU99GFXQ2wP1gpJ5xecUcvjrzTmmYvCAAgYYqhw+5RVyoOaHjRTYO2XNiwBO2JEdRq3Wf9Zlfw1FCVGEujSp9u+otdg2rOUW8MZhq3y+stNdmwAoSci9hStiPGBeXPfBY+VzcVAP8yQ5Zh+vhjyF0+MXDwYYxiZutLUNgw8QjD7oiU6sduEz6PAeAeayUHRbmuLrHtpeGU61tCK4hypOIjGEKO3bDLVMbXQCcbrUE1KWha82U17j2eDSCcul2WYfl39ERUqBU7YnhiMZc3xbeAUcUBFLBoNL3EwGO6/ccU4EFXsv1QetJbZl2BXwXNY4yGpsyUQ3GujXW0A7awggXdpq9MebNcex2DKSZQg446y5dpz2S8XBOsxIHhMWZ7h2+/tbWn8OG4H/ZmNhB5BxhJjXlKtAT2j1Cjush0UMxK14qNTqiZJoyF0RTw5A=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(376014)(1800799024)(366016)(261022105027099003)(261026140227099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261021121427099003)(261026121527099003)(18002099003)(22082099003)(11063799006)(5023799004)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?C5OcOPctm5YKAQU9UGl+/bhTdZxYnocg0X//en3TbJX3pi2zZe3VESk4GnOf?=
 =?us-ascii?Q?rFcbdThql9MUnULiNM6HPYpGXOCXctQERh1geUBqhqV0YlA1upObAv0Nsj0R?=
 =?us-ascii?Q?yd/lJ103VcCmDCaWcpGxDhGGhwM28oJgUbeM2SicSwJr/U23HIi67L0k6dfm?=
 =?us-ascii?Q?0WrKuUNRD3iwjhM9clpefYkPhAcC0Iuq7662iXQqs8B7ASfRaQLAl0ybztV6?=
 =?us-ascii?Q?w7F7d+YLPycuu17U5m2N4Kd9by00DLkzEDrYnJAJ7BDNisj+mgAFyCuf85jR?=
 =?us-ascii?Q?gsmaNYQjjhzSVrYJzlds8ahyA3PzhKZOd5K8yv0xY6RhWpuqenJLnGydH+Ev?=
 =?us-ascii?Q?o0gNWKw783VJXK1MEFMGxufiTzUFfXolmD+ReNPeqv9h5pthYIM+T9MC77A7?=
 =?us-ascii?Q?l2VpSMJ/Li3BfcsOqlvumjxh2Y3tjGh8KHRAqe36xMVk/NBbJETjKGyyFhz2?=
 =?us-ascii?Q?f4YORzK2kasYXoLO7sBWpLtzpM8QwVrzXTex/HgTvnPe650f8h9c2Wav3jpn?=
 =?us-ascii?Q?bcuGV1CIhR4JpCkRRNgE1o7zF6pJTYGIKcdhjp6EhReN1S//CH7ZnCxEzPeE?=
 =?us-ascii?Q?BEbK0rTb6iPaInpRX/+yjGK+QyeuZV8nwDXpo5wbhvlAeT8wyCYjD7TGoK5C?=
 =?us-ascii?Q?R/PGQzYno3OIw7A1nR/VF0zhJ8BPmTigYZez0PNsuEQabJiy+aiG1kAEFFT5?=
 =?us-ascii?Q?Rf1CgWZdGjSa4B5JChT738lSczTORdsXm2O0tjvc/gqdsf/4ogH+VgfblyAc?=
 =?us-ascii?Q?/jrthHNUxi3JtvHJxheBrJrr+F/ARhT7dxClFdpOL0d+El8bTuEm8sLVkbit?=
 =?us-ascii?Q?qAPRplZyo944rTFHMtSZ1yZvGeqz9VR7aH0oulLTiWOkrEFGSbze35jIOd95?=
 =?us-ascii?Q?Unx1R8ua1fAYEQGpf26d2E3A3VG8Q3sGmGiK2JiCQXVk/sml1YnhU+rOSewR?=
 =?us-ascii?Q?jyNDNRsAO/CrWONzgkS7Yn6L0047T4Ju+HcvacD6u3e2q5DWyQX0RvW+zwjw?=
 =?us-ascii?Q?f1mpAIH4N5nS2vy4B54bE9ksEUavAnmchtWJyfJSUwyWsRLyZt+s+wsXdQKi?=
 =?us-ascii?Q?Z9QisRWDSTBdRQTgJNnajh9c8SuXpvzgzL5z+M10NdBxnjGo/JdMlBFYLtko?=
 =?us-ascii?Q?Z8+P+JY5vBg0/0e0NGaKjhMlmDFbeY8w5Sc89H6p8jeCEy3ZBcm+qypb72ZJ?=
 =?us-ascii?Q?8HR6mKhPY2ehvbfZV4CULyfGHia3li8lbn3JmdlYTt0BTgszo7OweGSOXUts?=
 =?us-ascii?Q?94Irm96zuukBTiiVg1HXYSHSa5/gJ0EQ5Y9y1kxtrwgG9phxLYlpgoNOLcXJ?=
 =?us-ascii?Q?PopqrU3YKecZx35iwfNkObD2iwn4IpEIbu/VEwCz3/0w6rYSK5224UWy47JE?=
 =?us-ascii?Q?+8cF2UkpmXrPqpDbMp0fqU0aknkWIZWP6KPtOPyZL6mmnb1RCnCqtivEzZJp?=
 =?us-ascii?Q?JMtD+UX2M16aJsAZutveXTWS8wBk9SXkLVlT5a7x52zDPaBFvmcVRJxQuHnf?=
 =?us-ascii?Q?jT7+qvC88WNyq/x1Anh94tO8N78aMYZFAzMgqS+5sdWdNn0I/jm2A0T8A54/?=
 =?us-ascii?Q?9N22xyzhbBDjaFaJ6o2En1D/GBsR4AkLdJfVj81uX9IazqokaxS5BN4JD+Nz?=
 =?us-ascii?Q?Nlocc0JCcm77tZnjsdOXelcwKPvJBFEtiKoECjQMY5B5YdkexSotRjTZXs1K?=
 =?us-ascii?Q?Tw2z206Qz9OzmQFjRGx/vFyMxkXW9qnwI9WPeXK73YVRJ3VM9Kvi2QvaI9Qk?=
 =?us-ascii?Q?wQnpMeNmaQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 29323ed0-7bd6-4ab8-9778-08df56a93409
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 10:34:43.4703
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oNHJ3/oqODc2/SF3Zj0VgU/vrcdCgzB4oQRpw67PTPYHGpwHAT5q570PY8UWM4pMoMMlIJljifJ+lxHuTfGKRg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR12MB164784

From: Rong Zhang <i@rong.moe>

Reading multi_intensity does not call led_update_brightness(), causing
a lot of drivers to have to directly manipulate subled_info[].intensity
on event without any proper serialization, rather than caching the event
and deferring the update to the brightness_get() callback (or querying
the hardware in the said callback).

Note that writing to the attribute goes through led_set_brightness(), so
the divergence between the show and store callbacks is quite confusing
and inconvenient.

By calling led_update_brightness() on read, drivers can stop
manipulating subled_info[].intensity and get rid of race conditions.

Signed-off-by: Rong Zhang <i@rong.moe>
Signed-off-by: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
---
 drivers/leds/led-class-multicolor.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/leds/led-class-multicolor.c b/drivers/leds/led-class-multicolor.c
index 040197d26401..1010b2e58bab 100644
--- a/drivers/leds/led-class-multicolor.c
+++ b/drivers/leds/led-class-multicolor.c
@@ -115,6 +115,10 @@ static ssize_t multi_intensity_show(struct device *dev,
 	int len = 0;
 	int i;
 
+	guard(mutex)(&led_cdev->led_access);
+
+	led_update_brightness(led_cdev);
+
 	for (i = 0; i < mcled_cdev->num_colors; i++)
 		len += sysfs_emit_at(buf, len, "%u ", mcled_cdev->subled_info[i].intensity);
 
-- 
2.43.0

