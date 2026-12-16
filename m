Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797410416;
	b=RRgyUwyQd6NSBhRfh3HAIim6oyXdD+UNJAmXpsaURrWFup0scI+VdG5UgIqjCr8bhWxw
	 gWKwQsL/Rnwb6B2bXK1OQfRVi9CKD/yHs0XsRQMrUD/3oKzMmPJylCRS905ZM5iF2Vrc0
	 r6kObA5uDCjTJBzhbcncE6cu93mTlOaFd1US/tv31SDC8IMan3Lzg1CcNvWieRDVKCfWc
	 pPOp4UWAi7ISnUwy/0Tph7psgW2vxsD6SHY8qOFS3xvAusYiumgyLWlS8NFotiaIf8L92
	 Z9O9iKuHNTnYrVkKk1XogiVpNWNuTpHQrH/ry9UrEEN8I76q1il59mav+Fu2LfVm3cA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410416;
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
	bh=n7j82LZz7pQfQShnDPUVcOqRiy6bh6YqagV6rX/Pqe4=;
	b=LZ9OTElvpEPXHSqB1X6yaNlTdd8H/+K55/BHoogzIr+vx3LRGixPstccnHiQzHXJKmbz
	 WRZugu86+E6u0vWv60jxGNrC37dhGO532nbulDQcGtcd6SKiyExYAonP8ql0qPj22sgjH
	 idQLaiI7ztQB3pNKwMhAmgB+gyxDX1h530hPbbY8qea50uKIeT4Aqip0m7H0Dyi7n7Cbr
	 h0LJZrQ69lrGr/v4MIujjM9zSWxCq8JltGqgwBmyUeqpIrPuwIOlD+TPniSJzEhFVHFxw
	 B8IpCbjlxtyiS80F9zKxXzbVX4VSTDJeu/WI4zs/LraH+hm+N3qFSIGsj9y+jK6BzNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cg6L5XC4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A7D606A324;
	Wed, 16 Dec 2026 08:40:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5A7D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cg6L5XC4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797410416; x=1828946416;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=JPKXBmJUrUGerVAGkYUL7JymHz7Npgf7AhTnl+W+8CQ=;
  b=cg6L5XC4KXFf+vF+mvbY/C51HxlCI5UZbM+3vc3yjm/qW8imRtdiiKxD
   JOdCC12Mc6axv0oUFSzM+6zlS5DPXzcJkPp1Vp/ca19rtLifalF0J2/WS
   poAfC+j104vl55tIvOYLFAK4I5Re6gjYbNQpLjIXafGz5+tPfwOjw95DX
   SfzOb2Ebd8q3riyzacc/2eTj6jUKH6EkaESlwJrJeGK2/Qd1ZKuxAUbsF
   59XV28zpPcwDIienilmfNT0J4Q8tGdGvsHS2chRxtxre5RoLRYjfrjXvG
   0ZD4zz/jxxdzSVDfkgTGcE+u+dgi9N/vKqNkhqTTnLPiYiypjDP33Iroh
   A==;
X-CSE-ConnectionGUID: 8ckcseDXTJetsV9Cg48WFg==
X-CSE-MsgGUID: x5U13MjRQXuO3wRifDQipw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="150932"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="150932"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 00:40:15 -0800
X-CSE-ConnectionGUID: 0xg0Vi1XSuytnG2jkjdyKA==
X-CSE-MsgGUID: ogi+nXfrRYGKl/gP+6Jeuw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17340504"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 00:40:15 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 00:40:14 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 00:40:14 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.9) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 00:40:13 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zR58FeQ6X2uYR6N/yRdLg8ad1QPNJaP/wB3QrRTw57W605wAszeICN0NzfjtVmh93Xx26vv4VR8UxxENrR6jIPbd1xFTTiRMEP1uwFdHgR7zLLs0VzyKv2lhJj9N00gXuL4RhlbvI7AHi2NDbTBfYsDAg+4IVddcW71rhExU2bakZVikv61NT59IZJ13Fx4nJZb2ttPgzlzRneiiIvd7M5tblbmG51/6mDNsFyPiwwKC60vkOJgef5f4uyY3jbGNJn15NHn+bMdCvSKwmo8hZ8t/GIPe19a2jaqj2PIL4yqVtd7VWpjbFDL5t/+uTFuOPpAWwgwWkcuvaDMVvXxZrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n7j82LZz7pQfQShnDPUVcOqRiy6bh6YqagV6rX/Pqe4=;
 b=g4F94nrgLpTzTVgVR0Kjfc2ro+g4h6O6p/CTsjrVy3LhdrQoR1x2fgWr7TyrZg1RiiO1grlaqQ9IWtmU2W8jkonJ0osddwP1yB9ZxZMBGNtv2CqiZZlRcJSHRm2mnsCifTb64Wdj81/x5ykV9iiaWjqa3OjN9iuJSZhZbnAB73/Urobofe0z+0n8Cc8gk+aNvrpcabZpdq7wcp7vxkKMH8/emxcT/2P9NKGUcGb1Let9kTEdZPOYaqF8SOpbwGWDff8sW7nniy0rovRNMLe39TShvXOZXGYBh+HN/bTWsZtdORTFGrUd7XoLEaa13sOLHzM1PSVEi1qAJ+o25bAJnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com (2603:10b6:a03:4e7::5)
 by CY8PR11MB6841.namprd11.prod.outlook.com (2603:10b6:930:62::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 08:40:10 +0000
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5]) by SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5%6]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 08:40:10 +0000
From: "Xu, Even" <even.xu@intel.com>
To: Emfox Zhou <emfox@debian.org>, "Sun, Xinpeng" <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
CC: "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>
Subject: RE: [PATCH v12 5/6] HID: intel-thc-hid: intel-ipts: Handle system
 sleep
