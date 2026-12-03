Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796264636;
	b=CkDiAKrKdY7+hnHvS+NVc8L7186TI22UFhGtmugSi9zK1BsKrMSbKq49TOpoLxyWV8Bh
	 WuryXWvjLxqYLIR4004t8odyMB84UcriK5T4aPiVJsz26ViT/BBZllu3w2i3pNXo6izCZ
	 7fa/ggIRnfSTV9KaSYobuY14EaUHUGKnBdEjjn3KOn9b9zirhyDilBTPk7dPQ3cgAsXoV
	 pxcKC1Ig4SGbh5fiw+EMjmmmJaVoliY5OHEpqbBAagzxA/aRGTA5MMgCc+jgoFBOj8HAU
	 xb9523mCWr0tQkNQr/uvayVLcTXp0536Pq0KTpJQX/QCOCie04GNeaweL6w2oFqe1CA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264636;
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
	bh=2W5uxhFUl0kTs80sHvEt3JfRxJw3C7mkMmrclxZW480=;
	b=MVssYDQxcm0wf0IW7KCGTua8CoUPinPFfgWQQH9NdeOEb1Ho71THZ5M8uOt6hiI7K1+q
	 jfrBklYnuKvF7M65DeQljB12OxTOAgd64SQyGqgpwkgkGCCF0U7ZSZrC7jpzHozUHm8oI
	 s9pGsvndv7CkVmTlqB2VSI2HM3L2xDVCLkQ2/A8Doe2pSVWXuUAxHs/nQyQp2PFmLr+bP
	 vJQvY2vZT3peJLi/rgi9Pf7JNvxAF4YcmsG/4ymxCfh5Ur653qGMD1XXOvjw+cMA9RpTb
	 Gs02/LczrKMav13oJb8bnUZq86H0B0+MpsSrp6QHoFv7EFUKKY/sPu7BF/u43zBvp8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T80wfr1W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD4E606A322;
	Thu,  3 Dec 2026 02:23:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AD4E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T80wfr1W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796264635; x=1827800635;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=2W5uxhFUl0kTs80sHvEt3JfRxJw3C7mkMmrclxZW480=;
  b=T80wfr1WMnOMlclSCNj54ptm+jmpevU6kJycA55Yi24VGX8Jbo7VDNTa
   KmooZ2Z+x6DywPVnXHRl7YCzZW75CcYtvG/z5DZreVYeXac+fT+wbxq1r
   lCso17GIBP83bslqVJ4yCCU0/eHscCAL78yv2FdQACO8AfciQKlQjMaJk
   aAT1RUFg5bJSevUJwDQxM4YNyFPnLrefhRfbtLX47Z6n1YlsyQs0jH13O
   CB8mJ2beRx+ATRvkOL+LbYTCM8nTOMhaj0FP/JMJCpS8eGkgpzrVzlqaS
   ypkqDl2Cwl3xxDrGN8/xwctvbbnRkC0bYPTDxEc1K6u+3+vlnUdKGSqz3
   g==;
