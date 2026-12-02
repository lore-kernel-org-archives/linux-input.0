Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796201015;
	b=Gacb/lxHZ8nDHtgY6N4lV/gjpqgTbE9Ynr2VxWCnvOe4z188JHNFlTfnGV3TT5rdVC87
	 E5BbjYCLSfNR966gLg0+nug4gTjyNMwExTCMkXPodGPQSoNH5/0sFj40yMIVk+7kRUCds
	 8eYVLTMnpr4X6Kw6tJ2nFv1+4RORYeO092lB2gIAUSMO5WrjujQ+m85iYQN44r+z6rtuQ
	 l4uFCTGLyaLQyCR5YzNzfZoEpM8MYi+lBS2wSbN6WFfIn03hoNnIpOsZA9ORKUhdds46C
	 4/puR7W2fw4fX/BD5bC0slaHVld8znxGYsmx7Ebr52sc09fdbwP7H7f82Z+LS/Bc//g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201015;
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
	bh=WxP7y4cz+1R6oM5HlCA929olkVK/Zee+KwwGjorzM8A=;
	b=k4XVIwEirGQxDaokYEoZUFv053j3RsI7L3f49wC2lQ76SiIOJfgysITnMK35tOwI5cQ9
	 FKaPAkd0orxcLX23nhGKn5IhOxWADK768vM9+Hirqv0y2bNb8ASHjBNXQc0dEV6SFL03x
	 9L7BuFdtFzg4nwN0LOEikawC3yaT48MBH8KSHcPZUJJt5CXWw65AjgXSEBlXN6Ct5iBtd
	 bprbw0Re8jf1PrDqUe72/IMi/A9OLHrxIQ9K92WTBEbPhX5jiZs9zt2obHFlhxBrcfzmk
	 aVWzdry/ozg4REa8bFQer1BtaLJKP+Uj5wy/pqrU6fMXSmk0jFoWwwnD1+02ccy1cOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hbpU8WI0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99E8B606A31A;
	Wed,  2 Dec 2026 08:43:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99E8B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hbpU8WI0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796201014; x=1827737014;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=WxP7y4cz+1R6oM5HlCA929olkVK/Zee+KwwGjorzM8A=;
  b=hbpU8WI06bC0F9FYkNriJ4d1RS86O+o8SASi6wbtsS+l2cdbuf5wGaEs
   4fxmXhT6xD9efbyobIVyMXWXS/qqPypbi3TN3j+ktzsirJd4A+bW9CV3V
   /elFq2Mwlae1evlnSYwb1B/USIaXG9+Zv6H1ZGUKlSFhaM2Fpo+WG3BlN
   NuQL+EkuPQS/t9jU3fgglPoNneR3QfuyCwfzF3Igbi/WnoZCxhf+odHsd
   1SSaDaEMAcjOgqLP5SsU+5m+NUuvaB14kVVzIWvqqM/M2SNt69FhMqHgU
   NJGOd2nhNETv3B4yPpcSwBWQvR7k2LftK4U8mLh6LSgXWtEBHlLqZcUKt
   Q==;
X-CSE-ConnectionGUID: 369SAXlKSiq2uZ73SuP2dA==
X-CSE-MsgGUID: pqm+OppdQYW6UNUJ9xS/Iw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5027468"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5027468"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 00:43:33 -0800
X-CSE-ConnectionGUID: CBh46p08SuGNhQG7qNoF2w==
X-CSE-MsgGUID: G6D/ihHCTwaFKFNwr2t9Yg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13269657"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 00:43:33 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 00:43:32 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 00:43:32 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.0) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 00:43:32 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eBfJcLRpXOW8MQ5S/nY24cMAhqKcESiLr5Pkxs9SY6ZmunbCRjOFtZof5t+0dd4BqqutSRI5DeR1lcNUWuQQ3LLSWGoDqEx1CGxjss59mE2Prl0NMIBj5TPoR1zKaxuGesS14Cc5nXx+ybujgZ5P3VrxUtl38MPiVkkoLqX0vVPxb/pdKLiRf6WyZoLD6ZPDBnRQ/1DCB4c6dVpoDWkHyL29qlqAve0n7qYQOaZQGrxfTRNEsGusqKr5RaBqmj/UlGExUEq7MzH8V5Pu2370abFrvrl2W2fiIlUFX8HpaVlaOCEwNzDSSFn5qi40u8X+faYZWWW6pxAy0xcJZb+PVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WxP7y4cz+1R6oM5HlCA929olkVK/Zee+KwwGjorzM8A=;
 b=tLok7/DRVsO4YLrdZzvusLqM04A7UwdBKBti9n6u0hNam1vHkqy83Zyo/rU0VGKPowxlxQzeI+QGDNTqkqXVn0qsI6HMQSHdeJ/d7O4w7tmrRqD4Mh+IEzyaRualawql0eonStOU+giUmKMBTwcjuDpngEZviKFZhwvF5yaOxqWc8gR/HfwrS/SW3J104Q2wKuBxyqxIIvivYaPXdLvVy/S7AuPdOu7g1qrYUkTf1zEDPNyalc9UfyukUoP0Vk/RhE0X58u9mqFX5Tc3mdMn/ssu09jx/g1hdQFFc45Iem9qgHYBhb7USkxhluWHtTCnB97OxslBjmFYuSafH2i9Ww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com (2603:10b6:a03:4e7::5)
 by PH0PR11MB9611.namprd11.prod.outlook.com (2603:10b6:510:3b0::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 08:43:24 +0000
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5]) by SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 08:43:24 +0000
From: "Xu, Even" <even.xu@intel.com>
To: Emfox Zhou <emfox@debian.org>, "Sun, Xinpeng" <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
CC: "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v10 4/6] HID: intel-thc-hid: intel-ipts: add the HID
 device
