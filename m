Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796884430;
	b=tPWdoam30MF11Nu2BNzpxnAyvkGPUrq6YohAzE7Ov8euRTiPUo4wl4fMGpNQOhLwH57r
	 j/V39x55miGyg2TZCL0mlb9z9pLUEANk/1oOFwIMwDriHI+4l2NT8OJ5Is0tyQkw+6SRg
	 I7EU4MyD7qo6XIRu9mIBs1Lu4VLwUWCjOOn/Jg8kK0WFChlmjOYokHgjvsuF2euy/lfJK
	 M3kQ24/4PFfsxpTGus1fFIUxApYdKJsFoJQIuuJcnC0OfNE+Gm/4wK4RwYPBfh/ZFja/V
	 wscPQHYrZw8lbXRo46HYKfYhtV16Gr0Zg/VviJQ119OYRByHCHmzyf9TgN4VKx+yqsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884430;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=sXM6iwMIBb74mbQcjG33BN2JUKduIiCcl0XEIP15O2g=;
	b=qepJIxD/pqthU2roVYtmXBs6vrpoKLDjCTOdJa7nTskKnhSNtAkUBHuDVgsmJP0t/FJg
	 HzlQv/el9LSoj8WfFMmjOmarUGdOWLL3J0b7rf9mt+B7XOF7KOE6MIk8JIuJJ+N2PMFvy
	 lEebo/hc8NR6lPyNCizwoXqFdWri0/cfVblPvszve1H9amCAGkxRlTfg8XxKIV0BMn3jF
	 QZpVkCouno3A3I7e/5zN362h0Y5nm1skYWLIATISahr3RJeZFfYHDVnVjum128zEhRD6r
	 ulAG/jhHL7e+lrdagztlBfvobVgKefgRg4FtGMyB72JNIwq48SF1J/2RAqmsAxP4zYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="CxD/RzhP";
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42B42606A31A;
	Thu, 10 Dec 2026 06:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42B42606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CxD/RzhP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796884429; x=1828420429;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=sXM6iwMIBb74mbQcjG33BN2JUKduIiCcl0XEIP15O2g=;
  b=CxD/RzhP2JEtg0+irjxLjamvErDlKpvAAIIiERhxIekSIyHys8cuH4Ja
   2hOtcDbelu725CGQZAcMdN52gSWAeiS0hVF2fqhOm5/tQcGikFFOHs9FT
   kwYOHDU/9UwjfRd6ffKcSS9SyUhvy76NLWcLGwMRQyO+IUOiduLx103ow
   SX6z61BljXTyNdeTYbrns12BWNAj04Gu7JyshVxlhhk1kQc4urxrM0+5h
   TynryYgs0/bZwh5S4IvbJDJD7bRWi4cKKugTWPnde++rduJObRlUzVj8v
   mOWzNStLKhWECX6ajk8sodTnqypjLFE2kafI82zk5umfzTAUYe2zZimT8
   g==;
X-CSE-ConnectionGUID: 8tIvEpJqRYKeJJePmW0T6A==
X-CSE-MsgGUID: IlvVC8hPQh2jJh92rtSOiA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5949333"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5949333"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 22:33:48 -0800
X-CSE-ConnectionGUID: kQGm3466SPS8Fc8KBg3bvw==
X-CSE-MsgGUID: mFzIcgmmRwu2J9KxIHaOxA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15618173"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 22:33:49 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 22:33:47 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 22:33:47 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.19) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 22:33:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EauQoXXB5Z/23FDMxvHOBhD/P2CwuEQIsYhH1coKLad/YuN0/z5CJE7Dlg92vsFY9bq3kKmyyK26BuWtyUp1g1hXWIMalKYFpijW9zcwfWOW7Q2Yn6rjAFk6mhl6Mg+MTqABVEXGjgaa6OY35iskIbG/GuRcAa2X9/T+VPVs3Zazc2RbRmP3Vfp/NHtWibotDTuSmAqDBFDtQjP3wA0hQ0JaC/zrzJLAwfy3ebDMa702gBpVyTZZYi8npsfQ4dRvdrkB/oUCw3DB6e6sZzKtUV2CW2NnBmb7LH3Ff7UnWltJ4jtfvjGbpxkG5Qt9OPdQv1sLZQXhZxOiG6gmJXiLAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sXM6iwMIBb74mbQcjG33BN2JUKduIiCcl0XEIP15O2g=;
 b=R5Z5luP0ltLS63Da8dvOgw3e8CS1EGHBj9FNd0IPIoXoz3mkRx/+LsqJzAidUZwt9cS3tKhySCidf+GXFqQCJcATC/jHJll+MNoUIlaUi2pmnaSHzDx9kySxQfvnnFAKpqBNhKGEw0JZjbUkqQq4hoLaSgSHDbj/RGEdGxLifkfcn1kw9H2KenbOnE/tOe/sVoxDVPxnwE1OE248tb9wnMAznlEkplUVMwGF9ZtAblaELUwtL9ni7LgxcmSVcLuBApH97P91ZebFm4cYCOIVf2qpDg6rStcvSBclIak9isXDQc270rSwuKK0AfIoumVZ96jaFW/yWFQvtr1yA0dN2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com (2603:10b6:a03:4e7::5)
 by DS6PR11MB989080.namprd11.prod.outlook.com (2603:10b6:8:46b::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 06:33:46 +0000
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5]) by SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5%6]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 06:33:46 +0000
From: "Xu, Even" <even.xu@intel.com>
To: Emfox Zhou <emfox@debian.org>, "Sun, Xinpeng" <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
CC: "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v11 3/6] HID: intel-thc-hid: intel-ipts: receive reports
Thread-Topic: [PATCH v11 3/6] HID: intel-thc-hid: intel-ipts: receive reports
Thread-Index: AQHdgsrEBWfgJpg3cUmtN0qqhstLjLdVx1EA
Date: Thu, 10 Dec 2026 06:33:46 +0000
Message-ID: <SJ0PR11MB7704492EF43264B9A3B28785F4542@SJ0PR11MB7704.namprd11.prod.outlook.com>
References: <cover.1796215044.git.emfox@debian.org>
 <20261203020433.2631656-3-emfox@debian.org>
