Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796228006;
	b=U9rBBTRwDfy8Kh0bnVWwC1lmobPgrN35mtvAIqA25ylUjhBTAGAA3ZbI0IcCRUCgpY0r
	 3+0f4eYuerLomOrNIpm1Yz5mzjfgzYXl07WmKytuYTHjGKV20ObyuE9sQhjY2LAajjgnf
	 QeY2AKCcGZSenJJsdnuDxPhhLVzbFsjtUMcy9MDcFJM6wwjEIDmlP5chJKUpyL2acUuEv
	 9y7nKpPgqVjhEDd9XzUJEs2SDOEApDLBC4WSCyrb2jOCiqjLqUd13QEilxtCT8lxXxsOW
	 mrWL7jkmNn114hdkq56jXYoL352eZbhFI3gMaoVXMrUqBwaSNJxyHKgwkHHc8U+SFVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228006;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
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
	bh=CpZTYc+4KEJhatdnDr+aeXECdWAn8kqmn9eRnIN2lNM=;
	b=nFhFPeCXxlRWyRi+dB+//l64NVT8uMcVo9bjLUWO7vfZBU25q86kVujpipa1kLSsm0NL
	 dVcR5jUFK70zqwpvRiv31MVR2Pvpssb5ZKfJLGVyK2nit/A0ZHslGG+C0pvb7ptnfb8Qv
	 cc7Fj+V+lxpDJF17Rkzx8VJ+pcfgglGwymagVHztNhIkrIWkaa+2gwGY5xZj7ZhfprQ2r
	 kG9Fgzy1KcTaNVvIUQQmLtytiiJRCYXz41ZjcY+5SaQ9mGI8MKEHZ4cfvGLEwfp+PhSTb
	 XmaiiNjta84rPlDhbCmVjEhaWTlZ64Lh8gXSyjK2NwPRvlRyjchqpcTQJEABVZrWRbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hjTGlojV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.38
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013038.outbound.protection.outlook.com [40.93.201.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98E9B606A31A;
	Wed,  2 Dec 2026 16:13:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98E9B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hjTGlojV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Rm3B3z0Svd8xmFNrnuHNdhLTJmaGhLg97TZf5wQ7rwLP2pHYtGCn8nLetHQ/Iz7gH6LVkpmy1x5DsJXLW8wnyjCPhN0mroMJv3gJfSJsSOdvijI+amZuMD6666FL26uG7VohNu72yRH8uWsATOJxwADfV1xNatxA6SEVl+3Bg0B7rVnlVKBZ6xBCkqga9jF1hs10kRlJWNmF+NHyKHD1pros/lT6T673r4n/XeOt9w9iN5zXzmGiRtR56Egacb7m2kFPIou18Ok5opOynwG0CbE9K6ZvPbNK0jZzZ42MU3STEftSQm2iyIjstZIOn2w3GhJIwQ51bVO6kaIhr/Welw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CpZTYc+4KEJhatdnDr+aeXECdWAn8kqmn9eRnIN2lNM=;
 b=qvqMMLkJ0RmvaKmED6kXdJYueYgMVRjBnZMQ3ZPZo1WqCfrAoP3WXz70dtliW/Xkbm/QygYkW4y8kE4xMQHldLnVegPCdDSqKZ9VORLaCX5tku/J7Pxa50MdBVdNv6MfPenEXycvyqgaVQjVYDFcBKAa1/OgLYHonEaR6tjZFmmJoZEVUkUFAQWfio5c9FuqHbWIW2H/PJtaR7rqEcEscheL2zJcUYilk8/H+tinkHoe4jL+hfmatkvxCnjfjIhLEo+3MkufRBaNYB5N4573MeSlyrIT3QVdKTQhNY8jx/FQGIGFx7FXi0sdguCqngOEOHXlCcWLMgccySlFVQhr3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CpZTYc+4KEJhatdnDr+aeXECdWAn8kqmn9eRnIN2lNM=;
 b=hjTGlojVpGRcVx4C1kHMJ+W1hJJxpe9aLhP47GibbX2qdiv/8xkFfbEu4htAbFe4gMWmpaOTgaxPsiKMrI6bcVOgNrgr7s/SMSJIfuE1Mt0V4zycmoWYH15evRIC+XPoKAsV4cqKuBSKeqfGTzTQaqOv6On4TduOLjfHjN5jHjY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB9174.namprd12.prod.outlook.com (2603:10b6:510:2ed::9)
 by PH8PR12MB6940.namprd12.prod.outlook.com (2603:10b6:510:1bf::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 16:13:21 +0000
Received: from PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc]) by PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc%7]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 16:13:21 +0000
Message-ID: <f0e95ac5-a2e9-4f91-8b8f-7669dbfb489b@amd.com>
Date: Wed, 2 Dec 2026 10:13:18 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] HID: amd_sfh: accept op_idx acks with sensor_id 13 on ROG
 Flow X16 GV601R
