Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797013342;
	b=kgUDkrCtHZnp548YsjGF9F6gao/KHfc26IdgbkTwggzpzviIgjtBCJWKEXfVSPCp7KXx
	 wmZPEvnvS1IIXBBX9LAd/FSqCte23F+4S3RZsQ7QzTMkJkXecCBLt2r+rLCjPAqncADyx
	 OFT3Kk0Ju6cyiCj160YkT9KRivJkkG0/RtAHMCKtxuxdqvK+xNPf2xMgxnRt7gU0/AR4V
	 mTYzSV6QismcPt5tidL4c2FU4kDmshIV3r0sTHokKKCOFNaZfQ9KeCMwY+Ny5NRsOB92w
	 i/0RTmtITnNEBUNlq9pJmFfesIC3sF+JAkjhWWOtKdVXI20XUsyp8Eiv6BQEH5SkyKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013342;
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
	bh=lskfdkGAQvyYsXCFqGbOcnVROtx3zxuFwYTlBd/eYh4=;
	b=I+StbiuxlpbSrDE+ebeCcZldHV72W+++/zsTeVNRHk+fHd77Bymyb9tSzI01AWnrxX8x
	 UjBj8FUE0rYEiQsTUnhKry8uo0rFdw+fsJCIwrpBUgZa3MNL0r215rdXeo4L3BE3zxu28
	 sknnUsAV+dqmKnD1/MFXdWQT3N5tEEPWknCm5NjOW2z8clQ+lUCSfA/JcdB5ep3DlVhwi
	 wEvTZWLSPNruHnz/PMkGR1ToEaCRejN8d3MTIFBSLK2qxljdEYHVRFArHck9wFv5xCzGn
	 ycQTTU/o65EdZfN1mIii6JzUTOc8T8JAn0oQAG7SxdolWLz3XVVzxLqQiqF3EWp1E4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LEFCX7bu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.49
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013049.outbound.protection.outlook.com [40.93.196.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99280606A336
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 18:22:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99280606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LEFCX7bu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wlv8KBxwRl4OU0VSh42cuoB+wBKyfhr0pOFbRx2FsfU1ME0fo3UrrYgjFhaw3765RlRALUV540/uHEjlpQ2nS/Juby0/Ddt92ujpnHFRO5nDy4Axo0Zyw4agjbA9kW9D3g1kxk+rHj75uEWQH7vcYY2KlXoa8ANhaylDXpoIHeAIQnq9wV1kvi754epOnF3VFdZJa+cMtd6SsWakHvhoPAEK4bj1pi7miDM7VFSq7iMxPgUAQTOMJcMKrpXMWvqcjwbA7pDnU7JDGCaE9TLBnjOGkS06/D/f6ASUls4TpWUZpk7G9bKJxXCUzgB1/WTxgfJAasvhF7Id013pdhp/yg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lskfdkGAQvyYsXCFqGbOcnVROtx3zxuFwYTlBd/eYh4=;
 b=PJlSMhhE57+gS69yuQR8DfJNEilVB7+TCPVMY09it5SRKWhElOVQg0XPIecskkcIT47q/TmDennF1SO9i6qaKFCpINotGOE4vZgdutthuvzP4Y9Oj/mI7QsW0QaCpSYm0LGz6GvoPrmXN7CPVPSZA2M5pdCnJ5JNVa5NS+zrFUeqwNL2jf9s8xoNH3j7QR0SRvCE65SbwieYKpXpQkLmzbjnX4IonUmHYYA+u0uSgRBkHtgjiJRJRujlbkflWqVVrQGMTUTiVEjQy0XG1pFMFVw/vRT8JcqlJTYvbMut+9QYEQcNsdz4WloMMiOlDLNkWs652mocMxLvJByEGyFZrQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lskfdkGAQvyYsXCFqGbOcnVROtx3zxuFwYTlBd/eYh4=;
 b=LEFCX7buMksedaTV1j3UvKpeCHHOgNT6saDMYrNTwsUE3knqzVGAwIoBBMwSJij1++mlJ/YII9Qa7LoHtEmeQ/az0dU/qdVKJd9vTC+QLQGCX7QbCfe9z185yaSomqmshrBknPXhh5GINz+ps3iF1KvcbO/ypYST0j0ZgpaI1do=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS0PR12MB6559.namprd12.prod.outlook.com (2603:10b6:8:d1::6) by
 CY5PR12MB6646.namprd12.prod.outlook.com (2603:10b6:930:41::14) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Fri, 11 Dec 2026 18:22:14 +0000
Received: from DS0PR12MB6559.namprd12.prod.outlook.com
 ([fe80::3f99:f532:cf6b:ea46]) by DS0PR12MB6559.namprd12.prod.outlook.com
 ([fe80::3f99:f532:cf6b:ea46%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 18:22:12 +0000
Message-ID: <93e7ad34-30f2-4ddb-9fa5-d9150acaf29b@amd.com>
Date: Fri, 11 Dec 2026 23:52:07 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/4] HID: amd_sfh: Fix 32-bit DMA mask truncation on
 Renoir MP2
To: Gururaj Naik <gururajnaik166@gmail.com>
Cc: Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
 Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 benjamin.tissoires@redhat.com, Sandeep Singh <Sandeep.singh@amd.com>,
 linux-input@vger.kernel.org
References: <46f37649-067f-4cb9-abed-8b408f5b5fc3@amd.com>
 <20261211173439.311097-1-gururajnaik166@gmail.com>
Content-Language: en-US
From: Basavaraj Natikar <bnatikar@amd.com>
In-Reply-To: <20261211173439.311097-1-gururajnaik166@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA1PR01CA0183.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:d::6) To DS0PR12MB6559.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS0PR12MB6559:EE_|CY5PR12MB6646:EE_
X-MS-Office365-Filtering-Correlation-Id: 144c4e77-d751-4d05-4097-08df57b3ad4a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|4143699003|11063799006|261009223027099003|261021123027099003|22082099003|18002099003|56012099006|261022105027099003|261026140227099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	1yrRQGpikr7PTrSk4YgeHoODSf+1ossgg+J6v2hyyuVWbM050vy7ptg/HhtH3CqWjND8nASfoOKiKOcFTDkmM8Z9butHv7PgtKXWap6hwlaWvrmDdsQIJAGK721CE6P4E17D/S/A0/a4db/2CyjxsIf5Px+AxjvD4UaXm9CLINQJkLsf8O5FkUu0TIuPi+JqUZ4azIlu8dZmV/uGY8kkw0mzF4oDjSSjk10+JTTKT4q5EsjNiwfv2Erd5rT1J1kFvf9jwHgXWq72iKVIfeVeJWxkhgGpLomcJT9qst9o/brwhOUVJOW4VDeIBLgyrxexpNXVn2Bf0Hg5BbKkfLsakpjzZ5YQone+FPqgaP2a+9f6+6LR7x/zaOKX2AaKyCOjsfI5iqrM3swHJElZI+ya7YYQGBAZnd1ax50bRpGKnDmkZWexxdEVjmcYU3Cs8r733Rz/tdR60fv7xh66yGe0PfB2k9MnwEb6O93DuF1PCcGawDe2uzNvM2HX4RYfyzlhBA9xwyr0eI+jtlml8vAbT3RNelE0SEgRkBqsYO8RvWN6p3woeaxFyBzrDtVO7kal2W3SvF/zshsRaeK4spdQKH3YPIb4aSkKSmoVBllqm6UMiQflad0wo4BoLG03NmUzCgkRryazUhlii+4vbSliUrxSYTqoyVh4/vAWjNj30S0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR12MB6559.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(4143699003)(11063799006)(261009223027099003)(261021123027099003)(22082099003)(18002099003)(56012099006)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dDJvaFZBbnJLdFFFVUFKMUR6bjJ0TDJZSlkwMDREd2J1ZjdUMlFlaVFBK0kz?=
 =?utf-8?B?UDEyYVNBRklNZTVWWVYzd202ZThXN254VlUrSXJ0aERQS3ErTjZDQW03SDI3?=
 =?utf-8?B?TC9XdHZ0MUIzT1hpWFB5MCtseEgvODZTMERadHYxM2NVemtpRmNlZS9vdE81?=
 =?utf-8?B?eHRuc0JPMTVJbnNqZ3h4UWtWM1JvRVluQWY0L3RiNVZpbnRRR3ZoNDEzZ1Bv?=
 =?utf-8?B?TjlNSUlCdkwwT1BNNGszN3ZVa3oraDRncmpTdVo5L2w0S1NPQUZEdlhCcWVa?=
 =?utf-8?B?ZXg1cmxLU08wQkJ0MFdpdTY0b0RnOHNaMjJzRUZhRnpCTmRoSEFTSmN2SDJT?=
 =?utf-8?B?cEJwL1ZXNkF2a2JXcnl2WC8ydGphaldLQ25rV3ZqaUNyUjNQVXpkTzZjS2xy?=
 =?utf-8?B?MG1CMHBtWnA2RGswMWF5NHBydEMvTEgzazc0R2VoSU5sVEttNmlxbDdqZnRa?=
 =?utf-8?B?SEpnNURROTVPYUJ4bitkMThXZVRsNkRpWFB5SlZTSnVxREk0ekhnaHNkbWxs?=
 =?utf-8?B?V0tGKzJidnovOTJzLzdTL095ajNueEJmcmZhampqOGZpYlhUSXUrZkd0WFhB?=
 =?utf-8?B?OFVva3JONzlha3c1RUVreDBhOUp1b0lvUm1ETWVrNThWY2RLVXh1dWlGTlR1?=
 =?utf-8?B?bGN0WnZuZ3NwNkhDTnp2VFVDUWVDeDdmK29CRkxLMlpnVFljQUUwbVRVaUFo?=
 =?utf-8?B?a2l6eUl1cjRaZmZia29vNkk4Q1Q2b00veFU0bkpGeWMxWm82amFvRlcyQ0Mv?=
 =?utf-8?B?Y094VWxCSnJwWm9QYTFvTU5GQ3BWRzU0djM3V0FmSDRPUkI5N2VmTnlwRGRY?=
 =?utf-8?B?ODNQU2I5aE8xWVZzQURETkNFRlBLZi9CRC9Hems2Y0FpYUFtZVdUN1hib2RF?=
 =?utf-8?B?T083cWw3NktYa21aelRDRldlL2c3OWwxS3p6V3RwbkpFclhOMGJ1cEtRWFRO?=
 =?utf-8?B?M3ltaHRtbGhkTGFubGZheUZpelpXMDJtYjVCaUo1WHBZYTlVSTRxbXZZTU9V?=
 =?utf-8?B?R041dWRJdkNNZU94enVveGI4MU16VWJrRnlPbW1uZitHaVpSSUxXU3E1K2gr?=
 =?utf-8?B?eE0vNkRuMkg3cndLR1N2aUZBZDJUWCtMcm4zdm9taTBocEN6aDBDTXA5S3pn?=
 =?utf-8?B?M1MrZGZOMWxRaHVzaVA3TXpKODMwVC8zUTlnVXFWeVFmdEUyNzJMNzhrdm93?=
 =?utf-8?B?UTRSR0FDTjVKYm1wR2hNc3IxaWUxZ3dqUlY2bndrTUpGazlwb1FOa3VVeVF4?=
 =?utf-8?B?elNwS2I2cDUranJVM05XUmsyWGdwclpDUTBKd24ycGNiOUxWdWRiSG9ENGd0?=
 =?utf-8?B?SllQLzdnYU9tay9PWVJpdVJ0QXZ2dDJBM3J3UnVyYkdaWkVKT3o3MjhoTnRB?=
 =?utf-8?B?eHlCYzdqM0p4aXhqV3BDRFFBOFJVc1NlNEtJdUROQ1VuU3lBRldGQ1UxMUNV?=
 =?utf-8?B?bXB1MUNsZ1ZNc095R0IrcGc3RDVQUzBRZVJhT3AxaDZtU09wVlRNQ3VTYWdG?=
 =?utf-8?B?SmpiYWVhekdMNGJrd2hBTjhLdDdIamo4cENmYmhKZlNDb0Judm9SbFEvSGxn?=
 =?utf-8?B?eXlydmpvZmxWejZNMXFXVkRaNkVmSnlPbWp0U0lXYWJmQVNsV0VVUXA4NXFx?=
 =?utf-8?B?dEQ1K3U1VERJcG52bFZLY0RSL3RzUkl2NUQrenRDTmdKQStvRDhQNWlqUTEw?=
 =?utf-8?B?RG4wcHNFRmliZXNhWVlSK2o1eGd5UlptUFNkSERKL2tHamh0dVJ6TE1XNjdm?=
 =?utf-8?B?MG14NGRlZ2F1Skk2VGhsNWRpcTFJYmY5Q3dVNEIyWFY3WGJ4Vnl2YTZzcmZB?=
 =?utf-8?B?WVE0Y3UrbFY0eGFNNUdsS3UxaXBxYkxYVVdEeFI4TjVENnlrTG1JaTVMM0hT?=
 =?utf-8?B?VTYxbUJZeTRYRmJKWTRXMVlrMG1nejB6RjdtTFdteFF1UVlaN1Q3N3JkR2Nx?=
 =?utf-8?B?MzNYcTFsNEJzNm9hYjA5SzlIVjZ0Tm9lZzdpV0hCeEU3ajI1c0s1bm9GOVJE?=
 =?utf-8?B?Ty9NRmZKQnZnWFdMSS9iaVdDS3B0N3k4WE42R1JkbXdibWhtTWRXWmZmd1Aw?=
 =?utf-8?B?TkJXOTNjZ0ZYMFVGdm5yWGtsK1d6OVo2M0lFTm1EcGJ6OThrLzFDQ1NIS1Bl?=
 =?utf-8?B?ZHF4U0FSUWU4WG1qM0dhb200TGcwc3VJbXNidTBsNGRuemdUUmVaY2tTRE9Y?=
 =?utf-8?B?QWNiRkQ1NVZlcHhHSEtmVGdWZHRGZkFhMTFSMEEvS3RHblBsQ0JaemY1a1Fv?=
 =?utf-8?B?R0ZuYlE5dGRqbEJPQW95OUgzeXJpRWp6VjZqeHQ2NTYzZmh3UnN6VnVtdm5R?=
 =?utf-8?Q?kbqdYrL3ILi91j/RGS?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 144c4e77-d751-4d05-4097-08df57b3ad4a
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6559.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 18:22:12.9288
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: t1CqBi+ObXIZLBL/ukXOOLkvbYVLfafIhePkOYK+YPBIrkBpbMA7YxUB/NAKyNZB3YSVd0d6D1PQNCCfDj4/Zg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6646


On 12/11/2026 11:04 PM, Gururaj Naik wrote:
> Hi Basavaraj,
>
> Thanks for taking a look. Note that this v1 series was superseded by a
> rebased v2 [1], where the report-routing patch was dropped (already in
> hid.git for-next via for-7.4/amd_sfh), intr_disable was converted into a
> Dell Inspiron 7405 2n1 entry in dmi_sfh_table[], and the 32-bit DMA mask
> was scoped strictly to pre-SFH1.1 hardware (mp2_ver < MP2_VER_1_1).
>
> To answer both of your questions:
>
> 1. Sensor behavior and dmesg logs on Dell Inspiron 7405 2n1
>     (Ryzen 7 4700U Renoir, PCI 1022:15e4, 16 GB RAM, BIOS 1.20.0)

Could you please provide:
   cat /sys/bus/pci/devices/0000:03:00.7/iommu_group/type
   ls  /sys/bus/pci/devices/0000:03:00.7/iommu_group/devices/

And one more test to pin down the root cause: with the stock
DMA_BIT_MASK(64) (no 32-bit change), boot with

   amd_iommu=force_isolation

and retest.

Thanks,
--
Basavaraj

