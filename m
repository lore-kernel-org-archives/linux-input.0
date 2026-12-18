Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.20.82
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797604430;
	b=PqiSSXO9cpwZSVAl65x7Bjd5jqDnh3b3k/SsLbqvvA05tHHMleGv00XI701sw3c7Xnnw
	 riZovBrNtKwAdqV436FrXTkyJgVscgVAU2a+NHWDuPaDydJzI22+B3m/+yifhsCmu5/c+
	 63pknRnF7K1miTdUb5SR3MECrsTyzMPkRbLBP6rClpcj1gcGhH8jZMWH7IAanRfnveeOg
	 4KjRZq9Zs+fpERWfAJb2++EIxJZuIpfwozPH7CFGm53Ithl4aV1A9ebl2zrohQJduF3dy
	 wmdshuKoKpjYOz2mLtoZU6WTgNBoy0HAM+tgCTHaFtNyJycs/2zc0UofHlcSv104YVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604430;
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
	bh=PkSkDVkDQxPjmkE24KpM2OnH3/WoWiY5wwDkdRG0utU=;
	b=ApFe+rJCEoNnliVmqoNwo1Xm4t8bxJta8VlgXvse7wZlEKIinBgfMETtmTBqySov0cta
	 uoHC82BysoUtUME1Ogs2PEXv/MUVOP+Et2dxP4Wtv5WKyBH8iq6d9El5OdOYuWTuXeIK0
	 hbUrUbLVuADT0P1HIEatsVgkwQT3fqoQbXPLrD3rQWqksqRUtN9iQHidjVLPmH17clhDD
	 Sc0/hhXH2lqtppKaOSIulWn1CLzEft1/JyKibuDXIz5FYl2pj1Rd/o2381y/FKYnSJKh+
	 hdL1a5TC6duDRl81SD48rc9KscIh0+ssaFCKeSuWhKMCuBdNVmJ8uUeYJoAFG6zVyeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=BnXp46kW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.20.82
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazolkn19012082.outbound.protection.outlook.com [52.103.20.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19C39606A32D;
	Fri, 18 Dec 2026 14:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19C39606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=BnXp46kW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JyA5qyD6QSjpvsyhVgHQmM42TpSZY3sW58OfWDAk5m4E0yXXI1X9Ap3iocrB+7CvjjFVsJBxxt2l/guUHU9ogNey40PXcMRiWuCEL+nAAshW9O4u3amfg5NCFxZR60pNT4WNJDgU28Olq12ZNnLcARAPvjUnhVmgz2SN3fe7zAAtqU0VNPozxZ7E1WFV9XqNjh2F8GqTUyIsgYDgny3IwDQ/0l1dsSMu/P/hisybazT6KwOuYpGWu/iMSczne1k2o4vTZj6n+Cf3Vg2Mjf3m4+sarSzWw9jPFY9BEWBThO9Aq6va9NNaNIzeCUpV9db4SUFO2MKYxYmeY2Icsjo6Pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PkSkDVkDQxPjmkE24KpM2OnH3/WoWiY5wwDkdRG0utU=;
 b=EuyD/NiAEKqEmO7s3P5mCL1YPEBWO3/Vz0T+NxBjDcSdF+zZC3V9HkkkKT+Cb2lmSu+4bqIvFV8iDqZxKTZ51N2MfaJX1IYgqHfweTZhKuwa17tFFPr0tzQa3tO/HFdlHBhU8NTfXksK6Eepu4Zu6qNNHuX/zB/wbPCW/d8YhAKNVXVB0vEEFpzjlaRdTQyi+PZpfdfRursWU0BcxnVL9276bqaAi6JUCOsmqwQ4CSmkuXNuxhwLNWhaEb8os1at8xM0kgGZjmxoVEfDIotuFV4aj/Tjt+nz17QMN/y7i17FCNQWd7Hrq3HZrXKcV5HJA6RC3p56t2Dul0Qz0uPd3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PkSkDVkDQxPjmkE24KpM2OnH3/WoWiY5wwDkdRG0utU=;
 b=BnXp46kW67mVY/PYihjeheVBMh+0/xzY8eSe1FGJuTgvukkUxmDSD9Hdr271TTw34gYx+Dm9DXFWAX73fHrXnPviXn+K2yI57LJYBmvLq43ni7Ov1HQXkULKQ7Vd6o6WP6McL7JLYDXZzvnSWTAn/Hv9w+x1lpqbvitenPJvWczQBakXoNie0S/TfmTf2aI64W7sU5DL2/JO9W9xmMdOstBMqn1E5MA/ziLqJXdlbhpqbHbWPSGOTU9E4kUNumA9xc3qabixuzU3Uzun8362nRLxzM5f3DLnV4KthKTfQClrB9vUzbw9Z2Hr1LS+sZhUCVo62bdLXLIw4YTQ0fA0xg==
Received: from MN2PR02MB6863.namprd02.prod.outlook.com (2603:10b6:208:1d7::20)
 by PH0PR02MB8534.namprd02.prod.outlook.com (2603:10b6:510:10d::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 14:33:45 +0000
Received: from MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53]) by MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 14:33:45 +0000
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
Thread-Index: AQJjQU478XLUJxXCGEdY8Ld8+nPP3AHaxEBrtkNFekCABVqUUA==
Date: Fri, 18 Dec 2026 14:33:45 +0000
Message-ID:
 <MN2PR02MB6863519C41B97F4A23EBF6AED45C2@MN2PR02MB6863.namprd02.prod.outlook.com>