In-Reply-To: <20261203020433.2631656-3-emfox@debian.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB7704:EE_|DS6PR11MB989080:EE_
x-ms-office365-filtering-correlation-id: 79426676-91b1-4316-829a-08df56878aeb
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|261022105027099003|261026140227099003|261021133027099003|38070700021|10067099003|261021123027099003|56012099006|261028144727099003|261102123227099003|261021135927099003|261009223027099003|261021130227099003|261026121527099003|261026135527099003|261026130827099003|261022113327099003|261021121427099003|261022075727099003|261022115727099003|18002099003|22082099003|11063799006|5023799004|4143699003|6133799003|3023799007;
x-microsoft-antispam-message-info: F8kf90A8ldq/MsvHlBDks6S2sXultnftYVg/ORJAnQ6trljtBAXuRr9Hv1MIMoz/TrowEge9cuKNaiG4kyHWLSOnO2OalPgQVY+Kd4tBqeeWAdgXMHbjtwixQXX3JjWCuqGv9Ivw7NadfsDk0lq6xz8/D+deRF8iict7yJV5fy51sgm0KTUXKMoCwuUKS/ASUp/K7bLZgvtqYNcWQHfCn99vpd7Aelb2LmJ2dtKleRyg5K3M5aq8XYGPZ0z4Ux1ibumRzm97NxiSC+NiJSiFAer4HV9meynQ8xcmzSgyf62mFpmPM1FxiWyTLtwJkXApFZZimRujvQ9k+gWZ6E+/BJQaLNqtnln01J1fBkPDT3u5Mde/5X8Yy97NKylH15/YwSvZ1WZ48r8gUYWt9kNq759k/8xw7Pk/U2qo7wPeG8C6FcwzW4czfuD+t8x52t48j1DjdgJxUIHE0Ndvj4p2SLJOnnmLaDUsjwV4CQSQKYEUAI9mOOOBjra5fKq+B9hz4yH3NMbWj5kXRnZhq10wvwmQpxjWjiMsF/8pQbEbw4APAJSHG8ud52uomvlzMTTD6IEySbCbsCJZcM8QKuZsPV+oUCYOQQhJamEE0e0kDjW1ZXTMvpVpYf2wQxUCRvI/KFhwuRHFzdeRmiSy7f5aV2zKOMRRM3urm7ZoJz1VNkC6wcBrSQMmcEI9ODUxE0JYkT1PNf0V+fOlaS6ZbJ1FLfdGdv7OHJ9cBMP93RV8XIk=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB7704.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(261022105027099003)(261026140227099003)(261021133027099003)(38070700021)(10067099003)(261021123027099003)(56012099006)(261028144727099003)(261102123227099003)(261021135927099003)(261009223027099003)(261021130227099003)(261026121527099003)(261026135527099003)(261026130827099003)(261022113327099003)(261021121427099003)(261022075727099003)(261022115727099003)(18002099003)(22082099003)(11063799006)(5023799004)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?R2102uHP/CC8R8eb0TIxbsgePi+qqN4FDVWOhcafnwkfSbAliLGVLKhN9QFc?=
 =?us-ascii?Q?eawP4f8nAsYzMDyTQafWc+C0GN+sJulPxBnqPWwoObdqt+xCE8ChuP86S1Dm?=
 =?us-ascii?Q?V7mQ4AylUKDDaicmsXi9HJnaYhexDwju40dZ1AHQbyloCtq2SSVOQaDubZZj?=
 =?us-ascii?Q?etZJCKAqYnoFvHZqm3EpYGVAPGo4K1D2CYxuUkq6KsxFvOpRPueOv/oYCGvD?=
 =?us-ascii?Q?RoZu1pkHj0seludl8OP4cDO+CaEIj9MT60ynAfQX7F4PLNKvlNorIR+HrJ3f?=
 =?us-ascii?Q?jORRmDq4yN2ySyuZDaR/13yMCvI/qDTQtPDl6DEAytUa2YHJVeHFz/Bak5X5?=
 =?us-ascii?Q?Y00+FwYxLWHAYr7p/GKXXMBjH5ouq4cV2DgCncnCsMzTomrfMCthMBWrZGuI?=
 =?us-ascii?Q?xeNIXQykedpC3IwRiFxp2icy8gyolzen+avuNFTrRyoRnWP7FQRbp40YhegL?=
 =?us-ascii?Q?fmvWowRAkwYM6bHsYPQg5eajWx7xaHBzMJBZd+LY3+iQYlRASVvVIoW4wMJu?=
 =?us-ascii?Q?fW1ONfUaY8azIC0myi07lL95LxVZaSLIHCYBBzzHwQLl2eJ1tQnOXv7ZrBho?=
 =?us-ascii?Q?h0J6QQByBiOUVyhJNdUdJk8wVkyMfGLWOLLXcJtaq0GfcpaRXXL5DtdhOShq?=
 =?us-ascii?Q?Vj7HkjKsJXAItMfRD3uDGGFhmChSDIW2nsu19LMxfcTjW3hkXtNI4eTx9Xqb?=
 =?us-ascii?Q?/Y6uriI45Kx0UKwWCZlenmXw/3uzWjH6zLE/m8ZBHYGKXgp7BWtrbwo+KaUa?=
 =?us-ascii?Q?rKCuReSlDsb5IiJT1j7pMCQDv6sD/s5skiHF4fu24/FA1wrBqiMBgvL1I9sT?=
 =?us-ascii?Q?+BpiVQX07HLxjJFmJqBmB5GqBZuyIFZx9rzlxWIYfLFMKUCLYQ5qEe4f/qh/?=
 =?us-ascii?Q?P0yWToZy2CAqFxY4xL0w2pHOcMbFEZui3f3wf0/qPW6IQ7XtMvs2FQnLaRzt?=
 =?us-ascii?Q?jv/8qEEMuGZ9K4hsUCURiO8fuVxbR3g9XkI7/Lz0V29NryTJ2KCVkuwDhkyR?=
 =?us-ascii?Q?Tv6Aai+mQypx9twRkB1eggaPaQExgKjkY/ZkJ156T8+8Ph0ODfM567gpVARj?=
 =?us-ascii?Q?MUFZppDF25usJp3L3gVa4SvmmFNl9gRH2xYYy4l4Y6HRf8p7LPThaaYCv0g0?=
 =?us-ascii?Q?9ipkkcT19qw4JsqCUbtTeRFvaCGMO26NtKuHrmsBBwakaiHF20RwouQLtQ4O?=
 =?us-ascii?Q?U6gi+ZXC47J/PD19Skoe9GHOvb9FSnJ+R95uj52JiuxH0RaKYhgWs8rYpKKN?=
 =?us-ascii?Q?TDdt5fwQA3Q7IiyZ8zMlDPpErtOqPLTnspLEeihjN5MkT4CeM8OQGgI1qyD4?=
 =?us-ascii?Q?bSUlxs2X1QCBxEjEtnSHTgpmbVV3igG/7mpkdLCmY82u8xmzHeOPkVbcHvPK?=
 =?us-ascii?Q?d2BLgwTacySjIlieSMeo1n6xDINTNf3TZ/C/9LsrSpsq0q8+txJmW5JjT4Uh?=
 =?us-ascii?Q?cEHzbXLw77qBLfeni397KXYbBQMDqfZwgIuKSFUl4ysu2Lk0fwxHtgsZBhYQ?=
 =?us-ascii?Q?pDRzM07FRO7B5lNRRxqqlAXnXKD3e5s+CvVGbjwvsPqSc1n5WenkIVt6PLTT?=
 =?us-ascii?Q?sEOo0f1qNMGrOo96yhN2AZIXr1VyQsOQNA4G4tDTNzihLdtq/U/EHU2KUVJP?=
 =?us-ascii?Q?bLp43aEH8dzLfBDRAmbFAu1R5318ck0LC6K8BUm1I9OBa/WrLRc2LnWX0hZh?=
 =?us-ascii?Q?MkJPBypuYsghtiOLZ/IIiCsv86RcTIsJiR/DN4sit2olTPnN?=
