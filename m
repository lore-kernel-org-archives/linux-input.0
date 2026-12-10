Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796884437;
	b=zPSpA7YrmfzG/iJKEfjtSdsSN0KOrx8XC7hDTio7ia0eN8fS9/ojAE+4teYW9zl+3ZXK
	 XxWg4pARmbZDVHjqnRp1abPSZADtb3IogNLKBsXEW3zH3m79arM6H+jhSfJjlErvaekcP
	 94NO0icAw2TvcrJMdZgX4uRLe9cQz3lC8TzbTW9r686SpSv8gq9mEPguvP3rsiX1fqR6S
	 iL9yCsGGUZ3upEqAZ5EmwuVnj6zGloJneUjLaPUjMapjoI3CwTWl5ThT4D+hplsj0Tg2D
	 zxQo4esW7bDl/Xkm0+UR3EIijvh0GfmDnKjltAHw73Ckzg0zhGVAyPY6whE9+sfVqkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884437;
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
	bh=qwnRQ6YM6byBL9gyYDw5ZjKPgV9qXH/xV1UJiIdFbO0=;
	b=SpkvnNojuvmRU0uNKbhRkv198GkA6HVkolq/+RaXpMzSUMSzzQYeuS0D4mvsjiiPgwp4
	 vawsSs95qU7hUELL0BYwOGoGfQPCLlyU4+EBAwp5UG11H5ssN37lMteuga8rLH/ZSsN0X
	 2ksZdjIuODnidExLW2jMWTBhS1xcirF5y9oh3yjuLhQOrUk+gPudhSoJpvc4iZy1+6hnp
	 m3LCupJWYVrWyWwf/1qYV9OzeyG5nwAKseugIOhsOpZZl3vBWS08tqhuiLbEl3FsLgYJt
	 +lINUu5iHM5Gdq2CIppwDBlhNSzMXQX8IR+zU87CMuCVs8E4NtgiVhT8unBtmnuP9/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KXmL3ByY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA93606A325;
	Thu, 10 Dec 2026 06:33:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DA93606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KXmL3ByY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796884438; x=1828420438;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=qwnRQ6YM6byBL9gyYDw5ZjKPgV9qXH/xV1UJiIdFbO0=;
  b=KXmL3ByYFxy6StcTAfOwdT55R0ImZKhXwmoyqUfailnzqVEf4frylYXP
   HIO2+PSpspSXnUYvcdfxYgyUaG4FxHKvwoIAXe+tFgnp/gZfvoRrbjK1k
   l7dkN9QipQ40y2CHF01VnUm5qHtddRiPgJHhtpe/qyU6GGHrQi60m3ofE
   qO+x2RrX7ez+aK6ZwNDWC0qWYQsngsu3X4fJeUoUnyihkrWqfBkp3UI1y
   dSn3sorTJzGFAQGzgUWJGJU2P/U+KR8uZi47IWemyw1VcvRL6X00KRlAj
   O5WYq15Ek+Nyt0l6kDSWX0rcHMp3OKIZbqrHh7MDkU9ROMWozqxAKEHZC
   Q==;
