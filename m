Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.72.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798290303;
	b=44JVLiL+GPrjmjy/Uvl9/gOu6+vk95cUAWcYdixeWq+e+SQK7DtfuQdqUci1P0YVBi16
	 DugZYV79FDf3fZTwq85NCRs2ndmOItiSg9EP7LHMr13iK5BpG/WN/pAmvhYV+6ZrHt/oB
	 mG228KcpD/MUGaisFs+RWmtRyM1TZy9Y0NdEBBVTRtbc1o0962pieF/4jWLqTR9EXXBoU
	 Iu3tdj5MOLZLU/Sg8Czl1T0HAZsfz97O3o+JyY4agXicVgMvj28wPnnCdFo8bDcUqE4i+
	 fgO+o9luDWokANtRD6ypAqMyUxNK3lYIgw9Bk4pTqislwWQ4NimT5iIsHJaoceN0jEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798290303;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-ID:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-ClientProxiedBy:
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
	bh=zJMSahuEplXe9+2nYzn8fHNB471RZTKZyF23ohwg668=;
	b=e7ccWmvn1rTtTD0C+NMUBVUWKAtA3dFlM3Y1iAdciumoUU7i593EYXylcNwPDDPnSq3J
	 2C5keHBDg6J6zZraklPjgebC+DTebe9FVEPlEO+htjzxNFv7n6wVv8A8Qg6WmqK2tTssw
	 ZguL4sssJXT4zhH1q6yFI4VenPtDCeCh1t6HrRgPK+fncyg6Qbu8xO1vGqgpx7JuoxRVm
	 qwhmCkkG4rCmqPJ7r2epZt1a2PSpPopa77cwOHfttDxRl8Iqeo0eVhp3CXIVgEQTLPDKS
	 SoSvjt/tzYlEzqUVizebU4imXlw2gS/iLYo7c4KsXxO01JO0MAVRSIDNboSENrgSPcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=UxN52jUv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.72.77
Received: from SY8PR01CU002.outbound.protection.outlook.com (mail-australiaeastazolkn19010077.outbound.protection.outlook.com [52.103.72.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0747C606A31A;
	Sat, 26 Dec 2026 13:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0747C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=UxN52jUv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y84m7PomsKCjB50CtBiGfx8EEa+EYHkx3AnHuHrhfmxWSSoDWM6H4d3AjSlBjVUReB5gSRC3Uz1dkkNxYxHJyOh9pmkTSlumbA+CC018vMQVrvtoV+uyOAN+q+/7TfgZsOOm6mvNsj00BdN0lD1Qi2xf0C7J7eYWb5Y8ZssMPHzbHuPeVPXUniNNF+HCTJ8+DEpfReE+TjE8b5dzsgfpzIjIxfOfkbGlH9zyc/HYl9mQmeUNEAYMApjM0BcJeDen9PfhsBKRbr4knSyPxZExyIpk48YzC+qkpcWpYfKDhz2oudYEz+4PF7Df1TBJt+drv36CWBYnS5M6bgvLxLDYGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zJMSahuEplXe9+2nYzn8fHNB471RZTKZyF23ohwg668=;
 b=wNVZvo78fXLruC/u4UBia7LebRYt2NxzlcEQz14c8+cOU3Xe4o1n/C9ZRbnePiwCQRjENB37h6EYZmhEqy58DqFfsB/AY2Ow4uapXyXPowWX7bohpTH+tuXdN/2PmKiO4tkndyzaRW6JvihASsBGd46uFJK4vo78etT73KjU7Ot4R3+q0HnLqwUo+2qIRc21KAH73eaUwxxs4hsF8bGMYWss9hNJQtY/n9vhqSMCHKkTfF9jcamDa6o/VkDOUCS+N8RSWVbuREo/FiLjNfv4FlmCxV9ztCW3yQV9BU9fEorSj0B0AVHtADAOXwzHgxILG5t/zJFmADFErQYnCnDqYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zJMSahuEplXe9+2nYzn8fHNB471RZTKZyF23ohwg668=;
 b=UxN52jUvsioLncwrtyTXuXPtVAqgXTfZM/QxlQ8UOn0roDHlGrAHufPYFDFTVbhzTF+sYdQyZaZsovcnPK6eGfCCEn9UaYywOzsClqPzteVNiOAdCiXskJU3r0KqLj7SmAkfTX25UyMbpcccu0pn7xdQ9K+lJhNK9v9MmPRRdntJwBOUsvf1U9Slg47gDAKEp65dQ5LOISk7VsMACemOFgycIqhJ0kBam2ZqRAvwGQJVRXOdoU66z50MBltctIwYnR/9DUqosI60rJnOayc3vaJcK9nTcltpBa8dJ/kj27CNVcaoD8WJyxiYaecK6dtldk6f0PIynAA9NJ8TC5W5qw==
Received: from SYYP282MB1743.AUSP282.PROD.OUTLOOK.COM (2603:10c6:10:79::15) by
 SY8P282MB5214.AUSP282.PROD.OUTLOOK.COM (2603:10c6:10:2b8::14) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.14; Sat, 26 Dec 2026 13:04:58 +0000
Received: from SYYP282MB1743.AUSP282.PROD.OUTLOOK.COM
 ([fe80::e599:b4b5:aad4:b5df]) by SYYP282MB1743.AUSP282.PROD.OUTLOOK.COM
 ([fe80::e599:b4b5:aad4:b5df%6]) with mapi id 15.21.0755.013; Sat, 26 Dec 2026
 13:04:58 +0000
From: Jasper Firth <jasper.m.f@hotmail.com>
Date: Sun, 27 Dec 2026 00:04:37 +1100
Subject: [PATCH] platform/x86: touchscreen_dmi: Add info for the Chuwi Hi8
 (CWI513) with ICN8505
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID:
 <SYYP282MB17434BFA758F388A047F3997DB24A@SYYP282MB1743.AUSP282.PROD.OUTLOOK.COM>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/0WMywqDMBBFf0Vm7YAG1OivlC7ymJpxEUtGS0H8d
 5N24fLcezgHCCUmgak6INGHhdeYoa0rcMHEmZB9ZlCN6lulegyscVt3FzBPo/dad3ogyP470Yu
 /v9bj+WfZ7UJuK4FiWCOENpnoQpnuVDngPC/zgWwQjgAAAA==
X-Change-ID: 20261226-hi8-touch-2029dd88587e
To: Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: linux-input@vger.kernel.org, platform-driver-x86@vger.kernel.org, 
 Jasper Firth <jasper.m.f@hotmail.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: MEWP282CA0132.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:220:1d1::10) To SYYP282MB1743.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:79::15)