Thread-Topic: [PATCH v10 4/6] HID: intel-thc-hid: intel-ipts: add the HID
 device
Thread-Index: AQHdfodbe1y7ZGCQzUWInwHnuiKivbdJcfvQ
Date: Wed, 2 Dec 2026 08:43:23 +0000
Message-ID: <SJ0PR11MB770417E1C700F1ABB58A57ECF44C2@SJ0PR11MB7704.namprd11.prod.outlook.com>
References: <cover.1795794049.git.emfox@debian.org>
 <f8529097ea0778363ba902af07f910036f7f5b94.1795794049.git.emfox@debian.org>
In-Reply-To: <f8529097ea0778363ba902af07f910036f7f5b94.1795794049.git.emfox@debian.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB7704:EE_|PH0PR11MB9611:EE_
x-ms-office365-filtering-correlation-id: 3aa35106-dc08-44c9-c7be-08df5050538c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|38070700021|22082099003|18002099003|56012099006|10067099003|261102123227099003|261021130227099003|261028144727099003|261026140227099003|261021133027099003|261021123027099003|261021121427099003|261021135927099003|261026121527099003|261026135527099003|261022113327099003|261022105027099003|261022075727099003|261022115727099003|261026130827099003|261009223027099003|5023799004|11063799006|4143699003|6133799003|3023799007;
x-microsoft-antispam-message-info: 6SDsOG4BkR0Wn2t9Ra08N+OjBwzp9hLCL73qXLAk/UVrMBhLYEYVKT8Q7bOrqnFmsJd3hu4a/vURfFb7chfPfS4i+ARBsGQXa/kaPxAPfjrAKLflpOI4R9BZqePiCA1VjuHbVoKFtSadD9+VlPQVmFqRybU5qfETCa5gjJzEfQXkG6WEYMqeIhylMJ0Ok5Jagc7bWo61+C5laYxSgeSPIbiDs2phFsf3PWifbHy6x2Z9QI0PSV0BsI/D5cjWnvxMoNRGZH66M6Xya3ZCALNkx3wuHmpwegS/0qwLFLFtfjOy1RJu3sLBKVxldFTIOldgodcTLwn8U+qdh2GdSXEDKvyiF8NQwF6U+g4urX1vA257Fmq83UySt1aiVIm0jfMEx5gW9wcNGVA6cP+qGwjPbaxC2vhT6oUkzWJOHEZ/v5DOO6mkpY8DVJ0tDXlfcy9HgM5PVh4NpWJ5Ib8cnX1EXWwWiS+6SYtk9P6lA2Dz7KyXByEJANm0petNRPV5Pd6U95UpSSupjTX1ga7w0x2gemK6eznxcW4DXCH39LkP3sdDbxS2lrvQ8ozCORL/+P4AxZak0o0jHT09PS4PBQDlOhAFlLXJ07RNI0lo171qYNPZIkVvmVFgOZ3tbzba9IVkX6A3H2yRMUNRSeaW03oRrUR8Ic2qXDWLinWvqDaAdsbRe/kRTS3wcJ287yDZ/ZUPlaECHbip0vQCFA3rQMdkCGsVfnO5frvCU4DQz3xcQ3s=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB7704.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(38070700021)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261021130227099003)(261028144727099003)(261026140227099003)(261021133027099003)(261021123027099003)(261021121427099003)(261021135927099003)(261026121527099003)(261026135527099003)(261022113327099003)(261022105027099003)(261022075727099003)(261022115727099003)(261026130827099003)(261009223027099003)(5023799004)(11063799006)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?eHvmPc6A2TwfPQxZgweqB7KZdv2WlZ2oYPhN49iaCdxHF9+dTXp5SpDmxj8X?=
 =?us-ascii?Q?HlIB2N6W5rmYgFekOwEdVzTsfZ0bk0x+5oT5Na4w3FzTNK9tw50FSm/7LtiW?=
 =?us-ascii?Q?yQD1+m2ZcoyfPgHXDlmkJcIsCMNubcHblKMn+gSdvAq9QezaXlvmS7F327Jd?=
 =?us-ascii?Q?lTIXxEMNjU92ioLxrRbPh7mbw5FjpcxCE16leSAOX5YzcYTsiRTygGyclixw?=
 =?us-ascii?Q?hsMq+50JfjrJvq3KQX3P9lAuxDyEmZkWEb1wM9EZnVBwDTzBqzFhRez+SmnM?=
 =?us-ascii?Q?uujeLPcdB0WCu1V0Lh7WxGiAllnPAnpcUIYnUxNkUy4Us1sXcLNFXAwE2RXb?=
 =?us-ascii?Q?MPZZIEV47mst47+Z+3G4BCM2z5pCRyL0sojP/Wo1zgtDb2bBi+pQX+vsuNs8?=
 =?us-ascii?Q?0Ud9gXEX/8PmObZ31A3RpKX9pIfDcpxp54JCw58EY+oMP3OAKD1D8ZSzCY6d?=
 =?us-ascii?Q?6FEFglnYK/+Er9MB4iWxha8f77KuJ55+5jaASTTDYyFcVaqbduA6Hs1JjRfF?=
 =?us-ascii?Q?HSUMdywhhKjnEe8q+Ou6wxaU8u7Z+sFdGQi4Su4WHgmz1uY7yWxj8Y+t43+o?=
 =?us-ascii?Q?Xra1SuEr02PHaMfspnYWRVzpKEJ0KhTPrzWUCyAl4+EP+avC61StF5o9uqFO?=
 =?us-ascii?Q?SBeOgkodaBiog2kseTXpZCjgF3d4AGbI1fyeAyFywSaJLc/QViKAkJPxXiJ7?=
 =?us-ascii?Q?aoFecwBvRWyBEAbnVFM4+NY3SHVt4yxgsAVs0P70206qRZr2hEnjBBoLTcNZ?=
 =?us-ascii?Q?GBK3rUpMUN4Ua6chiAH4oSUggJ6ern2QGr8/6+e4a/8D+XwZw8uEpFGSH55i?=
 =?us-ascii?Q?lY8cGePBEreAYdflAz6u1ERcO4plzPbknyRmWNgcDOV9gBsA3RElwHZvzDXl?=
 =?us-ascii?Q?m1ZY1P5AOXMwdvP8wqNNFm+fQ2sVt0n6/cblnZ+GDGHjI0q/UXNfOeNq2RVr?=
 =?us-ascii?Q?AkoL/9HEkqd2+uOlh7tUujzraBcUZbLqfN1BRJ0HlUcy6ia3vL3HrjnEYs4F?=
 =?us-ascii?Q?6OJELbd7Pl0EIXBM0jOwx92K0HQO71N6bh/fwoVQRRRlc3YREu1/eas9DN/f?=
 =?us-ascii?Q?d/tlqqJfCVSOhnFMIh/PkT03ZCWPA2p1WPpz0eJ/l4JRR1QuCOrn0P9CQyAM?=
 =?us-ascii?Q?aSUKLASr2On6QTOSSSqmRPP6Spj9rPmv0M2nOv2Ol7mX29Y25X+TnEx+Bd69?=
 =?us-ascii?Q?8z9Hg6tk+xGLw4xUOdmHK0F7lHIPiZn6NQ52n7GXkqtK2PrXeonHkKmFlDQs?=
 =?us-ascii?Q?g8zzEznwM7zDQrFAa/kb1qOlabWgBE7+2jIV+h0dhlglBbho3GeebXZJogPW?=
 =?us-ascii?Q?HAN7cZ+QirUaKuBxEmMLOydEz39a2sxImsXnXfrG0ECFV0XTpuh0UNAiCB8P?=
 =?us-ascii?Q?1+j76PHCV0l6P7mn/CN7Ha/Mvwmyiap44VjGT+LPXqLtUeaz6O9lP57x6+zN?=
 =?us-ascii?Q?vDgVrB3nWTEIpQlevproSmubiGxqgcsuRgbi9l/UlNmGpxCAQaB62d27bH5R?=
 =?us-ascii?Q?1FF8ut9pW2nYp1kYdRHeURm6LHHUSYSnVGRw+08TLUtU4GphIEo5BVJs1qXd?=
 =?us-ascii?Q?ykZc3yVr69GuP7GKYbPovBPW6L8KcG7+0Gsz7AqKCnnrzKMoijeYJtZFmnil?=
 =?us-ascii?Q?Vo8ng044aIWhf8yWvGFP7278t6N7/9sA+YV59WE+GaUt9S4D7nN5300EVvNm?=
 =?us-ascii?Q?LFi+O4orPcyfL6ht9kzhZo+6DczAD6m2BWlWEI9i8lWFW9IF?=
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
X-Exchange-RoutingPolicyChecked: BiajIyxxUDOpw7t9uzcxkk4VBbxYTaNO9r0TUE5ORYCOm6yMwm6KNpG4TBvmDmjeuvXHY8Mimq3Hbvbmv3iVIPMrbvlJT8HpGBF8lFvCul1oesJoPPCRSI4eYrjnCHWvGOjZJ8BwrBRnthaIK7D2gOBQzuyEEIGMFKpxthh5KPQbfr8GP9tAnIZTte35sY3NINo0psMnSfmmyCg7V0Fp7uvsa0E5sYEUW38L3epFpMVcuSNyfi2coUkAV9hJJoRq5a70mfh8DJlSPSa0L5zH94rZoXlgjulYg2dMf5nKSJB8UPOk7XXezycuUOL9S4dmzuNssRJM5g/C6UXOcc//8Q==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB7704.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3aa35106-dc08-44c9-c7be-08df5050538c
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 08:43:23.8937
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: GG+Z+St0lHKp+ypC8XxUMyQHMGpqauxAiE3AmS0MrA2IpLhvJPbf9WJKPmrDvL78PAdqQwK/Be37tMLeRTtITA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB9611
X-OriginatorOrg: intel.com



