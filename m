Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796242869;
	b=wgEInPvVfp/5IYXnl4vCLkGIjtGHqj/4d2fww5xD4LT1KLQJapGIfQgBAQjFdFCd+/1g
	 tugE7fPYFcZXPPhdXldojqNxUvgkZJo/gl+lJTHG8Z+7gJsXGmDX/ThbP8xK59z8KRf5D
	 J43fEDXAep7iBOanNJX1UlH2hC6jXLXgzKn3rgk3P7YAdCCiYLtokkidewe4TpsCFaVAB
	 zaY5y5uNLTzZHZ4DfB1zJVEkzxE18DJ2yDizFpVHTIp27uOUzEDJkou1i9ceA3/J4Y/EC
	 LKVlXDhUiJVWzkEPtBgxRfLrj0w7dsKziauJURgRscBQEPjf6rh0TfGP2/GMR1C1hBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242869;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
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
	b=jptJSd4mvCRT0jNCko1OVJRhxOE8ONTqpuHxyRkmC7N470ePn9VgawDa5Es1B90+nCpP
	 r1TNsdUjK49sBDS6M3ygMcLTndcIWasXdZEsFMpFonUDxUHrgXb4wgoOEoO05GMzQ584p
	 5lfzR5RNtkyinqI4CuaaynOvB/c8P+La7EYoWny6THVkgWg8zs2qOHCVQxP5xQXUMawxi
	 henAIrCaUXyt+qECc/WCluGa0VawD1CSkCcq7vI4XX3i5+Xfsh5+z8pugaFYvzFQxpzRl
	 /7buPKGu2JqAxMCeXNr2pl/u2mEbu9AzSVU82brUA+buOHXNdejTmTRX9o4z0cVljxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.it;
	spf=pass smtp.mailfrom=hotmail.it;
	dkim=pass header.d=HOTMAIL.IT header.i=@HOTMAIL.IT header.a=rsa-sha256 header.s=selector1 header.b=bqvca87I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.8
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazolkn19012008.outbound.protection.outlook.com [52.103.32.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0528F606A322;
	Wed,  2 Dec 2026 20:21:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0528F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=HOTMAIL.IT header.i=@HOTMAIL.IT header.a=rsa-sha256 header.s=selector1 header.b=bqvca87I
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sNKZDqUX89b6auZ3/QVmpas33pVX1Dlu0Sk/Q9ypiXumMPn/HhKHjzPa50gY/besXxA4AJGVcYp14OkqGAflGI9SFYzts7VWH5/biQpcO5KzYZQ7Ha8Dr5zGu/M/9qObtrhn1aS62OMIt9VpQOLedpZ4PWZHZLNtHF0kFHXMO+2BJp312ozrtcEPB4TItpeRmtRa9md5/yPVWCUbks9PKkcI3X9lMJgC39nAoMqORZX2al8bAWzrbJp4TG6eeUwKBLmdyqb/XqOXaeUfM+N6CIPsPbpfC7qTXnAqPXhrIKDvtGV4Kwx/Qy10ea5orcl5qAB7Us/GsfqPHAeIio5Nhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uh1zzW1DevJRG3qxWNgHDGOyTmzPGrKzzVmVaTvNvlg=;
 b=ZszvH5D462hRGkFqBUiOUU+YANPs7DCYUG0rF6UKxStXDXRnVVZi81MsgWYoZ3GIMOyGxliRNl66OsYj61MJTP1PK4biSwIPSpNy4Lyotn1zh0F9VzLQ3ApZMmbnxqIBcGfRCkzLpswFMf3OPf+7cj/sAht76ycwA34SxPbzxFvOoSVkn78roFIN84mYQmoPh8Y5zj6Fk41qLKFfKoXSDa5mvtmBRhyI7c0Xwj7OId8Ee6tNDgVO+9kFQh9V1aVg6YPBG0ePWW3JeIBaaUHcxq9gRk8Qxtqf9OqvurjYAcV9dFLeebrG9FJfufe0SsEXAbRl13/3UPiVqdle1py06A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=HOTMAIL.IT;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uh1zzW1DevJRG3qxWNgHDGOyTmzPGrKzzVmVaTvNvlg=;
 b=bqvca87I9CKTgLGAInBvgNfMRRFnh1suUyEV7zv6dxOw6t+5SWQgRrYmmc5nfRGexDAs1vCXporws9Zn9vXBk/XvuDjp1UIXdTTWrTZGP6M7aeB8l6N0ZcYhGg4Kxsr81xuAbbhMPVXMnrc3C1AXmO4Q+/Cn/YzqO34PKdvo1yQEEjHkeJ9mZuU2t5+gaF15E9UmZhtbEkUsbhEAceCIR/702wAC18cUUaFrz1Ek+foLObt3zVIjwsiLLBdQeg0CURM0VwSFHL8RQPr4xWJhCWgECWZ/9u4iO9ac1ZiwDNFJX4Xij2x5V7hwCJ/8FLbW7X2hQ2oNUyMKjsmfeR3Y2A==
Received: from PRAP251MB0706.EURP251.PROD.OUTLOOK.COM (2603:10a6:102:294::21)
 by GV2P251MB825368.EURP251.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 2 Dec
 2026 20:21:05 +0000
Received: from PRAP251MB0706.EURP251.PROD.OUTLOOK.COM
 ([fe80::830d:4c6d:e6b7:769f]) by PRAP251MB0706.EURP251.PROD.OUTLOOK.COM
 ([fe80::830d:4c6d:e6b7:769f%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 20:21:05 +0000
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
Subject: [PATCH RESEND 4/5] arm64: dts: qcom: sdm845-google: Group touchscreen
 pins, add mode-switch pin
Thread-Topic: [PATCH RESEND 4/5] arm64: dts: qcom: sdm845-google: Group
 touchscreen pins, add mode-switch pin
Thread-Index: AQHdgpqo0dg0mqrIXEWTshjt16Q4BA==
Date: Wed, 2 Dec 2026 20:21:05 +0000
Message-ID: <20261202-crosshatch_touchscreen-v1-4-bb7b5d83ca76@hotmail.it>
References: <20261202-crosshatch_touchscreen-v1-0-bb7b5d83ca76@hotmail.it>
In-Reply-To: <20261202-crosshatch_touchscreen-v1-0-bb7b5d83ca76@hotmail.it>
Accept-Language: it-IT, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: PRAP251MB0706:EE_|GV2P251MB825368:EE_
x-ms-publictraffictype: Email
client-request-id: a8fe06f8-c7f8-4f05-80f3-dcd5bb301e57
request-id: bb0011d2-a27a-4bee-4f88-08df50b1cb05
x-ms-office365-filtering-correlation-id: bb0011d2-a27a-4bee-4f88-08df50b1cb05
x-microsoft-antispam:
 BCL:0;ARA:14566002|51005399006|25031999004|15080799012|55001999006|37011999003|24021099003|38102599003|31061999003|19110799012|8060799015|8062599012|25010399006|440099028|3412199025|102099032|40105399003|1710799026;
x-microsoft-antispam-message-info:
 =?utf-8?B?S2x2QldJb0JlNWFJRFdJTnRvU01HUWVmTEV6QWpubVZxRVQydDlJRGFkeDFU?=
 =?utf-8?B?K0pHa3RlV2pOQ1NCdFJ6angrR1M2eXFHU0VFWDg3T1VsanNIbEdzTk5SelN5?=
 =?utf-8?B?SkNwOG9UMWg1UFVOQ05zU0o2ays4WlcyVWZ1YXlkc3Raa0dZbG1ZbFQ4VEFm?=
 =?utf-8?B?Z293aTl4b2lwSjNQdWdLWE1UbG0zNDdIeDlmMGJUTW80c254UkFZc2thK3F0?=
 =?utf-8?B?L2JWa2lHejVRUFJOVlRYT0VGYjdCaytyV2lJUHRNNm0zNTFFL0FXR00xYjB5?=
 =?utf-8?B?QmIzMndIQ05pWUc1aGZNZk92OGlmSm1CWldHd3F3c1ZDQmRuRlVjY2FwTkQ5?=
 =?utf-8?B?bURRcVMydzdyd0VkREwrMU1iVFdlRVlWMzVjS0pnaGZBKzQ0T0tDbVZ5WHNI?=
 =?utf-8?B?ZGFTWWdpNTl4a0tFRnRuQXFVNVdjZC9aeFk5OEtpTUh5bXZYMy9zNTB1OWRJ?=
 =?utf-8?B?WWZvZStkR0RwU1N2RndvY0llQ2p0WTF5K202ck1UTXBpVzkwbGxEaVl4cDJW?=
 =?utf-8?B?d1QwcVBiSlNYUTVKNWRHUjArMHdZeHZLdzc3ZlNzckNQcFJOc2hnU0pGNkN4?=
 =?utf-8?B?Mm5SNy9NN3Y0NmtQcTlhdE5PODdxRlhzNXdHRUlTZDFwRWNnYkJ1WWF0RE10?=
 =?utf-8?B?Z2xIUXZSZlRJSVMrYlZSTlRNeUdsclJsU2Y3MitRR2xwTEdIRFFpSWFSZkR2?=
 =?utf-8?B?ZG5jZ1BtRXRPa25DN3pVTmJ0MmFGZTlBMjJVQnNtcTZ3QmRERzZxM1pQVHZN?=
 =?utf-8?B?RFhjbURlVWViVlRvQnUvdlhwbnlhUVdONWR3bzNxcG5DQ3pPK3VYTlp4dnBB?=
 =?utf-8?B?bzdnY09zSzE5bFBXL1hnenNvWjM1aHlPc29Gck80NTFaSlQ4N2s5VjdJQUZZ?=
 =?utf-8?B?cUQrNjFsbDNTZXBwU0g5V3MwUmJPS0xWL01nbXA3YTk1djlmS2ZrZDZTM1Y4?=
 =?utf-8?B?RjNuZ0RmSTBJcXFad0hxRmV6ekFURGpTOG53TGc1Y2Z3TFJxTnVsNUY1OXov?=
 =?utf-8?B?TGdaeVErRk9wMEVqMmVIVmR1SWJISVhQVnV3Q05VU05PWGppTTRkOEQ2Yk01?=
 =?utf-8?B?SjMwYnkyZ2FmVlZoLy9YUHpCMVdlZmdLV1E1Tk44bk9DOFBMd0pKOW0rRDZY?=
 =?utf-8?B?MW9sakZEY0JGRWRYRndGcWtUOGd1NVRPenExS29GRktCMjR4VVlZalV0SHJu?=
 =?utf-8?B?OFExQmdNTE1pRzFhdWJ2bTR0TFhBYmhnNXAxUnFVMVYrUHZ2bFFzNW5PUFJT?=
 =?utf-8?B?M2dOWHVjUUtsNUtjVU96Vk5WcElLVndydzYxYTBYU2dLR2dsdlFqWi95dG9T?=
 =?utf-8?B?Q1lnZTRQTGxQNTZqQjhIV0RLOEZXeXRHR0RyRUl2ajVDZ0twWEZ4VkM5RXFu?=
 =?utf-8?B?SjVmR2hScFdiVzhWR3Z6NnBTcHBCc09KMHdramR6WXhSVFdONU1WZElqL0pM?=
 =?utf-8?B?aUYrOGlTNHAzY2hUR25qQ3VqeVNrVURkVFFMSnF3PT0=?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?cDRJR1djcnBlZ3FpY0NzZkV3aGQyalUwaHJHVm8yTEdLRzM2S0ljRWM0OGJB?=
 =?utf-8?B?Q0JUMG53ZzFBOVBYSGpTbDlUdU9CaFZoOUtiQVdERVBnMHRBSFBLcjFJZmxJ?=
 =?utf-8?B?UVk1dXlwYlNqWnQzcGhGdko1NG9TSFlMVVlxMDd6V0FnMXJSSDF2QitjNXBR?=
 =?utf-8?B?aXBwZ1RIMms1NlRFSlpVb1JrUzVrUk1NWXdaUmdkQ1QzMjVFczJtVk1YS0pV?=
 =?utf-8?B?OXpzZDJmNlJIYWxHSWd2QVhtOWh2VzRpblg2SnhuMytIeUIvT1NFekgzR0Jk?=
 =?utf-8?B?Y0FmM0J6TGxlTExNcyt4US9haWVOV0tveXByTUJHSnZEQ2owOFE0Ylh1VWhL?=
 =?utf-8?B?K0FWN1R5c2JMMjZhRVlKZWY4R3FsN3g0dGxzUEdyTk1tSjhLcjJnVE9OY3N3?=
 =?utf-8?B?MUQ1VGtxSFBKUmhnMGJCRXQ4bGRJVjdOcmpwR3h2N3ZzeEUrSjgrTzB0K01Q?=
 =?utf-8?B?MmRjalFDYzhYVlpGSndvcWxvTFJwRmRzR0VKamVPcWFpdmNrTnVKeGJ6dFVj?=
 =?utf-8?B?VllWclgzQVpBc1ZJb2IzekR2NC92ZE9xdW1tT1FXVVBtdjNXZ2FMa0FKTVZZ?=
 =?utf-8?B?bVh5RlJaMlMrNDJuSlREL2ZpWUdCeFg1c0ZxZ0hoVUJrWnZOMUtsQytuSUl4?=
 =?utf-8?B?QW5rZ2s2SENsVWdTZjJHbWxEWEtUb1MzcjI5NWZETFBSRXo2ZWtPTENNQ0hR?=
 =?utf-8?B?Nm9keHRLaDNIU1FjbldOYW9hTDRvWGxSRi9lT1h4YUh6WitZYURMQWhySHBX?=
 =?utf-8?B?bXJVRS9Id2t6eUJUK1FNNWVQOFpoL0pJQmNRKzhSVTNnQjdua1JlR3JzNUJ6?=
 =?utf-8?B?cFF2WEhMMnE5WC9DWUVqOHZ2bGVzUFVGM3NpZ283NU9WNlY1RTBqbEI2WHFV?=
 =?utf-8?B?Z1hxNlJZbFE4K0xYTS9YSHJCN3o1eVVVYk54Vno5NWZaNlBpWmlVWFJxWkFM?=
 =?utf-8?B?QlhrUEQ2b0Q1ZmhnZXpaUWx2TlNxTE80bDV3bS9wRDJFNVRRbDRTSndHZFcr?=
 =?utf-8?B?KzZtNTlZc2lYa0tkSTVNYit3UEs3bk8xYktmRHNHSzRhaFEyNUE4bFRKYzl0?=
 =?utf-8?B?NUtmTTZnMFZObHpHaXlsblBrbGt6LzdVZkdhZ3VpTkxTaDEyT0RyaG9nWXB2?=
 =?utf-8?B?MEFJYUszZDV3SGg0Tmt6ZGQvcTRYaytGSk9Zdlo3OW1YTUFuWisxS1FQODFO?=
 =?utf-8?B?bXBYNGllZkoybTZSWEk2Z2xaMWVIVk9yOGpUSzF0bU52UHpJU0R3b2xJVWhI?=
 =?utf-8?B?UDN3aDRiLzVTMCtacC8vVi9uWStGTnFUME1BUTJEektQdjBpZmI2YndPRnNy?=
 =?utf-8?B?YllEYTJGb3FKTHAvaTE5REJ6REtNeTE1ZSs5NG9kR1RzSXc2c2hYUWhsdWpG?=
 =?utf-8?B?VTFxMXdSc1FNZnFuR2xoNndiNDZMbFpKWmsxY1V3Z1B6Y2tEZjc3RTdFSE5C?=
 =?utf-8?B?eDZ4Uk9odXdCWkdVV1dTNGk3a09hb1YvRnlvYmJKVklaMER3Rmt2eFRrNmFk?=
 =?utf-8?B?WUtMWVRGYnR0VTNJQ2tEdDBHTkcxVkQwTnNNWDlybVNma0s1cEJGZk9xZWNt?=
 =?utf-8?B?bTJpWFZ4UVU1ZzVUa0d6K2ZMbnllTlo1ZXZpdFJSMGhyTnRKYUpvbTNTQzVw?=
 =?utf-8?B?UHZPQTR1ank0ak1sL0h3QjVKcnRUMDdsSHpodCtvTGtSNFhDL3dLNzZRWGw1?=
 =?utf-8?B?RWdzVjNBRTZiZ2lER1RuWkJTUHF1LzdaUWZySFdZbSttdk83VFc3ck84YVpY?=
 =?utf-8?B?enJvK1ZMNEF1ZkZRemxCTjYwSStaTmxLREt2ZnhuNXJEMW1lbzFsSm1FR1Nv?=
 =?utf-8?B?OWJWQnBRRG5oK2ZVeGdYdE1vOEY5d2Npa052MCtWMGY3WUtnSFk1R3Vid3Vl?=
 =?utf-8?Q?bBkR8kNat1BDf?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <8762086C68FA5F4AA5B9FC10A23DBE2D@EURP251.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: bb0011d2-a27a-4bee-4f88-08df50b1cb05
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 20:21:05.4892
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2P251MB825368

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
