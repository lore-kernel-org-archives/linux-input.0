Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797171671;
	b=YUgmBfSiFQlxsa2GBxd0z3Cctgo6h5F5T3KYkLS0kKW/BA8aC65WTZcQhlzfYf0tzdia
	 X3vXLF2hffnY6zog3XQE2FW0ae1DFj4pS2xoN7EEonOzdPe2cqjmQ3hTWV3GWpH4vqoUw
	 8NR6PGKHppeLSkanbsigCvvPaJX2e70ctkTDfMrZMD0YKYyOJxjtTKxdRn4lWp5/P1T5F
	 MIKfYqgi+fzvlspE1vE0g97OAeGhrmMAhqdNkxchAD0Hgh2idc5pmQDt8ERSigCoqWdRH
	 cvESKR5pjwxwaJgnBzCOZxH6WJFHtdSUaGk7DM3R4+TeBmIwOXw9J+x69oxLTLhkRig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171671;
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
	bh=nBZ7uzuoH3dW6mF/+XqUQ3WcknfkdbO76jrHy47sgdQ=;
	b=cGDM766QBOx84rmAWDfGFdC8iVgXnYRfVEoc8L+Dmgfxa/NuXoX6vFky3bcMhFYE3Q+p
	 hHv7M7L6AovJfJ0fJNbGqvvdzMrno9U6vuZnUHG1l99345lsoOehvqP2CU43XVkqQppff
	 KjwVuSd3bh0Xw8wKF07YlPtrEVCYEnATQj+tTObOjJyqHx7k6JphiO5uS00ObONnNpzm/
	 TlDctr3j4kMps8tlp70a+DtRZKvqN+3OVpgjZzJiAO23uJXYkLOTTNer06oxyHzkB7BX4
	 7b9DN4Bt8IUW7GN+aaoGChRNDdBcF+DMNQb8h66JJEV1o/BEfwy8yhE/swtKxrps5Gw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1pcDR17x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.32
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011032.outbound.protection.outlook.com [40.93.194.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55431606A685;
	Sun, 13 Dec 2026 14:21:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55431606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1pcDR17x
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QXDGz8UpQd6+iw1Vw1k1DQASpuHS8O2pEL1+i9kWh0glUraEzgcYHYyh6pJg9WQRxI8Dh8olIqMH+yjrwcQu/QWxu7QZymFYvbO7QtuBMBhuSXKgkcmltoFbW1H8zzu0ryANEX+wk0p9OCItKAt055JY4kggXwMJiwDo/3iyQevc5xug6s0BPe3G0XraoB03A7KJZ0WyIwrLKr6fu8vp6sdDhVGJhARbl13Bied3OpQGxwlx37Ojpv9pzGUZm7X68bah6Hi13CET6Glxwn9tPfHd+lvuJVEAsnMYWNzBHkkr0Zy72Y/IAkfHMPmr95NZNFMN7qBeyA8nrodzyppZaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nBZ7uzuoH3dW6mF/+XqUQ3WcknfkdbO76jrHy47sgdQ=;
 b=BjXJUyd8Dc64Ml9HNKvNTFtQb/aS8yII2iZjxWTF0U9Z6u8ndV8lAwjkfye9vKRI1+zwGkcOZ0erCeyqQl+mfQnE9Kx2f4tsWuDuFlj+OIiZ9IyA67G7YzlYefN7HPQiMfygPjn5OWwvO+TuJaLMqUvWqmSp+qvyZxXTq3qpQLj2IqY9RY8Md3+mlqtPyqS4Hc83/EdB5x5g4QIIHwiy8nc6V5yiktFlFtuh97j+8eqD1knsdedBIgtE8BBDJbULy6MXD1OkKVvFca1MDkNrxXHAOEkaCABun5ruV66o/z9mOdkTzbNWs2HdTPAdmy5JZuH74ZKSV/H9vnq8jC/MmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nBZ7uzuoH3dW6mF/+XqUQ3WcknfkdbO76jrHy47sgdQ=;
 b=1pcDR17xmzKuipBkIRd83xdhySPqioTMNYtFOVGLWkgT1k+9S8LCsJ/IoIosNVvnK5uwxBwhxLuI+Mcz8bvmMdJmT7ZLflTeDz7FRnMUBQjDj1fxeYWeXoX2IsWnoZY3zd/IMqJ6sEi5uXAuuSPFmrPS4qF0KO+OvgasRyUixJ8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6550.namprd12.prod.outlook.com (2603:10b6:930:42::6)
 by SJ0PR12MB8613.namprd12.prod.outlook.com (2603:10b6:a03:44d::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 14:21:08 +0000
Received: from CY5PR12MB6550.namprd12.prod.outlook.com
 ([fe80::b0a5:664e:bd0f:3f14]) by CY5PR12MB6550.namprd12.prod.outlook.com
 ([fe80::b0a5:664e:bd0f:3f14%6]) with mapi id 15.21.0688.015; Sun, 13 Dec 2026
 14:21:08 +0000
Message-ID: <10944928-39ea-4321-9e9f-ad116dfe2114@amd.com>
Date: Sun, 13 Dec 2026 19:51:02 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] HID: amd_sfh: Use a 32-bit DMA mask in an identity IOMMU
 domain
To: Basavaraj Natikar <Basavaraj.Natikar@amd.com>, jikos@kernel.org,
 bentiss@kernel.org
Cc: linux-input@vger.kernel.org, Gururaj Naik <gururajnaik166@gmail.com>,
 stable@vger.kernel.org
References: <20261212000257.264394-1-Basavaraj.Natikar@amd.com>
Content-Language: en-US
From: Basavaraj Natikar <bnatikar@amd.com>
In-Reply-To: <20261212000257.264394-1-Basavaraj.Natikar@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0067.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1b3::15) To DS0PR12MB6559.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6550:EE_|SJ0PR12MB8613:EE_
X-MS-Office365-Filtering-Correlation-Id: 0502ccf5-46d3-49ff-1911-08df59245437
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|11063799006|56012099006|5023799004|261009223027099003|18002099003|22082099003|261021135927099003|261102123227099003|261026140227099003|261028144727099003|261021121427099003|261026121527099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	wY14SMgsVTlD34CcbXPDinPDdXx6NE312JK1NSSKbxCde8fCSFay0bgl3qY6sFqccSTeB+RYHSMPXp/Pl6mhtR4Wke1bJQ/8B5sYermh5jSm8J27DjrqqNFaCx/eEucC581HtqzouExAmXQdAVrLdoCbtnPBoKuwZGY3VX6LaXP7/EX2Sesp7jMuRaHXeSWqa1A28ZM03xon3zuS2I9WDPTSCMoOiJ+xtuveFQQIyTeJe9QoUsLXmEu+XiVhyvyjFWJvMUiNeR/l4jA8ekQH3zLbPjDw+wCwxZtDFQ75fscAo9uohEQRUhze1ICCL73pdddPxtcXHkK8lv+NsyNeWtbIOfnFDyz0T6N+7G2pCXQ4qWn9SfX1nxJkpG6A2gtqMhVB2/tm49tS97wTFE1x5PP3qEJbz0Cx1wy8mxy2DetvMkpEechYR5HcQub62y981EYlLYPdkvYvaOHKWzYuQferwKKMsjTmcs4dDaIqsICYtDOSK1WGsUMwOV2f4wbtYN0t1jGNnMTEj4OqoaFRQsFw80AuddSgl8NHA8eXElw8hci8MmKlMkTtMCwLhStGz+o495q5MXNlmDyB6X9FfJlZeoDPe5LpkpfGmEpfOPINu+v7wUDWMvuKu/6ywTyR
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6550.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(56012099006)(5023799004)(261009223027099003)(18002099003)(22082099003)(261021135927099003)(261102123227099003)(261026140227099003)(261028144727099003)(261021121427099003)(261026121527099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SzhaQzYrZVpJS0VTcGlKT3VldFRNSFJVLzNuM3lhYVRPVlFTUmt2QTc1VkNr?=
 =?utf-8?B?N0lWWjlnSXp0ZlIvN0xvanNaeE1TNDNRUmo2M1ZYR2dPZ3UrQjhWdzZTcndo?=
 =?utf-8?B?MFRsam5Gb2t2MXNKcmNEWkFJdXVkditDc2piNGMwMEhKMERhckNlNE9TeTMx?=
 =?utf-8?B?N25laEd1cUMyeVUzUjhHUUhaOUVjdm16V1YzWkpHaDlHaWVkc2xtS2MyS0FP?=
 =?utf-8?B?ZzVQU3VHWUgraGtnamJ2QlhqT3N6WGowS056cENFZVo3aUplQXZSeHoza1NS?=
 =?utf-8?B?eVlqMTBmdU8walBsVGVvYjZJT1VEM2RhZ01iekZpeVdEL2VobzBuUHo3a0lD?=
 =?utf-8?B?aUpEOTQ3VTNudW1YSlBmQlR3cklwcndoRE0zY0d4UWZzTXBFd0ZncGQ0YlJY?=
 =?utf-8?B?RGJNYUxzT3FKZzBUdnN5bno4ckVZbU56WEhaeUlMaWJzSU1SZUJGWm9oZXZs?=
 =?utf-8?B?bHdQWnBycFNOcVpQZHZSem1za2FrSzl4OTgxWDdvWU5iRXNEaXc0eDd2OTE4?=
 =?utf-8?B?Y1IrblhLYUlDNEhzTnNIY0RNQ2xiQ1NKYngyNW9TUExXd2owdFpsNUZsVTgr?=
 =?utf-8?B?VHYydkkwQlJzYUVQTjVaOWVpWmVTdXAvQmdGaE1JZCt3bmp0YUx0KzBsUlJG?=
 =?utf-8?B?bGplOFhOYTFJZHAxYXJxMUdWcGRRRUc1QUJWbmI2L0RrRWNlbWR4b0l4VG8x?=
 =?utf-8?B?b0hQeXZMbWovdEQ0WXdvUVhSWkk2ZnpqcTBER3RtSDAxQWZYOHlGOGVkOTcv?=
 =?utf-8?B?ODAyZ3FhcjRVUi9rUGUyR2IxSk5rKzZndDFSdmdwT3h1WHNnOXhGOENycGJG?=
 =?utf-8?B?YVo4d3VVWE9KWTJvU2g5aTd1aGJaZE1FaWc1ckFQdjdVb21DaDFEL3FYK2Fs?=
 =?utf-8?B?NkE5bEl6RERETVBUbzJ5MU4yYXRnTnUxMUVXQmIvNTRDb0QrTmh3WHpPZU9r?=
 =?utf-8?B?Q2dza2dnSDFVM0dHSmFleWt2Z2g4Q3NEaDEwTkFHdlU1ZnllMlU3UFgxSHQw?=
 =?utf-8?B?SjZBazlST0JUa1ROcDJIYmE4WDdJWHhsem9qRmZpelVtaFZPZmpITVJKM2lu?=
 =?utf-8?B?Z0lUeUErcUIyalV3T2lOYXFNNVU4YzVWQVRSSFJidkpWdURZZjRWdEZsbk9Z?=
 =?utf-8?B?TFo5eDVXVDlYVVFNYjkwNXRYUnVndWtFRUJwemJIaXVOaWtIZThZcitnSCtZ?=
 =?utf-8?B?bTNpUkNVSjlTeWNQVDAxYWdUSEdwMjNKeElkdU5lMXdHaVI1czFOZmhlWlk2?=
 =?utf-8?B?MWV0ZlFqY0g5UVNkR2RSOWwxMExqV3pGVnpSYlJ0NkNZcmRWZEwyT1JEenc1?=
 =?utf-8?B?dVgzbFJoL3pVWWlsazZNemQ3N0EvWXVSYktHaUZWREdzT1JtM0VoTENRVmY1?=
 =?utf-8?B?aTdKSTNsUXZ5Q1NGTk96elZpaUlnNzlnOTFnZ2F5VzJ3QS94VWU0WlRGVHMv?=
 =?utf-8?B?MXpLWS93aGJjSVRPaVN2VXBLN2ZEUm9PRkNyQkJsbFg5cFZuS2JzUE9nOHhs?=
 =?utf-8?B?dGNFdDhjUXlFYkhZZXhsekJJOWk3OW0rZXpGLy90Y0JEbHQwQVQzNjdxVjhC?=
 =?utf-8?B?Tmk5NmxQTE93d0t6NEdOOUZoNzJVcWFjR3NrQWp4U0NnZWVDZlY1TXVIQllV?=
 =?utf-8?B?NU5RWlh2SFBrNkh5VmNRdXE2Mk0rVkNhYnY0YmJoR0V5M3RkV0JFL2p4N3I2?=
 =?utf-8?B?bFh0VVU1WnhGeVpyY3EyeUNTMTFxTUlUejhJbU9zZk00WTRLdWxIK2l2RHdN?=
 =?utf-8?B?S0hmWGhsUldhUTcrZDdQSFJacGRtL1lTNm1HNzIvdFpMVUtiNEs3L2MxRWJK?=
 =?utf-8?B?dis4S0dJQ1BIOGh6SFFXSmFpU3ZRazF5T3RhZWdHWDdqRWxEbmt4ZXRIdEtr?=
 =?utf-8?B?OTE5SExUamNJQjM5bTlqd0NGaWZlRCt4ckx5b2xDNWZ1NlhMNlhWcFBzbCtj?=
 =?utf-8?B?OXJpQVdhUkp0MWFzNDkwVkN6eTlhMEhwWkRWUFZOYWlSSWdaWXBLMnBRTnRp?=
 =?utf-8?B?ZkhTTjIxYXZjRDd4a3dCN2FqWlRXY1NONWcrRm1RM3VFa1JLL2VWQ21HYTNS?=
 =?utf-8?B?a0xRZ0I2dnhVcTlKM1ZxQno5dE15b25kOXVwcHJTU1lqZ01IdWpQNTB5S05T?=
 =?utf-8?B?QTFkNW1LQzVDU2lYN0c2TzUremtNOHkzbVhTZFR6dngyVVcxaW9nWHdSSUh6?=
 =?utf-8?B?T01kbW1SZXVuOWJCSklFLy9DdWZHYWg2VmpmclMzS0drT1grY0l3N1RBTExK?=
 =?utf-8?B?KzlDYk5BbkhmRCtHbldsRXZlZGNIZnJnUHpWeWpUenc1TUFPbTh2VXJGQ1Fv?=
 =?utf-8?Q?T0MClHC7unxgQKnGUU?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0502ccf5-46d3-49ff-1911-08df59245437
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6559.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 14:21:08.2367
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QklaCYiNY9na8LXSOAOjaO8utp8jqfZpXLQwYH6vBw7NFX97zxQxWwnEsIearG6C8eyc4EmAEdqeWkB62xVXNw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB8613



On 12/12/2026 5:32 AM, Basavaraj Natikar wrote:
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
> 
Please ignore this patch.

This DMA issue will be addressed by:

https://lore.kernel.org/all/2fcdf411-85ec-4284-9b60-65a2c62ae3fa@amd.com/

which restricts the SFH DMA mask to 32 bits unconditionally. The domain-based scoping here isn't sufficient — a translated IOMMU domain can still hand MP2 an address above 4 GB (e.g. with iommu.forcedac), so the mask must be capped regardless of domain.

Thanks,
--
Basavaraj


