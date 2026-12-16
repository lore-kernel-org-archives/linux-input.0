Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797410414;
	b=joD0yn3X0h4nrWSW5ROzMONtR7NQFEPF+gqDJUeYZ4aJku1cm4JJ4RPuJG+T7gKA0WzF
	 6sXXbRZwE1F3jP0sIIgpl9C6undFow6HMewykWYZSrgP3qjWTG+nOQfAZgs0SyhRqPtjY
	 OFFc2Yr1awlMCcd/vGjbSQdbhv7EhkkK8mnO6D9Y3xJijkbqatA4mWvs5BblgehM9YwHV
	 xP5GjejiY4RItLkDtzsSq2oYORGmXzuBwpxW8lNxzdS/CHABZAUsnV9/3TXR7ZGqBGkK5
	 M5ZqVQrcG6S76arkzk2Axb9O5ul/a8ntCPbxoeYOTzujN5djyVlae+Gq8INUTqPfxJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410414;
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
	bh=yq5997IdhzdEpt+cJdJcDtd6vIzD6MYVkhixtglqF60=;
	b=kKdDR5mMXC4MRBZ1uXDneXeVZwNrJYMESqoKKUrNXvMfGoiZyBJ5xvxzDeZKgTY/Z8gi
	 QV3MXtB0QOMBNSGC5xSB8Gb5GCuAH2ZASuYFHMjOo93W9jeyhZTfvhWexReoR4Xl8nPuv
	 amFPwBO73vEXo3KcjCDZ9IYeRzbkvBSv+J24MnbstvsgvvX274lK2jpPrrJE4H/YZvozO
	 C7xOuzA8Z5qNxN4TRxmELnpUqSMGOZT9cXB7ECU0HOB087OUErISjI8PlSOBnXEeJTGnK
	 Qa63MxaXqPf0w7P2zoEjP6qWXcFjV5BG3JUT7TjYRjWiIT1tgjsl2NqG+JnLnxzkSfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VWBHy0Vp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E451606A31F;
	Wed, 16 Dec 2026 08:40:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E451606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VWBHy0Vp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797410414; x=1828946414;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=yq5997IdhzdEpt+cJdJcDtd6vIzD6MYVkhixtglqF60=;
  b=VWBHy0Vpy0G4RKTLPzMtxcacK26m2XZzl1Bsr8+Aeyx1ESx0oJZy+94s
   q/DGdk/CKDENTUH11npneZrqyTV5kGjEjexYH4uX60OiWPScxmiJYMida
   AzIDSG3oEtHTZB6+myirKa9BYaPWOt7rt11faF3lv3OjYJuyjGtXjiYq/
   c05nfrTX2Yoj+GHDyWT7dR2KY3s3xq3aVL2pMNNpnl/dd4rpWovorNUFB
   PEw9UDe3GSBkVUSkfr6D8k4BNAOh+elvDaC/fgfYc5KU+Da8lg4VE6vkq
   ZQlt+dOCuchqBJWTR7xrJj0yWOQXOQiRS6llOYOQmbamLkPPiWHHewGPi
   Q==;
