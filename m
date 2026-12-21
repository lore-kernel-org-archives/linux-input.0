Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797831051;
	b=VgHyWv2r6nfjvgApwMcWvz/4Tm2tgn1u1gUE8IqpsmLcX1ek+vBzo8hKyH4ylHLLTchg
	 XwFpuy4kQJxGHVOAWYTd1iUv6jysu43WrV+WJIWHpuW+gQB2zDmnZCUsniZvpgNb4vPdr
	 kttC+6zCO8d1Ikw5hpgtz2PZWgNy+wWevo2smdoCVNjSZJT9C6XN7f4/7Af27ughcTOoE
	 +W4WNA+kFN15tjL+5Vfc4o1RuPwIqaDZjBMGlRn5RVir2x/WwYZBr3HOjUn3kXecDlzxU
	 uYlh97M0Trklxj9u6XJLlWvXrEsIbkCfaYeOH4p0ICXTe6cpFkbvkcdu6mkIuLG+nCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831051;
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
	bh=hb0VcwLO79wnD7FVtVFKKAzSm2i3My41EOgiwxsvN6Q=;
	b=ys+orZJT7Kk6VbQv8bMtYgOAFTLt7oEcIxryPc0Xami7Ek5wzuwrnRdR5KJQWJXGoSWi
	 AG/4FFgP1QUi2RiBKI0HhrDRyaA3yi8drdf91hRD3zxS7BWm8Wfts0ctgfkz3BVQeznAV
	 Ap/MvnH05ml8KdIAqH5kO1kBCioROcOGjukyqjb5Pisk8S1KM1/+wiSTeBnMzbhZqfagy
	 zeZsJ01MioUDc9q2qtcSg4n6D6PcjBztPB9A3qkkLJPdBmGo/TmBF9fDlvGoLw3yNvRtx
	 kQ4o7LquPkGZcF3XI8nc4qtt6U83hQgqdo8f0eDDFko2C3/h6FbQGc1tD80bTx2z+4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KS1e21Ri;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE1B2606A334;
	Mon, 21 Dec 2026 05:30:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE1B2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KS1e21Ri
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797831050; x=1829367050;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=hb0VcwLO79wnD7FVtVFKKAzSm2i3My41EOgiwxsvN6Q=;
  b=KS1e21RiGnSV9Xb9naQ5QcKtPTaxSWU41aJWVsgtwQeb/3fSB4e3h2bY
   wZNrNvLf7QANNwZ554jHKqMTbDRCGPzbOaIdUCMeiwGl3+Hfz6aWMixuJ
   cCCHaEGsFPdIUPIu7lhZmzraDdz/7mCA369tHE8CzXk5Dizeu1WS+dhpC
   cy5BwAL6lAytKau4Hxh7HDd/BiySRqDdKezyGI6xag8vkY4SmbyHrWTCb
   Y8AIVqtw9BxEnCDkK6ZadV+fYQ5EF8Zp2cmJMr5S3e6CcuJgWVBog/YQw
   rKst2Tq0eYP/HmAum8P8Z/Y+JXG+JsC0ISU5U/VwTop01H1tyPFzM0MMI
   w==;
