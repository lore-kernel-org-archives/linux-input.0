Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797410448;
	b=N5/35z90dOuxjbN1zlSfMQ10dL2fWyfHPSe3YpT2OT/4JaljqL4VQf5Mbk8182gc7wiq
	 qnXDN5EmSkgQrRlgKU3nk/EB4FKvlJJHgTFuMvKJByYlRQHFJo70c/EXKQXnv9SSptoZZ
	 am/5rkhWf+mWXxyCwXvNDBZ0Hhg3BJUMNaQK6/UlqTJc7QHACp0EN4n8S7cydHAyiLj6R
	 AZ8+79y06VqVxLxreLwQu83mak/ESh/iGkNnOQyk2carRQUCjL5brvM8y6IbqDq/xiaHQ
	 308v2g3uQac2kqATW3jEOOfGxC/Fm0WEEP3skK3bQquVVc670mNNEJ6pna7ZuMuCnxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410448;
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
	bh=poXX/2gCh49puu3e4FlF0koi0y+uFwDzMmEOiMEZ5Ss=;
	b=NrkjerF/VZVCkz4ipGUHzbuiYQDxDQHdD/Uyj82g1QdfvxDcasPtZ8D/trdcW76XkN8S
	 XpmiLi1V5pmeBJnOlQAZ8RgK/1l/NIJsSTQMqU2zH59sf9yomgcsYeesGRyYcneaIQr1v
	 n0gK/YJ/+z1j9qN7MYc0Y8WoJQpd+g32SsNoB9FXFIrxBLcRL11CK8Etnzezd0pSrxDC/
	 BBiMJAfUalc9RZ0J884GtqHbXA1VV6BECN8rZCotbZXvUC07nyoAAxXCfD1OoIMJnR7t0
	 tdlG0oTOfcSetaJZ9x7WcYfDPoNTKTkAlx38yFhN470xa8kKQJPTWWYUWN/APdLvBhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nEZkkcue;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6272606A331;
	Wed, 16 Dec 2026 08:40:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6272606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nEZkkcue
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797410448; x=1828946448;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=poXX/2gCh49puu3e4FlF0koi0y+uFwDzMmEOiMEZ5Ss=;
  b=nEZkkcueqt7JJBpllqzBEbIN0Ha9ZzHYwHbGOkuAVGVr8PVuxgxrb1ze
   Skf63fR8pGsMhXMOOJl+tt8oBxkVoI/z4g+U9kWsp4Xhg/MFLgdftlSgy
   6TeFseO0iE3q7P7utjB+5BrpXOifcJTeqI9dBCm5vFUZjKAcXIt6VUsWA
   11Zh9NI896+A3YdLl+WM8kU9KHAri/kQkiFEJ4pr7r5jNqlqNKRR4k99I
   yRL6bS/GRiSGSbcZBf9QwJgaN8feKRiwx9igpJSxGapdxTssm8haa1VD9
   radN3KKqM+O0WfzejovsACamoXmrKSJj2hT+SfZIfE+vLtyKzOdheUZhN
   Q==;