Content-Type: text/plain; charset="us-ascii"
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
X-Exchange-RoutingPolicyChecked: e9rV2hNE5t3rYd7raPDgH8OZCgn3iOLu+h2NYo1p2nNDvJ2UWkCxpvmh6iDLwyyEzSW4mBvBMYw/bcVs4yKSjCIIUcNMb7rIRB4hw7CBUadZJdEiaKU4BIX63jqN4OcLJo2r/iRZl7rtXTg9N7DikUROuzjawPymwtMzIyXaRTRnx8DCxBGEIfzLLTYw61Lqi94h8PVQfyuEegT/Qp+rAAhHOeZfZJUlGnNVDFVbcXH8Yzb8FxOB3S+UurW+gqkjmBVKG1k0ubQ6ad6IauTrD68LzjYufH0qthRdeOVVOapzSftCTcdaCgd6V71GbXjcOPDzL9dh8uKVlh3wHPC7kg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB7704.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 79426676-91b1-4316-829a-08df56878aeb
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 06:33:46.0637
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 7VxKfyNFT6qw/6XJ7NdhfnSQ1A/YxZZh3gTC3P25FPBFe2WdJfBnKr330AIj6svLa+UmFFlRC6TcCaJSIBSrrg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB989080
X-OriginatorOrg: intel.com



> -----Original Message-----
> From: Emfox Zhou <emfox@debian.org>
> Sent: Thursday, December 3, 2026 10:04 AM
> To: Xu, Even <even.xu@intel.com>; Sun, Xinpeng <xinpeng.sun@intel.com>; J=
iri
> Kosina <jikos@kernel.org>; Benjamin Tissoires <bentiss@kernel.org>
> Cc: linux-input@vger.kernel.org; linux-kernel@vger.kernel.org
> Subject: [PATCH v11 3/6] HID: intel-thc-hid: intel-ipts: receive reports
>=20
> Start the DMA engines and the port interrupt and carry frames in both
> directions: hand input reports to the HID device and keep descriptor and =
feature
> answers for the handshakes.  Transfer errors are recovered from a work it=
em.
>=20
> Signed-off-by: Emfox Zhou <emfox@debian.org>
> ---
>  .../intel-thc-hid/intel-ipts/ipts-protocol.c  | 467 +++++++++++++++++-
>  drivers/hid/intel-thc-hid/intel-ipts/ipts.h   |  83 ++++
>  .../hid/intel-thc-hid/intel-ipts/pci-ipts.c   |  52 ++
>  3 files changed, 600 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c b/drive=
rs/hid/intel-
> thc-hid/intel-ipts/ipts-protocol.c
> index 5d3d8d400..9ef4b3cfa 100644
> --- a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
> @@ -3,8 +3,15 @@
>   * Transport for THC ports in IPTS mode: plain SPI with a private framin=
g.
>   */
>=20
> +#include <linux/cleanup.h>
>  #include <linux/delay.h>
> +#include <linux/hid.h>
> +#include <linux/interrupt.h>
> +#include <linux/minmax.h>
> +#include <linux/sizes.h>
>  #include <linux/string.h>
> +#include <linux/unaligned.h>
> +#include <linux/workqueue.h>
>=20
>  #include "intel-thc-hw.h"
>  #include "ipts.h"
> @@ -15,9 +22,18 @@
>  /* Clock used until the controller has been read, the slowest known-good=
 one. */
