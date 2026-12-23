Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798003243;
	b=piLlm5879W57rgldgXMqltnpQ5FdCJId4r5aOTihkBZF0ndIopPFB0/HQiwLqCDfP9pp
	 I9MTG4hGfCXivJ22rOQD1o2HUuneqTsclZz/yDodRMxhG3lkfSZvYglrXApSrJXOkd8/L
	 cjZfylV8TZLqZLw8/j/mam3vkGgEsINFVFyHm7xZQZYpfjAuYPysYvfZYRj53FGTdN+Jy
	 voRr14xjRYrDISqQNGP296/bnsVT9SfiUV96IJgknOzFtCwwVAf5kg6Mg1pNzByUcmqas
	 t4qcjqABtDJGtaowVeeoirj4I/H4ryU8vkvdIDlsn7WNolI3wfFmSMxxsOw/6+8sBHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798003243;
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
	bh=PS1YRYXuJqFogYTHd0hQ4dkn+DPQJ2zqtCJ23azeVxg=;
	b=jmf3SCoYByYvsCHtiGOShOyrjAmAXiHf7zUs1qjSHAyHgkGFR2LtulQdnNi8P4MdPwq6
	 WfYEmCOYStPQ/8L3wB08vs0/yaPZsaPs2O3/FbhrPux3tZwk2SgXKvUeCpsaof9SGZRgH
	 ROBBUSj/SpAKaWmx3nsZ+poz61t6KBz4/E7qd+k5tWa2hEpxb1d68swvlpEMWHz8aDqSK
	 0QeCJfxooi1Q40rCR876qyukNxHrP2nep5eQZyMHIj8RrZER/6GBL/94NW3bBEj1ozOBk
	 IDCEa7FNc701LEHCjDB0jkKU2YEsK6NPYPnaRmE22DybMRyWXKLfdClKLwqIywgT3Eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gauhf1ut;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87933606A333;
	Wed, 23 Dec 2026 05:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87933606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gauhf1ut
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798003243; x=1829539243;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=PS1YRYXuJqFogYTHd0hQ4dkn+DPQJ2zqtCJ23azeVxg=;
  b=gauhf1utrQGl2BCthPR7VWdd0Y+H9SnawVEhw1TWBGcMX6rSYY757gMn
   goJNdydQT3ZxMEwmJxCI6reuDCNynJRKLh+Vo1J5ZTIZhVus76DD3WgQe
   g6rczZ4F01K4QLhNpf14b3JK5MeHp+PYoKGlcPtj1yKkPPwSMFAPEdQOj
   PkgV9UEII6fvGZVWO7it2Nf0NKqg0Htt1QzJqjMwaZYjnwiBZ3vd6CKEd
   EiYZa7c9e9vfjCwi/iFrWAlIqStZIhFy9UIf4gmspJJ4S3UJw/T1d5Lny
   +zLmq1mAlt0Fb4TaDfZRiuOqQR3m0wxipPpeytOFoNDNE1On4jLxQd8Ef
   A==;
X-CSE-ConnectionGUID: usZuMEKISU26kHXCDurOoA==
X-CSE-MsgGUID: C5lZ6S1MS5aGKl0yKKWQug==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7139573"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7139573"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 21:20:42 -0800
X-CSE-ConnectionGUID: NFZUVtTwTFCE85jxq7wvCQ==
X-CSE-MsgGUID: D4DLBS2oQJqwj5QQ4rtR2A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="10785945"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 21:20:42 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 21:20:41 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 21:20:41 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.14)
 by edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 21:20:40 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aQF57I8XsgZn7oK13FEd6zr89mFUF5BgWnTjzu8LUKVaCcOpIyeDykMeBQmAzXBImf7EqZ+07fRw665cCQNGQerL6vTjftf5R70R9BVx4p408eAO6fOMoe1usAQGG8Fc3uPiAwHigcN1Y4rGbdRjLvfYwtUUIl5MJlXfwyT/12+zF9A7aYxBHxUVAUraaUs3fN8U5IyCjiSpnLkbppIAIkXnjKW+XkECmW4k2+2dL3gjihgZJxuaF7kXZiauGMGDgDMNYy/ZPC6G5x4xem/pd1idRRgIaphn7tHp/GEVUi4NVE4IlAs7ij5+edhqg2OU62E2lw8lgqIwmFit835Twg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PS1YRYXuJqFogYTHd0hQ4dkn+DPQJ2zqtCJ23azeVxg=;
 b=UZY1Gz/qDxCiF0hYvguGScfl955wqxZMFPCOhkuRnQL/CDfCfdQGXA77595zOwM3ydKlfPBNWa1as/8NJ8ULfr6yOa/oFCcPrtjm0RzyMnPrOm5t4cVenCbXB8faE2iCVyrx/PDaUkj98nIDSYW6QKSPp8+T/9B/kMer6akmewT0VA/ewGcARxau/XY1hRO8xmlm07O2l5d9XOvtqnUjCZRyIi+1jjqgnz/zlHgbh2YNE8TVQdfzCm/Qcir0q0qzqkwnnCkGDiloyyK+btoMgY+tHNHWhfyj9lhitqlX+QmSXCdLeKcYxUoeDVksvtKDiWbF8zpeZxBdGFhkRHrzNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com (2603:10b6:a03:4e7::5)
 by DM3PPFF2E67D388.namprd11.prod.outlook.com (2603:10b6:f:fc00::f60) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 05:20:37 +0000
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5]) by SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5%6]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 05:20:37 +0000
From: "Xu, Even" <even.xu@intel.com>
To: Emfox Zhou <emfox@debian.org>, "Sun, Xinpeng" <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
CC: "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>
Subject: RE: [PATCH v14 3/6] HID: intel-thc-hid: intel-ipts: Receive reports
Thread-Topic: [PATCH v14 3/6] HID: intel-thc-hid: intel-ipts: Receive reports
Thread-Index: AQHdke7yUuJWrT1YTUaeMtylDwf1uLdp+Xxw
Date: Wed, 23 Dec 2026 05:20:37 +0000
Message-ID: <SJ0PR11MB77040324506D46AA53E38719F427A@SJ0PR11MB7704.namprd11.prod.outlook.com>
References: <20261222083114.4-1-emfox@debian.org>
 <20261222083114.4-4-emfox@debian.org>
