Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797036934;
	b=W7GwgijPMc5UbaM83quXt+XZGbZH5UBaYu7U6TjpbpXyrCIsTVA4B4oQce+Tgi2SJuYx
	 LE0IXVMlnhZYueYXXkK70IPnsU0KZGbP1WbLjPLXgIixaYwG7xSPsAgCy14Q2ndSkpy9q
	 qcHYXjqcRu5AN4h/Zffc4VdQpb27uzihGFAZs/QQfqJoB0QYn4lZCmlT1l4EQlXEHZBCD
	 l4g38lvQ6gZK7Nt2u6ri0FoZfWZX5a90ksH9fe0kn06FUEqjp8r6W3ZNLyCw5g2muE+yA
	 cseNl4HOMmefgcGyJ8DSXP3KIITUpYN1vxHqpafs3eYGr7276c3K8POLFRsNcPwLKaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036934;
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
	bh=qXjz4xixbXUMQDX3nuPyoxz02gYXcRrY+ZEw6agJZjs=;
	b=qnd5UHnGfKM3QQw6WQaHpxjbOt4QraRJ0NQUKULeauh7UJyqN5iuG7Ii65EvVY9uAOWm
	 ET5oGc9NNZE8gOwXlUa0hAOI9tRXKVb2RRAQVFgX4D0ylBFqcACHghtRpO/MQgte3oLS8
	 ThOoML3at1lmFHxovjIcLbm/GNeR6q9m6YCjgBrQir2vLqAcqIlPGEuwBo2R3/30+dpL1
	 M8bdacNElKDkOm4WoW+5xOahRiHMnP2Sm+hn3QG1qMB9RsAsDJj50TW+YfrvfoBGRob/R
	 mzULRys+K+y03+O9Wkg4qBoDC1P6YKR9EofEoubjekbZ0nnT1808NAb5xlfJzH4Ha+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="mF/wynC0";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.48
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012048.outbound.protection.outlook.com [52.101.48.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D55F606A31A
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 00:55:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D55F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mF/wynC0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IXtlq7VDW3Wznbf9/AKh1V9vh2tuFW5CJstXdCaPGcjeJOJH6+BwN15Q5NByPV8HS40LIb6K11KsVQw0pa0Fjauq1aSu7rhIBuzwX5S2kFC7LkZDAj2+TijcOc2tBP/LrEbtB4WSVrPENn/bsjLnrdxxM7g/gINhHk9hEbY9ygc3yLzfvU4DNpE5rdMeAy4XLaagav0y5RGLZCMaqcK/iH4jrdB9NZ0CDQtngB+0wpgKrT7pIZ585YVL0Ej7S+wZwbaDX3+MwCCsTjy3yj3shZWm6OuD+1lH7yWliFfVa4dRt0Iv0ih3gLvm8Qx1BsWZJEPTkglYsN4NmrvV1urIdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qXjz4xixbXUMQDX3nuPyoxz02gYXcRrY+ZEw6agJZjs=;
 b=kDM+yzaM0YwjEkREMsxSJtEmQG6uSMX9kcTetZ8LQ1Luc7PHxcnMY5JBLSrqugm+D1vZItkqu+RGM0683yfwgOZgW27QaZMY4wfrNRexyTQuLewDYkdgshPZCFljH86ygJ0UhS7BuRxc4PPPMR+nHe3UetZ7ZZyZeJxMr0wCf6io6iKvHctemZrNgbheMD+PSQCJkju4xc+6/EWoWyJ6FNkpyBZnFlaPj5sIIaawmhL7+y+1JryBo/T5qze4Od81GPry2jlV0w16IvxgShnh/Ljzhvh9maEoS1bWRtMCI3XMx8D2h+zZ3/DrMIbK2gDrAsKEQrzZXvcNVQS5KX7luw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qXjz4xixbXUMQDX3nuPyoxz02gYXcRrY+ZEw6agJZjs=;
 b=mF/wynC0brogActnjYCAzknXvIeUp+AZRGY8l6usEFkSlBqtcbjK/5uSa9fm0D8qr9Lh9HCMaOQIMWDzQJnrasFF0Dp5NsGSsw/5qLr/GzpNtDbbMt5LJlAB59RFNevfRe+PhdFunIgLjpXLNmXbSQwLJzh239wdCu0NtFAu3Qk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS0PR12MB6559.namprd12.prod.outlook.com (2603:10b6:8:d1::6) by
 LV0PR12MB008041.namprd12.prod.outlook.com (2603:10b6:408:3f0::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sat, 12 Dec
 2026 00:55:31 +0000
Received: from DS0PR12MB6559.namprd12.prod.outlook.com
 ([fe80::3f99:f532:cf6b:ea46]) by DS0PR12MB6559.namprd12.prod.outlook.com
 ([fe80::3f99:f532:cf6b:ea46%5]) with mapi id 15.21.0688.013; Sat, 12 Dec 2026
 00:55:31 +0000
Message-ID: <02e1a911-6e96-42e7-8291-757703458a8f@amd.com>
Date: Sat, 12 Dec 2026 06:25:25 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/4] HID: amd_sfh: Fix 32-bit DMA mask truncation on
 Renoir MP2
To: Gururaj Naik <gururajnaik166@gmail.com>
Cc: Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
 Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 benjamin.tissoires@redhat.com, Sandeep Singh <Sandeep.singh@amd.com>,
 linux-input@vger.kernel.org
References: <93e7ad34-30f2-4ddb-9fa5-d9150acaf29b@amd.com>
 <20261211193323.4488-1-gururajnaik166@gmail.com>
Content-Language: en-US
From: Basavaraj Natikar <bnatikar@amd.com>
In-Reply-To: <20261211193323.4488-1-gururajnaik166@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0171.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1af::15) To DS0PR12MB6559.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 70e87f56-1495-4460-d7d3-08df57ea9f02
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|5023799004|4143699003|11063799006|261021121427099003|261021123027099003|261009223027099003|261026121527099003|261022105027099003|261022113327099003|261022115727099003|3023799007|22082099003|18002099003|56012099006|261026140227099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	1Sgh16WtFILidLjgOfbuNJ9o/998uFEG9iJOHsQ8HgLNqgP32Iw+ChUOHy5c+vmmrr0WxGDJ5+DnQae2I7hz8GRXY4Kg/10dLHOkyMipwea58g42BbOMHNdWCHLwHekjA8HI20mKrefoHEALtDDCywtq4aApcqaHuVn7TYlRbbULAfQeXXIXcUiMGxzM2/TkwNqMJhcccuR+aCKNdVc8n+jpXxSIZrklRQIJTmqZJMZdxhYXxRz1q9iXtd8cUCgef+jeJSYMlU5vIEFR/UW0jC4jKDMST+AOn/pKSwTB2VwM+3y9ywX+1lo+auK9wyPab/M+gMTWY9r+MTzoRxAVxll5JZYmnQJrI6A5U+/mp067rTJZ3/9E9GolufEAq6Bip/CfWM56Hlag3Naf7Sbl/aUf9ry1tfv8jHlS0wrFZRtLk13GGUs/jlQiQsEUF7EMVNaBV/7ixy/9AIH/VS+ION6aIzxHOJYGNoztc0wMYAy5TEXTQs25LPptm75bCxswfG9ji0QT2J2U3PqsmSt+8kitaKHKZ9c2+qKyOJqekEB/JGtswLFplZTk5pgxvi975ns1TZLdIMYdIvAWLYIG1q6vLK05UNsr2G48jP//hMY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR12MB6559.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(5023799004)(4143699003)(11063799006)(261021121427099003)(261021123027099003)(261009223027099003)(261026121527099003)(261022105027099003)(261022113327099003)(261022115727099003)(3023799007)(22082099003)(18002099003)(56012099006)(261026140227099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bnYwclNKWUMvTVF1SHhhc2JOa1lOS2M1Q2ZqOVc1TkcrZ3FMTlBqOUNaNU1h?=
 =?utf-8?B?MCtuRjlUTlBZcXcxZG1JZWNwS2swN241ZWkrdjZ3S0M0TWFvVGNWTUtOTS9n?=
 =?utf-8?B?TW8rclp0Ykc5QkVTTDM2MmIrdVMyWk5LcDRKK0NUTGxZb2YxbEhvb0ZHSkRN?=
 =?utf-8?B?VWRyMXJSZVJYSTh5eWZxTm1hU1BDZmxYOTNpSVIvc1RuYUR2U2F5N3QweVZn?=
 =?utf-8?B?bFUzc1J0Y3VWRUlNVlB2MWFNelBUanlNR0c1TTBwTEd1bEFPbEpBMFY1Yzc3?=
 =?utf-8?B?OTM2bGxiYzMyVmVOckhOTGowV1RxYVMwUzdzaWM3VmpqVGVLMUg1Q0RvNDFi?=
 =?utf-8?B?VGtQaTVMcjhTcy9nSUVqY05WNC9uRG5hNHVaeTNMUnBwY05GMys3UWJwb0xj?=
 =?utf-8?B?NEtqcG9jSzR1UVBkMzJCbUZ5M0M5VW1jbUZ1Q3FtcitmSHpBbXRKRDhjVkZr?=
 =?utf-8?B?bTlLZEZIRFd6cWVxZE1PZXVHQ3JOZEI2TjEyZEE4cGZRcit1QzVieHFSOG04?=
 =?utf-8?B?ZjhHdExCSldua3kwd1dtTHJ1Tm5OUGxDVkpQaThKak1IcVdTUFJhaHVEMHJw?=
 =?utf-8?B?eEg1Vy9hY2x1UVVYZXYwdHlTMG9GSjUxMEQ4TW01MHZvUmsySUZTMlBEVFQr?=
 =?utf-8?B?cXVTSVoreWVCbHRZQ0tua2RobWN0MU9DR2hubWQwbHFPQUlxUzQxSXdvOWR5?=
 =?utf-8?B?ZnNrQktnOHZad3IrOFE5OEpVVGVLK3V5WDlOeDdIUzQ0dDAwMm44dWt6SmI3?=
 =?utf-8?B?YVkyUEZONXdvR01DWlJXN0svTEhIMzR1dHFCVmQxQURQYm9CNUp5NklpaUR1?=
 =?utf-8?B?UUovL3p3dWVHaEZLTVF6eGRpVzMzL3NNdmNMT1I5clBkK09hanEzVVFvTHdU?=
 =?utf-8?B?dFdlYjBSNElqdzk2cGZ0Q0NtZTBxOXhiRU1wN3F2dXFhbjk0VEFXNmQ3TDJX?=
 =?utf-8?B?Q0tPV0RTR1o5aFIyRHFSUGFOdFJtT1VSMFhIdEFZL2JJYUFSNU9ScERWbHc1?=
 =?utf-8?B?SmFxVlordlRWejFEV0ZUbEFySWVJQ2NpTkhYUE5TS3dicmJod1hOVmdjMnlM?=
 =?utf-8?B?VllaOTE0WUpGWWhBNXd6enVOOHRsNXd4a0ZFQjdPWExJWEUvYXA3STE3UFo3?=
 =?utf-8?B?RFAxZlFKZzhsT2ZYRmpoZDNaUFd0MUY4MGpQRDR1QXViRmZVcW5mOElFZzl5?=
 =?utf-8?B?aURoeGlONzB6QXNFMUp3c1loSXJHemJSK0NHQWNIOUw5cFJzZ0UzMjdYNXdt?=
 =?utf-8?B?blBJZWdqSU9uR3Z1UzJxa0YwYUdsYWlSNTNIbGdtMDJHRk85bEN2VmpySDI3?=
 =?utf-8?B?YjZxN2t6Wk9IWGw0UUdpTDNZWjN0dlQ2YTk0SEZ6NktFWUdKV3dHQUJ2K2N2?=
 =?utf-8?B?NzI0bk4vMVJsenRVSjJqTzNGVE9RMjhlR3dsSXFGaWMwWHFoOGFYVmRuZE14?=
 =?utf-8?B?U2ZteW5VZXNNYTFTMG02cFRKNkYyYXk1RE1HeWdVbjVVQUNIcUZTSEVRcjM0?=
 =?utf-8?B?UE9pbEhMeGZGaGdndHJZTCt0bjc4NGE3RXZyRk5ENmJUVjE1SS96ZmtwcnR2?=
 =?utf-8?B?RVdsM3VKZTVJNTdmYjBRcVBsdzlOaEhRcmNPcTYwNmV3anZxWDVRa2VCOXhx?=
 =?utf-8?B?ZFdzc0ZQWXZLZ1hrSjNEQjRoMHNwSytDZUdPSys0MU5QVnZPdVhkank0OWhl?=
 =?utf-8?B?OGVicW9GUXdrRkswbjdIelEyelJnQklBM3MzczNtVnIraHA1VktOa0JhU3pl?=
 =?utf-8?B?Tm4wbENKUno4bmQ5RDNpWDMzdERibVc2a0tNUm5HYUFjTC9vUXEzNU9SVDZr?=
 =?utf-8?B?VUFvcFVyU2IwNVRXNUlzYmFEcHk0aHN0ODREU2cyVytSRVRSWFBpdFVGMmQ0?=
 =?utf-8?B?QXVjL3l0NkRRVHNaNlVTS3BsOVBscHlRV0RhaytOTFB5QWtvMVJyL1BTdTk4?=
 =?utf-8?B?dEdGOXRIZnYydkI4bHJKUEgvNW9ZZy9vd2xWYlZSRGJRdndtVUxzb2NlOFJk?=
 =?utf-8?B?UE5xOGJxcDArbkhUQm05RWFRbmVCVE5LMVVuWVhrN25XZjdHMTRnaGFhbUtI?=
 =?utf-8?B?czBmUVM3azlWSVJMcjVhR1plVDlkNE9VSk92U244Sm4zaFJ4d0tHd2Rzb0Rz?=
 =?utf-8?B?UTFvczlNOHdHK2hCVzB5RnQvYXhLMzkwMWVtTEJrMHNPVTZFb3hOcEJ3TEJG?=
 =?utf-8?B?bTc3QWdxcnVTYm1ONGZDeUJNVmhqTUJOWTdVTmowRHNMWDZsTFN5aVNiaTM2?=
 =?utf-8?B?alhWemhRZldGM3FaSDZsQW5hWTZPbG9qK05GUzF1UzliYjliRWYvbjJKVGIy?=
 =?utf-8?Q?VzepKT93s7GcCUBwGI?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 70e87f56-1495-4460-d7d3-08df57ea9f02
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6559.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 00:55:31.4787
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VVZIeyrX3e3Cr5xdfp0Hk+VPgcYYIhb3lO9F8ajKg5aOK5qQ/598Y14ZqWN0HpMqooT5qFoQG6DnrpNwl4HWRg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB008041