X-CSE-ConnectionGUID: Tgwix02yT9SH+kEm+m5R8g==
X-CSE-MsgGUID: XmuxwnscRw6R2sypHOPiog==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5123311"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5123311"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 18:23:54 -0800
X-CSE-ConnectionGUID: y8kULLVdTKu6M+gHvzqovA==
X-CSE-MsgGUID: ABt8EsdRQ+yGpKFjOmqlmA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13931426"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 18:23:54 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 18:23:53 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 18:23:53 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.52) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 18:23:53 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=htoyrrg5SV6Vp11MT68QGHi8TgFYaaoG8OsdQhqy+Uw4M/XbJz9PylhAotO/SQbAm7hQBPq6ooxQBx/nn++FSrZdC7hmCp9igpI5opgkIgR8LwsH0/Lm99lLcg6lyd2oexvI7SXmWJD1gnjoUmKWtLYG90xbzAlnnpAaiGIQ1aq8UfQsHR5AE6+otjh7wa3lRc+imuXxkhwPnNm3ELQXyLS6c9hklYzcS6+UfHry2EdNG7z/Q8lvGgRZVRzK/pu59Iyv74Papda31M7Yr6rrjnt6h0k1+dlE48eb05zSTSqVBB4PopBtjV8YJpJng/uUvgb5KJUDx+AEM/2ZPM9vsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2W5uxhFUl0kTs80sHvEt3JfRxJw3C7mkMmrclxZW480=;
 b=g+UtF2obwuRv0MJwhqIwJwKyhtlw1hICYdwJFOJko1610nWkjXoCwjyZ9x4Chflz2cZJWyqqk/RRfLpRHpqxWj6e022YW3UNuBJcl+7vEuxc6DUtP3R3ds05OCNjBagahddq6+XxwSdKo6WEGrSMS64j+J4+IUmnVeUvI2z846/ryKVY3XK275qB61kI4vzIs7rHQZX/RzSF/G3SN9ZYtwMwSnyJ4vC6UAb0jkAPdSTb7XNDrmJ2AkE4aorIuysWpf6RNKheA7SbJD562iAeiSB36q0nB3lZr6Y7Gi09Z2amYVVfgWu+hyoZkGjSyWZgDvostuiIt0F5ofCN/we4FA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com (2603:10b6:a03:4e7::5)
 by IA1PR11MB9471.namprd11.prod.outlook.com (2603:10b6:208:5b3::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 02:23:51 +0000
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5]) by SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 02:23:50 +0000
From: "Xu, Even" <even.xu@intel.com>
To: Emfox Zhou <emfox@debian.org>
CC: "Sun, Xinpeng" <xinpeng.sun@intel.com>, Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>, "linux-input@vger.kernel.org"
	<linux-input@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v10 4/6] HID: intel-thc-hid: intel-ipts: add the HID
 device
Thread-Topic: [PATCH v10 4/6] HID: intel-thc-hid: intel-ipts: add the HID
 device
Thread-Index: AQHdfodbe1y7ZGCQzUWInwHnuiKivbdJcfvQgAB3roCAAK4a8A==
Date: Thu, 3 Dec 2026 02:23:50 +0000
Message-ID: <SJ0PR11MB7704DFE1987E343FFBC0EA92F44B2@SJ0PR11MB7704.namprd11.prod.outlook.com>
References: <f8529097ea0778363ba902af07f910036f7f5b94.1795794049.git.emfox@debian.org>
 <SJ0PR11MB770417E1C700F1ABB58A57ECF44C2@SJ0PR11MB7704.namprd11.prod.outlook.com>
 <4d428958d78432a03d661900cfe99961@debian.org>
