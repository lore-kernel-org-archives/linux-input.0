Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797171470;
	b=j+wdRj6H1E3MN8IJ9KsOQgWlkjOCGH14aoK1pFy6fpsdU6oSbJ6nbL/Xd9A8vZOi5cMU
	 X3DXssiFCy7Ay4feWacoLDiX2d43AuLQgyeqoS0MdzBgSzdHJChHKDDlUHr5aC+mFvpzF
	 SV0bp1KG6A3XOrgpsBeXn5bYgw+HtB+XTGgsmGkR5qSDpgJsDzDgwPgeCfx9UaT3l13ZK
	 yGVESLt62F5UHYasywjmDwPuKR6xnGfssWtZ5eFrhiyAgR9pBhI/jausWp33CYOC5vMVm
	 ejRe+Uw2mngrLlsIDCSadeAoZyoYw8/2BNbxkwG5cuYFcasRQrGJxEQVuHepVfV1qNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171470;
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
	bh=YnQbPQdspBG1oiJJD4/rPGk4xoYaIHbS+Z0/ASA94eI=;
	b=0O84HV00zWSohGXNd1u4poXQA+uzB7cyIp0/9xy6NnTS9Lb4CchhiHHXed6r8gGpxVdY
	 tUd0/2+5HY3NpWXnYJfLIdhL8y4chqp9LYEI/E3JNb3HggNj4X9LLWyzhGTgEoQwZp5R0
	 2jdFQVPUre+cnbgY6k9VC36VE/HsgIZf2Gs3SrUdnIuAxMiC6Owv08q44a5hU1jO0CCnn
	 BgGB4Pw+7aOhhqi84T9FKq8QLHecYxrndeob0rgWjMkIygITHEzo6KLePfpvQKzIyiwWu
	 ugxChKYBOMbbaIuf4zHjXUsVeShdzaxUEJuapdD3wcrGj5/dCBzIB47NKsR2KVSa3Sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cHjLCIEd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.1
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013001.outbound.protection.outlook.com [40.107.201.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C61A4606A327;
	Sun, 13 Dec 2026 14:17:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C61A4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cHjLCIEd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y23RPzCrhzxhUgwKKemBkzsYOJ2ZQMb8AA+Z9vLv14iCN6191C6bQKexNYs5cVa8KHLD0c/N/J0eY/wXk/vl8xMjPQt7IZp88vLWlErjeZ0qumhukcN9rEDujE7IkVTWrbeLNIqfv0Ew+S9e3h2ERe0vwEiOSkehrjRYIgmvxafwX5zfFyLKKrnTrg/8ppNEhtOKmPRLwedJXSqEk4L3a139q6Ll3GOstWGruO+G8u5RiT2noFTJL6DmMGIbWZD7C20BHXKWZ8LwjFRfpidUBnIFhmtFElm4qZG/MgLbjXtlIFxVT4RYsEsvksG/7Cg7J363Q0wKBc+wxMtjbDc6pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YnQbPQdspBG1oiJJD4/rPGk4xoYaIHbS+Z0/ASA94eI=;
 b=xnXo0Cgj9BW8bX22DTMB3mHID5x0QqQB5xOkySX5Hq1G/X8dVBMxwgKuahT362midkBXiVpnwBuRuMJGyZFiIEu78DusjgEioi47l3Xx+kFFLQYX3d+KEaBXfCQZXHgH4Q1658NuOqIp+w7lnJXjRHskuPHBjSm0MxEBigCD3MIkF8X1rdDCmrfXKPp2+0VviZ1eDf/8BkjwlOWJe/8wmMwt69xUmqmZtMmAUqDK4JmQb5psRe1aTMvz4CdrUBUd8xbcWElPACaDKZn1auzgukpsynrBduu7k9aC3cZO/zpzUgRi3aYW+ZKnephxFZTK9kJNm/p1AxCyP8fhbTQ+4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YnQbPQdspBG1oiJJD4/rPGk4xoYaIHbS+Z0/ASA94eI=;
 b=cHjLCIEdoKGPzJ+6nYEZBHX6ebmWtcQFyhMDF25pDDqKPPDoihabnYcPtmB0EldbcpOnfRnZAjbzHyN7ueKYC52RYEJd/7J0xEQpYaz33xmDqzavFg8Te1b3NocvQNG5d14TwqR79PN+zLkPvks1KFkg+ADiGHjtESmIhOGiNzc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6550.namprd12.prod.outlook.com (2603:10b6:930:42::6)
 by SJ0PR12MB8613.namprd12.prod.outlook.com (2603:10b6:a03:44d::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 14:17:46 +0000
Received: from CY5PR12MB6550.namprd12.prod.outlook.com
 ([fe80::b0a5:664e:bd0f:3f14]) by CY5PR12MB6550.namprd12.prod.outlook.com
 ([fe80::b0a5:664e:bd0f:3f14%6]) with mapi id 15.21.0688.015; Sun, 13 Dec 2026
 14:17:46 +0000
Message-ID: <22036319-653b-4052-90f2-24796fa9881c@amd.com>
Date: Sun, 13 Dec 2026 19:47:40 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/2] HID: amd_sfh: Add DMI quirk for Dell Inspiron 7405
 2-in-1
To: Gururaj Naik <gururajnaik166@gmail.com>, Jiri Kosina <jikos@kernel.org>,
 Benjamin Tissoires <bentiss@kernel.org>
Cc: Basavaraj Natikar <basavaraj.natikar@amd.com>,
 linux-input@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261212073109.16992-1-gururajnaik166@gmail.com>
 <20261212073109.16992-3-gururajnaik166@gmail.com>
Content-Language: en-US
From: Basavaraj Natikar <bnatikar@amd.com>
In-Reply-To: <20261212073109.16992-3-gururajnaik166@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0PR01CA0100.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:af::9) To DS0PR12MB6559.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 314d29fa-4b28-4b36-dcc4-08df5923dc42
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|11063799006|56012099006|4143699003|261009223027099003|3023799007|18002099003|22082099003|261102123227099003|261026140227099003|261028144727099003|261021121427099003|261026121527099003|261022115727099003|261022105027099003|261022075727099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	PGKdlU6UAoKnX4ZVRKeCaIq0oxsv9kyWZRJh59pwt/7fqpFiy9RyMKWCodTKsupoS1a9239k7NT0pcAtPI6c4RCV9sOXfZuHFjUucEeDL4U7DbvYWX/AfND3LZHcpD7Q31UK5mMRQtczgIkpOVttj/OQ7pzmeyCe30Krf+WWVvQieF9qYDax+YacdOr9NLiZznovLGPWSrISi6JN9m8gvvtH1FjwlznQSYmN7/qA+Xhvfqvok3GPD/f7dAOQnP4uB4q/PhTnbJJFx1gdMu4TslEODTCDBopgzVgJ7DuN75nNXD2nslbZX+K4pS4C1P4Om7QPDM47mzmflyNdI4B23N1zAlWqdZgMwvwFsvtTOLpLxBk9zK9Fxjdoo80GxmCaEQ0gRuc66nA87C4JVJ3ZTvwW2DJ0BRhGnTt6rxXgJzsHNGjwBCrMtgKYcBPNVWiPPTwS2K6vGBc4e/oGWdd8k+DPLa7xUYGg/bHhvRkDs7sVlUqVQ/F7mzIjJyoPKGJk7WNhAetJe9Lct7u6O1Zr/1JCrRMAdYJ6l33hDmsouxH2nDnxtLm6opUTuP/LKaP+Sa5WmYrlI7sZBr0fIc0mJFD3bIxkMWkzADisQRN1AtZ9+WvE+cghu151nYSWp8opBU66G9EX3Hb/GNOC9pbhDkvtMCG1Xk9E7rVrUsqkFzg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6550.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(56012099006)(4143699003)(261009223027099003)(3023799007)(18002099003)(22082099003)(261102123227099003)(261026140227099003)(261028144727099003)(261021121427099003)(261026121527099003)(261022115727099003)(261022105027099003)(261022075727099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?amorWjFnWGJnZDBjZmhIV0RtS2ZGdzVhcXlYQjc1SzhuSTEwcWN0VW9kUm1V?=
 =?utf-8?B?T0ZOSDRXamlSeGhzdHlMbjZtRy9PTXNkZmtjUHFTclBBdEhLYUZyS1Y5YktL?=
 =?utf-8?B?cUlNNzBFdFRud0I2N1QreFM5ZENhNGsrczBoTUJkVjVPaThSd3ZVd2E5SlF5?=
 =?utf-8?B?MmNNRTd3alpocVFHVS8xOGFHTHFudkV6clB4UXNmRC9xL1hqWGVJWmt2RGh5?=
 =?utf-8?B?V1hac0NaOG1TNXF3VGhyYWJJaXZJY0tJbWJBMnR6NHRIdFFRdjArMlVGK2VM?=
 =?utf-8?B?cVo5RHYrWjJocldFeVlOLzNPREhzZmhyY1BLcTc5MWVLS1ZaSGNibG9zc0h6?=
 =?utf-8?B?cWk1b2dSYXZ5cnBFQVYvWkNGV2Uyek9kSitvZzQ1akp2MVpFSzdoZnZCOThl?=
 =?utf-8?B?dFBJNGVHSDRLckJhUjZOK00vdUFtblRqaS9ibEQ2aHdwdnYwOUE4SkI1blZF?=
 =?utf-8?B?TlNoNm8ralBUTmplS2dzWm5LQnJzSDVKSHMyQzUxYytuZ3NuazFxMVdGTGl6?=
 =?utf-8?B?NHpZV0NrS3p6YzBnWWdRRzI0WVZkUGdpQ0pSVGdUMjM1Y1kzczFXekgyTWxX?=
 =?utf-8?B?Wld3YnNPVmdHM0VudEl0NnFoZ283V0JuSG15MFYxMWtoQUZQZHZxdVFKR1lY?=
 =?utf-8?B?VnIrSVBCS2hZQ2ttSFhMTU95SFNpSHJ4ODZRU2laWmZRQnduM0JPRXcyVlBz?=
 =?utf-8?B?T1RMcFZkWEU0YmVKd0JWaE9hRVpOU2JIZS9kVHpCeWFSLy9UdHphVHNDTE0x?=
 =?utf-8?B?L3E4Q21lVUkyL3dWZFZrOGJ6SEsrOCt5YWhxYXJISE1nZEdQVEk4dzZ6d3hU?=
 =?utf-8?B?c044L1diUkp1endkUFV0WnVFcnUvN1l2UTI1bWlMOVU3aFpmR2ZNUE43RDJp?=
 =?utf-8?B?ZHVWd1o3WlBEbW1MTDZRNXhXd01tS0VvNDVvcWZBbFIyTUt5NDhnLzl2dUdI?=
 =?utf-8?B?WHlHazlTZWFONE9uVHZ2b0tkK0JUZGI2eEhkS1hEakdRTWlyRDZwZjJLSG9u?=
 =?utf-8?B?Q1hsbG9LTk02L2FMcDRDL00yRHF2R2JFTWYvdENOU0xYWjlOY3ZhekdPNWMw?=
 =?utf-8?B?U25XUTlrRlhHcU9iNXBaVzJvQVNkZjFKYy8wSnlLTnkzeWo3bzRlK0I2eFpW?=
 =?utf-8?B?UndpZUdFeUU4a2tIdHdZeTkzRnFhM2RDaHFOZEZ0ejArTjA4VU1UenZ2cGw0?=
 =?utf-8?B?RXFhRE9GRG1ZZ3orSHU5ZmR3T3JiYjJaNVhYMW1JaXE2dGdWVVd6L21BbzUr?=
 =?utf-8?B?SkZCR2hLMmtYaS96NlAwTmNNS0NreUxvTTdCQnh5S3FaUXBCenU2Yk9RTWVa?=
 =?utf-8?B?aER0cHA3QUx1MHJGa1pWSkk2dzFOazFwVE5HZXNFcFRyVFdneEhDdnFCMllB?=
 =?utf-8?B?ZS9BeXVNdkpjU3d6SUx6MGdzekRKN0tzUjlJZzQ1aWFBVk1TT2N2VDlDSWRm?=
 =?utf-8?B?RVVneWFCZVVyUmJLRDU1R2FiakRFY0tNREpiWUtMd2lFRGFzSXBNVnJZbXNB?=
 =?utf-8?B?V1hUdXN2TDFzMlBBaWdJOElNaEpMWkxxMi9jYUc5SnNKa2Z0Ri9ZVjNrRytw?=
 =?utf-8?B?SDFkcmZDdjRoRTFEMkxpY0I3Qlg2UmdpczU0eDUzbnlYNngvMVQrbW1EZTEy?=
 =?utf-8?B?WUMvZ3NHOXdwck9KRW9wM2QvQlNaN2pURmtFQW50NlgvK2hmMFJLSUduZXNV?=
 =?utf-8?B?c2pLWEdOYXIwMFY5STMzK2p2WEJZOTJkQ1lnWkxlcnhybHgveGRGd09yL0c5?=
 =?utf-8?B?UFdpcUpxQi94QmpCNU1GT2tUTEwvZmJJRlF4Z3VibmJuS29FdnBtc0JqYWJR?=
 =?utf-8?B?ZWZrQUNtVkpITlh4N2FuSmxZMFUydFhKK0Fzb0s5M05JWjJWRXJtSXBKVkQ4?=
 =?utf-8?B?dzBCNFhIMmU5bE1YSzQzZVRETzVlcnVBV1NDYUpXZGNXTFdKaGtmeTk3VklU?=
 =?utf-8?B?Y3NQQk5JSy9IOVlXbkY2c2lRNXNSMjJ1SlhKUWlkbDVuVzJqVHM0bDV5Qm1y?=
 =?utf-8?B?Wkd4NUV3NG0xeFRwemY3QjVRaTlIVDc4ckVkMTJsYkU0eFdOT05YeElZVFRw?=
 =?utf-8?B?MUVtZGx5aEhwQm1yTUdTZHdKSitQQjNXdGxkUVBQbG9ZeGNxZk1wZnJUY3BQ?=
 =?utf-8?B?OE03eFNGUVM2QUJGWkpHRFRFUGF6WEoybDRrbHRQMFB2TmdQZTJDOTVDUWhE?=
 =?utf-8?B?ckdxeFYrSmsyNFMxb2tkM0xZQ0xOUXkyZC9xWWI4N1V1K0cyNEpVSE1Oais1?=
 =?utf-8?B?ai92RHA0QXBZalRmbTJyRGR3R1hkYWk5YnJBeXZBNVhXbjE1RnZSMlpnOU5t?=
 =?utf-8?Q?G+q4QjZCyC6rTOx5dL?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 314d29fa-4b28-4b36-dcc4-08df5923dc42
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6559.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 14:17:46.7471
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: V3WONb0/PBowHCyBZj1IfeCHzZ1Mah8vQlr93xkg9XHEKgfsxo0Qjbz7oERu4js0M6ySvsnKLpbyThUX3mDOmg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB8613



On 12/12/2026 1:01 PM, Gururaj Naik wrote:
> On the Dell Inspiron 7405 2-in-1 (Ryzen 7 4700U, BIOS 1.20.0), the MP2
> firmware does not respond to sensor enable commands when intr_disable
> is true, causing sensor discovery to fail with:
> 
>   pcie_mp2_amd 0000:03:00.7: Failed to discover, sensors not enabled is 0
> 
> This matches the behavior seen on the HP ProBook x360 435 G7 and ASUS
> VivoBook Flip 14 models in dmi_sfh_table[]. Add a DMI entry for the Dell
> Inspiron 7405 2n1 calling mp2_disable_intr so interrupts remain enabled
> for MP2 commands, enabling the accelerometer, gyroscope, magnetometer,
> and operating-mode sensors.
> 
> Fixes: b300667b33b2 ("HID: amd_sfh: Disable the interrupt for all command")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gururaj Naik <gururajnaik166@gmail.com>
> ---
>  drivers/hid/amd-sfh-hid/amd_sfh_pcie.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
> index 25a5210..875f414 100644
> --- a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
> +++ b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
> @@ -335,6 +335,13 @@ static const struct dmi_system_id dmi_sfh_table[] = {
>  			DMI_MATCH(DMI_PRODUCT_NAME, "VivoBook_ASUSLaptop TP420IA"),
>  		},
>  	},
> +	{
> +		.callback = mp2_disable_intr,
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "Inspiron 7405 2n1"),
> +		},
> +	},
>  	{}
>  };
>  
Acked-by: Basavaraj Natikar <Basavaraj.Natikar@amd.com>

Thanks,
--
Basavaraj
