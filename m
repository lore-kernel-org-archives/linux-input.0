Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797410384;
	b=WqDF5dSVQiOnWFGv4O9roGraZ8LXPHNIHN+LjbvO6jX5tFQbUrbsdodU9063C/CVmenM
	 xLDyfevkHLdTh7Xp8CdaiPeMajYsry7nMmf1mSx17mG9Qqa9hbETd+8RCXhV5vzqI04CL
	 6396Ml4b+K6SdnWYakyHKI3iUvxnW2zWLoeGaF09OJgea/LAYBdvksnST8zkqKO7i7oO/
	 4xo3cgS+LyUSD70f71KkccLQJRnHyl8iI839wbBz4Pp3Rl7jhke8+RZeHJrp+2J3hCwNq
	 hpyjvuUJvPkI3BP4LxHfG9jG4cXwbmOd8EzJTW9Cy+8+fmHCt+z2G0qVT5ewonY3PPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410384;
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
	bh=NOKP7PF6GfGFbQU3qqh3XvsKjPft9Zvp55CPvTIiKHY=;
	b=mnpCV64IVc94Eau+HevEvW3zBsG7v6Pvq57xnLOLMwrfEO6Qj0RbYMLGMNyKouzNDC9Q
	 enYqEd4RzmVO4BXcYKrb7FaoG/5WSOLc+Vbtwpe7vUJIJxtpr4txxUe8MUO4wwyMvYdRA
	 TzBEr7C61MpogP2Y/vwJIulOVojEgNPKgwAlUd9mUhhRNVbZA16jBhlo9NUZNMJ2r/ZLh
	 7/So170wKCKOCQWUYLgKGntxfJiWR+te7OVwqWcFf7nsJnL4eCxeQghS8+DhsjvdIscdK
	 4UTGmMPS7zLuitdZQP5kIUgiwNfi2wYTpgyBTrUU+i1w5aQG5QJZW6nchzHrDN21tnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YqekduKw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04C3F606A31F;
	Wed, 16 Dec 2026 08:39:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04C3F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YqekduKw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797410384; x=1828946384;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=NOKP7PF6GfGFbQU3qqh3XvsKjPft9Zvp55CPvTIiKHY=;
  b=YqekduKw7SYwJh0JXeYIYNI0JH+M+sI1JvWVoUWSaydpuk5boMOl+puV
   csja2xo0pE6AyjDMESTQym+5+oVNePoU8xriON5le/92DAwkOgTZaeNWk
   4He3YJg83OQwmdWBehGy7I9mGW82iMtE/i5EijvOI7P1qZtraRRetfUi7
   xm7+RNyue1IX6gd8tUJxoeKBqK0LS3qdnL1gngQj8unZHGhPXIDg0w0BT
   zYEtn/l+VNe2WGY75A0r1Cb6qlwpgMb9rACUX4CGHzQHjPyS0C8fKIGNU
   b0Q91uelrItu2g9Y3jWsWEz51EPdds0S6zUyq1JEXR4iDhtDhzRGqZfZK
   w==;
X-CSE-ConnectionGUID: evFdsUvtT+ucPHmzT4qmTQ==
X-CSE-MsgGUID: 8u1oqw3uQz2YVIZ93KZvlQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6488765"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6488765"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 00:39:43 -0800
X-CSE-ConnectionGUID: Q1BsmliVTwK5RheT31tiSQ==
X-CSE-MsgGUID: paYd9h1iS8qus65ySnbuUQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="8804349"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 00:39:43 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 00:39:42 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 00:39:42 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.39)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 00:39:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WgVMoBc8g8WJYGrDa2JBFVDRWH63Lmg+/fl4aUmUiPR2a+IJXiEg2PjjvvJdTqT2L28bOtwacCASHza9mJWjxtRJEJj3QiBqLcpvoeJEUYDmkhboAo3SlTMbbFp3LjAL6AgQxZ5cx/a5qa7MXOZdzunRORFgpzLazUWu7qFMf+e0pic+vfcr0pb75pW0cRVPl/r3dVsY6S+HCB7vLydumDRfZmnBUb4I1+3p6EfK9BASrAsb0GRbGOX3qAYN0kL3B1xb2MZDf2B6MTzCC0+WaW+K3PVG8fd5f7JwKfRTIAs4WJHtowPZaW7kcoVyTr+PW7AxU83OIHLQeicwox8tKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NOKP7PF6GfGFbQU3qqh3XvsKjPft9Zvp55CPvTIiKHY=;
 b=bC0rpRxGyQHiBwbcinUvt4xiPrkhV29yoCECzac/BYzY7ZBjoPld2VYrxUIUxE25kZv1bo4DkozCRRWhKoOy1wgGrRa8h5yl0mi6WSRRGVVyLs9EbJjJm/lMOwbbmhKckQn7l8RRQeLqV7EmiftGEdrqSrJmTl+6bE4Kj6lIdGqsTRmmI0Lr2uEW6SrAMm4L+Zwoi+TO17GESvpkrg9mzeZR/LVHt5O3oMlQvfiFDniTaESV2xOgxCaleeHegN+mqzujlkxHfNW2fnFkSc0Z3SIXVjoZzXJfFVgRkRw5G15Eb+cpCkoKjsa5exv7ARgVfoORUer1RFt42OqzULpClg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com (2603:10b6:a03:4e7::5)
 by CY8PR11MB6841.namprd11.prod.outlook.com (2603:10b6:930:62::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 08:39:38 +0000
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5]) by SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5%6]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 08:39:38 +0000
From: "Xu, Even" <even.xu@intel.com>
To: Emfox Zhou <emfox@debian.org>, "Sun, Xinpeng" <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
CC: "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>
Subject: RE: [PATCH v12 2/6] HID: intel-thc-hid: intel-ipts: Add the IPTS
 driver framework