On 12/12/2026 1:03 AM, Gururaj Naik wrote:
> Hi Basavaraj,
> 
> Here are the sysfs outputs on a normal boot (no iommu= kernel parameter):
> 
>   $ cat /sys/bus/pci/devices/0000:03:00.7/iommu_group/type
>   identity
> 
>   $ ls /sys/bus/pci/devices/0000:03:00.7/iommu_group/devices/
>   0000:00:08.0  0000:03:00.0  0000:03:00.2  0000:03:00.4  0000:03:00.6
>   0000:00:08.1  0000:03:00.1  0000:03:00.3  0000:03:00.5  0000:03:00.7
> 
> And here is the test with amd_iommu=force_isolation and stock
> DMA_BIT_MASK(64) (keeping only the Dell Inspiron 7405 dmi_sfh_table[]
> quirk):
> 
>   $ cat /proc/cmdline
>   root=PARTUUID=3a94ae24-85f6-4b9d-bb5d-5de7eb9a8faa zswap.enabled=0 rootflags=subvol=@ rw rootfstype=btrfs amd_iommu=force_isolation
> 
>   $ cat /sys/bus/pci/devices/0000:03:00.7/iommu_group/type
>   DMA-FQ
> 
>   $ ls /sys/bus/pci/devices/0000:03:00.7/iommu_group/devices/
>   0000:00:08.0  0000:03:00.0  0000:03:00.2  0000:03:00.4  0000:03:00.6
>   0000:00:08.1  0000:03:00.1  0000:03:00.3  0000:03:00.5  0000:03:00.7
> 
>   $ cat /sys/bus/pci/devices/0000:03:00.7/dma_mask_bits /sys/bus/pci/devices/0000:03:00.7/consistent_dma_mask_bits
>   64
>   64
> 
> With DMA-FQ active, dmam_alloc_coherent() allocated IOVAs below 4 GiB
> and all four sensors enabled cleanly and streamed via IIO with zero
> IO_PAGE_FAULTs and zero memory corruption / MCEs:
> 
>   amd_sfh: start_sensor_v2 sid=0 intr_disable=0 dma=0xfff93000 cmd=0xc8001001
>   amd_sfh: wait_response sid=0x0 expected=0x4 ret=0 resp=0x00000340 (status=0, resp=4, sid=0)
>   amd_sfh: start_sensor_v2 sid=1 intr_disable=0 dma=0xfff94000 cmd=0xc8011001
>   amd_sfh: wait_response sid=0x1 expected=0x4 ret=0 resp=0x00010340 (status=0, resp=4, sid=1)
>   amd_sfh: start_sensor_v2 sid=2 intr_disable=0 dma=0xfff95000 cmd=0xc8021001
>   amd_sfh: wait_response sid=0x2 expected=0x4 ret=0 resp=0x00020340 (status=0, resp=4, sid=2)
>   amd_sfh: start_sensor_v2 sid=15 intr_disable=0 dma=0xfff96000 cmd=0xc80f1001
>   amd_sfh: wait_response sid=0xf expected=0x4 ret=0 resp=0x000f0340 (status=0, resp=4, sid=15)
>   hid-sensor-hub 0020:1022:0001.0007: hidraw1: SENSOR HUB HID v0.00 Device [hid-amdsfh 1022:0001] on pcie_mp2_amd
>   hid-sensor-hub 0020:1022:0001.0008: hidraw2: SENSOR HUB HID v0.00 Device [hid-amdsfh 1022:0001] on pcie_mp2_amd
>   hid-sensor-hub 0020:1022:0001.0009: hidraw3: SENSOR HUB HID v0.00 Device [hid-amdsfh 1022:0001] on pcie_mp2_amd
> 
>   /sys/bus/iio/devices/iio:device0/name:accel_3d
>   /sys/bus/iio/devices/iio:device0/in_accel_x_raw:0
>   /sys/bus/iio/devices/iio:device0/in_accel_y_raw:-9
>   /sys/bus/iio/devices/iio:device0/in_accel_z_raw:-4
>   /sys/bus/iio/devices/iio:device1/name:gyro_3d
>   /sys/bus/iio/devices/iio:device2/name:magn_3d
>   /sys/bus/iio/devices/iio:device2/in_magn_x_raw:-81
>   /sys/bus/iio/devices/iio:device2/in_magn_y_raw:-15
>   /sys/bus/iio/devices/iio:device2/in_magn_z_raw:-82
> 
> So this pins it down: when group 4 defaults to identity alongside amdgpu
> (the default upstream boot without amd_iommu=force_isolation),
> DMA_BIT_MASK(64) passes untranslated physical addresses above 4 GiB
> (0x110ff9000) and corrupts RAM; when isolated in DMA-FQ, the IOMMU
> allocates <4 GiB IOVAs (0xfff93000..0xfff96000) and everything works.
> 
> Since normal users boot without amd_iommu=force_isolation, how would you
> prefer to address this for v2 -- keeping DMA_BIT_MASK(32) for
> pre-SFH1.1 MP2, or scoping the 32-bit mask another way?
Hi Gururaj,

Thanks for the detailed testing — the identity vs 
MA-FQ comparison confirms the root cause is the
passthrough domain handing MP2 physical >4 GiB addresses, not the MP2 generation.

I've posted a patch scoping the 32-bit mask to the identity/no-IOMMU case: 

https://lore.kernel.org/all/5609de9c-66a3-4c01-af8e-c24e6da18b43@amd.com/

Please drop the DMA-mask change and send just the Dell Inspiron 7405
intr_disable DMI quirk as a standalone patch.

Thanks for root-causing this.

Thanks,
--
Basavaraj


