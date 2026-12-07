Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796652277;
	b=IouyrycXNQcxZbrbjz/SVt3laUU6mETou4yY5WK4X1BStfBQ2ClNmaxVatO0tY8pC5+M
	 0n90N9bdJ9qsnGkThwt3y0QsDYv/jPWc3AmbptRndPugibWCPNcE7pjuK0xfLaxR1mA6T
	 BfIExX/iMFsatqIL30gWJi7ijBrM/FOU3sS6MwiZBgmrx5/+KIkCr4iTa/9bYFd9QQvqk
	 +ixp5CfznNOBVVXfP4RLeYfE7d4K2+gXF6BXYYPfOKwBfmbViYQ2zUZnktkGL6sOJLcWC
	 93a7lfp+X5aOfafeuXuQBdjm1nB4gS220mlwicoK/lQz/6NPd7ckx46h8eNCyWXf8iw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652277;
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
	bh=RMrr8LL4lK2sW789reuYIBbYoLkSpQH3ViWzQZqdXOc=;
	b=F8p0LKarWZDpfrs2MfresOk+AGu9cBPYyn6QGlmvrxCw6Mw30e9liVhC81gn9VQsW/kl
	 KZ2JOotixjgel7Bau90M5G1kuGZAv2nngmbIahxBfd9U3x0leoBPoENfgBPQJz3F5EaSH
	 I646pV9uifV1tadUKOCjGOgh553Im8/n4DdgMP2vL14Tgm/lHsNR/qEY8dolvibthjFgY
	 3Qs3/dpAuLcoIoCYpj23kNEg/R0oz3ddohA2fgdfF70XbDt8xUtI031uygDLdscoqYgL1
	 CNJmJatIzKf64LvFbqAlF/+SwvxFxA21wgxIig5iYhEdUtlpgFkMe20X+FMRRYEAHBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oVgOcvP8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.29
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011029.outbound.protection.outlook.com [40.93.194.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C27AD606A338;
	Mon,  7 Dec 2026 14:04:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C27AD606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oVgOcvP8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=umB22xCuEbk4tTRgQu9i5XrwDIb7rKEVCLyS+bDIx00fZFrAMHxeJ19q/XhPEsQUkhvcPTQiK3Uej1dPgGmca4vBZybzPcQFwohWmmkA0SVU8e4aTt68xTFgpj4OaKRa9Y65kMB92vpJlq2dIpwruHCPjwcTBIyPX9OiMTfnr1NScbqR+ANKyhR5BEjUkjdOd9/TumpURa6tNtol8XtOiTNdXnFsCMWtX0S7iAGePL+fc9OPNBIYEj1lOksHG0Cd3zVKKh/x+ma1vxMAWDF19oiw45QIMI7tYJKhqXZtN7iWnJoKZZU8rNP7Kg8OF6UuJVD14PClJjGkLSmO+0xYxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RMrr8LL4lK2sW789reuYIBbYoLkSpQH3ViWzQZqdXOc=;
 b=Wzne9J2dbC36aKPb/iIcm1S6g6w08x1BU0KvyYfUNkSt/fqIFn5oTQrsveSb/4tEMJVFllsmqXf9PbHhYrA9y+e5g8OOpOdJMqOs1MK3Fm/QnZxJi8CgQT4EoGlb0VfxDGWq+I5tBd9xe7z6yDWsIe9LfkfMgRecSSMg0EJlg8mqCZ7juECazL6V/eJORZ0eKdUsD6Zd/Xj0OhjLDEpC4fx0+563Dc4bTUL6NIc5jlFZ4QxgoPIhzSXPOXZfWfPh5auyDz4z63nFghsGyf+sCRVL5qIoeb0fuFMFdeLmFuABG6frPfGsXr3/IbH7bqpJvMwjLVxkaKhiXG7u1d/oaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RMrr8LL4lK2sW789reuYIBbYoLkSpQH3ViWzQZqdXOc=;
 b=oVgOcvP83lX4Dewst3Uqeahz4Q7pst3FDoFEkIb+8xRcUp8/+4NMiRndgPr5F1X2BHN+dTnobTKBhPX78645cCDbGlvTq6HW/s54im1Tu08wc1WlxjyErRBd2ZNYtmRXHGxe0vN0k1jjLXr+vsKLtxmhRwxmueVT0DW0lBhxGJKm5jCLof6gQqxu11DyxMuXe58CimRFxvdsJF5w62P1GBDKVhx1KFA8/E2O8hjwUfLDH1Mri9SiPuYjDNJFuJ//dwI2/3L4j49Hhvi5KCknaNes1NVCy96qtXX9xslvE4aBJtuzCer2kF4tv2s0iAxpDH20QqeY+zYJN7dgsfe5Uw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by CH3PR12MB8186.namprd12.prod.outlook.com (2603:10b6:610:129::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 14:04:26 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%3]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 14:04:25 +0000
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
Subject: [PATCH 1/3] leds: class: Refuse sysfs writes once unregistration has started
Date: Mon,  7 Dec 2026 15:04:15 +0100
Message-ID: <20261207-leds-unregister-v1-1-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207-leds-unregister-v1-0-aambrozewicz@nvidia.com>
References: <20260709101210.104975-1-david.lee@trailofbits.com> <20260709103011.60FE51F000E9@smtp.kernel.org> <20260723112813.GA3363113@google.com>
 <20261207-leds-unregister-v1-0-aambrozewicz@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TLZP290CA0011.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::19) To PH7PR12MB5974.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 0e8ea40c-be07-4fb4-a3e0-08df546b006a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|7416014|23010399003|366016|5023799004|11063799006|4143699003|6133799003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261022105027099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	zLqIIaso/l/bGVAwQhPG9JP34UgzPDq7ZSU45gjcWSuHN+NjMwzUojojuPF3OU02E91LK0SyVb8Og8uaVZi5IC0XbbhISZZHfplCAgJ/afG5qGBxA0bo7RPuyiuV2LWannx3JQ7NXB7qt1P9qqNJkfnyVxWiDJ3DJq+o8/xnFEwhdH+Zzhdk069SnSfwdV2+ndPr0lpZ7uBXjaJjhoP7rez3BXZb4qeSLDAK7mFYR/K6F7CHRx7w2tHMkXps4mBDpLXhZ9/pg02zJbVKE8BqfBXolOiDerZScy4kCGCuWOJ9xme9h2kr1wqIvCDrVxoGrlvjyOFyPClq3p3rpgaHAiyBcSw7ceX3OvIc1BEzDAMdx+GlZeqIIBUheh7+XgwGjjGc2+4a7PkqKJqZq77pnYakSwRVCLeE1aLxARNgbYBoXCKl/efKSTEtvm4GxG8awyjp2ndiv5J9t9fLVCcR/ARGz4c7+bbaNfG+p9QVbtd7k8e0vxo2RbYhzwHwtIXLZPEUFdASYdz965WV/S0PJeWwhgfUQHGr94AsebbhJXs5kFybiyb6iaajMtCZo0z5Ni7EYYbq5azUyF5wxMTXaZOw+OmZpGhK40uAylHalRA8uqNuHCNhucmWTm78vRDn0bhgPKb/EXEmInW90f/rGWHHBYSXsBEO9HqoBW/w76o=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(7416014)(23010399003)(366016)(5023799004)(11063799006)(4143699003)(6133799003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?09ImAWtwh/+Gg/SJGZncWN01Nc1cPhRIfGOpYdEmpCCmrlJSFCA6W/IGBV6P?=
 =?us-ascii?Q?VBZP18rErdUz5WuOrUMZOocWDgtvaL6vmuH13HnZpMLyYSgTlXjAfxVcNd9l?=
 =?us-ascii?Q?hwDJrgR65ftEk7BKIBAw+OjU3sS8wtjPE1m/pRUxCx7weqoMT2UF2K9H17UF?=
 =?us-ascii?Q?2E+Q/SQPHJeMeC9EyNwUZ9Ov5QMj+OqTt5y9cSEP/+vzqZBXlwQY5e3CzHub?=
 =?us-ascii?Q?hgNzr7bnutvHI2M3Xw9HDT2WV/JAy9QiTQpKywNGq0zE4iIUp1liyaKQNW5U?=
 =?us-ascii?Q?Abdr0dphOZqwiZn8Xnw5GxXZqd4TatDybiEaw/V/a1MZEGrwE8806u4VXFto?=
 =?us-ascii?Q?gxGzGWJqqSH9PiWrKiWJBCUSzN8eDj2ElXlHKTu6w81DtYm3lvO19xQ4mpEv?=
 =?us-ascii?Q?BI7AaOlqh+XdAw3+j3OC66eK54pEepDpx6HsPFQOMStujiRYCBiDDZx23lAK?=
 =?us-ascii?Q?Q6/42zekQtqbDPlnyZhI1COetniWi6Yc/n4qafuPVC88JHkJ2Ct1dQK0K2jJ?=
 =?us-ascii?Q?dEUZM0D7OYM1tGe+jIfMqkNw4NqqIK9M2vOYb2EPqxmgf++KmQH8eJzjUa5A?=
 =?us-ascii?Q?aGOZ3TbiD/1Uz8mfHXP05RZFTyVT7btGxIAHMWJKm/jKMyHrDKy+XP/tVXe6?=
 =?us-ascii?Q?a3DobCK8ekW/HfoDmtBb1IvYHSCcNpwbVOn3y2uPlN/TCtJKj30NOj4INybe?=
 =?us-ascii?Q?BY8CJGk8raWnP3UDUbRt46KLj6+R1jvmuCVCGXcOIUyDLt51rnYhiSwstdES?=
 =?us-ascii?Q?iEDXUi+BxI6m3Byfbbi6/zfqxXvXhdTX0zhiW4KW/WE0hdb4ry0jnPnTGG6D?=
 =?us-ascii?Q?FxB0eBfA+nJ+Dx2mfHOew2sZIwOpTvywfdvQUQbu2JPXBzSlSROluRd8gdHO?=
 =?us-ascii?Q?U0VViacJsDWIoyCCLOHWgJTza46k6ib/sm6GTZLa4NC3eiT4p7UdKLTF/zXe?=
 =?us-ascii?Q?ZfHUK6kRqj7ofbG/QxSQjgNQ6OGmeMv2JQ3Z9tdVwbRrCYL2xq/jl+mbMjl7?=
 =?us-ascii?Q?9+Ut0j2TJ8IIHuXtETgnkUbJybKdaqcXgzXJjD+vwhcSHFSf3AFRtVb5FAJC?=
 =?us-ascii?Q?TJPr0O9YHj445wb51WBiFiEGIdgWRkP3WcnrBMZcatSfFlnlT39cRtSqAqHt?=
 =?us-ascii?Q?SGEfp03uut1HvLS+EjcOhpKGIEUF1HW/iTbgxfI8xZ2JhZmsxugzHwzT3vvx?=
 =?us-ascii?Q?+UWWhvQ5J/HQqxjOH+U5Qr8f6bB+NomUjuHlFXNOXHN8igqKGrgPGlgxcv/p?=
 =?us-ascii?Q?pLqYVMzV9tSP8cS3xQOR63/Uuy9fYC5d56vO+fgpfEty5Zvt6Q5qExLTemfl?=
 =?us-ascii?Q?UMnxEA/bd752C3I4SbBGIolanrLIb/H3rqQea9TbVx+AQPg4e3MIA7/jzh5f?=
 =?us-ascii?Q?gZSyGTnN9Fkvm4EefIt+XjxhKFjy6aGDnOaOvWas3sOqBfbSDBSHTBeb+dDN?=
 =?us-ascii?Q?OdQtmJxR3Lawwo0liMSVx8cIn0wnri1cza1Dznxe6o4I5nwN6NNuV3guA51h?=
 =?us-ascii?Q?cr4Ij9hN3fdnwn0yrTZrdTc7DK3ne1m15c69DDmKXqyyPeMUfDRu9PRBLHYH?=
 =?us-ascii?Q?/f9nxDPQhMTy4V0lIJVsiSPs/LB2isENfXL+rqRxQv1Tfah/8q2KoR0l6ham?=
 =?us-ascii?Q?bXmLvINPG5GbeedGpVSTElBdM/53Hcx/f4zNozXkZH+T4/GZLBJVRdOEGCI1?=
 =?us-ascii?Q?mcFKc5zrpiNLfX7saPg9xZl3T+jJy6Uf8sjQ4PHnH2dHdDvjDUnBOHMFm7z0?=
 =?us-ascii?Q?lnWBC/TRzQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0e8ea40c-be07-4fb4-a3e0-08df546b006a
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 14:04:25.8244
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6T/qT2JxCniyvIBRDYl56QgRxxTuKs/j/x6abW+65MkYPGLcSPlcBV4OF0Tzth0bWKhXJL7tmiZOdznNzraNeQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8186

led_classdev_unregister() removes the trigger and flushes
set_brightness_work, but sysfs attributes stay writable until
device_unregister(). Since commit 32360bf6a5d4 ("leds: Introduce ordered
workqueue for LEDs events instead of system_wq"), brightness_store() does
not flush the queued work, so a write in that window leaves work running
after the driver frees the LED:

  BUG: KASAN: slab-use-after-free in set_brightness_delayed+0x2e9/0x320
  Workqueue: leds set_brightness_delayed
  Freed by task 1:
   devres_release_all
   unbind_store
  Last potentially related work creation:
   brightness_store

A trigger write then attaches a trigger nothing detaches from the freed
LED. That part dates from commit c3bc9956ec52 ("[PATCH] LED: add LED
trigger tupport"). David Lee posted an earlier fix [1].

Make led_sysfs_is_disabled() report LED_UNREGISTERING too, and set the
flag under led_access before removing the trigger: a write to a class
store checking it either completed before, with its pending work drained
during teardown, or fails with -EBUSY. The trigger core changes
led_cdev->flags under trigger_lock alone, so take it too. Clear the flag
on registration so re-registered LEDs accept writes.

In QEMU on a v7.4-rc1 based tree, unbinding a test driver gave 646 KASAN
reports in 300 cycles under brightness writers and at least 1902 under
trigger writers before the log was cut; none in 300 cycles with this
series.

Fixes: 32360bf6a5d4 ("leds: Introduce ordered workqueue for LEDs events instead of system_wq")
Fixes: c3bc9956ec52 ("[PATCH] LED: add LED trigger tupport")
Cc: stable@vger.kernel.org # needs adjustments for <= 7.3
Link: https://lore.kernel.org/linux-leds/20260709101210.104975-1-david.lee@trailofbits.com/ [1]
Signed-off-by: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
---
 drivers/leds/led-class.c | 17 +++++++++++++++--
 include/linux/leds.h     |  5 +++--
 2 files changed, 18 insertions(+), 4 deletions(-)

diff --git a/drivers/leds/led-class.c b/drivers/leds/led-class.c
index c8529003dbe..1f69c3ddc2d 100644
--- a/drivers/leds/led-class.c
+++ b/drivers/leds/led-class.c
@@ -557,6 +557,7 @@ int led_classdev_register_ext(struct device *parent,
 		}
 	}
 
+	led_cdev->flags &= ~LED_UNREGISTERING;
 	led_cdev->work_flags = 0;
 #ifdef CONFIG_LEDS_BRIGHTNESS_HW_CHANGED
 	led_cdev->brightness_hw_changed = -1;
@@ -604,6 +605,20 @@ void led_classdev_unregister(struct led_classdev *led_cdev)
 	if (IS_ERR_OR_NULL(led_cdev->dev))
 		return;
 
+	/*
+	 * The attributes stay until device_unregister(): fence writes now.
+	 * flags is also written under trigger_lock alone.
+	 */
+	mutex_lock(&led_cdev->led_access);
+#ifdef CONFIG_LEDS_TRIGGERS
+	down_write(&led_cdev->trigger_lock);
+	led_cdev->flags |= LED_UNREGISTERING;
+	up_write(&led_cdev->trigger_lock);
+#else
+	led_cdev->flags |= LED_UNREGISTERING;
+#endif
+	mutex_unlock(&led_cdev->led_access);
+
 #ifdef CONFIG_LEDS_TRIGGERS_HW_CHANGED
 	if (led_cdev->flags & LED_TRIG_HW_CHANGED)
 		disable_work_sync(&led_cdev->trigger_hw_changed_work);
@@ -616,8 +631,6 @@ void led_classdev_unregister(struct led_classdev *led_cdev)
 	up_write(&led_cdev->trigger_lock);
 #endif
 
-	led_cdev->flags |= LED_UNREGISTERING;
-
 	/* Stop blinking */
 	led_stop_software_blink(led_cdev);
 
diff --git a/include/linux/leds.h b/include/linux/leds.h
index beaf2399306..ba817a5794a 100644
--- a/include/linux/leds.h
+++ b/include/linux/leds.h
@@ -468,11 +468,12 @@ const char *led_get_color_name(u8 color_id);
  * led_sysfs_is_disabled - check if LED sysfs interface is disabled
  * @led_cdev: the LED to query
  *
- * Returns: true if the led_cdev's sysfs interface is disabled.
+ * Returns: true if the led_cdev's sysfs interface is disabled, or if the
+ * led_cdev is being unregistered.
  */
 static inline bool led_sysfs_is_disabled(struct led_classdev *led_cdev)
 {
-	return led_cdev->flags & LED_SYSFS_DISABLE;
+	return led_cdev->flags & (LED_SYSFS_DISABLE | LED_UNREGISTERING);
 }
 
 /*

base-commit: 5d3bdf40e316f47e7e3f8220b97bbec658852a96
-- 
2.43.0

