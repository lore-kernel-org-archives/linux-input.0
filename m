Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797171389;
	b=l9yHXAIyGPvnjHr3uIjtzVRm2ptlr6MzQUSVxs4GrIF0fBaJR5fMuJOi0lW+0gv/nzQW
	 NlcdiYOMOBkkS82Rq8C69BV8OyB899c3q4zjYfmkcKkR7UPSndkIyx7Rl0HQfVU+G22iV
	 lC0YLB+sUCbj/dGihhslLY0GrYDTNNYwaCl+tJar9nNR3F7ZajIJgHPbYhe74qQNWvOVG
	 jPx3eXV7F4gcaCSbXm2XomNanD4ndEMb6qeVuw1yjFJvqVmK3NJmEiElYGWg+6ocGPrjt
	 pFZvFDhAICOwnL+/dizfit5MgvpnNwhR10/FhZu8H8XPYwAAJ/iJ45Hgu/6TyAZH6CA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171389;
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
	bh=bv53mg5lTLDZSP8B8HnN2J8bOW2zLfP8CodEuHx1WNU=;
	b=A3PMiHI0q2OOtaHx2xtvvhaYezNNtVb44gJwk9TfCywMfy3BgstuK5ShFq4olNzN1Puu
	 TE8mg2KXHnAp+TX6j2EKYLSqlx3IJqKauFeQKid3rYca6Hu7hVAcTKSM3itl2InKFlzFS
	 4Cdr6/sZccb9sOAM++h7X0a/927ZrHcHD6w5imGOlGKFnVoXYL4dOfIkNoofsayd5cpYP
	 RMNv9hzU1OcpL/H/GdoOlQFJxZy36jwbmBF53b9419KfVbtCWjYihzuNT4b/av7WRmttI
	 ivvNdUG/gft6W3uMOk+vcSuBTdyGqg1xOyFbolWuEbsbwfhbrNYJFv24xiyPvaqT4vA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=296EDL7i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.3
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010003.outbound.protection.outlook.com [40.93.198.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEF99606A31D;
	Sun, 13 Dec 2026 14:16:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEF99606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=296EDL7i
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BOTxz4oxd6cUXCZYB1e/h99wdHu3MsQ5AGiwS3vUEKWVDaoYppY7NxhvZmehh4i9kTqnxdojYQ3FNg/+PBSP+JtHFg9YmuQWIAnsbLlUXl9hoZUEa9scKfOW8K3S5XkQ5DzT46M515srkdCIauMx3jL76kjr44csUfjBtSJ9WdcsRp46Th6B0e4aSAu8jgJ5CDTt5t3/fZc05nkmnKckmtof29ve3CryroRd6Qy13dTxqnHUBXnAwYR87OAvdAV0YSY0HAZaSokoyEg38iA5jc/12E16p0WxpI7etXR0MoKZEz5ku+WriIDhdbAK36GMp/hB10SgzHs+n+FWCuWANg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bv53mg5lTLDZSP8B8HnN2J8bOW2zLfP8CodEuHx1WNU=;
 b=G+w6p61PeZY4B2euffZBcPzFmfZxXa91QLIJzhrBTDxl8M3QU6ZVdzANg4XG1eafdUMcgrikDjVQr69UyXc54kNk5ScyObcyG08nq5f7G/kBJX/HnB/JsnZlDUtxi+Gv2/D/i/OKbK1/spYnBmLK0YS6hUMR7cPYnFaatbXY8iSSdYdFzQC0q/Po81T6Q3K9sWsN8Yxx/xodVRaPiptFXf1cBbGp/k/1DKvvmG8XwEVKvUqk4Z8H1jSF0VjPFWy1PPPQCDfaB6vT1WKomBUTET6ZFz29wlLd9NI5/pzPPXV719PUZu8dvD+KXvmhnKQmkDul1NtrghWzTm3YDirj8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bv53mg5lTLDZSP8B8HnN2J8bOW2zLfP8CodEuHx1WNU=;
 b=296EDL7ie5B5KpAmgitjE5ca9nMwSo89uzAG0Yq0qPrpxsNgLHbtqov7/MQxjz8dkYatGDEjKVe1K8LYCN/YcYKlN+8NVOn7Od+JK+wTlfdzutjXFqFIAMPI08NS1+BFlSplV5eyWyu4RJbvB88pVXvj77RiWRA5PhFXXELDZQM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6550.namprd12.prod.outlook.com (2603:10b6:930:42::6)
 by SJ0PR12MB8613.namprd12.prod.outlook.com (2603:10b6:a03:44d::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 14:16:25 +0000
Received: from CY5PR12MB6550.namprd12.prod.outlook.com
 ([fe80::b0a5:664e:bd0f:3f14]) by CY5PR12MB6550.namprd12.prod.outlook.com
 ([fe80::b0a5:664e:bd0f:3f14%6]) with mapi id 15.21.0688.015; Sun, 13 Dec 2026
 14:16:25 +0000
Message-ID: <2fcdf411-85ec-4284-9b60-65a2c62ae3fa@amd.com>
Date: Sun, 13 Dec 2026 19:46:18 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/2] HID: amd_sfh: Restrict DMA to 32 bits
To: Gururaj Naik <gururajnaik166@gmail.com>, Jiri Kosina <jikos@kernel.org>,
 Benjamin Tissoires <bentiss@kernel.org>
Cc: Basavaraj Natikar <basavaraj.natikar@amd.com>,
 linux-input@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261212073109.16992-1-gururajnaik166@gmail.com>
 <20261212073109.16992-2-gururajnaik166@gmail.com>
Content-Language: en-US
From: Basavaraj Natikar <bnatikar@amd.com>
In-Reply-To: <20261212073109.16992-2-gururajnaik166@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0PR01CA0090.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:ae::19) To DS0PR12MB6559.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: a392ca2a-5d04-4916-d933-08df5923ab60
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|11063799006|56012099006|5023799004|4143699003|261009223027099003|6133799003|18002099003|22082099003|261021135927099003|261102123227099003|261026140227099003|261028144727099003|261021121427099003|261026121527099003|261022105027099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	7qUV1ApnIP6vHFJbT3foQEkeM9qXrezxyWPbGpQGj6DAHB2bh4M6f1Wc5/NH+GiAlOlO1/iOYJCRTfVAkcntK02pX59sASIcI//mRHWe6Dl9CM9eYg1hFqLy75g664jPxkwE/2n/bD1jTybZcdg2gYukN7ftvNJZ3CSphSIDE5r1tiVhEXHqTDMKly69SN82/XUCVAPMno/GyiynGtvWigFxJhf8mvcCGfbk5NWTB9aNMLr7K+nZeWRxiOhpLkaDUFfVjwvtzv0eV+SoRKxpQHfzPiwfrBZzkxWiRzafp2Ioy+SZCmF6M3I63XhoL7SSgtlCtAm3eSrHpnLOyJZmRS5cfk8WRWWoOOXIjZrUuRMyCkwULxKLwNn7ucIZHyjwXmKF/PrxhsjBI/mDAczvIlBLwPeF7u8M4r+YhEhwgblDpKcmGNURGTcZWRaL26g56U9FcJWLE+8PJ2/Gvs/3bpcMHXOK5HRPabBA8W4aP7ODkMBlTvfTWpkTfRVCJwuXiK9l18rC/c9GcizRhKxtoyNru58NxIWDku6vZob8KkTdy0Od+1j89rQT7p2ti/9jkHqHJEFQXIzvRXCNw6C1s/AWlUced6NcFN8nkJrhqXnXucK/NivINdgWlsm+wqJtquZf9xK5oV0+hsa3Ed8KSc3O+4R+ya2AYUW8FUEQhHo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6550.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(56012099006)(5023799004)(4143699003)(261009223027099003)(6133799003)(18002099003)(22082099003)(261021135927099003)(261102123227099003)(261026140227099003)(261028144727099003)(261021121427099003)(261026121527099003)(261022105027099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WDQ4cGV5ZnlBOFVSekhxdlFkZjBhSndGTTc3Y3pzcjNXNXpRVjZ6L3l3Y1ZO?=
 =?utf-8?B?MUU2U0NQRnUvYlpVVGZBWTVWc0dDVEN2Mll0WUFGUjNMTUliZS9UTzJkZFpj?=
 =?utf-8?B?R0xBTjZ4c1RmKzgxZkVwaGdYQ050aXppM0JreGVyVXBTUUxtdFl4YWV2enRB?=
 =?utf-8?B?ME41UXRUZDZ2MEFsZDEzcVc5WVBqRTJyWjE3R2JIZDlPUTArMHk5blpPdXdU?=
 =?utf-8?B?SmdWUEliMi9SY00yZGwwdkhldmsvcjNiaDlRcUY3bG81U1Q0TXkxa1IzY0hq?=
 =?utf-8?B?NTJvV1R5aXVwYWFLOFBnbG1MWnJISExYVDJVZFI2Rllrd1RJMTl2RUZKcWcx?=
 =?utf-8?B?VVJmTVpEUGVSTWZhN2gyQ1dXOXp3VHYvVktOZDlud1dzaFpjZHNqcWg5K1ho?=
 =?utf-8?B?U0JnNmFRdTBLcUk3dGtTZ09oRVF1L3VVZ0ZPQ1ZvcWZhUXUvRjVtbjdnSDRW?=
 =?utf-8?B?Ry9qVncrTkc4MmlmRXJjbEpMNWlocnNFMEdTbk1neCtFT21BN21SUG01RE9R?=
 =?utf-8?B?ME13WUFVbllmOVg1YzBIZWVVQVUvYkVUMVovaXl5SGpPQ1cvWHB1OG5hdXJJ?=
 =?utf-8?B?aERnZCsvck1DeDB2eExIazRzdmhiZmdSNGdXYnU2SGxTRW9WSUkraG02Ky9q?=
 =?utf-8?B?VWFKTDhJYUhPbG1sbFcwN0QzbndJOEhoQWVlSE0wZE44b3FUZnpwOTN3cy95?=
 =?utf-8?B?RWNuRGsxREVWODZKcjlwNFI0NEdaK0xXZGhZNCtscU9BdmltVmJRbzZBS2FP?=
 =?utf-8?B?ZE1qWlQ2c2xVM0I0OWxJRHlsdkpPRXlKamVobVZlWU5rSUhtUEowZXBabmVR?=
 =?utf-8?B?bFJPMDdqb2l5VlF2SnR2OTdSUmU0bkRUenRaclR0Z0p4OXphdHVaUHZxbm1H?=
 =?utf-8?B?bndtOUlpbUFuMFNMQzhjbFRGUDAvMmJwOS9CYUpoTkJnTUIwbzNaV2hscVJt?=
 =?utf-8?B?U2RTM1ZtNWFGUXlhdysxWGQvL2l0UnNiTkpzQXJTZU1hbVhncmhMdVZaWkFU?=
 =?utf-8?B?MUIzek5EL2wwWTBQcENISlNxZzBNVWtHdGVoMW5XNExTVE9lQ2M5R3U5UVVP?=
 =?utf-8?B?RFhHLzUwNU51SFlBUEpCRlZYbGlTYjdGN2VaZUc3MFhBcTJ1a0VKTzByTWlJ?=
 =?utf-8?B?OFJPOE1TL3AyRzM5NDR3Wk1WeTJObm0wZzZveU5GVFJLMjNYazMwTEpjc1RJ?=
 =?utf-8?B?SnVFVmJtM1BySVVJcXptbnUyRkNUcWxYbmY1MnhUVXVPR1VwV1RPTmYrOVdn?=
 =?utf-8?B?dk5qeUhUVGljQ0FTenljWmlUbmFUZ1FEU0tvbmFxeFpYTVZNakoydlJlMTZD?=
 =?utf-8?B?ZEJZK2R1K24zM1hXQXUrcGhoVE1wZGc0RGhKemVxMlFlT3ZwQXJjRzNqY2Ra?=
 =?utf-8?B?Q0tCSGoyYUxvSUpRbklrME5qOHVnWHhqV2dVYUJFS3VLZjBsQlpFQUJTUW5Y?=
 =?utf-8?B?TWlqb0hYanZSOW5ZeXJQVzNzNThZbm5ZdzUzanJRTzhobnJOZDhUWkJMNlVq?=
 =?utf-8?B?R3EwV2hJdzB5dGF4cGVtTXFyT25oT2FBRUV4UTdQdytNd2EvU2FNY0tpdmxB?=
 =?utf-8?B?TDdQekRvOGgvWkxNSncybGliRnRiV09wdHZEd21tMEo0WUpFemRBTUZUWXBY?=
 =?utf-8?B?YVZISXRVWlRLb3FUVWg1N3FST3NTWHh1N0JTZVRvVjkyNnZSMFVNRjlXRnJQ?=
 =?utf-8?B?QlA5b2E0c1hxZnVCb0d1RDlHT2dDWVlWcFNRMFNRZHFVMEVuOWhQKzNMMnlH?=
 =?utf-8?B?U0lPN28xYktOUWNDMzRkVXk5MDJYNXlLU2JtNU9ZczFvOEFIKzlPV2ExTGtV?=
 =?utf-8?B?NkVqbFV5QVUzeEtKOEowRkNlbDkyTk1YTU5EWTRKUWZpd0ZMdkFSYUlrOENm?=
 =?utf-8?B?cnRWN2JRZDdBcVlTWlhZY3ozU0FyY3BLUHV4bC9WdWc0YWFQVnZ1bGlnLys5?=
 =?utf-8?B?dldYVVlFdER4Y2lObWdRbS9wL2djV0krZnVCbW5jNHJEWnZIbmZxcTRpSFF2?=
 =?utf-8?B?NmxEMjJJMGNGclZmVzJOaFJMVUViM2tMaVFlT01pNDk5UEF1eG5NbUJycUhZ?=
 =?utf-8?B?SzdhOXk2czhRTzVTNHVabTVEWXlKK0xuMWg1Y3J5eXJCZUNwU2RLRVJyNFhU?=
 =?utf-8?B?RnRQR083OS92dDNud2xSM0t0aUd2b0RxNVZTZnRxOG1NaVErZzU0V3Z2enN0?=
 =?utf-8?B?Q2FUMnFNTUlGMy81WGpnNnZ6RDlwc3NJZ25nYlQ3d0Rwa2lYNEJNeVdXYTJV?=
 =?utf-8?B?NzRpRFlBV1p0dm11cEVtdHRWWkhJb0g5K1dUSzYrWVYyMEdoMUs2MCtCaU1B?=
 =?utf-8?Q?ObWw+G4VbI1+wQmX4w?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a392ca2a-5d04-4916-d933-08df5923ab60
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6559.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 14:16:25.0972
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: if+UgUwRgrdx1/2bF67WmhHriuc6ugvafNhWtClphq9GAICNkLeQqM+HtE37cdmVxTUR7Sls3nKXQPJsmyMgAw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB8613