In-Reply-To: <4d428958d78432a03d661900cfe99961@debian.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB7704:EE_|IA1PR11MB9471:EE_
x-ms-office365-filtering-correlation-id: c289b155-4d18-40c6-f384-08df50e47810
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|38070700021|10067099003|56012099006|261022075727099003|261021121427099003|261028144727099003|261022105027099003|261026140227099003|261102123227099003|18002099003|22082099003|11063799006|4143699003|6133799003|3023799007;
x-microsoft-antispam-message-info: +3vkj74iss81FrlM67kertDwoQChx+Npy+IJUcajzKbv2I6ewxiL79T2UBZvEZSrtMc015NszuDKmBMYAoqhEWvfIInU7YtvlSBz/wsc//JEcB3+fxe3Y8gEbc3wak3LqhnBUowufUB5bAKBrYFHjXGHkRngQQ5IjAPbKWxXPF+EfZ8HOlq/rPIrWKp8BY4i5d49YnBdIuoZ43PwJ3IqTzS/9xk9roO8QCXtWzvVpQzgvHmAeQOqgx0BGpnBBwZM07mP/7ChFqCnQCVvYTr7pWRqI7cL0G7//awVZG/YQGPC3+kybq7WVs1ShflbZ+9iTeCI6eFvfad5oV58rLf/owbJ8DsuF3KGveZRZiH76J9n6nQ3+mBeZJHvgCmw8w6WuCFuKACCpG6Sp/zGkNHVgW6TIu2NZ9q+MkaDRnqczaqSHQQJ1g9vVNID9KSDhl35xn9HHiAulxP38wq74tZI3LfKokmLE1/hjc/1DNHBA7PvFU75E0u3JsIO+Bz1sPfzz5o5bA/T4dMxNxwL1D4h7Y4BgJ26Y5r6VvlUUfCqnx6g8qyaUAIj6k9VafP5c4PsECy1auhqaLx13KO3jTUDA3lfRcJfhKZ2noRkrurkhzwokUbjDPv5QbhjPecIBqu6fD73fdH82S+HDkbyXMjsbkRUqO2eCoU3m/16uurSQGq7Xi9WedZo5/5b0s0L488B6Jmq8dnvtLVA2ZSHe22/jojSnp8xjso7CmrRTeHz9N4=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB7704.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(38070700021)(10067099003)(56012099006)(261022075727099003)(261021121427099003)(261028144727099003)(261022105027099003)(261026140227099003)(261102123227099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?b0dmVzgzcGJ6a1UzMHNJemJHS2p2N3NrMWZ2bDQraTljd0RpeWxPaUw1Y1ph?=
 =?utf-8?B?dkpyTkpLQVppcVVIclFmcXhVcSsyckwzSHZmcEVRK3BBbDRaTjg1Tlo0RDEx?=
 =?utf-8?B?ZnFweHVQWmlQK1JZY3BTT0gzUkhadDY5UVNJRXIwUjNRSHVabHNPRWY1VjdS?=
 =?utf-8?B?ck9zQS92eFg5TUQvSjhMRWp2ejFHTnB2KzBzVWtqeEZQSXpONFp0akQ4YkE2?=
 =?utf-8?B?c01VY2JUVDlzSTVGZEROMUk2K3F6OGJPblI5SFVZamxLWmkrUTkzMm4valBn?=
 =?utf-8?B?YlBVUkQ2Y2dkY0JhM2JNMCtoZXhMZjFCa3c0U0tiQ2Y0YTRRUkFqRmgzZVJl?=
 =?utf-8?B?WFU1Si93M0cwekpuN2xSZnZCdjMzTDRnT0hVOThWUkRFb2gvY1p2NmVoU05X?=
 =?utf-8?B?QkZXOFdpcDJQd2MvMEE2ZmpxQmcydWpqRzJ5QlFUWTlZKzFHWEMrU3YzK3hI?=
 =?utf-8?B?dXJsMzdZUTdDdDNLWkVJb0N6cThsbWpwK2tia3lqZWErNmFLaXZTYkhRbVFS?=
 =?utf-8?B?NEZJcVVtL1R5V2RJYlRSc1luVkhjNjR4NWlURFQvTTdoR29FVU9oQ2ZHRHBl?=
 =?utf-8?B?SFVpR0l1VG9xS09oTm5LSUVwbVY2L0NJV1NWNlYwc2pkYURzZUltVlNGTHFl?=
 =?utf-8?B?R0ZRdDc3blkwRzRBOHVyV2VEYjh1UTNPVmNpNmF6QVp5SkVEMVpneEpTNGdJ?=
 =?utf-8?B?bklKcWgvd241RURqdVVtRGk4TC9EOWVNTStqZVAycEtvSTVqOFJPbFRNVHdY?=
 =?utf-8?B?YjJaVjFTSzNwUGpuYUVDT04rbUhRRmJRK2NQRDJxcG9BbXp1VjJBd2Q3NWpE?=
 =?utf-8?B?SjFsQVM5Q2tRUEd5S000UUdsSjF3VFNBc2ZLTkxRNnpTT0RvQkNQNGp2emdy?=
 =?utf-8?B?NmRWSWUrckkzUW5mMytsL1E2VjZtNURlcThRV1ZFUVZxZElCL0gvNTREREgw?=
 =?utf-8?B?cG8xK2dlNjhmb0lVeG9XYkpaSEtQbFVXc2hPdW9WeEpmaVlyYmxGZGt1cGtO?=
 =?utf-8?B?UG12SzB4VnJEVktKL01VdmRxOTBOeWVVZE5aVk90NFR0MzVqQnpncER5b1lm?=
 =?utf-8?B?RW5RczFUaTNDVFpBYVJpU0x1L0V3c3hpV1ZTTzlmOHpBZ2NvVEk2OFYxMFJ4?=
 =?utf-8?B?R2JjS0FHcFVRMkFLSmtRek5kNUp2TDlZZDZJZDB2bmpvNlRGdkZrT3RQWTNY?=
 =?utf-8?B?czc5U29lRUkrOU5ySHNxa21zM3h3a2oxNUdKMUM0OGJ6R25QVTI4emFLNDFM?=
 =?utf-8?B?TGVtRUVKV0tibTNRM0tRRVNUSGdvSDJtYk1kRDVOREhycCtmVnljd2gxemc0?=
 =?utf-8?B?MjVOMW82V3ZvMWxMak83eEplekZXdVFUL2RQYmMySzdJcUY2c09NanVKV1Zk?=
 =?utf-8?B?dzJ3YWd0cFFLWXQ3a1Y1VnM2NUVUUTlpbVU4Y21OQ1o4SUVLaWdDMGQ1Tnpn?=
 =?utf-8?B?aHppb0k0akVXSVFFc0pkQmVLTklEL0tuN20yVk1CZW11SmlvUXlITDdMTXBS?=
 =?utf-8?B?YnJyYU8zZ3l0NGlmc1JBTnZ0VkpGNlRDYXpUNnhNYWpmUzBZZ2hBaVdYdjNw?=
 =?utf-8?B?UWtZUzBEZWpnRGIrbjMyZ3orTUhSUE53Q1d1Z2NtOTdWNlJTSGprZGJ0b3hN?=
 =?utf-8?B?bFpTOW5aMngyb0tNSlN3ZUV4K1BoZ2lTMFdyL0pIcm9paUlmcEd4TlczSHZ0?=
 =?utf-8?B?VVRxZW5MVm00Nlo5T2NOSmF0QmNVTm0wcnViU0RZQVM2NnRWK21acWJVOWFz?=
 =?utf-8?B?ak1GbXlLbktoYTFLdkVjN09INHpTSmJGcENENWRzZFJpUThybkhKRUY4Nlg5?=
 =?utf-8?B?RFRMSkdsbUcrR21QVVBWWUxoSXphWkJCQmk0NW45ZFNUcTZTdEhtU240dU43?=
 =?utf-8?B?Vk9hUEd4UmtPYmJ5SWRtTHA4aXQ2RDZRTWhlZXpleWlKa3cyMTgzbzBUQXNi?=
 =?utf-8?B?RHphRUFYQVBFS1graGRJSlhmd1ZPNXZCVGdxdjFPNmE5UkVFTTlzSCtqell1?=
 =?utf-8?B?NWVIVTkyY0txNm9MWEw5T3VqbHdSejZ3MmtIdFhwc0tqTlFCeCt4TWwyaG5G?=
 =?utf-8?B?am9VN0xydU02WFg2OTdVL3EvVS9TYSsvYW9IKzdyQ2JITFhUc1V4aks5QWJP?=
 =?utf-8?B?a0hlODU1amJmUGg3MVo0cys0ajVKUzZHeEozVG80emdSbGg3d2VsditvWXpt?=
 =?utf-8?B?TDV3WnRKZFZLcFpLSWI5VEw3ZjNmM0lkUVhtb1U3VDZpY2s2Ym9GWHV2MkZX?=
 =?utf-8?B?TUNqOG14Y29rMXZuYS9BcnUvR1F1UUp2Y291eDR4WUU1QVQ5R3F5alFyOERp?=
 =?utf-8?Q?2qmdouvABgz85AchJF?=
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
X-Exchange-RoutingPolicyChecked: PC+hM09QRWTUllTM1gAO2VB/eIOrA47rAiEkyMbQsVzVd96ZE3TejhO3EyJbfyAeSIZUjh+r7uZxLDBaFFqyfUuO26vhEcIIerfRMQu8akQh8NfBZe7Gvx7IL48nNoe/RwC2kOXXtw6+8m1ygKyjrsijlO01O9YLusyg7oLcbZO5566MCDrPdYL06hqyavENzwuDvdPdFuQog7wRzcpE00r4r1cBxJvAK69pKjPvAplKxlNbTIgwp8ZpVDsxmI1idroHhT6/rgEXjlZ+UIGvSTuLsgC3YQSRG4A6HlkqO+6H8PnSQ2kKyMQVlloWOL40IMeDpZSGUlrmzwz+Q4E2Pw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB7704.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c289b155-4d18-40c6-f384-08df50e47810
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 02:23:50.6070
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ydcNmt5Lsg/Wjd5QkZVZy3OMSIezidmmIJ/xF1PehVcnSOpWAfON932QJYt4VtT2odUQgkfnds1OO53Qn3zDFg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB9471
X-OriginatorOrg: intel.com

