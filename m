Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797310435;
	b=MuK665nl35pQLCTvphKh+WV/q6L6Laf5MJUoQ5krIh96BvIDGp7yFb1nzk2TG1ph7BEX
	 F9ezkzGsHxmd22sySaIa1WAmRFc9XyptQzAT6iqntPaIztuv4QOd1kFtRks2BNjKyPVwG
	 SnfE5QxzuC8Qfc+XSiokAuH0p9+fZToJiQJZQ8buVetzRFhYTMsH/c6qbjSgPx0bbkres
	 ONLyhkHwoOMeEzhComN5AhCOHM7SGRSwn7v2jKoTUMMsHhdvmDCTPsNxDaPON5jHAqzkM
	 74ocQxwXsdSMverbRwmdUnc0cEWW3uCrA632CI9MOvK2b+sNZhMF0eZTZ3XQzvrJgLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797310435;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ES/t0dG/hzKVn7aT9g7MFc2ClUQBhdU37r7mS/xteaA=;
	b=y9FXzolR79CtkijZYqbmzAxFBekLaqupLefbPtv+0leOfosslUznDXgecpdHL8XH3g+K
	 4RIi1+3MfMpJ9+rfM0eqs1ASTHSRP1iJcc/LVtm4f/Up7iGG1QhiSthuuWCfkPTLsNJmk
	 DXpN6tpff+Xgvzt/hPI1/3mBRYSvRuAXD8WhqZAhcSVn/skQde/og7ow70tXnnUB2jDmQ
	 ViGNgS8z7Oolk0fV/ahln16YWr5kqgrTfcxlmDCSUOVFg8abY8wR9+NwA+hMzpBr/mW4H
	 Yq0y/OKBeJ9NuoWTzhOV9PUNpvJYlGs7DKw4LSBXfDCXIED0+GrAR+qH1K4FLMtGPQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=JWS2aJ6S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.34
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azolkn19010034.outbound.protection.outlook.com [52.103.10.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA84606A31D;
	Tue, 15 Dec 2026 04:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACA84606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=JWS2aJ6S
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KBNSDWS5ruo+LhV2sMREVxCGy12u4spxUL2VO/ec26b1OjC0u+xGWtQPVWWVfPlJjTNqLEUjaX3oKTPhQaunGrN0aeGwyQuPWESdeA2Z7b2t/GWIcjBAhbnWeuI6FrggYW8ECfdMcd5sDoCLmsXSMZIEyQZLF5mpfCp5owmBbONXrDFGuGzlZscqiHg16/PsyT4NrL0o+bTvW+866GOBfvoMPViOiH7TpbjoZpgh3WWwdivYlc648FBlyyA1snKZJu8pp33S97tvAeBi77kQEEuRiY1yZoToz+VmlTcU2s3yVKI4V3iYo0JAsYwLsrh+nzatwAdxdlEv2kBufhprUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ES/t0dG/hzKVn7aT9g7MFc2ClUQBhdU37r7mS/xteaA=;
 b=MVlQsfEH/XUbFiIQJT3Jj0cKaWWg57GK/p0xzAPk0QrCb4YvHO7eY/oSS4x2wb/1PUekYy6+6RMkKkewKS+AZpVZpsAqgbhp6KP50hZCbTQgGEt2Sg5pbO/wRLUhiy9JByvlTURo6+G11fFKHJXWUb4I4xe+W0Pd3GA4uwQYLCTSi0NE4sGRwxeyDelWYjwOXVDsrJzVi2n7xmZn3R/rxy5eC94rMI0BbvC/wRXaE84/rp0nWBAtfsCMUIpHS/vTQfLZTyl32n/Daw0iuo0q3hU31nkONpXnCgEqCGaDqHtKNec1jA76QI88F8A2tQHCD5Fmo1C98vmwiAaSAvyyKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ES/t0dG/hzKVn7aT9g7MFc2ClUQBhdU37r7mS/xteaA=;
 b=JWS2aJ6SchfS2nkqzFgioRhtk2LPNAyCCtnTjbSocfkh7a733fjMEL8HDa5JTIalzgA/Nk0PYvsfbVHD//mio5gmap/CWuE793gMkL3FYHZAdP6ajX5R9hNCs3oHiLZC3/XwDGnaxeEthQM6wHkhkJQLgYMvZwGXut4YJ7EtGyGitK9vN80F7OusY5S9wE8URiCzOfbNt0JVlRIKJhi2H27hN5cAf5/f6l5DZMf9uIVd3mrWbagLZZFDocaFMehAz2YMhJnw97F9ZmGC7QvD1cXM3yKLwB7sASukq1dPZSvUqEWBt6NBjU9qAnaxKsbIoiMcEipYtXZet01kbFK6LA==
Received: from MN2PR02MB6863.namprd02.prod.outlook.com (2603:10b6:208:1d7::20)
 by DSAPR02MB414637.namprd02.prod.outlook.com (2603:10b6:8:518::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 04:53:52 +0000
Received: from MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53]) by MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53%4]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 04:53:52 +0000
From: Michael Kelley <mhklinux@outlook.com>
To: Jiri Kosina <jikos@kernel.org>, Lee Jones <lee@kernel.org>
CC: "bpf@vger.kernel.org" <bpf@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	=?iso-8859-2?Q?Barnab=E1s_P=F5cze?= <pobrn@protonmail.com>,
	=?iso-8859-2?Q?Beno=EEt_Sevens?= <bsevens@google.com>,
	=?iso-8859-2?Q?Filipe_La=EDns?= <lains@riseup.net>, "He, Bo"
	<bo.he@intel.com>, "K. Y. Srinivasan" <kys@microsoft.com>, "Zhang, Jun"
	<jun.zhang@intel.com>, "vojtech@ucw.cz" <vojtech@ucw.cz>, Andreas Gal
	<gal@cs.uni-magdeburg.de>, Andy Shevchenko <andriy.shevchenko@intel.com>,
	Bastien Nocera <hadess@hadess.net>, Benjamin Tissoires <bentiss@kernel.org>,
	Charles Wang <charles.goodix@gmail.com>, Dexuan Cui <decui@microsoft.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Haiyang Zhang
	<haiyangz@microsoft.com>, Jason Gerecke <jason.gerecke@wacom.com>, Jiangshan
 Yi <yijiangshan@kylinos.cn>, Jonathan Cameron <jic23@kernel.org>,
	"linux-hyperv@vger.kernel.org" <linux-hyperv@vger.kernel.org>,
	"linux-i2c@vger.kernel.org" <linux-i2c@vger.kernel.org>,
	"linux-iio@vger.kernel.org" <linux-iio@vger.kernel.org>,
	"linux-input@vger.kernel.org" <linux-input@vger.kernel.org>, Lopez Casado
	<nlopezcasad@logitech.com>, Marcel Holtmann <marcel@holtmann.org>, Michael
 Bommarito <michael.bommarito@gmail.com>, Michael Haboustak
	<mike-@cinci.rr.com>, Ping Cheng <ping.cheng@wacom.com>, Rishi Gupta
	<gupt21@gmail.com>, Roderick Colenbrander <roderick.colenbrander@sony.com>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, Stefan Achatz
	<erazor_de@users.sourceforge.net>, Vojtech Pavlik <vojtech@suse.cz>, Wei Liu
	<wei.liu@kernel.org>, Zhang Lixu <lixu.zhang@intel.com>
