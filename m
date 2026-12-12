Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797039057;
	b=UWpfdML9tgP6cROvRf66GT+Q7LQgSEtsUPsZDLvm0ORc4oWLOK4SR3c5aeUa7sRShfnW
	 xB53LFD2lEVt/zJKOTfjc8GCXDQ/D1IlwRAJbb7r4c9yKb43ZT1KauDtlZBVur/fMu+b4
	 ALcl2TW1hEAHqrDgN+9C0H6ChSxuXpvaqNvNn/ZOR06zmEOyzKzAVqm4BjWcJqvwqOGgq
	 QiMnt0mLhF+wXpUpnG9JrbVQFYVvE9asNHptKpLzucnleA6MkktF8li6hOQrVBB/A7jff
	 AN11z94t+CAlx7X4zghz5berekgTEm87TqG+Mx+HrvZVQZeoVeZhRsYy9Tbiz/H1BWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039057;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:In-Reply-To:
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
	bh=cqXfTyluIQSN+4uXCGDoEc+3/BRFyh3sEwKem+6nww4=;
	b=c6F+lXlXf2kxa5BE3b29djwgcrpE+8l3LOldez3AElmQcSh4+j2OKM1z8p4xzSekkfq3
	 6gksjfzL3HgIz1WFizYEc34SRKS/2OFAzKJpfDhyC4TtVSbZExnaSkDia25NXGpX8zMOH
	 lBcldLREiPG/rNrSE21vvwvkx15bAw5fzxwQGHGACawAp5Q0wq+pruHz1uAA/gSIF4itR
	 wS7ScdLqLDLxLJ5XbqqAz9pRfRfcR7tNJHtsAZhjGKYU3fZOVrkPPcx/26+WX3sHxeFoW
	 cBMEZqYPHh2yUTHrZQsbkC5C3/Qnq01Ow3lzhRuOpynZk3zPHIvfpfCkXtANc89OF9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GcuYo43a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.34
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012034.outbound.protection.outlook.com [40.107.200.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF2BF606A31A;
	Sat, 12 Dec 2026 01:30:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF2BF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GcuYo43a
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jHVM5xJ16m2S5C0BjlYxPjT3IFEBg5MqQ+tfEQbM23HVtN33iHzBZkOG4gJ43u94XhYId6pclahIpEFrBAeilKrvLvVVbZlkliQXZXnh0Dv5cdYlWGssm60lLWX3l0q8sJ68+CzUYVTTDPg4NF6ODHM4eVnClfyVerfF1vA3X8otRghfADUZ5TYWPkZOCu2rct3sqYg9hsAVvpd8qgj8dhh+C+G4UWGCzHtQQeGqfXP7TlfN19FXttfZGY47Bu65X48xUfGX+LN0822AgircBKcBxVmjsgLQxxpll7ppHkT/Kju4V7s/Mb2c7nh04sIe9Kg7Vm4AFK7sAPbN759qiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cqXfTyluIQSN+4uXCGDoEc+3/BRFyh3sEwKem+6nww4=;
 b=FeZ6hcr92+dUuYW+SiPoJ/0TGf3M9c45YyetXjF5xR10Cr6aAnxxrxPvfZdlsoMiL7LayBUXvTW19P9M8tCnBzndwfs8Gpoh/9qC4XW0h55+zZCxI86ajWWeJw4hcCF0oSO99/IunwSWeGSdpYHb2sSzfPJxG5fxaCmoxi5EP/hapZAG4cw0fDcP1KU2zQwr3odmHOppxHhrrVIOq/wm3EeCLIiid3nhbNe+HwLJACtA866QYlLvtB//tztXIogPtjWAw8PJjB8DND0G0643MQ3aEbveXrRSc8CfKZz8GGJNXhZ6MoqhLs0NoKjPqfHTpbCCQI7ADoGL4fKXmRVzZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cqXfTyluIQSN+4uXCGDoEc+3/BRFyh3sEwKem+6nww4=;
 b=GcuYo43amI5BYe7JwGsM8GxeA9WEObweUR9xaY80pRhZs6eccglWqoRYNpYBOnlACdakz1KH9qcxNb0ivYfI5FddJ7smXhG/DIAOh79YSkuE4zJEzE1y+5oZ8Z3Wm55J/3qVNrl9fdUOikMUJloGKtjuxWF+BTqELMdF5M+NDiw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6550.namprd12.prod.outlook.com (2603:10b6:930:42::6)
 by CY5PR12MB6407.namprd12.prod.outlook.com (2603:10b6:930:3c::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sat, 12 Dec
 2026 01:30:53 +0000
Received: from CY5PR12MB6550.namprd12.prod.outlook.com
 ([fe80::b0a5:664e:bd0f:3f14]) by CY5PR12MB6550.namprd12.prod.outlook.com
 ([fe80::b0a5:664e:bd0f:3f14%6]) with mapi id 15.21.0688.015; Sat, 12 Dec 2026
 01:30:52 +0000
Message-ID: <6a7c8550-9c69-4b9e-94a0-6e56ce1189ef@amd.com>
Date: Sat, 12 Dec 2026 07:00:45 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] HID: amd_sfh: Use a 32-bit DMA mask in an identity IOMMU
 domain
From: Basavaraj Natikar <bnatikar@amd.com>
To: jikos@kernel.org, bentiss@kernel.org
Cc: linux-input@vger.kernel.org, Basavaraj Natikar
 <Basavaraj.Natikar@amd.com>, Gururaj Naik <gururajnaik166@gmail.com>,
 stable@vger.kernel.org
References: <5609de9c-66a3-4c01-af8e-c24e6da18b43@amd.com>
Content-Language: en-US
In-Reply-To: <5609de9c-66a3-4c01-af8e-c24e6da18b43@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0010.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:176::9) To DS0PR12MB6559.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6550:EE_|CY5PR12MB6407:EE_
X-MS-Office365-Filtering-Correlation-Id: 14918adb-8faa-44c5-dcb0-08df57ef8ea8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|5023799004|261009223027099003|11063799006|18002099003|22082099003|56012099006|10067099003|261022075727099003|261026140227099003|261021123027099003|261022105027099003|261021135927099003|261026121527099003|261021121427099003|261028144727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	ppq02Gp6C46I90DirhXmyX7SSSs1W/egJF6Jt5ne57KtNe32Rh5aow+4yCQXoKtz1ViI1OapvD9yudqckkaVAHlZ+DaBurHFO2cVP/vuTPc1HJYmFSpSZ/Hxt9c1mQLTj6OvpK85outB9JifBZdkyGO9rcshco/3Di285dUS1rhqcLyYln6199eD8h441Gxk4PmprYrEhb0f0sf4A8ZdINIoJwwaF1ZgOVcu1W2fhzo5+TcF50nZ/LZVN1D4LVTK4VBHTtTTCMeCRE1PpY2jFs5X0iH9XjygeKGjZC42eQPK+DK+zjP6RGKDZDOgZMD7jn6pDmEHyQPlPymFstu4So4IY4ApjewrtcgGTQ/vuZxke8Crw7SBGBb7OWhChJ9ibV8xR3XxOZv96YL7EokddY4j3vDGrkgGB1rKo4am96hqFDDQo9Bb0XCKljGJdbmKYbIZD/JIGxmUQ8MivMWW6i1NCqnQo2B8x9i33CXzfclegjLV7owHol/UEseGhIexvLpeYvFryI4mUwkpL4zTpeDLjY7pPpGvFu057M4GTpkxW5ie5+zWpdULuHyvY5N/Y3GofhQ0JK2iad+yvM0scNVsi1hiUYjv2EGZ3Hr/zajKSMJKzmuTYlA2va43NQvD
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6550.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(5023799004)(261009223027099003)(11063799006)(18002099003)(22082099003)(56012099006)(10067099003)(261022075727099003)(261026140227099003)(261021123027099003)(261022105027099003)(261021135927099003)(261026121527099003)(261021121427099003)(261028144727099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VWVhcVJBQmF4RzNSMzFNeTlFQ0RjZnFvd2NjZDRjS003Q2VYR0d4ZC84Ni9K?=
 =?utf-8?B?QlR6Znk5YTlFN0NVSTduUkU4ZVJheEg4VXNCZmlCaEFldG05UG93cXliMGxB?=
 =?utf-8?B?dUZ5SzFWV0xlWW9mVW51UitSNXB5UFp6bFZQNEtXMXdNT28xL1gvQVZmUTk0?=
 =?utf-8?B?cC95cWk0eEROcC9ib1I4alovQ0JzN252MUJjd3dhZDN6OVZXSFZBTHZQQTNK?=
 =?utf-8?B?UkhRejZwVVo0WjBOSmRvWkxSTThKbGJ6YkZMMzFyVGU3dzJ3ZTlvdFlIYmk3?=
 =?utf-8?B?WUhVdTl4cTkwTUtFZHZLbXFXajNGWVh3OHZ2TzUwRG1TR1ZRK09Rakl6Y1Fi?=
 =?utf-8?B?MjM2UlF4MVpBMHhHalJjMDU1Yko2YTlFUlBLVTFndmtUamw0QU1CVUhxek9p?=
 =?utf-8?B?UUJwSEJ0LzdRUkVyKzFOMzVhTHdueEszeG5oNE8wVG5ocVljNi9rRGtVMGpC?=
 =?utf-8?B?UU03aWtwdno4L3VLcmtDeGhzWndUdXJJUDBXWVJGQ1BuTzA1bmNkTXllUmtK?=
 =?utf-8?B?TlR4S3dNL1RUN1RNZUJ6RlVGUkpzVjF4Q1BXWDRkY3lYWlQrYmFCR0gwU21z?=
 =?utf-8?B?L2c1OENuc0RnaENpNzlodEwzSXVHbExQTU9ZbDgvQ3crSUFwdkJrZHQ4dGhH?=
 =?utf-8?B?dlZ1NFNZdXVPNjZSUFQwbUszOE5OTWhLeERiMXdtS1lCbmIvL1NvS1ZrSFlF?=
 =?utf-8?B?V2ZZaGZleUhMUXZTeFN0MmlQVHN5YXBSYkM5WjIwQWtCOXFpVjFYeXRZcmR6?=
 =?utf-8?B?ZnBhTk91aVF3dm5Qa0JIelhnQXh5TXV1VVo3QkQ1YW80SWJzK1NZQUExVTJY?=
 =?utf-8?B?ZE10d05TbFFBb0lDd0pWbHhncWtjRlVtUXEvcTZseC9Na1o5aHRlME1JTVVp?=
 =?utf-8?B?ZlEzOEZHY3cwVnJ2ejIxb1ZncGNCTDZKZHpWN1d4Wk9IcXhVY2twNXd4b2R5?=
 =?utf-8?B?d0tYdUhsY1ZXZkhxWlZOS2E4WC9iejB4WnYrNG1BN2M4QlZ1Ry9SQ0lMNURY?=
 =?utf-8?B?anNVS2Vocit0eUxFV1R2TTlqc3NXOTZmVjBKMEliQ2M4QkpHTEFJck5mUlpz?=
 =?utf-8?B?MWVQSE9QaFQwV2pnNlR1OUVpcmR6Ymh4Tmg4bzNZdm9ibjFYMUZ1UzBVWk4w?=
 =?utf-8?B?YVFFdll4dVJ2SCtCVFdjb0tYckw2RUdNM1djeFJIZkZDRng3aE1STDViTi92?=
 =?utf-8?B?blQ4cUFpVGc3Z1p5QUNmUmFubVJvbWdjVWRQVlovNE8zbTlhQmdrenVyRlAr?=
 =?utf-8?B?RndjMEkwNS9OUE9EY2x6eU5hZ3QwY05lYVhsTFlMY2puR01zbHoyNTk5SmN3?=
 =?utf-8?B?bSswTDJXemZtTVRvald5emk3YUFHbE5UNWlBa1c1N080andJYmZnU3BDTjFD?=
 =?utf-8?B?MStjN3NaQ1g3b3NpMzRjTnRpT2J3MTVVeXl0L1RNNzRjSE5Ba2RIRGZIY0g0?=
 =?utf-8?B?SEdmSkFkU0Zsbk56Vmw2WVlLOEdNVW42cUxJSU8rclNFTmozTDlPaVVUdzVa?=
 =?utf-8?B?SHdEN24xeDRUMHhEd1lhSEMyTERXR3lqRisxd3FjMTRQR3lPclV4M2kzTHhY?=
 =?utf-8?B?bmlRdkRDUUtLanVTekZGYWpVSlRRcDFhS2xlQ1Z1SGYycTljOUpuYnhVYTBQ?=
 =?utf-8?B?d3hLbExmMHZjTUt5VlNBYk5LVW5wZzVQUFR0dVl2bElaVnRBVjM4TkFuNXBS?=
 =?utf-8?B?d2oxdkVONVk0Lzdkc2VyN0RSMHZjTzlYU1g4ZmVRbEdyWmxxcTlwdzJkRjZE?=
 =?utf-8?B?c2V2TFFaczJsTERzWjNCbWcyc3lUZnlTb3FVMitkZVJDSGJhVml3ak1HRFVG?=
 =?utf-8?B?YXNnV0xVdFZJbHRtN0JqTE9lWm16MTdISlFtQ2VKRlNVc2pmOW1lb25PT3Zh?=
 =?utf-8?B?aUtZNVJVVi82Z1U4QVUvZHpJQ1E4eWlJOFBmSE5Gd2xaTmxUNk9uZmdwalQ1?=
 =?utf-8?B?SEMvN0tIOWdVUlNvZ29tYm51Wlp6bUFFNmFDTmpWTUs0Mmt0Y0pQMWVaVUFW?=
 =?utf-8?B?eWtXL3JmeFVpVzlIbkVKV3hCUVZPT0tEOXVydi84Z1Jtek9KdjRuNitWcndO?=
 =?utf-8?B?YkpncU1INnNPN20vMTltci9HR0YvckJ6cjBDeHdPRWZwWU93TTJjdHl2TFZQ?=
 =?utf-8?B?MXRmVzFWODJaRWhrYXZiMW1DU21CLzI5SGM2bGV2QVloRmtCalRybEVQd0Zz?=
 =?utf-8?B?RUwzQlhrZFBnRmNVMXNwUjJJYVBBOEdXcHBkd3djRFdYMG5xZVN4azgyMnBr?=
 =?utf-8?B?ZGNBS0VNdkZKUXc0b013Qk5ab3UrQWhKUGFLamFRcFV1cUlxV3R5dzBXY2Rz?=
 =?utf-8?Q?0Ta8tHSDXYlFuOw0Xd?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 14918adb-8faa-44c5-dcb0-08df57ef8ea8
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6559.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 01:30:51.8353
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /7QQdymvg01yr+9jcqNHE3AwI3Iq/AgZDDgpwORWWinsNumJQFrPn4h2bXrCTtlKXIWRfBFUCo2LGOI3Yr+jTA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6407



On 12/12/2026 6:17 AM, Basavaraj Natikar wrote:
> The MP2 sensor engine is programmed with the address of a coherent DMA
> buffer. On some platforms the SFH PCI function shares an identity
> (passthrough) IOMMU group with the GPU; in that domain the engine
> receives untranslated physical addresses. On a system with memory above
> 4GB, dma_alloc_coherent() can then return a buffer beyond 4GB (e.g.
> 0x110ff9000), which the engine does not address correctly and corrupts
> memory. This shows up as MCE hardware memory corruption faults and bad
> swap entry panics.
> 
> In a translated (paging) IOMMU domain the DMA allocator keeps the IOVA
> within the mask, so the 64-bit mask works and the problem is not seen.
> The issue is therefore specific to the identity/passthrough (or no
> IOMMU) case rather than to a particular MP2 generation.
> 
> The sensor buffers are tiny and gain nothing from being placed above
> 4GB, and coherent DMA was in fact 32-bit by default until it was switched
> to 64-bit in commit c45d2b54cc73 ("HID: amd_sfh: Use
> dma_set_mask_and_coherent()"). Restrict the mask to 32 bits when the
> device is in an identity domain or has no IOMMU, matching how amdgpu
> detects direct-mapped RAM, and keep the 64-bit mask for translated
> domains.

Please ignore this patch.

This DMA issue will be addressed by:

https://lore.kernel.org/all/400e2b8e-fe41-496c-83f4-2fa7f2149990@amd.com/

which restricts the SFH DMA mask to 32 bits unconditionally.

The domain-based scoping here isn't sufficient — a translated IOMMU
domain can still hand MP2 an address above 4 GB (e.g. with iommu.forcedac),
so the mask must be capped regardless of domain.

Thanks,
--
Basavaraj

> 
> Fixes: c45d2b54cc73 ("HID: amd_sfh: Use dma_set_mask_and_coherent()")
> Reported-by: Gururaj Naik <gururajnaik166@gmail.com>
> Closes: https://lore.kernel.org/all/20261211193323.4488-1-gururajnaik166@gmail.com/
> Cc: stable@vger.kernel.org
> Signed-off-by: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
> ---
>  drivers/hid/amd-sfh-hid/amd_sfh_pcie.c | 19 ++++++++++++++++++-
>  1 file changed, 18 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
> index 443922bb2052..e9420092adc7 100644
> --- a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
> +++ b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
> @@ -17,6 +17,7 @@
>  #include <linux/idr.h>
>  #include <linux/interrupt.h>
>  #include <linux/io-64-nonatomic-lo-hi.h>
> +#include <linux/iommu.h>
>  #include <linux/iopoll.h>
>  #include <linux/module.h>
>  #include <linux/slab.h>
> @@ -437,6 +438,8 @@ static void amd_sfh_remove(struct pci_dev *pdev)
>  static int amd_mp2_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
>  {
>  	struct amd_mp2_dev *privdata;
> +	struct iommu_domain *dom;
> +	u64 dma_mask = DMA_BIT_MASK(64);
>  	int rc;
>  
>  	if (dmi_first_match(dmi_nodevs))
> @@ -471,7 +474,21 @@ static int amd_mp2_pci_probe(struct pci_dev *pdev, const struct pci_device_id *i
>  
>  	privdata->mmio = pcim_iomap_table(pdev)[2];
>  	pci_set_master(pdev);
> -	rc = dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(64));
> +
> +	/*
> +	 * When the SFH PCI function is in an identity (passthrough) IOMMU
> +	 * domain, or there is no IOMMU, the MP2 sensor engine is handed
> +	 * untranslated physical addresses. On a system with memory above 4GB
> +	 * a coherent buffer can then be placed beyond 4GB, which the engine
> +	 * does not address correctly and corrupts memory. Restrict the mask
> +	 * to 32 bits in that case; a translated domain keeps the allocation
> +	 * in range, so the 64-bit mask is fine there.
> +	 */
> +	dom = iommu_get_domain_for_dev(&pdev->dev);
> +	if (!dom || dom->type == IOMMU_DOMAIN_IDENTITY)
> +		dma_mask = DMA_BIT_MASK(32);
> +
> +	rc = dma_set_mask_and_coherent(&pdev->dev, dma_mask);
>  	if (rc) {
>  		dev_err(&pdev->dev, "failed to set DMA mask\n");
>  		return rc;
> 
> base-commit: f196c329e686b168ba5db982b1115f07ef7ddc0d

