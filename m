Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.12.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796975672;
	b=nMMek7wO7RqTUjSY4Mz3saQ2a0CtevXwvPSPMddo9lX1aIk2ZQrJYyLTvr3DcI9fZaJZ
	 2CFcrVOzA9d4dip7AJSNxcPcEeKgD7KjvUfr8qL/+2sn/V6To0XfVBDagppAoNfkb44Rf
	 76dWJFUaMgHGWbk1itph4x92by54AwAmuQOhWwvhqdJ5490N6v83f9KWnj3gJQUSX5fTv
	 Dtdhoj8G3AEQrQghPkqTaR/XgU1fvADijcN6pvCvmekOr+qvMbZMFzWexb6EIi2NUKEWG
	 bLxVWeKQ++e4vhKf3lSoqF6A5Wo8GxfabgbB3/PQLglEer7Zx6aR5dTwJF31a6VnZAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975672;
	h=DMARC-Filter:Received:Received:Message-ID:Date:Subject:To:Cc:
	 References:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=p07VgQh7CcVLXFntQ1gTT6/o523/f04KNjvxhaRL3io=;
	b=nl1FmgGeXPYB5gKMgydtL4+0nlskHklltbG9hH2Xs6Rzwz/uMU5XIIH/1BMmOB69jHDc
	 BormVV9rCXLc5YoLo+wk/GtnnnYo7ISjM1WzN9117MfXUo/VaEIPUORMuuYy0uHdvazEf
	 ZXItWkfIn6Aak0YIU34t4K8YBNFewGorp3fxrlQ9tcPyM9ILNOUfgdDMCIR9pNv7rTugh
	 gCXMOYXqHd3J7qH8VsD+S7SmVB0VvfinszidedWubHreCNrlJpy1g06oYy906ssJ2/QZk
	 KFPUYOuY/gqWgvL1UqO487q4/PJMXoL+GM/JI62WKQwa2vmiNCGNHb/Gqrl+rtbpaog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=soragoto.io;
	spf=pass smtp.mailfrom=soragoto.io;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.12.36
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azolkn19011036.outbound.protection.outlook.com [52.103.12.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89056606A31A;
	Fri, 11 Dec 2026 07:54:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89056606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=soragoto.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=soragoto.io
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pqIVWHAyW1/JpcClBlile/VaGbhX8Xr4/fy2qCVRYcpPvnAaPPjgYhD2wJ3FwGDaRAUeo7XOFeailg4R9S6I7jFneVNvblsFWG92OOfSOLJ1mF05wJqhp5OzlOYrikuM469+0bHS7Y1SNMi7ROhy2RNrQIl+bi7/HryXoCLhfXXtfcAALrL1MgdthuK7+GbOG2S7l+xtvvOFybyOEvbJiGg+aTXmZcmtDlyMqb5TUeXBRDKFxF/ZIVdisI/HYbevTs4JkUoE9KYJlrj6UP+gZV6ODudaMwlIY9/IdZSJ19FE+fRyi8ZQXQ6Y4IF01ZyatA1JwmSPmmjUdASkeQ3KnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p07VgQh7CcVLXFntQ1gTT6/o523/f04KNjvxhaRL3io=;
 b=xikgO4AeX8HRUr+aOk3IWDoEvst+CfYj+fx21MJYX1nGu16WPIbse8NpYGJ6x5kcRX94GT379TrL2CXHDvyhKtoYdPYq75SbjIjU9qCrjAgHdGpV3Ro4tMtsN2fg4P4uVu4AnVwARySnp6Gl1+IGKz0IB2QsPh3z6FfNUYk3bT/StV9JdkxMOQjMvQAsTjpB+Sp0chTPH5qJYT1C4CyQSVMm0q0qQvWoygb1CGDDqrLcGqx4bqcuitXit7pDs/9iLTAmomSQWVBMCxOm3XQrmM1l36T0oEil+uLHSOfJpPx6a9EwQI04MqA+HR9PB2zuij7SrMzfbj7qNXt7EysnWQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
Received: from BN8PR14MB3441.namprd14.prod.outlook.com (2603:10b6:408:7c::23)
 by IA0PPFE9770B460.namprd14.prod.outlook.com (2603:10b6:20f:fc04::fa1) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 07:54:29 +0000
Received: from BN8PR14MB3441.namprd14.prod.outlook.com
 ([fe80::e134:b074:6c85:764d]) by BN8PR14MB3441.namprd14.prod.outlook.com
 ([fe80::e134:b074:6c85:764d%5]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 07:54:29 +0000
Message-ID:
 <BN8PR14MB34416B72B81F9597093D0F7ED2532@BN8PR14MB3441.namprd14.prod.outlook.com>
Date: Fri, 11 Dec 2026 15:54:21 +0800
Subject: Re: [PATCH RFC 1/2] Input: introduce MSC_UNICODE character events
To: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jiri Kosina <jikos@kernel.org>,
 Benjamin Tissoires <bentiss@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Dexuan Cui <decui@microsoft.com>,
 Harry Cutts <hcutts@chromium.org>, Peter Hutterer
 <peter.hutterer@who-t.net>, linux-input@vger.kernel.org,
 linux-doc@vger.kernel.org, zhanjun@uniontech.com, kernel@uniontech.com
References: <20261211-input-v1-0-f241b15db982@linux.dev>
 <20261211-input-v1-1-f241b15db982@linux.dev>
From: Qingyan Li <soragoto@soragoto.io>
Autocrypt: addr=soragoto@soragoto.io; keydata=
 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
In-Reply-To: <20261211-input-v1-1-f241b15db982@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TYCP301CA0025.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:400:381::12) To BN8PR14MB3441.namprd14.prod.outlook.com
 (2603:10b6:408:7c::23)
X-Microsoft-Original-Message-ID:
 <1c0df153-afde-4b0c-906c-134b7e858a54@soragoto.io>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN8PR14MB3441:EE_|IA0PPFE9770B460:EE_
X-MS-Office365-Filtering-Correlation-Id: b043ea35-28ed-40be-5157-08df575bfbca
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|8060799015|4140399003|20031999006|19110799012|39105399006|24021099003|25010399006|23021999003|6090799003|15080799012|5072599009|40105399003|41105399003|440099028|3412199025;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?QlNsRjVOeU01TU8rUkRSdnVQNkdsTDE0N3BNbWF6MExtUTVEWDNOOFJBa05G?=
 =?utf-8?B?Y3Q4S3ZVeStlNlZCeExyTEFSQ3Q2Tk01M3lhTVI3SUxkRmlUVnFkazVGTGZW?=
 =?utf-8?B?NlQ3L09HOWVmUm5rdmF5KzZ5eEUwNmJraEtYVlpUbzhDTDVYU2V1clFHR1pi?=
 =?utf-8?B?c1EydGMzMno2R3Jlc2w1ckF2bjluUUlzOFZFVHJ1MjE5RHR4MDVzSjhvMWly?=
 =?utf-8?B?V0xKYXQwZWFJd29TN0JxYWpWNklyMmI0TUV2S05xM0gvb1NmZjFscHNNMXhm?=
 =?utf-8?B?QWp0enNoM2I3QnkzWWJDYVpITis3VytxZExtQmJ4L2s2czRDWmdqenVLdnVj?=
 =?utf-8?B?aGNmOWlUaEZnUDNoYUkxT3BRTVdYcnhKVkFYenlxZ2xNQUtSbGFrdGRlTDdh?=
 =?utf-8?B?TGdwSlRrZlljbGZGU1JaaVdVcW1BM1ZVZm5iTGxLQk0wSlRKZ2owci9nRGdX?=
 =?utf-8?B?VFhKL0gvbTZKemszY2U3Q0FEY0xGWlp6UkZ1cm5SM2NWY0tPZmlHR2ZxUUJq?=
 =?utf-8?B?NW5QRmQwTG9GNXFGNlVZUld1RE5YSzNmNkd4WFZwejliMGxKajY4SG9kbzRk?=
 =?utf-8?B?YlZkMWppdHBWRE12czI0c1pzdzZGYWxwcC9DSkJXd1VPQWtwL2V6a1RZQmls?=
 =?utf-8?B?ck1tNVlyWFQzWXhDNFBkWFc5a3dHVU9XR0doRU0xeXZ0c1k3VlBpd3YyUXRW?=
 =?utf-8?B?ZEgzaWVkZ1dkU21zOGpNTnlEMDBXMy9EZlZPUElqU255NG5MYWRFSEZFc3FY?=
 =?utf-8?B?OW1maUJtSk95WWdlZ2RMcFpjNWsvKzhlQlR5VjFRRTFNU3cxclpFb1h0QU91?=
 =?utf-8?B?VTY5eVpiNEtnREtyQkNZVDdwTXEvMHZSR3ZpY2xGMWQva2NXbklTczVhVk1R?=
 =?utf-8?B?cDR3VFc1RS9mSmNJRXpyVkd3blM5MkZiM3RiNmUxcG02a2hZdWh3VFR4Ylc2?=
 =?utf-8?B?bkJkSlFFNTVhT0RrbDdhZzlISnE4VDZuSmZ4V2lmWEZ5a09yUUxrRDdkV1p0?=
 =?utf-8?B?M2xsdytzRVVFOXU2M3FJaFlVSm1DN1pYTFVHVjdhVWdqVk4xUk4wcG9UdElR?=
 =?utf-8?B?K0Z0UVQrcTkvK05aNzBhMkZjYW1PTk8vUkgrcVZhMnNYTUxLM2FaK2dLTURy?=
 =?utf-8?B?bDNkSWc2RndZWVpwMW5Ycjl1WkE0TXNnR1plU2RmSzNheS9SQWtxUHJvMTRs?=
 =?utf-8?B?RjlsUHZvVVR1bFByalJCTUlHa2xMMXVucmJhbTNQMTlmb0lPNGs1d2tiV0Fx?=
 =?utf-8?B?d2ZON3FFdWo1RjZwMXNmNms2UnQ5cEdDWXVMNlVOZjlOS29lbTdYZ0E2Mmtx?=
 =?utf-8?B?OXdmZkVFMlJ2TWFTMDZmeFdzdldKMTM1eGFPTnJNRG1NRmpiSEpHQ3BOdkVn?=
 =?utf-8?B?WHV1dnl3VEtsVXc9PQ==?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MjlMaml3cUFsaFBBQjhaMDBKdCs0NFB1UlJJakxLQTd3d3hybUJzZDVDd3F0?=
 =?utf-8?B?RXJtL2pYa1RjYzcvK0RDcVZVcFUveXJDcExGWG1paWc5d0dFVmZ5T0NVeFc2?=
 =?utf-8?B?d1ZmYTNSTnUvVm12dVM3YjhqTHJjYVprdHlxbWQ4V0VtU0t3TThJU0d6OTlW?=
 =?utf-8?B?QUg5VUM4VHFLZFhCbGJRYmRnUnhCRDlCZHFoZWNMS3hqcGVsempwSmd1dEwx?=
 =?utf-8?B?eHF1dEFHZURqZFJ0QXBzQi9DaGJKcUFPVWNjUTk5dzBNcWgwd2E3WllYSk9S?=
 =?utf-8?B?SEpZMDZwcUU2dWd4bTNKV0ZSS2JuaGh4cXZvbXFqRG9rV29XckFoVEhaNTFN?=
 =?utf-8?B?QnAxL09JZVRMTGhZRnVoVFQxRks1UlhvNS9JSG9kdnhId1lpdkgwT2lhRHYz?=
 =?utf-8?B?RVZzT2JtSkV0L2RZc0xwOEFYdHlBR1Vla2V6TVBGbGtxU0pVS3hQdWIwMEVo?=
 =?utf-8?B?dkQ3NzBnNXFhUDBrYjBFMmZ2MnhEQmJWZmJkQlRFaStYRkNoM3NDc2RZU3lH?=
 =?utf-8?B?Ri9GWUwrREVveGYyUE1BMVN0UnEwT3ZHWGNITkt1eHViTFZOU3pXLyt1eDFr?=
 =?utf-8?B?ZkdGRDgxV3VPM1huMXRYTk9DS0llVnJjczY5UVBhT1hYS2RoNjBzcUxuRkEr?=
 =?utf-8?B?aFRScWV4NXNpTEpqUDUvdEFuemJMYTBkWElGajFjNWpBZ05GVWV3Um5BWmZK?=
 =?utf-8?B?cVdTWTVLU3FDR3ZNbWd4QUVkQ3dsczJnUHRKUHFYdEd1Tno0UW9vYUJTWHJ4?=
 =?utf-8?B?SklRMEpKNWhsNlg5N1phcWFwbUMzUlRDQWY4ajhNeU9oYUwwOG1ZYUdLdkQ5?=
 =?utf-8?B?aTFvKzMvdElOc0VjMmdJVTR4UHVvQ0Z4bW9ZR2ozV20yeDVwb0pSdS9UVlRv?=
 =?utf-8?B?L2NqeVhtN2hyZ3Y0TFZKb2gwR3FHWGc1WllLcjc5SmNONTBHaUo3K0F6NFV5?=
 =?utf-8?B?RmllVndMU0NRbXgvMHZ2ZjhQVVdxbGFyQXpNTy8rT0RGU0s4d0JSb1dHZ0J1?=
 =?utf-8?B?Vjd2RnVBNFRZQnFnSHQrNm1aL3RjanJSaFRQMVhpcFBGc01QTlRXR2pxZDJL?=
 =?utf-8?B?akpzcy93TUxmdGxLbWJZVHRWOVdmczhLRFpNYnA0NkVvN2gySkMxVDU4aVkz?=
 =?utf-8?B?WXlQSDNCQ01MZTBFSHNOeUl1c00xVHpheU5JYThSTkhYcDBoVzVQd0tITTM5?=
 =?utf-8?B?WWdld2U0d293TWNDMUQ2V1pBYVVFZWxNZDhDSEVYeGdHS2RqeE9obStLbWx6?=
 =?utf-8?B?bEJLSCtpQm9HZE5ReHdZTnRPUlZOSzFzNSsxZjZFNTJvYUpRYzRWRzU5UEI3?=
 =?utf-8?B?MER4ZHFnWTlqd2tNTDdUQS9lN250UGFMWEZFdkRvWVd1V3VnTHduRGowcXc2?=
 =?utf-8?B?eTJsSWo4VkJQcDRMQlVMQTJrMGpxM0RlYnhhWXZSa2VweWt0VlNiQm42blRF?=
 =?utf-8?B?YXhObTViOWhiVzJXRFVyaW8rRFI1b25lVW03c2tDTnlZQjRUeW11dVkwc3Mr?=
 =?utf-8?B?MWZoNGp5cTB0Mk1SU0hQY2hxbUJxTU5SK1V5b3FWQ2dQTXI3SnNaSTBvN2d5?=
 =?utf-8?B?OUZ3eUVXSlNGNGRGMC9OZk1YL0xjNTMzcXNjQmdvc0JYNEVaeGFIbUExQ1hi?=
 =?utf-8?B?SFovWHcrV0JCSUthK0xqMHJyY0dLLzVjT25SRCtzYlJpaVJBUm1HbVFRaXJH?=
 =?utf-8?B?NUNhdGU4aDRJdDMwZzF6U1FRU2o4K2cyRjR5RjdOelB6TVBnaFI5R2pyaG9F?=
 =?utf-8?B?blJEeGxNekNORU5UZkNKc2s3ZkRNc3hseDVHb2ZNdzZkRW41SW5RNGZucElJ?=
 =?utf-8?B?UVAwK0pnQmIrMThxMFhXZFdueDVvN0dDdTEzdExaTWNyQ2FZRUtSSE9qaUFR?=
 =?utf-8?Q?Q+U3Y3gtyTXx/?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-13b70.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: b043ea35-28ed-40be-5157-08df575bfbca
X-MS-Exchange-CrossTenant-AuthSource: BN8PR14MB3441.namprd14.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 07:54:29.1370
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PPFE9770B460

> +  - Each event represents a separate submission, even if the same value
> +    is reported consecutively. There is no release or autorepeat state.
> +    Consumers interpret the value without applying a keyboard layout or
> +    modifier state. The events are delivered only to input handlers,
> +    not to the device's event callback.
I've been thinking a bit more about the event semantics.

Consider two hypothetical input devices:

1. A keyboard with over a million keys, each corresponding to a Unicode
character.

2. A stenotype machine producing resolved text, or a virtual machine
receiving text input from its host.

Could we reduce the second case to the first by representing each
character submission as a pair of press and release events?

This would preserve meaningful key states when the device provides
them, while still allowing stateless character input to be represented
using the same interface.

The reverse transformation, however, would lose information.

I wonder whether it would make sense to model Unicode input with
press/release semantics (conceptually like an extended key space,
without requiring the kernel to maintain a huge key state bitmap)
rather than as stateless character submissions.
