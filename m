Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797922712;
	b=E/RmKTJJfuzpPKNYfwckDBCvzbcHylOacvzF0VKeim9moS0HT2fNb79H3i1Dbq2l2KGd
	 +3+mHRU0+NsFn6c/jsDl3yrHGE5UR7UCI+vwHgUqu4YGOVXbiwlnLEkT9MVCXvpHbdr1m
	 gSEA3N3H3Fw6IltclUkSqgcjd7VibmFcf50Uwl9Ahz6jyIHzTHjMT/69958Q9hjydXsZL
	 dmz762zfDZPy4QNjLyW1T2W+44Y882GeIiJVfU5O6CW+X+DlNbL05oUuKIVjX0geKKLFn
	 PUzK3XPmiOu+GY2X/xuTkg6hlXfJVA99ooc5FGsqvDRo1USxIt56O1shDy5bSE0leiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922712;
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
	bh=KHWHMMTdoqdED7tQhpFmgG4J1Ll0fR36Fj0As52xCzk=;
	b=N8jEoXUSwA6pzmHVHRHOuAwA4iY2wvAJGosvrB2xt0FeHh4IShQssvxn2/pknTbfMAZ1
	 dXH5G+nF3abdynmGXpcqgHNTPQTFOgeN1KjIY+Z8bIfjUA+t9uZ+jmGztMtzENvsgMJJY
	 XqAla9Cm+o4M21rFPtR5Uw46JToeaEGx6YUL63AMBPv9ujxjKQ+aWxm5KJXPQMgBtUPqK
	 KaAV+MbkLpXBVBPStEDXi0Sm96hJwxIRFfGn6JQiGA5VN/jafz+U60SY3ow+x9CNh40lo
	 l07y9+QlYLSZHq9tBKm+NOO6K5ru1p4KUAkG1P98cI20TT3xyUASsNPGZK0S4O9fv2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K0nATa7f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D89B606A33F;
	Tue, 22 Dec 2026 06:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D89B606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K0nATa7f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797922712; x=1829458712;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=KHWHMMTdoqdED7tQhpFmgG4J1Ll0fR36Fj0As52xCzk=;
  b=K0nATa7fAww1M2O6+960IpLI88EtwOdz1GkCydfVA/VbE+mAUXTEz9c2
   VyTnB3fFJVtf1JqBPwAsEZusKWhy6CPmfC55u8Kfj48uFK1FgCqlJWrbY
   Gbs62LQiiG9QdNh9wGNAGNzkredmLzuyQRXvIdlsMXLl3/XfhjUBOPbql
   A6wF75a0mcWjr08X1oyYgt/Gxiz2E0HYn6QDDwtxglHKhYt2s68oZsyep
   rJ2w789+LeuSeXWXnVugWMNXJ2s6Z4IGYimxoLAxEt3P1T7SHAs7iVVE1
   BdeUQ7zO2Mxda3sLIafMj27jg1OqvEKi5vdXG4XkqUtT7o8puYY8QKPi5
   Q==;