X-CSE-ConnectionGUID: 6TlQhy1jTd60l11hSWrsNA==
X-CSE-MsgGUID: jghzLIs6T9qCRVVt8R0U2g==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6434760"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6434760"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 00:40:24 -0800
X-CSE-ConnectionGUID: vl6cNU/9T1e0ENlj/U+LGg==
X-CSE-MsgGUID: 3/NdTxoYQDqYyEKD5cJP9Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17193328"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 00:40:23 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 00:40:22 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 00:40:22 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.36) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 00:40:21 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s7uhZ7N/V4EQheZJljla1o6mF/aY+qVXZiLqYZojasLmUcH++3Z+6vIxjI9RzaP/NQ4RjuQNPgA3c14KgsasQaKLgXpPoYwv7hvbXgAbJM2tyXtKTVX2UXiqTeDnSYrSJxbAqLteKeRpbN1AsiL04Whzja2a6aLXZ36arRWF28e2z7d/hbRyu1LARejAYWlO/fYig7bqlMo4lDdIB0EShraRBMPWRwaJ1AsmHpyLm0ssbCWCok2QdYSgW6frRuC5bMQGpbL2ZeWRp0qV/C95382geivL/SdpGTySR/84kAH0STDZ7RRNAwI9J/h/YW3fCkP+EvJ13kBjznO2b0/rHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=poXX/2gCh49puu3e4FlF0koi0y+uFwDzMmEOiMEZ5Ss=;
 b=u7SKTmB8m24F4kLQ6RHNKJi7gTI5jKjCnDa5w+df/IT5OBrm2KAs8J0zKfQoZjD3rIMyH+Vxf1jvrqjP8hJnKCMztt/QD/2MF16ESoiBIPhwpbBsW7f4wkQfHZ0ccajY/AzGgYzfqy6zg6gKDqgnnBHM+q4cAYJP0Dccw9Ts5p02P+i/tAirOs4zaH0hMX+M3X1Q20X2ioh1ioCWRGO2lAPCCHH8zOheGyB3VNW2/knBMTkMHsMJceQiidQ/a2xTtFnWJV22akOlH2EcXlUGrzyDIppoeGofgJw8Wl34sMUwP6ALgWA5jrl9G39Tj3lMmdhqdHar4hP0xuIAAUzywg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com (2603:10b6:a03:4e7::5)
 by CY8PR11MB6841.namprd11.prod.outlook.com (2603:10b6:930:62::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 08:40:18 +0000
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5]) by SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5%6]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 08:40:18 +0000
From: "Xu, Even" <even.xu@intel.com>
To: Emfox Zhou <emfox@debian.org>, "Sun, Xinpeng" <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
CC: "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>
Subject: RE: [PATCH v12 6/6] HID: intel-thc-hid: intel-ipts: Document the IPTS
 mode
Thread-Topic: [PATCH v12 6/6] HID: intel-thc-hid: intel-ipts: Document the
 IPTS mode
Thread-Index: AQHdiVCR8xXxZozEzkaO4a/OS5JmPrdfWvwg
Date: Wed, 16 Dec 2026 08:40:18 +0000
Message-ID: <SJ0PR11MB77045071A8228E86DA473FB5F45E2@SJ0PR11MB7704.namprd11.prod.outlook.com>
References: <cover.1796968819.git.emfox@debian.org>
 <20261211091726.724817-6-emfox@debian.org>
