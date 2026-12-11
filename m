Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797008040;
	b=XXjsR7JHbsY/YuOGwJofTiLzA8M0ToH5AoqoeJmMelxoVLOg338sJ/DzIn04B7CKh7yv
	 pFoVxlJbXzuroVHC/M4VHSx+EWch76mFJIhg0e2JErdqc5Kq7JPEy8Jt0nser4tx8WbrO
	 2Kdie6iUTe3eM9LZJFlYCZybOBr04Y8AGyWpjx3W/UKuYZKFCF1ot1DGXWj343cfhJgvD
	 UNKNiCOyDOrpqt8EK7nJ8jsBKpryYwkQzbwkvMVSTas+WEPA/ynAfcZi9suiL2qXcCV2Q
	 JpjiMeLtJVTNqzNOh1i7S8TTspJ98QM+OP6s2K8zddHMHHe+9/vakLwwtG7cQlhE4XQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008040;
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
	bh=9bYXiP+ONUgGBUMmtwsUh3KwHWY4seGLv+hs1gUATdM=;
	b=K0iIqwjcsB9HV/9g4beoBdeWm46owa0eiFvf/c4MeVVQW0U//nXTFRqpzRfnAuQXenro
	 vNGwnRVo8jadT+aRjdVFq36hoFDRbpVuY1ia+N7McTI+HhYN5+p6JUEAO1qxFO7S3XP54
	 KSz/wslB6RxhzPY0wT0uaBn8onOp0pjuKHYIPXKeXv8vRKhpfkIKhXAGNiP8cNBwnbyc9
	 SgMu8CSkcf9IYNYhS2ySSBUciAY/k0J5HUT4JbARQQuGEyhtoFValfceMVJXs/xRuVvMD
	 ZighiKbe9zq76MqX78NA2a4oa8otlYNc80qSo+w/IbKCEGPcTSsMp4yhHLzlQm4GA3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SOtu1IBo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.71
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013071.outbound.protection.outlook.com [40.93.196.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 858F1606A33E
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 16:53:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 858F1606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SOtu1IBo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TIiJgl2glckYwj5vu8VEHzjFimUUeDlF0KUe/43o4G4FuQ/OX9nwQMUsu3FGkoGtFdiyWS6VMwMC0+rgoRYomcN325/k30e0u7f62/+xBjSNtvekkSf2lYVFAEAl82u6+whQBKAaa5WOQdJI/3IMhK16Z67VFQhpiUgDM8FTy183z61zWxlqo/HWfNXpLDbcn46Bvw9GbkdgmSDVBeXZbOWuFZ8tdvFQ1wM/iM00DGYd2Swck0ddBRkgMw/Aya+dF7KveX5G6lq2qOMk0Es4ZE08mYEYB/5zLqhIa8EJayJinaGIwtYGQXX2VfWXZfjosTDQhHrv2t2W+wF/AldDeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9bYXiP+ONUgGBUMmtwsUh3KwHWY4seGLv+hs1gUATdM=;
 b=LqoonFY/0beGvz+NfrFcZ4FFomhCc8IRq3hJ/nUwYcUDY4xYS+xzBv7z+dnlxsuHtGCxqtmkWZp3C7LrRufcbQczLPlkSGsUkh0z9pCvCN4C9AnTSEUYwW5nZ81m7qhcBoq/zJjHYcP9s7jBEAn++FZ+alCo7zq1xJqaPjEKkaRi4UpxrWDmVJJwgCXlZdegGiW+IFWC2ToqIyw8gyDCmjuQALpv1+ZLc9Kx0EDfyEe5GK3+D9iyxcH4FzJ1kwSG3R56iKhT06pMg6kal9pZMqdINyB/+GRHgjNNtGH6Nqq6hslqEhAprPXRvtLjyXmjieTl8IKVFONFOqVfXsWJuw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9bYXiP+ONUgGBUMmtwsUh3KwHWY4seGLv+hs1gUATdM=;
 b=SOtu1IBowiQTi9DVhIDAbsuD9vrH3aaf76FUsS5PrY3pMZMmPJvLhqcA9do6ltO8K54p8DIG/+AAPqvWLeuSFNjxwTk5qUJGVUr1QlleZKMS7AjJKGz4e1ZGV+2FTuLzKioLF/46b0tbh+lqoL7rXbssNGn+9aHZEo5qn9HVW1o=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS0PR12MB6559.namprd12.prod.outlook.com (2603:10b6:8:d1::6) by
 PH7PR12MB5998.namprd12.prod.outlook.com (2603:10b6:510:1da::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Fri, 11 Dec 2026 16:53:54 +0000
Received: from DS0PR12MB6559.namprd12.prod.outlook.com
 ([fe80::3f99:f532:cf6b:ea46]) by DS0PR12MB6559.namprd12.prod.outlook.com
 ([fe80::3f99:f532:cf6b:ea46%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 16:53:54 +0000
Message-ID: <46f37649-067f-4cb9-abed-8b408f5b5fc3@amd.com>
Date: Fri, 11 Dec 2026 22:23:48 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/4] HID: amd_sfh: Fix 32-bit DMA mask truncation on
 Renoir MP2
To: WhiteDoor6767 <gururajnaik166@gmail.com>, linux-input@vger.kernel.org
Cc: jikos@kernel.org, benjamin.tissoires@redhat.com, Basavaraj.Natikar@amd.com
References: <20261113213533.13139-1-gururajnaik166@gmail.com>
Content-Language: en-US
From: Basavaraj Natikar <bnatikar@amd.com>
In-Reply-To: <20261113213533.13139-1-gururajnaik166@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0PR01CA0106.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:af::16) To DS0PR12MB6559.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS0PR12MB6559:EE_|PH7PR12MB5998:EE_
X-MS-Office365-Filtering-Correlation-Id: 0236842e-ddf5-4855-41d8-08df57a756b2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|261028144727099003|260925022911599003|261022105027099003|260925021911599003|10067099003|260925021311599003|56012099006|261026121527099003|261021121427099003|261022075727099003|261102123227099003|261026140227099003|261009223027099003|261021123027099003|261021135927099003|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	sb5HXty+MI0RViQEyiB1BgwHXuaSYGHGs8xJr7CkxMYZ1gLhpZjd7kBl5ufhmeY3g+3S/vzV4SCBquI9vYhl5e00tpO2hcDjJGROIPr9APuqM9UkrcaH9Y+isR8M17ltvT9NogJx8Xf3wCA0os8KJPmy3oyh9qRQmXy/tqib6j/r9UNpg7sMEPNl7zVPRNoZBo4ZfwThBwM4hxSyq4p8Io1/6xCVTzA27hUnFoXj/5tAux/WQzsOc/RuqJeiKeBe2OQjzHGgX7Zph+DLdxmdm/3GDJONQehU0bwahGfIzjV437jAaNp3wqF7q301LVc2yn1JSEXSmk4QD3+EM8t7TfFLllfrwjh9KpVodM+tUSEMyRBSoNTfrH18exfdeHgtG+HyOnFfgnJgblTunK6+8ToF0mOkhQaOG+z5N8h9g5uxag5+Zf8waTNdUz6jCr80pqT3mwFy3czfilTNU0eTQKp1KyUJ4UQYWw9IQFlTanfHpw3l4LIIgIVtWAx53tSkkJ0U9WKXdFyB48PaWIl9gvoLMCjTTc9sIGUGq0EA+o2ClXtIeM3r986Zi1vXpJRn640NM+HwdlerrsDdFymeHqQYvQswTRlIWcIDdc/fVTO4ulU8gxApdp4oEod6yVo/bv/bmFbOdGdl4DwgL+BNV3z4SQo5+S3UiTGaCtJ109U=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR12MB6559.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(261028144727099003)(260925022911599003)(261022105027099003)(260925021911599003)(10067099003)(260925021311599003)(56012099006)(261026121527099003)(261021121427099003)(261022075727099003)(261102123227099003)(261026140227099003)(261009223027099003)(261021123027099003)(261021135927099003)(22082099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QVY1Z2x3enZvaGtFRjNtak54VE4zazVzYisrY1owWERiTWdTYUM5VG9oaFo4?=
 =?utf-8?B?b3kzUTNybEtvMTRONllYWW1JY0RTODFqOVhPc3UwNEZkd3dmRVlLMzhmZnZl?=
 =?utf-8?B?dXdTajY4ZForK083K0tGZFJ4Q042ZndWQ3NlT2YwTi9tTVQ0Qi9mVklGUXpl?=
 =?utf-8?B?b1ZwQjdlQUxST1cxMTNEWDFOZ2lseXRURTk1SmtUS3E4Vno0NnZGWnNQc01W?=
 =?utf-8?B?TzJja0NNaGFZVEFzaVg1T0pGN1VSRGRvTFRoWnM5My8xRGRwMjMveXZkbWhI?=
 =?utf-8?B?NjBjZGxvaUFRT3JtSUtLNlFwQlRuelNwc2EwekdPM2t1bktzemwxUzBzRXRq?=
 =?utf-8?B?cm5IemhQaU9zRUJMTW5SL01pd0ZZbHBnSlZWL3lXTFRDY3FKZ005eTYzK2JR?=
 =?utf-8?B?MWVabTZIVFZrZk14eGhSTTQ0TUJ1N2pDa0IxaytBQ2NaMFFNZDI1UzNyTTJI?=
 =?utf-8?B?VjZSNWtnK20zRlprZUg3S2ltbWwwVlM4VG0yem5SRkZ2YlZ1WGNmRUNyMVM1?=
 =?utf-8?B?SllJWWUrTnRTVjhXU3JMdVA0a1VDMDZQdWtQT1FGVzAzUGI4bjRFYzV2ZXhX?=
 =?utf-8?B?K0RwbHFRaitsd2dvTFJ0NXdZaEdxR2l4VDFibHJnQmwwWkJUTDZCRTNYTEFk?=
 =?utf-8?B?bmRnOUVtWStybmMza0hKT1QyVG8zWFR5UFdhUVFyeFh3eTQ3T05DRlphQnpT?=
 =?utf-8?B?ZGhDSWFlN1VxcXZLMEhkWHRuZFJIVUlYMlpDaSs3RmZrU1Rodk02NXR6ZFhS?=
 =?utf-8?B?ZHNzVHcxbDRiYUhZM2VCNjdTVkZvQjJtb3JRVWtqc29LdFhQWTR6emRma2tw?=
 =?utf-8?B?bzY1cHJMenkrZlZPejdGdDRZbGw1UEx0OEFaVyt4MENzVTR4dm9TRUM3aWl4?=
 =?utf-8?B?N1k0V21yTXc2UzhLZUJYOU5nSncxWS96aGR6bUR5eWtza3Q4T0hhbFh1cHZF?=
 =?utf-8?B?NVJ2cDZVSzRiU084VEtwTG14dzJNZVRtUlJ3OU5pRzZaL0t2cnBlTXlxeDJz?=
 =?utf-8?B?S3JCQ2dQTGJOOVBVTUozSlBVZE42eWlocUV1SWEySno3Vmh6T3UzbU81eUIw?=
 =?utf-8?B?UlFRUmdxWkJGcU5nMlhGZldrNzNTam9yZ1JhVlFXWjZLYmpueUVUWlJvOGkv?=
 =?utf-8?B?dEZ5QVIzUVBncGZncWV6TjVibGwwUjNlNnduZnpkM1VxMnJ1RmQ4SC9LYnlH?=
 =?utf-8?B?ZnQ1V3ZIOEJkdGxuaXBSd3F3RlR5S1kyS1kwT0FFVC9PWXRZRUhIR1czNXBS?=
 =?utf-8?B?ZUJmVHZHdHk1NHRNM3p0UFlCTUVXYThFUEZYK0lqV0VjdmlzdHhWU2J3TlFY?=
 =?utf-8?B?Z1BBQWRNK3RhRE1BU2gwUHZKS3R2TU5YaS9Ga0FMdlRpQWh3NHl0eU4xRzhx?=
 =?utf-8?B?YkM3VGpzOGt2T242MDRYMW5uekFWZ0pYYk1NbGRHM04xOXVJYW1UdEloM0hy?=
 =?utf-8?B?NlltUlJHcXhONXBUVnZxNFJLREo0QVdRU0Q3dnp4aG5uNXUvYUxFOVBYVmpJ?=
 =?utf-8?B?dEVuTGZFMmJUeU9rdVFYTi8wUVM5d1BjdTlUWnI5QmRHUUpQZEQxdWtKQXR3?=
 =?utf-8?B?bGF3ZllLYitxR0RlZW9uWGlPcG9Nd2RtSk5VRGx1Y3U3ZFJ3K0QyV2dmSjVI?=
 =?utf-8?B?R3BzckpSR2lZL1BDaFlBR3N6SlA5SUZnVXZneEp2R0hUQzZUM3R5TkNjSlVL?=
 =?utf-8?B?Zm5hcnlyUnh6K0J6RmZGNmdCOE42c0J6NVlubDA2TFQ4WXNCbDNoU1gyQkJ3?=
 =?utf-8?B?czBtVUc3aXhFOTJSZUZUalppd2d1YVRuc1ZjWnlxUlNYbEE0Q3pYUTBSMW9y?=
 =?utf-8?B?TlVyN2d6WVNSWlZPSDR1YWlLeE9GWXloWXRPdytDRFR5TjVHZ0RIVmFxMmho?=
 =?utf-8?B?VU1LMnczZFFoTmJ2NnNOczNmVmRieDlYS1NjQlVteGxKeTB2eHlIQkFWbE1p?=
 =?utf-8?B?Zzd4cHlxZkdhb1NwWUF4S2o2MU1MMDdNaTRtQjROMkRwUVlEVml1cWJqSGs1?=
 =?utf-8?B?REJLMkhJelg0YVFDeWxsZWdneFNhbmptSDN0MlRzTWYxaTRzNU9jWTc4Ukk4?=
 =?utf-8?B?emZpTDQ1NDBWRGx1SlIrUHpSL1ZEMDlZUnFEaFJJRTRTb3RCcWlhbTh5U0Fq?=
 =?utf-8?B?Q2hVVG84QnFnWkZHNlNjdlJJcStybjlIMkMvbVBIeEtDT0NZbGlMWG1PUlZp?=
 =?utf-8?B?R0dqOHV1cXJybkhUNGxXU2F5VjcxOXVRVTNrZyt6VnV4NnlQeklheVNuYlR6?=
 =?utf-8?B?dTFYeWtsRUhObXEzR2s0WkliOURJZkRTK0JjUytxQmNYVEs0aXNWdkhFNDEv?=
 =?utf-8?Q?aUMGG2K5L4coAj1ZGr?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0236842e-ddf5-4855-41d8-08df57a756b2
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6559.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 16:53:53.9287
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jmwhsUKMXdqRHiSljPd2xca0DtAY3/y7deEUTcJGMgYuglg5QeIN7KJJoHeVMbkb8vlGdljPOWjZ65lsJFHd3A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5998


On 11/14/2026 3:05 AM, WhiteDoor6767 wrote:
> [You don't often get email from gururajnaik166@gmail.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> From: Gururaj Naik <gururajnaik166@gmail.com>
>
> AMD Renoir MP2 Sensor Fusion Hub uses a 32-bit DMA engine. In upstream
> kernels, calling dma_set_mask_and_coherent() with DMA_BIT_MASK(64)
> resulted in allocations above 4GB (e.g. 0x110ff9000). The Renoir MP2
> hardware silently truncated the upper 32 bits and performed DMA to
> 0x10ff9000, corrupting active user/kernel memory and causing MCE
> hardware memory corruption faults and bad swap offset panics.
>
> Restricting the DMA mask to DMA_BIT_MASK(32) ensures all DMA allocations
> remain in the 32-bit physical address space, restoring stability.
>
> Signed-off-by: Gururaj Naik <gururajnaik166@gmail.com>
> ---
>   drivers/hid/amd-sfh-hid/amd_sfh_pcie.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
> index 1234567..89abcdef 100644
> --- a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
> +++ b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
> @@ -298,7 +298,7 @@ static int amd_mp2_pci_probe(struct pci_dev *pdev, const struct pci_device_id *
>          pci_set_master(pdev);
>
> -       rc = dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(64));
> +       rc = dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(32));

amd-sfh has used dma_set_mask_and_coherent(DMA_BIT_MASK(64)) since the driver was added in 2020,
and the 32-bit fallback was intentionally removed in commit 0f2039482307
("HID: amd_sfh: Remove useless DMA-32 fallback configuration").
MP2 on Renoir and later has shipped with the 64-bit mask across a large install base
without the memory-corruption class of failure.

Could you please share the dmesg log and whether any sensor failure is observed?

Thanks,
--
Basavaraj