X-CSE-ConnectionGUID: 7Fg11hPOQ3GBQ20sZ1gKqA==
X-CSE-MsgGUID: cxxxs2ANT7+dov7hf1jJ6g==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6510770"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6510770"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 00:39:50 -0800
X-CSE-ConnectionGUID: 1gV6bCVAQGiszC34cJhH5w==
X-CSE-MsgGUID: 1LIU4YScTFy6e7OagV2nAw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17217557"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 00:39:49 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 00:39:48 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 00:39:48 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.45) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 00:39:48 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qv0XrXfnszyWDifQkhzfjG5EL/7XRLyZ7b6NyUwqv4sRYqpmklourFJ8C06GgZ/ZjLfdjI3pJ3y9mMiDeDZbqZrvy+uWCN9Nxtlq7osnwRa4WHiyNCKB0dzFaBuQhjyhZVIWYA5UPJ2fYLgCQVSgjNfUVMKdKV6O0uCKHsLWEEtXbvLyT/EJuv6wkVTMFikl+P7Ekath/H7Kr/7TboDy8fvkEmEt9By1B+8NCgvSD8Js3Z/sS6jQy18V4AsJ5RxwtYUSfPs+5SZmWixs9sFSVWgMUOQMNWYhrOIcaKSHmpx6Oq3rWo7RcpyF/v4/M0dvBbfOLAf15+AK8bLA/Loh5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yq5997IdhzdEpt+cJdJcDtd6vIzD6MYVkhixtglqF60=;
 b=dhw94UjDs3kg8uBdQxnSN/P6Oazfz3NVl0gcJ9nJbRjzTtnZLAdSpwAruatqu8l+1nIIMwPMrLUS0GCOEEajX33WjhyrZE7DVVTIYb5bsaPmgxKSWQ2YEP6au0zzq2qZcCFM7F66emWC3NNQ59VNfhGY5o0Si5eKdevys6oRUN9wk9ReED0O6uj3FSl0iCpXnOEYEjVV0QScmfJT3aat6rZvFhmrqRr9N1C1utLfPJOyf8yzWsMBwCOk79p9gEl6Q2/OL0xgu+Um25MvCXt2O9EqAEQC9dMXGeC9GXXrZy8WDlcEGZjIKP/ou7bn+saM4Y/wrB51BkchVGofZtN+Zg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com (2603:10b6:a03:4e7::5)
 by CY8PR11MB6841.namprd11.prod.outlook.com (2603:10b6:930:62::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 08:39:45 +0000
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5]) by SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5%6]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 08:39:45 +0000
From: "Xu, Even" <even.xu@intel.com>
To: Emfox Zhou <emfox@debian.org>, "Sun, Xinpeng" <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
CC: "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>
Subject: RE: [PATCH v12 3/6] HID: intel-thc-hid: intel-ipts: Receive reports
Thread-Topic: [PATCH v12 3/6] HID: intel-thc-hid: intel-ipts: Receive reports
Thread-Index: AQHdiVCHu0IlfeQnRkS1YmjerLOwcrdfVmCg
Date: Wed, 16 Dec 2026 08:39:45 +0000
Message-ID: <SJ0PR11MB770406A693934B954367D88CF45E2@SJ0PR11MB7704.namprd11.prod.outlook.com>
References: <cover.1796968819.git.emfox@debian.org>
 <20261211091726.724817-3-emfox@debian.org>
