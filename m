Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796163770;
	b=tYkSisII5tuGApzLPyc2pnzqnCbaKYuMoqccibt35qmHDDyODezIORuT3baO2csQs6Zw
	 xywCdbLkidPeXbNpAlFEmNrsSqc2OuiCAW2OMU7IHuvN8e4WZkZRGxmPR/4chxAX3P8qW
	 5dL04207iP/4Bdx8cOSeeCPK64rDej7eATQ14pEfiYbJu2W8CWgLxf0rGxS/bqnzDZZvD
	 3UK853wJAe0JRUMCJv35YPV0Fr03rXWbYyzyK2kf45rwo3sgzVQtJmMQWYX0nyEvL0qv7
	 pYDj60ta8gp67dPSHHVB2PcLVw0RMIQhcIqgshsGRjuI4YVbMAVwlnLNECkrhw8zQNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163770;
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
	bh=vkpgpFaDVE/cw3gEV6JLFAzPdkym4GsXT7Lxd288u8g=;
	b=2ynNC4lTCTUd2lAJyDsZmO2D7dj85jwzUP6E+wG9nzkh3F3FBbKNSEaB4A8lpQ1v47M9
	 vef0g9R6ekVGPkWyUuGIwxnQgXuiKIMtwzTtpVvgrIAo1AfMrp13tw3kjDNY1NQHAOLyj
	 0B4esMOYPXLJdcOw5ResBWBQhpfBuMKGj5L5h1mffRrFz5VJWukOUoiYtyB1eHSl5c2Ty
	 8+FrXM+gGsA9rrvKJrLF2Ht1xzq4OM9oMKtxM5at7QJoWjtbdsEUAPofaWLNIz3SDSwsN
	 KG31Jr7gef2Kxi7dO4vtroMq3gLtkS2Jw1wLGPaxuLD2GIe4IiQ6Gz0jLItMC/nOTuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.it;
	spf=pass smtp.mailfrom=hotmail.it;
	dkim=pass header.d=HOTMAIL.IT header.i=@HOTMAIL.IT header.a=rsa-sha256 header.s=selector1 header.b=uAvVsjJr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.28
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazolkn19011028.outbound.protection.outlook.com [52.103.33.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 335C9606A31A;
	Tue,  1 Dec 2026 22:22:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 335C9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=HOTMAIL.IT header.i=@HOTMAIL.IT header.a=rsa-sha256 header.s=selector1 header.b=uAvVsjJr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bXvxJcm7is0GWbt/Wjczg9KHLlGHl0Lmht/GDPFbl2e9iBv+ATBxAZyCHSwsc86uTNXJJtMt8pA7FN1O/lBeFgm24VeMz7DtI/N15AZkLjQbmNOb9IhOu05vgf0soQKtxIJFVULlKAA3MI85TtPX55dX/FFipl7J9pc3HMlogp4h41WFRpvXD0OfUIdTobLX7rwE+NbiSP0FD4MOc+rnpkQb1BUK5ESFDeOGBuIqzBPlEDIRu/O+5kbjWWJKmmEiWsRulrsXje8Xqqehhfrya9q2U0RpYFItZ0IAVOjuCe1BRz7dctipVWRtNzwHoY0IqYQTUi5FHzDyUATjhnjPig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vkpgpFaDVE/cw3gEV6JLFAzPdkym4GsXT7Lxd288u8g=;
 b=i7hxmhvJfLZoGcQzVkaBzBYz6teCOjq0hcNki3q1AuiiEZlGTL6Whpv1IqpmK0UYledIvKz820VLqTqknVyfo5FdxXfNDhHzrpCAGrAiz9B5dnOxKy+ekCrUxZ1AGywwV9lqc+il3LfK15ZNdgMbcThfZIh/vW/T47UveeNZ5AiofKIjlfvesprw0L3Xra4PuG9SQjzRE9K8mcGwVilY5evsrwmyBAhm1UVaZ/4OGtNeyuK1nd4rnPPRtnZiBoPqbscPcwwlY8qMwr0zPy+vfHtUjOgPqBrrpmMdZlldpR/Oi1IFSYeiDvNzLkqUKjO8KwML0uCGTRG2LZkqweJ5CA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=HOTMAIL.IT;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vkpgpFaDVE/cw3gEV6JLFAzPdkym4GsXT7Lxd288u8g=;
 b=uAvVsjJrdwjdY74YttF7N51VEU/Dn2nzIH6d+dzSHolinBGbD4bzLab1v1q8puqEhXzxWmqb3e6y8vaLffuv9nCHr3VAuSRx7FPpI0Jzt7YJwrPun2l0fT8GlzLsw/JMYsqkKbUveC/mlsy9j4GIAnXpvFr0rALM3TvxX1wUlJZFGeRdDSQ0MxX+NSLGGAETbcifJksrofo1XM8eClyYUDvLnN9PHwM6aOJYG87zP6NO4dml9pNlmDDUsuJWfcBVyT4hT1ptLa+ADRWjPGEiPZ55fMEihGBGayuTi/mdW4P6FiCE2QjZItwiJzawIEjJm0ZYyWZlGd3+HxO5axh/ow==
Received: from PRAP251MB0706.EURP251.PROD.OUTLOOK.COM (2603:10a6:102:294::21)
 by PAXP251MB0334.EURP251.PROD.OUTLOOK.COM (2603:10a6:102:20b::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 22:22:47 +0000
Received: from PRAP251MB0706.EURP251.PROD.OUTLOOK.COM
 ([fe80::830d:4c6d:e6b7:769f]) by PRAP251MB0706.EURP251.PROD.OUTLOOK.COM
 ([fe80::830d:4c6d:e6b7:769f%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 22:22:47 +0000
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
Subject: [PATCH 3/5] Input: s6sy761 - Add mode-switch support
Thread-Topic: [PATCH 3/5] Input: s6sy761 - Add mode-switch support
Thread-Index: AQHdgeJ+DmVtQERILkOmztxTyjOKdg==
Date: Tue, 1 Dec 2026 22:22:47 +0000
Message-ID: <20261201-crosshatch_touchscreen-v1-3-1bea3e2ecaaf@hotmail.it>
References: <20261201-crosshatch_touchscreen-v1-0-1bea3e2ecaaf@hotmail.it>
In-Reply-To: <20261201-crosshatch_touchscreen-v1-0-1bea3e2ecaaf@hotmail.it>
Accept-Language: it-IT, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PRAP251MB0706:EE_|PAXP251MB0334:EE_
x-ms-office365-filtering-correlation-id: 41e24967-f95b-4f66-245f-08df4ff9a0d4
x-microsoft-antispam:
 BCL:0;ARA:14566002|55001999006|24021099003|41001999006|37011999003|4140399003|25010399006|39105399006|25031999004|31061999003|38102599003|8060799015|8062599012|19110799012|22121099003|15080799012|40105399003|102099032|3412199025|440099028|1710799026;
x-microsoft-antispam-message-info:
 =?utf-8?B?OEFTNUREYlhRSDNHenJEWkpRWTIzazUxUnYyUDFuTGdzajIwL0ZLYmx4M1Uz?=
 =?utf-8?B?cUQzRkh6NXhQckxUTWJyK0tNSWdWOTVBRXJKcThjOGViY2xlaWREM3RrMkVo?=
 =?utf-8?B?dVprVk14dmZYd2c1Rnh2b2xUMHFzbzZaeXlJUkZKOG9GbjNVL216ZHJBMGFM?=
 =?utf-8?B?UlZRZzU3ZVBLU0s2TjJ2MFpESnF0L2Z5bGtwakpOUk84aFN3Zi9pUHVzNGIr?=
 =?utf-8?B?bXM4NVRPWnJuVWZzK1FwUXdUTzNGd3BCU1pGeG1Bd3BkZERzM3pvMTVFTnRj?=
 =?utf-8?B?aWJWWXBnTmVxeHFMenhOSUkwZHNYN28zczF3SGRNZmY2RnRiOGlRbTMza3da?=
 =?utf-8?B?NWlsS1JobkFhZ3NuVGgwOWIxM0paTVJHUXlJU2d0c2QxVVZFR3R1d1JnV1JR?=
 =?utf-8?B?L1c0ME5TV0YrWlNSQzZPSEtqSjFJYStWNEZoeUMvMEJCSEQ3NjR6eDE3czJM?=
 =?utf-8?B?RnYyWEFicERqOXZ4Uy9BVlQ4SUJKMlAxK1Y1QnozTnJHMDY2c2d1M2MyUlMz?=
 =?utf-8?B?MDQ2ckJRdzRRUGVoYmk2S01EdnF0ck81TjROU2RicnRVWTlKL1RQMFAyMnJz?=
 =?utf-8?B?cGZCWWNIR3VPMEhmdDI4K3VBdUMwQnJXbHRhVlFhM3JEeTlSdmp3d2E4eWR6?=
 =?utf-8?B?REYxWXZRelJKdVBvNDRWdFRSSGxOK3JNQ0o1MmwxRU5YUVVyU2JZQktoTmcx?=
 =?utf-8?B?OWJKVjR4Nm14UjY1a1JUK1FlbkFrbFREZmVZTzExOWRhYXdYZnZySWpDVlJU?=
 =?utf-8?B?WVB1dnZkaFZpTlhONVdZRzd6b01DQmJxczZLRkRaR1FicEpFNHlzUkkwREJL?=
 =?utf-8?B?WFBJZWdUOUttWHQvaDg2SjlnWFhUL2p5OUxXMFQ0dm0wU2NrVWlRR2xUbVpV?=
 =?utf-8?B?U29yWlI4N3B0VndBYWFNVzZtTEc1aVhHVTRIeHl3ejhodXc1YXUzWlVOY2pt?=
 =?utf-8?B?M3hXbHlCR1RWTC9xL05PcmE0UVp4ZGNTTnovTFNjSDRIYlkzdGdnc1ZKY0gr?=
 =?utf-8?B?Z253Wjd0KzVqY3BtdUdUNUM4MFZXekpvWW5uN0hsdmE4OXNqMytMRlE0V1lB?=
 =?utf-8?B?SW5zZnQ3TlJxazJEY2dKQnVwTW8zMC9oMUxsR0VvM1RkSlJvdlh6Z0ZBTENK?=
 =?utf-8?B?Q0tnVzkzUGlCSkcrakhQTENRc2YrL0ttT1ZhYlhXVDU1ejRYSTQydmhGMHJu?=
 =?utf-8?B?cUY2NGhWenRuNTBsN1M0aWpLR2M1WDBvOG93R3lLMGttVkd0NitrMDdnaEJn?=
 =?utf-8?B?MkpnOThFVlY4OTgvcmZ3WVpHcjBwZWJyV1dHTXc0QWExZGpkTjdGUVJ4ak56?=
 =?utf-8?B?VFdkSnc5S2kwbjhWTGZkWFE0WExqUzFrRDM4YWZMVEovbytsTHBMZTArN0FN?=
 =?utf-8?B?R3h0cC9XMG9NdHpUTTF1MjErVmo2NXp5S0hQc3pFZWtTbnhmalJBV1VXajQx?=
 =?utf-8?B?UklRTkJHMUdDcDlPdHVDQkg3SWgyczhncXN4cnlnZ0hXSzZqSW5uQmNwdk5y?=
 =?utf-8?B?d1dHd1JOaVhDZ0lJcUZJY3BSS256RldaWW1mek0zQzgzQSt2aytCSmtkcU4w?=
 =?utf-8?B?Nnc2UT09?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?UlMwK3NXNEx0RHVuWjJhYXBCUWpEdjVrd0tKSGZ5c1UxMS95dHFNcTY2V1ZV?=
 =?utf-8?B?THhJWEFsN3RHTExaVVU3dlhFR2FTa2xMSHJyTmN6OU1GYTRTc1JpMWJ3NTVx?=
 =?utf-8?B?RzJFR0pibGk1cDRkdUlxem16YXE2UnBNc3EyVk9wblRpOVZJWm5JWDNrWWZk?=
 =?utf-8?B?aFlHbUVPS3RLdDZSV3I3QTkwRm9VUHNSOXhBcStkU2MyYTN0bVloRnkrUDBt?=
 =?utf-8?B?alZObHJaZ0FuSXl1UHRKOFRmNDBod0EzRWQ0TCtxdW1RcDZ6RjlTaS9QNHFW?=
 =?utf-8?B?WnZ6MXI2dDMrQ0RsSjRVYXNhVWFFZmRuMUt1Qm91SW5tRnpFc21jckRKdUY1?=
 =?utf-8?B?WXE3M0FhYVhBdUNnUzk2NlhZWkplQmEzc1Q3ZXVRR1ZCS0Vnd1lTdXdibHA5?=
 =?utf-8?B?RXRpUmxlMTEwYXVIWXV0WEVKMVVaTlREU1hPSCt6RGtiN1NuQzNleWFiQ3Fy?=
 =?utf-8?B?UnA2NXYydUFxaTF4MWovY1NmSDByalFqUXdVbXBPR2JYWDhFUEhFdUpwaFp0?=
 =?utf-8?B?RkY3dFFvR1FVZjUreU1LL1FnZExRNzdMUFpiaWtzaTFKa285UEhRenpjWXRY?=
 =?utf-8?B?WjJqQTBtNjZXSVdZQzNZQXU3SmJDLzlpN1VWbVByNGhETmpCblp1LzZFb1hV?=
 =?utf-8?B?RHpGbnRISGNTSnZVemo0SG55QkxJcmlTb1ErcjFrVWp0cm9ZQ1FDSklqekh4?=
 =?utf-8?B?TlQwNlpSZzlRK2FabFZBNHBHS0RIY1ZJYXZLR0FESmRmZnZ5d0ZjS3V5ZllR?=
 =?utf-8?B?RWxwSk1nbWJhSnJwaDlHekFnTnBlMVhXNzgvUGtnQXM4S0JidjJxZDBwL3pF?=
 =?utf-8?B?M21OMVlNV21HVFdsZTVlZDJ5R25qc2FTSzN0aWNTNmlWci81L2Y0VU1IcHVx?=
 =?utf-8?B?ZEs3SGRCRVIveHk1a3JyeVRpbGNicFJvd0VQUE9QYU9XZkJ5RUY3YUp5NHFa?=
 =?utf-8?B?UjVmL2xYV0ppbk9uaTUvc3diT29xN0piSk1WZVZuaS9QUzVtWHB2L0RZZks5?=
 =?utf-8?B?MFgyK1lWREgwZ3pWUVpBbERJRDI2RTFwei95SHFuWVB3RDVEalVicjZFMUFR?=
 =?utf-8?B?eTNNZFZxZzBaSXFLTmhvZENjeHg2RTIwcHkyTi9UL0VZNW01aFROTmJ0Nk5U?=
 =?utf-8?B?dTY0VGJrdjdFWU5meWQ2MURVcGdTb280SllzZmZYdmpFSTZjOU5SVERXZmZD?=
 =?utf-8?B?WjExMGZJUVJYTmRvck5nUFBzN3dMdGppSkF5NXplV3N0clcvL2FPQWdEeTlJ?=
 =?utf-8?B?azV3VUtHMnUyQnA4ZmxHYnYzSkx4V0twdDNjbHdKRXVwbHYrQm11WmFlR3Mz?=
 =?utf-8?B?azhXemh4b09kYjdiOG13cjBWdGxUNm1TSWhzek1vc0hPNzd4U0poMHNPUTNu?=
 =?utf-8?B?TGFRemdKS0doSFVtMTVDQjVxcU1VN1VYU0t5Yko4WWVrWkxDZDdyQnlEOUp6?=
 =?utf-8?B?ZVJMU3JxSzFHSlVTS01tNGo0aFlPaDZ4djJoUEdDR1NjbmtGbXJNOTF5aUlO?=
 =?utf-8?B?dlU1TUphWWFkOWM2cy9na1hMbEJsd3RJekMvVThSU1hYaDJoTThJdzY1ODlN?=
 =?utf-8?B?c2kzZUtaaUx0YlYzZmJBZzBsbE1ZWmZVcUFGbURqbmMvVGxnRU5sK29yZWVp?=
 =?utf-8?B?dU9oR2JxRC9tbUd4N0JaVkJialZ6Rk05bGpBTzFIUUl4TVd3dFFZbFhncy9P?=
 =?utf-8?B?NlZzNFYrb00rdlJ4a2wxd0l2UU1SUGpBSXZGN0hMVzNDT0RjNU1BSFY1cDJn?=
 =?utf-8?B?UWFXTGdQY01VS0Q1aEtnTm44Q3dXZE9QMU02ZVBjS0g5TjE1K3FZSU5UK1F2?=
 =?utf-8?B?R0dmYklSSy9mbC9YenJ6SUJ4Y1dSUUxiTnJMbEhjWVJHZXhZcGtPR0NIbkFs?=
 =?utf-8?Q?1x1l76vm2x8X9?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <90CF623A8BCE5942AB7E7328C80A4A58@EURP251.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 41e24967-f95b-4f66-245f-08df4ff9a0d4
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 22:22:47.2680
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXP251MB0334

T24gdGhlIFBpeGVsIDMgWEwgdGhlIHRvdWNoIEkyQyBidXMgY2FuIGJlIGRyaXZlbiBlaXRoZXIg
YnkgdGhlIEFQIG9yCmJ5IHRoZSBTTFBJIHNlbnNvciBEU1AsIHNlbGVjdGVkIGJ5IGEgR1BJTy4g
VGFrZSB0aGUgb3B0aW9uYWwKIm1vZGUtc3dpdGNoLWdwaW9zIiBsaW5lIGFuZCBhc3NlcnQgaXQg
YXQgcHJvYmUsIGJlZm9yZSB0aGUgZmlyc3QgSTJDCmFjY2Vzcywgc28gdGhlIEFQIG93bnMgdGhl
IGJ1cy4gSGFuZGluZyB0aGUgYnVzIGJhY2sgdG8gdGhlIFNMUEkgZm9yCmxvdy1wb3dlciB0b3Vj
aCBpcyBub3Qgc3VwcG9ydGVkLgoKU3VnZ2VzdGVkLWJ5OiBEYXZpZCBIZWlkZWxiZXJnIDxkYXZp
ZEBpeGl0LmN6PgpTaWduZWQtb2ZmLWJ5OiBNYXJjbyBNYXR0aW9sbyA8bWFyY28ubWF0dGlvbG9A
aG90bWFpbC5pdD4KLS0tCiBkcml2ZXJzL2lucHV0L3RvdWNoc2NyZWVuL3M2c3k3NjEuYyB8IDEx
ICsrKysrKysrKysrCiAxIGZpbGUgY2hhbmdlZCwgMTEgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdp
dCBhL2RyaXZlcnMvaW5wdXQvdG91Y2hzY3JlZW4vczZzeTc2MS5jIGIvZHJpdmVycy9pbnB1dC90
b3VjaHNjcmVlbi9zNnN5NzYxLmMKaW5kZXggNTk3MmEzMTk0YTdkYy4uN2YyNzMwZTMwNjk5OSAx
MDA2NDQKLS0tIGEvZHJpdmVycy9pbnB1dC90b3VjaHNjcmVlbi9zNnN5NzYxLmMKKysrIGIvZHJp
dmVycy9pbnB1dC90b3VjaHNjcmVlbi9zNnN5NzYxLmMKQEAgLTQwNyw2ICs0MDcsNyBAQCBzdGF0
aWMgdm9pZCBzNnN5NzYxX3Bvd2VyX29mZih2b2lkICpkYXRhKQogc3RhdGljIGludCBzNnN5NzYx
X3Byb2JlKHN0cnVjdCBpMmNfY2xpZW50ICpjbGllbnQpCiB7CiAJc3RydWN0IHM2c3k3NjFfZGF0
YSAqc2RhdGE7CisJc3RydWN0IGdwaW9fZGVzYyAqZ3Bpb2Q7CiAJdW5zaWduZWQgaW50IG1heF94
LCBtYXhfeTsKIAlpbnQgZXJyOwogCkBAIC00MzYsNiArNDM3LDE2IEBAIHN0YXRpYyBpbnQgczZz
eTc2MV9wcm9iZShzdHJ1Y3QgaTJjX2NsaWVudCAqY2xpZW50KQogCQlyZXR1cm4gZGV2X2Vycl9w
cm9iZSgmY2xpZW50LT5kZXYsIFBUUl9FUlIoc2RhdGEtPnJlc2V0X2dwaW8pLAogCQkJCSAgICAg
IkZhaWxlZCB0byBnZXQgcmVzZXQgR1BJT1xuIik7CiAKKwkvKgorCSAqIFNvbWUgYm9hcmRzIHNo
YXJlIHRoZSB0b3VjaCBJMkMgYnVzIGJldHdlZW4gdGhlIEFQIGFuZCB0aGUgU0xQSQorCSAqIHNl
bnNvciBEU1A7IG1ha2UgdGhlIEFQIHRoZSBidXMgbWFzdGVyIGJlZm9yZSB0YWxraW5nIHRvIHRo
ZSBjaGlwLgorCSAqLworCWdwaW9kID0gZGV2bV9ncGlvZF9nZXRfb3B0aW9uYWwoJmNsaWVudC0+
ZGV2LCAibW9kZS1zd2l0Y2giLAorCQkJCQlHUElPRF9PVVRfSElHSCk7CisJaWYgKElTX0VSUihn
cGlvZCkpCisJCXJldHVybiBkZXZfZXJyX3Byb2JlKCZjbGllbnQtPmRldiwgUFRSX0VSUihncGlv
ZCksCisJCQkJICAgICAiRmFpbGVkIHRvIGdldCBtb2RlLXN3aXRjaCBHUElPXG4iKTsKKwogCWVy
ciA9IGRldm1fYWRkX2FjdGlvbl9vcl9yZXNldCgmY2xpZW50LT5kZXYsIHM2c3k3NjFfcG93ZXJf
b2ZmLCBzZGF0YSk7CiAJaWYgKGVycikKIAkJcmV0dXJuIGVycjsKCi0tIAoyLjUzLjAKCg==
