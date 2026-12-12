Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797036460;
	b=Odf96VEnU01tdVsGPenLXDZGVqwjNMrnzoJMQmoVhvzVUG9si2DSunfSD8AO0S2F0pT1
	 pWfsqLjbw8EWtGDlGRVTTW7gaGakO+xa3U4iFZ4wIUoOIVJyz2f5Qk9ZO2OzqeN6hDCBO
	 ysFE1kkkopOXUwYX6t8R1ZNVQJyGM14IvaaCkczm+S6KY0a8DN60ugVSgwWHA5OMrpsE4
	 52mPYaq3xblqyHGsDEaCjcYxQnkYG+GnM8ec6urMYiTqluq1gkxkXZ3jxSTIczbws1t+t
	 NgF2TzwFtHlmBHarO7dXA6iWSYVJ1Bjki4AdiB3MxJgyg71ZMM9jEsCYZYLfO5fKutA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036460;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:From:Subject:To:Cc:Content-Language:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=i/zTy21HMA2eldBQ8e6aREpmwS0/snAXT8VcIylYLro=;
	b=0SpT3Z12onEuKi73TfZBXv46F8dXXJjeNJmS4hILGIrsaMNyRpoDWMmLOkjguPU6iUGR
	 ZGwMFUSC75kxiz7p3ttWqsIa9Pfqh/+ZCp+5dJIhjm/wGwEcfAkRmnDA9vtnnJCGDbRep
	 M203SyfSMcPairkQfbVDa6plJpAYn/ArOXrx5MucaaC4fw7Msik8CSEFfbNv5Gcmst8IB
	 G1F+v2TuqsonbnLEB11y/y0yS/zhy73CpyGHEk9bTgoPzoypBbe07o0zMn9wFqFB6oP1O
	 bcj8kktjqyDsomI+DHwmxBb5SGvUYFqTasD43BRE5rwDrFQwmaS9ipMxWycx5ZyzUMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=j35mfmuh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.31
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012031.outbound.protection.outlook.com [52.101.43.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A317606A31A;
	Sat, 12 Dec 2026 00:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A317606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=j35mfmuh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wQi70Tg+ViEEWUeQpfTQHAECXm4EU+K3pag6VzQ54ks5ruMXds6zOhxK088aFjX9+MDH5W7/FOWS9D4DMMu3WvgMTYIMd1+e/lEySuFH9yHF35tymZ38nVcscsDcKBy3TfDmXlayx1l5hvGqn9DfZhiwUZ7FCcNA7JkvYVEpKkII2Q4WmUsHvp/Fxd1enSlhVnh2pEWzBnj6KMAOPQ6IGf++vfmFh9LqO4i4AGlCEYL29nbOzfepNpvG76rTDNJASmscCY4d3OeUzlmzgwGSLkT0RVEOWUGhgrB/cv2Eoro9MF/xP1TWxDFo+VTNaDdVSe+GjXHf70sktcDLP6N/WQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=i/zTy21HMA2eldBQ8e6aREpmwS0/snAXT8VcIylYLro=;
 b=fTfjtbtqeX9dmoB4FzSXNX6+GNDYQGi4TF5L8eX9jZeNUDbTFZHrLI8JeuC0F2yI4ZQUDDDOziv8SGfO3s7Hm+zAnKl0ilDDWF9Q8U2ROpaK2hs2AwRT7aW7J1Qv0BrDS+hAfaeOzArktajqeuocpPISnQlug6lKdr7UX3uL9ia1coZcc7J55RA48C1r+++jwoIs4Iz4mkjir27VB/PY9Irm7lszoc8a3oPwKNncSZBi4wrMdM3nlAl3ZA/KyWk/NMrG5SaD1J2e576n11siiDgLIOQpCDe/oAWHzMVuX/tiw/ULV28YK2/hU4QdtLel7neT7L7gwEnEALAhiNdz2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=i/zTy21HMA2eldBQ8e6aREpmwS0/snAXT8VcIylYLro=;
 b=j35mfmuh0sp3Dr0qXTP2bgmiXut9ImfPqan63PDor2F/rsL0v27VDhjpfomRwL8u/xt4A1z0522aYiswwBjGA4Vo40FHNBN7+fxMifT3LDRZeypIwxphIDNYswjfh9mAOESxSxAvodeqRcWQK8Im03y35x9AOl+luvJquKq60QY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS0PR12MB6559.namprd12.prod.outlook.com (2603:10b6:8:d1::6) by
 LV0PR12MB008041.namprd12.prod.outlook.com (2603:10b6:408:3f0::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sat, 12 Dec
 2026 00:47:37 +0000
Received: from DS0PR12MB6559.namprd12.prod.outlook.com
 ([fe80::3f99:f532:cf6b:ea46]) by DS0PR12MB6559.namprd12.prod.outlook.com
 ([fe80::3f99:f532:cf6b:ea46%5]) with mapi id 15.21.0688.013; Sat, 12 Dec 2026
 00:47:37 +0000
Message-ID: <5609de9c-66a3-4c01-af8e-c24e6da18b43@amd.com>
Date: Sat, 12 Dec 2026 06:17:31 +0530
User-Agent: Mozilla Thunderbird
From: Basavaraj Natikar <bnatikar@amd.com>
Subject: [PATCH] HID: amd_sfh: Use a 32-bit DMA mask in an identity IOMMU
 domain
To: jikos@kernel.org, bentiss@kernel.org
Cc: linux-input@vger.kernel.org, Basavaraj Natikar
 <Basavaraj.Natikar@amd.com>, Gururaj Naik <gururajnaik166@gmail.com>,
 stable@vger.kernel.org
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0178.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1af::14) To DS0PR12MB6559.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS0PR12MB6559:EE_|LV0PR12MB008041:EE_
X-MS-Office365-Filtering-Correlation-Id: 6c2a17cf-1d31-439a-053f-08df57e98452
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|5023799004|11063799006|261021121427099003|261021123027099003|261021135927099003|261009223027099003|261026121527099003|261022075727099003|261022105027099003|18002099003|56012099006|261026140227099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	0XGFunM/3ATDbTx0vv1F05H2RChrxUf6TQsBDSrFX4BmAtR+DhWG65zR6OzXvqrFqXx4SHQJlaixGA9UJDWnynZiEvXgNbIX+Jsm91Zjzlg7J1xWbR4EhTXSCl8HbpEv9sMrPV5QZWkhdSJwX4TIvYxaTeGwLX3W9+TUs/T0N/yS1QdnJMaUH2myetDQws1kQZ4aoym2tFu4GeYsN7W3Ty4poNT++GQbWkGayUN1niP+e5LT9jsf8kF/MD2IZTxeFZqVMoU/L3Ldb8IDIKUmxS1eU+wzVcmzYnF72dfVph2eNKIDgKwAU7+0DN92XiQvaYOlTxPWr9dJa5grAe2IKHpt7l/oLQFn/jRCNCeZQLsYSkUvKEVuOjjsxdgVA9BbYP242m4GNQCkjt8s+ETzV7H38ERLLNlBEPhlm+aoUXrzqe5OblLGhFu33J5MIdfRHkx8WIY7qPsiA+faulaUpbyp4QSQsrYb0pUebG7BU2Kr7srZ+a5MV+fPvCGp7EkIRr0s34TgV12apRHHmHlULcsGUdi913aQda1/S5xBBKQhVazb9S0jTqCHEzhJKH7W6b7hCtr0Wvr0BQbaE8YSpHpmgiQNCfdv36fk3Xvdr7g97TQsrCdMW5VuURm7NoY2
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR12MB6559.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(5023799004)(11063799006)(261021121427099003)(261021123027099003)(261021135927099003)(261009223027099003)(261026121527099003)(261022075727099003)(261022105027099003)(18002099003)(56012099006)(261026140227099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RGNUS2x4OW1mQ2o5N29xRlJaZVoyU0JEMjR4TEFjYkhLWmxwQXNPc1NEZWRB?=
 =?utf-8?B?Y1cxMVVXejVjb2RHV0dCTWFqVzlZVSs0VjhUb21XKzdrSzdoZVY3elBDNWxW?=
 =?utf-8?B?TTd2M1VlK0FzbTlJaGZPOWk1TzhGeWtXUnBPQ0ZFVkR5N0VOTy9tU0JOYWhr?=
 =?utf-8?B?TTYrRnQ3TC9mUW1wSHVZSlNIVTRaNUtBb3BHdVlOblRiQ1krZkJCM3NCWldH?=
 =?utf-8?B?Ym1uT1FwWVJQM1Y3RVI1VHE0YXRZTC9sT0c2RG5UdVpaUlF1WURmbTZseTJC?=
 =?utf-8?B?bVh6ZDdFclpSRms2d0I2eG5PQmJBYXVVd29kVUZENkI5TFY5WWNrQzlQSU0y?=
 =?utf-8?B?cEowZFdueGo3Y05teHhIVFMxUEFKYlVNeUxkcFNqdmpDcndjVFAyUUxwTlNv?=
 =?utf-8?B?Yi9GSHN2TXRmUmM1b1dFNWV1SVp6MzhnMmNLVENkOGJub0pqbC8yV1dpOURz?=
 =?utf-8?B?OE1DNWRETndxbFc2ZW92Tk11K0NSUDFHMDRXM3c3b2ZPUThKWVdkdEM3czF4?=
 =?utf-8?B?blAzOTcwMzRTZEtESTBtdUtPV0E5MUxCSEhtRDhCYkIvQlVoZWhjdUNZeTRR?=
 =?utf-8?B?VkQ0R3RZbUpxTTh2N2xvaE5nS2Fqb2RuMWw2Z0QwZjJMcUdzSndOOFg4dXlV?=
 =?utf-8?B?LzJxSHM0RFhqVWQyNDhxakUvWG5hVFlnY1JseEpYY2Rma3g4UzBhekFUSDV6?=
 =?utf-8?B?VnlDaU1tRkVJUUx3SVFKVFl6WWNPRFdCQ0k2M3N0Z3NScnpFdktvMUdQV3Rp?=
 =?utf-8?B?SlkxbEVyaG1nSSs2RzZTLzk3VHlRS1FxOHpxTEFlVElZdmoxVzF0NFEwVEdv?=
 =?utf-8?B?V05BMnZYaDlYdTV4ejFoYnpxMWVSVXIyK0tVS21nOGxKVWx0SFZRMUorRTBh?=
 =?utf-8?B?VXR0VHJHK1pBM1JpeFBDejZ4YWNKZWtacGVtMVU4U3R0bDVqUFdvMW9ydUtY?=
 =?utf-8?B?Z21tUTVKWE14Tmc3S2xFOGVNenhOYnRybkZ4ZGhWaFFsOTllNzFHUEVMQjZL?=
 =?utf-8?B?cTdZSmlhdzhYOXpCb1NKN2dmNGxoenZXZGNqZVo1azQzdGtlY01IemszUXlm?=
 =?utf-8?B?WWxTZVRpc0NFYlM1d3pDRWV6Ui9YY0toZnlYWEEzRW96N0w5TmFjTlRFbFVm?=
 =?utf-8?B?QWw5bFVzdUFHUW9CbHJaN0QvbncxVHVtQlNHN3lZaVdPdG9HSFEyMXNza1Ja?=
 =?utf-8?B?MXhtdVh1RjE3T09WTlI3TjZUMUxMNTlPSDYxN2RlazFvZ1l6anJmVllRL0cz?=
 =?utf-8?B?RlNuVEREdWQ4NFBGRWFnSXJDYVJaY3YxVXRjMHE1Q3NmSGJzamwvdkl1QXFL?=
 =?utf-8?B?aWtLa1lQbE9vbWNRQjVyUmR3cVZBT0xRZkhFenFxajZ6NVhUdktRaVI5QW9L?=
 =?utf-8?B?ZldMcWZJc0VNRTZhS0xDcWdpVnV2bGQxWTgyVjBya0VmL1czcmd3alE2RE91?=
 =?utf-8?B?dWxzSEtyZEFaMnJweXNhalBrdTBPbkxCZ2ExcnVseDZzSnYremFObDBMUXhV?=
 =?utf-8?B?UWpISmlnYlU3THRPUTNFZVdQVmd6M2V2cDZGWUhFLy9kU3k3RDMzZmF3NVdk?=
 =?utf-8?B?U2JoM3kzK0VERU1tVFBMQm9zamp5dTYwTnBHSHhuSElGMDAvbndzWTdPa1VE?=
 =?utf-8?B?RGRMd2pNbUczTHdTQWZHOHg5Tmo2MVB1MFNxSWpOQ2h6aERueWZ1djBqM282?=
 =?utf-8?B?d2w2L2FMMjVySWl1VjdqMkpmTElhV0RaRFA3OGNPL0FUV0UxdXRrREpKbTVo?=
 =?utf-8?B?VlRySWNjWnh4UmFSQjhXdGJVYTJPbTE0dXZ6SWRJUWtvcnlTLzZpaDg0YlNX?=
 =?utf-8?B?ejFWOFdjYjFXTTVVT01NTTgxb2tOTkpkWlF0anpxZG1qdmV6a3g2UkxSVURI?=
 =?utf-8?B?a2R0WnB4Rnk1azRIblF2L1p0bVE3UlFTdUVQcW5PUzhnbDJTd0ZHOWJzWDNQ?=
 =?utf-8?B?TENLWVQ2TTBHYmNySmVPaFpvcENwUGhFcnJOaXA2Qytob21SVldFbGpWNEc4?=
 =?utf-8?B?c0JqUXBCYXdLb3dwenVWaDhLaWZiRVFMdXdoWElHTU4yNU5YckNGd0pITHhF?=
 =?utf-8?B?N3d2WUlBbEVDNDVaQVpBVld2a0IwZy9BYllsSWxva3ZPLzJ0VU1tT2kwQk1p?=
 =?utf-8?B?MWs3VFRRMEIvQU00dTVtN3RFRnAyUFV1M1NVdi9yVFdETVJ6QW55TmVJZFd2?=
 =?utf-8?B?S0ZLUytUTXZyRXIrTndBbHg5bEJMNytwaFhsVFcwV3dycmtzSitoSVpuSVlB?=
 =?utf-8?B?d3BocUMzbEl6cjF2SHZHSUZVb1ROMUFjZXRTcUZRVGlhSEtvODhadnB6YUda?=
 =?utf-8?Q?VR9nSVogu/t7iu/sAL?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c2a17cf-1d31-439a-053f-08df57e98452
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6559.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 00:47:37.1076
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Vs4Z2LKXf5cqI3pVpsN4jqRnrCG2HkVsADu91rLQqiCeLrtEaqyTt3ugV9Ww5Hnkj1jin4t74YCz7ONT7ZaxJQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB008041

The MP2 sensor engine is programmed with the address of a coherent DMA
buffer. On some platforms the SFH PCI function shares an identity
(passthrough) IOMMU group with the GPU; in that domain the engine
receives untranslated physical addresses. On a system with memory above
4GB, dma_alloc_coherent() can then return a buffer beyond 4GB (e.g.
0x110ff9000), which the engine does not address correctly and corrupts
memory. This shows up as MCE hardware memory corruption faults and bad
swap entry panics.

In a translated (paging) IOMMU domain the DMA allocator keeps the IOVA
within the mask, so the 64-bit mask works and the problem is not seen.
The issue is therefore specific to the identity/passthrough (or no
IOMMU) case rather than to a particular MP2 generation.

The sensor buffers are tiny and gain nothing from being placed above
4GB, and coherent DMA was in fact 32-bit by default until it was switched
to 64-bit in commit c45d2b54cc73 ("HID: amd_sfh: Use
dma_set_mask_and_coherent()"). Restrict the mask to 32 bits when the
device is in an identity domain or has no IOMMU, matching how amdgpu
detects direct-mapped RAM, and keep the 64-bit mask for translated
domains.

Fixes: c45d2b54cc73 ("HID: amd_sfh: Use dma_set_mask_and_coherent()")
Reported-by: Gururaj Naik <gururajnaik166@gmail.com>
Closes: https://lore.kernel.org/all/20261211193323.4488-1-gururajnaik166@gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
---
 drivers/hid/amd-sfh-hid/amd_sfh_pcie.c | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
index 443922bb2052..e9420092adc7 100644
--- a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
+++ b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
@@ -17,6 +17,7 @@
 #include <linux/idr.h>
 #include <linux/interrupt.h>
 #include <linux/io-64-nonatomic-lo-hi.h>
+#include <linux/iommu.h>
 #include <linux/iopoll.h>
 #include <linux/module.h>
 #include <linux/slab.h>
@@ -437,6 +438,8 @@ static void amd_sfh_remove(struct pci_dev *pdev)
 static int amd_mp2_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 {
 	struct amd_mp2_dev *privdata;
+	struct iommu_domain *dom;
+	u64 dma_mask = DMA_BIT_MASK(64);
 	int rc;
 
 	if (dmi_first_match(dmi_nodevs))
@@ -471,7 +474,21 @@ static int amd_mp2_pci_probe(struct pci_dev *pdev, const struct pci_device_id *i
 
 	privdata->mmio = pcim_iomap_table(pdev)[2];
 	pci_set_master(pdev);
-	rc = dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(64));
+
+	/*
+	 * When the SFH PCI function is in an identity (passthrough) IOMMU
+	 * domain, or there is no IOMMU, the MP2 sensor engine is handed
+	 * untranslated physical addresses. On a system with memory above 4GB
+	 * a coherent buffer can then be placed beyond 4GB, which the engine
+	 * does not address correctly and corrupts memory. Restrict the mask
+	 * to 32 bits in that case; a translated domain keeps the allocation
+	 * in range, so the 64-bit mask is fine there.
+	 */
+	dom = iommu_get_domain_for_dev(&pdev->dev);
+	if (!dom || dom->type == IOMMU_DOMAIN_IDENTITY)
+		dma_mask = DMA_BIT_MASK(32);
+
+	rc = dma_set_mask_and_coherent(&pdev->dev, dma_mask);
 	if (rc) {
 		dev_err(&pdev->dev, "failed to set DMA mask\n");
 		return rc;

base-commit: f196c329e686b168ba5db982b1115f07ef7ddc0d
-- 
2.34.1

