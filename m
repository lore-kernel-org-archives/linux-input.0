Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796677344;
	b=WxJVyI3WWrDW3dNTFQVnbesBuC8Uno1/cdYlAtJ1LsUnJ5QohSPvslcljbv7FtMyBrA3
	 NsSwHEu6DPkF7NI7P1gk416riJwQRPOFCOXAqxrmCCKUHrwk1p5zB6f+i9YKdad1Fd8y6
	 M1YzMEdssRiBcibbVOjNA4E6FWvxRq8kN1+JK/sVXQn+uQnn888ekWgTe+9OV/6sVS8w4
	 mQRRUxNCViHX2VXuEQa/08cSp6Bnxsh0/54sO/OLz2iGGAoth8BAi7Wbqvq3QPrqwBl2p
	 fcXqZzt/+GzQO1Wjf2tTRY2IQfTaYT11wMtrluxtCNcRf0ectMk9ih9Z8jroHmHAiEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677344;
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
	bh=v+DsX5GNVvXIxjVBHdtjY4Au9ToELY/53YPj5SEilD8=;
	b=Y9Iz2VjSpL7JAdv3/WWVM6Tv5fe0IsYV4YNDrF9XS7QAtizh/mo8hyWM04cL+EQejUeU
	 SHzZWZ4RkuwHk/3DUKEdMIuLCidU/2xiQXc/SjO3k6mbs4ZJkfsS/3XdJCQh0ABQg4YFB
	 VD0p9yBJi1e1/nDNKUp6EoouCUgdtDWevHkx66OY9n3Fiv13mPt9tncBcYA2YU2b7XW/3
	 prY2M5w4Vz3RefeJhM+IZYp9W9hc70/Omad65IyVzbnHT9B1fE9ZOg5m8nldAQC4flScj
	 bKrPxcWes0XZ63mApRmTbG8Oc5PB1wJrTtfmZJI3HtOmVZXd87UhIGRtrz67QT9FAaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bJNEP4sp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.23
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012023.outbound.protection.outlook.com [40.107.209.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD54606A682;
	Mon,  7 Dec 2026 21:02:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FD54606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bJNEP4sp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fAmHM9UWNrE7heV/PsPjgZqQlqwzRJ6QnsvD395cpvXgXWamPRk7PBHoO8gF/h9PoFRx1jev7d97Nzwj2wnAHe1PN5o9rzRDYlvaBCqyhqSXUbi8gO4LF4wP1tfnxQIqgGCdn9D9jJmTFEOIFM0FDwfkMhkC5HJMO7vZvXigZ4aKt5TgK6MrQOGh8xoPZ1VGE7+RE8Fk+6+GsHWLlfi3F9qnOYNpsPJHP/EePFi2tk2lMeR3n3i5j8APnIn2nVM6hPCMBHgj3PrcVBxXIgt80V5hgVUgHby/BmB0TpldQdDCjXWsu2ECAG3ImIGM61xABLbkhItE0cLNgqXpW5bmEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v+DsX5GNVvXIxjVBHdtjY4Au9ToELY/53YPj5SEilD8=;
 b=MFWt+VFTuP8zjiZVFyGnW1C01Q2dA+uVp7T5QxS8FEo8Q2TvDe2MyqO6UmwjPdXIAvQxhkFLLQbUmpVKYSZ/pdLqPQ+y4Jk3lBbIBzy1SNZN6cV11nBFYuUnzPjrB5bZg7+xZkfMUQ7cHEAUvPDqEvyLY1MFnq/gc9rmYZqlEHBSE/cK4YetzryIoiXjxAeqbG19DCYPniidPEeIYgML/8krKGyneQ5NHg/2wzJRPceH5FZozStlgc3BmWXAW+7UkQEKUVU3xPCbxSnC/fIbKlrDfEZohI2OCr39k/QDi8bL0Vm1wKp/jhPwqg8bKwROIVbCMBBJ+/Eyebpy5gbOwg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=v+DsX5GNVvXIxjVBHdtjY4Au9ToELY/53YPj5SEilD8=;
 b=bJNEP4sp0y5TilN3XiT+wCN7Mu6bWsiC6QOpwnVNJV9hBuvC8ggV/5hSCAjGEduoY2en0NV5jzeL3BIo7dT6fCXSAsBkIPUzSiaWdi3d5dkjxGe6DOTapDv0BPJBLQunjM53dqMBl/q7UGIlsS3ravyJ7mglvV7NXV0fKCDcvckzdrPbgk6onNX7AqqYcs4TQSL58vSsH5F3lZWuDAelj/lo0vWha4uRXeiGnLDg+/ysn6klffXNIqXhhJe4466VSBwif8c9TQ2xlMEJ4tChdvIFfaZ4a4i78Z80f1t+vywlUJSuWtmeK9nudBZSLPgJCvFYK87Jrig0LRjXqEPGvQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by BL1PR12MB5851.namprd12.prod.outlook.com (2603:10b6:208:396::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 21:02:16 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%3]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 21:02:16 +0000
From: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org,
	linux-leds@vger.kernel.org,
	dmitry.torokhov@gmail.com,
	lee@kernel.org
Subject: Re: [PATCH 3/3] leds: trigger: Do not attach a trigger to an LED being unregistered
Date: Mon,  7 Dec 2026 22:02:00 +0100
Message-ID: <20261207210156.3639516-8-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-254323@kernel.org>
References: <20260709101210.104975-1-david.lee@trailofbits.com> <20260709103011.60FE51F000E9@smtp.kernel.org> <20260723112813.GA3363113@google.com> <20261207-leds-unregister-v1-0-aambrozewicz@nvidia.com> <20261207-leds-unregister-v1-3-aambrozewicz@nvidia.com> <sashiko-outbox-254323@kernel.org>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL0P290CA0012.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::12) To PH7PR12MB5974.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: eae94ddf-e5f5-4837-f27f-08df54a55fd9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261021121427099003|261022075727099003|261026121527099003|261102123227099003|261009223027099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	Yp7dP5xJkrOkhboVigvgpc0Qa3U7tVQ55Gx1Zg9eWzjPlMTQER1OonyRKH/nkQJUFiBRqf/M+cuY+/i9tvWFCmMRDPKVTYaLe6w2XO5/Xj6hzg5rMSS/BVOxmzLR/ymZcSwc7O+dKnfuZiFH8yl5eDvwOg6jlncb9rziNKGrDF8Mk5OBNXiL+LPU5bMkou98dgyVocMCXGPuzbaK8bFpRvn8Qlg0nPmwZ3W+xXbztCNM3L4m9hMxdmd1BuuMBLsaHk+DreJ2o+Q0HTD6RF9rQjDfEaIYAVxw3rhNvx5sP/qhw4j22STh080hoan4pGVx2WKmwrPQ9Uom0pRaljtempZVoIMNJtMLidPpLh6hyBWcKM9tKCpBwDoE/9UyWplNCjr/tluS4185ASVJdvPbcB0cxabLhnesI1sCnS/hXUyevQvEy7tQs6IOwSZpo8kMqRBO9CSZgrsDvruHcql4GWUf++9kUs+DsPLTNOygw5vA2sasWHOzEXBaisnJ32GMRYjGOSjmXxjD8HV14ASKe7gwkcnWUuy7vygLsjtDk5m4Ww35a2QPtJvC1OErQ7RpSt3Ssb4SejWki+m7srE10UWSKDyA/X4Jg1eQ4FA0OEbmczHrpa0bSvEZnrUsB7cv+7r8BSeFJBJuJsjl+hmv8rkli+ETDFWRFqWDroZxXb8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261022075727099003)(261026121527099003)(261102123227099003)(261009223027099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?LdAvLh0eOYZjKzp0BZVPU5Cu4KzhyOJPrq3FgCgPA7KLakfHktFHNMfz8PKw?=
 =?us-ascii?Q?2oovoKaJ2EIoYagtMw1f8LcHREPa5bAyGFYTEUOzIVbGlxQ/+tC+Yqoq21Qo?=
 =?us-ascii?Q?f2aQeeqh2a5Ih/utQu1tLGDwqu1C8DlhIhgOIDfZ7csUfvC3Q0PqqxvoKhbG?=
 =?us-ascii?Q?P6RBbai3khB//9iPrq3pShMJbSh6xWWE3y5rb3QYKExC2+FqpQGFIrd9psDK?=
 =?us-ascii?Q?FBEeZCT4iiZ3HfdHS9B643864Zn+eAChRafaBOCbXQinZEKYu5FIb124izma?=
 =?us-ascii?Q?L15Au8hDYkQVAAXiR6ap1yEDCJFRLP2vv8KoGQtffQF7DvqO7Vmyv2SVHnc1?=
 =?us-ascii?Q?JJhTT0KCChHaz/jMgPsrRxcGKaNXIpKCmHGTx+KdSpksMjddGFzZknaB1ZWh?=
 =?us-ascii?Q?6AVv2zj0K0CB6bXfDKYGEzo9/6YwjHokmfeSeJmTJyfr+HKpScaRMmYfhS4U?=
 =?us-ascii?Q?iMnbaznlqDnep9XPoonzIsYha3gJrsj9akIzMQU8VJS3NXjQvNl09RuQmWdo?=
 =?us-ascii?Q?e6si/CMB56o3qjrcW6qhsQnhedzccwityHOL3wavwdyVhEz9QQwjZNWvEUwO?=
 =?us-ascii?Q?7Ue+nuG59S2XhciOAQN4HiwoJKH6tsElBMAhXFsMk6OyuOWPuHeQoEb3MqWq?=
 =?us-ascii?Q?8pFUKYOhWT+PJ8YWVcxFg/uaAEEb9/IHvG2eOhnLVRlJbbikFNVklFQAYy4Q?=
 =?us-ascii?Q?tpO7CNJpcXBGpib4dZ+U1f+VBHayO7/KrSv2IyTGaZlOtuRzawrKdAr0sXkw?=
 =?us-ascii?Q?RmPv5Z6Wm4B3yasp9us/2gx7aHO3din0JM1J9rcv3PvVHPZyQOoSn0atLsrE?=
 =?us-ascii?Q?Bu7igvYT4nhFho4kgNZ+NMZc2ICG5WCOIkiETkSOxtHDQ1L5DE7kS2b1qySk?=
 =?us-ascii?Q?8CCDFgXo4XGdd1pZgZfQIblHtowZ/qybJb6L5lu38b9aSJivyreuyEI4Vh4y?=
 =?us-ascii?Q?jvCjJHsU+29dVqzI0L0FwYKBLsaT6miigIRDQQynZZEUUTOmoKj0K4gqkXUL?=
 =?us-ascii?Q?/QDO2r5KuHcbDiBlqt5WGo+y9q3jMlJK57qMLIUMoiWAtiQF7SpStfLfzDbQ?=
 =?us-ascii?Q?G6FLu+pkaskWDRVnj6Qsmy7vJD6ltLFRAp07peSI8Z5FzJ8gfg00+tnYWWoF?=
 =?us-ascii?Q?JU3SrMnj4VDg620b5TDC4Aq+cJD0QCqvLoQTv0lSCymdTa/54bxqCCQuhKlT?=
 =?us-ascii?Q?daflgmBJB3tQKD5SS9BeNImRWW3y8uT+sGut4tOHdXwT6o/otET+xcAVkCmx?=
 =?us-ascii?Q?c6WplX0Uxqoqg6wV5scHZFgaRHu+RddYeug53ANEJeCkMNGDZqT0XDlGXWC4?=
 =?us-ascii?Q?U+RIzWqvA0cGcbNkob1sb7tc/hyx4+/e63GjduoK5muQRNjo72ev4+4tWgX/?=
 =?us-ascii?Q?Wx1eg8yz1vHM+cNnNqjoNB5G6sOBmjqt+P6fKqlH+VtfWyaEuNJrq9qPzvsK?=
 =?us-ascii?Q?t7p9VHSYMEpZI6kL0/uaczAFMuWLfvI1oeB1i28OzW8i6zeLzad4WPQA5uk4?=
 =?us-ascii?Q?rH4YtZM3Y2SY1eE8bW7yZKfzGcz5/UpyAURvsQy73rYmXnNgSyoUHunfv0/k?=
 =?us-ascii?Q?bi6G5o6qYWimFz0EKajeJ3/HqIIojR+cstLilyiwzYw+ctSpTUUTasNYlpnO?=
 =?us-ascii?Q?Ft9jCxXR8EuuC8fSM+SUIVuY3rr0J8VUvf9dvwabl9Iv3RLAnVCXN/HAct4a?=
 =?us-ascii?Q?Jstigiy/ipx8emmzqbFgYws4lB8WdjoeUvieIoygMupjsONnsxbCQ+qCTBvT?=
 =?us-ascii?Q?FOgXPBX/lg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eae94ddf-e5f5-4837-f27f-08df54a55fd9
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 21:02:16.7531
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Knh+Zl6K0GYHvLY52/FZnoQeJ9UJUL/bfcQo3Rhxcr+PGTBSvFK1imhYwVfgwvC/tDEgGxcMNIDRjiaH9e0XMw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5851

On Mon, Dec 07, 2026 at 03:12:31PM +0000, sashiko-bot@kernel.org wrote:
> Since led_match_default_trigger() is the only caller that sets
> LED_INIT_DEFAULT_TRIGGER and already holds trigger_lock, checking
> LED_UNREGISTERING there before setting the bit would avoid both writes
> during teardown and remove the need to clear it here.

Agreed, thanks. For v2 I plan to check LED_UNREGISTERING in
led_match_default_trigger() and drop the clear here.

Adrian
