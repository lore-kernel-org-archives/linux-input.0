Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796652281;
	b=g4rV/K0Uaojw5yXrSPuAvyvzVcWUw4LyG6J4HPB5+oJ016G8JU+6wxNXv1Py/Wxo/i6w
	 EcPrAvZrEnCqO3zXU+S/MzSqOUXNUzM/zoQ0m/4SS6qQS+mL3PVePslu1Av6lA1LO5oOy
	 dFuIvWNsXs6CJnnrCAKdZbZjMu/yp3g4afno6X7Kq0len7gYYobkCrJ6d3ewS+mTWCOhT
	 gJSkZb0ff38bNrs225a71uEKKF2c1llmYRbOENpn7sHf0NwbwGDgaN2sHrjI2ykapuWr5
	 vr4ilup+sWXfXdecsro3EPJdoApw321BGjXGn86MDoq3OYy29AZmFSC3DqhMBeXmsnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652281;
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
	bh=8g9RzKDyE2LDjBGeGCS/j+SiboPeoPkYs2F3LzDY6Ck=;
	b=WCuqHQgSN1pRBWgKYFXR+aIGOUYOWXRwr3bI5aVHLAp1u82n8qxBPk8CaelhUYH8YK+d
	 IsBl1oL9404Smm449qyvcqssaRU8P+HzyZFxvJkAKcPTk7Zisg9ohNwTUwH4YlfVVBnNx
	 +HQNVzTw3EMHF2bL0G5ShFNQcTaXaapYWPnES6F+9+G7TBflnrKaIQol5cpMU9GIHpniB
	 2zH+w9znsF7b2dot+QCrkcKMyuKV08Jedb+aVKM9rjrCaGXXQmEeJM3zxmyEdxITPDoep
	 BPhyBSKvugETHnEkT1UQHKJWuUUpKg93a9KAw6qiAu1tOuALDsQ/iZ3kDfL7d6pzCtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Yox1X57r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.63
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011063.outbound.protection.outlook.com [40.93.194.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5C1E606A339;
	Mon,  7 Dec 2026 14:04:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5C1E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Yox1X57r
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eKEhlg8XgLIrIthyDJWIetpsD/2vpA+J1EY/xfzYIaFp0QQe6aunjkK286UNcOZ8tlrGKTuulj4UWBBDrgYDJ7QtNUQPB0MiWdTIPFftFwQUJEGHdU/eObPrMDndxU/it0EEzT+dZC9AmMNKs0io37tLx0GeQi25raHtmEYINDmPmXCW6h9Yi9Jhy2vuVtazWiFXqCjwDafZUHxthfjrj+kQq6a0GlDLPLvg6MqGsK1EUzi8W8842vmx2YhHlmetyCgjU4B/2lcw4+tOuoksT4pfzi+jLa/d66ojPBFoFO6CfT9/Xm6cKI3jANptOQHRHfVWmkCV+1ciPlVMDaHsrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8g9RzKDyE2LDjBGeGCS/j+SiboPeoPkYs2F3LzDY6Ck=;
 b=ASruevbawH4xp/FBwLeC+BS+l9zd01qq6oTo90S7QfYnvAUiDsPXA9B9Fgqa0eGPd3c6Dr1c4CCz6qg5DP4FtmTnsNTSgPwNSGIYTC9lusshNndX1khJT1L7AMS0foK+lFeTuNBkOkgwnx2QzMRs3HniGy9v0+PPw2E5lYh4+FTOWGlFNu/DYkT9KFv84eCkTwGWzVnhQxaMOOqLoifLe+HgJQcPIFj9IMPjLq3AuW137x1nFWc9jwW3qbUfgho8C4ijRbS+9WWsaTS+a45ZMIa/xMYbNdLl09f+FA8P7h9VTKx1hzj0wmfm+NDZiU1IwBBmfBLPT0IajV+zIMmnSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8g9RzKDyE2LDjBGeGCS/j+SiboPeoPkYs2F3LzDY6Ck=;
 b=Yox1X57rPvxhZs1CNKo6VVnewuVBqgJ56esjGqZ8SYELfRgQiwDayCUx96NaQ73J55bz6HbPq2WCtGvBtUKlQXWThHC0OeF48cAu/t+UjreQXttqBAg23usoC8HFDeFi1w7bYdlMvqkgXUrsgq6tV+ZsfcSz7930GgqTdePa5nnp/8vGoNPfG3xNDJNGKT4lg7ddcG1tbTyWyBx7RCIXCtz/5XxMzhi9jGsh/yDiy2zbbzgspRaFES/CANe22I4j3h9ERPrMmOrNx4jqje82kX3Zdn0DdVjMGPcZVD1CUbAwn5pxAdGuP6Q52w0rrDGdAUb1QWO9IqwA4M8y4wha8A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by CH3PR12MB8186.namprd12.prod.outlook.com (2603:10b6:610:129::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 14:04:33 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%3]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 14:04:30 +0000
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
Subject: [PATCH 2/3] leds: multicolor: Refuse multi_intensity writes while sysfs is disabled
Date: Mon,  7 Dec 2026 15:04:16 +0100
Message-ID: <20261207-leds-unregister-v1-2-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207-leds-unregister-v1-0-aambrozewicz@nvidia.com>
References: <20260709101210.104975-1-david.lee@trailofbits.com> <20260709103011.60FE51F000E9@smtp.kernel.org> <20260723112813.GA3363113@google.com>
 <20261207-leds-unregister-v1-0-aambrozewicz@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TLZP290CA0001.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::14) To PH7PR12MB5974.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: d4b001db-8640-42cb-7e51-08df546b034e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|7416014|23010399003|366016|11063799006|4143699003|6133799003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	QTefEs0ZeRKordCbcnp8BGeBcDMePEy9Rr2l08ZVM/WjQ7PIxEeNaLjGraUQB0Na2E6sjJigPDF3Jchr2pPlngsWH1VgUrR/+sr+mKqzfTGHMGSqif0wyjk+85CAIpCPQqFXH79HT6vV+ae02z26MozECnibvJjSyn+CnVNDMIgOPWJY8krHCL4pYFtyAY+ztfpn55gX6BnwDnvpF0fphmY0X01mwyYmwKlzimRrYOPMCyTFsXA2rxRdrqVmbEujuM4aiIJ7odxJa9ScchYKAg29NWHDRxZv4ubRN+KRn4RpbdrriuYRTL2KaVHeULW2eCATYUqSzl19NwERI3p9qpAwjAKMmv//MnVESLHSVvOfRZ76yJXzfhrIyk0KPg+RTas5oUjzi7pq5lS+zImpAtQ5Zeli2FBhfNVtirk4GuRVmN5DzzDnSlC7QZaKh55zkz0nQRvY+5/co+cuYDwa991WO8+OtEC152g5YImBYBw15LJLfuuhhvFvj/SbLuTQN0DFmMBYQUWEYaBZFZ8VEIkd4Qp0EPysOP5jXFJRzdqBAmdvF1UQiONhSUxiHXIdyRFqwVVgaTjyGFvtHVDpzYwsHoLda9fscCam2jJezcqycATZ0x8IRffzCK3tnjbSYnR8lwnLCaTKTMvaCEDmTV1aM7KJHThwF+7t4j/yJho=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(7416014)(23010399003)(366016)(11063799006)(4143699003)(6133799003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?RyVKLfQy/C1kp3Pska6WkR2YIvNF/YnGzhTvf1tZcM5vqPSpP0FmsK79IAae?=
 =?us-ascii?Q?bJuuKTQsiMU1Ok1wc9B0Y/7c2bNTomcP+MTC61KZcctGDQknd9ZpYjeD8UsL?=
 =?us-ascii?Q?A3JW499h2ybdQ6IWZWshCKadk/AqU80exl/V9zGE0f9DdB2lrzMNVF6iTljD?=
 =?us-ascii?Q?ds3UFxVMAXZljLLwYOj8eowEiKTkfixbspht5JeCieefe8J/eYfjZCRoMT4j?=
 =?us-ascii?Q?HDS8rgbE7Q55w+EMkHsP47+3teGatnMIt1Fu5o8hpoimbn4zXzor622wwe1I?=
 =?us-ascii?Q?kcOoMYfjz1wjfFxYYa+fwoZSlAOQfIxIpovPU6PYSSc7BLh3+ydr+Ox/DXqb?=
 =?us-ascii?Q?SwrFlMYjAWSA1+dzqnWMRLVkrphlUnf2Vbe10gjS3YUpnlH4v6GdJst1bVnr?=
 =?us-ascii?Q?Zhm02A3Ryt55kCizPQVgS0MG2Uvf4jt0S9ZYNhD7Gn6qii3PILWRYAxQoIr4?=
 =?us-ascii?Q?HSMhTK8YOJHJ8oLYMAfodh+pEY7GhAvEArbE2grxbvvw9ZFpBnpzbbq/A1sH?=
 =?us-ascii?Q?uidVFBfw0LmpA8wmrNtmEGuAFumnvE5GiOYAwttPJEYzjX01by6SjWd/Kkp9?=
 =?us-ascii?Q?dGizIl7T3vEKzr2D9PfUXN6+KK0ZXMJ/PYETLrh/G719kGihs6BfP+9Uyatc?=
 =?us-ascii?Q?RO3fPn0XTaJUe6QK1CeACdOLxC+OxPZitZycXHDNpmCarDZW7TZnTf/Evj5U?=
 =?us-ascii?Q?Y40ydvdvHCMOxYUUm15DU7uzPm0UVqtgecIr15f9jry1tTXrP4L38QEwKwY6?=
 =?us-ascii?Q?L8qIEjiNQr3B3c9mHM+aU+Ep0T7EX+qGbiHZv23dIWFNpTnBkXJQ4dxYNgOD?=
 =?us-ascii?Q?CRezEUkzlrDmTSTwW54BQPLbJEowsmLYUlKRuIxwdqxAmD/nwmLGmn6IK3Y2?=
 =?us-ascii?Q?ScwOxAjAlK53InN+IfQrEMjtHDZDmjWzc2f7+0SeLdtxXRrzX0Z1skPeJP7Z?=
 =?us-ascii?Q?dKL02vFK8rjtds0ibgWftcZRNEJnjv73w7QFQiaI2irHvp7iP3ho4lc2Ev/U?=
 =?us-ascii?Q?FBFC4GSLF69Kt4c94sJEDALNUbinL1jIhaicZtueccNKg53lelTBRuPWVnkU?=
 =?us-ascii?Q?QBQnKOUJ280WH4a8+wkltcmqLu1T4/eO25WN8vflNqeXiTp81WkVg/n5VHMB?=
 =?us-ascii?Q?FizrmYVn57+p26pO5s96JGqIuVo0RMp5Iyx4wbru+PYVhcS5bfpca1/29foI?=
 =?us-ascii?Q?i3tdsbnrbu5jDBCYb7mEvLQG6pzmtwpIoih8o4URi0NkXXuu3N6XR5d5Mnmv?=
 =?us-ascii?Q?U+qAkiEfVUTcWQr2+C3e4fenKANnJadD6hQH8AS7NT8y5Dp3pKRlM12B11F/?=
 =?us-ascii?Q?oLD02SzDTD7Zg42+7h7kPvHQYK5xpDcT+G4z8MhVVF2Aw2HM5z+Os/pkzD03?=
 =?us-ascii?Q?n9tn690KFtoXf5wYefImJyiIsJjo5XvLnNmo8snLctMNkFtAve9+jt14X7NX?=
 =?us-ascii?Q?TBeM7ABu+Gc986/mUxoXEUrW+Ncm0Z6SqK0o88BnVx2yo3qK2vNHRBQTt5CZ?=
 =?us-ascii?Q?YFvkXjPpiL8AXSRY2n97/mrTb0bKKGGARFcLsvo0PpjuLBKZVx67J0uKOt2J?=
 =?us-ascii?Q?+EpAFWDbmDyRPhAdTvBPZdZ+Zf45aOfvnujnU1+8scG3YFlS6QAmUp8OZRM7?=
 =?us-ascii?Q?BQ6yWuYAnGLvMdJ1bGZRXRatQ4+Ab7mdnkhJaHc+d8zm2HFQ5x+0zUBOWfSQ?=
 =?us-ascii?Q?v7gIUQkoZ3NFOxFPA8+0yeO5U2oqRA5RFP9fyHrDHxRVBUTQ1Y85Kt1xdDII?=
 =?us-ascii?Q?JcvdaPXKXg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d4b001db-8640-42cb-7e51-08df546b034e
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 14:04:30.7970
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HF33sKnL4ypAPCMH1LPSFgTtqnFgtMZ6rktES5Aba75O/U8raq3lRfgW3rOewiS2Z6ihjfVIUIEyxSDOyy5LyA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8186

