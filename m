Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797410442;
	b=5O00K6x3NmBJYGD8BPCP2Ef18Df0nqx47uKVW1cmeO5LhQxpAhfOKtVIAuIpnT/ug4VA
	 PZH68uSgSJdeJc6tuE1cq0yyTz1a/nD8N9FLLME1KOBGLP1DsS7Bu82Lh1XeYrj0kMH5G
	 y6RiTJFUZE51jKpPOWosCQBmTKmIy4jns8t4WwJCllElOHC/UxZCBGWSLDq1BqZzKQu+B
	 UqLJRNxsghua3RySapNLcmC99gBGlT1DWd3gAEIaMoDrY3afUQmuhjwIEXyhDKY1pi/eA
	 TmerJtnzFVIwvGkmV6iywAFZiIBpwWsFzfGmAZTAc/BroFV4wZJSmGCBlM4TpBMWLFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410442;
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
	bh=xYj6ROG8Od+R6xJphPFFbMxJ/Xhw/CsMV5q4nu6VzF0=;
	b=wmW9BLQa2ClblZ8lxYcDWHukaIUiDV4iuf3Stfo5yVB7TETZTrjaV8BFyoKrNySEJOOx
	 bjXUR+yfE+gXisiq/boIdQ1XtgGVEzM8f9afjrMVmh83wZ7Wkqqo1o4QaevXyWxO/2iBY
	 RoApluCu1CrdIQJPe+JDbQrFjv7vuOiFkrIt4DaVzq5dIfZUj0QJtUKi+54McCpx87mkV
	 wD0lliKjdt/FUsUJL5xDX3Vxa/Y6SES2a1LL47g5X9w1XeQZPJkyX4dwLjGLre5S/4Suh
	 0TTg8LcPcsCDvqPFh62/ZlYdSvw4ncH19xRIn/33XyBM/R197cMkc+uRDIB6byHW1Iw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f3CZsEW+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 027AE606A320;
	Wed, 16 Dec 2026 08:40:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 027AE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f3CZsEW+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797410443; x=1828946443;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=xYj6ROG8Od+R6xJphPFFbMxJ/Xhw/CsMV5q4nu6VzF0=;
  b=f3CZsEW+anwhfbc/nX0RmooY1ATlV50NvwmN+7JWfVbiLJgDT6EzuAgY
   rBPU4HLJWSqLVAXgZ7tQy492MvmUQ6rZh70NfKVDnxIaLj/X1EOj00q7V
   aOqWWbOT7Wtgvvk+G6tEepyE4uZT/qD2WHvnwAsgWzahd1mQP6WL0JkS7
   EAo+2PQ1cFRp9No3uBxNYrIvE4u5wAN5FtLMD78u4Zyed6Tatj3AT7+Cx
   /KXRLcFNVSS5h8XWIha/VayWjx84rrnysZtXYJrur3+nbGUJXx+80RHss
   qz7WF9OhHzMZ/cKPel25m0PFfpBDHEV8iJwyWRp6YG2Ket2LJzzA+MX6m
   A==;
