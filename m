Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797233040;
	b=pYYXL1idSbkzLX0Yep03+A1f5Y2WG1an1G1KzOGLVvyMBgliPh2yok6RhfaIRp52TFaP
	 /uhXhWvBQm8K41QWaR4bs5Vd1Tj8bWGG39DF/hJ9eKB0K5GM04oqT/uthTTzppucHZDmk
	 dhPUa/gUkYLfQyr4i0xI4j4kKc0YA1szjetkiMe92cElH/S8mGDMmv54n1w4c5G08Flo+
	 0vWJaVuCttTnTQRljLNDEyoxd+Dj+21XzIuI+gNSL78uoFcwt+97BVHpUezQfIWpoPatF
	 iYV7lcSyDSrVTXkg7qc/UYPJvkiHz2L+qa1xeJt77YXDa4q/vYeJmsnAS+Ik2M5HAQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233040;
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
	bh=LqFuIu+23RH6rIfvFbzzn5sUGKw/MKC8BzJIk6Pmd4g=;
	b=x1hBElXyimd/2h7HRT+qIiVDK/buzCBs8VShcDeIpD9iAlu5HlVT/wx7TJ5rN6FYfWeS
	 504WLqbMPx53aoTJPQ573KhSh6VedO4Co8xLO3zQRRiLUFzyLLyWBuutxQqt0A+tJCVM4
	 XdlTB4wFcHF20+AMCd+UK0u81TiGXF4bOB10d26xhdNzgi2o4qhhFeVK2LTCoq6iu2XQO
	 4eT5o4kDfS+ZnCzzEdIty6zgfYPVfsBiOypqDtjce7MncVwgbMVbE46kT+Dnq3kGLK7xV
	 qzic1kMwEoJMGkH12PWaV/hNTQuo0BaR6CBD6JIB/CdEYOYsDRXSnxnqkvZ6Nju9vGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NOk4++Eg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47E38606A31D
	for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 07:23:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47E38606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NOk4++Eg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797233040; x=1828769040;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=LqFuIu+23RH6rIfvFbzzn5sUGKw/MKC8BzJIk6Pmd4g=;
  b=NOk4++EgxyLsWYZlqRO3f6W8CQADqnBCdP1TH5aGPhhx0ufG1q8hMKph
   AWc9rGVFAdgR89sm7jraqXH3AzuUsPb2ZRaIU9AISzSi8QRC0YMFn8OKl
   LZLUlPbw9G1SFtX/4nFAFMhBTQz5d2Kd0EFZT5qQpfy/wHG+SAySiKas6
   huKHFcCwznW1p37nzIDFMH4Tdcenm22qQSb6E4ebePRe5ePUqvp6B2cY9
   hzWy1gnZqRN39gKjIzVb9IrUA8soYJtYSNXcoRzcGaLnNZHplze4kA97X
   ULXGX2Ob9lq27twsqmzxA2PNoclEwUv7CQVez+JxVSPKozO+VwCJfcjaF
   g==;