In-Reply-To: <20261211091726.724817-6-emfox@debian.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB7704:EE_|CY8PR11MB6841:EE_
x-ms-office365-filtering-correlation-id: 94664396-de7a-4fd0-1ccb-08df5b5036ab
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|38070700021|10067099003|261022105027099003|261022075727099003|261022113327099003|261028144727099003|261022115727099003|261026140227099003|261026121527099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|6133799003|4143699003|5023799004|11063799006|56012099006|3023799007;
x-microsoft-antispam-message-info: QrqkxCZHaXGkhGVYZ6DkJMIQEoxE7t+5MBWcwvuvOj3a/hklTaQEOabL7eZ8+WKbwSua2fugD4A8ebNnlYhQznCPbN9nP0BJBncuRMRC9bsZnh7xEc37aJmWKATViAuBq1Hdj+d2UHN/ZRYf7b/Grvajj+TaJWm+IxwNbBkYoFMzoVWM52cIhKG9kKsdoCwDZ8ykdYhZROQl7z5PQiz1U8quQvLDY80Y5zDMuxyznCdJmiu7Jm/qwjsO7HNiIr1RrA/++2rpnvDHkQlIwT/zZOYQt5spgKrpt1B3rgjEaGbILYcmuZ4QMe3qcap/w0Ybicf/UV38oJ1VYB8VfbDRNzprcOjm44hwJzLj3AexWVVUACqdCMkzXtDWsetqcXTgxsMhuTSWG02pfSBO5R2raKfS+OFOwmDVVyLPxvR4ZROgqlvmEFHurJ2UMV0xQZUvlcp2k5McnFFSiLZdN81ndYOe+SK6BImRqlV67jJ3vDDFa7A2Z3A3Z3xtcGKvet9eML29L/TNB+j/d0+lTXduNSG+im+g2n+wTK1nLCcMjRaTZX9a78G4sym0f2VOv0ZvFFWC/BIPcVHqIUkHs846H4w2ris3e4AY3T4E+VvakZnkxnMinkFq2bh0jpo8yYUp8kZPhHIq8lKGD0RRoHcVFGMnIhwqu7a20mV8McHeHxzPsUVQNJ8mccP+nX3VIt6I
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB7704.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261022105027099003)(261022075727099003)(261022113327099003)(261028144727099003)(261022115727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(6133799003)(4143699003)(5023799004)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?A4ak8YxDVDAsJd3QkfBMDjac8MvASgirFwKdBqhE+lJb0XMxRnIpnFYmTSIc?=
 =?us-ascii?Q?8U1E/RvJgOwx+0NVdR09pQeCcfrY6LyKNljfTUfXW5sWwNPJm3BR/TAWVzgp?=
 =?us-ascii?Q?aafgBNcngNmrl9ATZZgk3GsTvz/8aKGm552hKVs2Ju8zATEr9XZWsgtFW9jP?=
 =?us-ascii?Q?+7+kfPy2STWhn5Ep3EdWKSt3nk9uKcW8P8U0P7K2Z6WW98srPx8rAdodCV0n?=
 =?us-ascii?Q?D3ImcDyTil2tZ4SLWnU1Hth+hotwnZ0P8ukXvBChD3pFp6RZkXO2Si/aMRPg?=
 =?us-ascii?Q?J6l8x2QKXQER5Jj+P9Nl1c5zhU/rxo6kKjvLV90Sz7Aw0B+T+zI6NThefyab?=
 =?us-ascii?Q?88sQ6FwKavBDcX9RQb6r9YfpsAP+wiR+xpfSUOhr6C1GriepcH+vtImMTXUG?=
 =?us-ascii?Q?mAvP43m4vSc2q1GbgHcD5X9rZ135Itx9GYmTMTkU1v6Vu+mSC5DtghI6pC7f?=
 =?us-ascii?Q?Dt0RMMdTr4+ThxOVGlCYPLFU8ZHWhlzPxskQpWVtknpUIoHMSsup6kSJuLzb?=
 =?us-ascii?Q?JNaQg6DRaOQKeFKFhsD4epfdn3ncLjJZ6KoCBB9ImRNt5BUN66E3FHcZ/unm?=
 =?us-ascii?Q?FhwchpWadGZwuDVTtyIi+xApzMnji7LZuO//tqsq/QSOov3pcrfHoJkcS78E?=
 =?us-ascii?Q?BHF+FhpjWXoOdiQyulXxLt6/fRVwJx/9q2vqD8UcBhSXM3EOQ69GyMGDM3dd?=
 =?us-ascii?Q?yJewAl53FSfWbxAYoUxrFe/8L2PUhF3eQxeqDe8bYOUDsIQ1OKvUIbkP5ygx?=
 =?us-ascii?Q?DgKWmIn09OeqsFZSaXvE7HELGLi73X6+iAHCxKtpE4AwTYxK/8mCCTN2GZ48?=
 =?us-ascii?Q?7oqyBacSfiQBPFPfZN+8ihQ6FmwOypYITB7m4WUbieWGkV9JhILF5TLVHiTn?=
 =?us-ascii?Q?9mdScJ6gNc7ai/IGHkyBcKoug0fsWPMkVaGbXV23gmrnKKCBf3ei+82jGpsf?=
 =?us-ascii?Q?WD/I8huq7p8cVTHpcKCsDVHIuTpeelxY2XDY/Aah/uQERMG7qb4v2nl9KUra?=
 =?us-ascii?Q?BLhGO2XCZBGrfxyMzwPuzIwaUDkzcWkhHRtmhhuj+FSH0uLYAg/p5XrrWTlm?=
 =?us-ascii?Q?wWJaFiaQ2m8fQPYo8OO9WnJuqBCRTWANIpR9x8hpdCIk6zoPsmrHFrFPxqKi?=
 =?us-ascii?Q?Ow8bCBJ7KdvSdNq5qlxUwJHjcyiiCgCoeIbYheUXY8v+xzmFf2bfasU8x4a/?=
 =?us-ascii?Q?k45qsZz8lpaDq+Z9bEsAE4FI5pmHhQo0x2r/BU9jPMyelv+o7glGN1x/XpMJ?=
 =?us-ascii?Q?wzrx61NYiHshmxFMZSI6chaI4hqq5VMf2VzDGSkrx3E6axISlkcgSSaF6PKM?=
 =?us-ascii?Q?BD/c7haQb5MYwRDosk2tV88mkSGABcNAwx9rWWLSQqIkcm55cCsYOi/EUBDu?=
 =?us-ascii?Q?+FDloL9gPw37Xb8UqbM/zHu3TSKow/bEuFvxxBZSACWqmAGAdELLgP3n/2wX?=
 =?us-ascii?Q?3Q2lhzodhwprkp3GfSaJZscdasupe7B69q3UThPfz4pkNiC2f+No5QLOgcy1?=
 =?us-ascii?Q?Qj0/Mw20seNG7SMQT88lWffOKXKKWIYAmZdCAzlc8cC4cEjsEJpmRoMnmAaz?=
 =?us-ascii?Q?spBeceRRAFOKHQPjZSNXWIU3MoaUFUcZw8/NJSYVtnwFLv9tb/82G2R6FDaL?=
 =?us-ascii?Q?GceCurSxDMQGdi9b1wfhParDHaVBEWIztbDG8rW8WKYCpM6FZuNjg/C/o+Jx?=
 =?us-ascii?Q?sBzYOK+yLOQEHNeZxqW4A0IFcWcwKP1IdC3DNVS0JcyIVOLy?=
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
X-Exchange-RoutingPolicyChecked: A8T8CvyAFl7yu6QBquf68XulrrUsrv5IhW/64NMGoOCiRcZR2xQ+etD5WYBFFoSyDL0SzKZvY/S/KyXFK7qaPpRcgkfTrJFD8YMhfhWbRkmXByK/V0tbJ7ToPl84p2QIYa/h7G3JK+IeLTh61YDQ6fakTh2dXl31tAr1NW7Bx6bwd/iPY+CQ18Jf7QuKFT6fezC6L2Jyz3l7f5JBR7XAmA4+euB19wsSFAJ3aSRu264al2QGVza+qBcSrSIfB+383u0leVKjR1+TTMRXlgz5KnU0lQsAo5w2UooMzIK1YOTh1776Fwfyjrycn0OeOZbXt1T4GOugdl5+UaJ4kFIoMg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB7704.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 94664396-de7a-4fd0-1ccb-08df5b5036ab
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 08:40:18.2385
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: gqhH/3X00qLHTA+fYIMtxBpC5vpLZaP30sNaN6FNg21ib330oE7OBFySuzMZpqinKGzMjisdVzzYUTlyifOm/A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB6841
X-OriginatorOrg: intel.com



> -----Original Message-----
> From: Emfox Zhou <emfox@debian.org>
> Sent: Friday, December 11, 2026 5:17 PM
> To: Xu, Even <even.xu@intel.com>; Sun, Xinpeng <xinpeng.sun@intel.com>; J=
iri
> Kosina <jikos@kernel.org>; Benjamin Tissoires <bentiss@kernel.org>
> Cc: linux-input@vger.kernel.org; linux-kernel@vger.kernel.org; linux-
> doc@vger.kernel.org
> Subject: [PATCH v12 6/6] HID: intel-thc-hid: intel-ipts: Document the IPT=
S mode
>=20
> Document the IPTS mode: configuration block, frame layout, data window,
> enabling order and driver structure.
>=20
> Signed-off-by: Emfox Zhou <emfox@debian.org>
> ---
>  Documentation/hid/intel-thc-hid.rst | 146 +++++++++++++++++++++++++++-
>  1 file changed, 145 insertions(+), 1 deletion(-)
>=20
> diff --git a/Documentation/hid/intel-thc-hid.rst b/Documentation/hid/inte=
l-thc-
> hid.rst
> index 8b378c57b..44090aabf 100644
> --- a/Documentation/hid/intel-thc-hid.rst
> +++ b/Documentation/hid/intel-thc-hid.rst
> @@ -590,7 +590,151 @@ To debug THC, event tracing mechanism is used. To
> enable debug logs::
>    echo 1 > /sys/kernel/debug/tracing/events/intel_thc/enable
>    cat /sys/kernel/debug/tracing/trace
>=20
> -7. Reference
> +7. IPTS Mode
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +THC also supports IPTS mode, the private Intel Precise Touch and Stylus
> +protocol. The port drives the touch controller over plain SPI and moves
> +the data through the same DMA engines, but the framing is private and
> +the parameters come from the controller itself instead of ACPI. The
> +``intel-ipts`` module handles ports in that mode, which is what Tiger
> +Lake, Lakefield, Alder Lake and Raptor Lake hardware use.
> +
> +This section describes how the driver uses those ports. It is not a
> +specification: everything below comes from observing the controller and
> +is limited to what this driver relies on.
> +
> +7.1 Configuration Block
> +-----------------------
> +
> +At SPI address 0 the controller exposes a 64 byte block. The driver
> +reads it over the PIO path after releasing the controller from reset,
> +and retries until the tag ``$TIC`` (``0x43495424``) appears, because
> +the block is only partially filled while the controller is still startin=
g.
> +
> +Two steps come before that read: the DMA engines are unconfigured
> +first, so engines the firmware left armed do not keep writing through
> +the PRD base it had mapped, and the interrupt trigger is switched to
> +edge, without which the first read is unreliable.
> +
> +Fields the driver uses:
> +
> +=3D=3D=3D=3D=3D=3D
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +Offset  Meaning
> +=3D=3D=3D=3D=3D=3D
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +0x08    buffer sizes, ``(size / 64) - 1``; Rx bits 13:0, Tx 23:14
> +0x0c    touch engine control: enable BIT(0), HID reports BIT(2),
> +        power state GENMASK(5, 3)
> +0x14    controller tag, ``$TIC``
> +0x18    SPI timing: clock divisor GENMASK(3, 1), divide-by-8 and
> +        dual/quad bits
> +0x1c    vendor and product ID reported to HID
> +0x20    product revision
> +=3D=3D=3D=3D=3D=3D
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +The driver enables the touch engine with reports and full power, and
> +clears it again when the port is shut down.
> +
> +The offsets above, the frame codes and the header sizes below are
> +compiled into ``ipts-protocol.h``; a ``static_assert()`` on the offsets
> +the driver reads makes a mismatch a build failure rather than a quiet mi=
sread.
> +
> +7.2 Frames
> +----------
> +
> +Both directions carry a code and a length in front of the payload.
> +Frames from the controller use a 64 byte header, frames to it an 8 byte
> +header, and only the latter has the payload padded to a four byte bounda=
ry.
> +
> +=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D
> +Code Received from controller   Sent to controller
> +=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D
> +3    input report               set feature
> +4    feature report             get feature
> +5    report descriptor          output report
> +7    reset request              get report descriptor
> +=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D
> +
> +A report descriptor comes back with eight bytes of preamble that the
> +driver skips.
> +
> +7.3 Data Window
> +---------------
> +
> +Bulk transfers go through address ``0x1000`` of the controller, not
> +through address 0. The DMA engines have to be pointed there explicitly,
> +otherwise they write into the configuration block and the controller
> +drops the frames without reporting an error. The input header address
> +is zero: that is where the controller writes the interrupt cause word,
> +at the start of the configuration block.
> +
> +7.4 Enabling and Flow Control
> +-----------------------------
> +
> +The port has to be released from quiesce before the driver enables the
> +touch engine: quiescing holds back the device interrupt and the data
> +path, not the configuration access, which is why the block above is
> +read while the port is still quiesced. The interrupt configuration
> +programs the interrupt type field in the device to the invalid value,
> +and starting the receive engine then replaces that field with the type
> +it expects, so the two have to happen in that order.
> +
> +The controller starts streaming once user space asks for it, through a
> +set feature request on report 5. The driver does not do that on its
> +own; the daemon that opens hidraw sends it.
> +
> +7.5 What Is Left to User Space
> +------------------------------
> +
> +The reports carry heatmap data, and turning that into contacts is a
> +substantial image-processing job that already exists in user space. The
> +driver therefore stops at the HID layer: the report descriptor comes
> +from the controller and is not written by the driver, the report stream
> +is available through hidraw, and ``iptsd`` decodes it into input events.
> +
> +System sleep only stops the port and starts it again, so the HID device
> +and its hidraw node stay: a daemon keeps its file descriptor across
> +suspend, but the controller forgets the streaming mode it was asked
> +for, so the daemon has to ask for it again after resume.
> +
> +7.6 Driver Structure
> +--------------------
> +
> +The driver is split the way the HIDSPI and HIDI2C backends are:
> +``ipts-protocol.c`` owns the protocol, which is the configuration
> +block, the SPI timing and the frames, including the frames that carry
> +the report descriptor and the feature reports; ``pci-ipts.c`` is the
> +device side, with the PCI glue, the DMA engines, the interrupt, the
> +work item that recovers from a transfer error and the frame buffers;
> +``ipts-hid.c`` owns the HID device and the callbacks that ask for the de=
scriptor
> and the features.
> +
> +Bring-up is one sequence: quiesce the data path, select the port,
> +program the bulk data window, switch the interrupt trigger to edge,
> +start with the slow SPI timing, pulse the controller reset, read the
> +configuration block, apply the timing it reports, enable the touch
> +engine, configure the DMA engines and enable the interrupt. Quiescing
> +gates the whole data path, not only the interrupt, so the port stays
> +quiesced until the block has been read and the timing applied.
> +
> +The frame buffers are sized from the configuration block and allocated
> +once, so a start after a resume reuses them instead of allocating
> +again; a start that reports larger sizes, which is not expected,
> +replaces them. The HID device is registered once too, from probe and
> +after the port is up, because the descriptor handshake runs over the
> +DMA engines; system sleep only stops the port, so the device and its hid=
raw
> node survive.
> +
> +A transfer error is recovered from a work item and not from the
> +threaded
> +handler: resetting the receive engine takes the bus lock, which the
> +write path holds while it waits for the completion the handler
> +delivers.  The work item masks the port before it touches the engine.
> +
> +The report descriptor and each feature report are asked for over the
> +transport and arrive as frames of their own. One request is kept on the
> +wire at a time; a request that times out shuts the feature channel
> +until the port is restarted, because nothing on the wire tells a late
> +answer from the next one's.
> +
> +8. Reference
>  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>  - HIDSPI: https://download.microsoft.com/download/c/a/0/ca07aef3-3e10-
> 4022-b1e9-c98cea99465d/HidSpiProtocolSpec.pdf
>  - HIDI2C: https://download.microsoft.com/download/7/d/d/7dd44bb7-2a7a-
> 4505-ac1c-7227d3d96d5b/hid-over-i2c-protocol-spec-v1-0.docx

Some comments summaries here:
- Bring-up order: Section 7.4 says the port must be unquiesced before enabl=
ing the touch engine, but the bring-up sequence in section 7.6 omits that s=
tep. Please clarify its ordering relative to DMA setup and engine enablemen=
t.
- Platform support: The introduction says IPTS mode is "what Tiger Lake, La=
kefield, Alder Lake and Raptor Lake hardware use." This sounds like all dev=
ices on those platforms use IPTS. Please limit the wording to supported dev=
ices. Such as: This mode is used by certain touch devices on Tiger Lake, La=
kefield,
Alder Lake and Raptor Lake platforms.
- Overview: The existing overview and architecture diagram describe only Qu=
ickSPI and QuickI2C. Could those be updated to include IPTS?
- Hardware behavior: Sections 7.3-7.5 describe the effects of an incorrect =
data window, quiescing and resume. Please distinguish hardware guarantees f=
rom behavior observed on tested devices.
- Repeated descriptions: The quiesce, resume and hidraw lifecycle descripti=
ons overlap across sections 7.4-7.6. Consolidating them would make the flow=
 easier to follow.
- Streaming request: Section 7.4 says "the daemon that opens hidraw" sends =
the request. Please clarify which userspace component does so, as not every=
 hidraw user necessarily sends it.
- Input header address: Section 7.3 says "the controller writes the interru=
pt cause word." Please clarify whether "controller" means THC or the touch =
controller, and which device owns the address.

