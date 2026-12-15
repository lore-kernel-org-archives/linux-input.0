Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797300333;
	b=gmpSWBGr1FULaukTza+RyLz8VR7RxSFoKea6eNFGb/iWeO20bNowlCNU2MrzC3+gQtHh
	 9y1Vj9LsmBIhqHz8+zlpE3vJd/Te9JqHykrSNPHvcznL9CkmfAvGoxKa6RjYbS1yfXWxh
	 W/n5P/IGz0uD8DhAhfdl653Fip4/FWuud3PR5ScCGbMk7WXPOVrHvt9qWpiJgZREANlLA
	 ZKHIyWvF9XiMmcs0ijCgXvQOwy6QHoe3ROZiZ9Rw2+dYFTQ44uHsKM0XsvBD7PUbqssnz
	 34GhYBr1lyOTSUhmH5diGMfX+7gqa/T9UJMDClVGkz6IkikDshLxsWN+bf+ejMOdoFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300333;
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
	bh=iA63PHO5enUpFOabIxfI5LqW3Gz+WTWGRV7jjENMNYw=;
	b=N8Z5+9HKaLCwA6grjce8NI9b51UBNbk4B7EATqg4H/uOEj9siIunuhzWsSI0tjyL4e92
	 k2Nkl7vf5qxBSV1lkEXlxha2Y72Xgrts0wEgXWbdIqOU+9GWhQsonTlfmSIxdkI2pB5wP
	 QFjWj32FRn6OSjZXXdyj+a+jV35se3GYVUn04fT3kutFDJHoGdVIdolBzuUw7SMxY1+2K
	 ogs60B6DKaV4xy1wb1CGr95KkLhXPRkkmONjAvHksi6t+z60TGLMH0ngvtaT8j1wUCdyU
	 +3AtWoOKkkVwh0rhIW2uVjO/7P3zoiiHxPs5ECwP3i8TAV1gF2y2wwLbXtQM8AJh4Hw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dHCTorsL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4895B606A31D;
	Tue, 15 Dec 2026 02:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4895B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dHCTorsL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797300332; x=1828836332;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=iA63PHO5enUpFOabIxfI5LqW3Gz+WTWGRV7jjENMNYw=;
  b=dHCTorsLnhHh/xS0Ce/UJQAMp5uuSJ1gTMyoNVyW3/uZnHLP//rxB+k7
   wJi6SGhEuTFw3P05J3/Sr3DZVQYnd547cxeAxkYdR4wBefrrwn4zAe9eP
   z+znc5P1hCWwEPyTlh/pCAzsBpNEvIoxffz/ZZEm5yWeUotHnTrfVNL1I
   9eRQanHk38i/adYygga00W4COeBqMcEocw8M/1rQ5jza9hucxVbkGmx+u
   /v1sWRALwPhaTn/GI+0JnhkMQklevc0KJZeL4WmRu5zDtU4KEt5DPhOg9
   SNM9B1j4TbKzf3TVAm8LsUS/l7cf1PsI5O2+iVSuk6SObd3sCWgXD/9Cf
   g==;