> -----Original Message-----
> From: Emfox Zhou <emfox@debian.org>
> Sent: Friday, November 27, 2026 11:52 PM
> To: Xu, Even <even.xu@intel.com>; Sun, Xinpeng <xinpeng.sun@intel.com>; J=
iri
> Kosina <jikos@kernel.org>; Benjamin Tissoires <bentiss@kernel.org>
> Cc: linux-input@vger.kernel.org; linux-kernel@vger.kernel.org
> Subject: [PATCH v10 4/6] HID: intel-thc-hid: intel-ipts: add the HID devi=
ce
>=20
> Register a HID device and let it own the handshake: the report descriptor=
 is not
> read once at probe and kept, it is asked for over the transport whenever =
the HID
> core parses the device, and feature reports are fetched the same way. Bot=
h need
> a lock that keeps one frame on the wire at a time, a wait queue the answe=
r is
> delivered on, and buffers for the answers. The descriptor is asked for up=
 to six
> times, 300 ms each; a request that finds the port masked by a reset waits=
 for that
> reset instead of spending a try.
>=20
> A feature answer arrives as a frame of its own and carries only the repor=
t ID back,
> which does not tell it from the answer to the next request for the same r=
eport:
> nothing on the wire says which request a frame answers.
> So the request is sent once, and a timeout shuts the channel until the po=
rt is
> started again, the only point where controller and device are known to ag=
ree. A
> reset is counted: an answer it dropped returns -EIO and leaves the channe=
l open,
> because that frame was never left out there. The count is taken after the=
 request