X-CSE-ConnectionGUID: YquUBX2pQMiUzrgRc/eFPg==
X-CSE-MsgGUID: KKe2Xf6sQR2l0bji/C2LIQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6510818"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6510818"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 00:40:06 -0800
X-CSE-ConnectionGUID: 0MFrhd6fRcmS2fQs1Tw2+A==
X-CSE-MsgGUID: soMAikaHQqe6ITpWA2JNAQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17217656"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 00:40:06 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 00:40:05 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 00:40:05 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.35)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 00:40:04 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GECLudBLYWH+hcZcpgEM8qp7kEV8lApz6aH7kxQH0n+psmIctGAVvUTyUa1wragn498Sc6K6T00vwNndtmurUgBslit2RE02UXrs8G58mQpZxNaxH8+/MdqFcaNLAkJDUqtQgdsYlw8Hw24ZaSM7PpvA3ZwKXuld2F1NQRMd4htru4GG052i8dJdn3bSghyWdwMIrRRhkDt2JyYsAeM/xYgjG+41zVFrfJPaIWA524AKxIVI2urzY0H+b+L+MJlXetexxrFQ4PMp/tg4/KmbKjNlB23+zlFZIuiAFgoviUaolRg4d/pZ9oNztJHWkSy/maSGX3TJzYf9jKfJaa9J7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xYj6ROG8Od+R6xJphPFFbMxJ/Xhw/CsMV5q4nu6VzF0=;
 b=kBZ0uI6U1McQZSlTnZB9A3HYbC2pyHjrnbR57i7VDdABWqxu+FepTIBGB8CvKzKXTwxetG7fQrcisDzLcFyJGUI96YqaILFlvzdF2DIT4UJVyHOOn2r2sJVS5NvkNYUYLPuUlIURCQO5l7nC7rr3+TUdy67bN0/TwthGghkAh3Pu5rio3Zr9mGB+J03YGmcrErbmYqibN3cGnspWx1c1rchbsC6JV5YQ81zjGNTbmM4ZFyGNuS9cWxPgdqJcUBhBt6C8jjV+GposR3B2MLcxH85va3AazVDWfw4XkdcjwvM/xY9QVzvXh/zSIK2IhBcdF8xNzYrfF1KxP7Gut9kPuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com (2603:10b6:a03:4e7::5)
 by CY8PR11MB6841.namprd11.prod.outlook.com (2603:10b6:930:62::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 08:40:01 +0000
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5]) by SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5%6]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 08:40:01 +0000
From: "Xu, Even" <even.xu@intel.com>
To: Emfox Zhou <emfox@debian.org>, "Sun, Xinpeng" <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
CC: "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>
Subject: RE: [PATCH v12 4/6] HID: intel-thc-hid: intel-ipts: Add the HID
 device
Thread-Topic: [PATCH v12 4/6] HID: intel-thc-hid: intel-ipts: Add the HID
 device
Thread-Index: AQHdiVCMCwjyai4KTkqd/zFyVqZg/rdfWc8g
Date: Wed, 16 Dec 2026 08:40:00 +0000
Message-ID: <SJ0PR11MB77044690551C5FF295A22C86F45E2@SJ0PR11MB7704.namprd11.prod.outlook.com>
References: <cover.1796968819.git.emfox@debian.org>
 <20261211091726.724817-4-emfox@debian.org>
