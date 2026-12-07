Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796656930;
	b=S0lMVrMEXeVdCgdVoCmkMpJHu+7Kfcmz9HqZ7AbJIlgqBIKEgcBH5Ni43LJiJfNVZavk
	 8jLExwyrQj7YCPN1wOGf5HcNJSKuL68BtWhSn9hfGQswFo3SzPyUa5S05C7kTQAeH1NWb
	 oIRA2eDrNI3I2vhjBA3Gw4PfTURnN87Z8MRALLe40a/k5+1VIChI52UaOkJWp084sSWMt
	 Ubk0MLyykQ5ToxExbFCCvMcLxNR3e68ZOsZm1Hf9aeFQaQH2x+4KDivo9OpmppsyqI73R
	 HhWSyGqaDrESzhS2d46aLPQSGZ4dEQ4sDSgYct6KesCAf3Oir8zyCnUV1Em+kD0Dctw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656930;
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
	bh=VSJXEnyiVlP1w+ceXqqJorcfKo1mWAApWd0I4VncB5w=;
	b=YbCBY3EbDJEyYHAH1rWySrnxHj0TQ9x4gpsrRsdksuU14cdLDqChBZZPy4DHtIt7oss7
	 aoiFzADXNFahnFoRXpXcR+E50II+Jyfisi9vw94Oc3sGBVxX6sQdZYiVhrj0KHNzhfrHs
	 VBYkgBjYCYMfn9VbLxE+ZfqKSQ7DjeViMNXNiX54GxWgYhhGtwvfXsdqdHvJ8AXsCKZXH
	 Alw07QBQmVih/molwdP2Z4tuH/ymkBW9Se/fA+BKN/9oU7GgelnNhpCEosZ6rv0gaxRtv
	 EOfmR/VCm2JNIu/hpwu5X0D5RbmOiV6MgLBtLo3ErSroz0Yat2S39wO1MsT9169Ps0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="cc7/2YK+";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.24
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010024.outbound.protection.outlook.com [52.101.56.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA88606A690;
	Mon,  7 Dec 2026 15:22:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEA88606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cc7/2YK+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V0Bv1EPDqRUMgtLBpbNyNdiBjhfpB0dawa9isTCxILC6/rxTS4ek5bOT4XZqFtTw3yENDivmWCrzD2kGWmQMfYrLpVLl6IhawTX4PN1AdsYhy7McnaX6/J7r9Vvm5pW2++shHWoaUglF2mKhmLwt0ew+SY+9FVzYL1aNmPFxYTrJ0e4vJlrXyAUY5wgTrSD1RLENme3/JXmHYAeRUMNt9qLxings2UMbIxjds6EtSOMJltqlqAneG7N+kXFBfw6JFdlpLGWSkhHxptZcfUx9nklAx8yZ7wSDCvc02tACEHay9I493BlrdK3DUtMrcy55BEUA/+RItooZd13iM5B7Aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VSJXEnyiVlP1w+ceXqqJorcfKo1mWAApWd0I4VncB5w=;
 b=g5TsFHObnuknylVPgoM/dcUr7XbxUzxYEMXQyB9o7h8ZmNUR09bLdm562l1IMiBvwHqe0crWf9OTMiEVyphoWYSU+UU54QR2TuBWahnlsnl3GbvanSNyeMA2ddXjp5u4gXk7AhClcVV394MNgZUxYe8j01wQcaEX6RvWgFXvKBhUfwB+InijLZKQolo+MXOOo1Ba6MBgLwUE9uVHex25kQSfp00geFC1qi7BaYONqISFeXS9jRDSksyN/flGWzllflTA3vYeQ7aGOX4rf0cwDcsnHBaoXUgauEOdbH8DnNXUezbiNmlDQatO7zvoGMAajNN8Psoe7LfO+ZWqPr3yxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VSJXEnyiVlP1w+ceXqqJorcfKo1mWAApWd0I4VncB5w=;
 b=cc7/2YK+t50qC2dvc2MYqZwrss6Zhks1WBd5tUqhKSc7cIuP22YvyGNfNPwTFOB3aCKgAKoO0aIGBMxXgwkWRnS+9AIUDCO0sRL1rfCHuOJwzf5sRd/c0de2Kyih8p+xIREOxh9Py83ELK+vIJ1Jsc5wBWRyOH5YRVY91qR8UQOtsqLLpUju1HFo+nmwBqYPFCO+WD2wXE0/Q3EyVv4p7AbmmliNxtARRTPdZzuisdKdSbLNeYpc0FQC32HXkxNtmzwR2OK7cwawj1TIXGhnu5LOsWAV63kouxh5nJplviyDt6bNlIMSVefM423tCGR39+9PmAcc2iVsN09xGRzrSA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by DS6PR12MB884699.namprd12.prod.outlook.com (2603:10b6:8:4c7::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 15:22:06 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%3]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 15:22:05 +0000
From: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org,
	linux-leds@vger.kernel.org,
	dmitry.torokhov@gmail.com,
	lee@kernel.org
Subject: Re: [PATCH 1/3] leds: class: Refuse sysfs writes once unregistration has started
Date: Mon,  7 Dec 2026 16:22:01 +0100
Message-ID: <20261207152200.2941137-2-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-254248@kernel.org>
References: <20260709101210.104975-1-david.lee@trailofbits.com> <20260709103011.60FE51F000E9@smtp.kernel.org> <20260723112813.GA3363113@google.com> <20261207-leds-unregister-v1-0-aambrozewicz@nvidia.com> <20261207-leds-unregister-v1-1-aambrozewicz@nvidia.com> <sashiko-outbox-254248@kernel.org>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL0P290CA0006.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:5::9)
 To PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB5974:EE_|DS6PR12MB884699:EE_