X-Microsoft-Original-Message-ID:
 <20261227-hi8-touch-v1-1-b6626c618760@hotmail.com>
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
X-MS-TrafficTypeDiagnostic: SYYP282MB1743:EE_|SY8P282MB5214:EE_
X-MS-Office365-Filtering-Correlation-Id: 4d0ceee8-f8fe-48fe-979c-08df6350d7d2
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|25031999004|23021999003|25010399006|4140399003|5072599009|5062599005|24021099003|6090799003|55001999006|260925184616899003|15080799012|261223233016899003|39105399006|22141099003|8060799015|19110799012|3412199025|440099028|40105399003|30101999006|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?OFRzdWJETzVwanZQYXBLcGZFbmcxVEVQNVRncnJ4KzJ0akk3TjY0K0ZQcENI?=
 =?utf-8?B?dmpkSVEzeWVQSlc5QURGYk9iaDFQSXg0QysxRVdDeHNGWGt2T09ZaU9EZ0hZ?=
 =?utf-8?B?Y2QrcEFVS2FkZEFMQWhrMG5ES0U4cWRoSXBIUVdsWVVDS1VGK3RoZkZZRkF5?=
 =?utf-8?B?clpuN3ByQnFpZWpZN000NmhLTjlEVGtWdTl1VG8vNGUrc2xaKytwQlFadnJV?=
 =?utf-8?B?ZjFmSUNuMTlMRzdXaTBzRVpyeWdKL1RjNmRLV0ZPVGlTK242dWNNdHA3dk9V?=
 =?utf-8?B?OVViREpDVzB4eVZNZTBBT3ZKdDhtcnZpQ1pMV01RRjd2ZFV1cFh3STRWWmY0?=
 =?utf-8?B?eE1kNnY2L1lsM2FSeTBTTEkyclR2RUVtNzhiMmNGMXFjL052RFA1cmZTeW9t?=
 =?utf-8?B?QVk1R0dNdWpYbi9GK05EaG4rdlhIUjc1YiswK3VGNnZ5d21VZ3lSeUxPNDRX?=
 =?utf-8?B?bTVicDRZcGFUQk1TTGhka2VZRWZBMW1FMnUvQzdmZTlhL0xOQk1IMVJHQXo4?=
 =?utf-8?B?Myt5NHVjNW40YjFoQ3czZzd1dUxvUFA0QlNjZzJkeDNBZk1Jd2N5OEVRWGJ5?=
 =?utf-8?B?UEZWM0kvL1BBQWtpcFNNMjZ2Q3pKUmJ0aG9lNXFRSXlab0s4OFFGR2JKZlZh?=
 =?utf-8?B?R2ZaMzlDLys3WFYrRlNnR0Y2WTYvSk5qenk4ekdkdjBMRXU0dWJQUjFwS29W?=
 =?utf-8?B?NjVIV3REOGQ1dC94RXJkQkpWN3dWamNzZXFMalBmM0RvNUZxU2lZTFZTa3Nq?=
 =?utf-8?B?UndadUFtdGVLMXdhSU16dTdObkowaW5mOEhSV2R4eE9DMUhaWUZBZmJ6MXhO?=
 =?utf-8?B?NktLL2c2dGJaNEhFS1ZtWERYT0FFaGdFU2UvZVZZbkFNWDVGVm1lVWZsNm5W?=
 =?utf-8?B?aDhnY1lVSXFhMWYrZjhJMzl3Rkw0TVNRRlhYeUU2NlEvRisyaHZEMndOVHNZ?=
 =?utf-8?B?UzJBZTVYT09LYWtQbUV5QTRucm5qUlh1Qm1YNUhRMUVyelh6VUp3c2NpSzBt?=
 =?utf-8?B?U1lOV3dEcGtBRS81MGRiZGVkVlNRQkc5c2lhS1ZlckRqdlc4SlUwSTVvZTRD?=
 =?utf-8?B?YzNJeG9iQlRvc1RYeDdnRU5ta1I2dUpKdEdDQmJyUzltelJSQnhMMjJ1SmdP?=
 =?utf-8?B?eTlrbjlFZ1FCTDBtZTVhNEhwY0Ivb0RuNlJrd0NuRDVCRndhbUNTb2N0ZGdl?=
 =?utf-8?B?MVNsU1pPUk5FU0E4bzBITWExOTBaVVpSOHUrUTNGWFhHZHdVSGNWTHV2dURq?=
 =?utf-8?B?TDIzd1FRNWg2N3Q0Sko3RlZpZzcrcUtyOVd4ZWpRdFN6aUJZcmgzeXBMVkY4?=
 =?utf-8?B?UGFCcWljV3VNb2U5eklLK3NJblJaVUN3OStidlRHcHk1aGxha3pJcHMrYklh?=
 =?utf-8?B?bjVzbUZtQ1BYL3dBRUdYOEVGNnFLV1R3QW1HanBCcG5leEhrQmtURmZ6RFJH?=
 =?utf-8?B?K1F0dHVvek9PL1llNWtZRWtXeXdPUWdmdHJ4M0hTdEFacnBPZVJJbys1clU5?=
 =?utf-8?B?eUJrN25IWk1lZVN2dmVTUjNaZEk5c005aktObVdJcjBGZlNjUHdNSGYrMi96?=
 =?utf-8?B?d1IrZz09?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dVV5VHZrTWNJc0FxNEMwRldPREhUWnJnQ21VcnhjRzZuQ3I0ZFZESWg2ZDhW?=
 =?utf-8?B?eFZScjBOVEl3NkFPQkkzSkJkMGV2VEZrZlJIL0xNL2JOVk5oZmVqcXEwUXJq?=
 =?utf-8?B?eTFldzlONWxWMnRsQjNIRGtzK3k0Kzk2SnA4TUl1cmkzTW9qUzdwZytKcDVB?=
 =?utf-8?B?Z256ZVNmczdBQWVqZ3dlUGY3VkVFZFJsWllGZ1YzN1ZqVEo1ck1LYmpFdzFQ?=
 =?utf-8?B?VnJjRldnaFgrTlB1T0pYY1NlYm95dVgxQVM0elZDRzFrbVZyUFVqMnNwQlZt?=
 =?utf-8?B?MEthc1NLS3ZUSVRwVmRJL0N5ZGVCVlc5RWlQMGwrSU9GamgwMzVNdDVJbnYz?=
 =?utf-8?B?NGxERnhvb1NnR1Y1QUo0MlZ1a0NtN0ZMeDZrRzhoa0dGTUgxVGszNW1UbUY0?=
 =?utf-8?B?djR0TnZFbUdkVkpiWVhkampaSHJlaG40OWtyRWkvcnJMT3RBQ0NmSm9IZDVI?=
 =?utf-8?B?YnZObFNvcnpjNnh2OU92RkRoOGRabGZzaEF1UkFBMXdDRnF6dTZibGxMbEhX?=
 =?utf-8?B?b2NFVGVnR1ZCLzlLL3VGVW5mYXEvNlIzOEhFL20xbWp6akE1NEFsY3dNSWxr?=
 =?utf-8?B?cHFzeDNjb1RHZ2cyblJIRzBVSlZVb2daN0xhb3BBMk5YVnZGSnFCU3ZtcmE4?=
 =?utf-8?B?em9NcWxuVEpjb1FQTGFtN0tWb2duRWM4TzRkZnhHdm4vNzRVS0tTS3NEa3lq?=
 =?utf-8?B?dU5oS0lVYmVJWU0raTE1NXh5Z25HR2NSUlNGeDEvWUNGVDNsL2NxbTJrRmVU?=
 =?utf-8?B?cGVBQTNGS1lvcjdoa1piVUd6VnFMbzZncEVPbGhyenRPMGVJMnhGUXJQZDZq?=
 =?utf-8?B?OUJOVjNJM1FNcjJVQndDOFRFTm1RQXZkWHBkaVFFeWx5VEdmOC84S2pZNE9R?=
 =?utf-8?B?MHNkS2JiR01oNXFmU3lXNklNU0gwM2JtN1ludGhnQ1AyWVVtYkhEOE5tdTBX?=
 =?utf-8?B?ZWhyMnVzNUJmN3NaSXVHeXpybW1lK0svaS90dGsxNVFRWlVaZmpYYndFWnln?=
 =?utf-8?B?Q0VVWWRRd0JnWU5vMzhyM0JUQUFZOG8wWjA0eGh6MExCUnh2ejYzYk5iVks5?=
 =?utf-8?B?cEIzc1F1Um53YmZuV3RFQllPNFgxbmx6SUR1UWc5SkpXK1U1bDIvbzltOFpS?=
 =?utf-8?B?d2NWd1pDN25UTmY3czJFaFVRbXY4b3N4NEt3TS9GRCs2QldrL1RMOFl0NFpU?=
 =?utf-8?B?dTZ3NzlaVi9oMStVem5nWlVJV1JXMWNPeXoyaXIrai9qeXlLdUpUdktLeUJ3?=
 =?utf-8?B?S2dVRjhtZ2R2V2hielp2NUxkclZUNTlYVVIyKytIUnB0Sm82NXVKZzlxMHR6?=
 =?utf-8?B?U0c0Z2l0WE1mS1ZVaVFMVWd4SEt2NU5helFhVGNSVks5NnIxbDVub1pISGI3?=
 =?utf-8?B?ejBiUy80aGM0UFpoSTM4R0tHT2QzakRvZE1KaGdsekJLNDJKdmZBY0YyYWVn?=
 =?utf-8?B?T3JuQWd6MnlRZWJhQUx5YzdvM0JLNHNnazEzeTQ3bVl4L2VQSEREMmR1N0Ni?=
 =?utf-8?B?ZWwrV3p4T1BTeUQ0eldQbDVrdlNNQXBzNEZZQnlpU3B4eGhYTFUrKzlDREpY?=
 =?utf-8?B?SnBzOERsQTBBb3JzUURZRS9ScU5ialdlNkNCdStSbGszMjZEQVZkSkNPa04x?=
 =?utf-8?B?YndCWWo1Rnc1bUNOOFErVnVnME1NWngvMisra1RlMm9FRmgzK3YxQU93UjNp?=
 =?utf-8?B?OUIraFd6dVNJRVVJYXdiVmZ3Z1p1cVVJMlpTU09EQ3BNK29TWW5oRGlLTStw?=
 =?utf-8?B?ZWNDMnBJRlhrSDhIbWNKVHpZWm51cHBRUE11Wk9kcW9odENnUmVnenRQTGRk?=
 =?utf-8?B?V3d5YURBZmhNZlMzdEhLQnNBNmY2S2FzUTZTdUpsWm1DdytWdjM1RVVlRVFj?=
 =?utf-8?Q?6p6rq4VO6r+Fq?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-e00fd.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 4d0ceee8-f8fe-48fe-979c-08df6350d7d2