In-Reply-To: <20261211091726.724817-4-emfox@debian.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB7704:EE_|CY8PR11MB6841:EE_
x-ms-office365-filtering-correlation-id: 744d962b-fc56-4971-4a42-08df5b502c5d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|38070700021|10067099003|261022105027099003|261022075727099003|261022113327099003|261028144727099003|261026135527099003|261026130827099003|261021135927099003|261022115727099003|261026140227099003|261026121527099003|261021130227099003|261021133027099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|261009223327099003|261009221727099003|261009221227099003|261009220027099003|4143699003|5023799004|11063799006|56012099006|3023799007;
x-microsoft-antispam-message-info: YTZTjjM9ZQnwZaDIhUqKwZWaMukD9PfVD8Qotse14K2wVs0UeBm3mIBxenJrq5mm54xMuBKammz1IOjbSBVGH22CiDGxhRiGPl4D3xP4w0pCsKzdrY4LzTKjRKQ/RRSlsudlkfu3Ojw6Sx8HeK83NcvuxeIwzIHrHP+VXBLP3npj2SOGlpMZym82hcO5XMXzc25X/I/QwJx2GzUMx2UxUqDek8bh5TOZGqq8oq7pLjy2cm2nKW8C0KvPYxB4Gk81ySrQFpXLeEu9IQj0i5mWzP/xHd8pvKJZrzhNRjI6WjiERfVmpBOHE3udXxbUzoAYOcz+rvgTfKC6+4dZiO9Fr4IsJBgF5fYu5q+rlz8fXGEPiVbLwUHuUKvGCk/VBE34EwABF7NBl96JQRbmwHWxFsC5yvhVON8nFB0vqa0VJgDk9jKkTU5G8XuJlttOj6mZtJSrzkWmOHFNpyJfsVcsxSbPa2iKhIKkTDkFQib1+3Cez8ujNqo6dXuqQRa1WkKHM8eOA13tFQA6TQjAWY16KPIStYfPxd6c5YtSIMoL41LwFhg34yk1LxaFJ/Tq0+aDKIXE5vJHSOQ9sLzdARBvOoB5FlMmK8hO1/4KrkRa278rdsXZNvI/g6n4UyYGlrAymjCBijzEJ0kYEHzDvKL6Duf46Yh/16LYwMkCCSFbpJbGCTs7BSlHAF8j1glvTK0V/8z1BbZLqfGu6MuPnuaFMW6Zn0t+EgsXxyzB7PCG2X0=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB7704.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261022105027099003)(261022075727099003)(261022113327099003)(261028144727099003)(261026135527099003)(261026130827099003)(261021135927099003)(261022115727099003)(261026140227099003)(261026121527099003)(261021130227099003)(261021133027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(261009223327099003)(261009221727099003)(261009221227099003)(261009220027099003)(4143699003)(5023799004)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?0Dl70cD5VfYp/aBDo/UL0iX8XMv9cYFk8SekFBgVFTSsqs7U/GAceTc7uIhh?=
 =?us-ascii?Q?sVX0aj3+Lf/NGRBTdvpcpS+g4Y/wBBqCqOhh1q7cjLHc5W5evoNpt0FV1IxO?=
 =?us-ascii?Q?Emflv3RrRCAH9r/RR0a6a2tQLFFPTdx0ceCwcN2Dh9eTQutjhNKcZbf5Mn6Y?=
 =?us-ascii?Q?rpYu2kjkHp6aQbCwjmi3/oo70oZ6gR19+qBctRg0cF26xciYUKsl9ZyHlqqF?=
 =?us-ascii?Q?KnCCd9CM0k4R68UKOmFsj2D6Y8Gde2yrtQRQ9krd4n3nU/mGdzhLA1Am2W5b?=
 =?us-ascii?Q?0SXTXns/1hngk7GG34lyVFPQC6o42X1HzNl66y+T4ryP7GOSBRWo2tE/fDBh?=
 =?us-ascii?Q?1kaJLLdAmnPuQ+Et/kqCLo4VD9mqONw9WpzIarmwNTxgkXoWXVZZ+gBgwOHz?=
 =?us-ascii?Q?1urpFQjnAODQyH0XcexzYbG8dhWQWgQUBcITLhhRj7ah7IxkkCi7SVw1IPSO?=
 =?us-ascii?Q?aSz/ZH6McEI/2RiB6BQQWUlBzl8QIKTOMkQcfUmYhRcFMIImnXjbmh//oKTP?=
 =?us-ascii?Q?jihjz87X5eeXA1F6Mu2KXUJC7LGHSbuvGHcIKE1jK6DlsgdRYH9GJUBAmVH0?=
 =?us-ascii?Q?n2d8L12oG1n3INDO7Nph0IoDSlWlUcTJDWiCKwlCOqHzrVUBpCX8sYYcLAB0?=
 =?us-ascii?Q?8slrI+NeKFD3qNkBI2zNWqku7ZVetDZAHoPnQ78LjhcV1YC+TzbQA2LofQtT?=
 =?us-ascii?Q?CgQKjjAlCN6T6WHztQJfoDY6WsDSPq7qusqKInr3tRWE27BDbtZSZfrfj56B?=
 =?us-ascii?Q?Tc5PNaq7RpshtpfTlfXzW4vzkZr/wo7+XDrdY5GfarLlAgQdoNoFMSzeLsaR?=
 =?us-ascii?Q?t/+8a7XxKoLj/4hNqhmuJsr8egBeIVuUiwihArdlQCYTDIn3uNMP4vgD1M4i?=
 =?us-ascii?Q?4LMNJTEUGWW09H/dsSqCmJrO/jl0+UrgzYC0GKT+y1SoWJMj/Ku40XKKdHdo?=
 =?us-ascii?Q?JngY1eutqIjX9M0AwiVPyC/ObRETlnfpbUJxYr5d2MntziPoiU5aQAUMQnLo?=
 =?us-ascii?Q?kwLOGWoQNWCtWjkDalCQKO5b96sDH4O3Ju2JVibSeMSSeVaAb/KZ8xvW+qpQ?=
 =?us-ascii?Q?4wp9jluymcm9s4tsgg7yjOfZ9llUczNbIf/GZEPeWkXP5tiK7djy3uH8WTPw?=
 =?us-ascii?Q?KenMNV6VVz/fv10Q6EX8M+m+izpMKp4Y8i+J86BJiaFWrjXWFYOQnRO4MAdp?=
 =?us-ascii?Q?XZ/CZPMm/np269x/Zq73EHqpKsyWr1PzNj6lEkMK7l3btl3y0thk6wqMxecD?=
 =?us-ascii?Q?Q96eQ/xO2HiVeYB/bdVeFkO7ZCJ3ZrbItdKjAIMnVKAIX8xm1cct8uerFw7M?=
 =?us-ascii?Q?LsWxYQ1b4wX7EIiH7odOOB3sCwcMtxNqTn7gNTyy/PE/N4uu/yeZLnF2sixq?=
 =?us-ascii?Q?ENJrgw5pg8zhazgX6idwRFxhqmVKHws7j8VTB9eBWtWWJUcTZRz0IJ8g79rf?=
 =?us-ascii?Q?uL60fKutaVjof1IYhWpiaXlrUzlMYi1YURLTvTVjY/xBenD0vnFzZTD22xqG?=
 =?us-ascii?Q?/ctoO1kSUd9DbafzWgT2RJclj6/UAiMG+0w+QzY/eCIQEuVwhlM4G9/myZNq?=
 =?us-ascii?Q?jCbAY+cnIh5IXKI9bwAF4lWrHpnIshI+2bJGV9p/eSLCORHmFlq7ZzH+utMV?=
 =?us-ascii?Q?dKx1eLmPu3RaXPA6Ac2TQ3wlnEdVosPhoXag4sEpxiqF2yIzF4aDlaXSyPTz?=
 =?us-ascii?Q?4FtWINKRflecSfpO/1M/wjFrnN93/60RMf3Ew0iDGKZ903H3?=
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
X-Exchange-RoutingPolicyChecked: aX/Km8VkIvXxiafo/tNhrdf8HYlMo9vJlhZsgp10ch6HvSdKfkfkYWTY1FYTVikFkZyGZBP3Rqxr55PGbGRZs3cd5N5kAJVm/NfNTomQIVvJoqUO8tQuPsiESx9g7XqEhjuxNvlezMbJIDULxWRtILCmAV99XeYLVdUGZicdfsN99DEHSclmT7hKhNL4aqS63L96yr4V+PeCXlD1nuN8L6Gwt9T4cxwQb+S0uMGvovEGvOD5aRTABRtZFiAoxN7Mw/kgantt8exdoXbGEcJH4cUQsitxZahqkTiBCnCxjJjx3Dgb0Zu4IObIf8TC+t7gO34jQ1msgr1N1yKHyFwESQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB7704.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 744d962b-fc56-4971-4a42-08df5b502c5d
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 08:40:00.9426
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Qr1NfRgQUG00Kkf+z9pmm13piswm41furgSiXWs6imPbs6Gc2nhHIvCU/mCk4zo7zjLB8sy2JEWh7/Z8zPpyfA==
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
> Subject: [PATCH v12 4/6] HID: intel-thc-hid: intel-ipts: Add the HID devi=
ce
>=20
> Register the HID device in probe and implement its callbacks, with the de=
scriptor
> and feature handshakes.
>=20
> port_start() and port_stop() run on every system sleep; adding and removi=
ng the
> HID device there wasted work and destroyed the hidraw node each time.
>=20
> Signed-off-by: Emfox Zhou <emfox@debian.org>
> ---
>  drivers/hid/intel-thc-hid/Makefile            |   1 +
>  .../hid/intel-thc-hid/intel-ipts/ipts-hid.c   | 287 ++++++++++++++++++
>  .../hid/intel-thc-hid/intel-ipts/ipts-hid.h   |  10 +
>  .../intel-thc-hid/intel-ipts/ipts-protocol.c  |   4 +
>  .../hid/intel-thc-hid/intel-ipts/pci-ipts.c   |  12 +
>  5 files changed, 314 insertions(+)
>  create mode 100644 drivers/hid/intel-thc-hid/intel-ipts/ipts-hid.c
>  create mode 100644 drivers/hid/intel-thc-hid/intel-ipts/ipts-hid.h
>=20
> diff --git a/drivers/hid/intel-thc-hid/Makefile b/drivers/hid/intel-thc-h=
id/Makefile
> index a3d6f8b18..34e8aaeb2 100644
> --- a/drivers/hid/intel-thc-hid/Makefile
> +++ b/drivers/hid/intel-thc-hid/Makefile
> @@ -23,5 +23,6 @@ intel-quicki2c-objs +=3D intel-quicki2c/quicki2c-protoc=
ol.o
>  obj-$(CONFIG_INTEL_IPTS) +=3D intel-ipts.o  intel-ipts-objs +=3D intel-i=
pts/pci-ipts.o
> intel-ipts-objs +=3D intel-ipts/ipts-protocol.o
> +intel-ipts-objs +=3D intel-ipts/ipts-hid.o
>=20
>  ccflags-y +=3D -I $(src)/intel-thc
> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts-hid.c b/drivers/hi=
d/intel-thc-
> hid/intel-ipts/ipts-hid.c
> new file mode 100644
> index 000000000..570a8396c
> --- /dev/null
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts-hid.c
> @@ -0,0 +1,287 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * HID device for THC ports in IPTS mode.
> + */
> +
> +#include <linux/hid.h>
> +#include <linux/string.h>
> +
> +#include "ipts-hid.h"
> +#include "ipts.h"
> +
> +static bool thc_ipts_idle(const struct thc_ipts *idev) {
> +	return !READ_ONCE(idev->recover_pending) &&
> +	       !READ_ONCE(idev->recovering) &&
> +	       !READ_ONCE(idev->stopping);
> +}
> +
> +static int thc_ipts_hid_parse(struct hid_device *hdev) {
> +	unsigned long timeout =3D
> msecs_to_jiffies(THC_IPTS_REQ_TIMEOUT_MS);
> +	struct thc_ipts *idev =3D hdev->driver_data;
> +	unsigned int retries =3D 0;
> +	u64 zero =3D 0;
> +	int try =3D 0;
> +	int ret;
> +
> +	/* A descriptor from a previous start is not this one's. */
> +	WRITE_ONCE(idev->have_desc, false);
> +
> +	while (try < THC_IPTS_REQ_TRIES) {
> +		/* An answer that landed after a wait expired is taken here. */
> +		if (smp_load_acquire(&idev->have_desc))
> +			break;
> +
> +		/* The controller ignores the eight byte argument. */
> +		ret =3D thc_ipts_send(idev, THC_IPTS_TX_GET_DESC, &zero,
> +				    sizeof(zero), NULL);
> +		/*
> +		 * Both dropped the frame: try again.
> +		 */
> +		if (ret =3D=3D -EAGAIN || ret =3D=3D -ETIMEDOUT) {
> +			if (++retries > THC_IPTS_REQ_TRIES ||
> +			    !wait_event_timeout(idev->wq,
> +						thc_ipts_idle(idev), timeout))
> +				break;
> +			continue;
> +		}
> +		if (ret)
> +			return ret;
> +
> +		try++;
> +		wait_event_timeout(idev->wq, READ_ONCE(idev->have_desc),
> +				   timeout);
> +	}
> +
> +	/* Pairs with the release in thc_ipts_descriptor(). */
> +	if (smp_load_acquire(&idev->have_desc) && idev->desc_len > 0) {
> +		/* The receive buffer holds more than a descriptor may be. */
> +		if (idev->desc_len > HID_MAX_DESCRIPTOR_SIZE) {
> +			dev_err(idev->dev,
> +				"report descriptor of %zu bytes is too large\n",
> +				idev->desc_len);
> +			return -EINVAL;
> +		}
> +
> +		return hid_parse_report(hdev, idev->desc, idev->desc_len);
> +	}
> +
> +	dev_err(idev->dev, "controller did not return a report descriptor\n");
> +
> +	return -ETIMEDOUT;
> +}
> +
> +static int thc_ipts_get_feature(struct thc_ipts *idev, unsigned char rep=
ortnum,
> +				u8 *buf, size_t len)
> +{
> +	unsigned long timeout =3D
> msecs_to_jiffies(THC_IPTS_REQ_TIMEOUT_MS);
> +	/* Given by the send below, which only a frame that went out gets. */
> +	unsigned int seq =3D 0;
> +	int ret;
> +
> +	/*
> +	 * One request at a time, and the wait happens without the lock: a
> request
> +	 * from the handler thread would wait for itself.
> +	 */
> +	mutex_lock(&idev->feature_lock);
> +
> +	/*
> +	 * The answer carries only the ID, so a late one cannot be told from th=
e
> +	 * next: after a timeout the channel stays shut.
> +	 */
> +	if (idev->feature_off) {
> +		mutex_unlock(&idev->feature_lock);
> +		return -EIO;
> +	}
> +	if (idev->feature_pending) {
> +		mutex_unlock(&idev->feature_lock);
> +		return -EBUSY;
> +	}
> +
> +	WRITE_ONCE(idev->feature_done, false);
> +	idev->feature_id =3D reportnum;
> +	idev->feature_pending =3D true;
> +	mutex_unlock(&idev->feature_lock);
> +
> +	/*
> +	 * A refusal wrote nothing: the channel stays open.
> +	 */
> +	ret =3D thc_ipts_send(idev, THC_IPTS_TX_GET_FEATURE, &reportnum, 1,
> &seq);
> +	if (ret) {
> +		mutex_lock(&idev->feature_lock);
> +		idev->feature_pending =3D false;
> +
> +		/*
> +		 * The frame may be out there: its answer cannot be told apart.
> +		 */
> +		if (ret =3D=3D -ETIMEDOUT)
> +			WRITE_ONCE(idev->feature_off, true);
> +		mutex_unlock(&idev->feature_lock);
> +
> +		if (ret =3D=3D -ETIMEDOUT)
> +			dev_err(idev->dev, "feature report %u not
> acknowledged\n",
> +				reportnum);
> +
> +		return ret;
> +	}
> +
> +	wait_event_timeout(idev->wq, READ_ONCE(idev->feature_done) ||
> +			   READ_ONCE(idev->recover_seq) !=3D seq ||
> +			   READ_ONCE(idev->recover_pending) ||
> +			   READ_ONCE(idev->recovering) ||
> +			   READ_ONCE(idev->stopping), timeout);

Please considering if so many recover_xxx variables are needed.

> +
> +	mutex_lock(&idev->feature_lock);
> +	/* An answer that landed while the wait was expiring counts too. */
> +	if (!idev->feature_done) {
> +		/*
> +		 * A reset dropped whatever was queued: nothing to wait for.
> +		 */
> +		if (READ_ONCE(idev->recover_seq) !=3D seq ||
> +		    READ_ONCE(idev->recover_pending) ||
> +		    READ_ONCE(idev->recovering) ||
> +		    READ_ONCE(idev->stopping))
> +			ret =3D -EIO;
> +		else
> +			ret =3D -ETIMEDOUT;
> +
> +		idev->feature_pending =3D false;
> +		/*
> +		 * Only a timeout leaves a frame out there.
> +		 */
> +		if (ret =3D=3D -ETIMEDOUT)
> +			WRITE_ONCE(idev->feature_off, true);
> +		mutex_unlock(&idev->feature_lock);
> +
> +		if (ret =3D=3D -ETIMEDOUT)
> +			dev_err(idev->dev, "no feature report %u\n",
> reportnum);
> +
> +		return ret;
> +	}
> +
> +	/* The payload is the report as user space writes it: ID first. */
> +	len =3D min(len, idev->feature_len);
> +	if (len)
> +		memcpy(buf, idev->feature, len);
> +	idev->feature_pending =3D false;
> +	mutex_unlock(&idev->feature_lock);
> +
> +	return len ?: -EPROTO;
> +}
> +
> +static int thc_ipts_hid_raw_request(struct hid_device *hdev,
> +				    unsigned char reportnum, __u8 *buf,
> +				    size_t len, unsigned char rtype,
> +				    int reqtype)
> +{
> +	struct thc_ipts *idev =3D hdev->driver_data;
> +	u32 code;
> +	int ret;
> +
> +	if (!buf || !len)
> +		return -EINVAL;
> +
> +	if (reqtype =3D=3D HID_REQ_GET_REPORT && rtype =3D=3D
> HID_FEATURE_REPORT)
> +		return thc_ipts_get_feature(idev, reportnum, buf, len);
> +
> +	if (reqtype !=3D HID_REQ_SET_REPORT ||
> +	    (rtype !=3D HID_OUTPUT_REPORT && rtype !=3D HID_FEATURE_REPORT))
> +		return -EOPNOTSUPP;
> +
> +	code =3D rtype =3D=3D HID_OUTPUT_REPORT ? THC_IPTS_TX_OUTPUT :
> +					    THC_IPTS_TX_SET_FEATURE;
> +
> +	ret =3D thc_ipts_send(idev, code, buf, len, NULL);
> +	if (ret)
> +		return ret;
> +
> +	/* The raw request returns a byte count, which hidraw forwards. */
> +	return (int)len;
> +}
> +
> +static int thc_ipts_hid_start(struct hid_device *hdev) {
> +	return 0;
> +}
> +
> +static void thc_ipts_hid_stop(struct hid_device *hdev) { }
> +
> +static int thc_ipts_hid_open(struct hid_device *hdev) {
> +	return 0;
> +}
> +
> +static void thc_ipts_hid_close(struct hid_device *hdev) { }
> +
> +static const struct hid_ll_driver thc_ipts_ll_driver =3D {
> +	.start		=3D thc_ipts_hid_start,
> +	.stop		=3D thc_ipts_hid_stop,
> +	.open		=3D thc_ipts_hid_open,
> +	.close		=3D thc_ipts_hid_close,
> +	.parse		=3D thc_ipts_hid_parse,
> +	.raw_request	=3D thc_ipts_hid_raw_request,
> +};
> +
> +/**
> + * thc_ipts_hid_remove - Destroy the HID device of the port
> + * @idev: port to remove the HID device from
> + *
> + * The port is torn down before this, so no frame can reach the device
> +while
> + * it goes away.
> + *
> + * Context: Can sleep.
> + */
> +void thc_ipts_hid_remove(struct thc_ipts *idev) {
> +	if (!READ_ONCE(idev->hid))
> +		return;
> +
> +	hid_destroy_device(idev->hid);
> +	WRITE_ONCE(idev->hid, NULL);
> +}
> +
> +/**
> + * thc_ipts_hid_add - Register a HID device for the port
> + * @idev: port to add the HID device to
> + *
> + * hid_add_device() asks the controller for its report descriptor, and
> +that
> + * handshake runs over the DMA engines, so the port has to be up already=
.
> + *
> + * Context: Can sleep.
> + * Return: 0 on success or a negative error code on failure.
> + */
> +int thc_ipts_hid_add(struct thc_ipts *idev) {
> +	struct hid_device *hdev;
> +	int ret;
> +
> +	hdev =3D hid_allocate_device();
> +	if (IS_ERR(hdev))
> +		return PTR_ERR(hdev);
> +
> +	hdev->ll_driver =3D &thc_ipts_ll_driver;
> +	hdev->bus =3D BUS_PCI;
> +	hdev->vendor =3D idev->vendor;
> +	hdev->product =3D idev->product;
> +	hdev->version =3D le32_to_cpu(idev->cfg.revision) & 0xffff;
> +	hdev->dev.parent =3D idev->dev;
> +	hdev->driver_data =3D idev;
> +	snprintf(hdev->name, sizeof(hdev->name), "intel-ipts %04X:%04X",
> +		 idev->vendor, idev->product);
> +	strscpy(hdev->phys, dev_name(idev->dev), sizeof(hdev->phys));
> +
> +	ret =3D hid_add_device(hdev);
> +	if (ret) {
> +		hid_destroy_device(hdev);
> +		return ret;
> +	}
> +
> +	WRITE_ONCE(idev->hid, hdev);
> +
> +	return 0;
> +}
> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts-hid.h b/drivers/hi=
d/intel-thc-
> hid/intel-ipts/ipts-hid.h
> new file mode 100644
> index 000000000..b8944d203
> --- /dev/null
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts-hid.h
> @@ -0,0 +1,10 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +#ifndef _IPTS_HID_H_
> +#define _IPTS_HID_H_
> +
> +struct thc_ipts;
> +
> +int thc_ipts_hid_add(struct thc_ipts *idev); void
> +thc_ipts_hid_remove(struct thc_ipts *idev);
> +
> +#endif /* _IPTS_HID_H_ */
> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c b/drive=
rs/hid/intel-
> thc-hid/intel-ipts/ipts-protocol.c
> index 2ee43c630..462ef8d67 100644
> --- a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
> @@ -377,6 +377,10 @@ int thc_ipts_start(struct thc_ipts *idev)
>=20
>  	thc_interrupt_enable(idev->thc, true);
>=20
> +	/* A resume starts the port again, the HID device is still there. */
> +	if (READ_ONCE(idev->hid))
> +		WRITE_ONCE(idev->state, THC_IPTS_UP);
> +
>  	return 0;
>  }
>=20
> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c b/drivers/hi=
d/intel-thc-
> hid/intel-ipts/pci-ipts.c
> index c45189636..271b12bbb 100644
> --- a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
> @@ -14,6 +14,7 @@
>  #include <linux/workqueue.h>
>=20
>  #include "intel-thc-dev.h"
> +#include "ipts-hid.h"
>  #include "ipts.h"
>=20
>  /* One page per PRD entry; a larger frame cannot be received. */ @@ -467=
,6
> +468,16 @@ static int thc_ipts_probe(struct pci_dev *pci, const struct
> pci_device_id *id)
>  		return ret;
>  	}
>=20
> +	/* The descriptor handshake needs the port, so the device goes last. */
> +	ret =3D thc_ipts_hid_add(idev);
> +	if (ret) {
> +		thc_ipts_stop(idev);
> +		thc_ipts_buf_free(idev);
> +		devm_free_irq(idev->dev, idev->irq, idev);
> +		return ret;
> +	}
> +	WRITE_ONCE(idev->state, THC_IPTS_UP);
> +
>  	dev_info(idev->dev, "controller %04x:%04x rev %u\n",
>  		 idev->vendor, idev->product, le32_to_cpu(idev->cfg.revision));
>  	dev_dbg(idev->dev, "spi cfg 0x%08x, rx %zu tx %zu bytes\n", @@ -480,6
> +491,7 @@ static void thc_ipts_remove(struct pci_dev *pci)
>  	struct thc_ipts *idev =3D pci_get_drvdata(pci);
>=20
>  	thc_ipts_stop(idev);
> +	thc_ipts_hid_remove(idev);
>  	thc_ipts_buf_free(idev);
>=20
>  	/* Free the handler before the vector goes. */

Please considering remove unnecessary comments in the code. Others are fine=
 to me.