X-CSE-ConnectionGUID: BSAfQDtgSTqWWxnILedjFg==
X-CSE-MsgGUID: QHE9dwLHT3G/tmPJaBijrg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5742617"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5742617"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 22:33:47 -0800
X-CSE-ConnectionGUID: N5HySgkGQnyQGWcIwGvYjw==
X-CSE-MsgGUID: yayqubtPSROMftZ4bQ2eog==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15461302"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 22:33:46 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 22:33:45 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 22:33:45 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.15) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 22:33:45 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n8ggzHas5qQxz+ZJ2/UTfKQtF7VEa/cHtUvZ5Z+dHDlP5z7DfbwnZD5uFZMQBAvbgksWUGMX+tFAVyilm4bw7/7mmvI0QzI8z4wN2NsEcw0MDekVJM076M+ObugNMuOhNrpa67VB1fsnI7H/EB0bV14smOkrWbtHpQ+3N3AxcQpxNnBG7EFjeklNn5+IYW2O0Ds0jFUAJ28UyEFADymoGdlY+B0FVXKfK8Qn/65LUaBpvYy/9R5U2h1/4N/MVQiXxqqs5sgIw6xuwNixX/u0gIxxs9b8rCIr+DtQ7QZIPT1YAWMYA2dYP2ndttV4SaDJalpu21QEpNyGzfz6O70HTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qwnRQ6YM6byBL9gyYDw5ZjKPgV9qXH/xV1UJiIdFbO0=;
 b=gzLwiHtUExj+5gRVrZ6DWuNwwTNkKr/kMgqjhi2AfTaZKaFGnkDU+buL/ZZh2Wh1La3rPwfj+pQWUpoJofkCQul1Q7s31k44WHCsPk76gp3b+cV+gy8hJ1i2kW6FRRNuyhN+nWUuKABk0umgAx7GCRHSSYBrQV1TUtQYmd+PqiD/VknulGD2NGsarfZBkRS8ZfnayuUYnFgJSY3Ha4J6AHp0x9PPkYDzb6HdH1s0LdQnd4VS9R9qsVX6w/nrPZ5sg1HnIT6jFB9sDF11WDE1xQrp0DAPj0u0WThbJZxvJvzCuhBQCtmP3cVn51GCsmc07ki4jlz4Wy45QvwBe1b1Lg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com (2603:10b6:a03:4e7::5)
 by DS6PR11MB989080.namprd11.prod.outlook.com (2603:10b6:8:46b::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 06:33:38 +0000
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5]) by SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5%6]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 06:33:37 +0000
From: "Xu, Even" <even.xu@intel.com>
To: Emfox Zhou <emfox@debian.org>, "Sun, Xinpeng" <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
CC: "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v11 1/6] HID: intel-thc-hid: intel-thc: expose the port
 operations IPTS needs
Thread-Topic: [PATCH v11 1/6] HID: intel-thc-hid: intel-thc: expose the port
 operations IPTS needs
Thread-Index: AQHdgsrCCbJBO5PXck6rytnbA3S407dVnm0w
Date: Thu, 10 Dec 2026 06:33:37 +0000
Message-ID: <SJ0PR11MB77045DB8C8ACC7C9C80C21DFF4542@SJ0PR11MB7704.namprd11.prod.outlook.com>
References: <cover.1796215044.git.emfox@debian.org>
 <20261203020433.2631656-1-emfox@debian.org>