X-CSE-ConnectionGUID: s18Q6nqeS76fzNUIbBzIag==
X-CSE-MsgGUID: uM+2O6SBR36hIt8bzRxZyw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7017339"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7017339"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 22:58:31 -0800
X-CSE-ConnectionGUID: j8v6kPfORiSjDHUAI1g/iw==
X-CSE-MsgGUID: Cc2uhz/0QU+waBiNPSN+ow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="10545476"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 22:58:30 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 22:58:30 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 22:58:30 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.71) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 22:58:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UOmR/jlmy2qNIoVNwzeJqwA/IgIMe7rxpBgRQQqpg3uV82me67BtazMs8HCifMmF+L+auSI2eulgvu6BGb3+mz2Nowa9AqEDgooVRgpCK9FMQR3t2T4bQI9C4tU0LeeILvq8Z0Sf0KkZ0B1ds7nEuUQScMCa2hZudCk0P4/ddVUDJo2wzoFOicvJfzd2oFn5gqmhTmiIursI0pMXcaeMXCYPuSRMnEqu1bpKgofNFDX0JMy++vVeqIYb259aMnMWtBEFt28rEvgKByHw4LedF3WiEqMKRpJijhZUzYkcW17AKR940NzHHVzp5ZtF0EZ7epSqt4EazMz/F7J3N+t6Rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KHWHMMTdoqdED7tQhpFmgG4J1Ll0fR36Fj0As52xCzk=;
 b=EE4fi1pfGbsEeEoi4yTn4uLHxQGf3MRguFi+6BTx9kNSqRHXQLHMq8DCuZZniI2sD5ITREDzq3XvfvVZvjWKxYJG8kKI9e+QoIhNow+PGlcYTb+6DlW2jVMnyD7N1EqWImygx6wED/dke/djS7u1oNGqqD66+JWsHrOdPHHGMCSpX3JQGc3Uk4nc5ATJh1crV+2FaJ7WuoVyWvfYwvnjI+IEomCQ2FmJUc/GJYQuhw8TH0mwPHydUOw7YisFKrPYAW0AmShB8iaEjViEOBiS6R2ywRfxwgJvpQ09xwumOhwGi9HC1R0pMI2NXgd1vO7GKz7odLrdIZg2G36OOEIkHQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com (2603:10b6:a03:4e7::5)
 by SACPR11MB441135.namprd11.prod.outlook.com (2603:10b6:806:542::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 06:58:25 +0000
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5]) by SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 06:58:25 +0000
From: "Xu, Even" <even.xu@intel.com>
To: Emfox Zhou <emfox@debian.org>, "Sun, Xinpeng" <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
CC: "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>
Subject: RE: [PATCH v13 3/6] HID: intel-thc-hid: intel-ipts: Receive reports
Thread-Topic: [PATCH v13 3/6] HID: intel-thc-hid: intel-ipts: Receive reports
Thread-Index: AQHdj6wTx8ShHSuMn0y8e0Qp++0LqLdnBAeggAE/HgCAABHzwIAAK1wAgAAIDmA=
Date: Tue, 22 Dec 2026 06:58:25 +0000
Message-ID: <SJ0PR11MB77049855AC9734FCEBF82FB8F458A@SJ0PR11MB7704.namprd11.prod.outlook.com>
References: <20261219112741.11-4-emfox@debian.org>
 <SJ0PR11MB77044B64DD189392A0BD9CBCF4592@SJ0PR11MB7704.namprd11.prod.outlook.com>
 <1797901834.4.emfox@debian.org>
 <SJ0PR11MB7704A6338CF4DD6522FEF981F458A@SJ0PR11MB7704.namprd11.prod.outlook.com>
 <1797915000.3.emfox@debian.org>