Content-Language: en-US
To: Denis Benato <denis.benato@linux.dev>, linux-kernel@vger.kernel.org,
 Basavaraj Natikar <basavaraj.natikar@amd.com>
Cc: linux-input@vger.kernel.org, kernel@lists.opengamingcollective.org,
 Benjamin Tissoires <bentiss@kernel.org>, Jiri Kosina <jikos@kernel.org>,
 "Luke D . Jones" <luke@ljones.dev>, Mateusz Schyboll <dragonn@op.pl>,
 Denis Benato <benato.denis96@gmail.com>,
 Akshata MukundShetty <akshata.mukundshetty@amd.com>,
 ratcashdev <developer@ratcash.net>
References: <20261202125202.6797-1-denis.benato@linux.dev>
 <fae11661-69bc-4117-ad85-f1f3f849baaf@linux.dev>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <fae11661-69bc-4117-ad85-f1f3f849baaf@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PH7P220CA0056.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:32b::14) To PH7PR12MB9174.namprd12.prod.outlook.com
 (2603:10b6:510:2ed::9)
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB9174:EE_|PH8PR12MB6940:EE_
X-MS-Office365-Filtering-Correlation-Id: 568611fb-efee-4f0d-7ac9-08df508f2ecb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|4143699003|18002099003|22082099003|3023799007|10067099003|56012099006|261102123227099003|261028144727099003|261009223027099003|261021121427099003|261026140227099003|261026121527099003|261022105027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	7W3ak+81vOzXMYMOm8vgA996eTHtAmr9AisIVoCdjr6W1FW47qjNqk9peVwHzjwV6CghVgYhqJoSqWpEjKRO5W7uK+ZCJQ09sWk0IoP5FsS8HhxL0XvV7nYTwDK/u79jbm1k0xQ8YrAMb9otk36pKNfnRB4hroPjZEqF5ezeuroYkf5EkuqR0y7kv1z+rwAJDeaJjuSwTSl8uz3NJr0l9yZA/4MVq+OWBc5p3jvq7O5cmouxhYY+BHZEq5Cplon+SDnw9lc1XOF7/TU0cSOPrxEHirw1eqJDiLAiO/ClcMdY+nNzn1dLZH1RGn8JUXM4EckagIFXQG71GrLGaJCgLJU7UAq5PfAN2Q4KYHd+g8JXBRpmGKGGlZymZacdWRsDQKVDFIEH2vZu2AZBWXAUg1LhQqgruZciRz3Fl399LEIKqMC6DYMZTBoIM6XUtmKDfuV49Td6LFdd45RdYJoZnkoVYzgDaWw7BaNvP68hVbH3+Gj220lKU6g3XG421sA1u+9mAxEhuZ0kRm/L5BiVo1bnecDo1mznX4j/eLJUFXq6OFfZRbaaTB8y1yvKuyg2s9ygvKpQjGVQ7mXrt8SSk3YtGaVQLn5FJYOv5VvMFiraLlXiFtZg7Y3knyQ19VZesQlIf7u2/T5J3qps+tA2POFzj7kZuk04fgGnAd0dkVU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB9174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(4143699003)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261009223027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022105027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?S2wvVCt4WHZKMU0rblhQbUExL1RlUTg0NUZXZFdzTUZZZW5ORndzTnFOaExn?=
 =?utf-8?B?QTNSQ1AwemNBOTJQNUdkdnZTNFJOc3BCNitSNTVyT0R1UEZlZmp6U1hTZm9a?=
 =?utf-8?B?SnVxaGg2TXhUVC95NWpYSk5ndkR5ZVE5K3poNWNBRnlsbGZwdDB4NlYveDBp?=
 =?utf-8?B?N2VSSXBTWCs2OHdRMTVRaGx4RjBkZ0pIZW1BS0JDMytGb0xHS2pnMWtpZnlG?=
 =?utf-8?B?OUo0dmpsRVJtdGxOK2ZHS3c4SmZlODdhajhRODUyQVFoK1N2YTVIRmlvaUlH?=
 =?utf-8?B?bWxFRmw1OEhrTjBvR3ZJbVBFQmMvRUowYytxKzB2OWhRMDF0dlVMOGdmS1pk?=
 =?utf-8?B?bFRkdnA0WlhvUG54VnFadTFLK2o4dUJjeDdqYzNMT2NvQUc3amZtSU4wQ25i?=
 =?utf-8?B?MllCVnRuTHozZjhuS0hWVmk2WGcwKyt4dFlnejhxZGRBc2w2QW9BQzJwVVYw?=
 =?utf-8?B?NkhXaTdUbTJPTHpKaGxwRTB1UVdteThQNjlFRHY5S3hRREZxUy9DSTY4NE8z?=
 =?utf-8?B?MFNHcXlWNjJ1blA1MGdOS0RUK1pSbFZiaVFNT1gwSWw3cWlMeUlRaHZPcUFE?=
 =?utf-8?B?STdmTmRPcWswcHZ4bVBkL2ppck1SNFZzS2dHRW9TSXZRWWhWZTVVaXBnbVVD?=
 =?utf-8?B?TjhCazI5NmpjcTY1Y0VtdHczQlltaktTR0FwQUFOVEpTRzFTTk9jb3VaUmhl?=
 =?utf-8?B?U3FBa2pTbFRYMVhza2hEWGF2eUp6OVRNdm1iRVI5WWdrdWFlaGt3QTh4alY0?=
 =?utf-8?B?cTA4bk52aWttOVlMVTlRS0xNWlRzSnRTRCs2UEV0Q2pQcERuL2hyTGgrazJo?=
 =?utf-8?B?MGlKcld0a2U0N1BucU1rSlNjOHAwRmhZQ3pxc3lxWm1Md3lEeWJXeTBuY21v?=
 =?utf-8?B?Y2dZYmVTM0pYd2oySUJSaVFhclBlNkxNREJTYVl5WE5OL3gyOXBlZGNaL3cr?=
 =?utf-8?B?b2I2dnhhenFmT0xjVWRPSWlxc2pNaTk5UUYwSUJqdnlMRDg5WXJYMEEzbTBY?=
 =?utf-8?B?cVVKeUZpYjh1RzNqRytGYnZoOFg5c2NDaXNadEZXWlZnek5EdGVYRWlQLzdU?=
 =?utf-8?B?a1h6d0pMSXB4dDRSZXRyODJ3RXJEZzcwU21DeWdMUHNCWjAyeEsvbWlEVmll?=
 =?utf-8?B?K1cyV0MxQm5oU2JMRWZOT3hJenFUb3dPMVBQdnIyczh5Z3ZNSDh6dnMvZWQv?=
 =?utf-8?B?S3NrT0YybUtzeTVHUmxrN0VLNThnd1BCYmIxZVYzU1R5YVVLeDZVQ3paTThw?=
 =?utf-8?B?UzEzNzJieSs2YUNJWmFGQmdHb1poTkQ3Q29kNUI1U28rRm9jZERKMG5FYVhB?=
 =?utf-8?B?Qks1c1hsNUlqUTJYVzQ0Ykw1NHQyK0RZM1JjTGRWdlJKdk5tc2JRd2hWcXRj?=
 =?utf-8?B?VjBPczdNUzZheThabEVMckJRRHFxYmZWc3F4SzAzTG1EQnVSWUs4TmlqckFl?=
 =?utf-8?B?dFhCc3BNSWd0d09Qb3VOdGVWSncrMTVOazNya3hLSDRwc25VZ3VvNFppNXRD?=
 =?utf-8?B?RWo1aVlhQ3hyUXdGVU9aQUkxNVRaV0NmUStWaGQrR0dDK1Mxc0ZoOUViQTBx?=
 =?utf-8?B?SWVOaXQ4NlBIOFE5QzNiekFCZWk5a0VsUHFtZzhPOFRrWHJxRWFpTjEyN0N4?=
 =?utf-8?B?a1Q4enFXNzJXYUVZQklJL290VGNLeVoxWXludDFnM3IyR3B1c2dGOVV4THg1?=
 =?utf-8?B?ditDKzRSY2JaU1VMTUhoWS9hUEk2Z25oTzlBa2ZrbzdNUGlHQjQ3cGtXT0hF?=
 =?utf-8?B?RkVlRi9KY2dpOWhKNEdtdlIyWXBJUE0raTVQaDdQVEU5Zy90a2dlc3pKelZC?=
 =?utf-8?B?UXZzVmVVVWNkd0JWTS9CbGhsQ0lkZE5iTUxkQlZicHBRMlJKN3E3WnViaFZJ?=
 =?utf-8?B?YUxGWEp2VmtjVWc2dEVEM2dQZURRWHpZb0ZaWnJRRmg4dUhtTmV3VDZqeFpS?=
 =?utf-8?B?RlhiRGRseFZwOXNlazZJVktxUFdDb2RCNFBvc01oV0VRUW9KZjJQZURBWTBm?=
 =?utf-8?B?cmZOWUc3eDM4eGVvSWJIZFBBTHoyTjRiZE5nczJnUHg4c0taWm5sVFpHU0tp?=
 =?utf-8?B?aEdpdGQyS00rb0NyV2x4OWZtZ3I5Ulpad3p3WGdnaEpySjJ5UkZUOWJwZGJG?=
 =?utf-8?B?UkZmMDhxTjFLWTNibTJQcGFQempRTk52b1F0dUNjWkNWTEEyTnJoalpMUFpX?=
 =?utf-8?B?MnFWRzZsZ24zWldRemZDUUtpcHUxNlkvWjNWMXoyUjNSKzhnRStTZEIrYWdY?=
 =?utf-8?B?MTlrWGFtUG1PVHlnKzFUS0tlZk1OL2FWUmUvQnN4T1BsRGZMeG1XUWZHRERW?=
 =?utf-8?B?aUo3U3JkMGVZNG1ZT2RLQ2JHWjdZaGl4ODE1cjN3MFU5SDhLQzhxQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 568611fb-efee-4f0d-7ac9-08df508f2ecb
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB9174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 16:13:20.8593
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PFDMPDLxZNjPhrFXPdH/c3nMEUQ58UF1sXmKhZiWgbpdthGeTK2QINSAeFcUWotYz+AuCRqaVHAoGc2WugEyiA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6940