>  #define THC_IPTS_BOOT_SPI_HZ		7812500
>=20
> +/* One page per PRD entry; a larger frame cannot be received. */
> +#define THC_IPTS_RX_MAX			(PRD_ENTRIES_NUM * SZ_4K)
> +
>  /* Time the controller needs after reset before it answers on the bus. *=
/
>  #define THC_IPTS_BOOT_MS		100
>=20
> +/*
> + * The core reports one cause per pass: allow a pass per cause and one
> +to
> + * confirm the status is drained.
> + */
> +#define THC_IPTS_IRQ_PASSES		(THC_UNKNOWN_INT + 1)
> +
>  static int thc_ipts_read_cfg(struct thc_ipts *idev)  {
>  	int ret, try;
> @@ -80,6 +96,411 @@ static int thc_ipts_touch_set(struct thc_ipts *idev, =
bool
> enable)
>  				 &touch);
>  }
>=20
> +/*
> + * Frames are built in @idev->tx_frame, so the lock is taken here
> +rather than
> + * by the callers: none of them may hold it across a wait.
> + */
> +int thc_ipts_send(struct thc_ipts *idev, u32 code, const void *data,
> +		  size_t len, unsigned int *seq)
> +{
> +	size_t padded =3D round_up(len, 4);
> +	u8 *frame =3D idev->tx_frame;
> +	int ret;
> +
> +	/*
> +	 * A request from the handler thread would wait for a completion only
> that
> +	 * thread delivers: refuse it.
> +	 */
> +	if (current =3D=3D READ_ONCE(idev->irq_thread))
> +		return -EBUSY;
> +
> +	guard(mutex)(&idev->tx_lock);
> +
> +	if (READ_ONCE(idev->stopping))
> +		return -ESHUTDOWN;
> +	/* A reset is queued or running: the write would only time out. */
> +	if (READ_ONCE(idev->recover_pending) || READ_ONCE(idev-
> >recovering))
> +		return -EAGAIN;
> +	/* No engine to write into: waiting for a reset would not help. */
> +	if (READ_ONCE(idev->state) < THC_IPTS_DMA)
> +		return -ENODEV;
> +	if (THC_IPTS_TX_HDR_SIZE + padded > idev->max_tx)
> +		return -EMSGSIZE;
> +
> +	put_unaligned_le32(code, frame);
> +	put_unaligned_le32((u32)len, frame + 4);
> +	memset(frame + THC_IPTS_TX_HDR_SIZE, 0, padded);
> +	if (len && data)
> +		memcpy(frame + THC_IPTS_TX_HDR_SIZE, data, len);
> +
> +	ret =3D thc_dma_write(idev->thc, frame, THC_IPTS_TX_HDR_SIZE +
> padded);
> +	/*
> +	 * Counted under the lock, so a reset that takes it afterwards drops th=
is
> +	 * frame.
> +	 */
> +	if (!ret && seq)
> +		*seq =3D READ_ONCE(idev->recover_seq);
> +
> +	return ret;
> +}
> +
> +static void thc_ipts_descriptor(struct thc_ipts *idev, const u8 *data,
> +				size_t len)
> +{
> +	/* One answer per request: a late reply must not overwrite it. */
> +	if (len <=3D THC_IPTS_DESC_PREAMBLE || READ_ONCE(idev->have_desc))
> +		return;
> +
> +	len =3D min(len - THC_IPTS_DESC_PREAMBLE, idev->max_rx);
> +	memcpy(idev->desc, data + THC_IPTS_DESC_PREAMBLE, len);
> +	idev->desc_len =3D len;
> +	/* The bytes and the length have to land before the flag is seen. */
> +	smp_store_release(&idev->have_desc, true);
> +	wake_up(&idev->wq);
> +}
> +
> +static void thc_ipts_feature(struct thc_ipts *idev, const u8 *data,
> +			     size_t len)
> +{
> +	if (!len)
> +		return;
> +
> +	/* Only a frame that arrives while a request is waiting is taken. */
> +	mutex_lock(&idev->feature_lock);
> +	if (!idev->feature_pending ||
> +	    (idev->feature_id && data[0] !=3D idev->feature_id)) {
> +		mutex_unlock(&idev->feature_lock);
> +		return;
> +	}
> +
> +	len =3D min(len, idev->max_rx);
> +	memcpy(idev->feature, data, len);
> +	idev->feature_len =3D len;
> +	WRITE_ONCE(idev->feature_done, true);
> +	mutex_unlock(&idev->feature_lock);
> +
> +	wake_up(&idev->wq);
> +}
> +
> +static void thc_ipts_handle_frame(struct thc_ipts *idev, size_t len) {
> +	const u8 *payload =3D idev->rx_frame + THC_IPTS_RX_HDR_SIZE;
> +	size_t capacity =3D idev->max_rx - THC_IPTS_RX_HDR_SIZE;
> +	u32 code, size;
> +
> +	if (len < THC_IPTS_RX_HDR_SIZE)
> +		return;
> +
> +	code =3D get_unaligned_le32(idev->rx_frame);
> +	/* The header may claim more than what actually arrived. */
> +	size =3D min_t(u32, get_unaligned_le32(idev->rx_frame + 4), capacity);
> +	size =3D min_t(u32, size, len - THC_IPTS_RX_HDR_SIZE);
> +
> +	switch (code) {
> +	case THC_IPTS_RX_INPUT: {
> +		struct hid_device *hdev =3D READ_ONCE(idev->hid);
> +
> +		if (hdev)
> +			hid_safe_input_report(hdev, HID_INPUT_REPORT,
> +					      (u8 *)payload, capacity, size, 1);
> +		break;
> +	}
> +	case THC_IPTS_RX_DESC:
> +		thc_ipts_descriptor(idev, payload, size);
> +		break;
> +	case THC_IPTS_RX_FEATURE:
> +		thc_ipts_feature(idev, payload, size);
> +		break;
> +	case THC_IPTS_RX_RESET:
> +		dev_warn(idev->dev, "controller asked for a reset\n");
> +		break;
> +	default:
> +		dev_dbg(idev->dev, "frame code %u, %u bytes\n", code, size);
> +		break;
> +	}
> +}
> +
> +static void thc_ipts_dma_stop(struct thc_ipts *idev) {
> +	/*
> +	 * A failed reset leaves the state below DMA with the tables still
> +	 * allocated.
> +	 */
> +	if (READ_ONCE(idev->state) >=3D THC_IPTS_CONFIG)
> +		thc_dma_unconfigure(idev->thc);
> +
> +	WRITE_ONCE(idev->state, THC_IPTS_CONFIG);
> +	thc_dma_release(idev->thc);
> +}
> +
> +static int thc_ipts_resize(struct thc_ipts *idev, u8 **buf, size_t *have=
,
> +			   size_t want)
> +{
> +	u8 *p;
> +
> +	if (*have >=3D want)
> +		return 0;
> +
> +	p =3D devm_krealloc(idev->dev, *buf, want, GFP_KERNEL);

If resize happens frequently, it's better to use normal alloc() not devm*, =
and do manually free().
Because devm* allocated memory will only be freed after idev->dev isn't ava=
ilable, it will occupy memory for long time.

> +	if (!p)
> +		return -ENOMEM;
> +
> +	*buf =3D p;
> +	*have =3D want;
> +
> +	return 0;
> +}
> +
> +static int thc_ipts_dma_start(struct thc_ipts *idev) {
> +	int ret;
> +
> +	/*
> +	 * The core refuses frames larger than the receive ring: fail here inst=
ead
> +	 * of in sgl_alloc().
> +	 */
> +	if (idev->max_rx > THC_IPTS_RX_MAX) {
> +		dev_err(idev->dev, "receive buffer of %zu bytes is too large\n",
> +			idev->max_rx);
> +		return -ENODEV;
> +	}
> +
> +	/*
> +	 * Follow the limits a resume reports, or the engines write past the
> +	 * buffers.
> +	 */
> +	ret =3D thc_ipts_resize(idev, &idev->rx_frame, &idev->buf_rx,
> +			      round_up(idev->max_rx, SZ_4K));
> +	if (!ret)
> +		ret =3D thc_ipts_resize(idev, &idev->tx_frame, &idev->buf_tx,
> +				      round_up(idev->max_tx, 4));
> +	if (!ret)
> +		ret =3D thc_ipts_resize(idev, &idev->desc, &idev->buf_desc,
> +				      idev->max_rx);
> +	if (!ret)
> +		ret =3D thc_ipts_resize(idev, &idev->feature, &idev->buf_feat,
> +				      idev->max_rx);
> +	if (ret)
> +		return ret;
> +
> +	/* Only RXDMA2 (in) and TXDMA (out) are used; the other two stay 0. */
> +	ret =3D thc_dma_set_max_packet_sizes(idev->thc, 0, idev->max_rx,
> +					   idev->max_tx, 0);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D thc_dma_allocate(idev->thc);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D thc_dma_configure(idev->thc);
> +	if (ret) {
> +		thc_dma_release(idev->thc);
> +		return ret;
> +	}
> +
> +	return 0;
> +}
> +
> +irqreturn_t thc_ipts_hardirq(int irq, void *data) {

Above thc_ipts_dma_stop(), thc_ipts_resize(), thc_ipts_dma_start() and this=
 thc_ipts_hardirq() seems not IPTS protocol related, it's device related, m=
aybe you can move to pci-ipts.c

> +	struct thc_ipts *idev =3D data;
> +
> +	/*
> +	 * Nothing of ours is pending: the cause belongs to a sharer. A reset
> +	 * in flight owns the status registers and acknowledges nothing.
> +	 */
> +	if (READ_ONCE(idev->state) < THC_IPTS_DMA ||
> +	    READ_ONCE(idev->recovering))
> +		return IRQ_NONE;
> +
> +	/* Level triggered and shared: mask first, or it stays asserted. */
> +	thc_interrupt_enable(idev->thc, false);
> +
> +	/*
> +	 * A teardown still needs this thread: it delivers the completion a
> +	 * pending write holds the bus lock for.
> +	 */
> +	return IRQ_WAKE_THREAD;
> +}
> +
> +static int thc_ipts_read_frames(struct thc_ipts *idev) {
> +	for (;;) {
> +		int finished =3D 0;
> +		size_t len =3D 0;
> +
> +		if (thc_rxdma_read(idev->thc, THC_RXDMA2, idev->rx_frame,
> +				   &len, &finished)) {
> +			dev_warn_once(idev->dev,
> +				      "cannot read a frame from the engine\n");
> +			return -EIO;
> +		}
> +
> +		if (!len)
> +			break;
> +
> +		thc_ipts_handle_frame(idev, len);
> +		if (finished)
> +			break;
> +	}
> +
> +	return 0;
> +}
> +
> +/*
> + * Refuse new requests; the work item masks the port once a pending
> +write
> + * is done.
> + */
> +static void thc_ipts_request_recover(struct thc_ipts *idev) {
> +	if (READ_ONCE(idev->recover_pending))
> +		return;
> +
> +	WRITE_ONCE(idev->recover_pending, true);
> +	schedule_work(&idev->recover_work);
> +	/* A request waiting for the port looks at that flag. */
> +	wake_up(&idev->wq);
> +}
> +
> +/*
> + * The reset waits for the bus lock a pending write holds.
> + */
> +void thc_ipts_recover(struct work_struct *work) {
> +	struct thc_ipts *idev =3D container_of(work, struct thc_ipts,
> +					     recover_work);
> +
> +	/*
> +	 * A write on the wire needs the interrupt this reset is about to mask:
> +	 * let it finish first.
> +	 */
> +	mutex_lock(&idev->tx_lock);
> +	WRITE_ONCE(idev->recovering, true);
> +	mutex_unlock(&idev->tx_lock);
> +
> +	/*
> +	 * Mask, then wait out a run already inside: the status registers belon=
g
> +	 * to the reset.
> +	 */
> +	thc_interrupt_enable(idev->thc, false);
> +	synchronize_irq(idev->irq);
> +	/*
> +	 * A run may have unmasked on its way out: mask again.
> +	 */
> +	thc_interrupt_enable(idev->thc, false);
> +
> +	if (thc_rxdma_reset(idev->thc)) {
> +		/*
> +		 * Nothing left to reset: stay masked and fail with -ENODEV.
> +		 */
> +		dev_err(idev->dev, "cannot reset the receive engine\n");
> +		WRITE_ONCE(idev->state, THC_IPTS_CONFIG);
> +		WRITE_ONCE(idev->recover_seq, READ_ONCE(idev-
> >recover_seq) + 1);
> +		WRITE_ONCE(idev->recover_pending, false);
> +		WRITE_ONCE(idev->recovering, false);
> +		wake_up(&idev->wq);
> +		return;
> +	}
> +
> +	/*
> +	 * Clear the queued flag before the running one.
> +	 */
> +	WRITE_ONCE(idev->recover_seq, READ_ONCE(idev->recover_seq) + 1);
> +	WRITE_ONCE(idev->recover_pending, false);
> +	WRITE_ONCE(idev->recovering, false);
> +
> +	/* A request waiting out the reset is looking at that flag. */
> +	wake_up(&idev->wq);
> +
> +	if (!READ_ONCE(idev->stopping))
> +		thc_interrupt_enable(idev->thc, true); }
> +
> +irqreturn_t thc_ipts_thread(int irq, void *data) {
> +	struct thc_ipts *idev =3D data;
> +	irqreturn_t ret =3D IRQ_NONE;
> +	bool need_recover =3D false;
> +	bool reported =3D false;
> +	int pass;
> +
> +	/*
> +	 * Remember this thread: a request from it would wait for a completion
> +	 * only it delivers.
> +	 */
> +	WRITE_ONCE(idev->irq_thread, current);
> +
> +	/*
> +	 * A sharer can queue a second run: mask again.
> +	 */
> +	thc_interrupt_enable(idev->thc, false);
> +
> +	/*
> +	 * The port stays masked while reading: causes only leave status bits.
> +	 */
> +	for (pass =3D 0; pass < THC_IPTS_IRQ_PASSES; pass++) {
> +		int mask;
> +
> +		/*
> +		 * A reset owns the status registers: acknowledge nothing here.
> +		 */
> +		if (READ_ONCE(idev->recovering))
> +			break;
> +
> +		mask =3D thc_interrupt_handler(idev->thc);
> +
> +		if (mask =3D=3D BIT(THC_UNKNOWN_INT))
> +			break;
> +
> +		ret =3D IRQ_HANDLED;
> +		if (mask & (BIT(THC_FATAL_ERR_INT) |
> BIT(THC_TXN_ERR_INT))) {
> +			/*
> +			 * An overrun repeats until the reset: report the first
> one.
> +			 */
> +			if (!reported && !READ_ONCE(idev->recover_pending)) {
> +				dev_err(idev->dev,
> +					"transfer error, resetting the engine\n");
> +				reported =3D true;
> +			}
> +			/* The teardown has its own reset to wait for. */
> +			if (!READ_ONCE(idev->stopping))
> +				need_recover =3D true;
> +			/*
> +			 * The core stops at the first cause; a completion behind
> it would time
> +			 * out.
> +			 */
> +			continue;
> +		}
> +
> +		/*
> +		 * A reset is queued or running: read the status, not the ring.
> +		 */
> +		if (need_recover || READ_ONCE(idev->recover_pending) ||
> +		    READ_ONCE(idev->recovering) ||
> +		    READ_ONCE(idev->stopping))
> +			continue;
> +
> +		if (mask & BIT(THC_RXDMA2_INT) &&
> thc_ipts_read_frames(idev))
> +			need_recover =3D true;
> +	}
> +
> +	/*
> +	 * Only queue the reset: a frame read now would corrupt the ring.
> +	 */
> +	if (need_recover)
> +		thc_ipts_request_recover(idev);
> +
> +	/*
> +	 * Keep the line open unless a reset is running: a write on the wire ne=
eds
> +	 * this handler to deliver its completion.
> +	 */
> +	if (!READ_ONCE(idev->recovering))
> +		thc_interrupt_enable(idev->thc, true);
> +
> +	return ret;
> +}
> +
>  /**
>   * thc_ipts_port_start - bring one port up
>   * @idev: port to start
> @@ -90,6 +511,11 @@ int thc_ipts_port_start(struct thc_ipts *idev)
>  	bool supported;
>  	int ret;
>=20
> +	WRITE_ONCE(idev->stopping, false);
> +	WRITE_ONCE(idev->recover_pending, false);
> +	WRITE_ONCE(idev->recovering, false);
> +	WRITE_ONCE(idev->feature_off, false);
> +
>  	ret =3D thc_interrupt_quiesce(idev->thc, true);
>  	if (ret)
>  		return ret;
> @@ -193,6 +619,16 @@ int thc_ipts_port_start(struct thc_ipts *idev)
>  		return ret;
>  	WRITE_ONCE(idev->state, THC_IPTS_CONFIG);
>=20
> +	/* Sets the type field to invalid; RXDMA2 start writes the real one. */
> +	thc_interrupt_config(idev->thc);
> +
> +	ret =3D thc_ipts_dma_start(idev);
> +	if (ret)
> +		return ret;
> +	WRITE_ONCE(idev->state, THC_IPTS_DMA);
> +
> +	thc_interrupt_enable(idev->thc, true);
> +
>  	return 0;
>  }
>=20
> @@ -202,11 +638,38 @@ int thc_ipts_port_start(struct thc_ipts *idev)
>   */
>  void thc_ipts_port_stop(struct thc_ipts *idev)  {
> +	/*
> +	 * Refuse requests, then wait for one inside thc_dma_write(): its
> +	 * completion comes through this handler.
> +	 */
> +	WRITE_ONCE(idev->stopping, true);
> +	wake_up(&idev->wq);
> +	mutex_lock(&idev->tx_lock);
> +	mutex_unlock(&idev->tx_lock);
> +
> +	thc_interrupt_enable(idev->thc, false);
> +	synchronize_irq(idev->irq);
> +	cancel_work_sync(&idev->recover_work);
> +
> +	/* A run that was already in flight may have unmasked on its way out. *=
/
> +	thc_interrupt_enable(idev->thc, false);
> +
> +	/* Stop the controller and keep it in reset until the next start. */
>  	if (READ_ONCE(idev->state) >=3D THC_IPTS_CONFIG)
>  		thc_ipts_touch_set(idev, false);
>=20
> -	/* Keep the touch IC in reset until the next start. */
>  	thc_port_reset(idev->thc, true);
> -	thc_interrupt_quiesce(idev->thc, true);
> +
> +	/*
> +	 * The tables are not devm-managed; release them even if the engine did
> +	 * not stop.
> +	 */
> +	if (thc_interrupt_quiesce(idev->thc, true))
> +		dev_warn(idev->dev, "engine did not stop, releasing anyway\n");
> +	thc_ipts_dma_stop(idev);
>  	WRITE_ONCE(idev->state, THC_IPTS_DOWN);
> +
> +	/* Wait for a handler that may still look at the ring. */
> +	synchronize_irq(idev->irq);
> +	thc_interrupt_enable(idev->thc, false);
>  }