In-Reply-To: <1797915000.3.emfox@debian.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB7704:EE_|SACPR11MB441135:EE_
x-ms-office365-filtering-correlation-id: eeda9365-06f5-416b-eea6-08df5ff8f99c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|4143699003|11063799006|6133799003|22082099003|18002099003|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261022105027099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|38070700021|10067099003;
x-microsoft-antispam-message-info: DXMnP1m3Jsb33NHNyIzItuiBmoWCsMZUMur9fn03t7OeOV6YntC0QjN8LGXtpE+TTXUNib5LtuqtIQOS1BV/p2Z1mPw1dJR66GfHu+8Py2cj8TuFDZZyII5wASIyTbFHaGn9JvqEMrw6FL8NqYF28l8Bye60B7J5Gp0uAayNH59KH3L3A4XBlUZff9BnWhJw/EkWSe6O9jdejOKtXBQrVuNLfak1KR6TF3r/ghPofNZXZwP3+wFCbXjiCxL161+LCFhd7Kn2UFnW2qrboxvuTSi6iCJjbVbRwOggyA+K1/8mV23b5kwCGOMnItIxDm1I67waE7XQ2ayeDUTjB21LcfP+KHQo9TuTCfJE4xxV63zjxefKDfgF8vBIlMOsAfjxrInMcvFDCP3NlZu1LTZqenNYp54pAwl4pgdwZATQwnsZfrNrQMJzSiU1ktu6cUk4KnX6DXFJ2uQRhgAo01vLg3ASqKoOkHqnZ9myJTAMN3qy19LzWskMmc87NGQ9IN0bRu9h8liBBwS3uNcXRlksK93txFXcQ4INYEt76NrDDicYzBZCICQJ9WQIK71wddfwPngr8ZooPz9eiiUcR8lTANi4cs41Y2Bk9UNRyNpBh8qFsmqLBiCe/5zp1sVK03WZWtXdgp6wC6M1Sv+sO47QO/kUuKv47WRMPlSY50RQG98DkNDXUN4I7aKI8wiLTJPccxS1mCoImfwmstf2FT3vjh/rFiUprL6ZfkmJRuZNF74=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB7704.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(4143699003)(11063799006)(6133799003)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261022105027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(38070700021)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?UWd2RE5yTURaODBSWlhFejh0RitVb2tkeGcrazFWQVBtbXZnWUt6c2hkdXNZ?=
 =?utf-8?B?M0xjYUp4K2FGZm10SGZ0ZU0wckpjcFlsYURMYmdUQ0JoQ1hFN1Arc0ppSmJn?=
 =?utf-8?B?d29RUHRkZnlJbUZUSmMrZkxKaDBRL3RiUDI1KzRaY2N0OTdiaFJhYlkxOXht?=
 =?utf-8?B?TWdVV0Qyb0JmR1NiQmdZZ1RnUHhxY0tQcE9YaGZEMzFvdjhtTTdRTFhjZHg4?=
 =?utf-8?B?Qkd6Yjh6SWNWVTVHTGZ6dWlZU0RwMm1jbGxNSTVpMlRIRjBuckx2ZU50Rk0y?=
 =?utf-8?B?MWdSMDJnQ2I1bHo3dTU2M3lRVndOM2lMaWVYS0pxVm4wNDBnUE8rVU9GMGdX?=
 =?utf-8?B?ZEFIb0pLei9RQlQ0OWxzS0wyODdES2Y4OVlJNFRzT0NDY1lOVncwd1BWeC90?=
 =?utf-8?B?eEJXcGJqVGFhNWw5SVRGSWRyN1JJMzFEcmFiRHhkSzBwei9IbmxQUU53R01J?=
 =?utf-8?B?dG9sV3hWcUFXb1NxTDFrSzYvS1M5bUhjdWgvUDZXSGdQK2FNWWJEblJpUk5O?=
 =?utf-8?B?aGhhU25McklKUHlURGZ1TStqL1BUVlljaU1BNXpYeGsza2RsQjBOdC9YSmpa?=
 =?utf-8?B?cUJPbi9PL2N2NWE4Y1RpWjRmVnRXMmlUUy9Ka2Y4RmRiczFsZkZqRFlPWFFt?=
 =?utf-8?B?QWl2WmVHRDlpanpBQWpkc09LbndGMVhtaTFIdmhFQ0VNeCt3ek1iV1BwTnQ0?=
 =?utf-8?B?UDBVSzV6MG9SVWYra2lZZDY2dUtEU3hLTndCd2VaWmlmanRheWVzSmRTbU1W?=
 =?utf-8?B?SVplcUxnSUNHWm9kbm9zeEhMTHhyR0xCVmVGMlFLVkRTYXhpSGNaSWIwZmNJ?=
 =?utf-8?B?R2JKTHB0blF4YjlBVjR2cDVTOGJvVEliOGNaMEVJRlpOV1pNb0xRVDhZalN0?=
 =?utf-8?B?ZytEd2RTSk82NUVqNE1xOWJPTndOWnEyM29aNGdGVVJybjdnVTFjUHpuTkh2?=
 =?utf-8?B?UHRuSm1yQzFCTzBrcTFDR1RFMGduZWtnVnQ5S1hDSFFvNWtmYzdPL1ZKbk0v?=
 =?utf-8?B?M0hUdkFkQU5xWlpHWDdSdUduU3oxeEk0OEpxdVBVeXJPSzVGTWkxZUxyaHgv?=
 =?utf-8?B?ZGM4NWhsc0RqRzVjQUNiby9yU1FvQ21scVNaaHYvMXZvRkhEMTZPRjIzcEZ5?=
 =?utf-8?B?REdRVSsyS29qWHNrZTh6U3lIV2NYaFJ4cmJjdzJnNkQwWHFRTmhGaXp3cUVj?=
 =?utf-8?B?dlFYaDM1OXZ6T0NnajUyMy80OE84VkFCb3JtWlZ2T2E0cWE2eW9ZWDdNaHQv?=
 =?utf-8?B?ZUk0ZTV2K3FqMnptMlA1aGFDcjJySmlXbURVQTlNNUZ3TEdNK0FRby9kQk5l?=
 =?utf-8?B?S3ZyYXphU2Izcmt6aHNYVW9JSkFuUk95Z2VtdkMranFVV21oMlRJS1h5WEYz?=
 =?utf-8?B?NkRtNDFxa3ZRRW5yNW1QTW9ndjZMTlVkWkhGeUtGWGlBTDRBbExMZ2FhNkxL?=
 =?utf-8?B?WGhFaVNqSzJkbUNqRENoQStLeWtkT2lONUpBK2hPT242a0RscFQ1Vng3Umdx?=
 =?utf-8?B?NUdBNXFqY0RXeFBSaG4xblRqRWZMdENHYXI3MGVPVmVRdlJXK3VpV1IzVUM3?=
 =?utf-8?B?TmUyRmd3YUV3dXNBOW1IbVFudnJjNFBVRnVvYWNNTUQrUVJGdUlMdEgxSjJ6?=
 =?utf-8?B?SnhEbUFLTWFjMnFkSkRoZ0ZPNWZjQmFiRHlGb2hIcG5OVE9EUVhmM2tRK3VN?=
 =?utf-8?B?dFRNNVEzSG84OWJGVzFWUHdjSHdGbHJVdFJLWVZEcVI3dWkzcXRUQURTZm1u?=
 =?utf-8?B?MmhKWkppZkc1Zkc4QlNWNW9KVTg5bzNKRlB4dEhjbmtIT0JYTFBmUGVaNWZG?=
 =?utf-8?B?TUxYQ2hNbjVabmpjdGZ6eGJvd295YUoxU1VMVXE2TzcwZFFtNEdycnJPVDN0?=
 =?utf-8?B?WGRhTTY5c3M4Qi83RDhJTHFqVmt6cXJXVUROenl5VW1zbHNnc1dlNm4zejlX?=
 =?utf-8?B?QmFVRlFSdnFsR1o2QTc2QitZOXRRZkg0UUJHOW1jZXp0ck45RE1MRzFiTFlX?=
 =?utf-8?B?Tmw5MlBKS0dMUUJSd1JCOWhaclRzNDVlWUtGekV6V1lQZmt6ZFg2RXBiQmU2?=
 =?utf-8?B?ZHg2RlVQYm5DSndZOENWNDFyV1ozWGl4QzV2QzBNY2lQS09hTDFkeHFKZ2RJ?=
 =?utf-8?B?RFdnYWhqaGZIaGMwTEhYamsxbmQ3R0ptelFUYjVQK05hakRhcW4zQVpDQ1VT?=
 =?utf-8?B?QzBvKytsNXA2TXluRG9TeTl2aXJ6aU8yb0ttSFZFMHJqL0ZNUWxKT0FOeTdQ?=
 =?utf-8?B?bEtDTExiTHZxUHdVQ1U4RmpTWFVIVE5OWDk3dGQzdUNEKy9DejZ6NW0wRnVP?=
 =?utf-8?Q?2fOQ9mFRCbPzICNzlt?=