In-Reply-To: <20261211091726.724817-3-emfox@debian.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB7704:EE_|CY8PR11MB6841:EE_
x-ms-office365-filtering-correlation-id: 04f8232b-4e38-44d6-4950-08df5b50234b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|38070700021|10067099003|261022105027099003|261022075727099003|261022113327099003|261028144727099003|261026135527099003|261026130827099003|261021135927099003|261022115727099003|261026140227099003|261026121527099003|261021130227099003|261021133027099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|6133799003|4143699003|5023799004|11063799006|56012099006|3023799007;
x-microsoft-antispam-message-info: e0I0sunJyQRKU+z75hp7xUqEayTmSDYEEFC2Tzh9H+EWF2a6sJR1aYoZdt1Lp26lWru+f+MhCakCBiTQlIdd3cCH4PdxVy/I5/IQIc8Esz3r+IlnWdprkS35YxdCMdCuM6wSx9lHUS1+zepTqaJ3bpjNypRRDVAHixxEx15NSXo4Gc1HAVCoCF6zuA3fv7OV4qH+8Ca9A4g294rgTX8Yy0cegdqIgqeiExvNgvpo0D+/L1MDeQgafOOwEJzjKNzOtrZ5HSNYKZ/iu54dQT7q13RLWQUgDrYbhVvzxU4aJAomDrzvby0AXfVBjVQmytmpiUmMxWWKNQupOmobQn+0jtDH1xYXOeF6bB551Lvb9VUcK5o0NtsxqwKeOLdKuNQKejjX442JeW/kwWS+R9PZNBWji+XilDcD7gxPc68u3PW11ddMbhvkOa1gJFUxNvWgjv38WB3mWM9XGv9hhZRBdQaOonvlNMk/tKxRXRYy+Ha50grh9qSJzoWu3w4pqEqjjEwBxwa8BcP3hLf99kOmFO4Iwr+z4Hya/oXbghQo7WrqvUYGNXFtxqCgAYl4KUaRGlwn0tDnrUPSjUokqCQOQ01TqnWsHiBugaPr6NSo/DYi99qgYmwWy7Gx1bHWAj04QZeNDZzBiyAlCZBjRRIGbtIS+gC8xbfFeTRwDV0pT/KZYT/pVdOL4QKR6bCrmm9z7xM5T4WnqXm6bOIBdIsN+//imuHWqpiYHmy9s3MvEsY=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB7704.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261022105027099003)(261022075727099003)(261022113327099003)(261028144727099003)(261026135527099003)(261026130827099003)(261021135927099003)(261022115727099003)(261026140227099003)(261026121527099003)(261021130227099003)(261021133027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(6133799003)(4143699003)(5023799004)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?avShQnRcnZI/FhJwEcR5pyRFKjqbhWB8w7HjCYA1l0Eyria28Den48Nxab+5?=
 =?us-ascii?Q?C3avXgy7JqU0Oz00z7nrfPS2JJspQ/vKeVVWpJjw2ZSioc/fdf6tvkyuJSZ3?=
 =?us-ascii?Q?tOFPG3+BZDVjV4OUQX6/CPDwf3YYLIDXk8whVYIQpDVGfn/wtS+c8027caLz?=
 =?us-ascii?Q?e6UsqzjkSxhAqSjYm6aDfYkAzU7MvTfsiTV4RgT7jL/OoPMYp7+xIBBL/KOk?=
 =?us-ascii?Q?inILF12scnDizEBwv/muGpvn4fsJigP8n+KcPWJWXZ9jYsLYcmFvtjM6c1hz?=
 =?us-ascii?Q?GrhaBnUJGa1ZeNkz7y+jJxlMCNHxS7yvWbDp8CyYjNkWkQb73X3I8caCUwGB?=
 =?us-ascii?Q?LO5k6TQToUAYOxA7zs3rXp7l51FQXwshNZax/BqvYy+rttqhX99OMnG8KNp1?=
 =?us-ascii?Q?jrNvbOsZtY2z/K0XyaYoNtDyBezpXyW7BT3KpTtFK3w/qih88ze7DC/1k5gf?=
 =?us-ascii?Q?Wg9FgfOhmFxRBRfIYY6ABTMIZQjaBR4Q8cvxNMiyaKZKWyxrjDgAPTSlU3hK?=
 =?us-ascii?Q?rY3TmSv6UJ6s0bVDtNplsIryz4W89foIP1z6huQqj40Jx3ZKZ0xGKZpbM7uB?=
 =?us-ascii?Q?Xdr+9qmSOiyEe1Yijezlcs9H/y43RkuCwg3TujKchQPo5VJ12kVnVdk2voPC?=
 =?us-ascii?Q?5NK840XlLDaVPosRzCu2Ht6a3zIdt6Er3Tds3BA7RJ5Ji2EOt/3FqfgcMjOi?=
 =?us-ascii?Q?HqryEyMG39HuuPCVBvx0LhPg/91h7zhaBS20KO8ioZEtf/hSB1pWDBl/Yw6E?=
 =?us-ascii?Q?KU8wyrVXGM+wYGHbhYqmNOyIKV52/IRzndLckYeBWzr0fsk+N5dZSTKEwS60?=
 =?us-ascii?Q?Ys/BDdjDPyg67bf2uvlPe40npD/Ss+1/A2U80T5bTWZ7m4O4ZKin9YD8dExO?=
 =?us-ascii?Q?IawYqG9it2HKRXTU/2wkmt+3/VZf4SOktTf0NcG2tQjwib20V4PiE11JffBX?=
 =?us-ascii?Q?yP5Cc6Q59LaEXKbefxMdpzNQ6A8hI9mdrotyMYD0SiE4O+vZRKSph+n1xa81?=
 =?us-ascii?Q?fqTVU6dJZUoMpFoWT9RZcssiEZcH65SiIh0AqN0oHb7pJC2CwrBKBRyqB5W/?=
 =?us-ascii?Q?hktKcBrfsA4cEQawdxrq3sZSJ0dwpLM+lA33JYu38v1vM0Cui+81Ng5hT+0Z?=
 =?us-ascii?Q?BwfmYEReRg3EF3Gy/gQRW34iyyUJ1RZCgRB3u9adYWcvEBWWXZqtg6yG8t1l?=
 =?us-ascii?Q?37gyxCu1/FRj9gW9fKi9Ur5pM8f5uHz5YhjnuMbRuXDZZaYxYZ2Dg4VD67jr?=
 =?us-ascii?Q?MK7BXvwdOxeV3kwTVoLqRVpz+X48yt06G9Rih/SwZUuhYj3RmHJ1mApCpDWT?=
 =?us-ascii?Q?shzuhqRNWufA7OObyPCMjXC4t25y/lQpN6Vk1B7LU1eT3ubS6JW1Xb2tinhp?=
 =?us-ascii?Q?RocaCaT1gkd3358MzYRgOJhc4O+gWHvIshppD1hwh4vpsMpFSvfaWvhYck2l?=
 =?us-ascii?Q?C/Z8j7sb8gRXJk2tEUNI20FY+Ho7ZlIMR4XtOUm1z/P2Rr9+eL0k+p/oXP6W?=
 =?us-ascii?Q?rZQY2q8QpIBB8QSFKI0M5t57AGEUedpqoDHUOnzbv9DTYJkOHF1Fqp9FtOoi?=
 =?us-ascii?Q?0JZPLDn85i1jGlF2zNILQmK86rEKCC33ml7HHYovaPAv2HaDKXDy586c8o55?=
 =?us-ascii?Q?Ts3UgkkoFRtPm74qeKfEJ7sy5g7MLhSo+H/6ZWdj5QsMcPT8kTanCDLOXHTm?=
 =?us-ascii?Q?0my/GsgECjnnkysKL9Buz7TSvBlEotwfC+atq1+SC6/WCGJg?=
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
X-Exchange-RoutingPolicyChecked: mxDPmln/JwAmcaZLjzETfqbWKJuONPqW+pCn9l0j5hKejiNYsKCe/kUMwAYontugVK7Uha4hl/+sMZ7YzUPkJ89Ajybczkd0q0Ra+IBrkewOjD/HYR+eI/4APtkhcVV3n3j3GaQMiQX3bQGYyTzsqdDg7/uHuKb/9SirYfBb1/ofFpkIlaJ/JyChEFeGV6ZHGeVqWRS8Czg4wUdeunNRgqDyveyrUrE5VplnBIgvE4QnG+DwiyD2xE8OMmjVIJ/sftJ26WUlh7inlqJ8DSMt9YZGJxRouM+ZuuTjrqotcrFAh0PnqGUbxPKgRICTHOHFqGA46oWfYAB5yHqmPOyBGw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB7704.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 04f8232b-4e38-44d6-4950-08df5b50234b
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 08:39:45.7479
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 6Jlo21SovOKBW2A4cWaQv/ZsxkxksK7LscqDusymRtendVAv4mSIUz0V1nMyVzARaOsWku3IOJAV8OQfBttrLw==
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
> Subject: [PATCH v12 3/6] HID: intel-thc-hid: intel-ipts: Receive reports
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
>  .../intel-thc-hid/intel-ipts/ipts-protocol.c  | 211 +++++++++-  .../inte=
l-thc-
> hid/intel-ipts/ipts-protocol.h  |  21 +
>  drivers/hid/intel-thc-hid/intel-ipts/ipts.h   |  59 +++
>  .../hid/intel-thc-hid/intel-ipts/pci-ipts.c   | 392 +++++++++++++++++-
>  4 files changed, 678 insertions(+), 5 deletions(-)
>=20
> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c b/drive=
rs/hid/intel-
> thc-hid/intel-ipts/ipts-protocol.c
> index 59e9ea4ed..2ee43c630 100644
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
> +	if (READ_ONCE(idev->stopping))
> +		return -ESHUTDOWN;
> +	/* A reset is queued or running: the write would only time out. */
> +	if (READ_ONCE(idev->recover_pending) || READ_ONCE(idev-
> >recovering))
> +		return -EAGAIN;
> +	/* No engine to write into: waiting for a reset would not help. */