X-CSE-ConnectionGUID: 4efB9bbrSZqQS9HxeAT3jQ==
X-CSE-MsgGUID: e2KmienXSn2KVNgFF5MHZw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6316985"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6316985"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 23:23:59 -0800
X-CSE-ConnectionGUID: THoB8oWqRHSS64bPQx9V8w==
X-CSE-MsgGUID: zQebFHSFTdKCoBJUmyE8Mw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16708453"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 23:23:58 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 23:23:57 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sun, 13 Dec 2026 23:23:57 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.51) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 13 Dec 2026 23:23:57 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mkVXR4m0d9LoxipPHkKnDOrKrxiYgK8Or/7/8n8YV8DHkDVh3Z1MbIHpWRtfFHVnWGe0Z2kazEQLpCxptHYQPcBsYAuhwpcV4vh9ibRBj6JScMwpIN6j16sT08oIkLzSGNHLzn66jd+7Bf+tidGL+AtobhgW/zkDztJI41CZzxqRBJLPtO1s/SotAwg4Cr637n2Vw6wZVmVVyy0N2qTgMnYLGZzG3CmbPg9IAvt//CDY3CQXarL4+SmEc5Shuq4SOthb87wR56PF2iDE/OXW1+rq19JnII7pI4wbp6BnJw28KRWAAKZYX5A5EwQoJwK/wI7C8oD53RWY9tQeaJVYbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LqFuIu+23RH6rIfvFbzzn5sUGKw/MKC8BzJIk6Pmd4g=;
 b=OXOrK9Z+ZsBpMTl1YSUls+FVy4y3Gc5q/Ec+Z/Hxnw4NVUBBzdRBH1P5/KwmV8W6F3epNHvpBpvOsnFKFwFepmM0B+8NgXCvBm8DJlJP8YWpSaa4ivZaZIGy+gGwHGVSFYF0OW8DoUBTsLRzw6a0FJb0PoTco+gFmftaBIxjYhmn4mfEhRi3bYFPC71J3VaRZD7oD/uOK2iQianyL35ItNXFx6kKutTEXgpPvU7rjzaFb1gbMUZS6T+zs0tpV5FH+b7yrlMUJvUR2hQgTRrdqxJYKD6xsoZNs4lJPLSruv13F/FU7wMzms3VpbUcI/ryCaz6k3YG+FAhSUDO1IR1uA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com (2603:10b6:a03:4e7::5)
 by PH7PR11MB6005.namprd11.prod.outlook.com (2603:10b6:510:1e0::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 07:23:53 +0000
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5]) by SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5%6]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 07:23:53 +0000
From: "Xu, Even" <even.xu@intel.com>
To: wu qianyou <qianywu@gmail.com>, "Sun, Xinpeng" <xinpeng.sun@intel.com>,
	"jikos@kernel.org" <jikos@kernel.org>, "bentiss@kernel.org"
	<bentiss@kernel.org>
