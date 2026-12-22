Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797906763;
	b=xeUYSqamOCa8Po5kpO0JP97XXlifynkbVi987UpDe7ukyVaNAJ4DP3ZIZ/T0q4w+DPzx
	 zIX+PFivDFd26tuHVocpv4r9EtvsSGpdttamzZPlBaoQMZASaLlUYGLx0xAi3WC3RCnPs
	 0TVwg6tSYDcadZYtnQo5cvFgLaHV3qqLxX90H2kIYOIVCEVf8bKUR1IfqCkqSfAxCTqXC
	 GVb37x6H3FLNQwh4ZXVJGaWm66aZSw5TWJRHC7/xuUaE+K2YUQ/j9XUBcc1kFp4eVcOWn
	 f9J3M0CnBM5jB4biZ06aLRAupuz9oAAzB/AK87KmvREvfBtqma8oW1Qj9hTXSfLO43Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906763;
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
	bh=MYalH7wnQvdo76AYaOLb2m3DsWRgvDepeo+6ZsAzRVA=;
	b=WOU3KctRw2/wbov4fL0HXTs9LMTkzK1Q6MpbNDD1Vxz3llHOU4mqtrpfTmRxRjaedF5P
	 B1lAysf7YGqiJQo3PhUXwDrwI5OyLsO5JzXikRD6veA+p7CcnWC42fcL9jWr/8Gk33vkK
	 2qvWAJSNqJtOjatW25j1jbolNSDO0m8N0FM2OaOqk9dw+oC4lxjoN/jX3YXb2HJJ08y5Z
	 l34dISt2Uke/UwIwiEpYdsgXRirjSax2kdHGCZbHnLlWjH+yvYwSmKEfVFrHLR72NDstG
	 wlXu2LRuAAJLHos3sdbo85y0NwpVFqpHP1sDWByCnHXDjJ1xY+BHBQRJ2i5Tb6WpKoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jgc1JVIq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0445606A31A;
	Tue, 22 Dec 2026 02:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0445606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jgc1JVIq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797906762; x=1829442762;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=MYalH7wnQvdo76AYaOLb2m3DsWRgvDepeo+6ZsAzRVA=;
  b=jgc1JVIqSXlymcRXAxYoTZJzOrxFpvWNIyEA0y3S4ZvVvl09MVFXYwSc
   g76XvyB1DEGS0lHbe+ucnla067SmDrH4KAmiEYIF91Is1nO+aZRoAST33
   mHSGCIeyYhHNK5hnnV93s4RsoS0dE4OBNiEpC+lrCRaqgqwdp/69jNy7N
   eNUkfT1RL0mDJFLt5m8Z0eicJXGX1qP1CZ33jozcx8S1g59mB+7R8J8PB
   YKlAZU+hfsDhlXm+gaYzfrAYlebokduxyMvu9m0MAdZjxEcr65EwZquZ8
   PwOkJ9dPx6gaeza3SxaN7lI/CQzSyNmiv1GdMJOQ/yjLHS9Pob2Ra69Id
   A==;