X-CSE-ConnectionGUID: HZVX/5UeSPesHkbpchrdbQ==
X-CSE-MsgGUID: aiCTtWhBRZK+yGfHZc1Xew==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6770797"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6770797"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 21:30:49 -0800
X-CSE-ConnectionGUID: DrzPRXkNSWSZmmiI3jRJGg==
X-CSE-MsgGUID: Z1u+bVNZRQCBsuYtpIf5rQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18519053"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 21:30:49 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 21:30:48 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sun, 20 Dec 2026 21:30:48 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.54) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 21:30:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XabTCiETz2IA0UhVsoa0maNVMkVDVcUcbuZL5hJdVvzYkbu7Sf2YwcRG8xpxQGZltsJUyria2sVq6R/nMy3WpwPpahI/SjcqFUlgfuTF0+1wefJe18TAG9CkixVF5ceQq7jlkxpzJyPJf4zg/uNb4yT4necn5ro3pJH3DS/464+6Lq0tec0IzfFoZk63W6D5Fuh5oK1HLDk5J0rKCfsQWqM0R6gyl3htfyafbohudk7enXwJBE9hb08HqNif9F3S0LAFweX86fYm+C4JFQa1Vl0wRbfPIVtjBr6TlKYInej+gQE1Gt973C+bUqOy7aEljtsX1/InPKhMm4aYihhq+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hb0VcwLO79wnD7FVtVFKKAzSm2i3My41EOgiwxsvN6Q=;
 b=BCIY5BBpIQ/wCVEnidZzwAXCn+TpFDw3eIRywRf03MER0UtyjOFmPQXxtv+8tKbLQiMOPQcrSES7VExE4Er6EFHvsh71txFw5Y5ligPPxD2Cs57qxdmTDIQrHLLXpvpO02VDz+OYDMhM4urcGvFXVdIZMAKBEOa/gUAJAvGCMRECfBy2QtlQZVByV6BVsqzr4Gq+Kuwkl2A63+xIkyD8tZOyhzC2MBNSyMG3cHDzL4m9XFXN3TZxMND/4gYUeALfVt2PpNchcKSbZOuNb4dM/l+51Z2DJpNogCAq/2dxda/NW4UMz/NNGlwG/w86fzJ/bw895sdWyVevYxSS58F2Qw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com (2603:10b6:a03:4e7::5)
 by MW4PR11MB7008.namprd11.prod.outlook.com (2603:10b6:303:227::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 05:30:44 +0000
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5]) by SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5%6]) with mapi id 15.21.0688.013; Mon, 21 Dec 2026
 05:30:44 +0000
From: "Xu, Even" <even.xu@intel.com>
To: Emfox Zhou <emfox@debian.org>, "Sun, Xinpeng" <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
CC: "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>
Subject: RE: [PATCH v13 6/6] HID: intel-thc-hid: intel-ipts: Document the IPTS
 mode
Thread-Topic: [PATCH v13 6/6] HID: intel-thc-hid: intel-ipts: Document the
 IPTS mode
Thread-Index: AQHdj6wfdGkkShNizESXOjwAyQ34Ubdm+VsA
Date: Mon, 21 Dec 2026 05:30:44 +0000
Message-ID: <SJ0PR11MB770472361E85FAEF40DE9BB2F4592@SJ0PR11MB7704.namprd11.prod.outlook.com>
References: <20261219112741.11-1-emfox@debian.org>
 <20261219112741.11-7-emfox@debian.org>