> is written, so a reset that finished before the write is not taken for on=
e that
> dropped this frame.
> Resetting the engine instead would drop a late answer and the frame the r=
eset
> had queued.
>=20
> The state is updated under a lock, so accepting an answer and consuming i=
t are
> one step; it is a mutex, because the answer is copied in the threaded han=
dler and
> can be as large as a receive frame. The waits happen outside
> it: the thread that delivers an answer calls into the HID core on its way=
 and would
> otherwise wait for a lock the waiter holds, and one that sends a request =
from
> there waits for a completion only it can deliver, so the send path refuse=
s that
> thread and serves every other context. A second feature request while one=
 is
> outstanding is refused rather than queued, for that reason and because it=
s answer
> could not be told from the first one's.
>=20
> Requests are refused while a recovery is in flight: the port is masked, s=
o a write
> would wait out its one second timeout holding the bus lock the reset need=
s.
> Teardown refuses new requests, then waits for one already inside
> thc_dma_write(), which needs the interrupt the mask takes away; the mask
> follows that wait, and the line is waited on once more after the buffers =
are gone.
> The transmit lock is not held across synchronize_irq():
> the threaded handler can issue a request of its own from a HID callback.
>=20
> The threaded handler leaves the line open whenever no reset is running,
> teardown included: that very run is what the teardown waits for before it=
 masks,
> and masking here would take away the completion a write already on the wi=
re
> needs, which the teardown then waits for over the bus lock.
>=20
> Input reports go straight to the input layer and the raw stream is availa=
ble
> through hidraw, where decoding belongs: the reports carry a heatmap, and =
turning
> it into contacts needs floating point arithmetic the kernel cannot do. Th=
e
> controller starts streaming once user space asks for it, through a set fe=
ature
> request on report 5.

Highly suspect to refine all the commit message of all your patches.
Your commit message is more like a design doc, not just a commit message.
Design detail can be move into driver document.