X-MS-Office365-Filtering-Correlation-Id: 72729f45-5934-472e-d296-08df5475da11
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|4143699003|11063799006|6133799003|261021121427099003|18002099003|22082099003|261102123227099003|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info:
	PxOudkFu34Xd2obCnWIZ2nW6jlIhZdR2EMdEDGOXd523UB/b5364zn1S2UMv+HPde8wAXTuY8rvpLWHeUE1Dr+YPAIS0QcGPjbWiTmRqT1N9R94YqenBuijBib0vbT+0rV2vEvdjHc22iiwgnqQJxD0CydkPSCOWAWy+koS+G+2ViMPBpNqjMDOXlpe2jpfXD4PuKqWBof8dND4+qaPTvhbMANUgzvLs+2NI9hDvDHJWiQ2Qwgy1aplVejQRqKRtgsxMBc7CFh7Z9nSf+MG8CE0KDwaTTovkDd8x13dDy+A2tegqZ1/QMc6fJzfO+JWgkzuWJ/5tN4ZRzhlX+RXLOytsBxfRNUhauSaKNItppn6PmWvihRk6KrFFRNj9VNZQRtbhKV1PCav7/DO08MIG7MEEmbIktk9K7j3oVU7yTRjNVRUYDXX3AYcntg0yEMTEM2rSNJVYzHHHzpnzhNo98QYv6Um0olKUYq0jeKqZ5CncJRgM8as6Nh4ANhWrPEtuWCalA4qg9cqKn2t1CLusQhJOosjkwtMB7To4X6+OIxp2eeP8trbyoGh4MrmAG22sWJzFwgRDKFY5zx3aMLh1IKm7KJ4cAaaWjGre5vyd5ek8OkEWxVsg94c5CwZwrTf3l4hE9EQiGEBlOlk9M3oeCMc6CDU8loz0VYrJStASGmo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(4143699003)(11063799006)(6133799003)(261021121427099003)(18002099003)(22082099003)(261102123227099003)(56012099006)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?u1kAJyv8wilS0nKyxZJ6nXZtgAq0lK9hIhrWKStyolDEZsNcS8Rxu6F3AlHf?=
 =?us-ascii?Q?9NIOScOiHhcAmewA4xQ3lkei6tpqYwAxST+PFcrQgnds7xUaw1nAuDqVJSRN?=
 =?us-ascii?Q?9jYyneA71GhY//BA25haj6rLG0mfEVul0/qbUgKr0mVZn9vwjhr8pz+GYq1D?=
 =?us-ascii?Q?fvUOlNVoxwNuNl1sLMpOKOSW1M0gXwqsykq+oQmiFIKkOAifFSritX+1Xbln?=
 =?us-ascii?Q?cv9R8bSjSLXrn6+RYdUAMb2ryBb/M87WGfi6NOZUv4DyB2mGJbHQv9zyxpdz?=
 =?us-ascii?Q?iQGJ8WJpX7szdolszdl++xNe3N7dAIzwtVgIprwJxTkBeA38un/BAYVYaQ3E?=
 =?us-ascii?Q?w79PP/TLZw3/ROHUgeDmVvOZUbmt3HsOYMJGJPfrdashjNErVCYMAxK/a0TF?=
 =?us-ascii?Q?tzelsmq7bd8muTtLabuupGoVJH6P8tjdXfsH/QJ8+mku2qjIV9+Mg+IJAmBO?=
 =?us-ascii?Q?0tWLuiStYaeKR1Kj2PbVwBa5PMXWTuhU3WlNN117sST3PtoUylRtqutfxEgc?=
 =?us-ascii?Q?bQoZwa0UULVOugtsv2z9Fqvzat1rPtx1oViXt+DTd6j0rkQ1YrXliWNMlCZ9?=
 =?us-ascii?Q?CKz7CyDOlo2+cuyEcluq0RHuxSpTzKZzcBoAW8FMDNiUOXALw13WFj6Q6z19?=
 =?us-ascii?Q?RY8wW5kvwUzb3kGR2Q0+hemUer7SlUUEoaonmJpTXAVvB6BwRNSEOF5fd96w?=
 =?us-ascii?Q?KRdbtoHRmZcq6KRQlajPbCmUZ/JGksvgFEQBzc9Ytshn/b2c2EOaRx/r5Kex?=
 =?us-ascii?Q?tLWYz53YzMoZvEQhmQJP6l1zqwnLhI0IGW/qo5S8WaRjkCBy0legBdewOIFi?=
 =?us-ascii?Q?E/Swu3RGRos+664haMnlwNBrrvJUN+MA2gcLFeAZuKzix+5/syEHNGxyq2Ee?=
 =?us-ascii?Q?8h+31dleWyUTvMUvXs1IY6a4MBiF6eyoUioCoxEjRpLmIyHEXGqwu///kS6T?=
 =?us-ascii?Q?TY0CleROZIfBW2N3wIXB80i+UmxRGtQX/5q4cAKjr7EC5pji9F8LK5B+96MX?=
 =?us-ascii?Q?rl7PPX9os0DA3NV61DrfBWClsDEiYqzsa3yLENe61TZmCSziK3iyoBU08Lv4?=
 =?us-ascii?Q?hwEksZPgJ3VQPd7kuZRFNOmjBI7wFC4qUI0HUdTLN4RvzFYPyIT9uhVKj6+Z?=
 =?us-ascii?Q?ERNflHz2JVsX6AKr04bSQDQGgpLwG3oLjKvZMd5cytt7K7qK6e3Ix5YGOpP6?=
 =?us-ascii?Q?8l16js2SReZOOc1tkB4NSwZyu/LP7x7a/D/E1/Qij7VUTmeWeOagEkhj4f6v?=
 =?us-ascii?Q?YhjN7Lvr4WragVqOlabvV/S/LdZ904apO3bEIT7A3B23w+Oqes1nMfb+CF1o?=
 =?us-ascii?Q?KxYniE7uOZ4Z2cO4yyS8NkA1XO3kitx8PE1+ikjuAC73n/n0CptPXQlu7vAm?=
 =?us-ascii?Q?f7ROlqJHkvdgF8bYucoS0EiaZgTpOPw+7yrDbhZf4QcdZphAYG28gCZubzIY?=
 =?us-ascii?Q?G/xNGns1wRyek+GawdoykcJVi4//jV+OvLsu2MAnL0Hlwjv4163bars3jkKH?=
 =?us-ascii?Q?zDNvGUlUkThdQ8M7RnmwBsJX5rTXTDP2HQxpv5/8iM8Q89JWFjvRgQ/duzI4?=
 =?us-ascii?Q?kVSB0mTOrK3eo+BG9OGWanz76zwp8kHsS14QiIHIPNtDEp91pu/uKSToGttd?=
 =?us-ascii?Q?AUoeESrm8AMLdsjgJbHJHdixIYGI5MRNQg99QvCS4MKXlK/titw4RFrqhauL?=
 =?us-ascii?Q?j7Loqoi6MhWFeCkJzsxX/4vG4eAKmDyLMMuSBfxox2eKMryYL0a8Hr244G7v?=
 =?us-ascii?Q?kFH2EG0myA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 72729f45-5934-472e-d296-08df5475da11
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:22:05.8366
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9d8e5WK2ztfEORPRJP6N3ptChDfbZToyPp+iNIF8dS/6lCxU1M7BH+Pz/6l5AottXr7SIXPzw78n9pCI7nrQNw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB884699

On Mon, Dec 07, 2026 at 02:33:25PM +0000, sashiko-bot@kernel.org wrote:
> Should the commit message and Fixes: tag cite 14b5d6dd40b3 ("leds: Fix race
> between LED device uevent and actual attributes creation") instead of
> c3bc9956ec52 ("[PATCH] LED: add LED trigger tupport")?

Yes, thanks. I plan to cite 14b5d6dd40b3 in the commit message and the
Fixes: tag of v2.

Adrian