Content-Type: text/plain; charset="utf-8"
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
X-Exchange-RoutingPolicyChecked: c3fUha8HIpRP9EMOxiTM+peRMWwz9Sv0B6t95h0DfcMZbUIyXOXBC12/mkFWb8CI/5K0i3IdodTzJ9M+0PkUzRI+UGcon3IJAmxpju0PzIKdEA9asGTcfH3JpXX0iKYdyWXY8snuEUFGfOZajo6gbtznId/F/3VURQM5o0S0bgLC7sU/61zN21f8hXWCJmWcI/Sn7J4G+wTgo+2xydjKbmEKlq621sZ0qNqnyBy7VOXLrll4k1ZZl361F2e/hexswolUpInyK36zaOftu3q15cTiFZQZLB5oTlNNAxH8xaDNGb+51G+GGfJJukSHKYrzD5eVTgyTmkIWysfzB9zjnQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB7704.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eeda9365-06f5-416b-eea6-08df5ff8f99c
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 06:58:25.3837
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: USbZBJEQIapIFWTjzbLjsSM1KEFYlJhp3C6rIgfqPpr6D4bDNCYZqecpaKWU/NPaW54Odc6151nElsOYCKk0OQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SACPR11MB441135
X-OriginatorOrg: intel.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogRW1mb3ggWmhvdSA8ZW1m
b3hAZGViaWFuLm9yZz4NCj4gU2VudDogVHVlc2RheSwgRGVjZW1iZXIgMjIsIDIwMjYgMTI6NTAg
UE0NCj4gVG86IFh1LCBFdmVuIDxldmVuLnh1QGludGVsLmNvbT47IFN1biwgWGlucGVuZyA8eGlu
cGVuZy5zdW5AaW50ZWwuY29tPjsgSmlyaQ0KPiBLb3NpbmEgPGppa29zQGtlcm5lbC5vcmc+OyBC
ZW5qYW1pbiBUaXNzb2lyZXMgPGJlbnRpc3NAa2VybmVsLm9yZz4NCj4gQ2M6IGxpbnV4LWlucHV0
QHZnZXIua2VybmVsLm9yZzsgbGludXgta2VybmVsQHZnZXIua2VybmVsLm9yZzsgbGludXgtDQo+
IGRvY0B2Z2VyLmtlcm5lbC5vcmcNCj4gU3ViamVjdDogUmU6IFtQQVRDSCB2MTMgMy82XSBISUQ6
IGludGVsLXRoYy1oaWQ6IGludGVsLWlwdHM6IFJlY2VpdmUgcmVwb3J0cw0KPiANCj4gSGkgRXZl
biwNCj4gDQo+ID4gVGhlbiB0aGVzZSBzdGF0ZSBuYW1lcyBjb25mdXNlZCBtZS4NCj4gPg0KPiA+
IFBFTkRJTkcgbWVhbnMgcmVjb3ZlciBmbG93IHBlbmRpbmcsICBSVU5OSU5HIG1lYW5zIHdvcmsg
aXRlbSBydW5uaW5nLA0KPiBTVE9QUElORyBwb2ludHMgdG8gZHJpdmVyIHdhbnQgc3RvcHMgdGhl
IHJlY292ZXIgZmxvdy4NCj4gPiBUaGV5IHJlZmVyIHRvIHRocmVlIGRpZmZlcmVudCBlbnRpdGll
cywgYnV0IHNoYXJlIHRoZSBzYW1lIG5hbWUgcHJlZml4IGFuZCBhcmUNCj4gcGxhY2VkIGluIHRo
ZSBzYW1lIGVudW0sIHdoaWNoIGNhbiBlYXNpbHkgY2F1c2UgY29uZnVzaW9uLg0KPiANCj4gSSBh
Z3JlZSB0aGF0IHRoZSBjdXJyZW50IGZsYWdzIGRlc2NyaWJlIHRocmVlIGRpZmZlcmVudCBjb25k
aXRpb25zOg0KPiByZWNvdmVyeSByZXF1ZXN0ZWQsIHJlY292ZXJ5IHJ1bm5pbmcsIGFuZCBzdG9w
IHJlcXVlc3RlZC4gU2hhcmluZyB0aGUNCj4gYFJFQ09WRVJfYCBwcmVmaXggbWFrZXMgdGhhdCBo
YXJkIHRvIHNlZS4NCj4gDQo+ID4gQWN0dWFsbHksIHRoaXMgaXNzdWUgaXMgZWFzeSB0byByZXNv
bHZlLiBJIHN1Z2dlc3QgdXNpbmcgYSBzaW5nbGUgZW50aXR5IGFuZCByZWZpbmluZw0KPiBpdHMg
c3RhdGVzLiBGb3IgZXhhbXBsZSwgdXNlIHRoZSByZWNvdmVyIHdvcmsgaXRlbSBhcyB0aGUgZW50
aXR5Og0KPiBUSENfSVBUU19SRUNPVkVSX05PTkUgZHVyaW5nIGluaXRpYWxpemF0aW9uIGFuZCB3
aGVuZXZlciBubyByZWNvdmVyeSBpcw0KPiBuZWVkZWQ7IFRIQ19JUFRTX1JFQ09WRVJfUVVFVUVE
IHdoZW4gdGhlIHdvcmsgaXRlbSBpcyBlbnF1ZXVlZDsNCj4gVEhDX0lQVFNfUkVDT1ZFUl9SVU5O
SU5HIHdoZW4gZXhlY3V0aW9uIGJlZ2luczsNCj4gVEhDX0lQVFNfUkVDT1ZFUl9TVE9QUElORyB3
aGVuIHRoZSB3b3JrIGl0ZW0gbmVlZHMgdG8gYmUgc3RvcHBlZDsgYW5kDQo+IFRIQ19JUFRTX1JF
Q09WRVJfU1RPUFBFRCBvbmNlIGl0IGhhcyBmaW5pc2hlZCBvciBoYXMgYmVlbiBmb3JjaWJseSBz
dG9wcGVkLg0KPiA+DQo+ID4gV2hhdCdzIHlvdXIgaWRlYT8NCj4gDQo+IFRoZSBmaXZlLXN0YXRl
IG1vZGVsIGNhbiBiZSBtYWRlIHRvIHdvcmsgd2l0aCBhdG9taWMgdHJhbnNpdGlvbnMsIGJ1dCBg
c3RvcCgpYA0KPiBoYXMgYXQgbGVhc3QgdHdvIGRpZmZlcmVudCBjYXNlczoNCj4gDQo+IC0gYSB3
cml0ZSBpcyBhbHJlYWR5IGluIGZsaWdodDogYFNUT1BQSU5HYCBpcyB0cnVlLCBgUlVOTklOR2Ag
aXMgZmFsc2UsDQo+ICAgYW5kIHRoZSBJUlEgaGFuZGxlciBtdXN0IHN0aWxsIHdha2UgdGhlIHRo
cmVhZCB0byBkZWxpdmVyIHRoZSB3cml0ZQ0KPiAgIGNvbXBsZXRpb247DQoNCkl0IGRvZXNuJ3Qg
bWF0dGVyLCBpbiBnZW5lcmFsLCByZWNvdmVyIHdvcmsgaXRlbSBvbmx5IHJlc2V0IFJ4IGNoYW5u
ZWwsIGFuZCB3aG9sZSBvcGVyYXRpb24gaXMgcHJvdGVjdGVkIGJ5IGJ1cyBsb2NrIHdoaWNoIGFs
c28gcHJvdGVjdCB0aGUgd3JpdGUuDQpTbyB0aGVyZSBpcyBubyBjb25mbGljdGlvbi4NCg0KPiAt
IHRoZSByZXNldCB3b3JrIGlzIGBSVU5OSU5HYDogYFJVTk5JTkdgIGFuZCBgU1RPUFBJTkdgIGFy
ZSBib3RoIHRydWUsDQo+ICAgYW5kIHRoZSBoYW5kbGVyIG11c3Qgbm90IGFja25vd2xlZGdlIHN0
YXR1cyBvciB3YWtlIHRoZSB0aHJlYWQuDQo+IA0KPiBBIHNpbmdsZSBgU1RPUFBJTkdgIHN0YXRl
IGNhbm5vdCBkaXN0aW5ndWlzaCB0aGVzZSB0d28gY2FzZXMuIGBTVE9QUEVEYCBpcyBhbHNvDQo+
IG5vdCBuZWVkZWQ6IHRoZSBwb3J0IHN0YXRlIGlzIGFscmVhZHkgYERPV05gLCBhbmQgYHRoY19p
cHRzX3N0YXJ0KClgIHJlc2V0cyB0aGUNCj4gcmVjb3Zlcnkgc3RhdGUuDQoNClRoZSBzdGF0ZXMs
IGZyb20gbXkgZGVzaWduLCBzaG91bGQgYmUgbGlrZSB0aGlzOg0KMS4gVEhDX0lQVFNfUkVDT1ZF
Ul9OT05FIGR1cmluZyBpbml0aWFsaXphdGlvbiBhbmQgd2hlbmV2ZXIgbm8gcmVjb3ZlcnkgaXMg
bmVlZGVkLiBTZXQgYnkgZHJpdmVyIG91dCBvZiByZWNvdmVyIHdvcmsgaXRlbS4gDQoyLiBUSENf
SVBUU19SRUNPVkVSX1FVRVVFRCB3aGVuIHRoZSB3b3JrIGl0ZW0gaXMgZW5xdWV1ZWQuIFNldCBi
eSBkcml2ZXIgd2hlbiBxdWV1ZXMgdGhlIHJlY292ZXIgd29yayBpdGVtcy4NCjMuIFRIQ19JUFRT
X1JFQ09WRVJfUlVOTklORyB3aGVuIGV4ZWN1dGlvbiBiZWdpbnMuIFNldCBieSB3b3JrIGl0ZW0g
aXRzZWxmIGluIHdvcmsgaXRlbS4NCjQuIFRIQ19JUFRTX1JFQ09WRVJfU1RPUFBJTkcgaXMgYmV0
d2VlbiBUSENfSVBUU19SRUNPVkVSX1FVRVVFRCBhbmQgVEhDX0lQVFNfUkVDT1ZFUl9SVU5OSU5H
LCB3aGljaCBpcyB1c2VkIHRvIGZvcmNlIHN0b3AgdGhlIHJlY292ZXIgd29yayBpdGVtLCBzdWNo
IGFzIHN1ZGRlbmx5IHNodXRkb3duLi4uIFNldCBieSBkcml2ZXIgb3V0IG9mIHdvcmsgaXRlbSwg
YnV0IGNoZWNrZWQgYnkgd29yayBpdGVtIGJlZm9yZSBydW5uaW5nLg0KNS4gVEhDX0lQVFNfUkVD
T1ZFUl9TVE9QUEVEIG9uY2Ugd29yayBpdGVtIGhhcyBmaW5pc2hlZCByZWNvdmVyeSBvciBoYXMg
YmVlbiBmb3JjaWJseSBzdG9wcGVkLiBTZXQgYnkgd29yayBpdGVtIGJlZm9yZSB3b3JrIGl0ZW0g
cmV0dXJuLg0KDQpBbGwgc3RhdGVzIGFyZSBmb2N1cyBvbiByZWNvdmVyIHdvcmsgaXRlbSBpdHNl
bGYuDQoNCj4gDQo+IFRoZXJlIGFyZSB0d28gd2F5cyBmb3J3YXJkOg0KPiANCj4gQSkgVXNlIGEg
d29yay1pdGVtIHN0YXRlIGVudW0gcGx1cyBhIHNlcGFyYXRlIHN0b3AgcmVxdWVzdCBmbGFnOg0K
PiANCj4gICAgLSBgcmVjb3Zlcl9zdGF0ZWA6IGBOT05FIC8gUVVFVUVEIC8gUlVOTklOR2ANCj4g
ICAgLSBgc3RvcF9yZXF1ZXN0ZWRgOiBib29sZWFuDQo+IA0KPiAgICBgc3RvcF9yZXF1ZXN0ZWRg
IGlzIG5vdCBhIHdvcmstaXRlbSBzdGF0ZSwgc28gaXQgc3RheXMgc2VwYXJhdGUuDQo+ICAgIFRo
ZSBlbnVtIHRyYW5zaXRpb25zIG5lZWQgYXRvbWljIHVwZGF0ZXMgKGUuZy4gYGNtcHhjaGdgKS4N
Cg0KRnJvbSBhYm92ZSBkZXNjcmlwdGlvbiwgdGhpcyBBKSBjYXNlIGlzbid0IGEgcHJvYmxlbS4N
CkZvciBub3JtYWwgY2FzZSwganVzdCBjaGVjayBpZiAocmVjb3Zlcl9zdGF0ZSA9PSBUSENfSVBU
U19SRUNPVkVSX05PTkUpLCBpZiBub3QsIHRoZW4gd2FpdCAgZm9yIFRIQ19JUFRTX1JFQ09WRVJf
U1RPUFBFRC4NCkZvciBzdWRkZW5seSBzaHV0ZG93biBvciB1cmdlbnQgY2FzZSwgY2hlY2sgaWYg
KHJlY292ZXJfc3RhdGUgPT0gVEhDX0lQVFNfUkVDT1ZFUl9OT05FKSwgdGhlbiBnbyBvdXQ7IGlm
IChyZWNvdmVyX3N0YXRlID09IFRIQ19JUFRTX1JFQ09WRVJfUVVFVUVEKSwgdGhlbiBzZXQgcmVj
b3Zlcl9zdGF0ZSA9IFRIQ19JUFRTX1JFQ09WRVJfU1RPUFBJTkcsIGFuZCB3YWl0IGZvciBUSENf
SVBUU19SRUNPVkVSX1NUT1BQRUQ7IG90aGVyIHdpc2UsIGhhcyB0byB3YWl0IGZvciBUSENfSVBU
U19SRUNPVkVSX1NUT1BQRUQuDQoNCj4gDQo+IEIpIEtlZXAgdGhlIGJpdG1hc2ssIGJ1dCBuYW1l
IHRoZSB0aHJlZSBjb25kaXRpb25zIGV4cGxpY2l0bHk6DQo+IA0KPiAgICBUaGUgZmllbGQgYHJl
Y292ZXJfc3RhdGVgIHN0YXlzIGFuIGB1bnNpZ25lZCBsb25nYCBiaXRtYXNrLiBSZW5hbWU6DQo+
IA0KPiAgICAtIGBUSENfSVBUU19SRUNPVkVSX1BFTkRJTkdgIC0+IGBUSENfSVBUU19SRUNPVkVS
WV9SRVFVRVNURURgDQo+ICAgIC0gYFRIQ19JUFRTX1JFQ09WRVJfUlVOTklOR2AgLT4gYFRIQ19J
UFRTX1JFQ09WRVJZX1JVTk5JTkdgDQo+ICAgIC0gYFRIQ19JUFRTX1JFQ09WRVJfU1RPUFBJTkdg
IC0+IGBUSENfSVBUU19TVE9QX1JFUVVFU1RFRGANCj4gDQo+ICAgIE5vIGZ1bmN0aW9uYWwgY2hh
bmdlIGFuZCBubyBuZXcgYXRvbWljIHByaW1pdGl2ZS4gVGhlIHN0b3AgYml0IGNhbg0KPiAgICBj
b2V4aXN0IHdpdGggdGhlIHJlY292ZXJ5IGJpdHMuDQoNCkkgZG9uJ3QgdGhpbmsgb25lIHN0YXRl
IG11c3QgYmUgaWRlbnRpZmllZCBhcyBtaXhlZCBkaWZmZXJlbnQgYml0IGZsYWdzIGlzIGEgZ29v
ZCB3YXkuIA0KDQpXaGF0J3MgeW91ciBvcGluaW9uPw0KDQpCZXN0IFJlZ2FyZHMsDQpFdmVuIFh1
DQoNCj4gDQo+IE9wdGlvbiBBIGhhcyBjbGVhcmVyIHNlbWFudGljcywgd2hpbGUgb3B0aW9uIEIg
bmVlZHMgbm8gbG9jayBhbmQgZG9lcyBub3QgYWRkDQo+IGNvZGUgY29tcGxleGl0eS4gV2hpY2gg
ZG8geW91IHByZWZlcj8NCj4gDQo+IFRoYW5rcywNCj4gRW1mb3gNCg==