X-CSE-ConnectionGUID: hPybwSypRGStZdHg0aRW+w==
X-CSE-MsgGUID: yMAvjKo/RoS95r/g/TWXvQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6291028"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6291028"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 18:05:31 -0800
X-CSE-ConnectionGUID: czMOF8EPR/SKDrj7FWYPfw==
X-CSE-MsgGUID: y5OfkL+oSbCdzobykJjLoA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="18470089"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 18:05:31 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 18:05:31 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 18:05:31 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.37) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 18:05:30 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KYCfAUYzl9Fp6peogqM9cQemUHYf+9PoWOaJn+kJ9ccS5ahMB78uAhCtQhReEbVwDrIUkPwkD6EwEc/c8RfDvZbsGqX3YbOm+GBW0T83N85RmnS6PwhXehhHGsktU8IixlVwG/vN1PMwN+s/y67td4IxGxeQqDVm3tqWb/5q1PxxVdK9cfl+6gMJs5J6thv08mUOm4kFbuMPYNgZMQ2kmlRus372qRVORtcZ9MbxDju+a2mYXYY4HIfsyPe9Bc3pKF131+iQAQluPvmFGa83G6/WAO6OlUQd0OgK1Xfdfp1yBzE9ZOnlH5vwWStrw3ehWPCExy0XkLIt9CA0bugbXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iA63PHO5enUpFOabIxfI5LqW3Gz+WTWGRV7jjENMNYw=;
 b=xOXFss+kEHzs2xpiff5ScXeINRrrgGAcJ7iYko7A3PclmzmKiCE1OhvM2tgW5ZttOrDkxnOlxGmAo5YgQUx2pQ4gdLHGBLMqVwMODTXMdk3HlesNrqV7FIwAj168jfZNcR60TYYcBUIOqg9X41/Cv6eu0RygqSvO1b4PfaSEf/lxLQkNrUIBF284zxHSs6vy66ykqFAjJP0JiOoqfy6yJqWAJb4RDQ7e6BE9eP1buafwm6FVyCo9Oyk4ukTiwDwlK01msPZrYm6b6DxMZF5iWCU0Ib1YNdSYedAFmSM0UnQmYGkGjuxj7fMODOpVoduxPs/eZCrYbTHi5sU7E/TG+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com (2603:10b6:a03:4e7::5)
 by DM4PR11MB6312.namprd11.prod.outlook.com (2603:10b6:8:a5::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 02:05:27 +0000
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5]) by SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5%6]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 02:05:27 +0000
From: "Xu, Even" <even.xu@intel.com>
To: Emfox Zhou <emfox@debian.org>, "Sun, Xinpeng" <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
CC: "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH] HID: intel-thc-hid: intel-thc: rewrite PRD tables on
 reset
Thread-Topic: [PATCH] HID: intel-thc-hid: intel-thc: rewrite PRD tables on
 reset
