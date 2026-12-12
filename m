Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797038330;
	b=vl0iWB3TnoyjpA4TMkpTA9AOesuaCt8hFxCronjm4qnIMRrz0QNuzh050wc97JZNH3Bb
	 z3F9Vk6NcBGCFMrujPYxFtgPqxqD7JIlnLW/jwc7gbf5xuIzv0MpJuwSXRq4oWdwY8Asf
	 XrrSBYdpv8hzE0p3iIkfWB0fVzXpjEcmRRSU3OIhU/ts4q8VTRng9jTSYDMV7Ot4VYec0
	 NOK3gtrCg7m0phGL5lcS+NgMBvyOxnpUHSAX64+EEwUv4ChD5HG2zzypIN8+OvaZGVIsw
	 RB445vbx/SkvNJhVGkTgGADrfRTRQPI66oLAczEslPFM7OWYqzfRA3mUkD6RvnKGcpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797038330;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=Gp89PvQE/hyOuFPgyUPvnlJume76cHT8CS2NwTeLfus=;
	b=CLCh/w2BClzLQ5kh/iE73Z4mXAahpP/lI8CqDrQl7d2l5VTZKUhiyQWgTYxZMvd+Csyg
	 VVru/EL8J43FPRhm8dOJmFOzyQ9l0lzSVx/QnF8CdLlOSCfj+DtOS0k4f5zlpe9VcWazc
	 4lgoCGHPNMUU4r9Nsjf+u9WJCbs+XIqng9ZlfU1hFw/SRUgBNi6Gg2y/yK4O6DNqvHv8C
	 nXcn1fKwSCNY4sXPzF/my/fEOMxVb5M+gZxv7h5v5+Ry1KeSceEv5Mg1AZMbktumbJDtL
	 fbP/QWLhF8UrbMg8xT1JptypWNKhwd6O0/OW0O8/z67LtNyZLtl+P6GpWbPY7NQrnfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xk91WF+N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.69
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010069.outbound.protection.outlook.com [52.101.85.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 213E4606A31A;
	Sat, 12 Dec 2026 01:18:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 213E4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xk91WF+N
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nB3w4N5BBaxly0SzTlq2OfONvCWLoBVWBOYw0gpuElSekdxbEOj1FTRzzlmMqF8I7oiCvxbaV/Syg72m1+Xhjvy6XyY+kgXYvNpY3mo4R8f1cLJTxr36rt7V9Kpu7t+bsVMCEWJyQjlgij87Zvh0DUQcijf5txESc/BizVrcIHric1xBJ9bnReQJjm/QNipbOFY6nTSrmbcOWLZUe7BPMNfVt0EThnCmpY+7+vjzMqHs/aBPYks14KqvTQ19pIG+JjAdCNB5qbDKwN1+kv9BdQoUmL9TCzyJRv9FRSL+BDP9tzF4OElh5Xw6fcN62GPHW9GRR8ZJiu7woI0gq1PV+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Gp89PvQE/hyOuFPgyUPvnlJume76cHT8CS2NwTeLfus=;
 b=aDP+KErcgV0f3BiOnlLJPkaOOPB3fBwFDemCNsj+hYDcrKhG6nKEajq6qo4977E8paZLd6mpZTiAAf7RzfjnNTkJUzArVyGwZOsdLk9Yuw+DrvBgwIFJtYO51404ukHhsPIWs3fnVpHWP5uyUN49tglKCsfKurBeiS8O65D7tVIYlUWIS86O7JcxJ6iZR6Ue9CQu9MbdnFDdn3Nq2yg4s6l4RJieGYa4hsvkPxwKy4KTvbMDftsQUyushqN2SWnvIGgyafjQTOf2mwWlE/lTZDAsLKQm/CCEagw23wFiDAjsmA6VMWQAlxgwE12+zM3lqr49z3wMDvp6cToRYXp6QQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Gp89PvQE/hyOuFPgyUPvnlJume76cHT8CS2NwTeLfus=;
 b=xk91WF+NhV4PWwFBdc6KhqCRz51B+yDRP5xl6zNUhc0MGjPyE+oCDMQkFQXHaL0DJ9mhO9XF+miVi4cRBQzCf7UGHH9eFOAukopcWNa9QLvrdqroLClXPHAxGLeQX70P1U0PQk5FycxxPRozDjeP7Yfntr4PXZkHT/GIJ3KIGuY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6550.namprd12.prod.outlook.com (2603:10b6:930:42::6)
 by SA1PR12MB9469.namprd12.prod.outlook.com (2603:10b6:806:45a::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sat, 12 Dec
 2026 01:18:46 +0000
Received: from CY5PR12MB6550.namprd12.prod.outlook.com
 ([fe80::b0a5:664e:bd0f:3f14]) by CY5PR12MB6550.namprd12.prod.outlook.com
 ([fe80::b0a5:664e:bd0f:3f14%6]) with mapi id 15.21.0688.015; Sat, 12 Dec 2026
 01:18:46 +0000
Message-ID: <400e2b8e-fe41-496c-83f4-2fa7f2149990@amd.com>
Date: Sat, 12 Dec 2026 06:48:40 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] HID: amd_sfh: Limit DMA mask to 32 bits on
 pre-SFH1.1 MP2
To: Gururaj Naik <gururajnaik166@gmail.com>, Jiri Kosina <jikos@kernel.org>,
 Benjamin Tissoires <bentiss@kernel.org>,
 Basavaraj Natikar <basavaraj.natikar@amd.com>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261127044717.129941-1-gururajnaik166@gmail.com>
 <20261127044717.129941-2-gururajnaik166@gmail.com>
Content-Language: en-US
From: Basavaraj Natikar <bnatikar@amd.com>
In-Reply-To: <20261127044717.129941-2-gururajnaik166@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0296.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:21b::7) To DS0PR12MB6559.namprd12.prod.outlook.com
 (2603:10b6:8:d1::6)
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6550:EE_|SA1PR12MB9469:EE_
X-MS-Office365-Filtering-Correlation-Id: 74703f45-8071-4453-bde2-08df57edde14
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261028144727099003|56012099006|261026140227099003|261026121527099003|261022105027099003|261102123227099003|4143699003|11063799006|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	Aub6lxYo74CfFTqotqCLsQn5jJtXXtFvb1e0ZdkY2+orAdM/GZCMTCRnAHnxG8dCF8VMxUxA8hjHmuwb88wqM+wZKYxnnY+cPnihQYV1j4aL9gAOCyeWIWZQySoB/JbAZykaKxd0aT41O8vFUJNmoxfkcsrMigh3EuQuveL8Fco40ev6mrDNfNz20E5qUujk5siHN0xGdy62I/dGzv3Oouy+kgg3ckF2TGcjkYTsIOCbaenJiNNetWIN5LNkVLpvSekwxPETmUoDX/3FTXMkKa4cBB6oNvFfiGot/NvdWH5zXm4w/8h7G39u/Jh8qRpwmLYN0tJZq4nyNJLx6CLAtMMQm1pz2a2HyheJpwVfLcOMZJXs7yrtj+5GvilBkYwTY3AyLD2SS5z0pBR62uQ/6ZbwvMelr2XKmTRJzxAbOGzLrMK4xnr4av9gh2lC1RRccTmwC2xy2NEbZZftUS6IC/wSsDeB5CfsUbyTsIhC7BL10dBYfNjZ8ozGRwsniODb5tUow4lIHIWNnOpHYIMswvxtKFqlZSSb7uyV/Vp5m5qUZUjctI0aO9VSxvXP7r+sjBstq35X1VJZxZzXdGIc1yTcYcmPf54Omgr/jGtbV6VLoz0LSn5gnaK3Sn/0VBe0Z9xN2vhqHHsXOs36dQCrqUU1I+fJ6SutTGZO58ILFz4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6550.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261028144727099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(261102123227099003)(4143699003)(11063799006)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?My9wakdDcWIvRlJrUGhQV3kzYnJraS81QW53c3ovQVJrbkkyejMzVjJLQVln?=
 =?utf-8?B?VUhuL0tEK09KT2JyWXJZWTVIdTFiOVhnaFJqVnE0N2NGckhhS0F4dU03SFpD?=
 =?utf-8?B?YmQwNnBZS0FuN0srZmJ6R2tOSWFkTDViQTFLS0F1VS9ZMFVzNml5K1FoZ0Rh?=
 =?utf-8?B?S3JIYURwOCtQdEIzYjdhblRHclJBMXczakZiME1lVlBxQzc2YzZUbHIwL25F?=
 =?utf-8?B?dFJOV2tQaDZ4R2I0NUJ4bENWdDFDWXYxbEkyRG0zdmhpbFN1ckQvZ2NJZExM?=
 =?utf-8?B?YWdLcjFLaTJvZ1NaY0JuY21tUzB5SnJkQmwzZ00xY01NUG5NUWVzMlF1NUNU?=
 =?utf-8?B?Z0lrUEdtWlJYQ3FrdXV5bDM3MXBldkhHVFIvQmtUY1FVSmE3N3ZWSER2b0xZ?=
 =?utf-8?B?R01uQjFOVXY0SEswdm44cHJ6a0Q0NUJVYkp3bGtmZU91SStEVk5RN0Q3ei9H?=
 =?utf-8?B?RlYvc2VGRE5wZ1F1b1B0Sm96SFZ0RFZUZVlHcUJvV09vekNJVkkzZDE4LzVy?=
 =?utf-8?B?Y3B1WnBmTWQ4bVZYa2F2NHpBUFlQQ3pLSDhhNWNhQ2dQM1hpVVU4VlR4NnRX?=
 =?utf-8?B?ZERvejRxQzg3QXc3MlR3WWcrb2JsRE5kc2ZxUk5LUmtqTXVFMUJSOEJiMVhS?=
 =?utf-8?B?TVFhUUhMd1RQRml4UGlyNlZZNERVQStRQTZETnBkMHl2Wm83U0tlbUwzUUxN?=
 =?utf-8?B?WGY1ZjFiaC9RSW82ZkppV05Dd0FZU1pIODIvdWU1OGkvT2pEcWY3cFc0UlRU?=
 =?utf-8?B?enNVTlNnMmxoU0pyWW5lSFVxNzhJaGJ2bVhZU1hRWEtlWGxYSndScWFXT0Fy?=
 =?utf-8?B?TzZkWW5VWUdlUEV2dkMrZVE4RW92cnJidE0ybitTY2J6ZkV0Ymc0NTEzWGt2?=
 =?utf-8?B?Z3BtMXl3TGpnallqVTVoaHRoekpibFJOWjVqNGdObHdkSDNQTllYaXllelY3?=
 =?utf-8?B?S3h0Q094MW5OVWFQV1ZXVW12aFloZnl3Q3gxT2M4M2lnL3FNV0krK0FzQW1r?=
 =?utf-8?B?bEplODk2MzY3MCt3dFNiV3cwSkxUSVRjalZjcHhLaWZlWTFGdDZadmg3U3N3?=
 =?utf-8?B?Y3NhOUtRZlQzNXhHVWZacDNCRndvUzY0Z3FNaVhCVjFvNHRFOFc1ZTNXNXov?=
 =?utf-8?B?K283R1NqdWpySGp5SEpsbkd5L1l5Z2hQbkZzT2Nkck8zc25vOEVTWDVEenZ3?=
 =?utf-8?B?Sm1NL0RpSXRvZWFGbkMwMzFnQmlxNTd1dGdKc3UvcExybTdlcTMvRzVOMzJR?=
 =?utf-8?B?bU10L3RKQlcwNy8xbFhpdXduNVl4R3ArcHQvRFBCdEExOVl6YndRKzc4M0l4?=
 =?utf-8?B?WlJEd2s5OFNISW9YaWJFNW45TEdnQ0Z1bTZJN3RRVmZkNW1xdkw4U0JPMUlQ?=
 =?utf-8?B?VlRsK1JsdnRubjhnM1NFRDI0VUsvUDZWYkxiVlNPU25acmxGSDNvbE9XM2JX?=
 =?utf-8?B?ck85WUd2bTZpNEdzYzQvdkZmNVFiMlhUc05hQmdiRHdscGtvSFdnbndpbDRB?=
 =?utf-8?B?WWNRTk91ODhxZ0c1b29uWGFqWmNaUG55ajBlVDFNRHBYRmpvTHF0cVlXaTdS?=
 =?utf-8?B?bXE3L0JsQldpQWwveFRFY2F1OVBZWm44dTJ0UHB3TUZKbU5tbk4xNnUrc3Zn?=
 =?utf-8?B?THZzMzV3UldxQThxTzE1MWxFYjNjYmk0L2dQb2VZUzdrN3c4bUdrd1RwV3E0?=
 =?utf-8?B?Qk1rKzZGLytxUnVOVitpK1QrdnVvR3FQRXhqeVd5N0lhT1hvRnFHZUJ5UUlP?=
 =?utf-8?B?VXViTFRIYzJOcDRjQmhvenV6aGxqTmZZbktXRHpmdFpOMkNqVkh2SU5NZmpT?=
 =?utf-8?B?M2JMOFFCeXcyenNnTlN6dkZzNjhrWjlBWGNJUHgyYkUzTVVhemtWc1JIRTNO?=
 =?utf-8?B?WmtMeDdRNCs1OFBBeHViNUsrZ0xJd2tjNElmZzFXd3BkU050UzhjMFJoMWhq?=
 =?utf-8?B?WW5pcXFpOElwcGh6djJDMW41QzE0dXRRK0Q2N09idUpLYU5LdHRnQUY0MzJl?=
 =?utf-8?B?Y2w3Z3hKNHppTUtFNWtCRk1WbkkxK0VvWkVuS2hlVFZLYyt6a3pkVUN0TnJq?=
 =?utf-8?B?b2JjcTBna1ZGaVZpcHY3K0k3UjdhV0VBQ0RLR2pvRlVxVFdxbWRUNjRER3hx?=
 =?utf-8?B?RUovTnZ5NkZDZStWSWlPMHBHYU5Ud3orTkxmTU90bmR1am5icGxyVlpyLzRP?=
 =?utf-8?B?aU9LNWs0c2E0NjVaNVZQOTR5ZitDRjBkNUJaNWV1OHF1WTJLNll2RVRRM0Vi?=
 =?utf-8?B?UTZWNU8xbkswTmJITitUZmNWeFp1NXduUHhIUXhna3VnUDRHL3ErQURvNEFW?=
 =?utf-8?Q?ZfJ0juybuNSS23+P1l?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 74703f45-8071-4453-bde2-08df57edde14
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6559.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 01:18:46.3766
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PvBvmrSKajxiuq0/P3b12LyieyjrLcsqfty5NhVrmO7tIg8+C4s6LdVIUjDrGo2avpxxKixIMeCYJY/+or7QQA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB9469



