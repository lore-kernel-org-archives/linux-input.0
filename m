Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796898878;
	b=0kRZzWr59Y9xaWFEY3uZGxUktShUw/X/INJsuU3+PqnYdbHJS/JYEC6ZhNvWINYqGkSD
	 eKU5qvlV5fo7LQABc+eH3srOjR64glckQPnFE4jstjaA0BdSeH044QekwGhpEsOl7AFi+
	 WsKZiuOedwiiX8sWbFj77c5NBiNerDL6Cp/8daKf9xVbJDT9eb12qL81Ytt0u+Y+WmNkY
	 7mMzW3tLZJyhCjQeSety8XNK40Z6vrOs7tnIVvVQfo6FuSPYZIl8aGiI8Y83sXqncEJMR
	 ipg8tpvX8CsKVl1Yu3ZhqGNzRMMzXQ9sZzDjcXB0xIDndlkZcmLimEoWTuPJLqHFnIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898878;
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
	bh=OHqVYb1lR3uEMatEsdbm1JzgihG8ApDbn1DlfBJTQvI=;
	b=UOxJwBHQHSUY2yuXlBT631wPkTfm8lL595jE8itKT7yHMNH0QSGfat/cwJwVTgNGlIz1
	 SdK6t8cl0F8DuZdqaP34flHkRPD3yGpV5Rg5f1F4iZUKxybnxQ54CN8T71gMlfor4Mw2Z
	 WC0fl+HMoDY7vHGfhJVmClkhvk5skjFcOVaR9KwBds6b+PR4G9JejsqratA0VSsVcKSq9
	 2MPPh9CCr4fzLbb933XNop5DfwNK0C30qekBDz7n/yIxw6QjmmCFO/Zktt/V80Hw/69xq
	 aJSTXCmBL9ZcIzDLzb/uwz7hBpY0N9e40fYkbWTaw0ZqTrusDYZgu693W2ONIBw0nOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dwoQ6EEt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.41
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011041.outbound.protection.outlook.com [52.101.57.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE11606A6A4;
	Thu, 10 Dec 2026 10:34:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AE11606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dwoQ6EEt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tq2qA6dA8VioxDOtMR6MNLXpGNAHgIZimd419Nf058N4h4MI7uJLhLmzh4HxxNDIlpaMxgFqsiz0dp6jBG1fh3gK3dC4vkYJ01QnxypaLahmGj2bxVK2STMzzS/LghGMBqVXdJNxCXUlLdhalj/W2ApxLYZP6ulYJefVdp5aEKvZYxwF4/jkuDn+bxaGymcUKe7lIxt1gadgLhD4ko6zlJrBSa1dTusNs0+pZKFarVDrJdXMBHPtx2t4QwSLOYUhnTaS9rn26wxsTnjj68azlXael76yOhTl3f6fznHmRcjWPfMBEL9AzzL8/HHxleA3wXPKv2n1NSUjCHVFBWBUjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OHqVYb1lR3uEMatEsdbm1JzgihG8ApDbn1DlfBJTQvI=;
 b=REShdRgVum/YQI0CYXUCVPAFp+3KI859CkGArTmHpBciKjSMZKE9uzvaMicVe1J7qxpBH6X8RAF/sIOkKsnnwDYshO0mpIlviJVqs+laU6beVTRqIcA8jVMpKU8Xk+uMXR4pOfYKuYj1/K60ND3SwBHSGMuTwCzNn68Xy5H75tr87AEXVFPj5QXFrzSCh1MNiecOcuZHuH6V4Ewv5aSTspTp0KvEcWptqvw7RRt4tEeWZntaYi1n/ad8jgueffA6r5/08s/xt+q6u8JBU9EqTrww0AuvSBG/X9R/GYVLgJT5eA0FJOV9JQYXeJA1X2Gs3Gim5nOFHHCo5zGIRzygIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OHqVYb1lR3uEMatEsdbm1JzgihG8ApDbn1DlfBJTQvI=;
 b=dwoQ6EEtBuOy5RU4u3DZ92LzkF6XAtGu5efq6vFQddLKhZUb3lmWY9/cPcy/siLjT9TS7ELs//hYuvfeyt9xIwK/Vemn8WbDjbo+hHLdAts18ft8HTJ6rL55qRIPUt5dszaR5Vd8fUJqcOwlR/cwd1m3B6fYivt8A5rMW3hQq9ASNwPADd5G06tIXZPFdN6tCF12e5PVVpJ70L02aduUyW5vX4h8gBu9PPArb7jByS3Bion9gzp0sesyoIWvGJ27AfeT2ER/5/OeH9KkL7njJd/Hk/fisgAABbJSdRJNZO3RafH5v+s6Bmck8ZOk7GsIK7+Pb6c+N4FS95rK+jWzcQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by CH4PR12MB164784.namprd12.prod.outlook.com (2603:10b6:610:522::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 10:34:32 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%3]) with mapi id 15.21.0688.011; Thu, 10 Dec 2026
 10:34:32 +0000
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
Subject: [PATCH v2 4/6] leds: multicolor: Refuse multi_intensity writes while sysfs is disabled
Date: Thu, 10 Dec 2026 11:34:09 +0100
Message-ID: <20261210-leds-unregister-v2-4-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210-leds-unregister-v2-0-aambrozewicz@nvidia.com>
References: <20261210-leds-unregister-v2-0-aambrozewicz@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TLZP290CA0009.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::18) To PH7PR12MB5974.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: d1e65956-ed41-47f2-40c5-08df56a92db5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|23010399003|376014|1800799024|366016|261022105027099003|261026140227099003|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261021121427099003|261026121527099003|261022075727099003|18002099003|22082099003|11063799006|5023799004|6133799003;
X-Microsoft-Antispam-Message-Info:
	RORZItcUn1isWqzzzzBzVkSK2unWbrqLqOAdXdVFzVZKUiBfzIUKP1FZjmTsUwZ76ZXwDL+nvlYgdtvQC4nXhO2nftN4HaZ/07eUyrtUXr4re6zIccmF30O6kmDlphgL6ve+grF5wh08RXbqafAx0clBfYehYl/gj6S+PkZAQYG2TLsiiS4l7o6fodJ3TdHDLjvBY5TRGCqUV3mFcZYHjUDpRnNIbdQJmP7aB0IvobAoSZdeU6RcFVGS4bfV/RJjWNtthWmsh+HUNo2XoOS0GjAtc3f2vFOln9Yu4EnyBQtnhYMgiau3xoWDGltYtsmWhU3kYJAPwP5SsGReKqpx1siljFKFD25GbDMmadJmciiVbGKh/mERysF6G3cZl37Q3llM3R/4I9RfC3OgOC44i1QzbMzlKiK/Vu2rKBQ5kLljLOT8Xf2jFKpmLAOfJbqhMzRZw+C7SjcHVVG0kXLQCJLW4YNftDUdCOqd/UmY4/Bv0i1WA4zQ+VdcGXOznpY0ncXBx0Qy+bfXIHVrkzwPf6yrHreD7Nsc//+Mnfueckzy2r1uvPAS8GvOn1hkc4leH2TPaf6+LuQH5z1HrCDYNKq70M0Zszp3HD3rheSmoa9CvELpGkVBOKZC3X7Zv3fGcNgtusBTmj5j3B1anmO/6YnDgdeDdnmSdiZEqTyKtiI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(376014)(1800799024)(366016)(261022105027099003)(261026140227099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261021121427099003)(261026121527099003)(261022075727099003)(18002099003)(22082099003)(11063799006)(5023799004)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?oyh5dVaD0aNVNhB7x8byCOzDv6ufpRqh++wsjbK/+tnFwT/t9mRveztoi41s?=
 =?us-ascii?Q?wSyF+mpwZSla8P5FGFvyacN6FuVTKPWH2TNje6iym9wgijdtKGLsvj/5daly?=
 =?us-ascii?Q?tK2DyiWFsaePdFmlhYEbAKqaiKe21TWpbgnZSQ6km1LGJHZYNlTnTqBVOh2S?=
 =?us-ascii?Q?/qJd2W+Jx7TaMNFI//xKc7TDLX/3Yr/0yFb/2PENWT9HqIVZLEB6T6uRkCAM?=
 =?us-ascii?Q?mTkSi07UufTrwvb29n4TEeMOCxczoii5DXGvJAVQ7GHK+wTjtelq1ryxvn0z?=
 =?us-ascii?Q?c+iEth+shlS9mXaZSXU3LZJuAki9s702XX5QGLGKSS9s2rAz7WM/VzhYh2fT?=
 =?us-ascii?Q?5oAqdCpviAub+1jdk9oblaAATB+uKBpjYybYUjgMlQfodG1DIBK7jOyM6cVe?=
 =?us-ascii?Q?rTZC6ycdT+Cq4dDOR5RZwrP9xIjH7ey+Qlg3Z+KksXr/3uJQL+ZhW5A40r20?=
 =?us-ascii?Q?M2o77R7YyQnyUNdXshLjzwkDIsx8lkPD4q5GmGRiRefvWjVkVCWXM6ZYXjko?=
 =?us-ascii?Q?pf7XFPBP3fGCqfXyqNchcAF7UGGLH7GctPXA9jC5DJpoPP/dA5adxLI3Xq/1?=
 =?us-ascii?Q?0AJmgmD9ydZYiH6K6mTCNk6ESvIYSqEB+0AY5COQTfG69vydE/hUplCKNACR?=
 =?us-ascii?Q?nLa/vLKmrb1N2oocHPrKxL3vyl/XicEzVnw1LSiWoIFgtRJODPvZELo5vZ53?=
 =?us-ascii?Q?IgpD/2SSBACXzMCkuffmtX1AZBiW7k2tv13d2uKG7B2teN28WmuBclyu9XFU?=
 =?us-ascii?Q?eWkiLnDU0aTJJcS6xTMmO4tHBnsxPJ4xzDLjhYDuzGLPmn74sQDDvYBWHskk?=
 =?us-ascii?Q?NqS4l1Jtq3zAI94Ac4aLuJ3Hg8ULsqDvjSiDfMNlsiv7dYVxdoP/LYS6iUZh?=
 =?us-ascii?Q?miqNlChGhT4w0K9Oh/tuECLrK056r/RSFI1dEnkG3AaNCgDXZWJQgM65LVPN?=
 =?us-ascii?Q?y6+TstVTQTi1rbIYfjJS0/+U8TKpopFkCX8Qyc2Rly4NA+cJVWDnDk4qevaw?=
 =?us-ascii?Q?Qn86n0r+r8QDdoiRQ2myO7RSC2POc5yd3GsSqRjQswxTzwqfHDxwurjOgEoG?=
 =?us-ascii?Q?lDBLp2Zg3isa6nVonKPr/s9DPXizMuQCZFQzb4wM3xgaeMD9K+NziYCii1ks?=
 =?us-ascii?Q?WcuyJlXg3+Sp0b/y7s0WVc4uAK5gj4i4UVsKnvtNpL02Wf3XprRevhQgh1Ms?=
 =?us-ascii?Q?NbLRyctKkwG5D4pTgAh0mc4yKzXwJ/aSjnkqoddKl3yg2yX6XRPmhlys7BgV?=
 =?us-ascii?Q?aq7uxSQBZGc3Q2+ZJQsk7vDZHyJGl/mvZ890tU+TURfUjnLf6ZfmEpGEB+0y?=
 =?us-ascii?Q?vEtMpzRqLaAK3e35Js0sFlbJ39TepE8k5MMGzN3h7zNnK7DYCviKQiFpf2Ci?=
 =?us-ascii?Q?Siq/kXfGFZfd6gxqCaVIxmjvC9+jz/kgH1Uc/NXzuJ9gnbHe7RJW0PeYkUUc?=
 =?us-ascii?Q?XO+lWh35aIEV4uIPWOvUrX+L+SjMG2ZQxoN41TJ/PrKiTRyG0DfbHFaEsSJw?=
 =?us-ascii?Q?fMEch8aTtgx9uvOVMXPwTmuugXiqDMN3N5re+N1gHd5EgQ6C4vNo9/5Qu2L9?=
 =?us-ascii?Q?myYxd+WzhJBQRGebyqQTs8XGmIAHdeGCqHOg0sJywdrRMGzCBs3I05YZWrfE?=
 =?us-ascii?Q?Mc2hdzd3nwYCVgv9ImfVN1QxNJamIOAHvPL8SvIRMOylIhfyWtmvmUyddltS?=
 =?us-ascii?Q?eUbSipZx4FN2qXW0gBJJQZnoVJShDBNxdmVhUE+9Q3kllROJHlz7Hpx+bVUj?=
 =?us-ascii?Q?kA1DxGvUtQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d1e65956-ed41-47f2-40c5-08df56a92db5
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 10:34:32.8719
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: v4d0/JEYuYx2AFJguZ9BXMcrn4hZsiQPzkOhF7U30A6WjcjnxCQV3DMywt+/GbOXWGccovBMbAtg6w3GglSrQw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR12MB164784