References: <20261210201714.3623433-1-lee@kernel.org>
 <6no0r010-5794-467p-n4r9-08p1459q8o75@xreary.bet>
 <MN2PR02MB6863980ED9AD96808E768043D45F2@MN2PR02MB6863.namprd02.prod.outlook.com>
In-Reply-To:
 <MN2PR02MB6863980ED9AD96808E768043D45F2@MN2PR02MB6863.namprd02.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN2PR02MB6863:EE_|PH0PR02MB8534:EE_
x-ms-office365-filtering-correlation-id: 05c67de5-f09b-4287-91ff-08df5d13ec28
x-microsoft-antispam:
 BCL:0;ARA:14566002|24021099003|51005399006|25010399006|31061999003|8062599012|8060799015|19110799012|13091999003|15080799012|37011999003|40105399003|1602099012|102099032|4302099013|3412199025|440099028|10035399007;
x-microsoft-antispam-message-info:
 =?iso-8859-2?Q?tgIowH9oaOQFo49DhSmwPUPMww65XJVaU/hThk79V/qABDdNUSpwBubIkK?=
 =?iso-8859-2?Q?ZXivXih3uY7Y5F1qosEo/+F5s1sQ+GoIoUoQhmQw1y7zM1P5o1TN+5ryVL?=
 =?iso-8859-2?Q?lIWo/M01BBJe9RjR+UrwXUfXW8+CW9cYtMzwkbOwoX6kbDPQWg03SkTd1X?=
 =?iso-8859-2?Q?3GGmStBgqLpWFJzAd4THHHvY4YSvfvX8IUUBQUCFBT5OjUnDDkH1jA11iJ?=
 =?iso-8859-2?Q?cA8CWXx9qzxQ3WBwg8qFNV32gh4vYtUrSZHiEWnhbqYB6PFVpVt9k6npI1?=
 =?iso-8859-2?Q?BAKfzTHvCTJRTORd4wklyKOfaYvoME8GovCRGotMv+Yc8fuDzyax2sb95z?=
 =?iso-8859-2?Q?gERDCvSCKiFpxyZQFeMpjEwzbTXeL6vqVymRF8Hbk6BoBxtgiitSJLl1ou?=
 =?iso-8859-2?Q?VtdWvh0y+fNxlFGhN/MowC/PrqyXLO6XJwtgMnGFHgHV8CdQuJSZ5Im8XJ?=
 =?iso-8859-2?Q?N+lnNIYSbsmMLut+6XtXrUbm/Ymypysr4gUstULXpQ3yK+qkyi7g78LPVv?=
 =?iso-8859-2?Q?wHLgbSvVRHGBebRiHf0lTZ4AZgJAUI0Co48QLFvWhDdWOEKHC4G8UNVFTq?=
 =?iso-8859-2?Q?k6M//xl063+fphnLK/RLxdwtbtddB8c7z6MSVJ7To+IASQqs1aKezDPixZ?=
 =?iso-8859-2?Q?adUoC84w63lmocFwZntfDY2pA4PTKOr6nnIdvIYsQ7FYK0seBrvmUFmTNh?=
 =?iso-8859-2?Q?CYTypPVUbjdf+mvL/AwY0jhCfb5dEam9yJJMZt54HYOLZKp+MBGQMLyp+w?=
 =?iso-8859-2?Q?BEmfX42JC5hcoeNEd/vKko45gx/DHkTTGHZq0S4H5bnIQ1hbBBR43q7WRE?=
 =?iso-8859-2?Q?urApLfmS38aNdZSqJP6O3wmp20lMHwgjAkr4XInJc7uGkbMYb/4BZdi/M6?=
 =?iso-8859-2?Q?zu56iIbiLYC5y6ynVIjAoyFvD40b/uY4iThf3qdR05Np1HmLEKP07OQeQ8?=
 =?iso-8859-2?Q?Rbej08Vckyvlugn6wJHZ8E7y+kJgyaWRRHykQLxU6mxRhrD7020iv+3x4P?=
 =?iso-8859-2?Q?kDUplB/Pr1nf+/aKs//s0hnXjWrccAL45S4uDQakYGk6n3MrK8D+6ESfn3?=
 =?iso-8859-2?Q?EjoYTPn5L7vE8fMSo/EM8vg=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-2?Q?WFs9f0R8ndo72e8gzhzKdb+53CnjYwhA3Cvmdm9CS90IM1clyY12NahScp?=
 =?iso-8859-2?Q?uhTQdVrKfPuCX11khHhtgWcYR/YSv2Rl2IPgR7vmhMRbWa0vKLN9iT+jdr?=
 =?iso-8859-2?Q?gd06WFX5YbbZngAGxyw6/4jJnh+6QH1iDRC6+k69sD4fg0I4atqjqlaVsW?=
 =?iso-8859-2?Q?I20g2V7rGwbORQi8vtWFz3iGrcGDxQpr1escpMik4PumcPilAcEgRGNHvQ?=
 =?iso-8859-2?Q?ZjjzETihpUdaG+vp3x5BR9hxdEfpy5wXQI4xH7qE/cFnIUk3hj3lAylzsy?=
 =?iso-8859-2?Q?g+F5qAK5GOkb1owjEu2zcaYymH9XvZRYo1zvM5Sf3Iz0nnuLyac9mRp5RU?=
 =?iso-8859-2?Q?xlN19oeRP4JAIl2fgaiaYdAtg/z++7gdtiW4iTsnxmC8yUZ3MBYvYgpw10?=
 =?iso-8859-2?Q?TtdVH5QRylN2YWJFZ58XLq3ZwFqKWvXrmH5ghDh/QRzDEZzTfFch9vBrsR?=
 =?iso-8859-2?Q?0dEts9pJrZgD/mgUQ7rcOyFJOffKQS+0XdXTMZJjvmyU2xx2ab7MofCEX6?=
 =?iso-8859-2?Q?qi5lSLwjqoN0Zze2t5sFKGn0nvNhzjiF4/XEv4tnaNDpETJn8LsZgNz3eF?=
 =?iso-8859-2?Q?Bh8xw2GEYQfEjrPgmiHZuLCZpG6HDRzbJg02c4DMqWks94T/S9SSyZ3DXv?=
 =?iso-8859-2?Q?S1igGWHDuqrv6tlFq6N5DazpTsv5AOSMWwwbAduBzm56EAzhib8V9wT6nf?=
 =?iso-8859-2?Q?PeGXplL4WedrsJcWqEhzZIfQzD5Y/tewDHufM0yAWadH3f7QqifvorWWma?=
 =?iso-8859-2?Q?+lLpEp4Czb/Hu1a7UqUaq3C5gL7w1uvthTqKykAOkeDwSs04LxA9tmG4mi?=
 =?iso-8859-2?Q?PNeMU0ayLXBdEvRz/ZZZ6OfptfOKYFJBbX3LuvBQXh5IgMO5fhGCOECoOi?=
 =?iso-8859-2?Q?2jmj7Tyo5F5UCKDd0rcqhcP/HGqfSBI/nkPVMBINM8G/P92e+DQlPFQ9AR?=
 =?iso-8859-2?Q?0v9GZAyphyHisVyyNtoOkKfa+qt2+MOzYulrz40gyqXMzQNJr2sZEEML54?=
 =?iso-8859-2?Q?6YBvPCtBMvC6hAtMIrNFj6hKtr4Ya9SSppkceAIDEO9+fzqJlT7FoYQM8v?=
 =?iso-8859-2?Q?Dxr1b8IVotde3dz26sLk0fo+UdcBzVzrLQ3XHaIsVCHGim5z/IQVuIlyTl?=
 =?iso-8859-2?Q?BP6g+PxK2gmHVzsf50PUj+Jy0u6WIiTOxUcWu93FEBMVwIugwZJ8VEndWR?=
 =?iso-8859-2?Q?rJnS4dhl+QLl5l031jDMhBixmn5U1/U7lF9PuyHTSZUZIL2DnuvyQ058yr?=
 =?iso-8859-2?Q?sNlEZyXLkJz0GgPwOI0VDUWpP4ZaXuxK4g6jBpGdheLbTWucXN2awcXBa9?=
 =?iso-8859-2?Q?M30qLUPyNL3Gj12GR3JkimkZcoItv7nIzXEZ++rgul/LWTEf8GnoB1bNca?=
 =?iso-8859-2?Q?UHQlM3zJp8Dys6n0g7/ug3+HYeu16fju8r8g92DybV0g5GZXh/Rsg=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 05c67de5-f09b-4287-91ff-08df5d13ec28
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 14:33:45.7024
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR02MB8534