In-Reply-To: <20261222083114.4-4-emfox@debian.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB7704:EE_|DM3PPFF2E67D388:EE_
x-ms-office365-filtering-correlation-id: 93d085ba-b33f-4941-abc1-08df60b47a5e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|6133799003|38070700021|18002099003|22082099003|10067099003|3023799007|261009223027099003|261028144727099003|261102123227099003|261026121527099003|261022115727099003|261026140227099003|261026130827099003|261021121427099003|261021123027099003|261021130227099003|261021133027099003|261022113327099003|261022105027099003|261022075727099003|261026135527099003|261021135927099003|4143699003|5023799004|11063799006|56012099006;
x-microsoft-antispam-message-info: pfsLDFAm2MSFmwc0N4xOumDTdHwsWaBPgB9FXKvOchy0ph/IrdbCYfaolOXOPtNsLLXZZsPd8ccfHOWeGsYgGhWe1MnMz8jtkGwtk6XLS5DZVVllnN+aAncfzUeLmMKuwdh65jeiopMIoioQ4wNEuqRbSsyVeOmWw/qGgkurPQwXQ75Sa/yutuwn8LyKxRr+HucmvYpsMImIX73cLPtSDVCe/QOpwslQFjrPp463vPJHuTbAqaKb4uFemiT4wCooMTSaafMduqsLxuQNA1t7MYzT4JtArkBZZLKmhZk1A0C+mc42/ZetbYdVSTACJFNGd9fgHf1eK3SsLOPkJKavOT1PDvH489QJOCQG1/ypHkTuFdg4IOOIFh15if1MVG/+ry4Jo7DrThzWCGEOpXgMMfX/DianxvBBuaU3IkEFfFedxqKDmiJ9VbrZ10e6QezaR3cx+ldeMEgXDNvdByY2K1sUGLeNMHoSoYfGoLmUvX6cl4uPoajER5KvEUZqu2SDsNrF3IoIbG7PZADVlu9g5UKlFtn98NaDxcSsQID+tCjm0WaSgKQFo9u065E+g6fJagZjkBhrYjyRzGA0/Rz9Mo8BwZs3jT32sQG6opczHZtYCD81sDZQgEqIV39OR7kNxkxp+lHQLpS0WcA7/9cosUeiHjHGjSWcAQKMVIxS+iLTW9svErzKcFV5e2PdjHtoQYKbljnM5Qu/jKOVDFM++M48jklsZKFtghNDWi8gbIQ=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB7704.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(6133799003)(38070700021)(18002099003)(22082099003)(10067099003)(3023799007)(261009223027099003)(261028144727099003)(261102123227099003)(261026121527099003)(261022115727099003)(261026140227099003)(261026130827099003)(261021121427099003)(261021123027099003)(261021130227099003)(261021133027099003)(261022113327099003)(261022105027099003)(261022075727099003)(261026135527099003)(261021135927099003)(4143699003)(5023799004)(11063799006)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?q7csiQObWIysrNDLagBX3V7ioi0voXIdZsZ+pXBNk8uIlL8tgK8TGSkN/yJg?=
 =?us-ascii?Q?Fk7xNJn7ZDI+YPLuaij7JDu/7//KMrf4FL07kBqNEXms5dLLvn8G2iel+134?=
 =?us-ascii?Q?wxb2D2rsW9Ig/jJct40OTa4MIDq7NTTE6b4gH1YmTGo8AUr8f1a7mTRxnkrU?=
 =?us-ascii?Q?ThULiSeMr7A1a1cVSbMRukBIIQQm0hFc9Nmjwhgped3KU/vHkyGbEPmz81u/?=
 =?us-ascii?Q?fIC/RymxcTTe+cg/+RfPDmjVHbafy8G9NZesna0lpiS2fB+Hhf2/Bcyihcg1?=
 =?us-ascii?Q?rsCkEGsIY0w07DtqrygHjeymuB3XSLMQpy6mbyGhs/C0IsPZNQ4N/dtnbMO5?=
 =?us-ascii?Q?0LXrQUBLZeNJRk0inroHruWTYPjavK2kYiDhxe0Yxde0PoHTEZM5UwNH63UF?=
 =?us-ascii?Q?NHozXKvhHVe0hzB41a7l97pUurMuuoFatboSciw2sMIDhKQ6LUSGztJn+wgh?=
 =?us-ascii?Q?FH4nHh18EAAi33TazNGJTjpJwBvepzfx16aP6qYvLak8favq1nAvjXXTLauD?=
 =?us-ascii?Q?h2ZE/TISx7xOAVqBjlTDcJmZAHoY7DqUlFh4kVObK/hPqN/NLKyKxzRna+WW?=
 =?us-ascii?Q?6Ws1SWr9l8dWyeXAtW8toxQQ4c2Wvy6vdq7o72apJGC+7wxCO3JKPqz7dNpt?=
 =?us-ascii?Q?fTdbicerKjpn6IRC1y00F1KNnr/ibC99kcMTEbfqwUJlme49jorwEo6x1HdY?=
 =?us-ascii?Q?v8AFOty/Nfm6bf8I92Ej8iSoNlZ0I/Zd3N1qpvX3QbevHrbrUaPNr9KOpIAr?=
 =?us-ascii?Q?q2CQhcmHvtQLqqHAElcoQtVRznDTo46iCj7tvujYYFiCs/3umY0ekk85EV5m?=
 =?us-ascii?Q?YSSwkkJXfMXRAYZ932VT3X6xBVzy2JW8uzkI5+gKEwE8Jbx4N9NsXIeT1qiS?=
 =?us-ascii?Q?3w+OCsrsnAVJSkl1b2IPQNAbMq5uUSqVagzxXeMv+/Ip7RrqbHMjo69dUvJ9?=
 =?us-ascii?Q?vBLv0QsuSNr7hV3vVuOsNSVYJ8VdnOtFl4ACT7vL6Rycx1LrH50fWKX19EGf?=
 =?us-ascii?Q?EJtAOSm8QmrVuqI4GD8w+srFdxFXX+/6ISC2icOam1qxf257m/0DyScmwxEE?=
 =?us-ascii?Q?jE1LD5Lwa9GWguC4ROpssY2QJDYlLT99Gem944r+3edSSL9FT6Ntnjf49n6M?=
 =?us-ascii?Q?AvfkyOtWpI9iuVR28PqQVsrslJ/zk9e0WrTtzPQ09mMjR6xiPCOIUKNbXsGY?=
 =?us-ascii?Q?jwUFS1tMauv6+dfl6iMVZ9FU9dhLwpdyj8wdFmPL/+jNXXhJ8vdeM8Fu2ss8?=
 =?us-ascii?Q?spkczd+XlNzX7J5MpYaUSvjkLALXyuiYK2NV9+xRL6UhIwpYidODwEdRCVi7?=
 =?us-ascii?Q?7yVL7gR5xxmQqtTd4AfyZmJ1CPPi5/5ISKRG7Sp/vle6X0BRBEpW4ovz2pmC?=
 =?us-ascii?Q?BsiQdmMUwi1ewy3iGLIFAikB+X1jliMdW8PkA7liRv5NQFgJuO+Ec3pJsnIl?=
 =?us-ascii?Q?A2n4gfMayuZziloSUwM/Y/NpUEENVP1kGFTEJaRlteJPbHNXEQYGW7C5pZuD?=
 =?us-ascii?Q?fZRa/fz4LDcn3GRyfBlBVXHzlFlmrQz/oCPeQVlgLEL+w3wkZaKR9huTXDfx?=
 =?us-ascii?Q?nmZ8tpPiW1vgAOr0GsmyHUxkwz761TiPRLiA7WqiZ0REvtQ6/o89uQZKmAqT?=
 =?us-ascii?Q?ZEpbuehmsQ225ewh2Eal5OcH9RBA1xZSi9NcABkg5pSRnl3dpBRS6WpTJnbX?=
 =?us-ascii?Q?A0JbW1wLnuuNucQadpCcjR6JW9joMVlGsTVXmq1Ttvh2xTGi?=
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
X-Exchange-RoutingPolicyChecked: eCOKqbgo5W24/84icW6178DJ458UZdB1ieq2C9Nz0B+R8RDnG1U0XCxeiJwfGqUDoo/0HCkXpqMz9GuO/IgLryOY7Ty0xgx7fRVHJPtbqZ93RxvmJe0ih5utHGYQyJ5kYCrdlre0uKY0hxYEfMgMJRRxRddeVRSoZ5H8HP5nOrr+MrmVGqnqLrvBziJpAsVYHXwZGwDlapb7QNb31EpBLpc+4oOYF4NPMsZvmHh9NkYfAifoWIs7NwYaaiV2Hce7X++kQ9QHpAlG2dXgIsRsFPJ/TMRA79H2PGW4NrxAiG7cm5ZNcOrKLsfk5UcqSLGuyu1+4uTH150BOWZ3478pAg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB7704.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 93d085ba-b33f-4941-abc1-08df60b47a5e
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 05:20:37.3266
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 3OLOKYzw8groinXBP9i1WyQiKnrlSGEkhepBM21DB9TZ43Zhtrv/0BV8R3jxwtYuiyRkaL0WApcrKVoR0RMbFw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPFF2E67D388
X-OriginatorOrg: intel.com