In-Reply-To: <20261203020433.2631656-1-emfox@debian.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB7704:EE_|DS6PR11MB989080:EE_
x-ms-office365-filtering-correlation-id: 0835d1b1-7519-41bd-e6e0-08df56878600
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|261022105027099003|261102130727099003|261026140227099003|38070700021|10067099003|261021123027099003|56012099006|261028144727099003|261102123227099003|261021135927099003|261009223027099003|261021130227099003|261026121527099003|261026130827099003|261022113327099003|261021121427099003|261022075727099003|261022115727099003|18002099003|22082099003|11063799006|5023799004|4143699003|6133799003;
x-microsoft-antispam-message-info: GJJFfcChtNzwsmUNbRpd7Ql8btn7FNkHPCqugGjtZXapBmvLopci2f36DACF/PDAP5jh1lrtiH6OcL4u4hRAsSoHs/5w+rouYjY9eq8mQSv23DX80fQPgGgHspPu6FR+d2Rm8p0YrsJ1ZI6kL5hSzR72xwt0dz4pQkpZ0X4CFTXfgA0EuxGMBGBzNqho7kTiavgs0lWbnqUo6a96YyhQJ5Na5ksXFRNsW2AIMRenhf4Y9m96eZp49HVad3gLRi/kk92/Az9zgcFM3yCAN4tKtoCS/pQHqSYR9tqG6XtgfDLPEKXBUiD7rKY5kAfX2rcFb5zFTOdWZwYKgFTqlcXV4+79W2p87p1N26VpPEVYkkvzed4ACz/HdVnzdynv9HQYBzz6ZaP/gpDsPRHSzyPVsNsXGPKu/7O7OP87uXJg/cFXr83K6du7RZ++2o1LXHCVJ55ld0D4R+DulSF8j7Z1oa78HC3MrMa07oBl94S6t+KiII86avGUcx1xA67oYVpA1zwXbmLVEcCn70FOdm19fnQESC242D+7KiCTFFavJPZ2H/zlr/Kxi0Ety/eQvvVZiTFqoGA+AocsRXUexRP/TY+MZ4D1dQPeqjTFriNK/6TczRnz1oDAmcAnLZ0zS2lsd23m1DbPohnBZDli2aMvu1HnuUuirQlZkgOjn0oeFv4/yvIzxCeMCA2uscYdkAYIxbtmNU1Ej1vVpclUlO26Avsb2ojiq6IrwsSRofdgLV4=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB7704.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(261022105027099003)(261102130727099003)(261026140227099003)(38070700021)(10067099003)(261021123027099003)(56012099006)(261028144727099003)(261102123227099003)(261021135927099003)(261009223027099003)(261021130227099003)(261026121527099003)(261026130827099003)(261022113327099003)(261021121427099003)(261022075727099003)(261022115727099003)(18002099003)(22082099003)(11063799006)(5023799004)(4143699003)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?4/1c4qWYJEtb4OoPCIXqTs7htWz/DWUklEt+2upZO+0lgjsKpwwtkuacsy99?=
 =?us-ascii?Q?ucLzwItrr/429pKefM4CVBxb1e8DPga6t+5qQH74gJ0Ydvroh5bgkFRIOwJc?=
 =?us-ascii?Q?IfL5cm38od8mSjhD2cOyYCDOR6DAFUC6lo5Os569jzKscp3g1+3m15/0hdpJ?=
 =?us-ascii?Q?vXaU8ImnWKw8r8HpWH19pALaFLANvoqgP6IzofaylwPrHogYvKG2/rx/mQ8w?=
 =?us-ascii?Q?ljw7uy6kbblZsMeyZNUcuByHYUaOrD+ycK2OspZuqupSOz3RiyTqUixwtr6T?=
 =?us-ascii?Q?si9HOEpTKT/fh2SBAdjCvPFhNfezBnaB12783MBAkIAyMHnhcI/zIUelCWLK?=
 =?us-ascii?Q?0VU7cdCZINjAh1Qt4KrlQIyTSG2gcQz4MVPHxuiQoFTlVUtsfnburH2qbMsA?=
 =?us-ascii?Q?rmd+m/rUAukeyg2YODKlGkE+zOgGEWTvgJ9SaljNCaNexEyEXSfVsLIsbv5a?=
 =?us-ascii?Q?emXq6TB5nzY5vyKYSsaQDOnMXRsXir071aSZxJZ6wj0a5F6X91Mk1DZE/ch1?=
 =?us-ascii?Q?NhSkALbTS7774k4MmiizhSnoFD0IcHRCvUCH2A/55wdiu5A6wZJ5GNqcsvGZ?=
 =?us-ascii?Q?whoyhCZ6EoMHh75H5KT+cGC2X2q7uA7g8VBJtJQY8708ohI1bnScNJ8F/vFB?=
 =?us-ascii?Q?b7UYgWdD1BBilT3TeMCLRHTa425R/tXzDPc0qIqZ+LyripU7WhRBW4ObBfkn?=
 =?us-ascii?Q?MqXxCXQSu5/bMLMtsODeo8/pUye1DcF/qcaB9pYjwkT3qCbrI9mu+gxDY8kc?=
 =?us-ascii?Q?dws1xTI+rnYtsRJddXqcOqiGhUBkUAAsJgxl2TwRioArbq0QfjIP4qbY3piT?=
 =?us-ascii?Q?zXNzck0AOZO/w1lkWQFClq8LbWgjUv2pgde7dVTc1ZF1dGVVdZEhKyrCYM3Q?=
 =?us-ascii?Q?KqU3qAJNdAbaN2aBWAUzIMGZkWcylOuYe9vHNc54rqVO5VptSpf7sAAyk7aN?=
 =?us-ascii?Q?7PsE3BMBnw7cyDqJgfr7KpaT+vosRV1+Pd3SrrfLvL9fmsQydldKwIdi5bRk?=
 =?us-ascii?Q?nJIp0xydHOeHoblI1XI4KJlWYoPv4ZE2aNKktofNYxnZQCo2uo4AOrxcSxTU?=
 =?us-ascii?Q?MGraPVCte+YgyQZzC4BHam+tYP2qcj5JSzK7QcwsaMycYD3daXpceGMVF7ea?=
 =?us-ascii?Q?ZzYZ/8fA7mtAH3Ms6xfZxnGwfMpdY9Yg6aj/xkLdwowILVXqqx+M/qxA2c1E?=
 =?us-ascii?Q?P2GoCoA0mSAUfQxY3BLOKZk4jqvb9QxHwGuPD4513OOy3QKHDNVSsUwnAYZd?=
 =?us-ascii?Q?emeAcK6t6AV0oCreFp773Sp4Und0U/BsZYUBB5ONJsJgbmx8iK4elknbqM8T?=
 =?us-ascii?Q?40gjfFTSx9Bt0Dwq8Zalrcskb8MbkZ+40xmxOb2ZTa6DLakZ6Em/X73MS1e9?=
 =?us-ascii?Q?Jx4J1AItki9GENI5I+intTaBHevhj7LpmRpuIe7S4TymRS45zmGHIUV9WcGu?=
 =?us-ascii?Q?UU4SMaFTfF58WRhTil37Zd4Qn+yesMmOP+BAw5SCqumOrEmmNBK72nHeTfrY?=
 =?us-ascii?Q?QZ8SI/xdS+fMsnss/Kez00fgAglAj89NYowGwOHVFlKyjiBHUoBXEMOEYHlR?=
 =?us-ascii?Q?duzV3Q4TZICKgQFhV+0Z2esLatmzWCpxjEwZL4t6n0Ywp/rTvSaeBZT+Ve6E?=
 =?us-ascii?Q?2YSNamTwyCeQ1OTJkIn8sVuso4KeTLOp/db/iIWkAHnrCtZoW1HSYqQ7T687?=
 =?us-ascii?Q?8k/TMnXe8xiI6bXBgkPr7/dMQb/MbyyzEfEkj31c/biQY9my?=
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
X-Exchange-RoutingPolicyChecked: HjbpTqBGhocT2EMZEM6PYZPaqD/fXy15Q68jBKhFdXszzeEnYmC4VTjDKMgVT8rxAVHkm2yrjc9wtpXvefXBJCySw06I0sWAfY4ZTHwrOnnEalutp4awvG6/QxAXeErZIBXdvCx94PjPfcF1mlvURzVgzUfaYQJO4eFb8fRusGS7Z3loT9qCgtWWO8IW0O+v30dfdEo9iKGO+67qlaVhq/XFj7RiiNfMzRqPUMlyMzuJu8pgTCwnmVHff5KUhPHDj3bwvN8n2gacNK+1VnY0KU/12JwgUWnUjSGWmJOp9/CGwhFfCk258UNwP/vBkzNPBaO/Npy1DS35H+9GzXyXgQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB7704.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0835d1b1-7519-41bd-e6e0-08df56878600
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 06:33:37.8390
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ELklcl7aRq2oyTQqge8e4U8dMCE7/Hz9kWtdZ1Ygqe8D1MezEQLrRI2tnrgfFDz5m68MLDWMZ76Y9o7Cbc3TyA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB989080
X-OriginatorOrg: intel.com