From: Michael Kelley Sent: Monday, December 14, 2026 8:54 PM
>=20
> From: Jiri Kosina <jikos@kernel.org> Sent: Monday, December 14, 2026 12:1=
0 PM
> >
> > On Thu, 10 Dec 2026, Lee Jones wrote:
> >
> > > These issues were reported by Sashiko.
> > >
> > > Resending v2 after two weeks on the list, rebased cleanly onto
> > > linux-next with all previously collected Reviewed-by and Tested-by ta=
gs
> > > preserved.
> >
> > Now in hid.git#for-7.4/upstream-fixes, thanks.
>=20
> At least for Patch 6 of the series, which is for the Hyper-V HID,
> hid.git#for-7.4/upstream-fixes has v2 of Lee's patch series, not
> the v3 that he posted yesterday (Sunday) morning U.S. Pacific
> time.  See [1]. The v3 version of Patch 6 has some additional
> changes that I requested, and Lee's version notes indicate
> changes in Patch 1 of the series as well.

Ping on this. The wrong version of the patch series is now
appearing in linux-next. What's the plan for resolving?

Michael

>=20
> Michael
>=20
> [1] https://lore.kernel.org/lkml/20261213170910.3500930-1-lee@kernel.org/
>=20
> >
> > --
> > Jiri Kosina
> > SUSE Labs
> >