Subject: RE: [RESEND v2 00/10] HID: Fix race conditions, UAFs, and bounds bugs
Thread-Topic: [RESEND v2 00/10] HID: Fix race conditions, UAFs, and bounds
 bugs
Thread-Index: AQJjQU478XLUJxXCGEdY8Ld8+nPP3AHaxEBrtkNFekA=
Date: Tue, 15 Dec 2026 04:53:52 +0000
Message-ID:
 <MN2PR02MB6863980ED9AD96808E768043D45F2@MN2PR02MB6863.namprd02.prod.outlook.com>
References: <20261210201714.3623433-1-lee@kernel.org>
 <6no0r010-5794-467p-n4r9-08p1459q8o75@xreary.bet>
In-Reply-To: <6no0r010-5794-467p-n4r9-08p1459q8o75@xreary.bet>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN2PR02MB6863:EE_|DSAPR02MB414637:EE_
x-ms-office365-filtering-correlation-id: 13c000bf-f686-4454-cb40-08df5a676a84
x-microsoft-antispam:
 BCL:0;ARA:14566002|15080799012|37011999003|4140399003|24021099003|25010399006|19110799012|8060799015|8062599012|31061999003|16041099003|13091999003|4302099013|440099028|3412199025|102099032|1602099012|41105399003|10035399007|53005399003|40105399003;