On 12/12/2026 1:01 PM, Gururaj Naik wrote:
> Commit c45d2b54cc73 ("HID: amd_sfh: Use dma_set_mask_and_coherent()")
> switched from dma_set_mask() to dma_set_mask_and_coherent() with a
> 64-bit mask, allowing dmam_alloc_coherent() to allocate sensor DMA
> buffers above 4 GiB. Previously, the driver left the coherent DMA mask
> at its 32-bit default.
> 
> On platforms where the SFH PCI function operates in an identity
> (passthrough) IOMMU domain (for example when sharing an IOMMU group with
> amdgpu, as on the Dell Inspiron 7405 2n1 with Ryzen 7 4700U and PCI ID
> 1022:15e4) or without an IOMMU, dmam_alloc_coherent() can return physical
> addresses above 4 GiB (e.g. 0x110ff9000). MP2 fails to address buffers
> above 4 GiB correctly and corrupts memory, triggering MCE hardware
> memory corruption faults and bad swap entry panics.
> 
> Even in a translated IOMMU domain, a 64-bit mask can still allow IOVA
> allocations above 4 GiB (for example with iommu.forcedac). Since the
> sensor DMA buffers are small and gain nothing from >4 GiB addressing,
> restrict DMA unconditionally to DMA_BIT_MASK(32).
> 
> Fixes: c45d2b54cc73 ("HID: amd_sfh: Use dma_set_mask_and_coherent()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gururaj Naik <gururajnaik166@gmail.com>
> ---
>  drivers/hid/amd-sfh-hid/amd_sfh_pcie.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
> index a0a7cfa..25a5210 100644
> --- a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
> +++ b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
> @@ -484,7 +484,7 @@ static int amd_mp2_pci_probe(struct pci_dev *pdev, const struct pci_device_id *i
>  
>  	privdata->mmio = pcim_iomap_table(pdev)[2];
>  	pci_set_master(pdev);
> -	rc = dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(64));
> +	rc = dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(32));
>  	if (rc) {
>  		dev_err(&pdev->dev, "failed to set DMA mask\n");
>  		return rc;

Acked-by: Basavaraj Natikar <Basavaraj.Natikar@amd.com>

Thanks,
--
Basavaraj