X-CSE-ConnectionGUID: Ke6LbuI7RqOBRwaG33p0nw==
X-CSE-MsgGUID: WmcWDiPjSzeG8rhUFXYalA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6907683"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6907683"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 18:32:41 -0800
X-CSE-ConnectionGUID: h3qRZJTzS3uaKciLAvr6WQ==
X-CSE-MsgGUID: 7vW+HyLFS/uLzamaEbKimg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20870236"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 18:32:42 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 18:32:40 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 18:32:40 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.29)
 by edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 18:32:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LnUFm4tVys63WROWJAzeOk7VFfyu855CRzAelmLhNkNoPcWt4bbU6P1uDbOsUOuVUyDNzv+1+6fm1b6AnSnqjbxwNrgKP95A78qF8oYAquCooIPPYfd6yeFrHnKLvw1QYNC/ddPsIMUFu+9IXpzoFrj/WVdhEUegNo/NIcRMtZT/7zwBLbs15iMVIcmO0tXVUzfyvAcNgYvQsNcG+Z+VjTfYRfCNzN5z4w8jkUtkIJ/HGAFHWBIHKXmrRy/xhxa/ZxUQI6fkNJU36IzBtnWXVujDlNzy+Ed3FfktMG/ddtkYrwGnOwaK5Ai6GE4a957tulvfx2gjl+WeStrLi30cQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MYalH7wnQvdo76AYaOLb2m3DsWRgvDepeo+6ZsAzRVA=;
 b=pJ3HLllIvdokxXK4we1U+5fNGjOfrV5ZRkFsdvOnvL4LQfpA9oD6WDIXs2Z+arguKqO1P8Emf4AmpYvi6iw7VQiVVj3pB90HravbFQ1ivynmo1lUx1M3EgxNfF61WfOeW7A1VGIixpmCa6n0N4Q8R1G41X/j8tiCGCivM1uK4+ZHbggJvSf9M4CJX4oDPw/nHrOoVE92BE5dyiArkHRJXn9lZhqdYqTugyMFDX/M6kStJjw/gwqtiPd+AO+jg7P3PolmbBaZMMx8tLjhcx5li0j2BMaZ75QXcz6MBUnM6ULcPKo2SgEU2x7SZdS4fItmOdyG0J5KSaGJo416kxiepw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com (2603:10b6:a03:4e7::5)
 by CY8PR11MB7081.namprd11.prod.outlook.com (2603:10b6:930:53::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 22 Dec
 2026 02:32:31 +0000
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5]) by SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 02:32:31 +0000
From: "Xu, Even" <even.xu@intel.com>
To: Emfox Zhou <emfox@debian.org>, "Sun, Xinpeng" <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
CC: "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>
Subject: RE: [PATCH v13 3/6] HID: intel-thc-hid: intel-ipts: Receive reports
Thread-Topic: [PATCH v13 3/6] HID: intel-thc-hid: intel-ipts: Receive reports
Thread-Index: AQHdj6wTx8ShHSuMn0y8e0Qp++0LqLdnBAeggAE/HgCAABHzwA==
Date: Tue, 22 Dec 2026 02:32:31 +0000
Message-ID: <SJ0PR11MB7704A6338CF4DD6522FEF981F458A@SJ0PR11MB7704.namprd11.prod.outlook.com>
References: <20261219112741.11-4-emfox@debian.org>
 <SJ0PR11MB77044B64DD189392A0BD9CBCF4592@SJ0PR11MB7704.namprd11.prod.outlook.com>
 <1797901834.4.emfox@debian.org>