On 11/27/2026 10:17 AM, Gururaj Naik wrote:
> [You don't often get email from gururajnaik166@gmail.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
> 
> Commit c45d2b54cc73 ("HID: amd_sfh: Use dma_set_mask_and_coherent()")
> switched from dma_set_mask() to dma_set_mask_and_coherent() with a
> 64-bit mask, allowing dmam_alloc_coherent() to return sensor DMA
> buffers above 4 GiB.
> 
> On a Dell Inspiron 7405 2n1 (Ryzen 7 4700U Renoir, PCI ID 1022:15e4),
> enabling sensors with a coherent DMA buffer above 4 GiB (e.g.
> 0x110ff9000) causes MCE hardware memory corruption faults in active
> memory. Limiting the DMA mask to DMA_BIT_MASK(32) ensures buffers are
> allocated below 4 GiB and eliminates the MCE faults.
> 
> Set the 32-bit DMA mask only for pre-SFH1.1 MP2 devices (mp2_ver <
> MP2_VER_1_1), leaving 64-bit DMA unchanged for SFH 1.1 and newer.

Please change subject to 'Restrict DMA to 32 bits' and commit message accordingly

> 
> Fixes: c45d2b54cc73 ("HID: amd_sfh: Use dma_set_mask_and_coherent()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gururaj Naik <gururajnaik166@gmail.com>
> ---
>  drivers/hid/amd-sfh-hid/amd_sfh_pcie.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
> index 1d129f30b48a..fafba3ec9ced 100644
> --- a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
> +++ b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
> @@ -484,7 +484,11 @@ static int amd_mp2_pci_probe(struct pci_dev *pdev, const struct pci_device_id *i
> 
>         privdata->mmio = pcim_iomap_table(pdev)[2];
>         pci_set_master(pdev);
> -       rc = dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(64));
> +
> +       privdata->mp2_ver = (enum amd_mp2_version)id->driver_data;
> +       rc = dma_set_mask_and_coherent(&pdev->dev,
> +                                      privdata->mp2_ver >= MP2_VER_1_1 ?
> +                                      DMA_BIT_MASK(64) : DMA_BIT_MASK(32));
Could you please change this to just 

rc = dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(32));
if (rc) {
	dev_err(&pdev->dev, "failed to set DMA mask\n");
	return rc;   
}


Thanks,
--
Basavaraj
>         if (rc) {
>                 dev_err(&pdev->dev, "failed to set DMA mask\n");
>                 return rc;
> @@ -498,7 +502,6 @@ static int amd_mp2_pci_probe(struct pci_dev *pdev, const struct pci_device_id *i
>         if (rc)
>                 return rc;
> 
> -       privdata->mp2_ver = (enum amd_mp2_version)id->driver_data;
>         if (privdata->mp2_ver >= MP2_VER_1_1) {
>                 privdata->sfh1_1_ops = &sfh1_1_ops;
>                 if (boot_cpu_data.x86 >= 0x1A)
> --
> 2.56.0
> 