x-microsoft-antispam-message-info:
 =?iso-8859-2?Q?lWELEBfKthwb5+SCRtZQFho8o8pud60JNcxML9SrFSYg3uio4Up5pW00Pf?=
 =?iso-8859-2?Q?1LEA4y0cOwYIu5erWqLGty5AcaY9u6PVeRzWIRyre9BOJJde+9st2Tbe+w?=
 =?iso-8859-2?Q?CUkqS0KxJLN3o2TOCNlVXs0BovXELOYLDkCJConMZNFBlIiTECuX58FH4S?=
 =?iso-8859-2?Q?27Q+6cpUB6cikx4JbDkNw9xDys52E93YVEgOaDCiY/bcY2cqQqbi3ae87f?=
 =?iso-8859-2?Q?6w9J3PGO8uq8cXzgNE52HYkTyUPGRwUfCkNzPORNyjKIUyhsp2+oMjPK04?=
 =?iso-8859-2?Q?gNuivD1TUW/B1IoiMItA4Ok8+ny6tfz777XWM0Gdnfq6ezFk5fqAa7ybHf?=
 =?iso-8859-2?Q?iO+DS2so3Ne62GwIVT/dLisL4TUHKhe3tlBbJH/u9luyjTX9hOyCncagJc?=
 =?iso-8859-2?Q?6YDvFAJWXa8m47ktQZqDjgv0XGDbL+bfBJbvS+RWX14CH0TOU+EsC2heUr?=
 =?iso-8859-2?Q?MfxUWWvw9urYuzt4iOevEGnOtpnXmImIqrRB2bqmaJWL55cBkX3CkIR2y4?=
 =?iso-8859-2?Q?NZvp8hDVkbAmb4KXYO8WqB9sRs+mDLHue99Egf6SBq5GROjfJ4ED7JVGbK?=
 =?iso-8859-2?Q?uRBKW+rYlIRBH15DYUKaKX7Dqtgwda9+O/CQtIXwnraReiIEmpcny4V/g5?=
 =?iso-8859-2?Q?0r8jNbE2ndK/MsAQGMqWnKWUxMtLJzcUkWKx/m4la9Nke4URGWN4DjMKRs?=
 =?iso-8859-2?Q?0GjKkPF1MHTVW7HnHKXVAz/1NBRfwO1Vi1CFiw3vkCJoNIOWrghka8s4G3?=
 =?iso-8859-2?Q?ZwqswX3aH7GT+Pr9GJbnGqI9s16WGDON0t6ffaI0FYhLCqKjyzLBVPyCMT?=
 =?iso-8859-2?Q?8e+WQ9mBIWQmRVy0bS8gpLjkldf6aRCVLDEN73i262wfYUBKF1bjpFDR5E?=
 =?iso-8859-2?Q?UlasIxtr11aZ8NKeBp+INfBtGVXq16bkXozUB75id2p894k52eN+GjJKTF?=
 =?iso-8859-2?Q?wHGu6UpzRD1QvU1R2r6joPrhb/VSKtt304K3w2jg59Xg1b5v42k8+ocVW6?=
 =?iso-8859-2?Q?UFrPX3ZHFeyoH3plR7f/ifD3ZlfwB/s19UHSqZtg+mx1n0yGy/C7aZxgMj?=
 =?iso-8859-2?Q?wQ9LGWTlGo76AGCDsT5E5VdQYtlNv9yYOaOQt6rr/8shIyKraUuFeV99Uk?=
 =?iso-8859-2?Q?dVXpCucJUTY0DG6GXlBQqhrZW8W+8=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-2?Q?BjUCCB+Wt3wNDCkyfivLfgoSUSmqNEanRSO7xWu/LoHy8TW2usfHP0mjpD?=
 =?iso-8859-2?Q?zHOFCFIc1yFjqyIUUpxcDZB6QaxVoGO13kYCgZHAbXbTLqV4+QY2FWdl8f?=
 =?iso-8859-2?Q?Ok4+JXtcFV4UtWvKTIgYipblZZPdnYWjbQej6kdw7FT8ymmm264d6OhFUn?=
 =?iso-8859-2?Q?jK9UpVcUDCFbnXylSmmyU88z1IZhsYRdJcPBHSHHjbxurFq5OTIN1J6gbb?=
 =?iso-8859-2?Q?L2xgkbhXY4cTIRRvZ1RzQ4M4W7/22LXbggEv9fD6b9SKVyDpDVtLGmh7vt?=
 =?iso-8859-2?Q?kb8PTDC/De99uJ83lmb5U3zcYPdXtxNFJ5VjY4r6SKk1LlfiipWZU+ROuq?=
 =?iso-8859-2?Q?Mia5cd+pdi4d9JpsUFHbambNlqarzPj8zGbWOquU68Tcjz6Vzlc5V3ljqz?=
 =?iso-8859-2?Q?i1rl8BgX7XFkjFJ6VC8sYRA5UlzU1R5hRab5js6ZhcIw102hNeEpX4yrlb?=
 =?iso-8859-2?Q?HDPhIy1l0aelxi6VQs7JbPrXzftPrZ+5Oz65RG9V8Fv1Ji/+myTW4M5GiG?=
 =?iso-8859-2?Q?iz3jE0L6Xi5/zfVALR0qvXWBZ12nfLbPQJsO8MVxM4Dlmp6qTTgekRtfEW?=
 =?iso-8859-2?Q?f152NNiwa41BXrpQ+fg3IGtlIGVjVxXCTAKqFh8WvmmSr2pVcUsdnYNwwg?=
 =?iso-8859-2?Q?mxwdRtIRHYhblIuEEh4+B5MFUzb3LYrzkwAevAHxqQGtOgb2aOl4IdPWbY?=
 =?iso-8859-2?Q?+QosOPF9k0PKZzHnN5gF7ft3zf82rbFnaPyH3tpaViSGGFc13DbK3pAiQZ?=
 =?iso-8859-2?Q?tR2P5djZim+c4MBtjGimtmnm8M1ujb3BO1D8Ab64HAPn8t5GNZEuKkPI5z?=
 =?iso-8859-2?Q?h4XDS5TJZIFXlcnFHIivpLXTQviyU2lp2IB70RA6TY6nm3t8/DFK/FI07p?=
 =?iso-8859-2?Q?U7pye0Ov70iP8f+fgc6QKlK+TX71/v6ymaXaLu0Qp/UV5dILsqnTMz5CER?=
 =?iso-8859-2?Q?rOkO56zhbRAb+cTSdMQo5OdbvNAjxRN0GiRjMYWYjeE+0Y/xGMoPIgWiVg?=
 =?iso-8859-2?Q?tuNrGqeb+yTiDS5pn63Xw7vER9OlpazBRg62rbtcgHeLaxTXRLKz+ZaoyK?=
 =?iso-8859-2?Q?mvYg1PrS2uXtKEG59sHV5N0eGbM5M8EMT9Gf/6QyZjFvE7adeWX8hf0nxt?=
 =?iso-8859-2?Q?8LrBfAe5NfGmaQ6z7ZvoO2Kl7PWqBAxLcL6I0NX8ITSovvgH8W8PkE9adB?=
 =?iso-8859-2?Q?EY2uq5FUJxxIGEAOwrjyUIc1AClnMjiXxjWSkEoJHkJNToJr/Q5bh8uLDB?=
 =?iso-8859-2?Q?iu6d1O3HzzlkvCBzyW7irZf/pgMcJ7XH8FoBzU3y9RBjmeXpoZOG2gndvJ?=
 =?iso-8859-2?Q?3CppYGXxX9YQJIRBjjKtjGdXNd+Bi0gy6kT1Doxn71dnvuT35zLk+oTW7u?=
 =?iso-8859-2?Q?e1PXaUxXJXLf+co156TPRw1mWyr/koQ3PNgSsGuPqNS6IuceaaFNQ=3D?=
Content-Type: text/plain; charset="iso-8859-2"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN2PR02MB6863.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 13c000bf-f686-4454-cb40-08df5a676a84
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 04:53:52.4580
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSAPR02MB414637

From: Jiri Kosina <jikos@kernel.org> Sent: Monday, December 14, 2026 12:10 =
PM
>=20
> On Thu, 10 Dec 2026, Lee Jones wrote:
>=20
> > These issues were reported by Sashiko.
> >
> > Resending v2 after two weeks on the list, rebased cleanly onto
> > linux-next with all previously collected Reviewed-by and Tested-by tags
> > preserved.
>=20
> Now in hid.git#for-7.4/upstream-fixes, thanks.

At least for Patch 6 of the series, which is for the Hyper-V HID,=20
hid.git#for-7.4/upstream-fixes has v2 of Lee's patch series, not
the v3 that he posted yesterday (Sunday) morning U.S. Pacific
time.  See [1]. The v3 version of Patch 6 has some additional
changes that I requested, and Lee's version notes indicate
changes in Patch 1 of the series as well.

Michael

[1] https://lore.kernel.org/lkml/20261213170910.3500930-1-lee@kernel.org/

>=20
> --
> Jiri Kosina
> SUSE Labs
>=20

