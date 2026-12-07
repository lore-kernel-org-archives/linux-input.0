Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796629959;
	b=O7V4ycgMxDcf+sjpTWZD6M0w2NFZn7taq3NhYDuRJD9oxSB9p+HoqrJdzfFboLy/sZn1
	 4375e90pVEj8Xnq7HdmFAX1VzK4RPmv8+UPrFUAXLVpOH/KULu/QNS++xqvxM106ks8cc
	 jBbTIQvZsdKm7qYzRAJmHCRBcQoI2dZ24M52ZFDuYCQHXoDsTwc/bpMb29gTZkQg7BNt3
	 eG4lLL5Qtp5CoUTLykuX8aL/e1ryVME5yjPnTnA93AkrchQpwW7hfv2pm94x3Mpxb5m5/
	 hc31GSrrCJizV9U2iz2FuT8L/nl4/OTM050LxVvtSH4tPLZvViSTQaeklyoBYKouQIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629959;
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
	bh=se+I2Zha1/2u5Z7ZpJVpFHl/0J6rw6awV5CVTAOD0FQ=;
	b=ki33GVt251LOt4EnkKMLiUszmN5xtKC8u1bM4LYdCA+qC1nNse7LzbXtPOKkCpOoBSqJ
	 qPVe0+H6dUoqhNgnqC7JFE69avStbyIPRdBsz9028x51AeZ6bW9arCpkt1UUzPfrRY3oK
	 d121sX2MniyYjhVkvzB07v9HdwbzFfesuxOoLgIIX+mbV8rC9IxhastwIMQGJO9Wl3+/6
	 AsAL9ZmNOzOVk/CNMj0d9AOoTa57RHRfXYuHfCHN0eWtkjsl2mutmWfAz7/l/qqKdCg2l
	 apjkBzl51gtZ9PR1+TFa8jZOQl2qqzP2ToKcPQL5DBEix617HQs8f6lg0J7uE+13QrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZBQzYYyu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9608F606A31D
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 07:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9608F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZBQzYYyu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796629959; x=1828165959;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=se+I2Zha1/2u5Z7ZpJVpFHl/0J6rw6awV5CVTAOD0FQ=;
  b=ZBQzYYyu7My1/QtQmcciaZx7GITxd/M9EZfqWb2LKtfQxxFhLEQTuFQI
   c/TnNc54JEE0HiGL2etfP7QEbVFZjcD/+Z9/gtoWCR6L6QaxSw1qJ9OWy
   SIHPudOdmG+0T+gATKmPgif+qcY1vzGJ1YM+XAt33PR0aqzLrRpoNU95m
   rz1Xt6autpR9KJC1yRpZvR8qs9znHA/if9qY6L2FA0ww5PX4xNpcrTsm/
   SDVTSJnJDI4jcXTCcvc+OhewIzUvDA3Kc4HTV+U1WJiLm32AYVGdNl14z
   gpcBwLMhzFzSxv1lDxNqmlxVXsSxaPpaMhoWeLG16tuQyPGJHnseAhfDp
   A==;