> -----Original Message-----
> From: Emfox Zhou <emfox@debian.org>
> Sent: Thursday, December 3, 2026 10:04 AM
> To: Xu, Even <even.xu@intel.com>; Sun, Xinpeng <xinpeng.sun@intel.com>; J=
iri
> Kosina <jikos@kernel.org>; Benjamin Tissoires <bentiss@kernel.org>
> Cc: linux-input@vger.kernel.org; linux-kernel@vger.kernel.org
> Subject: [PATCH v11 1/6] HID: intel-thc-hid: intel-thc: expose the port o=
perations
> IPTS needs

It's better change the title to:
Add two APIs for IPTS mode

>=20
> Add thc_port_supported() and thc_port_reset(), so a backend can read the =
port
> capability bit and drive the touch controller reset pin without writing
> THC_M_PRT_CONTROL itself.

It's better change to:
Add thc_port_supported() and thc_port_reset() to allow backends to
check port capability and control the touch controller reset pin.


>=20
> Signed-off-by: Emfox Zhou <emfox@debian.org>
> ---
>  .../intel-thc-hid/intel-thc/intel-thc-dev.c   | 58 +++++++++++++++++++
>  .../intel-thc-hid/intel-thc/intel-thc-dev.h   |  2 +
>  2 files changed, 60 insertions(+)
>=20
> diff --git a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dev.c b/driver=
s/hid/intel-
> thc-hid/intel-thc/intel-thc-dev.c
> index 03d3b60b3..c7d495915 100644
> --- a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dev.c
> +++ b/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dev.c
> @@ -1111,6 +1111,64 @@ int thc_port_select(struct thc_device *dev, enum
> thc_port_type port_type)  }  EXPORT_SYMBOL_NS_GPL(thc_port_select,
> "INTEL_THC");
>=20
> +/**
> + * thc_port_supported - Tell whether the port has a touch device
> +interface
> + *
> + * @dev: the pointer of THC private device context
> + * @supported: set to whether the port can drive a device at all
> + *
> + * Reads the capability bit of the port control register. A port that
> +is not
> + * supported answers nothing on the bus, so this is worth asking before
> +the
> + * port is brought up.
> + *
> + * Return: 0 on success, other error codes on failed  */ int
> +thc_port_supported(struct thc_device *dev, bool *supported) {
> +	u32 ctrl;
> +	int ret;
> +
> +	ret =3D regmap_read(dev->thc_regmap, THC_M_PRT_CONTROL_OFFSET,
> &ctrl);
> +	if (ret)
> +		return ret;
> +
> +	*supported =3D ctrl & THC_M_PRT_CONTROL_PORT_SUPPORTED;
> +
> +	return 0;
> +}
> +EXPORT_SYMBOL_NS_GPL(thc_port_supported, "INTEL_THC");
> +
> +/**
> + * thc_port_reset - Drive the reset line of the touch IC
> + *
> + * @dev: the pointer of THC private device context
> + * @hold: keep the touch IC in reset instead of releasing it
> + *
> + * The reset bit of the port control register drives the reset pin of
> +the
> + * touch IC: zero asserts the reset, one releases it. Firmware may
> +leave
> + * the pin released, so a start asserts it and then lets it go rather
> +than
> + * assume it was held.

A function comment should describe what the function does, when to use it, =
and any limitations (if have).
Above thc_port_supported()'s comment is better, I give an example of this o=
ne:
/**
 * thc_port_reset - Control the touch IC reset
 * @dev: THC device context
 * @hold: True to keep the touch IC in reset, false to reset and release it
 *
 * Assert the touch IC reset. If @hold is false, wait at least 1 ms
 * before releasing it.
 *
 * Context: May sleep when @hold is false.
 * Return: 0 on success or a negative error code on failure.
 */