In-Reply-To: <1797901834.4.emfox@debian.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB7704:EE_|CY8PR11MB7081:EE_
x-ms-office365-filtering-correlation-id: 97567f66-7cd7-439b-08b4-08df5fd3d42c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|56012099006|4143699003|11063799006|6133799003|18002099003|22082099003|261028144727099003|261026121527099003|261009223027099003|261021121427099003|261022075727099003|261026140227099003|261022105027099003|261102123227099003|10067099003|38070700021;
x-microsoft-antispam-message-info: ntHrTVIZ/XOkMJ7HpmLdBudnnaePwNALF4KWuVyI0rQiCT9LZEO5mfvJSYmqLeDo5hNUezbHuAHHUln8DmKXoFiykI3uLj5/caYymLBg6+3Lx5P1EBhuRIRn6afokskKb8O+2glYp3Y3e5ufzHMoNpZCM1k2r/ZbzH/HkFzZ1D28GWW2yg3y3ff6OIXcyx7sfUGQb0l0zU6EE5W6ApQQig72vwxcH/YfHfHLbDWmT18Pt81tFeIvmkYQOTO1juYDso/4DdZMinh6WmmlOjO0wt8iiAHXj6ni+QMVbTwOi2MMDCWA/X3Q2X4BrGMJ32GtXwwMBLuupKqrm3Tolx43YQyOxMh1y6doqjjaxGkJsbIGqWnQESa1UKnbZti5aTEKmP40Cl8R6NUKji4b6z3XonG0gOWfHn8yDFh8A5CxTvhDr4JYxmxYa9UV7E8JY61B8yrG9UAaPuFeV8C1Wpczqr6ef8rGkdiJ8DnLtS4vq0nOI84B2q2+6YYPzNnX0ZZQu3qFmAh82K0qGdyTbAqUMUNq3OAhQepz+AU3biSZ1xYyQNNF0y2wwVcJBCniimMVlSC//0CEop/83N9+oA3CV5WraE+NxZf6LgI4WUfMa5sedOXrDqT3LhGlaF2anlsAp8p4fU9vRcGva+hgfAUF7VHZU5XC9Wwh5qvONJPuKOlG9T7sz2r7Hx/knb4WBq9lMokyf/CuUR+tiPXkUejNzFyDyGyCyi3wMExEohUzLys=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB7704.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(56012099006)(4143699003)(11063799006)(6133799003)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261009223027099003)(261021121427099003)(261022075727099003)(261026140227099003)(261022105027099003)(261102123227099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?cU5CaEhmQmtnTnFIckt6ZFdSOEFrV1F4T2hvODMwdXNPQXVVVmsrMFJ5dkgx?=
 =?utf-8?B?a2IvdW1BRmFhOTVrejZkNHo0RUFtTTAyME9RZjlnODFPMUlwd0pVUXFTdGlI?=
 =?utf-8?B?bEFiUGpXNWFNZlAzYUJvT0dueTIvM2hJeTR6YU4zWVZtaEVJb0h3Yml1Yk9q?=
 =?utf-8?B?UW1oK0NRUFZCSzJMUy9taGcycHVYZWhNSTVZS0R5SWh5MHoyVXhxa21zaFdt?=
 =?utf-8?B?Sk8veWxTaVVRYjdkWGZXanZpaFF4L3lrbkp6MmR0eDlvcWl0MmlxY3J1eFlr?=
 =?utf-8?B?cjNKREZ1czJ6OHBtdk9QMjc0QzdvR2FZRzZPQ0R5ZzV5L0ZISkdyRGFaa2Y2?=
 =?utf-8?B?aTVubXYyWHpJT2piQ2FuUDJxYlFGNnBKQVM0QWdnOEtNTktJc0xMUmxxVFJl?=
 =?utf-8?B?dzB1WnF2N2NQTnhkK05HbFJuanJBbHl5T0JiZ1hNMmx4ZFhPb1cyRGFIYlVn?=
 =?utf-8?B?NVZvS3pMY3czY0cra1RxTy93QnJKZ1F1c1Zxd1VQOUYzWWxRWFpOak0yWk81?=
 =?utf-8?B?eURBc1haZDNMTHJ6WnBXTTV6bFVudDFIUWVkYkYwM0hMNWFZN0FURisveDB2?=
 =?utf-8?B?SEFOV0hDTjFhQW9zUHlKUjZ1Y3BYVk9XdkQzUC9hT2lsak40dndtSERjZVdR?=
 =?utf-8?B?dG51SFMxMENOL2ltS0RvUk9KQTkycmJ6UjViVENKbXd0UmtldExmejMrazY4?=
 =?utf-8?B?U1FoOUcvLzFDNC9RZkxnQVhsMlV3Z2o1aDgyOWhhMWF0emR3b0JGUG14ckxS?=
 =?utf-8?B?MWQ2UWdZblBxVUdsZXF1VElpaSs4T2d0dXZKOTM0OGkycEVndk1tREJSNkV2?=
 =?utf-8?B?WVgyK2NBKzhKN2RvNUhwWGNESHFZZnZnYlFIQncwK1QwclJhWEladTFuek1W?=
 =?utf-8?B?S0pYYzczZml1YUJTUk1CQXpMR3o1SmFJK0hid3pjT1JQOGlEWmJiR1MzY1l6?=
 =?utf-8?B?RlNJTXJzOVpEY292bVpxeFZPaHZKeTJJbWJONXBkQmhyZEZuaTlaTXMzb3Zn?=
 =?utf-8?B?N2orVXlOSWpXTklrbkxENVdhdGIvTis2OHFyZnBGdUd6VkRXSDdQdHBhamhh?=
 =?utf-8?B?a3ZqQS9IVTRsN1pGaFcxdmY5ZUZweEtMM3NCZk9BczhOanpQeHk4N1hTM2pk?=
 =?utf-8?B?d1hvd1huaGUrcGhaK21iUEZRRS85b2VHMmZwb3pGb0pUbGVKdm9TaTBpY0VS?=
 =?utf-8?B?Y0I1dmNIemtLcklCeXN4TXRTQjVmMWdBVWFlSTdhSTVZQkNVeHEvOC9MSkVF?=
 =?utf-8?B?NHFucWd6YjdjOG95Z202TEdqT3JudkJ4RC9iSG1QNWp0TlJ1OW82MnZTUE8z?=
 =?utf-8?B?S3BhN1lrb2s1WnpNM2JBNEtENlNZZVpIRVhjMVBncmZPZlpSMXNtaFVjVjFS?=
 =?utf-8?B?c3NDS3lRRWZVRDYrSlM3ZVdPZ3E4L0ZyOERWMSt0ZEhYdXhiVjZpUWRZSVFh?=
 =?utf-8?B?WDFoak1yOTZHQTNxMXBUQzNpYm8rblM1OTlWdk92eEhnemtTejNUWEVzMDE0?=
 =?utf-8?B?T1FlL2kxc2dFUXZ0bEJWYitiZ3FxZGdkTzFpQ0xQSURSc21JV0VMdlBPazBK?=
 =?utf-8?B?aS9oVTVpZEMxNmtaaGZLVlNIb2ZkN2VzZDc5eEpGQ09TVEZRcnR0alFzZE9N?=
 =?utf-8?B?L1JoOWhKeFZLQzluMHpab2hFaUhINEtZdGpSR2VheUZ2RFlXT1lIWHdPZGFN?=
 =?utf-8?B?ZVFmdTJ2UHk1TFF1RW1FcVc2VkhxK2tlcVFFRGp3ODNicjNtYmpkMlBWVG5R?=
 =?utf-8?B?eTJwZVNZZ3FNZ0JjZnRlTmJLRGJCaE1XMjNxNTc0YWlrV0J3blNQWE5GUGZQ?=
 =?utf-8?B?aW40NVJieXVxUkZMZEV2SDN1UTJYajR0MXQwSTFLR2lqNjlVV1o0cGZXOWhE?=
 =?utf-8?B?WXhLSXpmb1hWWDVZa2E0aTNueVBqak81WEQrM0dCNmV2OHdtWTNsc1RPOGQx?=
 =?utf-8?B?V1lrUnNFZTA4WFpDbytiQXdEYm14VjE2N0xDQWk5TGVXNHUyaDl5SEJxOWY4?=
 =?utf-8?B?Q3dZVnFGREJwNWxTQzF1b2FFQXBMSmoxcGgzektmVWhPUk5aeUNDdzkzalFk?=
 =?utf-8?B?Nnl3SDIxRGlhcC9aY1dTb2w1TTIweWRUQm9kMmNrQU9nbUJydzJ3N3UzUGJI?=
 =?utf-8?B?cVJtVU1ucUQ4K3JvTjQ4N3Eyb2NPWTMvdndoRHBlSkcrYk5UTXBaRDFwS1Y0?=
 =?utf-8?B?RDRSZnRQcnZyUFNQaVdTM1BUM2ZzWmNZT3EvNDhTWDBFUmRGZTlzWU91QjVE?=
 =?utf-8?B?OS9PVklwM2R6bkM1QUVEbkxYNENMNFVhQWpnbjFpZkNTMkoyU2k0NnRyMUF0?=
 =?utf-8?Q?ZH1XnA7gIFo3ZpdGbT?=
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
X-Exchange-RoutingPolicyChecked: j2CMRIwaQoCUEac/wQHXGZVRapBHDqBP27Wr4PQ/t2n/aBBxgip+rTNz/BvXUEXibOaQlr836qbvWFgaHPDVCeoauO6NmE8aPIXA6QCjpO3k2cyv2PKwK0d8TajoWhyc4VPFNomv5JwgtHN4SRCEkTAP0+AfI8Nx/7sTqVQIS1vxzAR8paDc4VxOyPxL8YOqmGEptwSkcY/7iJKRQ1ZVDZIHLiVlWG25/RDJgKS2WuFkVkblzejyh648RE4/rvAtM5zPrDNiZjQgv45ibMXNRemyHz7o7jAievaIiyI86h/taHHh0k8rHzAoiTtGBintq5BJzJqcy/izSOZDzb2KpQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB7704.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 97567f66-7cd7-439b-08b4-08df5fd3d42c
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 02:32:31.2143
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: XwpComWN/C9i8MFktCB/5TGtyIlBbl+9NSEo8+ziW0dh80h4ZbnelmVMFqcSczJGkqoPzq7Hqas77rAjHPxpPQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB7081
X-OriginatorOrg: intel.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogRW1mb3ggWmhvdSA8ZW1m
b3hAZGViaWFuLm9yZz4NCj4gU2VudDogVHVlc2RheSwgRGVjZW1iZXIgMjIsIDIwMjYgOToxMSBB
TQ0KPiBUbzogWHUsIEV2ZW4gPGV2ZW4ueHVAaW50ZWwuY29tPjsgU3VuLCBYaW5wZW5nIDx4aW5w
ZW5nLnN1bkBpbnRlbC5jb20+OyBKaXJpDQo+IEtvc2luYSA8amlrb3NAa2VybmVsLm9yZz47IEJl
bmphbWluIFRpc3NvaXJlcyA8YmVudGlzc0BrZXJuZWwub3JnPg0KPiBDYzogbGludXgtaW5wdXRA
dmdlci5rZXJuZWwub3JnOyBsaW51eC1rZXJuZWxAdmdlci5rZXJuZWwub3JnOyBsaW51eC0NCj4g
ZG9jQHZnZXIua2VybmVsLm9yZw0KPiBTdWJqZWN0OiBSZTogW1BBVENIIHYxMyAzLzZdIEhJRDog
aW50ZWwtdGhjLWhpZDogaW50ZWwtaXB0czogUmVjZWl2ZSByZXBvcnRzDQo+IA0KPiBIaSBFdmVu
LA0KPiANCj4gPiBJIHRoaW5rIHRoZXNlIFJlY292ZXIgc3RhdGVzIGFyZSBtdXR1YWxseSBleGNs
dXNpdmUsIHNvIHRoZXJlJ3Mgbm8NCj4gPiBuZWVkIHRvIHJlcHJlc2VudCB0aGUgcmVjb3ZlciBz
dGF0ZSB3aXRoIGJpdCBmbGFncy4NCj4gPiBGb3IgZXhhbXBsZSwgeW91IGNhbiBpbml0IGxpa2Ug
dGhpczoNCj4gPiBXUklURV9PTkNFKGlkZXYtPnJlY292ZXJfc3RhdGUsIFRIQ19JUFRTX1JFQ09W
RVJfTk9ORSk7DQo+ID4NCj4gPiBUaGVuIGZvciB0aGlzIGJsb2NrOg0KPiA+IElmIChSRUFEX09O
Q0UoaWRldi0+cmVjb3Zlcl9zdGF0ZSkpIHsNCj4gPiAgICAgICAgIElmIChSRUFEX09OQ0UoaWRl
di0+cmVjb3Zlcl9zdGF0ZSkgPT0gVEhDX0lQVFNfUkVDT1ZFUl9TVE9QUElORykNCj4gPiAgICAg
ICAgICAgICAgICAgcmV0dXJuIC1FU0hVVERPV047DQo+ID4gICAgICAgICBlbHNlDQo+ID4gICAg
ICAgICAgICAgICAgIHJldHVybiAtRUFHQUlOOw0KPiA+IH0NCj4gPg0KPiA+IC4uLg0KPiA+DQo+
ID4gSnVzdCBpbml0IGFzOg0KPiA+IFdSSVRFX09OQ0UoaWRldi0+cmVjb3Zlcl9zdGF0ZSwgVEhD
X0lQVFNfUkVDT1ZFUl9OT05FKTsNCj4gPg0KPiA+IC4uLg0KPiA+DQo+ID4gSGVyZSBvbmx5IG5l
ZWQgY2hlY2s6DQo+ID4NCj4gPiBSRUFEX09OQ0UoaWRldi0+cmVjb3Zlcl9zdGF0ZSkgIT0gVEhD
X0lQVFNfUkVDT1ZFUl9OT05FOw0KPiA+DQo+ID4gSXQgd2lsbCBiZSBtb3JlIHNhbXBsZXIgYW5k
IGNsZWFyLg0KPiA+DQo+ID4gSnVzdCBteSBzdWdnZXN0aW9uLCB5b3UgY2FuIHRoaW5rIGFib3V0
IGl0LCBpZiBJIGFtIHdyb25nLCBwbGVhc2UgZmVlbA0KPiA+IGZyZWUgdG8gcG9pbnQgaXQgb3V0
Lg0KPiA+DQo+ID4gQmVzdCBSZWdhcmRzLA0KPiA+IEV2ZW4gWHUNCj4gDQo+IEkga2VwdCB0aGUg
Yml0bWFzayBiZWNhdXNlIHRoZXkgb3ZlcmxhcDogYFBFTkRJTkdgIHJlbWFpbnMgc2V0IHdoaWxl
IHRoZSB3b3JrDQo+IGl0ZW0gcnVucyB3aXRoIGBSVU5OSU5HYCwgYW5kIGBzdG9wKClgIGNhbiBz
ZXQgYFNUT1BQSU5HYCB3aGlsZSByZWNvdmVyeSBpcw0KPiBxdWV1ZWQgb3IgcnVubmluZy4gVGhl
IHdvcmsgaXRlbSBuZWVkcyBgU1RPUFBJTkdgIHByZXNlcnZlZCBzbyBpdCBkb2VzIG5vdA0KPiB1
bm1hc2sgdGhlIGludGVycnVwdCBkdXJpbmcgdGVhcmRvd247IGFuIGVudW0gd291bGQgb3Zlcndy
aXRlIG9uZSBzdGF0ZSB3aXRoDQo+IGFub3RoZXIuDQo+IA0KSGksIEVtRm94LA0KDQpUaGVuIHRo
ZXNlIHN0YXRlIG5hbWVzIGNvbmZ1c2VkIG1lLg0KDQpQRU5ESU5HIG1lYW5zIHJlY292ZXIgZmxv
dyBwZW5kaW5nLCAgUlVOTklORyBtZWFucyB3b3JrIGl0ZW0gcnVubmluZywgU1RPUFBJTkcgcG9p
bnRzIHRvIGRyaXZlciB3YW50IHN0b3BzIHRoZSByZWNvdmVyIGZsb3cuDQpUaGV5IHJlZmVyIHRv
IHRocmVlIGRpZmZlcmVudCBlbnRpdGllcywgYnV0IHNoYXJlIHRoZSBzYW1lIG5hbWUgcHJlZml4
IGFuZCBhcmUgcGxhY2VkIGluIHRoZSBzYW1lIGVudW0sIHdoaWNoIGNhbiBlYXNpbHkgY2F1c2Ug
Y29uZnVzaW9uLg0KDQpBY3R1YWxseSwgdGhpcyBpc3N1ZSBpcyBlYXN5IHRvIHJlc29sdmUuIEkg
c3VnZ2VzdCB1c2luZyBhIHNpbmdsZSBlbnRpdHkgYW5kIHJlZmluaW5nIGl0cyBzdGF0ZXMuIEZv
ciBleGFtcGxlLCB1c2UgdGhlIHJlY292ZXIgd29yayBpdGVtIGFzIHRoZSBlbnRpdHk6IFRIQ19J
UFRTX1JFQ09WRVJfTk9ORSBkdXJpbmcgaW5pdGlhbGl6YXRpb24gYW5kIHdoZW5ldmVyIG5vIHJl
Y292ZXJ5IGlzIG5lZWRlZDsgVEhDX0lQVFNfUkVDT1ZFUl9RVUVVRUQgd2hlbiB0aGUgd29yayBp
dGVtIGlzIGVucXVldWVkOyBUSENfSVBUU19SRUNPVkVSX1JVTk5JTkcgd2hlbiBleGVjdXRpb24g
YmVnaW5zOyBUSENfSVBUU19SRUNPVkVSX1NUT1BQSU5HIHdoZW4gdGhlIHdvcmsgaXRlbSBuZWVk
cyB0byBiZSBzdG9wcGVkOyBhbmQgVEhDX0lQVFNfUkVDT1ZFUl9TVE9QUEVEIG9uY2UgaXQgaGFz
IGZpbmlzaGVkIG9yIGhhcyBiZWVuIGZvcmNpYmx5IHN0b3BwZWQuDQoNCldoYXQncyB5b3VyIGlk
ZWE/DQoNCj4gQWxzbywgNC82IGluIHYxMyBhZGRyZXNzZXMgeW91ciB2MTIgY29tbWVudHM7IGlm
IGl0IGxvb2tzIGdvb2QsIGNvdWxkIHlvdSByZXBseSB0bw0KPiA0LzYgd2l0aCBhIFJldmlld2Vk
LWJ5Pw0KDQpCZWNhdXNlIDQvNiBhbHNvIGhhcyB0aGVzZSByZWNvdmVyX3N0YXRlIGFuZCBwZW5k
aW5nIG9uIGRpc2N1c3Npb24sIHNvIEkgZGlkbid0IG1hcmsgaXQgYXMgcmV2aWV3ZWQuDQoNClBs
ZWFzZSBmZWVsIGZyZWUgdG8gc2hhcmUgeW91ciB0aGlua2luZywgdGhlbiB3ZSBjYW4gaGF2ZSBh
IGRpc2N1c3Npb24uDQoNCkJlc3QgUmVnYXJkcywNCkV2ZW4gWHUNCj4gDQo+IFRoYW5rcywNCj4g
RW1mb3gNCg==