Thread-Topic: [PATCH v12 2/6] HID: intel-thc-hid: intel-ipts: Add the IPTS
 driver framework
Thread-Index: AQHdiVCFsqEuv+0Jc06n4ffqdVgiOrdfVj7A
Date: Wed, 16 Dec 2026 08:39:38 +0000
Message-ID: <SJ0PR11MB770404C83BFB1C5D7DF27ED0F45E2@SJ0PR11MB7704.namprd11.prod.outlook.com>
References: <cover.1796968819.git.emfox@debian.org>
 <20261211091726.724817-2-emfox@debian.org>
In-Reply-To: <20261211091726.724817-2-emfox@debian.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB7704:EE_|CY8PR11MB6841:EE_
x-ms-office365-filtering-correlation-id: 21f93bbc-cdff-4352-4777-08df5b501f20
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|38070700021|10067099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|261009223327099003|261009221727099003|261009221227099003|261009220027099003|6133799003|4143699003|5023799004|11063799006|56012099006|3023799007;
x-microsoft-antispam-message-info: putn0pSovO9aAB0Fwo8uhV/+X5w3bg5T8XLMWiTBWlwWVCm5JFTsBXQDwWR1bsOWGvGIcfTqWks1IUZ3DXthTsmR3BQLCBfAgIwpFOSOQBh8pmlPJTHIa2Swk1M1xmsmnw+1uXrBGoFSCSVg3cC03ckduygonZgthnlVfIifgTPlTHMaH3t1jXwkw2Spsdp8MnXVe0JMaokkLPydCqoT/a8+8NG99cNLN3LlWZ6iaUepS1YQGoZElJW/HaOJIqLzJAJXsaHQJf7Cl3r5F2kUdnWxY8F+iCakEsgrCOQkarw30HrZGNpr9YDvwJhwQpWullmCf1Yx93OVAuNlh19zRTqEDImFnEhO89/9k9e9/K1rUo3QFIfN0U3SRlVvnzqn1pEsspYr+atlLi0gqxNTXdkFVnFPw2Ph1ZYS8mjOSpNbWG08kfMMP+frslED3Ez1N8ClA3Q+1tiqT9YUa41Lpxi0P8w3KZUBMbea3qjIG/yzJRvuY0YMqIqpuuluFMfmyc/UrzGeqU113fihpFjbLnG33l07Wng134W5CAcWt7isg+JTk9LpgkN3lPMmC2+ca8kkEqWBHyG7QunR8iJnYf1sQl+gucluE07GxacciHSwVSuo6fO7JzYCVW4g6WmzzCrJl8UQBMXlJ0wKlenZI+ekDSDIhhWRhvkEhMZLj5d4Z8Y6pUZSZJ23/fm68yBxbtCo2BMRzjYDjrMA34N/i392tj2OBODy0L57VV8aWMg=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB7704.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(261009223327099003)(261009221727099003)(261009221227099003)(261009220027099003)(6133799003)(4143699003)(5023799004)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?hJep8MqWik7i2c+VxKOO0UeAB8yP1V9egvrk8yj+jjnLqP2Nq+Z3itnA+7uG?=
 =?us-ascii?Q?rAWsP+7cvK9P4ZQw5t6TnTFIttHwWMozAKGiiba7qTDW54pG7QGpeFSRqMtN?=
 =?us-ascii?Q?D63eQzBCLAjbB75WtGIj5/Wr3jIFfhRW4R4vMBX9FEQdVnqajGWa36wlUJ1g?=
 =?us-ascii?Q?J2aVmtUmyQS2KXj3wdYLL9Nmn17cgscsa9DBRhdPnWanOHGZJdiXHB8NREQS?=
 =?us-ascii?Q?s84ZxDJyUeb2fjTWfIXEelcJABH0pStreZNiqedmFnKJB1JRxBJxaE3gVfgU?=
 =?us-ascii?Q?f1smbfeeUbxXK/Snwxf4GbwHaPn58v5o0pdQ2I2tR6gp3cRZclM6vDSgIJmv?=
 =?us-ascii?Q?dECF3BsDQ5lIJn7tIEYVBSYxx++q2Z8fRQugdslNuYeXM8v0A6S/vG0mTb5r?=
 =?us-ascii?Q?cDdfwhoLNu8tTfGzWEQWCsw+7spKtU0JYGMd++UnaXgPwyV+Jop4urQQDof7?=
 =?us-ascii?Q?5nFgsL6xY31NGJEtQboJVxRChFwIPNSz3K7tCGj3sMCazavEZnAtfnxp24b6?=
 =?us-ascii?Q?lR3ureVRz+SRCVqV9Jdy9evoW/TvmzOKbUrpmZVOGLeWLh9Hp0klGjC/b+v6?=
 =?us-ascii?Q?xXCQSDQIX3v93adbRZix+jjL+nf4cAseeedlu/ahYu9SHZ+T7X+mH24EMZ9H?=
 =?us-ascii?Q?HQPgmrqAIFp23uF3f1XoYSPRWh+eUITUi22uAgUpy8q7FUcmILovXpqeq0kV?=
 =?us-ascii?Q?Mf6EOhlL/MTNTj40wamrmrCyAGFLzJ+XiNhk/KpPu6DTkFEnYfVOmZri3PAF?=
 =?us-ascii?Q?zTkLOCw88Kclona9g4IYIT5lJ076QgPcLvQfpdiTyhqD4mjy88uJTu+GPha4?=
 =?us-ascii?Q?tnlBuIKv4+hvfx6dE0+oOq2kxVoWyK/6MCTD6ieM53CAw+A7vZWKx2sfLGxS?=
 =?us-ascii?Q?1GyMEqLK/OyNqveSpYdmdNnq8bomrun0IdXQ5pjlaJfgzDxu57YTwQY4UnVi?=
 =?us-ascii?Q?pm5Tmm0aSx+m8wkcjA81f+Ea7VMiicqk6TBcAbzG5JodlpmmS6nPUTVMn3GF?=
 =?us-ascii?Q?rV7sXL0K19In6skPL5c5x0wU0Batr9b2oob2T6ZXCF+nQIVjGig0NuNod/L7?=
 =?us-ascii?Q?RBYgrQ2siY6n14DsbCjjSBNAfnejRnYBt+VJmxdaqLicxZqa6lXv5gTdKfZH?=
 =?us-ascii?Q?mGOcA13i9HXxtnX003uOZ5DKPQipE4uKVE2S0HSmWi2lnMzRpqpcKPLOlxdr?=
 =?us-ascii?Q?zwrZcvsBNwpDK1n108xJNqivCd5H9A6JHrgbtuY4LgPYmgIsQb3l2fEJ0xhg?=
 =?us-ascii?Q?O+WzlnXoSWZK/YwERkmezJdE0EU8a76BxtdwgWiddNA7gTblcXKdHScVMntw?=
 =?us-ascii?Q?ErasgNmGjZPQ+/0HVvt56XbZ0z9I/FL1vh0hsBCJc7XmDrNaqmUciVfWeGpM?=
 =?us-ascii?Q?UqaNXXlirKPv+TpANe/P6x8G2uNHFrQr+RBRVFe7wI1QRmNNG/CV8RBPlPq6?=
 =?us-ascii?Q?X7/HcWCbAR5wRpEFmLfb/gYVax40kjyAxnbrX9XFN5gvTaRs6Mz0H39bDecq?=
 =?us-ascii?Q?N+P8GUIHxS0h38pxh3yuzsUOn7wIizvRjUOVvxC4z7R+PoUAcoXj0T7zM/zK?=
 =?us-ascii?Q?K1wRx1NFkSKfufeOta6nh2iSnin5bPKtuO5FRcBPRBsiFNKw2j7z5bTm5bWc?=
 =?us-ascii?Q?2ATBi4bMcu8kp5Ezmww1S3Hr0jRwfJmj2QTkNcYvpbqizgxRVqfY5xQPFoWz?=
 =?us-ascii?Q?opZA/DOTdJjbiIpQfBvHj+oDmK1nQqnTsGNq0BXTPjfAdA/W?=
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
X-Exchange-RoutingPolicyChecked: f2wY4s/G/VFSOuvs44iYDKUdxE88gn6oLfwlW+A0tgigW+gtIM7hqocywrSu4rWiJSZYYWvzSPbeAFnbDpvSO+YVMnaDVc5Dhq6qtvCIMk+G3gZgVHcLoELGsRi2TlOa3PP+yDkSgvUqZ5nFH/6Yn/bSEZF0ZHIp0ZdXiYH0GK7i/WxqISYscTl4GDMy48l0Ve/wj8Z0ctN/6h0B1ThGIoTPb8X0F0MS4oZDI9TdG+YWVsRkknwV85eNrvHVWxe+0fN3MrDQNzK2tmWMUHgcPbTIHeqepuo5dG4IG/Ii9GLCIjfdKU/rfLLpp6r9xOdZJuTgMQFZgLgmUyGsD/zk7w==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB7704.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 21f93bbc-cdff-4352-4777-08df5b501f20
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 08:39:38.7201
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: JtbQ8otwagmtWVmdfduBFqH8awaAwcZ+2gQgnSVQhbkH8gwj4LFn5hgp0qv9hX1JmTTOubC/DKVx3Hdeq6tF+g==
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
> Subject: [PATCH v12 2/6] HID: intel-thc-hid: intel-ipts: Add the IPTS dri=
ver
> framework
>=20
> Add the IPTS port driver: match the THC PCI functions, bring the port up =
(select
> the SPI port, reset the controller, read its configuration block over PIO=
, apply the
> SPI timing it reports, enable the touch engine) and tear it down again, h=
olding the
> controller in reset.
>=20
> Signed-off-by: Emfox Zhou <emfox@debian.org>
> ---
>  drivers/hid/intel-thc-hid/Kconfig             |  13 +
>  drivers/hid/intel-thc-hid/Makefile            |   4 +
>  .../intel-thc-hid/intel-ipts/ipts-protocol.c  | 226 ++++++++++++++++++  =
.../intel-
> thc-hid/intel-ipts/ipts-protocol.h  | 101 ++++++++
>  drivers/hid/intel-thc-hid/intel-ipts/ipts.h   |  49 ++++
>  .../hid/intel-thc-hid/intel-ipts/pci-ipts.c   | 124 ++++++++++
>  6 files changed, 517 insertions(+)
>  create mode 100644 drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
>  create mode 100644 drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.h
>  create mode 100644 drivers/hid/intel-thc-hid/intel-ipts/ipts.h
>  create mode 100644 drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
>=20
> diff --git a/drivers/hid/intel-thc-hid/Kconfig b/drivers/hid/intel-thc-hi=
d/Kconfig
> index 9d74e53b8..40e3ce198 100644
> --- a/drivers/hid/intel-thc-hid/Kconfig
> +++ b/drivers/hid/intel-thc-hid/Kconfig
> @@ -40,4 +40,17 @@ config INTEL_QUICKI2C
>=20
>  	  Say Y/M here if you want to support Intel QuickI2C. If unsure, say N.
>=20
> +config INTEL_IPTS
> +	tristate "Intel Touch Host Controller IPTS mode"
> +	depends on INTEL_THC_HID
> +	help
> +	  Support for THC ports in IPTS mode. Instead of HIDSPI these ports
> +	  drive the touch controller over plain SPI and carry its reports in a
> +	  private framing. This driver brings such a port up and reads the
> +	  controller's configuration block, which describes the report
> +	  framing.
> +
> +	  Say Y/M here if you have an Intel touch controller that runs in IPTS
> +	  mode. If unsure, say N.
> +
>  endmenu
> diff --git a/drivers/hid/intel-thc-hid/Makefile b/drivers/hid/intel-thc-h=
id/Makefile
> index f1182253b..a3d6f8b18 100644
> --- a/drivers/hid/intel-thc-hid/Makefile
> +++ b/drivers/hid/intel-thc-hid/Makefile
> @@ -20,4 +20,8 @@ intel-quicki2c-objs +=3D intel-quicki2c/pci-quicki2c.o =
 intel-