Also above, some functions are device flow related not IPTS protocol specif=
ic, you can move them to pci-ipts.c

> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts.h b/drivers/hid/in=
tel-thc-
> hid/intel-ipts/ipts.h
> index f8a55ac45..f27ad7f03 100644
> --- a/drivers/hid/intel-thc-hid/intel-ipts/ipts.h
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts.h
> @@ -6,8 +6,13 @@
>  #include <linux/bits.h>
>  #include <linux/build_bug.h>
>  #include <linux/device.h>
> +#include <linux/hid.h>
>  #include <linux/interrupt.h>
> +#include <linux/mutex.h>
> +#include <linux/sched.h>
> +#include <linux/spinlock.h>
>  #include <linux/types.h>
> +#include <linux/wait.h>
>=20
>  #include "intel-thc-dev.h"
>=20
> @@ -38,6 +43,13 @@
>  #define THC_IPTS_CFG_TRIES		10
>  #define THC_IPTS_CFG_RETRY_MS		100
>=20
> +/* A report descriptor arrives with eight bytes of preamble in front of =
it. */
> +#define THC_IPTS_DESC_PREAMBLE	8
> +
> +/* Retry budget for the report descriptor handshake. */
> +#define THC_IPTS_REQ_TRIES		6
> +#define THC_IPTS_REQ_TIMEOUT_MS	300
> +
>  #define THC_IPTS_CFG_KNOWN		40
>=20
>  /* The block as far as this driver reads it, padded to its full size. */=
 @@ -92,6