>=20
> Signed-off-by: Emfox Zhou <emfox@debian.org>
> ---
>  drivers/hid/intel-thc-hid/Kconfig             |   3 +-
>  drivers/hid/intel-thc-hid/intel-ipts/ipts.c   | 480 +++++++++++++++++-
>  drivers/hid/intel-thc-hid/intel-ipts/ipts.h   |  56 ++
>  .../hid/intel-thc-hid/intel-ipts/pci-ipts.c   |   3 +
>  4 files changed, 519 insertions(+), 23 deletions(-)
>=20
> diff --git a/drivers/hid/intel-thc-hid/Kconfig b/drivers/hid/intel-thc-hi=
d/Kconfig
> index 40e3ce198..1afcc975b 100644
> --- a/drivers/hid/intel-thc-hid/Kconfig
> +++ b/drivers/hid/intel-thc-hid/Kconfig
> @@ -48,7 +48,8 @@ config INTEL_IPTS
>  	  drive the touch controller over plain SPI and carry its reports in a
>  	  private framing. This driver brings such a port up and reads the
>  	  controller's configuration block, which describes the report
> -	  framing.
> +	  framing. It then exposes the reports as a HID device, so that a
> +	  decoder in user space can turn them into input events.
>=20
>  	  Say Y/M here if you have an Intel touch controller that runs in IPTS
>  	  mode. If unsure, say N.
> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts.c b/drivers/hid/in=
tel-thc-
> hid/intel-ipts/ipts.c
> index f5f2cb3d2..506d2f330 100644
> --- a/drivers/hid/intel-thc-hid/intel-ipts/ipts.c
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts.c
> @@ -3,7 +3,9 @@
>   * Transport for THC ports in IPTS mode: plain SPI with a private framin=
g.
>   */
>=20
> +#include <linux/cleanup.h>
>  #include <linux/delay.h>
> +#include <linux/hid.h>
>  #include <linux/interrupt.h>
>  #include <linux/minmax.h>
>  #include <linux/sizes.h>
> @@ -116,8 +118,100 @@ static int thc_ipts_touch_set(struct thc_ipts *idev=
, bool
> enable)
>  				 &touch);
>  }
>=20
> +/*
> + * Frames are built in @idev->tx_frame, so the lock is taken here
> +rather than
> + * by the callers: none of them may hold it across a wait.
> + */
> +static int thc_ipts_send(struct thc_ipts *idev, u32 code, const void *da=
ta,
> +			 size_t len, unsigned int *seq)
> +{
> +	size_t padded =3D round_up(len, 4);
> +	u8 *frame =3D idev->tx_frame;
> +	int ret;
> +
> +	/* The completion of a write is delivered by the threaded handler, so
> +	 * one issued from there would wait out its timeout: refuse it instead,
> +	 * and let the caller retry from its own context. The check is against
> +	 * the thread itself, not a flag it sets: a request from any other
> +	 * context is served while the handler runs.
> +	 */

Also wrong comments format here.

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
> +	ret =3D thc_dma_write(idev->thc, frame, THC_IPTS_TX_HDR_SIZE +
> padded);
> +	/*
> +	 * Taken under this lock, once the frame is on the wire: a reset has to
> +	 * take it before it runs, so a change from here on belongs to one that
> +	 * started after the write and dropped whatever this frame was going to
> +	 * get. Reading it earlier would cover a reset that the frame met on a
> +	 * clean engine, and one that it did not.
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
>  static void thc_ipts_handle_frame(struct thc_ipts *idev, size_t len)  {
> +	const u8 *payload =3D idev->rx_frame + THC_IPTS_RX_HDR_SIZE;
>  	size_t capacity =3D idev->max_rx - THC_IPTS_RX_HDR_SIZE;
>  	u32 code, size;
>=20
> @@ -126,11 +220,31 @@ static void thc_ipts_handle_frame(struct thc_ipts
> *idev, size_t len)
>=20
>  	code =3D get_unaligned_le32(idev->rx_frame);
>  	/* The header may claim more than what actually arrived. */
> -	size =3D min_t(u32, get_unaligned_le32(idev->rx_frame + 4),
> -		     capacity);
> +	size =3D min_t(u32, get_unaligned_le32(idev->rx_frame + 4), capacity);
>  	size =3D min_t(u32, size, len - THC_IPTS_RX_HDR_SIZE);
>=20
> -	dev_dbg(idev->dev, "frame code %u, %u bytes\n", code, size);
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
>  }
>=20
>  static void thc_ipts_dma_stop(struct thc_ipts *idev) @@ -183,9 +297,19 @=
@
> static int thc_ipts_dma_start(struct thc_ipts *idev)
>  	 */
>  	ret =3D thc_ipts_resize(idev, &idev->rx_frame, &idev->buf_rx,
>  			      round_up(idev->max_rx, SZ_4K));
> +	if (!ret)
> +		ret =3D thc_ipts_resize(idev, &idev->tx_frame, &idev->buf_tx,
> +				      round_up(idev->max_tx, 4));
> +	if (!ret)
> +		ret =3D thc_ipts_resize(idev, &idev->desc, &idev->buf_desc,
> +				      idev->max_rx);
> +	if (!ret)
> +		ret =3D thc_ipts_resize(idev, &idev->feature, &idev->buf_feat,
> +				      idev->max_rx);

Why all buffers are need to be resized?