In-Reply-To: <20261219112741.11-7-emfox@debian.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB7704:EE_|MW4PR11MB7008:EE_
x-ms-office365-filtering-correlation-id: 7fd62e59-ed57-4511-e0e7-08df5f238f47
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|56012099006|11063799006|4143699003|5023799004|6133799003|261009223027099003|3023799007|38070700021|18002099003|22082099003|261021135927099003|261021130227099003|261026130827099003|261026140227099003|261026121527099003|261022115727099003|261022113327099003|261022105027099003|261028144727099003|261022075727099003|261021121427099003|261021123027099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info: 8KAaKTlYhgujKfQ2qtC27CtK4Z3GW8XGJ/JpB23jaCSZJ+1mH9bkrEjM3HTjpZlVGXNe+yYjziuDllcCUFj73fco4nvWC9n5T0cK1DsVRzPN67ip4f8GIspjarPLH+wfoYOhJ+zrCDgykqPlxlLXTEYmJ48h1ZmWYHOcdoIHVcU+QPNrozaxD7QlbwlTpK+z9qa2U2XIqvn85DtHDsiHknBKJdErnH2ZzMUBNROKR1IQTyuggImD6+gBYerXh9e0QaPgSs4tYTRr+m9LybC28DHHAtuD13trHvIObyN2lBTP5nrlI1cFSeFBWzSDlrFWsVxUWtnQCOiN1/Q5N6GrnaUUdx+rRSrJ1DcEfScgco82rLZ3lPtteiOI5+5xpKEEFIOVsaSgLLNn7XWLqVOdZ5I5gWypUArWV87E8oDHYNeQkuELH9ClGTm5ypugx4lFWqUzabg0O1Ou+zvqBGhF572x6UxgLfpXtgOdgU9A5TCfTQAuy0nqCbXQRhzsoy/EkGhgZkIbsAkYCJFyRt0YoXrTfrTVGQGW8datfNmWAiJ9Tk2seioyYFtHiWBmR8av7gneUyAhqdEh1Gx2yko1UTOky446ck+SZsir7Ds7uEChQogSogtcaLWZYIauou1JjUqPc9XruWyBIRDGJV+hUXU0b3A8bZGQj5c8+gNDSpLjy1ILPuwhspEYFY0+kBLH
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB7704.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(56012099006)(11063799006)(4143699003)(5023799004)(6133799003)(261009223027099003)(3023799007)(38070700021)(18002099003)(22082099003)(261021135927099003)(261021130227099003)(261026130827099003)(261026140227099003)(261026121527099003)(261022115727099003)(261022113327099003)(261022105027099003)(261028144727099003)(261022075727099003)(261021121427099003)(261021123027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?7WrByrvQ9tYjc2iE3QCPO9swQJLE9fcXuUe0JzmH4XuV1+dcszPHCAqPsD1p?=
 =?us-ascii?Q?CAXGTSFcRRRJIM3UESqK2TpkkfidPTPwAdjlX9ljhMZFTiewg5faEYNIHr4h?=
 =?us-ascii?Q?GOuPK31qH4DTUofrLf2Hu0gmw4QnEzB07dab98JT6dMKAsKFPqkdwAsJ9PFs?=
 =?us-ascii?Q?J/vCFoqVmmn5z9j5vAUGi53xqEWI7srQAHdUECpdoOTDLJuRcJGU0MsOlrsA?=
 =?us-ascii?Q?+eD8iKwaaNmfXjzAPbj3f7smVH+LadXIAOoY3F/YCmW/vCsePXA7irpiYXnk?=
 =?us-ascii?Q?ppIX0TbIDRI8B+DFCORI3TZheRQFGOe0GQxcc11tlRJm1D0lFqu/VLCkTB1R?=
 =?us-ascii?Q?nYPK5ip/j/71iYGsK/Q1fVnDGgXgzlPm9mUbVRphErfWzn5s94+Zb61NweuZ?=
 =?us-ascii?Q?HIcV8XnjF0It5lO5BlghYACgSevEydxemNoFrn4LUnYd1o+z5pfI+08uJwwd?=
 =?us-ascii?Q?v0TYRxlmYIk/jmqshWTpyZ8tpuNKYDLTz0CxyTLNCbhQP2VWWBezQU9Wdkoy?=
 =?us-ascii?Q?SiJOuqckI8dk4skbV37vIRET5US1g5WAWedWvfOjCBOWE5JhNmaeQl17mp2A?=
 =?us-ascii?Q?OLCUGDs6Sv7Gd4W3uK4iWYRm5HqZoZrVOc1g9DgK0xYW9ykF2nTQjZHhk0Ml?=
 =?us-ascii?Q?Gvdm+ncmrKoSVB3FD4dctzERt2etepnEhdeFLL4QWWqfdsoJ2Eokt1gWVx7W?=
 =?us-ascii?Q?M5axhdUcUbgeBAzukxUiC3eKLCAyJKiapiMrhhUXwZ206JKjaFVhSfwwk/KW?=
 =?us-ascii?Q?+iaTGBPR3BhFlYa/qlHDtP5KtNh8xNCuKtAWzWBeTl2CJABPeOKZU2fTvSjB?=
 =?us-ascii?Q?3CdLNyVeWAjAcXU/gXmC2+qElqqIp0r04aLGbdCJqr8AvspYBjnOe3ps61nW?=
 =?us-ascii?Q?zulA3RCtnBmhccyqkv4WJptRsOUOQ/qQgtkv6Ipzjf8LamWb0Z8kfARiQ/r0?=
 =?us-ascii?Q?sWsE6rsINA/55He37x1U04IpJDWJANZUhkQi0OVQXP2/pluLYTMPke+pdVR6?=
 =?us-ascii?Q?0AvwXaBlpNHI8z2NzOzxqfFECN6kJx13gXRv6KQ9NiO5TVVqaJr/8RjAiIfU?=
 =?us-ascii?Q?KwNqic1ftmos+wvSOg/kFIubkGJ/RpOCWsnkqrZAyR7eAJeAL29huS4aAykh?=
 =?us-ascii?Q?PHqAxj97yw6+UrkFO7qVT2SMOddXso/E0+kVnsYipPUglhqz2dvKKYPxN46J?=
 =?us-ascii?Q?4Yfx12vebr84PoULPefHNEXpp9M+tC/bT2HY+WisC54Y/jB/zTav0l3ItrNJ?=
 =?us-ascii?Q?SAsCwY6KTT4n499yn37ulcBUyW7fpDFDzVU/phH0oh/8wcmZ89ICq6fqrAXp?=
 =?us-ascii?Q?E4roMdXZaIbI6TLAoxCo/GKae3sItJUEsMSaI5o+O58VewPYtq3c4Sq6oO3f?=
 =?us-ascii?Q?O15xy7VBdc9EcM/0EjHqgvyh/nkLuuwr8p+qjoiniWfSh4QaUcIEDi6xD+nC?=
 =?us-ascii?Q?q8rSQTAkStfrtXxLzL0xHF7/fD7AoAE1zlv/MrLvMXyRe1Is0poB5kxO0+yK?=
 =?us-ascii?Q?gGMaH+wWvGrW33EMwMFCIAy+7zERPkVNlPIs8qZQFPbtCGTVY6gUyAnNqXck?=
 =?us-ascii?Q?fKM6UWBsOelKmuQEKGk7CvOg3jTcdUM2FSLsDrOVmx4opnPkMGQ/aBDMqEGH?=
 =?us-ascii?Q?yeYoatmP73WruNMvsWUMhxisRFXrVf5t1979sNuv8Ei4ms2UHfCCnTFpja/L?=
 =?us-ascii?Q?1kS7SsVVnw1NNvVwoXQDF1JIy20Izca5kuPuIvfIdBDP6IsE?=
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
X-Exchange-RoutingPolicyChecked: NK8CqNkfhL4gfVQ7i0xg9viE7rec/OQjrVoIus0y8lhetQoNm8ujLDGpmGvgowVKNZMBtMvrntonQ/WITwX686foxXem3+4J5rmsGpY9Z5V0p3MzYAsymJMfiE8m8ovGLAectLcNy/preLIAzcUzYdnR75EsacXa94DNxXY8pSR6pRW7DLoRZ3vlIXEDU2I9vD/6U1lds4VbgdhvY+eBc8LndRxUU9qA29a0e6mQXjGawwfWodjyWoy5JnI1pKwYmV2CtX9KDnyEdB05jXtQ1ckapNRXFSQS4ZRiMFoEMBChrmUol90+6kEYlntabyltlOlV6UjvA1S1Kb3GiCp6QA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB7704.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7fd62e59-ed57-4511-e0e7-08df5f238f47
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 05:30:44.2148
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: S9g3qu7i9Uh2NVVJcraD5ySDk5+LhT7Ha0RpBjwF6PQLC8wQWDA83PDKu0bqnxdDiQJZcBlTJoxp19WuupV44Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR11MB7008
X-OriginatorOrg: intel.com



> -----Original Message-----
> From: Emfox Zhou <emfox@debian.org>
> Sent: Saturday, December 19, 2026 7:28 PM
> To: Xu, Even <even.xu@intel.com>; Sun, Xinpeng <xinpeng.sun@intel.com>; J=
iri
> Kosina <jikos@kernel.org>; Benjamin Tissoires <bentiss@kernel.org>
> Cc: linux-input@vger.kernel.org; linux-kernel@vger.kernel.org; linux-
> doc@vger.kernel.org
> Subject: [PATCH v13 6/6] HID: intel-thc-hid: intel-ipts: Document the IPT=
S mode
>=20
> Document the IPTS mode: configuration block, frame layout, data window,
> enabling order and driver structure.
>=20
> Signed-off-by: Emfox Zhou <emfox@debian.org>
> ---
>  Documentation/hid/intel-thc-hid.rst | 172 ++++++++++++++++++++++++++--
>  1 file changed, 165 insertions(+), 7 deletions(-)
>=20
> diff --git a/Documentation/hid/intel-thc-hid.rst b/Documentation/hid/inte=
l-thc-
> hid.rst
> index 8b378c57b5..5805bab135 100644
> --- a/Documentation/hid/intel-thc-hid.rst
> +++ b/Documentation/hid/intel-thc-hid.rst
> @@ -29,7 +29,7 @@ signals directly.
>  -------------------------------
>=20
>  Below diagram illustrates the high-level architecture of THC software/ha=
rdware
> stack, which is fully -capable of supporting HIDSPI/HIDI2C protocol in Li=
nux OS.
> +capable of supporting the HIDSPI, HIDI2C and IPTS protocols in Linux OS.
>=20
>  ::
>=20
> @@ -44,7 +44,7 @@ capable of supporting HIDSPI/HIDI2C protocol in Linux O=
S.
>   |      |             HID Core              |   |
>   |      +-----------------------------------+   |
>   |      +-----------------------------------+   |
> - |      |    THC QuickSPI/QuickI2C Driver   |   |
> + |      | THC QuickSPI/QuickI2C/IPTS Driver |   |
>   |      +-----------------------------------+   |
>   |      +-----------------------------------+   |
>   |      |      THC Hardware Driver          |   |
> @@ -72,11 +72,15 @@ reports over the SPI/I2C bus to the THC Controller on=
 the
> host.
>  THC Host Controller, which is a PCI device HBA (host bus adapter), integ=
rated into
> the PCH, that  serves as a bridge between the Touch ICs and the host.
>=20
> -THC Hardware Driver, provides THC hardware operation APIs for above
> QuickSPI/QuickI2C driver, it -accesses THC MMIO registers to configure an=
d
> control THC hardware.
> +THC Hardware Driver, provides THC hardware operation APIs for the above
> +QuickSPI/QuickI2C/IPTS drivers, it accesses THC MMIO registers to
> +configure and control THC hardware.
>=20
> -THC QuickSPI/QuickI2C driver, also as known as HIDSPI/HIDI2C driver, is
> registered as a HID -low-level driver that manages the THC Controller and
> implements HIDSPI/HIDI2C protocol.
> +THC QuickSPI/QuickI2C driver, also known as the HIDSPI/HIDI2C driver,
> +is registered as a HID low-level driver that manages the THC Controller
> +and implements the HIDSPI/HIDI2C protocol.  The THC IPTS driver is
> +another HID low-level driver for ports in IPTS mode; it uses the same
> +THC hardware driver but the private IPTS framing described in section 7.
>=20
>=20
>  1.2 THC hardware diagram
> @@ -590,7 +594,161 @@ To debug THC, event tracing mechanism is used. To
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
> +``intel-ipts`` module handles ports in that mode.  This mode is used by
> +certain touch devices on Tiger Lake, Lakefield, Alder Lake and Raptor
> +Lake platforms.
> +
> +This section describes how the driver uses those ports. It is not a
> +specification: everything below comes from observing the controller and
> +is limited to what this driver relies on.
> +
> +7.1 Configuration Block
> +-----------------------
> +
> +The touch controller exposes a 64 byte block at address 0 in its
> +address space. The driver reads it over the PIO path after releasing
> +the controller from reset, and retries until the tag ``$TIC``
> +(``0x43495424``) appears, because the block is only partially filled
> +while the controller is still starting.
> +
> +Among the setup steps before that read, the driver stops and releases
> +stale DMA tables, so engines the firmware left armed do not keep
> +writing through the PRD base it had mapped, and switches the interrupt
> +trigger to edge; without the latter the first configuration read is unre=
liable.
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
> +Bulk transfers use the touch controller's data window at address
> +``0x1000``, not address 0.  The driver points the DMA engines there
> +explicitly.  On tested controllers, leaving the engines pointed at
> +address 0 makes them write into the configuration block and the touch
> +controller drops the frames without reporting an error.
> +
> +The input header address is set to zero.  This value is written to the
> +THC's ``DEV_INT_CAUSE_ADDR`` register and identifies address 0 in the
> +touch controller's address space, at the start of the configuration
> +block, where the touch controller writes the interrupt cause word.  It
> +is not the bulk data window at ``0x1000``.
> +
> +7.4 Enabling and Flow Control
> +-----------------------------
> +
> +The driver releases the port from quiesce after it has read the
> +configuration block and applied the timing, and before it enables the
> +touch engine.  On tested controllers, quiescing holds back the device
> +interrupt and the data path but not configuration access, which is why
> +the block is read while the port is still quiesced.  The driver then
> +enables the touch engine, configures and arms the DMA engines, and enabl=
es
> the port interrupt.
> +
> +The interrupt configuration programs THC's device-interrupt type field
> +to the invalid value, and starting RXDMA2 then replaces that field with
> +the type it expects.  The driver follows this order on tested controller=
s.
> +
> +The touch controller starts streaming after user space sends a set
> +feature request for feature report ID 5 (frame code 3).  ``iptsd``
> +sends this request; a generic hidraw user that only opens the node does =
not
> necessarily do so.
> +
> +7.5 What Is Left to User Space
> +------------------------------
> +
> +On tested devices the reports carry heatmap data, and turning that into
> +contacts is a substantial image-processing job that already exists in
> +user space.  The driver therefore stops at the HID layer: the report
> +descriptor comes from the touch controller and is not written by the
> +driver, the report stream is available through hidraw, and ``iptsd``
> +decodes it into input events.
> +
> +System sleep stops and restarts only the port.  The HID device and its
> +hidraw node stay, so a daemon keeps its file descriptor across suspend.
> +On tested controllers the streaming mode is not retained across resume,
> +so ``iptsd`` has to send the set feature request for feature report ID
> +5 again after resume.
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
> +program the bulk data window, stop and release stale DMA tables, start
> +with the slow SPI timing, switch the interrupt trigger to edge, pulse
> +the controller reset, read the configuration block, apply the timing it
> +reports, release the port from quiesce, enable the touch engine,
> +configure THC's device-interrupt type, configure and arm the DMA engines=
, and
> enable the interrupt.
> +
> +The frame buffers are sized from the configuration block and allocated
> +once, so a start after a resume reuses them instead of allocating
> +again; a start that reports larger sizes, which is not expected,
> +replaces them.  The HID device is registered once, from probe and after
> +the port is up, because the descriptor handshake runs over the DMA engin=
es.
> +
> +A transfer error is recovered from a work item and not from the
> +threaded
> +handler: resetting the receive engine takes the bus lock, which the
> +write path holds while it waits for the completion the handler
> +delivers.  The work item masks the port before it touches the engine.
> +
> +The report descriptor and each feature report are asked for over the
> +transport and arrive as frames of their own.  Only one feature request
> +is outstanding at a time; a feature request that times out shuts the
> +feature channel until the port is restarted, because nothing on the
> +wire tells a late answer from the next one's.
> +

Viewed-by: Even Xu <even.xu@intel.com>

> +8. Reference
>  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>  - HIDSPI: https://download.microsoft.com/download/c/a/0/ca07aef3-3e10-
> 4022-b1e9-c98cea99465d/HidSpiProtocolSpec.pdf
>  - HIDI2C: https://download.microsoft.com/download/7/d/d/7dd44bb7-2a7a-
> 4505-ac1c-7227d3d96d5b/hid-over-i2c-protocol-spec-v1-0.docx