Thread-Topic: [PATCH v12 5/6] HID: intel-thc-hid: intel-ipts: Handle system
 sleep
Thread-Index: AQHdiVCP+XEjRLg+dEGK9RiQk1nABbdfWrig
Date: Wed, 16 Dec 2026 08:40:10 +0000
Message-ID: <SJ0PR11MB77046BF7A64F6E972B237771F45E2@SJ0PR11MB7704.namprd11.prod.outlook.com>
References: <cover.1796968819.git.emfox@debian.org>
 <20261211091726.724817-5-emfox@debian.org>
In-Reply-To: <20261211091726.724817-5-emfox@debian.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB7704:EE_|CY8PR11MB6841:EE_
x-ms-office365-filtering-correlation-id: da8244f2-08ec-4865-e2f5-08df5b50321f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|38070700021|10067099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261102123227099003|261009223027099003|6133799003|4143699003|11063799006|56012099006;
x-microsoft-antispam-message-info: mJNFbWPzGEKgW6xUFibk3UeieJ4KQvzfpRzHaiX1TgKt+il8N6zjnI3Gj6imPpzBgsXSe6+OKcZ197BApTdFqBRW61qp/RhcxGPFxNX0Zv0rTMZx/4BXnQeHFyczlHCbeK0VrAQ31qH04X2cR2NQWIjxWDJnTMeVOHS4/zzMb6N8i2MPy5mA3dvL3g0+dQqtwKdIEU+8yxhEfkxzxGmxNSuz9KQIB1+cot6WDVuiDAd5Kp0Q/NuveHcNWZDYV6qU4WhUfgJBHP3EcP9L6uSAi2XoiK1m6PkxBhIsIGt8dpWPFNtwc9YfrljeUDbhZZxlGNANmh6x9r6+QZP+fXwo3mvY5O0gaIvfLwSHKnqeyWU9eF4oL4uO4yXxaP04Nc5TZFvJ47CACOzrQMplp3LXNg4VJYJLbUtqOxhMgWUnw++SuutMqV2/QEk6JD/62F+ivPiAunBbtIAKlgxGU17UHxo9dmUkduosF5XzJt/5SRD20bFUrsnBvqobZQKAiS/Kco76Cc9qzndhiPl0cHBMe5mibwBD4ZG1WrXTHbi28JPOGtje5sqvUJXDbbtocFYcHViCyWlTHTVeRrTkTD5PJ76J0SL3Ffw/BSLD6b+YQBMx8WB6Pq0GbfUuv0p7UKIE4DKer8aQ7hkKAjmKR9zdhvS4aTEXTFq31s+vDaIHaVsTMoM36jozmM7R+n++96k7kaoRfBlkKjVbwIEkUhqs4revoxaDZ924RZDaF2OK4vk=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB7704.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?ggp545S1OCRIuHeWkqUdIeKU70h2Dw5GrSmI+ZaGXoUleBQOmTT+9wRr9RiC?=
 =?us-ascii?Q?gmHsQcG/HHwk6ur/wRrtc0g3N2WQZG3gmpFW6N/WDk6ZtYdEmVjnWdVF6z6f?=
 =?us-ascii?Q?VzuJiImx84ySLC7ktceRbh/DU8ldlYJOeD3NOYboO6iNxhCj/NrDGhiaVSix?=
 =?us-ascii?Q?PABGEfnEurhv6oOXPGJbF6ZijmYVxbZuI0NHsvmuaZk8wsCEeapdEm0IpKuO?=
 =?us-ascii?Q?eKrdgQHVsuffSKMzulEp96hBvvR18jzO1/fwGjLsKII7ztI54QhmHCbevNFY?=
 =?us-ascii?Q?x2asc0jwDrl7VkF3lR97/kNi2ZjXae+fo0Si2FeFPyc6iqnQIMrWcLcePzvm?=
 =?us-ascii?Q?3ntnyGU91jvPjpqacPekhXeRVjnEK/U0d063ofAfBxqugd8zMhwXn112FY+Y?=
 =?us-ascii?Q?LI7zQRHTIHrJzqJNXOnCDqhQfhDB12x7xTeSRbRQ0XXVYDDOLmcWkiLwC+sn?=
 =?us-ascii?Q?oRcn4czOTA8YjIEWzrpfcoO5KM44I783LiSwRTL/4zXMbEt58AUq2oZNbkpQ?=
 =?us-ascii?Q?nW5o0SJCuMI3w0m8ioRcL8pLEmnkDmwFeyFfnFU8AL9vvIts8XG8W5e4+Y8Y?=
 =?us-ascii?Q?og3p2tU0EikIPpZPAl68sFhyXWQ+NHfmOfiVVi4br6ORUCSxekxuqVqsapQo?=
 =?us-ascii?Q?jkjqpdFNJBNDg1I+19uSUDjbQ/Ui8uuXBWiK3lrlvin81xc+pi+vopzWOsjC?=
 =?us-ascii?Q?eGCBv61jCn7sCZopzXMbzkQ/5Hzr7IO2n63F1+i40V3MV7/E8/uBFxS4am4i?=
 =?us-ascii?Q?GDE88xC41rM2gskhl49JlXA0pDn4UhZVhzofnt95Y3kGqqcFW2C223clv/lR?=
 =?us-ascii?Q?HCIwE1fLOsVIHV8NbSyNK4zSz1dZIuL/IZ/usCCWar13O3X2xHsXDZCz+u//?=
 =?us-ascii?Q?ib2uj2jqBmvfff+c05OwzbyjZn2f2/huDx9U8gQhYV5Hktf2/QAM98305rYu?=
 =?us-ascii?Q?ecyI0k4L7O45o4XOIJEaFTLoFI9IAfetl8FtA5TfSE3eh1kSMpFuBXi4LyHy?=
 =?us-ascii?Q?akZcyt3J6J/oDtKhOgwljxCYyC6SDsGlVdBLwtcIXWACxZPKHL5i7xS55fNM?=
 =?us-ascii?Q?cFEhiOdf0o5rrvm+ugSSq8Mv9R/c2b76HtB1jl+bbTAGt++fIop9HkbLzvvQ?=
 =?us-ascii?Q?2+byhsBcwJANedEOYvWO3F/CEiI4luXObpB4/5zPoLspCBanJ0O+9SSm+B1H?=
 =?us-ascii?Q?YCZH3rcqH7JwKqjF98kcD8JQm4dYLpTPThEVVLH8eM3QxjCDPZ4zZg50FBip?=
 =?us-ascii?Q?XkniqmlyvQmDdHbPgg7NdDImcTlESU3Z3RrVo8JVlb8u2dPRGCPFtCUVzYE/?=
 =?us-ascii?Q?fSAv05NDNBOCadC+72NzQsFiL5rxo7oofkIuW4Kwvpi2uwTRSe/UAetWtAJF?=
 =?us-ascii?Q?vVctnrJJLnwneiwRjOjD5ZqFUrH4dyHZBaDPQPtA4uDY6WeildJhDB1Ghm+c?=
 =?us-ascii?Q?2pH//uUsomItDHKW55yOMGHJqm1hJ3ms7hCG5/ekkUfwpXEC9lPVNbCIKJOK?=
 =?us-ascii?Q?9RDABLRJjiKRhCfjHCL0JXpqaq7jqBqaM7n1nngBJr69vt7tNuBcOnH9fT5z?=
 =?us-ascii?Q?WP/LIfpnEulIu8FlDIo86chsJdIRcDudlLXlCcA+SOuHs1QWas6pjAYxVAFj?=
 =?us-ascii?Q?13MRO6ljQIIp83DaETDQIrUjifh+o+I34ukkqURiAtu16/uvmrqIG8qk2Uzt?=
 =?us-ascii?Q?8UaP8DB3HzVN5MMt+Y4dahaZvFlOh1hclpqWoBP3gMEUYsQ8?=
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
X-Exchange-RoutingPolicyChecked: dxkb5KGJou+Ps3O/0KG6CAn1uss8J1I4I11WjbwLiM7ITyTz75/xsjNn4FYu+NUVTgnhbBTdhmvVIl8KVxo3zbQilpltRAylaxUUrBsKcYlMbTqSwvws4WOuPR8FDS8edsoQ5rxvo/Ou1+IQ62/kuibclJyLChQMPqz4XrhzUeflhpceG6atnbcU/0Ejwv/twwqgrqIKHUYlfRcXbCveN/RVHtZT0DVq8xgliY8/VsyUTv7u1fSnbKnBUgETSXH0wy4LL6frIYKrohrA3j21BHc7HXHDElSEjvsk/q5jttpBeWpUk9R7YZCUoz9HE4YSskAkSpxwZaB4vLLA0KcT4w==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB7704.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: da8244f2-08ec-4865-e2f5-08df5b50321f
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 08:40:10.5892
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: vtOEfuNQvr6Uy6wU9SJzsazgW5xtzfnkG1H3Y0YmZrXOfJgoO5MyqV3PaI0eF6HD2APFPfnbwrJFdWo1eVKW9A==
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
> Subject: [PATCH v12 5/6] HID: intel-thc-hid: intel-ipts: Handle system sl=
eep
>=20
> Take the port down before system sleep and bring it back up after resume,=
 with