On 12/2/26 06:53, Denis Benato wrote:
> 
> On 12/2/26 13:52, Denis Benato wrote:
>> From: ratcashdev <developer@ratcash.net>
>>
>> The MP2 v2 firmware of the ASUS ROG Flow X16 2022 (GV601R) acks
>> ENABLE/DISABLE of the operating-mode sensor (op_idx, 15) with
>> sensor_id 13 in P2C_MSG0:
>>
>>    start: P2C_MSG0=0x000d0248 status=0 response=4 sub_cmd=2 sensor_id=13
>>    stop:  P2C_MSG0=0x000d0258 status=0 response=5 sub_cmd=2 sensor_id=13
>>
>> amd_sfh_wait_response_v2() requires sensor_id == sid, so sensor setup
>> at probe stalls for the 10 s ack timeout and op_idx stays
>> SENSOR_DISABLED. The "tabletmode" auxiliary device is then not created
>> and no SW_TABLET_MODE switch is reported.
>>
>> Add a DMI quirk with the sensor_id this firmware uses in op_idx acks
>> and match op_idx acks against it.

I tend to think this is a generic problem in the driver with handling of 
these sensor IDs; this shouldn't be a quirk.

Let's let Basavaraj comment though to confirm.

>>
>> Trees without the tabletmode auxiliary device (6.17, 6.18) only have
>> the stall; there the patch needs its context adjusted, as struct
>> amd_mp2_dev has no tm_auxdev and mp2_select_ops() does not set
>> mp2_ver.
>>