multi_intensity_store() takes led_access but, unlike the brightness and
trigger stores, never checks led_sysfs_is_disabled(). It ends in
led_set_brightness(), which queues set_brightness_work for an LED with
brightness_set_blocking(), so a write that races led_classdev_unregister()
can still leave the work queued against an LED its driver is about to
free. It also ignores led_sysfs_disable().

Refuse the write with -EBUSY, as the other LED class stores do. This
patch depends on patch 3 of this series, "leds: multicolor: Adopt guard()
for mutex", for the plain return, and for the unregistration case on
patch 1, "leds: class: Refuse sysfs writes once unregistration has
started".

Sashiko found this in a review of an earlier fix [1]; it was reproduced
with an AI coding assistant (Claude).

Fixes: 55d5d3b46b08 ("leds: multicolor: Introduce a multicolor class definition")
Cc: stable@vger.kernel.org # see patch description, needs "leds: multicolor: Adopt guard() for mutex"; the unregistration case also needs "leds: class: Refuse sysfs writes once unregistration has started"
Link: https://lore.kernel.org/linux-leds/20260709103011.60FE51F000E9@smtp.kernel.org/ [1]
Reviewed-by: Rong Zhang <i@rong.moe>
Signed-off-by: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
---
 drivers/leds/led-class-multicolor.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/leds/led-class-multicolor.c b/drivers/leds/led-class-multicolor.c
index d33e618e43e7..a1286ce55918 100644
--- a/drivers/leds/led-class-multicolor.c
+++ b/drivers/leds/led-class-multicolor.c
@@ -81,6 +81,8 @@ static ssize_t multi_intensity_store(struct device *dev,
 	ssize_t ret;
 
 	guard(mutex)(&led_cdev->led_access);
+	if (led_sysfs_is_disabled(led_cdev))
+		return -EBUSY;
 
 	for (i = 0; i < mcled_cdev->num_colors; i++) {
 		ret = sscanf(buf + offset, "%u%n",
-- 
2.43.0