Thread-Index: AQHddI59hDLeKik1ek2QpAEwc2YDH7ddiDIQ
Date: Tue, 15 Dec 2026 02:05:26 +0000
Message-ID: <SJ0PR11MB770477B1F95249AEBB3CCCA5F45F2@SJ0PR11MB7704.namprd11.prod.outlook.com>
References: <20261114231733.3916070-1-emfox@debian.org>
In-Reply-To: <20261114231733.3916070-1-emfox@debian.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB7704:EE_|DM4PR11MB6312:EE_
x-ms-office365-filtering-correlation-id: c7946d27-a193-4e94-72fa-08df5a4fe32f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|56012099006|11063799006|6133799003|38070700021|18002099003|22082099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
x-microsoft-antispam-message-info: lHTBZumHwW0SZAp/R7ipSLZciUKQG8pSgZ8eRwI4XyhIZHrtPAW6ebxsesvGw/6MEdgbzVRILVn3pYSVWvabgWUXjdi3a46/EEr1znRsKQA+jBntapLGix6GWEOyD7pi4qq/4pHtkfqQWIonrNfDbUgYnqnVivG2V1Pnady6csyjMgEl/VOH+scEv87K1BXTywTk8KamtMfYflP8v3LjrGuukoEmyUcTVE0U251dFDXBcKm9NbulQQIqVSqCe/FUCA1L5eR73qMZXaiPv/2Dl+LsahI0o+sgbpfP1cOK+vds3rHN75Ny810Iqaue6B3xM6XkaKFXhj1/vc12GX13LWoRs5eOmfO+eWbR8rx3X8U9gPyQ56c10/N5qCDWWcqYjW2sc6JK71WalPHyKf5wBGqnWyZ17EF5OWOizJzXSK2l2xsaM8LYrodtPzB1Vw2ujoids9LVtIxSUoGhXsxBJSjfqn4gux2vu97h1+3P4w5+S0CtOnNqmjF+Bfw3m1McycAUbZOLzogzxFEIA6n6rh0C4eJZotE2OeROvS1ShGegrxaAMNspTDaCLyPD+hSIpXqPJ+2rf+F7yrTIeXQF5cU7CEKQSQDuWCJ83Fw23hvtr+edA9kozTFBmR9bQ4woFhmITk6MfUJuVDNHr5J3nXhjQBkwvoPy5nGXgu/fvlKvW/Y+OqVvld4d9O73+CAcrGC+G9a/IXNiZBJj4YlrjrtDh7dlzEJ1LMoA0jK18CE=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB7704.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(56012099006)(11063799006)(6133799003)(38070700021)(18002099003)(22082099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?EuAY9zG0a3vIQEJRrPT27XccbqcgwqVl9/XbxSLnu0irRZ3nphvd3MYTAJlY?=
 =?us-ascii?Q?ddmXwJMKta+mKMUL/1YYaMigxXhVRb8eWzCXEZ0TQiCoDqsOUnSZsO2fPp+T?=
 =?us-ascii?Q?VMJZEn8M0887XIzFXRXyE3CAIkV2VU1VyFx0/5BY7mdXZlQsOQlD/0VufkF2?=
 =?us-ascii?Q?GFw3xSDbwL8iNnUXtoTt2MfAfBP6c+14ITHKvU5fvAYt8PT9IZtnzy9LM04V?=
 =?us-ascii?Q?+c6VYZnquH7bAAZEFGwut2BXAdtdwpAMw3jS/5vgkRUlNZEx0e9cH0cWtAjs?=
 =?us-ascii?Q?0cnoJbtTzExpNvHTGLn9j2mBVvZMy0rH7lVJsw4tGAPmjEdiVpW5PGAaW4tU?=
 =?us-ascii?Q?uF6IfeVaCYAhiHvJP8Oaw7vtk8HRXMZMqkqmUKx0W4BSz5QGPthOahfWcQCY?=
 =?us-ascii?Q?vZB9vxcBsgyOxNuUsR0ubSTpb18lH4fzFy5W4Vq2iyPxylWvI1Bq0eLwvQrt?=
 =?us-ascii?Q?Suf82/tfSKr9601S5IVYKPyG8JyOSmsCRxqus9mW+gwAXzYFTyeL5sYcHCb8?=
 =?us-ascii?Q?+dmfilWvuKiuN9+Pler8YXy2cf4YxvMygP0mHivlQpW38gUiATsRLlKCa0nS?=
 =?us-ascii?Q?d34DeAadm0jItfBdzUG0xjDMG1PtzvlHNnhkZ1ojFzep8nNcngx6PQ40xl7E?=
 =?us-ascii?Q?Q0pPZBwKP9OeDG+1XAxkLZYZjTH5fDvxQViDns7z4ZfRrnz1AgAlBr2KhNdh?=
 =?us-ascii?Q?h8XIKNfcovaN+zM0pirOmL108B/ub8PuGcsdRD/q9Uy/6hpvlqPIyK9AonIl?=
 =?us-ascii?Q?liswEvkTE/HgotWhwQ8N7v6Fpp0lPWfaNoFtmt9Z6N0Hrjb2QTR/6037islV?=
 =?us-ascii?Q?0gO1I1KG4dqp3c5SFHN1fQnKOOxwADTd1hF4n0VrTmvG4dyKDyhyzuEdILTM?=
 =?us-ascii?Q?KEVWMJAIhOowFK8SgIxvsOZQfMi4f7a3tiC1Z6XBGaXdFov0H6ikLPtc+b6H?=
 =?us-ascii?Q?LWtB38B7b5M6k85T5jhsRNtGWM7dLEvze53+HggHw+R1C8MuiqN/FutoPw+5?=
 =?us-ascii?Q?R+mDPxMtPETEdxioNxCY7wtgOSyd7J1nKDe19W4iVwwcpvykLz+VnNbJvcbi?=
 =?us-ascii?Q?8GmD6jDH5VXaQEJom5BlpI82m8Ek7t9jpmmWoLf36Ywzqopn5E8GhfJJjEji?=
 =?us-ascii?Q?LMY+Uwe8wFeZAqWKfaGCrO/r0yLOc8Ty69nU1CJjwFwIEmj5md1pMd/ezTGk?=
 =?us-ascii?Q?vouA7BA1UL00tOeV6jU6Qr9hel0JCvfdKYKj2LUL/UL0sXn+8PmCsgZAV5z+?=
 =?us-ascii?Q?h2VkrTKorVaamMWVHYHnexwJ0a1jQS0Upl7MuWTsKm17JTOuPzurPnV+Wr5k?=
 =?us-ascii?Q?11tB7ARexasXCMhd9+mxptCXpDJV4MS2tbdGVD1qJ5Y+96k7ZsuS/mh/x77E?=
 =?us-ascii?Q?airqo7x9Ura8sAU0Ajd5KalVqsY+Py2GLf2swvULZnAij2GNKWD2cNuRiUWP?=
 =?us-ascii?Q?sTHob3VhSs2amSCylfnrkvuwTp+QY+BEsL3tZAYiT/xX2Ntj5/mx2vkGFir9?=
 =?us-ascii?Q?wpOGY3EjbBi1NgGgw4juZbDP0H7Itvpj8iDGV8B4ww6OPmrc5enlwERGdnS8?=
 =?us-ascii?Q?3nX751fegSa8V45+7l6wpgDueASbuBPt2DpP3BBgQFwpg9XbQnHW42tdlju4?=
 =?us-ascii?Q?JhedX/5Pe344NU9liQdyvyMJpo/hVx1TV8Ah33nDYvBqNbZTih8vhrqSW04r?=
 =?us-ascii?Q?Qa8QozLQeDEKTJ1QIRKbDp9nqSe4rNOzwUOJqhp2Wyd3cMxA?=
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
X-Exchange-RoutingPolicyChecked: NEo/SEmY2JrbyK3yU0AOyLgorr1QIJV0sCaOtqpzkLxrU+pfhC/gtSNN1efSxCHdgJX4Ld0+MmT2MPA7lYCJwRso76YxkBEX02xeQix5+6rztvte25lm4WMZy8vwid2GOgeaRzr/zq5Cv+0Ujmg/AAicLAUtHX4oveetsVZR5f93vkB9vkcP+l9F4y/VkmidFAIZdH3K4ah8pvVy7kiuCrZYwA67xLEApiTD8BgXFSMynnFzj77BlrSCZodi85lllkQAbPrHwsswtvPNK33CnYPlIFOwmOBlgLegQ5N56o3KqmS//m7vZxyKWQihdSrbmxddBNcRULNsAObhsfXmMw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB7704.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c7946d27-a193-4e94-72fa-08df5a4fe32f
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 02:05:26.9947
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: fFRvfR+zNZRkPwunMuLwQWRtVtFNYMvRKGmFd5CETXGr5Ik0F8z2l/am0tmFGLqxQRhriLNxcw3rlSywqnI9Cg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB6312
X-OriginatorOrg: intel.com



> -----Original Message-----
> From: Emfox Zhou <emfox@debian.org>
> Sent: Sunday, November 15, 2026 7:18 AM
> To: Xu, Even <even.xu@intel.com>; Sun, Xinpeng <xinpeng.sun@intel.com>; J=
iri
> Kosina <jikos@kernel.org>; Benjamin Tissoires <bentiss@kernel.org>
> Cc: linux-input@vger.kernel.org; linux-kernel@vger.kernel.org
> Subject: [PATCH] HID: intel-thc-hid: intel-thc: rewrite PRD tables on res=
et
>=20
> RxDMA reset takes the DMA configuration down and puts it back, but leaves=
 the
> PRD entries as the controller wrote them. A frame that was queued and not=
 read
> keeps its shortened length, so the next frame runs past the end of the ta=
ble: the
> controller reports a buffer overrun, which is a transfer error and leads =
back into
> the same reset, with the tables still untouched.

Good catch!

>=20
> Write the receive tables again while both engines are paused, before the
> configuration starts them. The configuration is the wrong place for it: o=
n resume it
> runs with a frame that arrived before the suspend still queued.
>=20
> Signed-off-by: Emfox Zhou <emfox@debian.org>
> ---
>  drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>=20
> diff --git a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c b/driver=
s/hid/intel-
> thc-hid/intel-thc/intel-thc-dma.c
> index c80ef8c20..28a1aa97b 100644
> --- a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c
> +++ b/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c
> @@ -211,6 +211,9 @@ static void thc_copy_sgls_to_prd(struct thc_device *d=
ev,
> {
>  	unsigned int i;
>=20
> +	if (!config->is_enabled)
> +		return;
> +
>  	memset(config->prd_tbls, 0, array_size(PRD_TABLE_SIZE, config-
> >prd_tbl_num));
>=20
>  	for (i =3D 0; i < config->prd_tbl_num; i++) @@ -598,6 +601,10 @@ int
> thc_rxdma_reset(struct thc_device *dev)
>=20
>  	thc_dma_unconfigure(dev);
>=20
> +	/* Still paused: the configuration starts the receive engine again. */
> +	thc_copy_sgls_to_prd(dev, &dev->dma_ctx-
> >dma_config[THC_RXDMA1]);
> +	thc_copy_sgls_to_prd(dev, &dev->dma_ctx-
> >dma_config[THC_RXDMA2]);
> +
>  	ret =3D thc_dma_configure(dev);
>  	if (ret) {
>  		dev_err(dev->dev, "Re-config DMA failed during RxDMA
> reset\n");

Thanks for the patch!

Reviewed-by: Even Xu <even.xu@intel.com>

>=20
> base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
