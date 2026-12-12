Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797037987;
	b=FJazGJH7di/6qcdoVkX9kImM4AbQ58dFW8vNVpiRGuM5Q3ayefdQtV1O3GuweWuEzUEh
	 jQdaviAIwbHfzzUsYEUbukQAdC2Jc3zBpRyE/5fRGti+7CmMFKTCvKZKrFsyd/98Mvkab
	 BVDJRwYfiE5o7WV1WJFgc4HyOSsQ+1K/8gYw1Tt2nmazQRGiGZxQIdJ6D2hBwgELdchmv
	 EzT2jXVN7w4FE3RmoyuRQkjvuptSGaFjM193qaLVXSwk8H/I4fgLTlcZXR4o09hzEwAYr
	 seN8qXADQY4gWYtSTk53OljvTB1AfAciuk5B4/VD6STN6rwMg/qDmYBvN4JbMmlMScQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037987;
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
	bh=GLiy3OQYhpMVmZArm76uzNACF4VBoJiHomlvJSe+uNs=;
	b=3Z/ymC4TKFg5Qzu2Q+Ddg62YDvVtTm3BHdboIle8LGceZ5RuVANJcRxwNeW6hYQ0tzlW
	 CMGpUZwTBVkMk3lEkVMzh453H1Q3tEUsfh5QBeyFAN/zNiWBt3//FEftZzWx0jks8jDF1
	 VXFNbn+J3Cb3PW3FhuGAn5s2DAFxR5OwnBTJI+3I8vvL2KFMShB54yzX2LQoLR4whhAs3
	 ocOKOAlbcKJK4hYqCVrsroxRCEr1zr0E+8fQlZfkz890FvdydQDaXSI0enmygPw+S00e9
	 qbAP/z6Qq0rUVw8X+acM8Jl7l9XVGqeyQnVm5EHC5mxKyiEzisJaJZh/R5wv4K8CudA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DhqparFg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.29
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012029.outbound.protection.outlook.com [52.101.48.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D975606A31A
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 01:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D975606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DhqparFg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=grNLC/Wq63ecrQWkrn0iZww/EBiPANI9YV4SElcjBcn0Cvjw/1tkfMAgM6/PSTKTZ9W6MhKPgA42DZVEcUEfFp1ckGmWSp1OV5lAgKjD/fVE479E0/ysC03RrqtV5SdndVNWugAmsfc7fglK6W7fiz3xVvWp2HN2kTG3wrOH1nVIFfBTQcQibrrf1c70UJRFT0qMPYNdjLarCvYPM8E+4Q8W+vd7VxHV5BQiPuKprYr48MEdncVjpHi0j+9L4a9uMmaBnF71hBT+WqvFwNkPFCtR9Gs9g4i+o9bq67sO5KlPzi8MSWi536FptWA1euQ/TRVpPSD6noactPszWcedxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GLiy3OQYhpMVmZArm76uzNACF4VBoJiHomlvJSe+uNs=;
 b=PO76/N6cR/uESAylKevbqNo0Ud3hABrdNstgPwZzOxpDcDKUAMmI/p+wIKeifx/+xxd6Bbkd8w2YbgqTKH2EUg0VcTr9OE+lPQs1coMQgS5xYxGGeT54+NrnUJwt+eZunRU19LgFjgbfy3K5hPhAyfn6e3nZdSMudgfeE+lngLvoRbemfJWHFZkkSe8zi+p0by6r1Gl29ipzJ1bupN31cT74zeD7b6vbT3wOkKXOnrbU8eE8igtpvjKGwAnU4q023d+LFldU4uTEI4T2ANpY/qbamwsq9Xpjwewy+1w5JxjuSasJPsFAizSNDQX+oGQROKiXFmgjoJFUHEAuuLgJGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GLiy3OQYhpMVmZArm76uzNACF4VBoJiHomlvJSe+uNs=;
 b=DhqparFgIanv0QbFZX01k3eZ+w9J/ruIWNSZhOp+pYGtLiwmnGVgup+SMGBo95J0L9sdxsZhBVuqNtnNj4q/wveF3I/XHqnrIeeYHyKeh6FJ/nMrvOGeOUjztwXBf4xM6LcU4vMy62Fle8INJHo1kEY8rFq2fwG5jJ/6Kxkk0bc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6550.namprd12.prod.outlook.com (2603:10b6:930:42::6)
 by CH2PR12MB4053.namprd12.prod.outlook.com (2603:10b6:610:7c::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sat, 12 Dec
 2026 01:12:58 +0000
Received: from CY5PR12MB6550.namprd12.prod.outlook.com
 ([fe80::b0a5:664e:bd0f:3f14]) by CY5PR12MB6550.namprd12.prod.outlook.com
 ([fe80::b0a5:664e:bd0f:3f14%6]) with mapi id 15.21.0688.015; Sat, 12 Dec 2026
 01:12:57 +0000
Message-ID: <9a3ef11e-d5f4-41fc-9346-10a1b9d97b97@amd.com>
Date: Sat, 12 Dec 2026 06:42:45 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/4] HID: amd_sfh: Fix 32-bit DMA mask truncation on
 Renoir MP2
From: Basavaraj Natikar <bnatikar@amd.com>
To: Gururaj Naik <gururajnaik166@gmail.com>
Cc: Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
 Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 benjamin.tissoires@redhat.com, Sandeep Singh <Sandeep.singh@amd.com>,
 linux-input@vger.kernel.org
References: <93e7ad34-30f2-4ddb-9fa5-d9150acaf29b@amd.com>
 <20261211193323.4488-1-gururajnaik166@gmail.com>
 <02e1a911-6e96-42e7-8291-757703458a8f@amd.com>
Content-Language: en-US
In-Reply-To: <02e1a911-6e96-42e7-8291-757703458a8f@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0297.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:21b::10) To DS0PR12MB6559.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6550:EE_|CH2PR12MB4053:EE_
X-MS-Office365-Filtering-Correlation-Id: 25062010-f664-4ffc-5ee8-08df57ed0e1f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|4143699003|11063799006|5023799004|261009223027099003|3023799007|13003099007|18002099003|22082099003|10067099003|261102123227099003|261028144727099003|56012099006|261026121527099003|261021121427099003|261026140227099003|261021123027099003|261022105027099003|261022115727099003|261022113327099003;
X-Microsoft-Antispam-Message-Info:
	5+8sQbmLpQNvPrqpfVMbVEQeg3buxgRH85fY+IRdMP9lu/QpCvlw/t2rSF+fe75wvhrx1YVGI0PT0YVBqjG6KiwBZIVabG9N6Rn/N/HmUXaFffQHzF/3Beb36Qjn3qf8eajYBmq2i5RqlR3sfxS5wydHA+0a6uez5Ux6DqIdZSmHopqKbBgbWmk+LEqqyO/M6V5EyFxTi43e+9yul2dp43w0KiXIH6Lrme0momASBEpg1pwj1k9tyNTfqk/OKUAhKykjdH4EoXvDt0OMa9nS2R/Mjm05tgChSjDqelVMPbUkrmTSQXAeC4R7WSWpgcxCE/s9XWA4YtXjOPIhmhuU9GFug10fxgOwxPIq2zN0MTqtHAL45yWKqLHEYLrTzGKwNJOS/bWT44QT/N4uDGGZn0i64mKxmRfzsnfOUPSKMFejc/1VnzdfwXH97oeiGSkBehxuac37CHhup9/GOIOzgx9QAtn89Ob0qULYbi/ZngCvnl9WTk+EJWw9UxwCsjGbcwn8dIuCBvzRwgcintpqMZ+QfF8HUM+VzkLPQ83US+WAfK0ALDHsFazEWNEpybAQQIr56wqawrXK7L6ODR6U3ey15BKn6eB3qh0tNtsut40=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6550.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(4143699003)(11063799006)(5023799004)(261009223027099003)(3023799007)(13003099007)(18002099003)(22082099003)(10067099003)(261102123227099003)(261028144727099003)(56012099006)(261026121527099003)(261021121427099003)(261026140227099003)(261021123027099003)(261022105027099003)(261022115727099003)(261022113327099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?U05jMVF3NmJVcE9ZTjEvQlEyeVRET2lrcEV3MmVueXA1NDBFTzRxYWJYTit5?=
 =?utf-8?B?TkozeFNLSFlsWWxFbEZYdlp6TlR2QVBuN2NuMkkvaFB3ajJGd3FmMDJDVEgx?=
 =?utf-8?B?VnZET0JFa29kUHJmdmdWc29vR0swUEQrNnl1MTF0cVB2UmQycHByTmtoZVUy?=
 =?utf-8?B?VEVMZFMwNDRjbGduWlEzK2hENiswM0hRR09Ld3JCOG85SVdwdlFGV1NvK0RF?=
 =?utf-8?B?bm5Kd2hLTXFlSTNlS2MwL1c2R28rcmxzMGE5NjVEa3R5VFA4dzMvcVRnb0NP?=
 =?utf-8?B?T3pTOHg4REFmbERCZ016UW1tNjVXelFlZjV0UFQ2czU5QzZCZHNlMk1ES0lW?=
 =?utf-8?B?WXBlYlQ1WUJlQkZyQWZyMy9KM2ZvME5weVBncllQK3dvUFFZY1hCNHdZYmd5?=
 =?utf-8?B?YVlHYVJjMG5GNFBBaExic2RnM05jMEpaditKcVdtaGs0QXR6NEI5WnJSTHN1?=
 =?utf-8?B?TklIMjNIVUZGb3ppR3drZ0pHWVlCZmV2Vm9rNnZMbFhRbVh6L1FHVEhaOUR2?=
 =?utf-8?B?M1ZmcEtJZXV5WTdOektnT0J3Rzlpbm1acktiTWNqQzVLYkZuK0xEdHlRQWxX?=
 =?utf-8?B?Yks2cTV6aGNXUzVZbTgxcTZlMFFqaUJiWTVYWHBqR2xDTTFNaWpNcUNZVlF1?=
 =?utf-8?B?MXlRbXhNdnZjcm1PY2U2RWlmT091QUN5SUtaTzM1bVdaM1UzN2o2VU1xNFlL?=
 =?utf-8?B?SU5mRHgxQVozaGdYZVRzRTNMSG1oaS9NSjVCV2IzYzY2cE5EalgzUWI5WHdB?=
 =?utf-8?B?SDBoZmxLWU1Zc2kzb2V0V29helhPMnZaeGRIdDlvdmU2NXl6emVwNFlhUzNp?=
 =?utf-8?B?MmtlSTF5bno3WlVqRmZ4b0IxMnJKZklsUjM0Zkl6aUd1ZWQxeWg4TC83bCti?=
 =?utf-8?B?RFZMS3ovNktmaHVncmo5TE9GZUtveGYxUFE2bWxPcTlWTTNPY2RSUlFSc0Jr?=
 =?utf-8?B?bWVLRklFbkhtS2dPRkNDazlmY1lkeHZiLzQ3cnFTcUN0VXg5anZ1RU1tYmt6?=
 =?utf-8?B?QlJJakw0eGxoSStpaFduQXdmWCtnbjljTUZMcWp0OG84MDRXNTVma1hSSlNi?=
 =?utf-8?B?eXdzMEFSOXptemdsUWlKeDViVS9oNkoxZkFQc1NTUHZZdmVCZENlblpsSktj?=
 =?utf-8?B?TlIvcDhEWjVwNTljWlVPMUZPekFWSXREcEtSSjloT2NOcEpPZFNWc3hER3hx?=
 =?utf-8?B?dlFKUldRdlJFbmh0WWQ0RlNpQjlsdExrcXJMcEJxbk5EbENZOXRjdWFJdFhM?=
 =?utf-8?B?eVFkSm5La1dORzJiNzhCNGRITGdoSWZycVNnc2IyNnpKeHkwdEpJTGhGYVkx?=
 =?utf-8?B?ZElOWTdYdUtRUCtFeDU2NFZUL2ROTjRBSS95UVhEbC9VMXFVak12SloyMWlB?=
 =?utf-8?B?R3Vwc0tqQUYzK29tSmFWNUhVQVFLVXFpbk9YZmQ3amdWSGV2d2RQNEoxeXVD?=
 =?utf-8?B?YW9pM1VhMlA2OXYrRHVIaEowRGpLVHlZQlNnMnhVSXV3SFJkKzB6aGcyRVo2?=
 =?utf-8?B?NEtEcDFvUFpMSE5QRWZZSWZuUW9ha1Z1MFNVcXpVMzNrZHYxYjdUS2pWT0Vl?=
 =?utf-8?B?SFpva0Y1OVFraHlFcDZCMGNycDgxaWpMRUhRY3NYc09XRmN3NiszOUsxampD?=
 =?utf-8?B?QW15dklMc09UeUFpR0lIcTRERGpEYW91cDN5VWlhY3grRjdHWHFTYUhuU2pR?=
 =?utf-8?B?RTJoaFpZQ3E2djZnQ0srRXExMnlMREZWdjFZRG9NclArZTg4UlkrRmdkdE8r?=
 =?utf-8?B?ejFMNFA3bm50MUJ3YnpyT1EwSVdObjRVVmVFMm9FOVNkVGprV1BOVzl6MU11?=
 =?utf-8?B?WCtqVC9xcTg0Q2padHBCZEhPeDNSSjQ0azRibTBjUFN4Z2k5UnJEYXhEVWlL?=
 =?utf-8?B?Z1dqelkrUkhzVlFXK3lIR09sMFdFcDZnR0xNRlZYc1lNTW9BLy9OMWlTSGh0?=
 =?utf-8?B?a2xxWDh2Y3d5TGVCak9nZWU2a2lLWnRsL1BpT25TU1dCZi9SMkR5VnFPNEpR?=
 =?utf-8?B?NEY4Y2tPbVE5M3RIOWdBZTlyMFhGRUZVdFZwbDUrVG03VUcrNWRGWlRuNHNk?=
 =?utf-8?B?c2ltbUlsY1ZxSkZDbkdDTlVEU0lGdkNCY1B3akZpK1ZBcng1Q3FjQ0VlLzRQ?=
 =?utf-8?B?dVFLSkdrdy9laXZUQUxaOVBVOHhvcGdDaXlIUHh5VG4vajhMUXEwcCtKSGta?=
 =?utf-8?B?ZkxibmpxemI5RkVHWEEzcUNzM2hYZ0t3empabFc3OG9USWZXSVBYcUdRUjNC?=
 =?utf-8?B?WmJRTFlETStaK0NvWmJKa3JTOWZYenhZY1ZTU0F5SHFQNnV5bk5PV1VpL0hF?=
 =?utf-8?Q?2OVdQ8NxKh7DTUB6vU?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 25062010-f664-4ffc-5ee8-08df57ed0e1f
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6559.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 01:12:57.2375
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2p6oW59gS74fyzp0udS4Iq5FpVI0MtPXtzUBuDjSLvuYzP74MpyEHae7PZzrV8aXs0WMjptgUDhKdJUSO2lc+w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4053



On 12/12/2026 6:25 AM, Basavaraj Natikar wrote:
> 
> 
> On 12/12/2026 1:03 AM, Gururaj Naik wrote:
>> Hi Basavaraj,
>>
>> Here are the sysfs outputs on a normal boot (no iommu= kernel parameter):
>>
>>   $ cat /sys/bus/pci/devices/0000:03:00.7/iommu_group/type
>>   identity
>>
>>   $ ls /sys/bus/pci/devices/0000:03:00.7/iommu_group/devices/
>>   0000:00:08.0  0000:03:00.0  0000:03:00.2  0000:03:00.4  0000:03:00.6
>>   0000:00:08.1  0000:03:00.1  0000:03:00.3  0000:03:00.5  0000:03:00.7
>>
>> And here is the test with amd_iommu=force_isolation and stock
>> DMA_BIT_MASK(64) (keeping only the Dell Inspiron 7405 dmi_sfh_table[]
>> quirk):
>>
>>   $ cat /proc/cmdline
>>   root=PARTUUID=3a94ae24-85f6-4b9d-bb5d-5de7eb9a8faa zswap.enabled=0 rootflags=subvol=@ rw rootfstype=btrfs amd_iommu=force_isolation
>>
>>   $ cat /sys/bus/pci/devices/0000:03:00.7/iommu_group/type
>>   DMA-FQ
>>
>>   $ ls /sys/bus/pci/devices/0000:03:00.7/iommu_group/devices/
>>   0000:00:08.0  0000:03:00.0  0000:03:00.2  0000:03:00.4  0000:03:00.6
>>   0000:00:08.1  0000:03:00.1  0000:03:00.3  0000:03:00.5  0000:03:00.7
>>
>>   $ cat /sys/bus/pci/devices/0000:03:00.7/dma_mask_bits /sys/bus/pci/devices/0000:03:00.7/consistent_dma_mask_bits
>>   64
>>   64
>>
>> With DMA-FQ active, dmam_alloc_coherent() allocated IOVAs below 4 GiB
>> and all four sensors enabled cleanly and streamed via IIO with zero
>> IO_PAGE_FAULTs and zero memory corruption / MCEs:
>>
>>   amd_sfh: start_sensor_v2 sid=0 intr_disable=0 dma=0xfff93000 cmd=0xc8001001
>>   amd_sfh: wait_response sid=0x0 expected=0x4 ret=0 resp=0x00000340 (status=0, resp=4, sid=0)
>>   amd_sfh: start_sensor_v2 sid=1 intr_disable=0 dma=0xfff94000 cmd=0xc8011001
>>   amd_sfh: wait_response sid=0x1 expected=0x4 ret=0 resp=0x00010340 (status=0, resp=4, sid=1)
>>   amd_sfh: start_sensor_v2 sid=2 intr_disable=0 dma=0xfff95000 cmd=0xc8021001
>>   amd_sfh: wait_response sid=0x2 expected=0x4 ret=0 resp=0x00020340 (status=0, resp=4, sid=2)
>>   amd_sfh: start_sensor_v2 sid=15 intr_disable=0 dma=0xfff96000 cmd=0xc80f1001
>>   amd_sfh: wait_response sid=0xf expected=0x4 ret=0 resp=0x000f0340 (status=0, resp=4, sid=15)
>>   hid-sensor-hub 0020:1022:0001.0007: hidraw1: SENSOR HUB HID v0.00 Device [hid-amdsfh 1022:0001] on pcie_mp2_amd
>>   hid-sensor-hub 0020:1022:0001.0008: hidraw2: SENSOR HUB HID v0.00 Device [hid-amdsfh 1022:0001] on pcie_mp2_amd
>>   hid-sensor-hub 0020:1022:0001.0009: hidraw3: SENSOR HUB HID v0.00 Device [hid-amdsfh 1022:0001] on pcie_mp2_amd
>>
>>   /sys/bus/iio/devices/iio:device0/name:accel_3d
>>   /sys/bus/iio/devices/iio:device0/in_accel_x_raw:0
>>   /sys/bus/iio/devices/iio:device0/in_accel_y_raw:-9
>>   /sys/bus/iio/devices/iio:device0/in_accel_z_raw:-4
>>   /sys/bus/iio/devices/iio:device1/name:gyro_3d
>>   /sys/bus/iio/devices/iio:device2/name:magn_3d
>>   /sys/bus/iio/devices/iio:device2/in_magn_x_raw:-81
>>   /sys/bus/iio/devices/iio:device2/in_magn_y_raw:-15
>>   /sys/bus/iio/devices/iio:device2/in_magn_z_raw:-82
>>
>> So this pins it down: when group 4 defaults to identity alongside amdgpu
>> (the default upstream boot without amd_iommu=force_isolation),
>> DMA_BIT_MASK(64) passes untranslated physical addresses above 4 GiB
>> (0x110ff9000) and corrupts RAM; when isolated in DMA-FQ, the IOMMU
>> allocates <4 GiB IOVAs (0xfff93000..0xfff96000) and everything works.
>>
>> Since normal users boot without amd_iommu=force_isolation, how would you
>> prefer to address this for v2 -- keeping DMA_BIT_MASK(32) for
>> pre-SFH1.1 MP2, or scoping the 32-bit mask another way?
> Hi Gururaj,
> 
> Thanks for the detailed testing — the identity vs 
> MA-FQ comparison confirms the root cause is the
> passthrough domain handing MP2 physical >4 GiB addresses, not the MP2 generation.
> 
> I've posted a patch scoping the 32-bit mask to the identity/no-IOMMU case: 
> 
> https://lore.kernel.org/all/5609de9c-66a3-4c01-af8e-c24e6da18b43@amd.com/
> 
> Please drop the DMA-mask change and send just the Dell Inspiron 7405
> intr_disable DMI quirk as a standalone patch.
> 
> Thanks for root-causing this.
> 
> Thanks,
> --
> Basavaraj
> 
looks like https://lore.kernel.org/all/5609de9c-66a3-4c01-af8e-c24e6da18b43@amd.com/ 
doesnt work ignore this . We will work on your v2 patch.

Thanks,
--
Basavaraj 