X-MS-Exchange-CrossTenant-AuthSource: SYYP282MB1743.AUSP282.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 13:04:58.2163
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY8P282MB5214

Some Chuwi Hi8 tablets with model number CWI513 have a ChipOne ICN8505
touchscreen, ACPI _HID "CHPN0001" and _SUB "HAMP0001", and a BIOS
(American Megatrends 5.11, dated 05/21/2016) whose DMI sys_vendor and
product_name are both "Default string".

The touchscreen works after boot, because the UEFI has loaded its
firmware by then. Suspend puts the controller in hibernate mode and it
loses that firmware, so chipone_icn8505 has to upload it again on
resume. It asks for chipone/icn8505-HAMP0001.fw, which is not in
linux-firmware, and the touchscreen stays dead until the next reboot.

The firmware is embedded in the UEFI's I2cHid driver. It is
byte-for-byte the one already listed for the Chuwi Vi8 Plus, only the
name asked for differs. Add an entry for it, so that
firmware_request_platform() can find it.

Match on board_vendor, board_name and the BIOS date, as the existing
bytcr_rt5651 quirk for this tablet does.

Checked with efi=debug on such a unit: the firmware is in an EFI boot
services code region, 8-byte aligned, and its SHA-256 matches. With this
patch on 6.18.70, and no firmware file in /lib/firmware, the touchscreen
works again after suspend.