> quicki2c-objs +=3D intel-quicki2c/quicki2c-hid.o  intel-quicki2c-objs +=
=3D intel-
> quicki2c/quicki2c-protocol.o
>=20
> +obj-$(CONFIG_INTEL_IPTS) +=3D intel-ipts.o intel-ipts-objs +=3D
> +intel-ipts/pci-ipts.o intel-ipts-objs +=3D intel-ipts/ipts-protocol.o
> +
>  ccflags-y +=3D -I $(src)/intel-thc
> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c b/drive=
rs/hid/intel-
> thc-hid/intel-ipts/ipts-protocol.c
> new file mode 100644
> index 000000000..59e9ea4ed
> --- /dev/null
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
> @@ -0,0 +1,226 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Transport for THC ports in IPTS mode: plain SPI with a private framin=
g.
> + */
> +
> +#include <linux/delay.h>
> +#include <linux/string.h>
> +
> +#include "intel-thc-dev.h"
> +#include "intel-thc-hw.h"
> +#include "ipts-protocol.h"
> +#include "ipts.h"
> +
> +/* Bulk transfers have no address phase, so the SPI opcode is zero. */
> +#define THC_IPTS_SPI_OPCODE		0
> +
> +/* Clock used until the controller has been read, the slowest known-good=
 one.
> */
> +#define THC_IPTS_BOOT_SPI_HZ		7812500
> +
> +/* Time the controller needs after reset before it answers on the bus. *=
/
> +#define THC_IPTS_BOOT_MS		100
> +
> +static int thc_ipts_read_cfg(struct thc_ipts *idev) {
> +	int ret, try;
> +
> +	for (try =3D 0; try < THC_IPTS_CFG_TRIES; try++) {
> +		u32 got =3D 0;
> +
> +		memset(&idev->cfg, 0, sizeof(idev->cfg));
> +		ret =3D thc_tic_pio_read(idev->thc, 0, THC_IPTS_CFG_SIZE, &got,
> +				       (u32 *)&idev->cfg);
> +		if (!ret && got =3D=3D THC_IPTS_CFG_SIZE &&
> +		    le32_to_cpu(idev->cfg.device_id) =3D=3D THC_IPTS_TIC_ID)
> +			return 0;
> +
> +		if (try + 1 < THC_IPTS_CFG_TRIES)
> +			msleep(THC_IPTS_CFG_RETRY_MS);
> +	}
> +
> +	dev_err(idev->dev,
> +		"controller did not answer, last id 0x%08x, error %d\n",
> +		le32_to_cpu(idev->cfg.device_id), ret ?: -EIO);
> +
> +	return ret ?: -EIO;
> +}
> +
> +static int thc_ipts_spi_set(struct thc_ipts *idev, u32 hz, u32 mode) {
> +	int ret;
> +
> +	/* No multi-packet transfers in this mode, so both sizes stay zero. */
> +	ret =3D thc_spi_read_config(idev->thc, hz, mode, THC_IPTS_SPI_OPCODE,
> 0);
> +	if (ret)
> +		return ret;
> +
> +	return thc_spi_write_config(idev->thc, hz, mode,
> THC_IPTS_SPI_OPCODE,
> +				     0, 0);
> +}
> +
> +static u32 thc_ipts_spi_mode(u32 cfg)
> +{
> +	if (cfg & THC_IPTS_SPI_QUAD)
> +		return THC_QUAD_IO;
> +	if (cfg & THC_IPTS_SPI_DUAL)
> +		return THC_DUAL_IO;
> +
> +	return THC_SINGLE_IO;
> +}
> +
> +static int thc_ipts_touch_set(struct thc_ipts *idev, bool enable) {
> +	u32 touch =3D le32_to_cpu(idev->cfg.touch_cfg);
> +
> +	touch &=3D ~(THC_IPTS_TOUCH_POWER_MASK |
> THC_IPTS_TOUCH_ENABLE |
> +		   THC_IPTS_TOUCH_HID_REPORT);
> +	touch |=3D THC_IPTS_TOUCH_POWER(enable ?
> THC_IPTS_TOUCH_POWER_ON : 0);
> +	if (enable)
> +		touch |=3D THC_IPTS_TOUCH_ENABLE |
> THC_IPTS_TOUCH_HID_REPORT;
> +
> +	return thc_tic_pio_write(idev->thc, THC_IPTS_CFG_TOUCH,
> sizeof(touch),
> +				 &touch);
> +}
> +
> +/**
> + * thc_ipts_start - Bring one port up
> + * @idev: port to start
> + *
> + * Select the SPI port, pulse the controller reset, read its
> +configuration
> + * block and apply the SPI timing and touch engine settings it reports.
> +A
> + * failure leaves the port quiesced, so the teardown unwinds from
> +wherever
> + * this gave up.
> + *
> + * Context: Can sleep; the controller needs 100 ms to answer after reset=
.
> + * Return: 0 on success or a negative error code on failure.
> + */
> +int thc_ipts_start(struct thc_ipts *idev) {
> +	u32 hz, mode, cfg, div;
> +	bool supported;
> +	int ret;
> +
> +	ret =3D thc_interrupt_quiesce(idev->thc, true);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D thc_port_select(idev->thc, THC_PORT_TYPE_SPI);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D thc_supported(idev->thc, &supported);
> +	if (ret)
> +		return ret;
> +	if (!supported)
> +		return -ENODEV;
> +
> +	/* Without this the engines write into the configuration block. */
> +	thc_spi_input_output_address_config(idev->thc, 0,
> THC_IPTS_BULK_ADDR,
> +					    THC_IPTS_BULK_ADDR);
> +
> +	/*
> +	 * Firmware may leave the engines armed with its PRD base: stop them
> +	 * before the controller pushes frames into stale pages.
> +	 */
> +	thc_dma_unconfigure(idev->thc);
> +	/* Free the tables a failed reset left behind. */
> +	thc_dma_release(idev->thc);
> +
> +	ret =3D thc_ipts_spi_set(idev, THC_IPTS_BOOT_SPI_HZ, THC_SINGLE_IO);
> +	if (ret)
> +		return ret;
> +
> +	/* The first configuration read is unreliable without edge detect. */
> +	thc_int_trigger_type_select(idev->thc, true);
> +
> +	/*
> +	 * Firmware may leave the line released: assert and release it before
> +	 * asking the controller anything.
> +	 */
> +	ret =3D thc_tic_reset(idev->thc, false);
> +	if (ret)
> +		return ret;
> +
> +	/* Out of reset from here: a teardown has to put it back. */
> +	WRITE_ONCE(idev->state, THC_IPTS_RESET);
> +
> +	msleep(THC_IPTS_BOOT_MS);
> +
> +	ret =3D thc_ipts_read_cfg(idev);
> +	if (ret)
> +		return ret;
> +
> +	idev->vendor =3D le16_to_cpu(idev->cfg.vendor);
> +	idev->product =3D le16_to_cpu(idev->cfg.product);
> +	idev->max_rx =3D THC_IPTS_RX_BUF_SIZE(le32_to_cpu(idev-
> >cfg.buf_sizes));
> +	idev->max_tx =3D THC_IPTS_TX_BUF_SIZE(le32_to_cpu(idev-
> >cfg.buf_sizes));
> +	/* TX_BUF_SIZE() never goes below 64, so only the rx half can fail. */
> +	if (idev->max_rx <=3D THC_IPTS_RX_HDR_SIZE) {
> +		dev_err(idev->dev, "receive buffer of %zu bytes is too small\n",
> +			idev->max_rx);
> +		return -ENODEV;
> +	}
> +	/* The configuration block reports the bus timing as a divisor. */
> +	cfg =3D le32_to_cpu(idev->cfg.spi_cfg);
> +	div =3D THC_IPTS_SPI_CLKDIV(cfg);
> +	if (div) {
> +		hz =3D THC_IPTS_SPI_BASE_HZ / div;
> +		if (cfg & THC_IPTS_SPI_CLKDIV8)
> +			hz /=3D 8;
> +		/*
> +		 * Round up: the gear table is rounded to 100 Hz and takes the
> entry not
> +		 * above the request.
> +		 */
> +		hz =3D DIV_ROUND_UP(hz, 100) * 100;
> +	} else {
> +		hz =3D 0;
> +	}
> +	mode =3D thc_ipts_spi_mode(cfg);
> +	if (!hz) {
> +		dev_warn_once(idev->dev, "controller reports divisor 0\n");
> +		hz =3D THC_IPTS_BOOT_SPI_HZ;
> +		mode =3D THC_SINGLE_IO;
> +	}
> +
> +	ret =3D thc_ipts_spi_set(idev, hz, mode);
> +	if (ret) {
> +		dev_warn(idev->dev,
> +			 "cannot follow the SPI timing, going slow\n");
> +		ret =3D thc_ipts_spi_set(idev, THC_IPTS_BOOT_SPI_HZ,
> +				       THC_SINGLE_IO);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	ret =3D thc_interrupt_quiesce(idev->thc, false);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D thc_ipts_touch_set(idev, true);
> +	if (ret)
> +		return ret;
> +	WRITE_ONCE(idev->state, THC_IPTS_CONFIG);
> +
> +	return 0;
> +}
> +
> +/**
> + * thc_ipts_stop - Tear one port down
> + * @idev: port to stop
> + *
> + * Stop the touch engine, keep the controller in reset and quiesce the p=
ort.
> + * The error path of a start calls this too, so it has to cope with a
> +port
> + * that never came up.
> + *
> + * Context: Can sleep.
> + */
> +void thc_ipts_stop(struct thc_ipts *idev) {
> +	if (READ_ONCE(idev->state) >=3D THC_IPTS_CONFIG)
> +		thc_ipts_touch_set(idev, false);
> +
> +	/* Keep the touch IC in reset until the next start. */
> +	thc_tic_reset(idev->thc, true);
> +	thc_interrupt_quiesce(idev->thc, true);
> +	WRITE_ONCE(idev->state, THC_IPTS_DOWN); }
> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.h b/drive=
rs/hid/intel-
> thc-hid/intel-ipts/ipts-protocol.h
> new file mode 100644
> index 000000000..aff52c0e9
> --- /dev/null
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.h
> @@ -0,0 +1,101 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +#ifndef _IPTS_PROTOCOL_H_
> +#define _IPTS_PROTOCOL_H_
> +
> +#include <linux/bitfield.h>
> +#include <linux/bits.h>
> +#include <linux/build_bug.h>
> +#include <linux/types.h>
> +
> +/* Configuration block the controller keeps at address zero. */
> +#define THC_IPTS_CFG_SIZE		64
> +#define THC_IPTS_CFG_TOUCH		0x0c
> +#define THC_IPTS_TIC_ID		0x43495424	/* "$TIC" */
> +
> +/* Bulk data window. The DMA engines have to be pointed here, not at zer=
o. */
> +#define THC_IPTS_BULK_ADDR		0x1000
> +
> +/* The block fills in while the controller starts, so $TIC is retried. *=
/
> +#define THC_IPTS_CFG_TRIES		10
> +#define THC_IPTS_CFG_RETRY_MS		100
> +
> +#define THC_IPTS_CFG_KNOWN		40
> +
> +/* The block as far as this driver reads it, padded to its full size.
> +*/ struct thc_ipts_cfg {
> +	__le32	irq_cause;
> +	__le32	error;		/* protocol error flags, not used */
> +	__le32	buf_sizes;	/* Rx/Tx sizes, see *_BUF_SIZE() */
> +	__le32	touch_cfg;	/* touch engine control, writable */
> +	__le32	touch_state;	/* touch engine state, not used */
> +	__le32	device_id;	/* THC_IPTS_TIC_ID after a good read */
> +	__le32	spi_cfg;
> +	__le16	vendor;
> +	__le16	product;
> +	__le32	revision;
> +	__le32	fw_version;	/* changes on every reset, not a version */
> +	u8	rest[THC_IPTS_CFG_SIZE - THC_IPTS_CFG_KNOWN];
> +};
> +
> +static_assert(sizeof(struct thc_ipts_cfg) =3D=3D THC_IPTS_CFG_SIZE);
> +
> +/* The core is handed the struct itself, so the offsets are part of the
> +deal. */ static_assert(offsetof(struct thc_ipts_cfg, buf_sizes) =3D=3D
> +0x08); static_assert(offsetof(struct thc_ipts_cfg, touch_cfg) =3D=3D 0x0=
c);
> +static_assert(offsetof(struct thc_ipts_cfg, spi_cfg) =3D=3D 0x18);
> +static_assert(offsetof(struct thc_ipts_cfg, vendor) =3D=3D 0x1c);
> +static_assert(offsetof(struct thc_ipts_cfg, product) =3D=3D 0x1e);
> +static_assert(offsetof(struct thc_ipts_cfg, revision) =3D=3D 0x20);
> +static_assert(offsetof(struct thc_ipts_cfg, device_id) =3D=3D 0x14);
> +
> +/* Buffer sizes are stored as (size / 64) - 1, Rx in bits 13:0, Tx in 23=
:14. */
> +#define THC_IPTS_DMA_UNIT		64
> +#define THC_IPTS_RX_BUF_SIZE(val)	\
> +	((size_t)(FIELD_GET(GENMASK(13, 0), (val)) + 1) * THC_IPTS_DMA_UNIT)
> +#define THC_IPTS_TX_BUF_SIZE(val)	\
> +	((size_t)(FIELD_GET(GENMASK(23, 14), (val)) + 1) *
> THC_IPTS_DMA_UNIT)
> +
> +#define THC_IPTS_TOUCH_ENABLE		BIT(0)
> +#define THC_IPTS_TOUCH_HID_REPORT	BIT(2)
> +#define THC_IPTS_TOUCH_POWER_ON	3
> +#define THC_IPTS_TOUCH_POWER_MASK	GENMASK(5, 3)
> +#define THC_IPTS_TOUCH_POWER(val)	\
> +	FIELD_PREP(THC_IPTS_TOUCH_POWER_MASK, (val))
> +
> +#define THC_IPTS_SPI_CLKDIV(val)	FIELD_GET(GENMASK(3, 1), (val))
> +#define THC_IPTS_SPI_CLKDIV8		BIT(4)
> +#define THC_IPTS_SPI_DUAL		BIT(6)
> +#define THC_IPTS_SPI_QUAD		BIT(7)
> +/* Base clock of the SPI gears; the divisor is relative to it. */
> +#define THC_IPTS_SPI_BASE_HZ		125000000
> +
> +/* Code and length in front of the payload; the long one is inbound. */
> +#define THC_IPTS_RX_HDR_SIZE		64
> +#define THC_IPTS_TX_HDR_SIZE		8
> +
> +/**
> + * enum thc_ipts_state - how far the port has been brought up
> + * @THC_IPTS_DOWN: no controller, nothing set up on the port
> + * @THC_IPTS_RESET: out of reset, configuration not read yet
> + * @THC_IPTS_CONFIG: configuration read, engines not configured
> + * @THC_IPTS_DMA: DMA engines configured and may be written to
> + * @THC_IPTS_UP: HID device registered
> + *
> + * The steps only move forward while the port starts and only backward
> +while
> + * it stops. A failure therefore leaves the port at the last step that
> + * completed, and the teardown knows how far to unwind.
> + */
> +enum thc_ipts_state {
> +	THC_IPTS_DOWN,
> +	THC_IPTS_RESET,
> +	THC_IPTS_CONFIG,
> +	THC_IPTS_DMA,
> +	THC_IPTS_UP,
> +};
> +
> +struct thc_ipts;
> +
> +int thc_ipts_start(struct thc_ipts *idev); void thc_ipts_stop(struct
> +thc_ipts *idev);
> +
> +#endif /* _IPTS_PROTOCOL_H_ */
> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts.h b/drivers/hid/in=
tel-thc-
> hid/intel-ipts/ipts.h
> new file mode 100644
> index 000000000..ed41f3ecb
> --- /dev/null
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts.h
> @@ -0,0 +1,49 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +#ifndef _IPTS_H_
> +#define _IPTS_H_
> +
> +#include <linux/device.h>
> +#include <linux/types.h>
> +
> +#include "ipts-protocol.h"
> +
> +#define PCI_DEVICE_ID_INTEL_THC_LKF_PORT1	0x98d0
> +#define PCI_DEVICE_ID_INTEL_THC_LKF_PORT2	0x98d1
> +#define PCI_DEVICE_ID_INTEL_THC_TGL_LP_PORT1	0xa0d0
> +#define PCI_DEVICE_ID_INTEL_THC_TGL_LP_PORT2	0xa0d1
> +#define PCI_DEVICE_ID_INTEL_THC_TGL_H_PORT1	0x43d0
> +#define PCI_DEVICE_ID_INTEL_THC_TGL_H_PORT2	0x43d1
> +#define PCI_DEVICE_ID_INTEL_THC_ADL_S_PORT1	0x7ad8
> +#define PCI_DEVICE_ID_INTEL_THC_ADL_S_PORT2	0x7ad9
> +#define PCI_DEVICE_ID_INTEL_THC_ADL_P_PORT1	0x51d0
> +#define PCI_DEVICE_ID_INTEL_THC_ADL_P_PORT2	0x51d1
> +#define PCI_DEVICE_ID_INTEL_THC_ADL_M_PORT1	0x54d0
> +#define PCI_DEVICE_ID_INTEL_THC_ADL_M_PORT2	0x54d1
> +#define PCI_DEVICE_ID_INTEL_THC_RPL_S_PORT1	0x7a58
> +#define PCI_DEVICE_ID_INTEL_THC_RPL_S_PORT2	0x7a59
> +
> +struct thc_device;
> +
> +/**
> + * struct thc_ipts - state of one THC port in IPTS mode
> + * @dev: device used for resources and logging
> + * @thc: shared THC core context
> + * @cfg: configuration block last read from the controller
> + * @vendor: vendor ID the controller reports for its HID device
> + * @product: product ID the controller reports for its HID device
> + * @max_rx: largest frame the controller may send, in bytes
> + * @max_tx: largest frame the driver may send, in bytes
> + * @state: how far the port has been brought up, see enum
> +thc_ipts_state  */ struct thc_ipts {
> +	struct device		*dev;
> +	struct thc_device	*thc;
> +	struct thc_ipts_cfg	cfg;
> +	u16			vendor;
> +	u16			product;
> +	size_t			max_rx;
> +	size_t			max_tx;
> +	enum thc_ipts_state	state;
> +};
> +
> +#endif /* _IPTS_H_ */
> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c b/drivers/hi=
d/intel-thc-
> hid/intel-ipts/pci-ipts.c
> new file mode 100644
> index 000000000..481a6a082
> --- /dev/null
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
> @@ -0,0 +1,124 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * PCI glue for the Intel Touch Host Controller in IPTS mode. Ports
> +that
> + * the HIDSPI driver already claims are deliberately left out of the ID =
table.
> + */
> +
> +#include <linux/dma-mapping.h>
> +#include <linux/module.h>
> +#include <linux/pci.h>
> +
> +#include "intel-thc-dev.h"
> +#include "ipts.h"
> +
> +static const struct pci_device_id thc_ipts_pci_ids[] =3D {
> +	/* Lakefield */
> +	{PCI_DEVICE_DATA(INTEL, THC_LKF_PORT1, NULL)},
> +	{PCI_DEVICE_DATA(INTEL, THC_LKF_PORT2, NULL)},
> +	/* Tiger Lake */
> +	{PCI_DEVICE_DATA(INTEL, THC_TGL_LP_PORT1, NULL)},
> +	{PCI_DEVICE_DATA(INTEL, THC_TGL_LP_PORT2, NULL)},
> +	{PCI_DEVICE_DATA(INTEL, THC_TGL_H_PORT1, NULL)},
> +	{PCI_DEVICE_DATA(INTEL, THC_TGL_H_PORT2, NULL)},
> +	/* Alder Lake */
> +	{PCI_DEVICE_DATA(INTEL, THC_ADL_S_PORT1, NULL)},
> +	{PCI_DEVICE_DATA(INTEL, THC_ADL_S_PORT2, NULL)},
> +	{PCI_DEVICE_DATA(INTEL, THC_ADL_P_PORT1, NULL)},
> +	{PCI_DEVICE_DATA(INTEL, THC_ADL_P_PORT2, NULL)},
> +	{PCI_DEVICE_DATA(INTEL, THC_ADL_M_PORT1, NULL)},
> +	{PCI_DEVICE_DATA(INTEL, THC_ADL_M_PORT2, NULL)},
> +	/* Raptor Lake */
> +	{PCI_DEVICE_DATA(INTEL, THC_RPL_S_PORT1, NULL)},
> +	{PCI_DEVICE_DATA(INTEL, THC_RPL_S_PORT2, NULL)},
> +	{}
> +};
> +MODULE_DEVICE_TABLE(pci, thc_ipts_pci_ids);
> +
> +static int thc_ipts_probe(struct pci_dev *pci, const struct
> +pci_device_id *id) {
> +	struct thc_ipts *idev;
> +	void __iomem *mem;
> +	int ret;
> +
> +	idev =3D devm_kzalloc(&pci->dev, sizeof(*idev), GFP_KERNEL);
> +	if (!idev)
> +		return -ENOMEM;
> +
> +	idev->dev =3D &pci->dev;
> +	pci_set_drvdata(pci, idev);
> +
> +	ret =3D pcim_enable_device(pci);
> +	if (ret) {
> +		dev_err(idev->dev,
> +			"cannot enable the PCI function, error %d\n", ret);
> +		return ret;
> +	}
> +
> +	pci_set_master(pci);
> +
> +	mem =3D pcim_iomap_region(pci, 0, KBUILD_MODNAME);
> +	ret =3D PTR_ERR_OR_ZERO(mem);
> +	if (ret) {
> +		dev_err(idev->dev, "cannot map the register space, error %d\n",
> +			ret);
> +		return ret;
> +	}
> +
> +	ret =3D dma_set_mask_and_coherent(idev->dev, DMA_BIT_MASK(64));
> +	if (ret)
> +		ret =3D dma_set_mask_and_coherent(idev->dev,
> DMA_BIT_MASK(32));
> +	if (ret) {
> +		dev_err(idev->dev, "no usable DMA configuration, error %d\n",
> +			ret);
> +		return ret;
> +	}
> +
> +	idev->thc =3D thc_dev_init(idev->dev, mem);
> +	if (IS_ERR(idev->thc))
> +		return PTR_ERR(idev->thc);
> +
> +	ret =3D thc_ipts_start(idev);
> +	if (ret) {
> +		thc_ipts_stop(idev);
> +		return ret;
> +	}
> +
> +	dev_info(idev->dev, "controller %04x:%04x rev %u\n",
> +		 idev->vendor, idev->product, le32_to_cpu(idev->cfg.revision));
> +	dev_dbg(idev->dev, "spi cfg 0x%08x, rx %zu tx %zu bytes\n",
> +		le32_to_cpu(idev->cfg.spi_cfg), idev->max_rx, idev->max_tx);
> +
> +	return 0;
> +}
> +
> +static void thc_ipts_remove(struct pci_dev *pci) {
> +	struct thc_ipts *idev =3D pci_get_drvdata(pci);
> +
> +	thc_ipts_stop(idev);
> +	pci_clear_master(pci);
> +}
> +
> +static void thc_ipts_shutdown(struct pci_dev *pci) {
> +	struct thc_ipts *idev =3D pci_get_drvdata(pci);
> +
> +	if (idev)
> +		thc_ipts_stop(idev);
> +}
> +
> +static struct pci_driver thc_ipts_driver =3D {
> +	.name		=3D "intel-ipts",
> +	.id_table	=3D thc_ipts_pci_ids,
> +	.probe		=3D thc_ipts_probe,
> +	.remove		=3D thc_ipts_remove,
> +	.shutdown	=3D thc_ipts_shutdown,
> +	/* Bring-up waits for the controller, up to a few seconds. */
> +	.driver.probe_type =3D PROBE_PREFER_ASYNCHRONOUS, };
> +module_pci_driver(thc_ipts_driver);
> +
> +MODULE_AUTHOR("Emfox Zhou <emfox@debian.org>");
> +MODULE_DESCRIPTION("IPTS transport for the Intel Touch Host
> +Controller"); MODULE_LICENSE("GPL"); MODULE_IMPORT_NS("INTEL_THC");

Reviewed-by: Even Xu <even.xu@intel.com>


