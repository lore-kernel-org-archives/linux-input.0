Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796677328;
	b=hv90WGLYuj7iIdU9S2EnDIUPwIqh3X5GWXzHVBvDIzNmKbprfn2QNRnYtebDX5G5K16S
	 +0kEYhqOPPrXSGSnCaPXQ8yfMj+z0yi5jvfpwOcApQgiNyjAO2NH/rjEEJPjXeE0sk2fZ
	 zt8pGMQLIBzs1COpx+ZwGFNsnXfOCxpY08DHv2asvY40OHcc6H/K/WT4n8uTdf1fDQ0Yu
	 jz8tfdVwWn101JH09hFLTAvBLeEnH5nwHk9aqAT8RdqYfI/2vPpsRmX+iPhM60HrGM5q1
	 CtEWJWnFgF46KF48P61Si5lg626jN29nEBfwTqblu6s6L+nKaRHSTx1U6n0UKSU8DaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677328;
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
	bh=tWZ2JhliijSgP5Oo5FaBHq/AcOjmPhuLX1ajInRD2dg=;
	b=242LpdLes5Fm3W9dQE5ZYsaK9wRtY4q9zNDkS/umhy88CMJrH0gQC/cffV/3aUKQ9cBO
	 4UhXLjZqBhyDB2Pu8TuhdkNRY3FxsKzEXZG393zgqqiDg5rZHSNDuEGO9TjzwPBf7DZr4
	 Xoiok/NJrtsLChqDKIbiyyqA3cYXC3mtgPvU1rTCvol/MxVSDurc98BBgVIllwXIa5+59
	 oDyVPdRobM2aV3Bg0Gi1NJ7TPu1qhFzin2+9EWv2sbdncfS1114ogyHVz9C2AQQAgD+DA
	 Yk/OePsKJSiNA6Gz88x3LgShWU1+oisnwszM8Vx2Pt8gkGbdsJgEJqrkPWkSIZR5EEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=nCpxdPtn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.51
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010051.outbound.protection.outlook.com [52.101.56.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6774606A31D;
	Mon,  7 Dec 2026 21:02:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6774606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=nCpxdPtn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C4A1NzvFovJuQkCchLW38+T612JamDoV1gFqiOSo0Qos7ClurqdZPZrMtsvMs+vU7XgdYjhH8SdfdCw35V+EMacS7S4mTccs3SfQHlSlSjE2IaBV2ZwMfO+YzFpNOktiQuXwc3xvo0JFQy8iEq3kw7ZJrWyHrxzQsLu/4k8WL7p4UuZpJTgtJZdComZswQRLRYt5+ZUj4JO7z16hlHlUADAeMQvcTZYQsi6+ijzD5zmrSEcjBoEm/+MPYz3kAB5skXpR9XfoYfrOr6E4/4F7MrqufDh0ZuqDtiJuB/Zy6LADpvuu3/zM6r28IobuaBp/8sFm4DicSs87U7TMvSIfHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tWZ2JhliijSgP5Oo5FaBHq/AcOjmPhuLX1ajInRD2dg=;
 b=ChSrMNfds7XUMm4dxPVNjOqHoNMMa95rNg2Cyzizy3ygKKmztCKqbVOdmo3suQax1b97J4m+O5G0Ua40MdYoS7+UEOycqqUPITAOWTeSGd7Zo9CMfEH+TT0OdibHHtpM9Gcv0KkOWlyefyD5pvhjvGoBHMk76bhYL+ANlmV40D/an+ALTwKvgiNS4DnbNso72znr0hdv+rgWJnj8ol6W1SRD/MtiaGkBfhccMGxJABJw14edgELLYwxhSdVHPZsmhxVhFgEiH5z9JUc80uzVfe1X0OFHUlqmAAv/xbf4NR7LivePm20aTyc+jErBPEpK2uYWSE/Io1z2JZp27EuXfg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tWZ2JhliijSgP5Oo5FaBHq/AcOjmPhuLX1ajInRD2dg=;
 b=nCpxdPtndhOYCpkPFl2qoLidxf1kPpb3f7GVimb6SknA2Jv6dfYnBhoS+w0K4jzpZQKw7zlISXP6zHnNeu2g1iGcc9o4ZjmdsV7rB7MzkC7ldABmXp/6jlsJAkZO1DDAFQyIIEPR0AwFKUWoNUjfN4ZPnrDuluGwJUjMVSId4NZaqvVg8wpm2HTxRAD0wLSV9XWjMZIevdDWc/o6fqBVXx3TfBjeNXtWZbDcbdUyDmgAZe+NfuBDjQ05w9LTNdDxVQPera8nCnYvgU/tX1AKjEIDCDrNhkRhoeoyeLBstz7x6lReVYIQoNxHe77iIgq5hOsiSbmDimbArNRqgArxng==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by BL1PR12MB5851.namprd12.prod.outlook.com (2603:10b6:208:396::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 21:02:02 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%3]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 21:02:01 +0000
From: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
To: Rong Zhang <i@rong.moe>
Cc: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Hans de Goede <hansg@kernel.org>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Corentin Chary <corentin.chary@gmail.com>,
	"Luke D. Jones" <luke@ljones.dev>,
	Denis Benato <denis.benato@linux.dev>,
	Ilpo =?UTF-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	David Lee <david.lee@trailofbits.com>,
	James Ye <jye836@gmail.com>,
	Armin Wolf <W_Armin@gmx.de>,
	Dominik 'Disconnect3d' Czarnota <dominik.czarnota@trailofbits.com>,
	linux-input@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-leds@vger.kernel.org,
	sashiko-reviews@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/3] leds: class: Refuse sysfs writes once unregistration has started