multi_intensity_store() takes led_access but, unlike the brightness and
trigger stores, never checks led_sysfs_is_disabled(). It ends in
led_set_brightness(), which queues set_brightness_work for an LED with
brightness_set_blocking(), so a write that races led_classdev_unregister()
can still leave the work queued against an LED its driver is about to
free. It also ignores led_sysfs_disable().

Refuse the write with -EBUSY, as the other LED class stores do. The
unregistration case depends on patch 1 of this series.

Fixes: 55d5d3b46b08 ("leds: multicolor: Introduce a multicolor class definition")
Cc: stable@vger.kernel.org
Signed-off-by: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
---
 drivers/leds/led-class-multicolor.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/leds/led-class-multicolor.c b/drivers/leds/led-class-multicolor.c
index 59d46f8a90d..06def87e0fb 100644
--- a/drivers/leds/led-class-multicolor.c
+++ b/drivers/leds/led-class-multicolor.c
@@ -80,6 +80,11 @@ static ssize_t multi_intensity_store(struct device *dev,
 
 	mutex_lock(&led_cdev->led_access);
 
+	if (led_sysfs_is_disabled(led_cdev)) {
+		ret = -EBUSY;
+		goto err_out;
+	}
+
 	for (i = 0; i < mcled_cdev->num_colors; i++) {
 		ret = sscanf(buf + offset, "%u%n",
 			     &intensity_value[i], &nrchars);
-- 
2.43.0