> +104,17 @@ static_assert(offsetof(struct thc_ipts_cfg, device_id) =3D=3D =
0x14);
>  #define THC_IPTS_RX_HDR_SIZE		64
>  #define THC_IPTS_TX_HDR_SIZE		8
>=20
> +/* Frame codes. The same numbers mean different things per direction. */
> +#define THC_IPTS_RX_INPUT		3
> +#define THC_IPTS_RX_FEATURE		4
> +#define THC_IPTS_RX_DESC		5
> +#define THC_IPTS_RX_RESET		7
> +
> +#define THC_IPTS_TX_SET_FEATURE	3
> +#define THC_IPTS_TX_GET_FEATURE	4
> +#define THC_IPTS_TX_OUTPUT		5
> +#define THC_IPTS_TX_GET_DESC		7
> +
>  /**
>   * enum thc_ipts_state - how far the port has been brought up
>   * @THC_IPTS_DOWN: no controller, no buffers, no HID device @@ -116,24
> +139,84 @@ enum thc_ipts_state {
>   * struct thc_ipts - state of one THC port in IPTS mode
>   * @dev: device used for resources and logging
>   * @thc: shared THC core context
> + * @irq: interrupt line of the port
>   * @cfg: configuration block last read from the controller
>   * @vendor: vendor ID the controller reports for its HID device
>   * @product: product ID the controller reports for its HID device
>   * @max_rx: largest frame the controller may send, in bytes
>   * @max_tx: largest frame the driver may send, in bytes
> + * @buf_rx: allocated size of @rx_frame
> + * @buf_tx: allocated size of @tx_frame
> + * @buf_desc: allocated size of @desc
> + * @buf_feat: allocated size of @feature
> + * @rx_frame: buffer for one received frame, including its header
> + * @tx_frame: buffer for one frame to send, including its header
> + * @desc: copy of the report descriptor, past its preamble
> + * @desc_len: length of @desc
> + * @have_desc: a descriptor arrived and has not been consumed yet
> + * @feature: buffer a feature report is collected in
> + * @feature_len: length of the report in @feature
> + * @feature_id: report ID that was asked for, checked against the
> + answer
> + * @feature_pending: a feature report was asked for and has not arrived
> + yet
> + * @feature_done: a feature report arrived and has not been consumed
> + yet
> + * @feature_off: a request timed out and no more are taken until the por=
t
> + *	restarts
> + * @feature_lock: protects the feature report buffer and its flags
> + * @wq: waited on for a report descriptor or a feature report
> + * @tx_lock: serialises writes into @tx_frame
> + * @hid: HID device the reports are handed to, once it has been
> + registered
> + * @recover_work: resets the receive engine after a transfer error
>   * @state: how far the port has been brought up, see enum thc_ipts_state
> + * @recover_pending: a reset is wanted, refuse new requests
> + * @recovering: a reset is queued or running, ignore the interrupt
> + * @recover_seq: number of resets that ran, to tell a dropped answer
> + apart
> + * @stopping: the port is being torn down, ignore the interrupt
> + * @irq_thread: thread the port interrupt is handled in, once it has
> + run
>   */
>  struct thc_ipts {
>  	struct device		*dev;
>  	struct thc_device	*thc;
> +	int			irq;
>  	struct thc_ipts_cfg	cfg;
>  	u16			vendor;
>  	u16			product;
>  	size_t			max_rx;
>  	size_t			max_tx;
> +	size_t			buf_rx;
> +	size_t			buf_tx;
> +	size_t			buf_desc;
> +	size_t			buf_feat;
> +	u8			*rx_frame;
> +	u8			*tx_frame;
> +	u8			*desc;
> +	size_t			desc_len;
> +	bool			have_desc;
> +	u8			*feature;
> +	size_t			feature_len;
> +	u8			feature_id;
> +	bool			feature_pending;
> +	bool			feature_done;
> +	bool			feature_off;
> +	struct mutex		feature_lock;	/* feature report handshake */
> +	wait_queue_head_t	wq;
> +	struct mutex		tx_lock;	/* transmit frame */
> +	struct hid_device	*hid;
> +	struct work_struct	recover_work;
>  	enum thc_ipts_state	state;
> +	bool			recover_pending;
> +	bool			recovering;
> +	unsigned int		recover_seq;
> +	bool			stopping;
> +	struct task_struct	*irq_thread;
>  };
>=20
> +int thc_ipts_send(struct thc_ipts *idev, u32 code, const void *data,
> +		  size_t len, unsigned int *seq);
> +
> +irqreturn_t thc_ipts_hardirq(int irq, void *data); irqreturn_t
> +thc_ipts_thread(int irq, void *data); void thc_ipts_recover(struct
> +work_struct *work);
> +
>  int thc_ipts_port_start(struct thc_ipts *idev);  void thc_ipts_port_stop=
(struct
> thc_ipts *idev);
>=20
> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c b/drivers/hi=
d/intel-thc-
> hid/intel-ipts/pci-ipts.c
> index 5e826d092..746ef27e2 100644
> --- a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
> @@ -38,6 +38,7 @@ static int thc_ipts_probe(struct pci_dev *pci, const st=
ruct
> pci_device_id *id)  {
>  	struct thc_ipts *idev;
>  	void __iomem *mem;
> +	unsigned long flags;
>  	int ret;
>=20
>  	idev =3D devm_kzalloc(&pci->dev, sizeof(*idev), GFP_KERNEL); @@ -45,7
> +46,11 @@ static int thc_ipts_probe(struct pci_dev *pci, const struct
> pci_device_id *id)
>  		return -ENOMEM;
>=20
>  	idev->dev =3D &pci->dev;
> +	mutex_init(&idev->tx_lock);
> +	mutex_init(&idev->feature_lock);
> +	init_waitqueue_head(&idev->wq);
>  	pci_set_drvdata(pci, idev);
> +	INIT_WORK(&idev->recover_work, thc_ipts_recover);
>=20
>  	ret =3D pcim_enable_device(pci);
>  	if (ret) {
> @@ -77,9 +82,51 @@ static int thc_ipts_probe(struct pci_dev *pci, const s=
truct
> pci_device_id *id)
>  	if (IS_ERR(idev->thc))
>  		return PTR_ERR(idev->thc);
>=20
> +	/*
> +	 * Firmware may leave the global enable set: mask until a handler is in
> +	 * place.
> +	 */
> +	thc_interrupt_enable(idev->thc, false);
> +
> +	/*
> +	 * Remapping rejects MSI here, so take the legacy pin; MSI only if no p=
in.
> +	 */
> +	flags =3D IRQF_SHARED | IRQF_COND_ONESHOT;
> +	ret =3D pci_alloc_irq_vectors(pci, 1, 1, PCI_IRQ_INTX);
> +	if (ret < 0) {
> +		dev_warn(idev->dev, "no interrupt pin, falling back to MSI\n");
> +		ret =3D pci_alloc_irq_vectors(pci, 1, 1,
> +					    PCI_IRQ_MSI | PCI_IRQ_MSIX);
> +		/*
> +		 * A message interrupt is neither shared nor oneshot.
> +		 */
> +		flags =3D 0;
> +	}
> +	if (ret < 0) {
> +		dev_err(idev->dev, "no interrupt vector, error %d\n", ret);
> +		return ret;
> +	}
> +
> +	idev->irq =3D pci_irq_vector(pci, 0);
> +	if (idev->irq < 0) {
> +		dev_err(idev->dev, "no interrupt number, error %d\n",
> +			idev->irq);
> +		return idev->irq;
> +	}
> +
> +	/* Oneshot only if a sharer has it: the hardirq masks the port. */
> +	ret =3D devm_request_threaded_irq(idev->dev, idev->irq, thc_ipts_hardir=
q,
> +					thc_ipts_thread, flags,
> KBUILD_MODNAME,
> +					idev);
> +	if (ret) {
> +		dev_err(idev->dev, "cannot get the interrupt, error %d\n", ret);
> +		return ret;
> +	}
> +
>  	ret =3D thc_ipts_port_start(idev);
>  	if (ret) {
>  		thc_ipts_port_stop(idev);
> +		devm_free_irq(idev->dev, idev->irq, idev);
>  		return ret;
>  	}
>=20
> @@ -96,6 +143,11 @@ static void thc_ipts_remove(struct pci_dev *pci)
>  	struct thc_ipts *idev =3D pci_get_drvdata(pci);
>=20
>  	thc_ipts_port_stop(idev);
> +
> +	/*
> +	 * Free the handler before the vector goes.
> +	 */
> +	devm_free_irq(idev->dev, idev->irq, idev);
>  	pci_clear_master(pci);
>  }
>=20