X-CSE-ConnectionGUID: zKtX+545RO6vMvv0jEhrLw==
X-CSE-MsgGUID: h5Wr8yFmQqCjhhdokDpR9g==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5435953"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5435953"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 23:52:38 -0800
X-CSE-ConnectionGUID: jgclYLRARq6lkNJ2h6DIsw==
X-CSE-MsgGUID: PFQWKfD9T6qjFtZhMDxm2g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="15141477"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 23:52:38 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 23:52:37 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 6 Dec 2026 23:52:37 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.6) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 23:52:37 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vBPpN5tQAOf5oVWjPrlv4WHb+ZLEsOAVq35j32rUADWRg8RXA6JFrhF4CPMTHbdLpvQ8ZMMphepvgF/oeTPdupCJcV8PR57VvI4eEv5BKji9lENZ7aodwVtmRhkqbd9lSePiS8LGQEUzdFiEpkJTMU1mQ3tx5AsJ6/0YvC1C4VAqxl92wy5npSXIydFw3vrXRSED6ruaifnI49FitQRHq1lKgzGiR4j4uYoiaTC46pnamyDCl1B4WEWjRi+oi/zgPIy1WsFo6VB9oV+3SdkypxlaQ/yNK8nF31Xb1wNRpzQfilWp1TupIDHlpfHJ3VnRVsQvCTDeyBCLOWskWXM03A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=se+I2Zha1/2u5Z7ZpJVpFHl/0J6rw6awV5CVTAOD0FQ=;
 b=b797PKKr1Hint4pzNDqLr62EVA0EBG3VsMguR0bZdEwWOaT42xJxBCId0ohel/P7mESiGHRB4+BLoDkJJZcJCF9W3idVHb4m/RR+h6Y5dgA0RF2hDqTzgow4b4gN50hoKMDL7JoTv7caSyIZL5wfjTACp3SmXqo+OmcKXs/pqCwXqJTgFW/lYhpzy6urouDjKWr2dcWoA9raUssmeRvRxYAmy7bbWkMA+NuPHvn32ldBDQS+/3LwZP2M3exnCgP7ZxBH0BWmQL7t0z+/TroKAxAA6/Ii6pHdVISAI4vRRKWnUfJNPB4gMw9mBpRJ0MisHRkVDQdBuS0wRgYUMPN1dw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB5613.namprd11.prod.outlook.com (2603:10b6:a03:3ab::12)
 by IA0PR11MB7211.namprd11.prod.outlook.com (2603:10b6:208:43f::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 07:52:35 +0000
Received: from SJ0PR11MB5613.namprd11.prod.outlook.com
 ([fe80::a7ca:db6b:7913:d6ae]) by SJ0PR11MB5613.namprd11.prod.outlook.com
 ([fe80::a7ca:db6b:7913:d6ae%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 07:52:35 +0000
From: "Zhang, Lixu" <lixu.zhang@intel.com>
To: "maoyixie.tju@gmail.com" <maoyixie.tju@gmail.com>, Jiri Kosina
	<jikos@kernel.org>, Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
CC: "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>, "Benjamin
 Tissoires" <bentiss@kernel.org>
Subject: RE: [PATCH v3 2/2] HID: intel-ish-hid: Allocate hid_devices for
 MAX_HID_DEVICES entries
Thread-Topic: [PATCH v3 2/2] HID: intel-ish-hid: Allocate hid_devices for
 MAX_HID_DEVICES entries
Thread-Index: AQHdhNK045o2J7olgkaOvnax6D3dIbdRNeUg
Date: Mon, 7 Dec 2026 07:52:35 +0000
Message-ID: <SJ0PR11MB5613FD1B5776A4FD296FFAB293572@SJ0PR11MB5613.namprd11.prod.outlook.com>
References: <20261206-ishtp-hid-buffers-v3-0-1dff00637cb7@gmail.com>
 <20261206-ishtp-hid-buffers-v3-2-1dff00637cb7@gmail.com>
In-Reply-To: <20261206-ishtp-hid-buffers-v3-2-1dff00637cb7@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB5613:EE_|IA0PR11MB7211:EE_
x-ms-office365-filtering-correlation-id: 9d670721-2b38-4ee4-191d-08df54370e7d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|38070700021|56012099006|261026140227099003|261028144727099003|261021123027099003|261022105027099003|261022075727099003|261102123227099003|10067099003|261021121427099003|261009223027099003|4143699003|11063799006|6133799003;
x-microsoft-antispam-message-info: gXVRDFG5cJH9WF+T4e/AiEMU/el7ebduzNYqSKq3w8EgsSmNbYmJybZCpW2+ftiR0nb6WpTHJ1Vn3PxEFHuXItqOoWTV7v54aKF5FjbRusK/FAg8Wu4PWoBVgPCrLVbiMHCku1XOfuL3+9ElyKz+MU5mz0KY1/3PHbblRwvSzX4BbNRwUWn1L2HGhk5JC6y8AkzcCBYbM2xjvpp5M6veV2CNyqND08moq/kmdtA6zCG2LEZqg5I6AOkVNADCI/f38Y/CAWQKwErq+lOw6TbK3mC5347/3MS6hC0W6pTc1XVHBmXbcj/tpdb2xvr38MS3iuy1caxal76j4GR2VW9z4VQ+k4mv102/UjRd92OXvUnSnkK14LpyU+EdTZRRCAHaFLxBHTTc827Gna0q3dT4BqTMTy6AdqqkGUYMHEWWDKT6jI055ynU7Rztoh7fi/i6lSHjH3yHB9/wD4kSFpzFrAu7yRtlcukbxus9RnE/9wKBDPRhfG4LmkEH7TtkH3kT6LoNkwdfAF/6pOK8XlqmJd4NfE/3/9QqT6w1noFrJ0ecM2HgVnikSpuU9+GK3zTT2gZmNcerMUZAh9C+9hS8IOZjqC9iQFhRcx6/6fbQWLI7XVW4dkkjYM8A0g1/K47WScufwLpmuGDJtfdz8R9Dxzz9Ma/n/LmAF4Ca7zObdyJ/ctRfhUBf6zi4c0TEhVJ2C477MsmSx97skSfk1COpjZgqQJV6s8DsDZ5rYPI5Z0c=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB5613.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(38070700021)(56012099006)(261026140227099003)(261028144727099003)(261021123027099003)(261022105027099003)(261022075727099003)(261102123227099003)(10067099003)(261021121427099003)(261009223027099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?WTYwNExPclNmQmRQQ0YxRURZNzNwWVFLWGU4MitQYThyeUpUdC9jWGJBdWtN?=
 =?utf-8?B?T3VTam5td2I3bWdraGFCaGt0c0FvN0RVeW1ISE5vcHJwZDgyM1pPZ1MyMlR5?=
 =?utf-8?B?eVRxL1MrdjNqNWQxLzM4bkRCeElQRGRhSmNjZVBDeW8vUDEydVJiT0lHeUIz?=
 =?utf-8?B?WjgxV0hJTXNTQlpPVVZGVFFxcTZ1dExDWEFnTEdSWE9DSDRMd0JKd2pWMUJC?=
 =?utf-8?B?MjMxa1h6Slg4QjVja1R0MDdRNUhWK1B5bHpUWHRId3ErV2gyOUxhTDZqUlN4?=
 =?utf-8?B?VDcwVkh1MURRbjdMcmhGb1FlY2M1dEJ5MHdUZGhBUlZqZ0JoTjV5YXZ2MWZz?=
 =?utf-8?B?VnhoU09Ja1A4cmM1UDRPK2VsUnRxZWlSU3A5em9TcEZLYldmM3NKZGJXUGxZ?=
 =?utf-8?B?Y051R3g1TWdwNENwMzdCSUE0VEhYZld3Slg4U0pFRUlXNDhDZkZnN1Z6Rzhr?=
 =?utf-8?B?VWFUMlpYRnk5azdnYTBOc0ltUlA3b2pvWGJaM28rUDNjUE1qRXM2YlBoampO?=
 =?utf-8?B?cERxaVlYb0F4cE9NUFJlSVBNNUxHU0RjbkQzZk9MdlBOTDBteGpvMXdaNkN1?=
 =?utf-8?B?SFp6eVFJeHVKYTdtNEMyejFzc3liNkg2bW9QL242NVlLb3JhVjloVTlpNmZK?=
 =?utf-8?B?UEJpWGlZbUFkdXA1bGwrcnlIcXhKL0hySGtVN1V3dDJUUEJkd2dSM2dXL0NI?=
 =?utf-8?B?WDg0KytTSjBpWW00VTloNm1HZDVTWFJIRy9FS1ZSRTFzcUorc0E0UWFHbWdQ?=
 =?utf-8?B?SVJzM1hZOWhoeVhCVm5ERXBiR2tHZTAxdllFbGt6SWpldldOQUdRZ1o4UGxW?=
 =?utf-8?B?elN3OVlONlNWMG1haTVQejdmOXVCeUpjampHRE04VVJFTVNHR2FMSjNMSEZT?=
 =?utf-8?B?dUpKNDIvNFlHb1I1c0lPNmdyMmEvbHArTmFJR0p5MEVwUFV5OFJZZ2N2dm1m?=
 =?utf-8?B?bCsxSzdVdU1RWmZNR0JOTjFYa2l3Q2k5N2RoSGtNV2xSbi9wTlpQM1RFdXZi?=
 =?utf-8?B?Y2hSa2NrMUp1K3ZZcFNPcmpvMmhlQVZienBoUUtySGFFT0JJYko0eEhxZlhH?=
 =?utf-8?B?SHhuRUxwaGp3bm9DYTQwOEFBand2V05ibFpZNmFiU2RZaFJWQ2VZM1N6UnBr?=
 =?utf-8?B?WDNhdS9sMjVrVWQ4b0J0dGYwNXFQYStvd0dUVjA0ZWQ3N1gwZ0s2T3BIR2Mv?=
 =?utf-8?B?bGpiMHNmV1U4ZmZ1T2hRK3pWaXZRWUlMczV0YVVRVVZZRHlrQWdpSFlEZlRT?=
 =?utf-8?B?TnorYkdyL01KRjhuM3gyUzc3dE8zdC9vdUUxT3RFdEZKMFY4dTlTbkdRNThO?=
 =?utf-8?B?UTJIeEtBaFpXNFRibk1WSG1KK2tsT0w1YTFscVZsMno4VFA2YktsZjQ0UHND?=
 =?utf-8?B?Znlud1ZKTDQvNlZSc1l1TkwyNEhteTJhOW45VVYxdXJHdHcwSWliQW9odkhO?=
 =?utf-8?B?c0Z3SVBsYnJCY0g1S3dkUVVVUG5sY0VGVzFkaXY1eWRKZFFJYXdTMmtndDlE?=
 =?utf-8?B?b0FuQTVzK0cwYW1YSzFzV3JKYXB3OElDRGQzM0pWa1BLWEMrNGNNbTdKYlQ5?=
 =?utf-8?B?Q2ZBU01tcUdiaFZsSmpDamptTk13VGhMb0FZVEdLRVFEaDZTait1b25ETWZT?=
 =?utf-8?B?a1A4bzlYNkxzUzNmK2tNRElDSUtuZm5jbWhKb2ZCalJmbXR2L0U0MmlhREFj?=
 =?utf-8?B?L0JGeE0vY2c5RGN0ZmlNQnFDcFlhM3E0Qzk0MUtJNFdSdDRSVmFrT3B4Tklp?=
 =?utf-8?B?QzBkY2VzVy9ZUEVSeWtqNjdhTDkxZE9nWEV3QkZhcXJlLzhPcnVaOHJINVVL?=
 =?utf-8?B?NTdBcVBCSlVMV3YrTW5seHBSS2dNK0JuNTJ6QTdRdDVIT2NQdFNReUtrbEU3?=
 =?utf-8?B?M1k1ZmxDeUpTZWxzNUlLZldTTWhubytTWnRiemIxZlJuZFZiczBZKytHa1RX?=
 =?utf-8?B?TllpK09CdVJBbUNjRzlWZVhia0VQRTZJMzZySS9QeWN1ZUhpM0xOcGxhUGZN?=
 =?utf-8?B?U1FnbTBTTUVwTWVHaDIvTnNyeXkvS1VjTmUwcTh4bEVheE0wd3dGZzJ3R1hp?=
 =?utf-8?B?NXNJTitMek1yUFJCZXdsMktZVWRQVU00bWxGSVVpYnB4Z2VudC93V3RGODBG?=
 =?utf-8?B?RzhOa3M0U04xWnkxdmt1N25qVFNuZlZ0c3BDN0ZrNzdJa1BBRWVKcTRuNUJ3?=
 =?utf-8?B?Z0RiQnlVVEdjS3EvQlYxeFliZlM0ajcrN0VlRysxRm5kOUhwZ0xKSUhGWlcx?=
 =?utf-8?B?bUkvemlxT0pXT2xYM1RJUFd0dCs2cVlnUWxSV0JFdnpKaTQ2UklmNTcvVEtt?=
 =?utf-8?Q?aBLWEXMfwuw/yKHfk7?=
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
X-Exchange-RoutingPolicyChecked: WAiXD6GBNf5/Lf+AsK+43EhYoX81TTpixEfd2dRLWeyOTKZj4QP6NL2q8T71g5vk88Yhxvo1fz0YfopXI6h/A6v7rj5rSGjwy5OHSik2I4mvcH/4FmmXdEEf7lYZ1Cjddm/MiBYFa/4K8tX7kBZcjVpnRU3qHbsbV8SqEIT54Lo/hlQyPj2H0cfvqWtxtD/jVDZ3tJv1sW3bsNppT2Jf4sTKbDOLf1u/KwQs/sNU9mafU/Dmv2t8Wb7AxI6C0NRw52bLMPKmA+BoSpbx96M1ItwQtqLZb92jOHfCLcUX55p7LjU2JjKac6ANwqQZGQfyJ+EYXeUu5HcK/+y3+b5B+A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5613.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9d670721-2b38-4ee4-191d-08df54370e7d
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 07:52:35.1882
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: maptChx5NeR8CO/2JZ5ETMOw6jxoq4yDR50eHw96QXfnQxdFOJovOMWQnb3e1Mo+CRy71N9mKPcKMqJVewvpiQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR11MB7211
X-OriginatorOrg: intel.com

Pi0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+RnJvbTogTWFveWkgWGllIHZpYSBCNCBSZWxh
eSA8ZGV2bnVsbCttYW95aXhpZS50anUuZ21haWwuY29tQGtlcm5lbC5vcmc+DQo+U2VudDogU3Vu
ZGF5LCBEZWNlbWJlciA2LCAyMDI2IDEyOjA3IEFNDQo+VG86IEppcmkgS29zaW5hIDxqaWtvc0Br
ZXJuZWwub3JnPjsgU3Jpbml2YXMgUGFuZHJ1dmFkYQ0KPjxzcmluaXZhcy5wYW5kcnV2YWRhQGxp
bnV4LmludGVsLmNvbT4NCj5DYzogTWFveWkgWGllIDxtYW95aXhpZS50anVAZ21haWwuY29tPjsg
bGludXgtaW5wdXRAdmdlci5rZXJuZWwub3JnOw0KPkJlbmphbWluIFRpc3NvaXJlcyA8YmVudGlz
c0BrZXJuZWwub3JnPjsgWmhhbmcsIExpeHUgPGxpeHUuemhhbmdAaW50ZWwuY29tPg0KPlN1Ympl
Y3Q6IFtQQVRDSCB2MyAyLzJdIEhJRDogaW50ZWwtaXNoLWhpZDogQWxsb2NhdGUgaGlkX2Rldmlj
ZXMgZm9yDQo+TUFYX0hJRF9ERVZJQ0VTIGVudHJpZXMNCj4NCj5Gcm9tOiBNYW95aSBYaWUgPG1h
b3lpeGllLnRqdUBnbWFpbC5jb20+DQo+DQo+cHJvY2Vzc19yZWN2KCkgYWxsb2NhdGVzIGhpZF9k
ZXZpY2VzIG9ubHkgd2hlbiBpdCBpcyBOVUxMLCB3aXRoIHRoZSBjb3VudCBvZiB0aGUNCj5maXJz
dCBFTlVNX0RFVklDRVMgcmVzcG9uc2UuIEl0IHRoZW4gY29waWVzIGFzIG1hbnkgZW50cmllcyBh
cyBlYWNoIHJlc3BvbnNlDQo+YW5ub3VuY2VzLiBBIGxhdGVyIHJlc3BvbnNlIHdpdGggYSBsYXJn
ZXIgY291bnQsIGZvciBleGFtcGxlIGFmdGVyIGFuIElTSCByZXNldCwNCj5jYW4gd3JpdGUgcGFz
dCB0aGUgYXJyYXkuDQo+DQo+QWxsb2NhdGUgdGhlIGFycmF5IG9uY2UgZm9yIE1BWF9ISURfREVW
SUNFUyBlbnRyaWVzLCB0aGUgc2l6ZSBvZiB0aGUgb3RoZXINCj5wZXItZGV2aWNlIGFycmF5cy4g
VGhlIGFycmF5IGlzIG5ldmVyIHJlYWxsb2NhdGVkLCBiZWNhdXNlDQo+aGlkX2lzaHRwX2NsX2lu
aXQoKSBhbmQgdGhlIHJlcXVlc3QgcGF0aHMgcmVhZCBpdCB3aXRob3V0IGEgbG9jay4NCj4NCj5G
b3VuZCB3aXRoIGEgQ29kZVFMLWJhc2VkIHN0YXRpYyBhbmFseXNpcyB0b29sIHRoYXQgd2UgYXJl
IGRldmVsb3BpbmcuDQo+UmVwcm9kdWNlZCBpbiBhIHVzZXJzcGFjZSBoYXJuZXNzIHVuZGVyIEFk
ZHJlc3NTYW5pdGl6ZXIuIE5vdCB0ZXN0ZWQgb24NCj5oYXJkd2FyZS4NCj4NCj5GaXhlczogMGIy
OGNiNGJjYjE3ICgiSElEOiBpbnRlbC1pc2gtaGlkOiBJU0ggSElEIGNsaWVudCBkcml2ZXIiKQ0K
PkNjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnDQo+U2lnbmVkLW9mZi1ieTogTWFveWkgWGllIDxt
YW95aXhpZS50anVAZ21haWwuY29tPg0KDQpSZXZpZXdlZC1ieTogWmhhbmcgTGl4dSA8bGl4dS56
aGFuZ0BpbnRlbC5jb20+DQpUZXN0ZWQtYnk6IFpoYW5nIExpeHUgPGxpeHUuemhhbmdAaW50ZWwu
Y29tPg0KDQo+LS0tDQo+djM6DQo+LSBBbGxvY2F0ZSBNQVhfSElEX0RFVklDRVMgZW50cmllcyBp
bnN0ZWFkIG9mIFU4X01BWCwgYXMgWmhhbmcgTGl4dQ0KPiAgc3VnZ2VzdGVkLg0KPi0gUmViYXNl
IG9uIGhpZC5naXQgZm9yLW5leHQuDQo+LSBDaGFuZ2UgdGhlIHN1YmplY3QgdG8gbmFtZSBNQVhf
SElEX0RFVklDRVMuDQo+DQo+SSB1c2VkIGFuIExMTSB0byBoZWxwIHdyaXRlIHRoZSBoYXJuZXNz
IGFuZCB0aGlzIHBhdGNoLg0KPi0tLQ0KPiBkcml2ZXJzL2hpZC9pbnRlbC1pc2gtaGlkL2lzaHRw
LWhpZC1jbGllbnQuYyB8IDIgKy0NCj4gMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAx
IGRlbGV0aW9uKC0pDQo+DQo+ZGlmZiAtLWdpdCBhL2RyaXZlcnMvaGlkL2ludGVsLWlzaC1oaWQv
aXNodHAtaGlkLWNsaWVudC5jIGIvZHJpdmVycy9oaWQvaW50ZWwtaXNoLQ0KPmhpZC9pc2h0cC1o
aWQtY2xpZW50LmMNCj5pbmRleCBkNTIxYzUyMDE3OGIuLjQ3Y2MyZmI3MTgxMCAxMDA2NDQNCj4t
LS0gYS9kcml2ZXJzL2hpZC9pbnRlbC1pc2gtaGlkL2lzaHRwLWhpZC1jbGllbnQuYw0KPisrKyBi
L2RyaXZlcnMvaGlkL2ludGVsLWlzaC1oaWQvaXNodHAtaGlkLWNsaWVudC5jDQo+QEAgLTEyOCw3
ICsxMjgsNyBAQCBzdGF0aWMgdm9pZCBwcm9jZXNzX3JlY3Yoc3RydWN0IGlzaHRwX2NsICpoaWRf
aXNodHBfY2wsDQo+dm9pZCAqcmVjdl9idWYsDQo+IAkJCWlmICghY2xpZW50X2RhdGEtPmhpZF9k
ZXZpY2VzKQ0KPiAJCQkJY2xpZW50X2RhdGEtPmhpZF9kZXZpY2VzID0NCj5kZXZtX2t6YWxsb2Nf
b2JqcyhjbF9kYXRhX3RvX2RldihjbGllbnRfZGF0YSksDQo+DQo+c3RydWN0IGRldmljZV9pbmZv
LA0KPi0NCj5jbGllbnRfZGF0YS0+aGlkX2Rldl9jb3VudCk7DQo+Kw0KPk1BWF9ISURfREVWSUNF
Uyk7DQo+IAkJCWlmICghY2xpZW50X2RhdGEtPmhpZF9kZXZpY2VzKSB7DQo+IAkJCQlkZXZfZXJy
KGNsX2RhdGFfdG9fZGV2KGNsaWVudF9kYXRhKSwNCj4gCQkJCSJNZW0gYWxsb2MgZmFpbGVkIGZv
ciBoaWQgZGV2aWNlIGluZm9cbiIpOw0KPg0KPi0tDQo+Mi4zNC4xDQo+DQoNCg==
