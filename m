Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796163774;
	b=nImLFWWVsfef3gbIgbwr2V+oOzWarIlmN4e8LRofZxmUlLIUOZQbg14dso51TdcLWlms
	 UxkoXPMZr8BQgdWLrAaCEEfJa9RPL1Wgt2TMLEbir6g+LAj4XRr49dzxT9aJqkS7Hrdh2
	 fXAB80hdsvI6lB2GRygcG3zJSczwy9LQ3g0cVeUT5l4/wD6BIhlkcjIHgpfX8tCoMv6x/
	 D2jOUn8t2ne9c8Izl8Ty4hwsjUiODJywC5qR8HrO491uBlPr3CUktIu5oZ1/Q6B+u/Wd7
	 u2RgjG/fCtYaWvZbLPBIM8dTQJtyUECmpMU1oFN4xO3P6QUCbBHDE0OTp4wkFkwzuFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163774;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=uh1zzW1DevJRG3qxWNgHDGOyTmzPGrKzzVmVaTvNvlg=;
	b=h/0YsREzVUjxmbDbNep25nQ6DfooRtL5G+20L7tdhZORmSu+PDNDXBfQIHClP0upoL2A
	 WKRr6GHCxjtuc6YpV38atqv1+Qbe00Di3WuCsQbsgfT+gPFza2F+e4CHeOWNh84ticBMG
	 r5WoVRgPRwEjJR8Kr5J6/B8Q8NRF/KyUOSLEgvvdnnoL1XqEpfMaDyREJLH+bC53NviRw
	 kNfVizXdHXTOxj21Mhp2lnTd2XaeG3fNNOimXQeHHzGWSDZtujDzDKbNeJ6CSFyPJzirS
	 GAm9dYdfXWgvrG9RbihC2Rmlxr88xVDv+MiGLkB1jhTAT0oKI8BQZJg8Ow8MPjZ9rug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.it;
	spf=pass smtp.mailfrom=hotmail.it;
	dkim=pass header.d=HOTMAIL.IT header.i=@HOTMAIL.IT header.a=rsa-sha256 header.s=selector1 header.b=e9rVoUwB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.15
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazolkn19013015.outbound.protection.outlook.com [52.103.33.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0130606A329;
	Tue,  1 Dec 2026 22:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0130606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=HOTMAIL.IT header.i=@HOTMAIL.IT header.a=rsa-sha256 header.s=selector1 header.b=e9rVoUwB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eYOisAX0S5qnSOss237ZIolZCzoSt0sDvojWML2+oNov567nrEaUShm64cqhnI2vMejII3vMsGKcUBr5NaEekTWmJOGN7uduVVrNygGrZ3PEOuhdB1IeMJug9BG/tipqqoGauUeMmV+68NLvsPGZ7f9LcdH+b+Q2tTCS8pPRmnOKONJBxcD/2l25gDwOS/em6/p9eJmPsmZ/exLP2KWCLiIDAn3kyP80F7KBmeVkZLx6Ffva6z/7GNhIW7N6XsC0J4QkHxV3wihJQxPGVbA7h6PIuf4i5woqoKoLTwoQtgRE2n+FyKTHkaGWP/1ixJgp6suey8pySbgsAGdsOGDNYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uh1zzW1DevJRG3qxWNgHDGOyTmzPGrKzzVmVaTvNvlg=;
 b=QCi4KHKRjD9PQjGl7Nqf4ZiacfxGFtw2xemwpQmzjipX4/xiksJyV/humZs4WmUvSftMM7rQOuDt/PjK/sZDZSvWCPfTKTHpPb1BCyrmPuXsx476I3ZgAVCjPm2qm32h/sk4ZQaORkzwRXfzcP6lUOSThUgnCQO5WxaDyxbojwVFGGrdJbUYPsxdaBJ0rIEgNDqYlVcqB6UpYTr0BARYS8vMXXNs/Y9WNlyX+PaIQW1fEyJx3lTfbx/XcOT/HacPz5ZmK+Eu8+5InkMANDW+zDNNfQpwb9L5mPLcwSchavurCOdgECfw0CEz+R5+msQcPtdeJM5FHksApmk62ZuhxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=HOTMAIL.IT;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uh1zzW1DevJRG3qxWNgHDGOyTmzPGrKzzVmVaTvNvlg=;
 b=e9rVoUwBcbjMNg9UkpFOSqNWqJH3RoW3hVxG6BPPFw4QVqNPbs0SGcpIXjRZOzSH8mF0PsHBEnZETX5/gIZ/AXuI433rDwNZB9fPK/5uayjre1rtoQ6JOQHarPqV/kKBsebZJWFCMzKksmGguqGwSfEXGZJthcRKbGA0bfZoqFv9JjBu6GAHKEQZp8z5jpwOWV5/cOGaQRyzPd8AGf59e3TSVNA/wR+WpkwXH8w5Jug3+yy0nP4rIVN9WY88qbYkNfrMBZBlDB8RsVcQey4HVzArWpYr4RlZBEATwcQugH//VDcOQ5GsmSAUO0wDAprXh4MXCwLpL7+8f+3xssWbYw==
Received: from PRAP251MB0706.EURP251.PROD.OUTLOOK.COM (2603:10a6:102:294::21)
 by PAXP251MB0334.EURP251.PROD.OUTLOOK.COM (2603:10a6:102:20b::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 22:22:51 +0000
Received: from PRAP251MB0706.EURP251.PROD.OUTLOOK.COM
 ([fe80::830d:4c6d:e6b7:769f]) by PRAP251MB0706.EURP251.PROD.OUTLOOK.COM
 ([fe80::830d:4c6d:e6b7:769f%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 22:22:51 +0000
From: Marco Mattiolo <marco.mattiolo@hotmail.it>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, Bjorn Andersson
	<andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa
	<abelvesa@kernel.org>
CC: "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>, David
 Heidelberg <david@ixit.cz>, Marco Mattiolo <marco.mattiolo@hotmail.it>
Subject: [PATCH 4/5] arm64: dts: qcom: sdm845-google: Group touchscreen pins,
 add mode-switch pin
Thread-Topic: [PATCH 4/5] arm64: dts: qcom: sdm845-google: Group touchscreen
 pins, add mode-switch pin
Thread-Index: AQHdgeKARdoaXww+wUigiXvm69WQKA==
Date: Tue, 1 Dec 2026 22:22:51 +0000
Message-ID: <20261201-crosshatch_touchscreen-v1-4-1bea3e2ecaaf@hotmail.it>
References: <20261201-crosshatch_touchscreen-v1-0-1bea3e2ecaaf@hotmail.it>
In-Reply-To: <20261201-crosshatch_touchscreen-v1-0-1bea3e2ecaaf@hotmail.it>
Accept-Language: it-IT, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PRAP251MB0706:EE_|PAXP251MB0334:EE_
x-ms-office365-filtering-correlation-id: 0cfe5117-ad33-4083-7bb5-08df4ff9a342
x-microsoft-antispam:
 BCL:0;ARA:14566002|55001999006|24021099003|37011999003|25010399006|51005399006|25031999004|31061999003|38102599003|8060799015|8062599012|19110799012|15080799012|40105399003|102099032|3412199025|440099028|1710799026;
x-microsoft-antispam-message-info:
 =?utf-8?B?KzJKY3plbklQSTJxMUkzQ3gxbjBTMmlpODA3amVVQm1FaDFLdGMzMDhOSCt6?=
 =?utf-8?B?Um1ycFVteGVJR01nVHB2NnliYm1FQklzcDRHWmU5TnRnZENBZFpIRXRwa245?=
 =?utf-8?B?UFhTQTMrZm5SMGs2QzB5STVycm9UWDBvUmlPMGdoRVVlR2lNTVFUSFVrYTVo?=
 =?utf-8?B?YVR1cmpWQ1c4WEVCdUJVY2RCZlRMT1hPVXM3NFV2aFZlSnJHQnk2Qms5NU5l?=
 =?utf-8?B?VjhaWGt0MllwdTdYZ1lzcGVTeVZndktWejhDWXdYRVZjeDQ2UkFCN3h3WGoy?=
 =?utf-8?B?OXVCeUtzZzhzb04zM3ZiRkxueXpURy9DL2NjbUtIZWltc0lOTm9ESFQ5eG9Y?=
 =?utf-8?B?blVqMktrcUlHbHQ1WlM4YVdFc1JZdSsrZUlwSGFwUkdLbVE5VnQrU1JLMFI1?=
 =?utf-8?B?cG9YSWFmWXhTdlRoY2pnZXN4V3VDM3ZiL1JvMTVqcFQ2V21zMkx4UjZsdnpU?=
 =?utf-8?B?cWN3NGI1bGhSMXNBdE0wWWxQR3lLNlAwdE9IeEVIK1pKNy83Nk1LM2FwaTNB?=
 =?utf-8?B?OExxWENiMWRESWo0K05PTm1wTlBuaThVaVZaL2N5ZFVCclJiKzJ4Ty8zdDlI?=
 =?utf-8?B?WHdTeGU3NHU3K0VLRDJCT1JQZ1duTFRDcitVMHA4bHVPU2s2UmZVdkJWdzNo?=
 =?utf-8?B?MmFMZG5Ua0FLam5IVWtsZVNNbXI2cUswcGN2eFFBVUxibE1LT1RHWkpVbHhw?=
 =?utf-8?B?WFFHOG1OYWF4d0syYW1PV01BL0xVYi9yekVwbkRXSnMydG13RFFkZmxhT1Q0?=
 =?utf-8?B?WWRQUzdGa0hDeUFnUmc2MXUzRndaT3I1bXUxSUVJSUxJRmUzcXpHbXdlYy9U?=
 =?utf-8?B?SnJCS0RFZW9Db2lxWDVmWUVVcGdEUmdTUWhjTVptRWVQbDV3aFl1ZlZ6QjI2?=
 =?utf-8?B?dnZXcWhEOUIxZlRIYlFNcTVUSzNOb01DKytqbFZNKzdaZk9KMzBDNmVoeXdv?=
 =?utf-8?B?QjNtNGw3ZUE1SW11dlNWSlpHL2NEU2h4RkRKYXBZbEc1TS9IL2U1QUVlTjZH?=
 =?utf-8?B?NDF5Y3puV3FDeExjSUVyMld6bFB5ekcvRzZhNWpRZVBYSmpXcUx1SGtjbmVG?=
 =?utf-8?B?YjFvUktmQVBHWUJXU01DQUJjVkRZRlpkV2FVMHZJVWc3UnR5YU1jM1BDZVNm?=
 =?utf-8?B?MTlneFhVbFZSNmhZWGo4THptVHo2ZSthSWY0QU5LUDgrV21XekFnd0k4cWFl?=
 =?utf-8?B?MGtRZCtJQ0R0MU91MDVpMmlmUldyNFFmeUdmeVptcmJhakErK2hyNDlvcHZm?=
 =?utf-8?B?Z2xncjBOaUhCU1oxZUdkYTZubjZXbEVLYUVnYmxKc2tkU01YclY2aW1CbjlN?=
 =?utf-8?B?bFFXVmhETVBDcm5obThjdmhpME4rNVc1c2ExUXNuSWRnVWMweHpDWEpJVEtH?=
 =?utf-8?B?ZXdKMDEwZXF1L0xnMEhvb2JRRU5oVzhFY2laYko2WmVqTTlkbXRBM3p2R0RG?=
 =?utf-8?B?WGV2N25wd3ZJbSt5U3NqRHo2OWZKbUlaU09rZENBPT0=?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?bEpJM0xZQjVjMFByVDI2czY5YS9ZTHk3YWx2WFBGeGY3eEYveWZ6bXBIbkV5?=
 =?utf-8?B?VHlZc2tBUlZTMVp6Q0NqZkVrQXhUaDM4cmxpU3RpUzZXR3J3eXcwbUo1U2RZ?=
 =?utf-8?B?b20rL25nUmtQUGNpZkUycWVGaTA5UXc2d255d0RuUS9BUVB4OTlQOTVGbzRC?=
 =?utf-8?B?SUlpYUhLQXR6UTZyRGE3R2tNaTNmbkcwTkFMSWJGeGJ4bkdMUURaVnQwSGp4?=
 =?utf-8?B?cEZzeTQ2TWh3RHc1OEkvVHQ3SFQwVGVRejVyRi8vKzl2RTd4WENKTjNNcWdH?=
 =?utf-8?B?MWhLYmJIWGwrcXFld3BhQXdJSGRuYkwzUzVzL2xRYU1JTTNNZ1E2b09WQXRI?=
 =?utf-8?B?ZVRITW5hUGY4R2xWQ1RxdXN3TmYxWXZjOUpEZjdTNmNKS0dVK1JBSVR2alR0?=
 =?utf-8?B?d2xGNWpPWUczNjZMVi9sV3J0bytWTVBscDBtY2JHY1YxaWFaemtabnFJNlBX?=
 =?utf-8?B?enpmUXFHYm1nQlpkREdlK1pHdEpoMW1UUFhHVFNrTFlCamVLOUh4WDYvN01m?=
 =?utf-8?B?Q0I0eDA2K00rZ1VwdVZJRmt5NXpnNGp1K2R6YjkvOFovb0d1c05DbWNodldN?=
 =?utf-8?B?dkRnWmszTk1ucVRjdG1pa1RVK2Z3ajBMRXdpQjVJQ1krSlpXSUNlWTRUSUlB?=
 =?utf-8?B?eVI3WUs1a25ISHRiYlpOU0NTNFNHMC9YR3dCbjErUGFHclZ6ZVQ3SVBwd1hH?=
 =?utf-8?B?NmpvNC9JV0FVQVdzaWJVOUdkdjljK2prMFJFWVkwUlhYM1F5TkprNHZzeHVj?=
 =?utf-8?B?YnBlcWZoa0JqQU91L3Q5ZDljd0RIS3grOGEyQXMvK2pzd0d6SUJ5T0ZVeXE3?=
 =?utf-8?B?WnZWcE9YNzF6Z2lhaC8ycnF3cEgrZUhGR1lTc0pTbjB3TFBlSzVsRGtkQnBQ?=
 =?utf-8?B?NHJmM0w5NHA2S2ZqNGg2L0RmeGhGb09iaHJMVnJsSVVxTkRVWkxLNm1oYzBB?=
 =?utf-8?B?REJKWDlEY2s3YVVaVTJQd05Oa2xHMTI2L2Z1Skhob1dLM0JrMjBCNC8rd1g0?=
 =?utf-8?B?RVdhZDB3OFdkUm5uU1lIMW8xQVRtZWNmMW5lQjNjN1liSCs2VHQ0MUZIQzkr?=
 =?utf-8?B?eVJPdzNkSVFTVXZFODEyaldoeVRBL05PV0RXS1VBZDVUZE00MC8reVljMVVI?=
 =?utf-8?B?VzhPTTRuMUVIVWRTbUpwdExSZzZ6ZGx3Yys2VHVScTFvVG9RMGk0L0JGS3I1?=
 =?utf-8?B?dlRFNng0NWZnbFFoUXovelY1cEF0Zm9KUVN5K2pZTW9Yc05JN3d4L1BjeUw0?=
 =?utf-8?B?Vk8yN25aWWgrendVZUNXakxjaXhPOURGcUc4eHRtek1xNmFWSTkzV2psN3Zl?=
 =?utf-8?B?RndGVFVyWnZQRnBoWEh0WVFaRDVCUjM2bjM2RlZnRFVWSnhRbnFXcDFMQzVk?=
 =?utf-8?B?U1dzclhVME1tc1hyTXQ3UkU5UHhPTjk0Skl5THhJQlBQVER6TkFIYitvSEE4?=
 =?utf-8?B?aTNaUVU0c1hGa3BzbkxJREJJRHVMd3JGNnpqTTF6cXlBcktFOWcrYmVLSkhu?=
 =?utf-8?B?NjJjWkZ1SFZ1L1MzOHc1bW96d3BkeFpXc1g4K0dlaDU4RGl3UmIvdkhFL1pj?=
 =?utf-8?B?TDBvUGZYejVRWU5ES1g5OFFpekdYeGdmRytZU1BOZWV5WWMxVWROQklJVDBG?=
 =?utf-8?B?bkwxU0RSeXNZMzVaNERwQUNnazhGY0pLWE9MbU1OYUFEeVhDai9NTkEzRHhz?=
 =?utf-8?B?Q0RLSllrV2ZleHNWcksxaWJ0VVZBazRONlpsVHZ2VEZJWERVc241cFkzUVYw?=
 =?utf-8?B?dG5XUUh3dnpEeEFORUhOUnRmcjlFQzJyekFxRDE2ZDU2dm9OK0F1WktqLy96?=
 =?utf-8?B?VGlxc2k0allyWEhkUFRNZDNOTEkxTi9uNHF2ZGsrVWV1YjA3aFhndGhXWkJr?=
 =?utf-8?Q?2rxXVDezS6Iao?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <11E9C05DFB8894409054D848367E8A9D@EURP251.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-fe3f5.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PRAP251MB0706.EURP251.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 0cfe5117-ad33-4083-7bb5-08df4ff9a342
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 22:22:51.3690
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXP251MB0334

UGl4ZWwgMyBhbmQgUGl4ZWwgMyBYTCB1c2UgZGlmZmVyZW50IHRvdWNoc2NyZWVuIGNvbnRyb2xs
ZXJzIG9uIHRoZSBzYW1lCnBpbnM6IHJlc2V0IG9uIGdwaW85OSwgaW50ZXJydXB0IG9uIGdwaW8x
MjUsIGFuZCB0aGUgQVAvU0xQSSBJMkMgYnVzCnN3aXRjaCBvbiBncGlvMTM2LiBNb3ZlIHRoZSBy
ZXNldCBhbmQgaW50ZXJydXB0IHBpbiBjb25maWd1cmF0aW9uIGludG8gYQpzaW5nbGUgdG91Y2hz
Y3JlZW4tZGVmYXVsdC1zdGF0ZSwgYWRkIHRoZSBzd2l0Y2ggcGluIHRvIGl0LCBhbmQgdXNlIHRo
ZQpncm91cGVkIHN0YXRlIG9uIGJsdWVsaW5lLgoKU3VnZ2VzdGVkLWJ5OiBEYXZpZCBIZWlkZWxi
ZXJnIDxkYXZpZEBpeGl0LmN6PgpTaWduZWQtb2ZmLWJ5OiBNYXJjbyBNYXR0aW9sbyA8bWFyY28u
bWF0dGlvbG9AaG90bWFpbC5pdD4KLS0tCiAuLi4vYXJtNjQvYm9vdC9kdHMvcWNvbS9zZG04NDUt
Z29vZ2xlLWJsdWVsaW5lLmR0cyB8IDE5ICsrKysrKysrKysrKy0KIGFyY2gvYXJtNjQvYm9vdC9k
dHMvcWNvbS9zZG04NDUtZ29vZ2xlLWNvbW1vbi5kdHNpIHwgMzEgKysrKysrKysrKysrKystLS0t
LS0tLQogMiBmaWxlcyBjaGFuZ2VkLCAzOCBpbnNlcnRpb25zKCspLCAxMiBkZWxldGlvbnMoLSkK
CmRpZmYgLS1naXQgYS9hcmNoL2FybTY0L2Jvb3QvZHRzL3Fjb20vc2RtODQ1LWdvb2dsZS1ibHVl
bGluZS5kdHMgYi9hcmNoL2FybTY0L2Jvb3QvZHRzL3Fjb20vc2RtODQ1LWdvb2dsZS1ibHVlbGlu
ZS5kdHMKaW5kZXggYTAwMGM3NTQ5NGYxYy4uYTQxMmQyZTkzODUwYSAxMDA2NDQKLS0tIGEvYXJj
aC9hcm02NC9ib290L2R0cy9xY29tL3NkbTg0NS1nb29nbGUtYmx1ZWxpbmUuZHRzCisrKyBiL2Fy
Y2gvYXJtNjQvYm9vdC9kdHMvcWNvbS9zZG04NDUtZ29vZ2xlLWJsdWVsaW5lLmR0cwpAQCAtMjYs
NyArMjYsMjQgQEAgJmkyYzIgewogCiAJc3RhdHVzID0gIm9rYXkiOwogCi0JLyogU1QsRlRTIEAg
NDkgKi8KKwl0b3VjaHNjcmVlbkA0OSB7CisJCWNvbXBhdGlibGUgPSAic3Qsc3RtZnRzNSI7CisJ
CXJlZyA9IDwweDQ5PjsKKworCQlwaW5jdHJsLTAgPSA8JnRvdWNoc2NyZWVuX2RlZmF1bHQ+Owor
CQlwaW5jdHJsLW5hbWVzID0gImRlZmF1bHQiOworCisJCWludGVycnVwdHMtZXh0ZW5kZWQgPSA8
JnRsbW0gMTI1IElSUV9UWVBFX0xFVkVMX0xPVz47CisKKwkJbW9kZS1zd2l0Y2gtZ3Bpb3MgPSA8
JnRsbW0gMTM2IEdQSU9fQUNUSVZFX0hJR0g+OworCQlyZXNldC1ncGlvcyA9IDwmdGxtbSA5OSBH
UElPX0FDVElWRV9MT1c+OworCisJCWF2ZGQtc3VwcGx5ID0gPCZ2cmVnX2wxOWFfM3AzPjsKKwkJ
dmRkLXN1cHBseSA9IDwmdnJlZ19sMTRhXzFwOD47CisKKwkJdG91Y2hzY3JlZW4tc2l6ZS14ID0g
PDEwODA+OworCQl0b3VjaHNjcmVlbi1zaXplLXkgPSA8MjE2MD47CisJfTsKIH07CiAKICZtZHNz
X2RzaTAgewpkaWZmIC0tZ2l0IGEvYXJjaC9hcm02NC9ib290L2R0cy9xY29tL3NkbTg0NS1nb29n
bGUtY29tbW9uLmR0c2kgYi9hcmNoL2FybTY0L2Jvb3QvZHRzL3Fjb20vc2RtODQ1LWdvb2dsZS1j
b21tb24uZHRzaQppbmRleCAzYzk2NTZiODhiNjk2Li5hNzA2ZWZlYzFiMTBlIDEwMDY0NAotLS0g
YS9hcmNoL2FybTY0L2Jvb3QvZHRzL3Fjb20vc2RtODQ1LWdvb2dsZS1jb21tb24uZHRzaQorKysg
Yi9hcmNoL2FybTY0L2Jvb3QvZHRzL3Fjb20vc2RtODQ1LWdvb2dsZS1jb21tb24uZHRzaQpAQCAt
NTIzLDE4ICs1MjMsMjcgQEAgZmlybXdhcmUtcGlucyB7CiAKIAl9OwogCi0JdG91Y2hzY3JlZW5f
cmVzZXQ6IHRzLXJlc2V0LXN0YXRlIHsKLQkJcGlucyA9ICJncGlvOTkiOwotCQlmdW5jdGlvbiA9
ICJncGlvIjsKLQkJZHJpdmUtc3RyZW5ndGggPSA8OD47Ci0JCWJpYXMtcHVsbC11cDsKLQl9Owor
CXRvdWNoc2NyZWVuX2RlZmF1bHQ6IHRvdWNoc2NyZWVuLWRlZmF1bHQtc3RhdGUgeworCQlyZXNl
dC1waW5zIHsKKwkJCXBpbnMgPSAiZ3Bpbzk5IjsKKwkJCWZ1bmN0aW9uID0gImdwaW8iOworCQkJ
ZHJpdmUtc3RyZW5ndGggPSA8OD47CisJCQliaWFzLXB1bGwtdXA7CisJCX07CisKKwkJaXJxLXBp
bnMgeworCQkJcGlucyA9ICJncGlvMTI1IjsKKwkJCWZ1bmN0aW9uID0gImdwaW8iOworCQkJZHJp
dmUtc3RyZW5ndGggPSA8Mj47CisJCQliaWFzLWRpc2FibGU7CisJCX07CiAKLQl0b3VjaHNjcmVl
bl9waW5zOiB0cy1waW5zLWdwaW8tc3RhdGUgewotCQlwaW5zID0gImdwaW8xMjUiOwotCQlmdW5j
dGlvbiA9ICJncGlvIjsKLQkJZHJpdmUtc3RyZW5ndGggPSA8Mj47Ci0JCWJpYXMtZGlzYWJsZTsK
KwkJc3dpdGNoLXBpbnMgeworCQkJcGlucyA9ICJncGlvMTM2IjsKKwkJCWZ1bmN0aW9uID0gImdw
aW8iOworCQkJZHJpdmUtc3RyZW5ndGggPSA8Mj47CisJCQliaWFzLWRpc2FibGU7CisJCX07CiAJ
fTsKIH07CiAKCi0tIAoyLjUzLjAKCg==