Suggest you checking all your comments and refine them.

> + *
> + * Return: 0 on success, other error codes on failed  */ int
> +thc_port_reset(struct thc_device *dev, bool hold) {
> +	int ret;
> +
> +	/* DEVRST: 0 asserts the reset, 1 releases it. */
> +	ret =3D regmap_write_bits(dev->thc_regmap,
> THC_M_PRT_CONTROL_OFFSET,
> +				THC_M_PRT_CONTROL_DEVRST, 0);
> +	if (ret || hold)
> +		return ret;
> +
> +	usleep_range(1000, 2000);
> +
> +	return regmap_write_bits(dev->thc_regmap,
> THC_M_PRT_CONTROL_OFFSET,
> +				 THC_M_PRT_CONTROL_DEVRST,
> +				 THC_M_PRT_CONTROL_DEVRST);
> +}
> +EXPORT_SYMBOL_NS_GPL(thc_port_reset, "INTEL_THC");
> +
>  /* 125 MHz / (8 * N), with the low frequency bit set. */
>  #define THC_SPI_FREQUENCY_2M2	2232143
>  #define THC_SPI_FREQUENCY_2M6	2604167
> diff --git a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dev.h b/driver=
s/hid/intel-
> thc-hid/intel-thc/intel-thc-dev.h
> index be8a9605d..c34611e78 100644
> --- a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dev.h
> +++ b/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dev.h
> @@ -135,6 +135,8 @@ void thc_ltr_unconfig(struct thc_device *dev);
>  u32 thc_int_cause_read(struct thc_device *dev);  int
> thc_interrupt_handler(struct thc_device *dev);  int thc_port_select(struc=
t
> thc_device *dev, enum thc_port_type port_type);
> +int thc_port_reset(struct thc_device *dev, bool hold); int
> +thc_port_supported(struct thc_device *dev, bool *supported);
>  int thc_spi_read_config(struct thc_device *dev, u32 spi_freq_val,
>  			u32 io_mode, u32 opcode, u32 spi_rd_mps);  int
> thc_spi_write_config(struct thc_device *dev, u32 spi_freq_val,