hi, Emfox,

Since some of the review comments overlap, I've summarized them together he=
re:
1. Based on the current patch, NONE and STOPPED are handled essentially the=
 same way during normal operation, for example:
if (state !=3D THC_IPTS_RECOVER_NONE &&
    state !=3D THC_IPTS_RECOVER_STOPPED)
    return;
If the driver doesn't actually need to distinguish between these two states=
, would it be clearer to consolidate them into a single state, THC_IPTS_REC=
OVER_IDLE? This would also simplify some other parts of the code, for examp=
le:
unsigned int state =3D READ_ONCE(idev->recover_state);

for (;;) {
    if (state !=3D THC_IPTS_RECOVER_NONE &&
        state !=3D THC_IPTS_RECOVER_STOPPED)
        return;
    if (cmpxchg(&idev->recover_state, state,
            THC_IPTS_RECOVER_QUEUED) =3D=3D state)
        break;
    state =3D READ_ONCE(idev->recover_state);
}

Change to=20

static void thc_ipts_request_recover(struct thc_ipts *idev)
{
    if (cmpxchg(&idev->recover_state,
            THC_IPTS_RECOVER_IDLE,
            THC_IPTS_RECOVER_QUEUED) !=3D THC_IPTS_RECOVER_IDLE)
        return;

    schedule_work(&idev->recover_work);
    wake_up(&idev->wq);
}

2.  This patch already includes <linux/cleanup.h> and uses guard(mutex)/ sc=
oped_guard(mutex) in thc_ipts_send(), but many other functions still rely o=
n manual locking and unlocking.

3. thc_ipts_recover() is the strongest candidate for refactoring in this pa=
tch.

Currently, both the success and failure paths perform the following steps:

Update recover_seq
Acquire tx_lock
Check and update recover_state
Release tx_lock
Wake up the wait queue
I'd suggest using a common exit path.=20

4. Avoid Excessive Comments
One thing that stands out in this patch is the excessive use of comments, s=
ome of which simply restate what the code does.
For example:
/* The reset is done; publish its completion before waking waiters. */
And also:
/* A sharer can queue a second run: mask again. */

I'd suggest keeping comments that explain hardware limitations, locking ord=
er, and specific race conditions, while removing those that simply describe=
 what the code does.
In particular, for thc_ipts_thread() and thc_ipts_recover(), consider docum=
enting the concurrency design in a comment above each function to reduce le=
ngthy inline comments.