> the HID device still registered: the hidraw node survives, so a daemon ke=
eps its
> file descriptor. resume_noirq masks the interrupt early.
>=20
> Signed-off-by: Emfox Zhou <emfox@debian.org>
> ---
>  .../hid/intel-thc-hid/intel-ipts/pci-ipts.c   | 56 +++++++++++++++++++
>  1 file changed, 56 insertions(+)
>=20
> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c b/drivers/hi=
d/intel-thc-
> hid/intel-ipts/pci-ipts.c
> index 271b12bbb..5f4e9f384 100644
> --- a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
> @@ -499,6 +499,61 @@ static void thc_ipts_remove(struct pci_dev *pci)
>  	pci_clear_master(pci);
>  }
>=20
> +static int thc_ipts_suspend(struct device *dev) {
> +	struct thc_ipts *idev =3D dev_get_drvdata(dev);
> +
> +	/*
> +	 * Only the port goes down; the HID device stays registered, so the
> +	 * hidraw node survives.
> +	 */

This comments can be removed.

> +	thc_ipts_stop(idev);
> +
> +	return 0;
> +}
> +
> +static int thc_ipts_resume(struct device *dev) {
> +	struct thc_ipts *idev =3D dev_get_drvdata(dev);
> +	int ret;
> +
> +	/*
> +	 * A restore brings the global enable back while the port is down: mask
> +	 * before starting; the HID device stays registered.
> +	 */

Also this comments...

> +	thc_interrupt_enable(idev->thc, false);
> +
> +	ret =3D thc_ipts_start(idev);
> +	if (ret)
> +		thc_ipts_stop(idev);
> +
> +	return ret;
> +}
> +
> +/*
> + * Mask as soon as configuration space is back: the line may already be
> + * asserted.
> + */
> +static int thc_ipts_resume_noirq(struct device *dev) {
> +	struct thc_ipts *idev =3D dev_get_drvdata(dev);
> +
> +	thc_interrupt_enable(idev->thc, false);
> +
> +	return 0;
> +}
> +
> +static const struct dev_pm_ops thc_ipts_pm_ops =3D {
> +	.suspend	=3D thc_ipts_suspend,
> +	.resume		=3D thc_ipts_resume,
> +	.freeze		=3D thc_ipts_suspend,
> +	.thaw		=3D thc_ipts_resume,
> +	.poweroff	=3D thc_ipts_suspend,
> +	.restore	=3D thc_ipts_resume,
> +	.resume_noirq	=3D thc_ipts_resume_noirq,
> +	.restore_noirq	=3D thc_ipts_resume_noirq,
> +};
> +
>  static void thc_ipts_shutdown(struct pci_dev *pci)  {
>  	struct thc_ipts *idev =3D pci_get_drvdata(pci); @@ -513,6 +568,7 @@
> static struct pci_driver thc_ipts_driver =3D {
>  	.probe		=3D thc_ipts_probe,
>  	.remove		=3D thc_ipts_remove,
>  	.shutdown	=3D thc_ipts_shutdown,
> +	.driver.pm	=3D pm_sleep_ptr(&thc_ipts_pm_ops),
>  	/* Bring-up waits for the controller, up to a few seconds. */
>  	.driver.probe_type =3D PROBE_PREFER_ASYNCHRONOUS,  };