There are so many comments. You've added comments in many places, but some =
are unnecessary, not just this one. The code is already clear. Comments sho=
uld explain special cases that are not apparent from the code.=20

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
> +	/* One answer per request: a late reply must not overwrite it. */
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
> +	/* Only a frame that arrives while a request is waiting is taken. */
> +	mutex_lock(&idev->feature_lock);
> +	if (!idev->feature_pending ||
> +	    (idev->feature_id && data[0] !=3D idev->feature_id)) {
> +		mutex_unlock(&idev->feature_lock);
> +		return;
> +	}
> +
> +	len =3D min(len, idev->max_rx);
> +	memcpy(idev->feature, data, len);
> +	idev->feature_len =3D len;
> +	WRITE_ONCE(idev->feature_done, true);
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
> +	WRITE_ONCE(idev->stopping, false);
> +	WRITE_ONCE(idev->recover_pending, false);
> +	WRITE_ONCE(idev->recovering, false);
> +	WRITE_ONCE(idev->feature_off, false);
> +
>  	ret =3D thc_interrupt_quiesce(idev->thc, true);
>  	if (ret)
>  		return ret;
> @@ -201,6 +367,16 @@ int thc_ipts_start(struct thc_ipts *idev)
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
> @@ -216,11 +392,40 @@ int thc_ipts_start(struct thc_ipts *idev)
>   */
>  void thc_ipts_stop(struct thc_ipts *idev)  {
> +	/*
> +	 * Refuse requests, then wait for one inside thc_dma_write(): its
> +	 * completion comes through this handler.
> +	 */
> +	WRITE_ONCE(idev->stopping, true);
> +	wake_up(&idev->wq);
> +	mutex_lock(&idev->tx_lock);
> +	mutex_unlock(&idev->tx_lock);
> +
> +	thc_interrupt_enable(idev->thc, false);
> +	synchronize_irq(idev->irq);
> +	cancel_work_sync(&idev->recover_work);
> +
> +	/* A run that was already in flight may have unmasked on its way out. *=
/
> +	thc_interrupt_enable(idev->thc, false);
> +
> +	/* Stop the controller and keep it in reset until the next start. */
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
> +
> +	/* Wait for a handler that may still look at the ring. */
> +	synchronize_irq(idev->irq);
> +	thc_interrupt_enable(idev->thc, false);
>  }
> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.h b/drive=
rs/hid/intel-
> thc-hid/intel-ipts/ipts-protocol.h
> index aff52c0e9..def108d3a 100644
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
> index ed41f3ecb..285d56219 100644
> --- a/drivers/hid/intel-thc-hid/intel-ipts/ipts.h
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts.h
> @@ -3,7 +3,12 @@
>  #define _IPTS_H_
>=20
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
> @@ -28,22 +33,76 @@ struct thc_device;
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
> + * @feature_pending: a feature report was asked for and has not arrived
> + yet
> + * @feature_done: a feature report arrived and has not been consumed
> + yet
> + * @feature_off: a request timed out and no more are taken until the por=
t
> + *	restarts
> + * @feature_lock: protects the feature report buffer and its flags
> + * @wq: waited on for a report descriptor or a feature report
> + * @tx_lock: serialises writes into @tx_frame
> + * @tx_in_flight: a write waits for a completion this handler delivers
> + * @hid: HID device the reports are handed to, once it has been
> + registered
> + * @recover_work: resets the receive engine after a transfer error
>   * @state: how far the port has been brought up, see enum thc_ipts_state
> + * @recover_pending: a reset is wanted, refuse new requests
> + * @recovering: a reset is queued or running, ignore the interrupt
> + * @recover_seq: number of resets that ran, to tell a dropped answer
> + apart
> + * @stopping: the port is being torn down, ignore the interrupt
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
> +	bool			feature_pending;
> +	bool			feature_done;
> +	bool			feature_off;