SGksIEVtZm94LA0KDQpGcm9tIHRoZSBjb2RlLCB0aGVyZSBpcyBkYXRhIHNpemUgcmVnaXN0ZXIg
b2Zmc2V0IGF0IDB4MDggd2hpY2ggY2FuIG1lbnRpb24gdGhlIHRvdWNoIGRldmljZSBvdXRwdXQg
bWF4IHNpemUgYW5kIGlucHV0IG1heCBzaXplLg0KU28gdGhlIGJlc3Qgd2F5IGlzIHVzZSBQSU8g
dG8gZmlyc3QgcmVhZCA2NGJ5dGVzIGNvbmZpZ3VyZSByZWdpc3RlcnMgYW5kIHVuZGVyc3Rvb2Qg
dGhlIGRldmljZSBjYXBhYmlsaXRpZXMsIHRoZW4gdXNlIHRoZXNlIGNhcGFiaWxpdGllcyB0byBj
b25maWd1cmUgVEhDLCBhbGxvY2F0ZSBidWZmZXIsIGNvbmZpZ3VyZSBETUEuLi4NClRoYXQgaXMg
YWxzbyB0aGUgc2FtZSB3YXkgUXVpY2tTUEkvUXVpY2tJMkMgZHJpdmVyIHVzZWQsIGl0IHdpbGwg
YmUgY2xlYXJlciBhbmQgYXZvaWQgdGhlIG1lbW9yeSByZS1hbGxvY2F0aW9uLg0KDQpJbiBnZW5l
cmFsLCBUb3VjaCBkZXZpY2UncyBjYXBhYmlsaXRpZXMgd2lsbCBub3QgY2hhbmdlIGR1cmluZyBz
dXNwZW5kL3Jlc3VtZS4NClRoZSBvbmx5IGV4Y2VwdGlvbiBjYXNlIGlzIHRvdWNoIGZpcm13YXJl
IHVwZGF0ZS4gSW4gdGhpcyBjYXNlLCBpdCB3aWxsIHJlcXVpcmUgYSBmdWxsIHJlLWVudW1lcmF0
aW9uIGZsb3cuDQoNClRoZXJlIGFyZSBhbHNvIHNvbWUgbmFtaW5nIHJlbGF0ZWQgc3VnZ2VzdGlv
bnM6DQpUSEMgaXMgYSBkZWRpY2F0ZWQgZGV2aWNlIGluc3RhbmNlLCB0aGF0IG1lYW5zLCBvbmUg
VEhDIGhhcmR3YXJlIGluc3RhbmNlIG9ubHkgbWFwcyB0byBvbmUgcG9ydCwgYW5kIG9uZSBwb3J0
IG9ubHkgY2FuIGNvbm5lY3QgdG8gb25lIHRvdWNoIGRldmljZXMuDQpTbyB0aGUgcG9ydCBpbiBm
dW5jdGlvbiBuYW1lIGNhbiBiZSBpZ25vcmVkLg0KVGhlIHN1Z2dlc3Rpb24gaXMsIGlmIHRoZSBm
dW5jdGlvbiBpcyBmb3IgVEhDIGl0c2VsZiwganVzdCB1c2UgVEhDL3RoYyBhcyB0aGUgbmFtZSwg
aWYgdGhlIGZ1bmN0aW9uIGlzIGZvciBvcGVyYXRpbmcgdG91Y2ggZGV2aWNlLCB5b3UgY2FuIGFk
ZCBUSUMvdGljKFRvdWNoIElDKSBpbiB0aGUgZnVuY3Rpb24gbmFtZS4NCg0KQWJvdmUganVzdCBz
b21lIHN1Z2dlc3Rpb24sIG5vdCBtYW5kYXRvcnksIHlvdSBjYW4gdGFrZSB0aGVtIGludG8gY29u
c2lkZXJhdGlvbiBhcyBjb2RlIGltcGxlbWVudGF0aW9uLg0KDQpJIGp1c3QgcmV2aWV3ZWQgZmly
c3QgNCBwYXRjaGVzIGluIFYxMCwgcGF0Y2ggNS82IG5vdCBmaW5pc2hlZCB5ZXQuDQpXaWxsIHNl
bmQgcmV2aWV3IGNvbW1lbnRzIGxhdGVyLg0KDQpUaGFua3MhDQoNCkJlc3QgUmVnYXJkcywNCkV2
ZW4gWHUgDQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogRW1mb3ggWmhv
dSA8ZW1mb3hAZGViaWFuLm9yZz4NCj4gU2VudDogV2VkbmVzZGF5LCBEZWNlbWJlciAyLCAyMDI2
IDExOjQwIFBNDQo+IFRvOiBYdSwgRXZlbiA8ZXZlbi54dUBpbnRlbC5jb20+DQo+IENjOiBTdW4s
IFhpbnBlbmcgPHhpbnBlbmcuc3VuQGludGVsLmNvbT47IEppcmkgS29zaW5hIDxqaWtvc0BrZXJu
ZWwub3JnPjsNCj4gQmVuamFtaW4gVGlzc29pcmVzIDxiZW50aXNzQGtlcm5lbC5vcmc+OyBsaW51
eC1pbnB1dEB2Z2VyLmtlcm5lbC5vcmc7IGxpbnV4LQ0KPiBrZXJuZWxAdmdlci5rZXJuZWwub3Jn
DQo+IFN1YmplY3Q6IFJlOiBbUEFUQ0ggdjEwIDQvNl0gSElEOiBpbnRlbC10aGMtaGlkOiBpbnRl
bC1pcHRzOiBhZGQgdGhlIEhJRCBkZXZpY2UNCj4gDQo+IE9uIFdlZCwgMiBEZWMgMjAyNiwgWHUs
IEV2ZW4gd3JvdGU6DQo+ID4gV2h5IGFsbCBidWZmZXJzIGFyZSBuZWVkIHRvIGJlIHJlc2l6ZWQ/
DQo+IA0KPiBUaGUgc2l6ZXMgY29tZSBmcm9tIHRoZSBjb25maWd1cmF0aW9uIGJsb2NrLCB3aGlj
aCBpcyBvbmx5IHJlYWRhYmxlIGFmdGVyIHRoZQ0KPiBjb250cm9sbGVyIGlzIG91dCBvZiByZXNl
dCBpbiB0aGNfaXB0c19wb3J0X3N0YXJ0KCksIHNvIHByb2JlIGNhbm5vdCBrbm93IHRoZW0gYW5k
DQo+IHRoZSBidWZmZXJzIGFyZSBhbGxvY2F0ZWQgb24gdGhlIGZpcnN0IHN0YXJ0Lg0KPiB0aGNf
aXB0c19yZXNpemUoKSBvbmx5IGdyb3dzLCBzbyBhIG5vcm1hbCBzdGFydCBpcyBhIGZldyBjb21w
YXJpc29ucyBhbmQgbm8NCj4gYWxsb2NhdGlvbjsgaXQgcnVucyBhZ2FpbiBvbiBldmVyeSBzdGFy
dCBiZWNhdXNlIGEgcmVzdW1lIG1heSByZXBvcnQgbGFyZ2VyIGxpbWl0cy4NCj4gQWxsIGZvdXIg
Zm9sbG93IG1heF9yeC9tYXhfdHg6IGRlc2MgYW5kIGZlYXR1cmUgaG9sZCByZXBsaWVzIHRoYXQg
YXJyaXZlIHRocm91Z2gNCj4gdGhlIHJlY2VpdmUgZW5naW5lLCBzbyB0aGV5IGFyZSBib3VuZGVk
IGJ5IG1heF9yeCBhcyB3ZWxsLg0KPiANCj4gWW91ciBvdGhlciBjb21tZW50cyBvbiB0aGlzIHNl
cmllcyBhcmUgYWRkcmVzc2VkIGluIHRoZSB2MTEgSSBhbSBhYm91dCB0byBwb3N0Lg0KPiANCj4g
VGhhbmtzLA0KPiBFbWZveA0K