>  	if (ret)
>  		return ret;
>=20
> +	/* Only RXDMA2 (in) and TXDMA (out) are used; the other two stay 0. */
>  	ret =3D thc_dma_set_max_packet_sizes(idev->thc, 0, idev->max_rx,
>  					   idev->max_tx, 0);
>  	if (ret)
> @@ -263,6 +387,8 @@ static void thc_ipts_request_recover(struct thc_ipts
> *idev)
>=20
>  	WRITE_ONCE(idev->recover_pending, true);
>  	schedule_work(&idev->recover_work);
> +	/* A request waiting for the port looks at that flag. */
> +	wake_up(&idev->wq);
>  }
>=20
>  /*
> @@ -274,6 +400,15 @@ void thc_ipts_recover(struct work_struct *work)
>  	struct thc_ipts *idev =3D container_of(work, struct thc_ipts,
>  					     recover_work);
>=20
> +	/*
> +	 * A write that is already on the wire holds this lock and needs the
> +	 * interrupt that the mask below takes away: let it finish first, or it
> +	 * times out over the bus lock the reset is waiting for.
> +	 */
> +	mutex_lock(&idev->tx_lock);
> +	WRITE_ONCE(idev->recovering, true);
> +	mutex_unlock(&idev->tx_lock);
> +
>  	/*
>  	 * From here the status registers belong to the reset: the threaded
>  	 * handler must not acknowledge a frame it is not going to read, or the
> @@ -281,7 +416,6 @@ void thc_ipts_recover(struct work_struct *work)
>  	 * is only a snapshot to a run that is already inside, so the mask and
>  	 * the wait below are what keeps that run out.
>  	 */
> -	WRITE_ONCE(idev->recovering, true);
>  	thc_interrupt_enable(idev->thc, false);
>  	synchronize_irq(idev->irq);
>  	/* A run that unmasked just before synchronize_irq() returned leaves
> @@ -299,6 +433,7 @@ void thc_ipts_recover(struct work_struct *work)
>  		WRITE_ONCE(idev->recover_seq, READ_ONCE(idev-
> >recover_seq) + 1);
>  		WRITE_ONCE(idev->recover_pending, false);
>  		WRITE_ONCE(idev->recovering, false);
> +		wake_up(&idev->wq);
>  		return;
>  	}
>=20
> @@ -309,6 +444,10 @@ void thc_ipts_recover(struct work_struct *work)
>  	WRITE_ONCE(idev->recover_seq, READ_ONCE(idev->recover_seq) + 1);
>  	WRITE_ONCE(idev->recover_pending, false);
>  	WRITE_ONCE(idev->recovering, false);
> +
> +	/* A request waiting out the reset is looking at that flag. */
> +	wake_up(&idev->wq);
> +
>  	if (!READ_ONCE(idev->stopping))
>  		thc_interrupt_enable(idev->thc, true);  } @@ -354,10 +493,10
> @@ irqreturn_t thc_ipts_thread(int irq, void *data)
>=20
>  		ret =3D IRQ_HANDLED;
>  		if (mask & (BIT(THC_FATAL_ERR_INT) |
> BIT(THC_TXN_ERR_INT))) {
> -			/* An overrun raises this for every frame until the
> -			 * reset takes the port: report the first one only.
> +			/* An overrun raises this until the reset takes the
> +			 * port: report the first one only.
>  			 */
> -			if (!reported) {
> +			if (!reported && !READ_ONCE(idev->recover_pending)) {
>  				dev_err(idev->dev,
>  					"transfer error, resetting the engine\n");
>  				reported =3D true;
> @@ -383,24 +522,294 @@ irqreturn_t thc_ipts_thread(int irq, void *data)
>  			need_recover =3D true;
>  	}
>=20
> -	/* The work item resets the engine and unmasks again; a frame read
> -	 * meanwhile would corrupt the ring.
> +	/*
> +	 * The work item resets the engine in its own time; a frame read
> +	 * meanwhile would corrupt the ring, so only queue the reset.
>  	 */
> -	if (need_recover) {
> +	if (need_recover)
>  		thc_ipts_request_recover(idev);
> -		return IRQ_HANDLED;
> -	}
>=20
> -	/* A reset unmasks when it is done and a teardown masks on its own, so
> -	 * the line only stays open here while neither runs: a write already
> -	 * on the wire needs the completion this handler delivers.
> +	/*
> +	 * A reset unmasks when it is done, and a teardown masks on its own
> +	 * after waiting for this very run. Leaving the line open here is what
> +	 * a write already on the wire needs: this handler is where its
> +	 * completion is delivered, and masking it away would make that write
> +	 * time out over the bus lock the teardown is waiting for.
>  	 */
> -	if (!READ_ONCE(idev->recovering) && !READ_ONCE(idev->stopping))
> +	if (!READ_ONCE(idev->recovering) && !READ_ONCE(idev-
> >recover_pending))
>  		thc_interrupt_enable(idev->thc, true);
>=20
>  	return ret;
>  }
>=20
> +/* No reset is queued or running, and the port is not going away. */
> +static bool thc_ipts_idle(const struct thc_ipts *idev) {
> +	return !READ_ONCE(idev->recover_pending) &&
> +	       !READ_ONCE(idev->recovering) &&
> +	       !READ_ONCE(idev->stopping);
> +}
> +
> +static int thc_ipts_hid_parse(struct hid_device *hdev) {
> +	struct thc_ipts *idev =3D hdev->driver_data;
> +	unsigned long timeout =3D
> msecs_to_jiffies(THC_IPTS_REQ_TIMEOUT_MS);
> +	u64 zero =3D 0;
> +	unsigned int retries =3D 0;
> +	int ret;
> +	int try =3D 0;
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
> +		 * -EAGAIN is our own reset refusing the request. -ETIMEDOUT is
> +		 * a write that was already on the wire when one started: its
> +		 * completion went away with the mask. Both are worth another
> +		 * try, a descriptor request carries nothing a late answer could
> +		 * spoil.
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
> +/* A feature report comes back as a frame of its own: the request
> +waits. */ static int thc_ipts_get_feature(struct thc_ipts *idev, unsigne=
d char
> reportnum,
> +				u8 *buf, size_t len)
> +{
> +	unsigned long timeout =3D
> msecs_to_jiffies(THC_IPTS_REQ_TIMEOUT_MS);
> +	/* Given by the send below, which only a frame that went out gets. */
> +	unsigned int seq =3D 0;
> +	int ret;
> +
> +	/*
> +	 * One request at a time, and the wait below happens without a lock: a
> +	 * request issued from a HID callback in the handler thread would be
> +	 * waiting for an answer only that very thread can deliver. The gate is
> +	 * released by whoever takes the answer, not by the frame that brings
> +	 * it, or a second request could be answered into this one's buffer.
> +	 */
> +	mutex_lock(&idev->feature_lock);
> +
> +	/* The frame carries only the report ID, so a late answer cannot be
> +	 * told from the next one's: after a timeout the channel stays shut.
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
> +	/* A refusal happens before anything is written, so the channel stays
> +	 * open for it; a timeout is a different matter, see below.
> +	 */
> +	ret =3D thc_ipts_send(idev, THC_IPTS_TX_GET_FEATURE, &reportnum, 1,
> &seq);
> +	if (ret) {
> +		mutex_lock(&idev->feature_lock);
> +		idev->feature_pending =3D false;
> +
> +		/* The start bit was written before the wait, so the frame may
> +		 * well be on the wire: its answer cannot be told from the next
> +		 * request's one.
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
> +
> +	mutex_lock(&idev->feature_lock);
> +	/* An answer that landed while the wait was expiring counts too. */
> +	if (!idev->feature_done) {
> +		/* A reset discards what the engines had queued, so an answer
> +		 * that was on its way is gone and cannot be waited for.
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
> +		/* Only a timeout leaves a frame out there: after a reset the
> +		 * answer was dropped and the channel is still in step.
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
> +	/* raw_request returns the byte count, which hidraw forwards. */
> +	return (int)len;
> +}
> +
> +/* The HID core calls these unconditionally; nothing to do in this
> +mode. */ static int thc_ipts_hid_start(struct hid_device *hdev) {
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
> +static void thc_ipts_hid_remove(struct thc_ipts *idev) {
> +	if (!READ_ONCE(idev->hid))
> +		return;
> +
> +	hid_destroy_device(idev->hid);
> +	WRITE_ONCE(idev->hid, NULL);
> +}
> +
> +static int thc_ipts_hid_add(struct thc_ipts *idev) {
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
> +
>  /**
>   * thc_ipts_port_start - bring one port up
>   * @idev: port to start
> @@ -412,7 +821,9 @@ int thc_ipts_port_start(struct thc_ipts *idev)
>  	int ret;
>=20
>  	WRITE_ONCE(idev->stopping, false);
> +	WRITE_ONCE(idev->recover_pending, false);
>  	WRITE_ONCE(idev->recovering, false);
> +	WRITE_ONCE(idev->feature_off, false);
>=20
>  	ret =3D thc_interrupt_quiesce(idev->thc, true);
>  	if (ret)
> @@ -506,6 +917,11 @@ int thc_ipts_port_start(struct thc_ipts *idev)
>=20
>  	thc_interrupt_enable(idev->thc, true);
>=20
> +	ret =3D thc_ipts_hid_add(idev);
> +	if (ret)
> +		return ret;
> +	WRITE_ONCE(idev->state, THC_IPTS_UP);
> +
>  	return 0;
>  }
>=20
> @@ -515,26 +931,46 @@ int thc_ipts_port_start(struct thc_ipts *idev)
>   */
>  void thc_ipts_port_stop(struct thc_ipts *idev)  {
> -	/*
> -	 * Mask the line, then wait for a handler that may be holding a
> -	 * frame for the HID device which is about to go away.
> +	/* Refuse new requests first, then wait for one that is already inside
> +	 * thc_dma_write(): the completion it waits for comes through the
> +	 * handler this teardown is about to mask. The lock is not held across
> +	 * synchronize_irq(), because the threaded handler can issue a request
> +	 * of its own from a HID callback.
>  	 */
>  	WRITE_ONCE(idev->stopping, true);
> +	wake_up(&idev->wq);
> +	mutex_lock(&idev->tx_lock);
> +	mutex_unlock(&idev->tx_lock);
> +
>  	thc_interrupt_enable(idev->thc, false);
>  	synchronize_irq(idev->irq);
>  	cancel_work_sync(&idev->recover_work);
>=20
> -	/* A handler that read ->stopping early may have unmasked. */
> +	/* A run that was already in flight may have unmasked on its way out.
> +*/
>  	thc_interrupt_enable(idev->thc, false);
>=20
> -	/* Stop the controller before the buffers it writes into go away. */
> +	/* Stop the controller before its buffers go away. */
>  	if (READ_ONCE(idev->state) >=3D THC_IPTS_CONFIG)
>  		thc_ipts_touch_set(idev, false);
>=20
>  	/* Forced: the bit may read as clear and still need the command. */
>  	thc_port_reset_hold(idev->thc);
> -	thc_interrupt_quiesce(idev->thc, true);
>=20
> +	/* The buffers are not devm-managed, so releasing them is the only way
> +	 * back: do it even when the engine did not acknowledge the stop, and
> +	 * let thc_dma_unconfigure() clear the start bits on its way out.
> +	 */
> +	if (thc_interrupt_quiesce(idev->thc, true))
> +		dev_warn(idev->dev, "engine did not stop, releasing anyway\n");
>  	thc_ipts_dma_stop(idev);
>  	WRITE_ONCE(idev->state, THC_IPTS_DOWN);
> +
> +	/* ->state drops below THC_IPTS_DMA before the buffers are released,
> +	 * and a handler woken before that still looks at the ring: wait for
> +	 * it once more, then mask what it may have left open.
> +	 */
> +	synchronize_irq(idev->irq);
> +	thc_interrupt_enable(idev->thc, false);
> +
> +	thc_ipts_hid_remove(idev);
>  }

Does put all operations into one ipts.c file is correct?
It contents all IPTS protocol operation and HID callback functions. It will=
 let ipts.c bigger and bigger.
You can reference to quickspi/quicki2c driver to split ipts.h file into ipt=
s_hid.c and ipts_protocol.c

> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts.h b/drivers/hid/in=
tel-thc-
> hid/intel-ipts/ipts.h
> index d5b6e6316..75153d694 100644
> --- a/drivers/hid/intel-thc-hid/intel-ipts/ipts.h
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts.h
> @@ -6,8 +6,11 @@
>  #include <linux/bits.h>
>  #include <linux/build_bug.h>
>  #include <linux/device.h>
> +#include <linux/hid.h>
>  #include <linux/interrupt.h>
> +#include <linux/mutex.h>
>  #include <linux/sched.h>
> +#include <linux/spinlock.h>
>  #include <linux/types.h>
>  #include <linux/wait.h>
>=20
> @@ -40,6 +43,13 @@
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
 @@ -94,6
> +104,17 @@ static_assert(offsetof(struct thc_ipts_cfg, device_id) =3D=3D =
0x14);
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
>   * @THC_IPTS_DOWN: no controller, no buffers, no HID device @@ -125,7
> +146,25 @@ enum thc_ipts_state {
>   * @max_rx: largest frame the controller may send, in bytes
>   * @max_tx: largest frame the driver may send, in bytes
>   * @buf_rx: allocated size of @rx_frame
> + * @buf_tx: allocated size of @tx_frame
> + * @buf_desc: allocated size of @desc
> + * @buf_feat: allocated size of @feature
>   * @rx_frame: buffer for one received frame, including its header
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
> + * @hid: HID device the reports are handed to, once it has been
> + registered
>   * @recover_work: resets the receive engine after a transfer error
>   * @state: how far the port has been brought up, see enum thc_ipts_state
>   * @recover_pending: a reset is wanted, refuse new requests @@ -144,7
> +183,24 @@ struct thc_ipts {
>  	size_t			max_rx;
>  	size_t			max_tx;
>  	size_t			buf_rx;
> +	size_t			buf_tx;
> +	size_t			buf_desc;
> +	size_t			buf_feat;
>  	u8			*rx_frame;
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
> +	struct mutex		feature_lock;	/* feature report handshake */
> +	wait_queue_head_t	wq;
> +	struct mutex		tx_lock;	/* transmit frame */
> +	struct hid_device	*hid;
>  	struct work_struct	recover_work;
>  	enum thc_ipts_state	state;
>  	bool			recover_pending;
> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c b/drivers/hi=
d/intel-thc-
> hid/intel-ipts/pci-ipts.c
> index d3c06b09a..d147ebca1 100644
> --- a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
> @@ -46,6 +46,9 @@ static int thc_ipts_probe(struct pci_dev *pci, const st=
ruct
> pci_device_id *id)
>  		return -ENOMEM;
>=20
>  	idev->dev =3D &pci->dev;
> +	mutex_init(&idev->tx_lock);
> +	mutex_init(&idev->feature_lock);
> +	init_waitqueue_head(&idev->wq);
>  	pci_set_drvdata(pci, idev);
>  	INIT_WORK(&idev->recover_work, thc_ipts_recover);
>=20