I don't understand why this is in the commit message.  It should be 
below the cutlist, or in the cover letter.
>> Fixes: 3a807f3ff9ea ("HID: amd_sfh: Enable operating mode")
>> Signed-off-by: Denis Benato <denis.benato@linux.dev>
>> Signed-off-by: ratcashdev <developer@ratcash.net>
>> ---
>> Notes:
> 
> Hi all,
> 
> I am sending this patch on behalf of the user that has created and
> tested it.
> 
> Best regards,
> Denis Benato

I think you got the order of S-o-b wrong, it's a chain of custody.  It 
should have been

Signed-off-by: ratcashdev <developer@ratcash.net>
Signed-off-by: Denis Benato <denis.benato@linux.dev>
> 
>> Tested on a GV601RM (BIOS GV601RM.500.U4, 10/28/2022) with
>> next-20261201 and v7.3.4, each plus this patch: the 10 s stall in SFH
>> probe is gone, amd_sfh.tabletmode is created and SW_TABLET_MODE toggles
>> correctly when the screen is folded back (libinput disables the
>> keyboard/touchpad, the desktop shows the on-screen keyboard). The
>> switch keeps working across suspend/resume on both kernels. Not tested
>> on GV601RE/GV601RW; they are matched on the assumption that they share
>> the firmware.
>>
>> The stall fix was not tested on 6.17/6.18 (no adjusted backport built).
>>
>> Questions for Basavaraj:
>> - Is 13 the firmware's own id for the operating-mode sensor on this
>>    MP2 generation? This machine's sensor mask (P2C_MSG3 >> 4 = 0x2a409)
>>    also sets bit 13, which the driver does not decode. If 13 is the
>>    native id, a mapping in the driver may be preferable to a DMI quirk.
>> - Is there a firmware update that fixes the ack instead?
>>
>> On the same machine asus-nb-wmi logs "This device has
>> tablet-mode-switch quirk but got ENODEV checking it. This is a bug."
>> (Cc Denis); with this patch SW_TABLET_MODE comes from amd_sfh_tabletmode
>> instead.
>>
>> Tool use: the root-cause analysis (a debug build logging P2C_MSG0 after
>> the op_idx commands), the patch and this changelog were drafted with an
>> AI coding assistant (Claude Code). I reviewed the code, ran the debug
>> build and tested the patch on the hardware above.