Date: Mon,  7 Dec 2026 22:01:57 +0100
Message-ID: <20261207210156.3639516-5-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <fe88a6272ccc455e74f957fda74ba1e0fcaf70f3.camel@rong.moe>
References: <20260709101210.104975-1-david.lee@trailofbits.com> <20260709103011.60FE51F000E9@smtp.kernel.org> <20260723112813.GA3363113@google.com> <20261207-leds-unregister-v1-0-aambrozewicz@nvidia.com> <20261207-leds-unregister-v1-1-aambrozewicz@nvidia.com> <fe88a6272ccc455e74f957fda74ba1e0fcaf70f3.camel@rong.moe>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL0P290CA0005.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::16) To PH7PR12MB5974.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB5974:EE_|BL1PR12MB5851:EE_
X-MS-Office365-Filtering-Correlation-Id: b7f3f92a-c74e-4cb8-54b1-08df54a556ec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|22082099003|18002099003|10067099003|56012099006|261021121427099003|261026121527099003|261102123227099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	xD3+7N3AX2H96KovuLBhf1yS2IFEvdFkZXaakGejOpMPywBxPbPtJYNFK1M4E2P1qRh4TyswSvTGfJQQ2hWsmNy23O7bevkjJwEmQa8WxmhoXQkihKIoYwoL5c9YqBlGiURr9Oyfx2f/zfjrCgGlMaEFQAyV6fFPYc5HwOepgs8zWYItgm0Zn2SwB3Dv3kKCvmFrkvj+B4ikvXcCey9N3WjKCbGe/V29PQ76hAIRx7h3relfBbBWW42JFdDJo1EKZ0vYEQhdKZF/+dpo+T00gQtkMqUx5izfpynvbxZdgApB2Rj10VMOv6Bd2TS1K/c0jjS77Nzf0WW/e3C3wVvkVuIYu4MCLVuItNmiXvHmrzMCyBme1K+34Ke/4nkfZHh7wngACSbp7C7vpUsBqIqBBoOb0IHg7jdQAZaPgaNKOkAlw2U8G5iKF1ATcUyBPfybbMzb3kjWrCs6MeNn3ynjkQp8K8RMn6DO0wF7W5c4KmtQywyJ54mRIaTDJ4WWmobKeWm5OhoSktJK/Uvl/7NNnJ3BDl43odTPTUeitiSBSWBLkbDRV0Vu8hqcOaNOhn8T1AdhRKqj2XiwQfHJt+uVO2tnnAzD5mI585+4kfz7TsHxccVzuzXm07PLpWK2AvRg4h7bl0VaooIuuq+vc5Ndeqeqbmtzh2anPRMwZ+dqnHc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(22082099003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261026121527099003)(261102123227099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Zz0tP8DPeGZApu7FKafG0BscAYR6SgAiAiAYOaqf/xhBtrBpj0nuIzO9c1Mh?=
 =?us-ascii?Q?p6syUeLnKwhUXuvKpUUIjC+pPLdoqVKGgVPmJKrOjlHGZIIbu0Eg3GTRL59X?=
 =?us-ascii?Q?q+8O7INcNGBX3lrYhhqAOsmqLExPu6UROiTtQOrwMMhC3vfHdfeNJz9uxQOo?=
 =?us-ascii?Q?ligu2KQFRjBv1suydGg+V/TYN1k9oqR5OoLjbSLqbLKa/7UQX8hwWDYAzYgs?=
 =?us-ascii?Q?nW/Je8RjhYv0K+OaXYPmVBXg0h75rPkIWg/SmCWRa/33DlwLVYxcj+L7pncN?=
 =?us-ascii?Q?ALPIVcQNKsSYuav6fQxkQ0EJXO3fjfXLk2VFphXNW80hr4qZsZuhFn/aNrtH?=
 =?us-ascii?Q?EzFrihcP8lDPKaaiolNdj50F+j+h3Th+xIhzkXwbsHam+ZEgX/O2XtCHidOF?=
 =?us-ascii?Q?sRxnfvFNNrG5Eh5YPNIvjUuiuZMkyU9N7liw44/aYVlaFQjJCWydPws56LM2?=
 =?us-ascii?Q?YLacRyNWD0JdyYsC/6ZMv1uWcYGPStE1uUb/BHVaFc5Fo85mneX555TFfa1o?=
 =?us-ascii?Q?xUbycmiUZ7MZd36rl4kYUzFrSqmDh/YlDIX7uCu2pYqpqRxR54cHoMztFwT1?=
 =?us-ascii?Q?AfrG7Xrn53hLZvp3BJFBij7gSEPo69inW/1oqA/FxJtZ3g0rL+qAhj0qhOeA?=
 =?us-ascii?Q?mR7omvOEkmzMSwZ0mwpBC5im/31TsQIe/7b+BWrSRrIUmAprIvg/zAcamVed?=
 =?us-ascii?Q?S6ObvmoFAuLyWCe78hE0g9P0h9TeRJhZDyz7Dh//ZILUItQY404m7BEl0ZZf?=
 =?us-ascii?Q?WIs9DlRmL9BWccXkCMXQ/KQTGR5UKSZMxfzqdIrPRFfPO1LsfIfNG81p8mwa?=
 =?us-ascii?Q?rjYvsFjiO5QsI6Y4TXmc0PTEXzI2hZpO5mL5PwbZWCIW9+/fZZi0q3hHpJkD?=
 =?us-ascii?Q?MI4OPrbBwB5gGkypqLdFGW7x8g5csHXwg/6Aa2lNyf54o0rT9Fz/8y1smWWY?=
 =?us-ascii?Q?3AUH6FH73QdVuvbu284vU+L2ZUEgAy4PFv7+4kYZcrbaw7sRXRjlpmoNk51Y?=
 =?us-ascii?Q?JqFL/6HNjvhRALTwVl7VTCC+33VV83S+sAXtDxJqnPmuoGbaDb9l+1aT3b1p?=
 =?us-ascii?Q?sqJ2ZsSZK5780hCDer134cBLjg9N9umdsnFb4gpLSQNFEYr5NLuVC4gYZhk/?=
 =?us-ascii?Q?ChTVhj5nyYdXogFiR3VkbPuGhQgFXizfAaCYV2NiyucVdCG28PLOx1Xl8jQn?=
 =?us-ascii?Q?xfBHy5+ORHmRCY73pd9qU8U3n7MhW2AijxqS64BltIuPxOZMyXLMerwPySie?=
 =?us-ascii?Q?BoNXGCiIbzse+zeVEH9Dfx5HXQSE3jMYf6HETjyck40LlfS3DimbDgMkxchm?=
 =?us-ascii?Q?7mfIj3T9QxODHdkO0dJ+jokbO3UgXKH7/oevh1nIdcGCJ8Fhm5kKZ2rmLQAV?=
 =?us-ascii?Q?tUKYRP9lLMIU/T5qS6tNNBUvvkKt35ZfH4Q2iSMumDmx/eyAxmrid7kCqT4R?=
 =?us-ascii?Q?1yJFITd9JzlFDPIFzTVz9rFZZfJhFnvoYapdDxOj1tJUImp746+Agzk+HYav?=
 =?us-ascii?Q?qMwn3ZS9YNdeQilUTZMp4U2A09tyHA0AW+1C5TGI8AFGHa8wWhJn3HeZGSGz?=
 =?us-ascii?Q?YgeYuf0DCASFRa5JrkyxOi3jrdf9tdjeZlll1Aj8jcLvE8m0YbSSg0HXtcvr?=
 =?us-ascii?Q?j9ZQ6Q9Nji0/YwgZs4u1361XqMBrvGFAtGBiLcGZpaKCR8Qc9hi3k6YFmQZm?=
 =?us-ascii?Q?ITneaEFYM1TDTG5vDJZqJy0y7x60ptuKuNDRADvfSgxVo2fHsGak1m2xhyM+?=
 =?us-ascii?Q?TJoe6XbtwQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b7f3f92a-c74e-4cb8-54b1-08df54a556ec
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 21:02:01.7818
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GBk1EbcE+9O6vE1n72KbgTTNFf7p3+z75F8XSmQz1lgTAUdXC9gPbxPWyqCKlsr8A63sOx/6tKoAnqQ7yoQnqA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5851

Hi Rong,

On Tue, Dec 08, 2026 at 12:20:49AM +0800, Rong Zhang wrote:
> This can be simplified with scoped_guard(), i.e.,
>
> 	scoped_guard(mutex, &led_cdev->led_access) {
> #ifdef CONFIG_LEDS_TRIGGERS
> 		scoped_guard(rwsem_write, &led_cdev->trigger_lock)
> #endif
> 			led_cdev->flags |= LED_UNREGISTERING;
> 	}

Thanks, that is much shorter. For v2 I plan to use a close variant:

	scoped_guard(mutex, &led_cdev->led_access) {
#ifdef CONFIG_LEDS_TRIGGERS
		guard(rwsem_write)(&led_cdev->trigger_lock);
#endif
		led_cdev->flags |= LED_UNREGISTERING;
	}

so that the #ifdef wraps a whole statement rather than the head of one,
as the scoped_guard() calls under an #ifdef elsewhere in the tree do
(e.g. sound/core/ump.c).

Adrian