Signed-off-by: Jasper Firth <jasper.m.f@hotmail.com>
---
The problem was diagnosed with the help of an AI coding assistant, Claude
Opus 5.6, which also wrote the patch and drafted its changelog. I tested
the result on my tablet.
---
 drivers/platform/x86/touchscreen_dmi.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/drivers/platform/x86/touchscreen_dmi.c b/drivers/platform/x86/touchscreen_dmi.c
index 606bdbb4d..b15908b92 100644
--- a/drivers/platform/x86/touchscreen_dmi.c
+++ b/drivers/platform/x86/touchscreen_dmi.c
@@ -85,6 +85,18 @@ static const struct ts_dmi_data chuwi_hi8_air_data = {
 	.properties	= chuwi_hi8_air_props,
 };
 
+static const struct ts_dmi_data chuwi_hi8_cwi513_data = {
+	.embedded_fw = {
+		.name	= "chipone/icn8505-HAMP0001.fw",
+		.prefix = { 0xb0, 0x07, 0x00, 0x00, 0xe4, 0x07, 0x00, 0x00 },
+		.length	= 35012,
+		.sha256	= { 0x93, 0xe5, 0x49, 0xe0, 0xb6, 0xa2, 0xb4, 0xb3,
+			    0x88, 0x96, 0x34, 0x97, 0x5e, 0xa8, 0x13, 0x78,
+			    0x72, 0x98, 0xb8, 0x29, 0xeb, 0x5c, 0xa7, 0xf1,
+			    0x25, 0x13, 0x43, 0xf4, 0x30, 0x7c, 0xfc, 0x7c },
+	},
+};
+
 static const struct property_entry chuwi_hi8_pro_props[] = {
 	PROPERTY_ENTRY_U32("touchscreen-min-x", 6),
 	PROPERTY_ENTRY_U32("touchscreen-min-y", 3),
@@ -1180,6 +1192,16 @@ const struct dmi_system_id touchscreen_dmi_table[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "X1D3_C806N"),
 		},
 	},
+	{
+		/* Chuwi Hi8 (CWI513) with a BIOS using generic DMI strings */
+		.driver_data = (void *)&chuwi_hi8_cwi513_data,
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "Hampoo"),
+			DMI_MATCH(DMI_BOARD_NAME, "Cherry Trail CR"),
+			/* Above matches are too generic, add bios-date match */
+			DMI_MATCH(DMI_BIOS_DATE, "05/21/2016"),
+		},
+	},
 	{
 		/* Chuwi Hi10 Air */
 		.driver_data = (void *)&chuwi_hi10_air_data,

---
base-commit: 47c288728a64eb14e1a8f739bcb6309dcb0173e7
change-id: 20261226-hi8-touch-2029dd88587e

Best regards,
--  
Jasper Firth <jasper.m.f@hotmail.com>