Please ask the agent to follow correct style while writing commit messages.

>>
>>   drivers/hid/amd-sfh-hid/amd_sfh_common.h |  2 ++
>>   drivers/hid/amd-sfh-hid/amd_sfh_pcie.c   | 20 ++++++++++++++++++++
>>   2 files changed, 22 insertions(+)
>>
>> diff --git a/drivers/hid/amd-sfh-hid/amd_sfh_common.h b/drivers/hid/amd-sfh-hid/amd_sfh_common.h
>> index 4481a5035..eebe46149 100644
>> --- a/drivers/hid/amd-sfh-hid/amd_sfh_common.h
>> +++ b/drivers/hid/amd-sfh-hid/amd_sfh_common.h
>> @@ -77,6 +77,8 @@ struct amd_mp2_dev {
>>   	u8 init_done;
>>   	u8 rver;
>>   	u8 mp2_ver;
>> +	/* sensor_id the firmware puts in op_idx acks, 0 = op_idx */
>> +	u8 op_ack_sid;
>>   	struct auxiliary_device *tm_auxdev;
>>   };
>>   
>> diff --git a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
>> index a0a7cfaa2..84191bb7e 100644
>> --- a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
>> +++ b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
>> @@ -48,6 +48,9 @@ static int amd_sfh_wait_response_v2(struct amd_mp2_dev *mp2, u8 sid, u32 sensor_
>>   {
>>   	union cmd_response cmd_resp;
>>   
>> +	if (sid == op_idx && mp2->op_ack_sid)
>> +		sid = mp2->op_ack_sid;
>> +
>>   	/* Get response with status within a max of 10 seconds timeout */
>>   	if (!readl_poll_timeout(mp2->mmio + AMD_P2C_MSG(0), cmd_resp.resp,
>>   				(cmd_resp.response_v2.response == sensor_sts &&
>> @@ -278,8 +281,22 @@ static struct amd_mp2_ops amd_sfh_ops = {
>>   	.remove = amd_mp2_pci_remove,
>>   };
>>   
>> +/* firmware that acks op_idx commands with a different sensor_id */
>> +static const struct dmi_system_id dmi_op_ack_sid_quirks[] = {
>> +	{
>> +		/* ROG Flow X16 2022: GV601RM, GV601RE, GV601RW */
>> +		.matches = {
>> +			DMI_MATCH(DMI_SYS_VENDOR, "ASUSTeK COMPUTER INC."),
>> +			DMI_MATCH(DMI_BOARD_NAME, "GV601R"),
>> +		},
>> +		.driver_data = (void *)13,
>> +	},
>> +	{ }
>> +};
>> +
>>   static void mp2_select_ops(struct amd_mp2_dev *privdata)
>>   {
>> +	const struct dmi_system_id *dmi_id;
>>   	u8 acs;
>>   
>>   	privdata->mp2_acs = readl(privdata->mmio + AMD_P2C_MSG3);
>> @@ -289,6 +306,9 @@ static void mp2_select_ops(struct amd_mp2_dev *privdata)
>>   	case V2_STATUS:
>>   		privdata->mp2_ops = &amd_sfh_ops_v2;
>>   		privdata->mp2_ver = MP2_VER_V2;
>> +		dmi_id = dmi_first_match(dmi_op_ack_sid_quirks);
>> +		if (dmi_id)
>> +			privdata->op_ack_sid = (uintptr_t)dmi_id->driver_data;
>>   		break;
>>   	default:
>>   		privdata->mp2_ops = &amd_sfh_ops;
>>
>> base-commit: 47d0d5ce3cfca63a04eabcbeef7086d06240ff97