I am thinking if use a feature_state to replace above three variables is be=
tter.

> +	struct mutex		feature_lock;	/* feature report handshake */
> +	wait_queue_head_t	wq;
> +	struct mutex		tx_lock;	/* transmit frame */
> +	bool			tx_in_flight;	/* completion awaited */
> +	struct hid_device	*hid;
> +	struct work_struct	recover_work;
>  	enum thc_ipts_state	state;
> +	bool			recover_pending;
> +	bool			recovering;
> +	unsigned int		recover_seq;
> +	bool			stopping;

The same as above feature related variables for  recover_pending/ recoverin=
g/ stopping .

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
> index 481a6a082..c45189636 100644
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
>  	{PCI_DEVICE_DATA(INTEL, THC_LKF_PORT1, NULL)}, @@ -34,9 +48,333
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
> +
> +	/* Nothing of ours is pending: the cause belongs to a sharer. */
> +	if (READ_ONCE(idev->state) < THC_IPTS_DMA)
> +		return IRQ_NONE;
> +
> +	/* Level triggered and shared: mask first, or it stays asserted. */
> +	thc_interrupt_enable(idev->thc, false);
> +
> +	/*
> +	 * A reset in flight owns the status registers and acknowledges nothing=
,
> +	 * but the level it is about to clear is ours and stays asserted until
> +	 * the reset has run: claim it here, masked, instead of feeding an
> +	 * unhandled level to the spurious detector.
> +	 */
> +	if (READ_ONCE(idev->recovering))
> +		return IRQ_HANDLED;
> +
> +	/*
> +	 * A teardown still needs this thread: it delivers the completion a
> +	 * pending write holds the bus lock for.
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
> +	if (READ_ONCE(idev->recover_pending))
> +		return;
> +
> +	WRITE_ONCE(idev->recover_pending, true);
> +	schedule_work(&idev->recover_work);
> +	/* A request waiting for the port looks at that flag. */
> +	wake_up(&idev->wq);
> +}
> +
> +/*
> + * The reset waits for the bus lock a pending write holds.
> + */
> +static void thc_ipts_recover(struct work_struct *work) {
> +	struct thc_ipts *idev =3D container_of(work, struct thc_ipts,
> +					     recover_work);
> +
> +	/* A teardown owns the engine now. */
> +	if (READ_ONCE(idev->stopping)) {
> +		WRITE_ONCE(idev->recover_pending, false);
> +		wake_up(&idev->wq);
> +		return;
> +	}
> +
> +	/*
> +	 * A write on the wire needs the interrupt this reset is about to mask:
> +	 * let it finish first.
> +	 */
> +	mutex_lock(&idev->tx_lock);
> +	WRITE_ONCE(idev->recovering, true);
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
> +		/* Nothing left to reset: stay masked and fail with -ENODEV. */
> +		dev_err(idev->dev, "cannot reset the receive engine\n");
> +		WRITE_ONCE(idev->state, THC_IPTS_CONFIG);
> +		WRITE_ONCE(idev->recover_seq, READ_ONCE(idev-
> >recover_seq) + 1);
> +		WRITE_ONCE(idev->recover_pending, false);
> +		WRITE_ONCE(idev->recovering, false);
> +		wake_up(&idev->wq);
> +		return;
> +	}
> +
> +	/* Clear the queued flag before the running one. */
> +	WRITE_ONCE(idev->recover_seq, READ_ONCE(idev->recover_seq) + 1);
> +	WRITE_ONCE(idev->recover_pending, false);
> +	WRITE_ONCE(idev->recovering, false);
> +
> +	/* A request waiting out the reset is looking at that flag. */
> +	wake_up(&idev->wq);
> +
> +	if (!READ_ONCE(idev->stopping))
> +		thc_interrupt_enable(idev->thc, true); }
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
> +		int mask;
> +
> +		/* A reset owns the status registers: acknowledge nothing here.
> */
> +		if (READ_ONCE(idev->recovering))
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
> +			if (!reported && !READ_ONCE(idev->recover_pending)) {
> +				dev_err(idev->dev,
> +					"transfer error, resetting the engine\n");
> +				reported =3D true;
> +			}
> +			/* The teardown has its own reset to wait for. */
> +			if (!READ_ONCE(idev->stopping))
> +				need_recover =3D true;
> +			/*
> +			 * The core stops at the first cause; a completion behind
> +			 * it would time out.
> +			 */
> +			continue;
> +		}
> +
> +		/* A reset is queued or running: read the status, not the ring. */
> +		if (need_recover || READ_ONCE(idev->recover_pending) ||
> +		    READ_ONCE(idev->recovering) ||
> +		    READ_ONCE(idev->stopping))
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
> +	if (!READ_ONCE(idev->recovering) &&
> +	    (READ_ONCE(idev->tx_in_flight) ||
> +	     (!READ_ONCE(idev->recover_pending) &&
> +	      !READ_ONCE(idev->stopping))))
> +		thc_interrupt_enable(idev->thc, true);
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
> @@ -45,7 +383,11 @@ static int thc_ipts_probe(struct pci_dev *pci, const =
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
> @@ -77,9 +419,51 @@ static int thc_ipts_probe(struct pci_dev *pci, const =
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
> @@ -96,6 +480,10 @@ static void thc_ipts_remove(struct pci_dev *pci)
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