5. Split the Patch
This patch introduces 716 lines of code at once and covers several relative=
ly independent features. I'd suggest splitting it into smaller patches, kee=
ping each patch buildable and ensuring that no intermediate revision enable=
s the hardware before the driver is fully equipped to handle it.

For example:

1/4 Add IPTS frame definitions and buffer management
2/4 Add DMA configuration and transfer support
3/4 Add threaded interrupt handling
4/4 Add DMA error recovery

Finally, I'd suggest taking a bit more time to refine your patch and review=
ing it thoroughly yourself before posting it. There's no need to rush. This=
 will help improve the overall quality of the patch.

Thank you for your patience, and I wish you a Merry Christmas and a Happy N=
ew Year in advance!

Best Regards,
Even Xu


> -----Original Message-----
> From: Emfox Zhou <emfox@debian.org>
> Sent: Tuesday, December 22, 2026 4:31 PM
> To: Xu, Even <even.xu@intel.com>; Sun, Xinpeng <xinpeng.sun@intel.com>; J=
iri
> Kosina <jikos@kernel.org>; Benjamin Tissoires <bentiss@kernel.org>
> Cc: linux-input@vger.kernel.org; linux-kernel@vger.kernel.org; linux-
> doc@vger.kernel.org
> Subject: [PATCH v14 3/6] HID: intel-thc-hid: intel-ipts: Receive reports
>=20
> Start the DMA engines and the port interrupt, carry frames in both direct=
ions
> (input reports, descriptor and feature answers) and recover from a transf=
er error
> in a work item. The buffers are sized from the configuration block and al=
located
> once, then reused across starts.
>=20
> Signed-off-by: Emfox Zhou <emfox@debian.org>
> ---
>  .../intel-thc-hid/intel-ipts/ipts-protocol.c  | 213 ++++++++-  .../intel=
-thc-
> hid/intel-ipts/ipts-protocol.h  |  21 +
>  drivers/hid/intel-thc-hid/intel-ipts/ipts.h   |  74 ++++
>  .../hid/intel-thc-hid/intel-ipts/pci-ipts.c   | 415 +++++++++++++++++-
>  4 files changed, 716 insertions(+), 7 deletions(-)
>=20
> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c b/drive=
rs/hid/intel-
> thc-hid/intel-ipts/ipts-protocol.c
> index d970215ba6..b3b3992d03 100644
> --- a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
> @@ -3,8 +3,13 @@
>   * Transport for THC ports in IPTS mode: plain SPI with a private framin=
g.
>   */
>=20
> +#include <linux/cleanup.h>
>  #include <linux/delay.h>
> +#include <linux/hid.h>
> +#include <linux/math.h>
> +#include <linux/minmax.h>
>  #include <linux/string.h>
> +#include <linux/unaligned.h>
>=20
>  #include "intel-thc-dev.h"
>  #include "intel-thc-hw.h"
> @@ -82,6 +87,162 @@ static int thc_ipts_touch_set(struct thc_ipts *idev, =
bool
> enable)
>  				 &touch);
>  }
>=20
> +/**
> + * thc_ipts_send - Send one frame to the controller
> + * @idev: port to send on
> + * @code: frame code, see the THC_IPTS_TX_* defines
> + * @data: payload, which goes out padded to a four byte boundary
> + * @len: payload length in bytes
> + * @seq: set to the reset counter the frame was sent under, may be
> +%NULL
> + *
> + * Build the frame in @idev->tx_frame and hand it to the transmit engine=
.
> + * The lock is taken here rather than by the callers: none of them may
> +hold
> + * it across the wait for the completion.
> + *
> + * Context: Can sleep.
> + * Return: 0 on success, -EAGAIN while a reset is queued, -ENODEV when
> +the
> + * engines are not up, -ESHUTDOWN while the port stops, or another
> +negative
> + * error code on failure.
> + */
> +int thc_ipts_send(struct thc_ipts *idev, u32 code, const void *data,
> +		  size_t len, unsigned int *seq)
> +{
> +	size_t padded =3D round_up(len, 4);
> +	u8 *frame =3D idev->tx_frame;
> +	unsigned int state;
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
> +	state =3D READ_ONCE(idev->recover_state);
> +	if (state =3D=3D THC_IPTS_RECOVER_STOPPING)
> +		return -ESHUTDOWN;
> +	if (state =3D=3D THC_IPTS_RECOVER_QUEUED ||
> +	    state =3D=3D THC_IPTS_RECOVER_RUNNING)
> +		return -EAGAIN;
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
> +	/*
> +	 * The handler thread delivers the completion of this write, so mark th=
e
> +	 * wait: a reset that is queued while it runs has to leave the line ope=
n
> +	 * until the completion has arrived.
> +	 */
> +	WRITE_ONCE(idev->tx_in_flight, true);
> +	ret =3D thc_dma_write(idev->thc, frame, THC_IPTS_TX_HDR_SIZE +
> padded);
> +	WRITE_ONCE(idev->tx_in_flight, false);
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
> +	/* A late answer must not overwrite a descriptor already received. */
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
> +	mutex_lock(&idev->feature_lock);
> +	if (READ_ONCE(idev->feature_state) !=3D THC_IPTS_FEATURE_PENDING ||
> +	    (idev->feature_id && data[0] !=3D idev->feature_id)) {
> +		mutex_unlock(&idev->feature_lock);
> +		return;
> +	}
> +
> +	len =3D min(len, idev->max_rx);
> +	memcpy(idev->feature, data, len);
> +	idev->feature_len =3D len;
> +	WRITE_ONCE(idev->feature_state, THC_IPTS_FEATURE_DONE);
> +	mutex_unlock(&idev->feature_lock);
> +
> +	wake_up(&idev->wq);
> +}
> +
> +/**
> + * thc_ipts_handle_frame - Dispatch one received frame
> + * @idev: port the frame arrived on
> + * @len: bytes the engine delivered, header included
> + *
> + * The header carries the code and the payload length; the payload is
> +handed
> + * to the HID device or kept for a descriptor or feature handshake. A
> +frame
> + * shorter than the header, or one whose length runs past the buffer,
> +is
> + * dropped.
> + *
> + * Context: Can sleep.
> + */
> +void thc_ipts_handle_frame(struct thc_ipts *idev, size_t len) {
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
>  /**
>   * thc_ipts_start - Bring one port up
>   * @idev: port to start
> @@ -100,6 +261,11 @@ int thc_ipts_start(struct thc_ipts *idev)
>  	bool supported;
>  	int ret;
>=20
> +	WRITE_ONCE(idev->recover_state, THC_IPTS_RECOVER_NONE);
> +	mutex_lock(&idev->feature_lock);
> +	WRITE_ONCE(idev->feature_state, THC_IPTS_FEATURE_IDLE);
> +	mutex_unlock(&idev->feature_lock);
> +
>  	ret =3D thc_interrupt_quiesce(idev->thc, true);
>  	if (ret)
>  		return ret;
> @@ -123,7 +289,6 @@ int thc_ipts_start(struct thc_ipts *idev)
>  	 * before the controller pushes frames into stale pages.
>  	 */
>  	thc_dma_unconfigure(idev->thc);
> -	/* Free the tables a failed reset left behind. */
>  	thc_dma_release(idev->thc);
>=20
>  	ret =3D thc_ipts_spi_set(idev, THC_IPTS_BOOT_SPI_HZ, THC_SINGLE_IO);
> @@ -141,7 +306,6 @@ int thc_ipts_start(struct thc_ipts *idev)
>  	if (ret)
>  		return ret;
>=20
> -	/* Out of reset from here: a teardown has to put it back. */
>  	WRITE_ONCE(idev->state, THC_IPTS_RESET);
>=20
>  	msleep(THC_IPTS_BOOT_MS);
> @@ -200,6 +364,16 @@ int thc_ipts_start(struct thc_ipts *idev)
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
> @@ -215,11 +389,40 @@ int thc_ipts_start(struct thc_ipts *idev)
>   */
>  void thc_ipts_stop(struct thc_ipts *idev)  {
> +	/*
> +	 * Wait for a write inside thc_dma_write() to finish, then publish
> +	 * STOPPING. Holding tx_lock makes STOPPING imply tx_in_flight =3D=3D
> false.
> +	 */
> +	mutex_lock(&idev->tx_lock);
> +	xchg(&idev->recover_state, THC_IPTS_RECOVER_STOPPING);
> +	mutex_unlock(&idev->tx_lock);
> +	wake_up(&idev->wq);
> +
> +	thc_interrupt_enable(idev->thc, false);
> +	synchronize_irq(idev->irq);
> +	cancel_work_sync(&idev->recover_work);
> +
> +	/* A recovery work may have unmasked on its way out. */
> +	thc_interrupt_enable(idev->thc, false);
> +
>  	if (READ_ONCE(idev->state) >=3D THC_IPTS_CONFIG)
>  		thc_ipts_touch_set(idev, false);
>=20
> -	/* Keep the touch IC in reset until the next start. */
> -	thc_tic_reset(idev->thc, true);
> -	thc_interrupt_quiesce(idev->thc, true);
> +	if (READ_ONCE(idev->state) >=3D THC_IPTS_RESET)
> +		thc_tic_reset(idev->thc, true);
> +
> +	/*
> +	 * The tables are not devm-managed; release them even if the engine did
> +	 * not stop.  A port that never reached CONFIG was never unquiesced.
> +	 */
> +	if (READ_ONCE(idev->state) >=3D THC_IPTS_CONFIG &&
> +	    thc_interrupt_quiesce(idev->thc, true))
> +		dev_warn(idev->dev, "engine did not stop, releasing anyway\n");
> +	thc_ipts_dma_stop(idev);
>  	WRITE_ONCE(idev->state, THC_IPTS_DOWN);
> +	WRITE_ONCE(idev->recover_state, THC_IPTS_RECOVER_STOPPED);
> +
> +	/* Wait for a handler that may still look at the ring. */
> +	synchronize_irq(idev->irq);
> +	thc_interrupt_enable(idev->thc, false);
>  }
> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.h b/drive=
rs/hid/intel-
> thc-hid/intel-ipts/ipts-protocol.h
> index aff52c0e91..def108d3a1 100644
> --- a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.h
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.h
> @@ -19,6 +19,13 @@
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
 @@ -73,6
> +80,17 @@ static_assert(offsetof(struct thc_ipts_cfg, device_id) =3D=3D 0=
x14);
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
>   * @THC_IPTS_DOWN: no controller, nothing set up on the port @@ -95,6
> +113,9 @@ enum thc_ipts_state {
>=20
>  struct thc_ipts;
>=20
> +int thc_ipts_send(struct thc_ipts *idev, u32 code, const void *data,
> +		  size_t len, unsigned int *seq);
> +void thc_ipts_handle_frame(struct thc_ipts *idev, size_t len);
>  int thc_ipts_start(struct thc_ipts *idev);  void thc_ipts_stop(struct th=
c_ipts
> *idev);
>=20
> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts.h b/drivers/hid/in=
tel-thc-
> hid/intel-ipts/ipts.h
> index ed41f3ecb0..3d654e4000 100644
> --- a/drivers/hid/intel-thc-hid/intel-ipts/ipts.h
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts.h
> @@ -2,8 +2,15 @@
>  #ifndef _IPTS_H_
>  #define _IPTS_H_
>=20
> +#include <linux/atomic.h>
> +#include <linux/bitops.h>
>  #include <linux/device.h>
> +#include <linux/hid.h>
> +#include <linux/mutex.h>
> +#include <linux/sched.h>
>  #include <linux/types.h>
> +#include <linux/wait.h>
> +#include <linux/workqueue.h>
>=20
>  #include "ipts-protocol.h"
>=20
> @@ -24,26 +31,93 @@
>=20
>  struct thc_device;
>=20
> +enum thc_ipts_feature_state {
> +	THC_IPTS_FEATURE_OFF,
> +	THC_IPTS_FEATURE_IDLE,
> +	THC_IPTS_FEATURE_PENDING,
> +	THC_IPTS_FEATURE_DONE,
> +};
> +
> +enum thc_ipts_recover_state {
> +	THC_IPTS_RECOVER_NONE,
> +	THC_IPTS_RECOVER_QUEUED,
> +	THC_IPTS_RECOVER_RUNNING,
> +	THC_IPTS_RECOVER_STOPPING,
> +	THC_IPTS_RECOVER_STOPPED,
> +};
> +
> +static inline bool thc_ipts_recover_active(unsigned int state) {
> +	return state =3D=3D THC_IPTS_RECOVER_QUEUED ||
> +	       state =3D=3D THC_IPTS_RECOVER_RUNNING ||
> +	       state =3D=3D THC_IPTS_RECOVER_STOPPING; }
> +
>  /**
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
> + * @rx_frame: buffer for one received frame, including its header
> + * @tx_frame: buffer for one frame to send, including its header
> + * @desc: copy of the report descriptor, past its preamble
> + * @desc_len: length of @desc
> + * @have_desc: a descriptor arrived and has not been consumed yet
> + * @feature: buffer a feature report is collected in
> + * @feature_len: length of the report in @feature
> + * @feature_id: report ID that was asked for, checked against the
> + answer
> + * @feature_state: feature report handshake state
> + * @feature_lock: protects the feature report buffer and its state
> + * @wq: waited on for a report descriptor or a feature report
> + * @tx_lock: serialises writes into @tx_frame
> + * @tx_in_flight: a write waits for a completion this handler delivers
> + * @hid: HID device the reports are handed to, once it has been
> + registered
> + * @recover_work: resets the receive engine after a transfer error
>   * @state: how far the port has been brought up, see enum thc_ipts_state
> + * @recover_state: recovery work state, enum thc_ipts_recover_state
> + * @recover_seq: number of resets that ran, to tell a dropped answer
> + apart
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
> +	u8			*rx_frame;
> +	u8			*tx_frame;
> +	u8			*desc;
> +	size_t			desc_len;
> +	bool			have_desc;
> +	u8			*feature;
> +	size_t			feature_len;
> +	u8			feature_id;
> +	enum thc_ipts_feature_state feature_state;
> +	struct mutex		feature_lock;	/* feature report handshake */
> +	wait_queue_head_t	wq;
> +	struct mutex		tx_lock;	/* transmit frame */
> +	bool			tx_in_flight;	/* completion awaited */
> +	struct hid_device	*hid;
> +	struct work_struct	recover_work;
>  	enum thc_ipts_state	state;
> +	unsigned int		recover_state;
> +	unsigned int		recover_seq;
> +	struct task_struct	*irq_thread;
>  };
>=20
> +int thc_ipts_dma_start(struct thc_ipts *idev); void
> +thc_ipts_dma_stop(struct thc_ipts *idev);
> +
>  #endif /* _IPTS_H_ */
> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c b/drivers/hi=
d/intel-thc-
> hid/intel-ipts/pci-ipts.c
> index 481a6a0823..8c419903bb 100644
> --- a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
> @@ -1,16 +1,30 @@
>  // SPDX-License-Identifier: GPL-2.0
>  /*
> - * PCI glue for the Intel Touch Host Controller in IPTS mode. Ports that
> - * the HIDSPI driver already claims are deliberately left out of the ID =
table.
> + * PCI glue for the Intel Touch Host Controller in IPTS mode: the DMA
> + * engines, the port interrupt and the frame buffers. Ports that the
> + HIDSPI
> + * driver already claims are deliberately left out of the ID table.
>   */
>=20
>  #include <linux/dma-mapping.h>
> +#include <linux/interrupt.h>
> +#include <linux/math.h>
>  #include <linux/module.h>
>  #include <linux/pci.h>
> +#include <linux/sizes.h>
> +#include <linux/workqueue.h>
>=20
>  #include "intel-thc-dev.h"
>  #include "ipts.h"
>=20
> +/* One page per PRD entry; a larger frame cannot be received. */
> +#define THC_IPTS_RX_MAX			(PRD_ENTRIES_NUM * SZ_4K)
> +
> +/*
> + * The core reports one cause per pass: allow a pass per cause and one
> +to
> + * confirm the status is drained.
> + */
> +#define THC_IPTS_IRQ_PASSES		(THC_UNKNOWN_INT + 1)
> +
>  static const struct pci_device_id thc_ipts_pci_ids[] =3D {
>  	/* Lakefield */
>  	{PCI_DEVICE_DATA(INTEL, THC_LKF_PORT1, NULL)}, @@ -34,9 +48,356
> @@ static const struct pci_device_id thc_ipts_pci_ids[] =3D {  };
> MODULE_DEVICE_TABLE(pci, thc_ipts_pci_ids);
>=20
> +static void thc_ipts_buf_free(struct thc_ipts *idev) {
> +	kfree(idev->feature);
> +	idev->feature =3D NULL;
> +	kfree(idev->desc);
> +	idev->desc =3D NULL;
> +	kfree(idev->tx_frame);
> +	idev->tx_frame =3D NULL;
> +	kfree(idev->rx_frame);
> +	idev->rx_frame =3D NULL;
> +}
> +
> +/*
> + * The sizes come from the configuration block, so the buffers are
> +allocated
> + * once, on the first start, and released when the driver goes away. A
> +start
> + * after a resume finds them in place.
> + */
> +static int thc_ipts_buf_alloc(struct thc_ipts *idev) {
> +	size_t rx =3D round_up(idev->max_rx, SZ_4K);
> +
> +	if (idev->rx_frame) {
> +		if (rx <=3D idev->buf_rx && idev->max_tx <=3D idev->buf_tx)
> +			return 0;
> +
> +		/*
> +		 * Not expected across a resume, but a larger frame must not be
> +		 * dropped into a smaller buffer: the port is quiesced here, so
> +		 * the buffers can be replaced.
> +		 */
> +		dev_warn(idev->dev,
> +			 "controller reports larger buffers, reallocating\n");
> +		thc_ipts_buf_free(idev);
> +	}
> +
> +	idev->rx_frame =3D kmalloc(rx, GFP_KERNEL);
> +	idev->tx_frame =3D kmalloc(idev->max_tx, GFP_KERNEL);
> +	idev->desc =3D kmalloc(idev->max_rx, GFP_KERNEL);
> +	idev->feature =3D kmalloc(idev->max_rx, GFP_KERNEL);
> +	if (!idev->rx_frame || !idev->tx_frame || !idev->desc ||
> +	    !idev->feature) {
> +		thc_ipts_buf_free(idev);
> +		return -ENOMEM;
> +	}
> +
> +	idev->buf_rx =3D rx;
> +	idev->buf_tx =3D idev->max_tx;
> +
> +	return 0;
> +}
> +
> +/**
> + * thc_ipts_dma_start - Configure the DMA engines of the port
> + * @idev: port to start the engines for
> + *
> + * Size the frame buffers from the configuration block, point the
> +receive and
> + * transmit engines at them and arm the engines. Only RXDMA2 and TXDMA
> +are
> + * used.
> + *
> + * Context: Can sleep.
> + * Return: 0 on success or a negative error code on failure.
> + */
> +int thc_ipts_dma_start(struct thc_ipts *idev) {
> +	int ret;
> +
> +	/*
> +	 * The core refuses frames larger than the receive ring: fail here
> +	 * instead of in sgl_alloc().
> +	 */
> +	if (idev->max_rx > THC_IPTS_RX_MAX) {
> +		dev_err(idev->dev, "receive buffer of %zu bytes is too large\n",
> +			idev->max_rx);
> +		return -ENODEV;
> +	}
> +
> +	ret =3D thc_ipts_buf_alloc(idev);
> +	if (ret)
> +		return ret;
> +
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
> +/**
> + * thc_ipts_dma_stop - Stop the DMA engines and release their tables
> + * @idev: port to stop the engines for
> + *
> + * The tables are not devm-managed, so they are released even when the
> + * engines did not stop. The frame buffers stay for the next start.
> + *
> + * Context: Can sleep.
> + */
> +void thc_ipts_dma_stop(struct thc_ipts *idev) {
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
> +static int thc_ipts_read_frames(struct thc_ipts *idev) {
> +	for (;;) {
> +		size_t len =3D 0;
> +		int finished =3D 0;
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
> +static irqreturn_t thc_ipts_hardirq(int irq, void *data) {
> +	struct thc_ipts *idev =3D data;
> +	unsigned int state;
> +
> +	/* Nothing of ours is pending: the cause belongs to a sharer. */
> +	if (READ_ONCE(idev->state) < THC_IPTS_DMA)
> +		return IRQ_NONE;
> +
> +	/* Level triggered and shared: mask first, or it stays asserted. */
> +	thc_interrupt_enable(idev->thc, false);
> +
> +	state =3D READ_ONCE(idev->recover_state);
> +
> +	/*
> +	 * A reset owns the status registers and acknowledges nothing.
> STOPPING
> +	 * is published only after tx_lock has drained any in-flight write, so
> +	 * there is no write completion to deliver while STOPPING is observed.
> +	 */
> +	if (state =3D=3D THC_IPTS_RECOVER_RUNNING ||
> +	    state =3D=3D THC_IPTS_RECOVER_STOPPING)
> +		return IRQ_HANDLED;
> +
> +	/*
> +	 * A non-stopping port still needs this thread for a pending write
> +	 * completion.
> +	 */
> +	return IRQ_WAKE_THREAD;
> +}
> +
> +/*
> + * Refuse new requests; the work item masks the port once a pending
> +write is
> + * done.
> + */
> +static void thc_ipts_request_recover(struct thc_ipts *idev) {
> +	unsigned int state =3D READ_ONCE(idev->recover_state);
> +
> +	for (;;) {
> +		if (state !=3D THC_IPTS_RECOVER_NONE &&
> +		    state !=3D THC_IPTS_RECOVER_STOPPED)
> +			return;
> +		if (cmpxchg(&idev->recover_state, state,
> +			    THC_IPTS_RECOVER_QUEUED) =3D=3D state)
> +			break;
> +		state =3D READ_ONCE(idev->recover_state);
> +	}
> +
> +	schedule_work(&idev->recover_work);
> +	wake_up(&idev->wq);
> +}
> +
> +/*
> + * The reset waits for the bus lock a pending write holds.
> + */
> +static void thc_ipts_recover(struct work_struct *work) {
> +	struct thc_ipts *idev =3D container_of(work, struct thc_ipts,
> +					     recover_work);
> +	unsigned int state;
> +
> +	state =3D READ_ONCE(idev->recover_state);
> +	if (state !=3D THC_IPTS_RECOVER_QUEUED)
> +		return;
> +
> +	/*
> +	 * A write on the wire needs the interrupt this reset is about to mask:
> +	 * let it finish first. Taking tx_lock also serializes this transition
> +	 * with stop() publishing STOPPING.
> +	 */
> +	mutex_lock(&idev->tx_lock);
> +	state =3D READ_ONCE(idev->recover_state);
> +	if (state !=3D THC_IPTS_RECOVER_QUEUED ||
> +	    cmpxchg(&idev->recover_state, THC_IPTS_RECOVER_QUEUED,
> +		    THC_IPTS_RECOVER_RUNNING) !=3D
> THC_IPTS_RECOVER_QUEUED) {
> +		mutex_unlock(&idev->tx_lock);
> +		return;
> +	}
> +	mutex_unlock(&idev->tx_lock);
> +
> +	/*
> +	 * Mask, then wait out a run already inside: the status registers
> +	 * belong to the reset.
> +	 */
> +	thc_interrupt_enable(idev->thc, false);
> +	synchronize_irq(idev->irq);
> +	/* A run may have unmasked on its way out: mask again. */
> +	thc_interrupt_enable(idev->thc, false);
> +
> +	if (thc_rxdma_reset(idev->thc)) {
> +		dev_err(idev->dev, "cannot reset the receive engine\n");
> +		WRITE_ONCE(idev->state, THC_IPTS_CONFIG);
> +		WRITE_ONCE(idev->recover_seq, READ_ONCE(idev-
> >recover_seq) + 1);
> +		mutex_lock(&idev->tx_lock);
> +		if (READ_ONCE(idev->recover_state) =3D=3D
> THC_IPTS_RECOVER_RUNNING)
> +			cmpxchg(&idev->recover_state,
> THC_IPTS_RECOVER_RUNNING,
> +				THC_IPTS_RECOVER_STOPPED);
> +		mutex_unlock(&idev->tx_lock);
> +		wake_up(&idev->wq);
> +		return;
> +	}
> +
> +	/* The reset is done; publish its completion before waking waiters. */
> +	WRITE_ONCE(idev->recover_seq, READ_ONCE(idev->recover_seq) + 1);
> +	mutex_lock(&idev->tx_lock);
> +	if (READ_ONCE(idev->recover_state) =3D=3D THC_IPTS_RECOVER_RUNNING
> &&
> +	    cmpxchg(&idev->recover_state, THC_IPTS_RECOVER_RUNNING,
> +		    THC_IPTS_RECOVER_STOPPED) =3D=3D
> THC_IPTS_RECOVER_RUNNING)
> +		thc_interrupt_enable(idev->thc, true);
> +	mutex_unlock(&idev->tx_lock);
> +	wake_up(&idev->wq);
> +}
> +
> +static irqreturn_t thc_ipts_thread(int irq, void *data) {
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
> +	/* A sharer can queue a second run: mask again. */
> +	thc_interrupt_enable(idev->thc, false);
> +
> +	/* The port stays masked while reading: causes only leave status bits. =
*/
> +	for (pass =3D 0; pass < THC_IPTS_IRQ_PASSES; pass++) {
> +		unsigned int state;
> +		int mask;
> +
> +		state =3D READ_ONCE(idev->recover_state);
> +
> +		/* A reset owns the status registers: acknowledge nothing here.
> */
> +		if (state =3D=3D THC_IPTS_RECOVER_RUNNING ||
> +		    state =3D=3D THC_IPTS_RECOVER_STOPPING)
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
> +			/* An overrun repeats until the reset: report the first. */
> +			if (!reported && !thc_ipts_recover_active(state)) {
> +				dev_err(idev->dev,
> +					"transfer error, resetting the engine\n");
> +				reported =3D true;
> +			}
> +			/* The teardown has its own reset to wait for. */
> +			if (state !=3D THC_IPTS_RECOVER_STOPPING)
> +				need_recover =3D true;
> +			/*
> +			 * The core stops at the first cause; a completion behind
> +			 * it would time out.
> +			 */
> +			continue;
> +		}
> +
> +		/* A reset is queued or running: read the status, not the ring. */
> +		if (need_recover || thc_ipts_recover_active(state))
> +			continue;
> +
> +		if (mask & BIT(THC_RXDMA2_INT) &&
> thc_ipts_read_frames(idev))
> +			need_recover =3D true;
> +	}
> +
> +	/* Only queue the reset: a frame read now would corrupt the ring. */
> +	if (need_recover)
> +		thc_ipts_request_recover(idev);
> +
> +	/* A port below its engines has nothing to serve on the line. */
> +	if (READ_ONCE(idev->state) < THC_IPTS_DMA)
> +		return ret;
> +
> +	/*
> +	 * An overrun is a level that stays asserted until the reset has run, s=
o
> +	 * a queued reset and a teardown keep the line masked here: opening it
> +	 * again would only repeat this run and keep the work item from running=
.
> +	 * A write is the exception: its completion only arrives through this
> +	 * thread, so masking here would leave it to time out.
> +	 */
> +	{
> +		unsigned int state =3D READ_ONCE(idev->recover_state);
> +
> +		if (state !=3D THC_IPTS_RECOVER_RUNNING &&
> +		    state !=3D THC_IPTS_RECOVER_STOPPING &&
> +		    (READ_ONCE(idev->tx_in_flight) ||
> +		     state =3D=3D THC_IPTS_RECOVER_NONE ||
> +		     state =3D=3D THC_IPTS_RECOVER_STOPPED))
> +			thc_interrupt_enable(idev->thc, true);
> +	}
> +
> +	return ret;
> +}
> +
>  static int thc_ipts_probe(struct pci_dev *pci, const struct pci_device_i=
d *id)  {
>  	struct thc_ipts *idev;
> +	unsigned long flags;
>  	void __iomem *mem;
>  	int ret;
>=20
> @@ -45,7 +406,11 @@ static int thc_ipts_probe(struct pci_dev *pci, const =
struct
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
> @@ -77,9 +442,51 @@ static int thc_ipts_probe(struct pci_dev *pci, const =
struct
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
> +	 * Remapping rejects MSI here, so take the legacy pin; MSI only if no
> +	 * pin.
> +	 */
> +	flags =3D IRQF_SHARED | IRQF_COND_ONESHOT;
> +	ret =3D pci_alloc_irq_vectors(pci, 1, 1, PCI_IRQ_INTX);
> +	if (ret < 0) {
> +		dev_warn(idev->dev, "no interrupt pin, falling back to MSI\n");
> +		ret =3D pci_alloc_irq_vectors(pci, 1, 1,
> +					    PCI_IRQ_MSI | PCI_IRQ_MSIX);
> +		/* A message interrupt is neither shared nor oneshot. */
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
>  	ret =3D thc_ipts_start(idev);
>  	if (ret) {
>  		thc_ipts_stop(idev);
> +		thc_ipts_buf_free(idev);
> +		devm_free_irq(idev->dev, idev->irq, idev);
>  		return ret;
>  	}
>=20
> @@ -96,6 +503,10 @@ static void thc_ipts_remove(struct pci_dev *pci)
>  	struct thc_ipts *idev =3D pci_get_drvdata(pci);
>=20
>  	thc_ipts_stop(idev);
> +	thc_ipts_buf_free(idev);
> +
> +	/* Free the handler before the vector goes. */
> +	devm_free_irq(idev->dev, idev->irq, idev);
>  	pci_clear_master(pci);
>  }
>=20