CC: "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>
Subject: RE: [PATCH] HID: intel-thc-hid: Fix runtime PM usage count underflow
Thread-Topic: [PATCH] HID: intel-thc-hid: Fix runtime PM usage count underflow
Thread-Index: AQHdixcZvnJPOsXZ00yPss6h22u/NbdcIdaQ
Date: Mon, 14 Dec 2026 07:23:53 +0000
Message-ID: <SJ0PR11MB7704144FE0C9F23806EA9302F4502@SJ0PR11MB7704.namprd11.prod.outlook.com>
References: <CAFJmquApYqgyo+E3QZwxw0Pe5w5unM6q7yB6ojFuUpagE2b7sg@mail.gmail.com>
In-Reply-To: <CAFJmquApYqgyo+E3QZwxw0Pe5w5unM6q7yB6ojFuUpagE2b7sg@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB7704:EE_|PH7PR11MB6005:EE_
x-ms-office365-filtering-correlation-id: af7ea302-792b-4cf1-7b24-08df59b33527
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|38070700021|10067099003|261009223327099003|261009223027099003|261009221727099003|261009220027099003|261009221227099003|261021121427099003|261021123027099003|261102123227099003|261022075727099003|261022105027099003|261028144727099003|261026140227099003|6133799003|11063799006|56012099006;
x-microsoft-antispam-message-info: hXqf9T/ES9OkinXPRgIB/zos2fG74ZY4OHf83sT8b+YMmtbmDXQQMOLo8ii1Yy/APE/y+tlcatH4YDJIOR7O5SOOZqSx3dFe4FyjaGzrnCe1WGis5ZgwWpYxncghSSv3EILtvChRS7u8SvcTslCqNdqARw2XIgcII+f8pQGrp1Ue0XG0GQnFE5uHT2b/w9zW12FqGKM7FMlOr5mDBHgcp0ZZwy9jlFIk6pFs4mX6k+5uSuV6GtOAkKFOwtko0UhrJ/w6fksIPdEL54SHsw4yJjy7cnZWG+XC2BRYHfDeycZ1zFDhqVVyQCPcOBzEvpaKsNtMv8K41KQ/5wnO1aJFp1sOzZovLAkQTXiJ0GIAmPnzaFeECfpxu7GO1VasoLA83yH6OsT4Kl8tZ66Xsd5Gt8RWZYiyUAUgplx9k8GymO0C3ppLTo8FLe5bcs1b8Z02twIDHV8SmboqTsVAruGBWlWkW1rIOyMvVsQrzqqiSBDnriHLTeFJt6sDVe0q5V6gsIOkEm5N8Y3PprJZFy1UbS/aPthiLSHlMPfjYCTVGCTa+XjM6UvdInS2LJgYtRZs0zaGGo+ea6y+D7C8yR4oTZULABuXBJydibkd5GUockrduLuurZWPPUD/JU5vhRey2I1SAQeELoID3Hyq1C0cez1RlVluDv8vagifboBtYgKA5LkGiKOrzsD/az0v3xyDOCpcqMaOCmPDVs+dr4JV5asHMB8gm/knA2i6+smuXOI=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB7704.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261009223327099003)(261009223027099003)(261009221727099003)(261009220027099003)(261009221227099003)(261021121427099003)(261021123027099003)(261102123227099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?VFdCbFZiUlIxWVpmMSs4amovbFlEVXowQXhpOVhGbXk3VkZNUThQTWZrd3BZ?=
 =?utf-8?B?QzRpcmhzQkJCeU1MeFkvNnowbFVKbloxNURJUzllbkNqUERMUDRCZWV1YlpP?=
 =?utf-8?B?R1RiKy9EdWYxWnJRVUFrUy82K1o1VkU5YXdIU013OS9icnZ6WDRXNnRNK0Nr?=
 =?utf-8?B?OXZhTzNoWDBjOTIrSjNwUENuTDdUa2NpempNakcya204cHhWbGlENjAzd21V?=
 =?utf-8?B?L2p5RjFyM1MxSk1pUjR1d1d0OEphSHFXWVRyTy9KTDFseEVUaW5FTCtyUHpy?=
 =?utf-8?B?NHlxYzJlSjJWMVdyUkcvaTIva1RaeTZyaGhRRTl3WnBpOTBORGZMb1g5dDFl?=
 =?utf-8?B?R2EwZnUyWFg1bUdPd3FySWwwODhFbktEN0Z0cm5sNE95SXJ2N2dZSWJrejVJ?=
 =?utf-8?B?azAwN09aSURkSHJrckgvbUxwa3JSem4xTGZ0TXR2UGRIRFhwekkvaFl6ZnJr?=
 =?utf-8?B?VjFOWjZhT2M4MkJxWE9DaFZ1alE1WWlXcFcwczVidmZUazRxSWNhbXFFWVBv?=
 =?utf-8?B?MXVsWW91OXI1citnMTBWL3pkaGh1N0gxV0RmcDJ5WVBUY3l0R3ZwZGEzQmNr?=
 =?utf-8?B?M2Z4Tkg1OXZlRlR3ZFozd2h4OGVHTzQzRXlyQldQQVMvM09ObHR2OWRQQ0FR?=
 =?utf-8?B?VWRvZG9uRlB4dEd2Z1BDNkV4azZWclVKWDkxVjBWeU5ldG56b1Z6VDJUNm83?=
 =?utf-8?B?SXp2M2VxM2pZcHVCRmkwQUhsMS9NNTlrR1E2Y3VRRGRlcGNtYWxNb0VWYTRP?=
 =?utf-8?B?d3R0L2svMDh4TkJ3MXdEUXZZTTJkUEdEeThaZHlHYlZLMFFqckFZTjduSXVE?=
 =?utf-8?B?d2xjSWpCR3hMRUJqcDNqUjJRdXN1SzcrRUlzQVFMSXBpaXQ5emdlVjhzZ1g0?=
 =?utf-8?B?RUFyZTN3ZUNHNThWelRCOERMbnpRSHFVQ2pDbDRaVG4xQ2c1M2haMHNBSlhu?=
 =?utf-8?B?TmdpaFlUQXp5eXV0MzVtTXZyUDNCb2F1Zm9YaFVsc0c1Y3RBcjZrenB0MURh?=
 =?utf-8?B?QmNSUU9PKzlQYWgydFl4U09PblpCUFlkcGUxbDFXVFQ2eEljT2lqa1VkM2Jp?=
 =?utf-8?B?czJxVU84U0tra0xWZXo3d2xlMG8vVUJrdWI2Y2lNSmNuc29IbG42bUxxWHRz?=
 =?utf-8?B?ZllPRmJpWU1tYmxwdmJxVXRjS1JiQ3BNeXpUUUdkYnhwMmdJaitqY2VQZ3Qz?=
 =?utf-8?B?em5ib2N5aTE3UGFydG1vcklibEFlVzFoc3BVN3BpTHNFMGkrR1BiY1NtWUtU?=
 =?utf-8?B?VmU4QjJVNWVadmlzZ3E3cmx5eVJIeFBQQWlpVElvOUMyZXJ4T20rS3VHRkc2?=
 =?utf-8?B?NWxGUHJzZU9QTGFiVlF5S3cwU3ZHOEpFcXZWc09ucDdqVGNvWjd2bHd4YnFy?=
 =?utf-8?B?ZHpoS09PS1hFMXlEaGxJTmZoM1RTQ2I2SkgzYjNjVUJQMFhOWmM4OGxQZ01H?=
 =?utf-8?B?bmZJQVpOUmh6VW9FM0NDOUlXRXNrUGxSbnBMTDZTNWdXMzhoRytjSTd2b0ZP?=
 =?utf-8?B?ekxPSWxVa09ZZGplekVkTzNINjBRQlpVNDZnV2R5anlZMEJCUUl0dG44UUJ6?=
 =?utf-8?B?K0NNSHdLbXdiMWpiT0Q3dy9aSHJJZVN3VnlEclRYRXNmVHJYTzdPbnhNVVY1?=
 =?utf-8?B?dnJEdm1LNnRDa0o0dStNcjNNN0s3SnB3NkpKbFoxcktRamlTb2pCdEpLVWVi?=
 =?utf-8?B?ZHJjRTQ3Zld4NzJJRFNUOXNteXREMVU0ZW5RSWFrQVo0N0hhc0cvWXBSUHNy?=
 =?utf-8?B?RFUrQ045SVdnVDh3dEkvbkhjWUQvL09VT2N1alVJSFE3SDNSdVVPTXZrcFR2?=
 =?utf-8?B?TDBXMGl2dVBhV2s4c0R6YTJiSDZRWFZ2YUpCbFo0Y1RxdDRnYkh5VGhjWXVv?=
 =?utf-8?B?SC9LcnA2YUJTL3RnazJtUzJnTXAzSEhXeHhja0RxaFk4ZjFJZGhYUWR4NWFz?=
 =?utf-8?B?MHE1dGhTNnhkcDRaNm5WbitFUkMwM1pkVFRXQWhoMzBRRGdubmNPNGhLNnFn?=
 =?utf-8?B?Vms5Zmc2TmtNZG1kVGZLSXp0eU51V1pYeGpzc2RvdTdvWWNseHNSSlNiWmlz?=
 =?utf-8?B?cHcvVHB0SjZZekdhUFJiZmNUUmFqNXg5Q3liN3dpYWRYMzVMNkcwNXhWdjBi?=
 =?utf-8?B?dit2SUc3ajJ0OEhXYlgzQ1V3MDNpajJGcWlGUWlmcW1DUnRqbURvN1YwYVRI?=
 =?utf-8?B?d09ld1ovOHIyTEsrL01Ia2d6aDQvZ2JsVkVMUWF6c0RWbnJqekxlZ3VkL1M3?=
 =?utf-8?B?QXVnOVlQK2p3dWFESUgvT0U3MGJFK0JHQ0dMSHdjdkJWeVZHUnRKUUJMRERP?=
 =?utf-8?Q?228Y9BUN6sTJqmF3Pf?=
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
X-Exchange-RoutingPolicyChecked: asaQKiCcxxyiW8MxJr1eZUDY+fqMdF5aGfIzT4aALfZASQacv69pOKVG19w0reFVWIuy0Czl0MxjNnE+EQm1SdQLwJYrloiElhmKAjCMPrJ8UkTUO69eZ5/vkVKATUqGB9sHaeizHdgrV/Z2fE0ft5Fo7s2VeRk+mM7jmQFBmYFeebdy+Pdobwfc6H4HpEKoIypxUircr2yqaMY+DzfVBjf2yqzB6CcYaKMHXPyIEXnPG30/FsYiP8oyzAF3h31AMUsAecdPeKDtIxkrpXqzhw7lpDWCHP0gyh9JvS7hcD3itQj1VS386u9+mCD5TTWeY+jSxyPgE9R0rR0jeqhRVA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB7704.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: af7ea302-792b-4cf1-7b24-08df59b33527
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 07:23:53.4253
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: slCWtX3Kwrfzv8uPF0gYPYz2FAq7JdRBCnibz+hJbPdBQr7xbtm8JURqWhcJCkbu2t5IGPkHMbKecriIF9l8yw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6005
X-OriginatorOrg: intel.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogd3UgcWlhbnlvdSA8cWlh
bnl3dUBnbWFpbC5jb20+DQo+IFNlbnQ6IFN1bmRheSwgRGVjZW1iZXIgMTMsIDIwMjYgMTE6MzIg
UE0NCj4gVG86IFh1LCBFdmVuIDxldmVuLnh1QGludGVsLmNvbT47IFN1biwgWGlucGVuZyA8eGlu
cGVuZy5zdW5AaW50ZWwuY29tPjsNCj4gamlrb3NAa2VybmVsLm9yZzsgYmVudGlzc0BrZXJuZWwu
b3JnDQo+IENjOiBsaW51eC1pbnB1dEB2Z2VyLmtlcm5lbC5vcmcNCj4gU3ViamVjdDogW1BBVENI
XSBISUQ6IGludGVsLXRoYy1oaWQ6IEZpeCBydW50aW1lIFBNIHVzYWdlIGNvdW50IHVuZGVyZmxv
dw0KPiANCj4gRnJvbTogUWlhbnlvdSBXdSA8cWlhbnl3dUBnbWFpbC5jb20+DQo+IA0KPiBEdXJp
bmcgUENJIGluaXRpYWxpemF0aW9uLCBwY2lfcG1faW5pdCgpIGNhbGxzIHBtX3J1bnRpbWVfZm9y
YmlkKCksIHdoaWNoIHNldHMNCj4gcnVudGltZV9hdXRvID0gZmFsc2UgYW5kIGluY3JlbWVudHMg
cG93ZXIudXNhZ2VfY291bnQgdG8gMS4NCj4gbG9jYWxfcGNpX3Byb2JlKCkgdGhlbiBjYWxscyBw
bV9ydW50aW1lX2dldF9zeW5jKCksIGJyaW5naW5nIHVzYWdlX2NvdW50IHRvIDINCj4gYmVmb3Jl
IGludm9raW5nIHRoZSBkcml2ZXIgcHJvYmUgcm91dGluZS4NCj4gDQo+IEJvdGggcXVpY2tpMmNf
cHJvYmUoKSBhbmQgcXVpY2tzcGlfcHJvYmUoKSBjdXJyZW50bHkgY2FsbCBib3RoDQo+IHBtX3J1
bnRpbWVfcHV0X25vaWRsZSgpIGFuZCBwbV9ydW50aW1lX3B1dF9hdXRvc3VzcGVuZCgpIGF0IHRo
ZSBlbmQgb2YNCj4gcHJvYmUsIGRlY3JlbWVudGluZyB1c2FnZV9jb3VudCB0d2ljZSAoMiAtPiAx
IC0+IDApIHdoaWxlIHJ1bnRpbWVfYXV0byBpcyBzdGlsbA0KPiBmYWxzZS4gV2hlbiB1c2Vyc3Bh
Y2UgbGF0ZXIgZW5hYmxlcyBydW50aW1lIFBNIGJ5IHdyaXRpbmcgImF1dG8iIHRvDQo+IHBvd2Vy
L2NvbnRyb2wsIHBtX3J1bnRpbWVfYWxsb3coKSBkZWNyZW1lbnRzIHVzYWdlX2NvdW50IGFnYWlu
ICgwIC0+IC0xKSwNCj4gdHJpZ2dlcmluZzoNCj4gDQo+ICAgaW50ZWxfcXVpY2tpMmMgMDAwMDow
MDoxMC4wOiBSdW50aW1lIFBNIHVzYWdlIGNvdW50IHVuZGVyZmxvdyENCj4gDQo+IFRoaXMgYWxz
byBsZWF2ZXMgdXNhZ2VfY291bnQgdW5iYWxhbmNlZCBhZ2FpbnN0IHF1aWNraTJjX3JlbW92ZSgp
IGFuZA0KPiBxdWlja3NwaV9yZW1vdmUoKSwgd2hpY2ggb25seSBjYWxsIHBtX3J1bnRpbWVfZ2V0
X25vcmVzdW1lKCkgb25jZS4NCj4gDQo+IFJlbW92ZSB0aGUgcmVkdW5kYW50IHBtX3J1bnRpbWVf
cHV0X25vaWRsZSgpIGNhbGxzIGluIHF1aWNraTJjX3Byb2JlKCkgYW5kDQo+IHF1aWNrc3BpX3By
b2JlKCksIGxlYXZpbmcgcG1fcnVudGltZV9wdXRfYXV0b3N1c3BlbmQoKSAod2hpY2ggYWxyZWFk
eSBjYWxscw0KPiBwbV9ydW50aW1lX21hcmtfbGFzdF9idXN5KCkgYW5kIGRyb3BzIHRoZSBzaW5n
bGUgcHJvYmUgcmVmZXJlbmNlKS4NCj4gDQo+IEZpeGVzOiA1ZjQyMGU4MjE1YzYgKCJISUQ6IGlu
dGVsLXRoYy1oaWQ6IGludGVsLXF1aWNraTJjOiBBZGQgUE0NCj4gaW1wbGVtZW50YXRpb24iKQ0K
PiBGaXhlczogNjkxMmFhZjNmZDI0ICgiSElEOiBpbnRlbC10aGMtaGlkOiBpbnRlbC1xdWlja3Nw
aTogQWRkIFBNDQo+IGltcGxlbWVudGF0aW9uIikNCj4gQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5v
cmcNCj4gU2lnbmVkLW9mZi1ieTogUWlhbnlvdSBXdSA8cWlhbnl3dUBnbWFpbC5jb20+DQo+IC0t
LQ0KPiAgZHJpdmVycy9oaWQvaW50ZWwtdGhjLWhpZC9pbnRlbC1xdWlja2kyYy9wY2ktcXVpY2tp
MmMuYyB8IDEgLSAgZHJpdmVycy9oaWQvaW50ZWwtdGhjLQ0KPiBoaWQvaW50ZWwtcXVpY2tzcGkv
cGNpLXF1aWNrc3BpLmMgfCAxIC0NCj4gIDIgZmlsZXMgY2hhbmdlZCwgMiBkZWxldGlvbnMoLSkN
Cj4gDQo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2hpZC9pbnRlbC10aGMtaGlkL2ludGVsLXF1aWNr
aTJjL3BjaS1xdWlja2kyYy5jDQo+IGIvZHJpdmVycy9oaWQvaW50ZWwtdGhjLWhpZC9pbnRlbC1x
dWlja2kyYy9wY2ktcXVpY2tpMmMuYw0KPiBpbmRleCAyOTMxOWI2Li4yZjU3MjE0IDEwMDY0NA0K
PiAtLS0gYS9kcml2ZXJzL2hpZC9pbnRlbC10aGMtaGlkL2ludGVsLXF1aWNraTJjL3BjaS1xdWlj
a2kyYy5jDQo+ICsrKyBiL2RyaXZlcnMvaGlkL2ludGVsLXRoYy1oaWQvaW50ZWwtcXVpY2tpMmMv
cGNpLXF1aWNraTJjLmMNCj4gQEAgLTc1Niw3ICs3NTYsNiBAQCBzdGF0aWMgaW50IHF1aWNraTJj
X3Byb2JlKHN0cnVjdCBwY2lfZGV2ICpwZGV2LCBjb25zdA0KPiBzdHJ1Y3QgcGNpX2RldmljZV9p
ZCAqaWQpDQo+ICAJLyogRW5hYmxlIHJ1bnRpbWUgcG93ZXIgbWFuYWdlbWVudCAqLw0KPiAgCXBt
X3J1bnRpbWVfdXNlX2F1dG9zdXNwZW5kKHFjZGV2LT5kZXYpOw0KPiAgCXBtX3J1bnRpbWVfc2V0
X2F1dG9zdXNwZW5kX2RlbGF5KHFjZGV2LT5kZXYsDQo+IERFRkFVTFRfQVVUT19TVVNQRU5EX0RF
TEFZX01TKTsNCj4gLQlwbV9ydW50aW1lX3B1dF9ub2lkbGUocWNkZXYtPmRldik7DQo+ICAJcG1f
cnVudGltZV9wdXRfYXV0b3N1c3BlbmQocWNkZXYtPmRldik7DQo+IA0KPiAgCWRldl9kYmcoJnBk
ZXYtPmRldiwgIlF1aWNrSTJDIHByb2JlIHN1Y2Nlc3NcbiIpOyBkaWZmIC0tZ2l0DQo+IGEvZHJp
dmVycy9oaWQvaW50ZWwtdGhjLWhpZC9pbnRlbC1xdWlja3NwaS9wY2ktcXVpY2tzcGkuYw0KPiBi
L2RyaXZlcnMvaGlkL2ludGVsLXRoYy1oaWQvaW50ZWwtcXVpY2tzcGkvcGNpLXF1aWNrc3BpLmMN
Cj4gaW5kZXggZWM5NzRkNS4uNTIzOThhOSAxMDA2NDQNCj4gLS0tIGEvZHJpdmVycy9oaWQvaW50
ZWwtdGhjLWhpZC9pbnRlbC1xdWlja3NwaS9wY2ktcXVpY2tzcGkuYw0KPiArKysgYi9kcml2ZXJz
L2hpZC9pbnRlbC10aGMtaGlkL2ludGVsLXF1aWNrc3BpL3BjaS1xdWlja3NwaS5jDQo+IEBAIC02
ODgsNyArNjg4LDYgQEAgc3RhdGljIGludCBxdWlja3NwaV9wcm9iZShzdHJ1Y3QgcGNpX2RldiAq
cGRldiwNCj4gIAkvKiBFbmFibGUgcnVudGltZSBwb3dlciBtYW5hZ2VtZW50ICovDQo+ICAJcG1f
cnVudGltZV91c2VfYXV0b3N1c3BlbmQocXNkZXYtPmRldik7DQo+ICAJcG1fcnVudGltZV9zZXRf
YXV0b3N1c3BlbmRfZGVsYXkocXNkZXYtPmRldiwNCj4gREVGQVVMVF9BVVRPX1NVU1BFTkRfREVM
QVlfTVMpOw0KPiAtCXBtX3J1bnRpbWVfcHV0X25vaWRsZShxc2Rldi0+ZGV2KTsNCj4gIAlwbV9y
dW50aW1lX3B1dF9hdXRvc3VzcGVuZChxc2Rldi0+ZGV2KTsNCj4gDQo+ICAJZGV2X2RiZygmcGRl
di0+ZGV2LCAiUXVpY2tTUEkgcHJvYmUgc3VjY2Vzc1xuIik7DQoNClRoYW5rcyBmb3IgdGhlIHBh
dGNoIQ0KDQpSZXZpZXdlZC1ieTogRXZlbiBYdSA8ZXZlbi54dUBpbnRlbC5jb20+DQoNCj4gLS0N
Cj4gMi41Ni4xDQo=
