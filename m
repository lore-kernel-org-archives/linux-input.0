Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797831090;
	b=FFW1LphZN7JH9frmkSDRclCw981AHW41B2F9FOoFpbkOHBx3DlObb3bGOVl7KL4Fwj3D
	 mytN+mKGuw9SetLG+g1tnYDiR1ykWcPnxv5SCSOx9AEpsCjjlnQDnyJDeQhYFs7qxIfUI
	 xLp0OQu/UJ3pK1KNWBlMPDrIbovvcGGzxaMxbGM+cHWOW2kLQ7Ld0KwhioaQ05GI0gHrL
	 AFXTfOLiHhgiPLkdZmGzWDKaPK3drVzpVTNlURGxacY0XFvtx93ZYoksxAEBm8ZUjMyOl
	 dPdJp0JLzk2FmtpjoGYSUrb+/eBD37yyq07VXjjlxPNJGgOR4pOiB9tserzqM1ra8Dg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831090;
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
	bh=UJ1IOOCKpIkIbho8EjKKuxymxF28j827C7gsOgDSjm4=;
	b=ojruzu/O7OkoHmsOR+dcnrh31Hz0BQ1PMqcQEDm688riO+5QoRZG6FgyhReWrCFBU3IX
	 P4Lu4w+VpMYvF4l5doxcIi4vHnR6HqvYMM4VAaAu9uJ2AIlzeBL3R/AwXr9p55lWhp/P/
	 X+QvM9lzWoRzT8RAff7zZaNZpIMP5lE0gBQZ21GTJN9/2QxC6A59OaCre/WIVj33f996m
	 IrnrcrJY5K6yxOh65k0NISf5mVT7pdlfKvqgfnXBnbNcU/3q0ajTtjmeJQp/rlire3Kes
	 mTY89YLA+f2QEcpCE9Q3g3IkmLTVzPHTenZEPM79W8vrMg2ZsL+T/SuY7rypGE07AHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="POXpY/VX";
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA00606A31A;
	Mon, 21 Dec 2026 05:31:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AA00606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=POXpY/VX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797831090; x=1829367090;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=UJ1IOOCKpIkIbho8EjKKuxymxF28j827C7gsOgDSjm4=;
  b=POXpY/VXVkxp+DaKnqQrhPPFOhpFzxnVLoQU/wzvrAYJLKlvYuI5LSNV
   bDgJgZjvWZHI+pPpfQc7LxDkQpicc120fmzPE5yPxWBTX6tDVGAX1DXlB
   dkCU90oKunU1H2XAyWdXXr3udIkfPr4INglILda2WCcUobqUWKMKRT+Ku
   lha2kEcEaakDl/AM/sPT5RkBzGTa5caPlp/RX13lwlTwq8H7Yuq2SPw0L
   WRSb3NZTkhLHikG9SOCP4XyiSTtOm9y+NrTbMysZpJ/ploxBJ4x+Au+jt
   JhN5fZKj23uU9PmFJLQERAYyiYnmrRTNQPtnswvDGyD6yX7i9l0hbB4CB
   g==;
X-CSE-ConnectionGUID: /2dkMecxTZKb+7Ono4rECQ==
X-CSE-MsgGUID: lxmue79BROmrg6D4Uk2pgg==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6770866"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6770866"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 21:31:29 -0800
X-CSE-ConnectionGUID: PqG5mSw2QhWvteTDTXAt2A==
X-CSE-MsgGUID: trhY/3gGTrOVYjjfPK/arA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18519233"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 21:31:29 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 21:31:28 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sun, 20 Dec 2026 21:31:28 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.63) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 21:31:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HyB3PUh+ro4YoWMaPobwQcMoa9k+JXM4cNEZhqQwZhqWBi3AgM5y/jYnLD5zDBLQrCxEmIjW2kuaS/5UBPvRY0LrMeVRu9dh07CBWWPmTgwxpI4E2PMMt/XUQyIPy/CqLZkmM238MYyxkFk57dV7aNKmqU57P9H7TeiwriBbJVq/qJAEsVDmdOyq+ii/hEk/SQD8j9F2Q+4Oha6pOwgNY9Ce85EQyjGx6pzUibvE1OgBoJ5iaa85eEAtKtEs2+LV/B3axCRjX3u7FFDzxnlBfSR9vWN6gURFlPGXZ6wBcC2UswQGVlUKTZ5j/ovnb46DkSyWuuczG4pHBxvN6Dgchw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UJ1IOOCKpIkIbho8EjKKuxymxF28j827C7gsOgDSjm4=;
 b=JR23cbJ/jLCZXV3KIAJjlLJE05C17UiDcUmDWd/39bBYd440APvQVQAeXG8eJjcWuX10iqub3d5jImMOyLpox3QQcH0wLQJacsXpfO/bUYF2jYfplrUIxtNfdITXYDumbU+bX3s9m/93nhYxWkQVW9799BzYc82ECDFF+lZkm7rmPE44NO6mOxJC4OWQkzJDcBwIGgA6mQoL5CWa4sn6EEaQREk0+L4zbH9DDyXT9MYzG10D4jtwc93T+Zb1eGl56yyun09DCPk3uNY42n939VWB5FXZBQVKASwuP7AwKKDSMIWMJ3FkY5axVLHce6mmSo0EfazDpZbqeAkLSo67DQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com (2603:10b6:a03:4e7::5)
 by MW4PR11MB7008.namprd11.prod.outlook.com (2603:10b6:303:227::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 05:31:22 +0000
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5]) by SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5%6]) with mapi id 15.21.0688.013; Mon, 21 Dec 2026
 05:31:22 +0000
From: "Xu, Even" <even.xu@intel.com>
To: Emfox Zhou <emfox@debian.org>, "Sun, Xinpeng" <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
CC: "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>
Subject: RE: [PATCH v13 5/6] HID: intel-thc-hid: intel-ipts: Handle system
 sleep
Thread-Topic: [PATCH v13 5/6] HID: intel-thc-hid: intel-ipts: Handle system
 sleep
Thread-Index: AQHdj6wbwIGMKCFQ8k296OVuNzxuyLdm+ZGg
Date: Mon, 21 Dec 2026 05:31:22 +0000
Message-ID: <SJ0PR11MB770463EAB57C08C49898DDF7F4592@SJ0PR11MB7704.namprd11.prod.outlook.com>
References: <20261219112741.11-1-emfox@debian.org>
 <20261219112741.11-6-emfox@debian.org>
In-Reply-To: <20261219112741.11-6-emfox@debian.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB7704:EE_|MW4PR11MB7008:EE_
x-ms-office365-filtering-correlation-id: 4363f7b6-53e3-4726-bb9f-08df5f23a631
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|56012099006|11063799006|4143699003|6133799003|261009223027099003|38070700021|18002099003|22082099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261022075727099003|261021121427099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info: CZ+AbG3dr2YMxZtUR3Y34YHqeH2ILWq0tqRoXF1qBwrCUqH+oSnLBGAax1g3xh4GMeCHOLKcJHPyf5NreLnKcYN2OH4lsujoajwcO2DPpF5p3XGn2+69EI+ROEdtWITBVpk68gSxBlOtSFIBH9dl/BrwtB7kiDOkS/c2acSEpkL/P7DxLNFGSUWPDeG+26DCDzOeUVx7xZcUHoh1w/PK6eWHrk9lObe8NkihqmRI3ahHgLgbiuEM+2Te9Ww60LKsGKb5kzBXMvJVP/U6IlanMZOmvWrZ/beBqa8KXXanvcjyylwXvHMnHtxjoAqYRscPjeum+ftnBtj0Tv8FG1wCOk8q0deqgqibruKSMhaRJR8QsnxfAAbupatA8JjYk7Dmlgw3bmWyNeHpr8N9WBsD5+gayYzp8Q0AESHDBlbiA+WAZv29UyIO+7qlHhturoOtEMS9QlRWEUHX9R6x5v6KPGgBag/5XRjq2SRKRzHxGL0/V0ixzsOLZ7Qyw/OOnbcJTgWnOI179Se72wNNTjaYRF2DArzkh8szwMrwvpOI0gFLFn4XD9J4mi5tA/HcFmJITe7NXKjf/4Bha5yOJUG6eG6alhl53cdqBSS2nynBjgn5a2HRMXqKyPePCKlZiofjFHfk0QM+HJfzGN/gixE7wH/zru2NlJhiT8Oe+/zG9R1/ar1izPlebCgKj+HzyFJqpMlhGcAuToG9Sg62GzOYukHNjx7y+LJnqtuGK7AXn3E=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB7704.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(56012099006)(11063799006)(4143699003)(6133799003)(261009223027099003)(38070700021)(18002099003)(22082099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261022075727099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?Od64jZIy8FPBhC5gliE4c/ScJjStPptWMddiNE7q2I/w7XeN9SJpCZq5YLts?=
 =?us-ascii?Q?wiw8ZMaprpPQv30fXqHQQG9aKb7jeiTcInfP8mn1o0AkKppDcn+hP1rKkUar?=
 =?us-ascii?Q?Vim1YuXF2jG4k9jspOwXb2x4O2OPjVrsJjDPVltHmqo1Eo23WtO70SwuUvRU?=
 =?us-ascii?Q?Ont0LiXs9H20IrsutC28sWxy+RSWuKq0wHgMekvHYb790cJFs1mrb3ilU6fZ?=
 =?us-ascii?Q?wq7CiiI5SgUeKjjRKKKdTOrkQm1+ZisH1BMPOqL+XMDZmol51+Eanr7K3TYo?=
 =?us-ascii?Q?3VCNM8bB9mEGGrEY+hyULZ9S/lFBtBESS6HSmGULYlfKPv+3uddg0pRUeIa1?=
 =?us-ascii?Q?fd/sVLUMQKybhKjJzldO3b3nfviOAkbweTTkAZV3XimDxDrbBrYY4Hj6h2dw?=
 =?us-ascii?Q?hKphpValmluYucFCDWcWjK7O7NGhyHxDhNRXnmcOWRmiVeiQx/HrvBI1tmJt?=
 =?us-ascii?Q?2QcSB4Q2UF53vwgEFN2QyEx6EZeG3TuxYM1awtpeoBOz0lz1QGkHqAWxMCy7?=
 =?us-ascii?Q?s0U4s+3zRPFomsonFHs5/w6x+dTlo2PBpfs3QBqAajPc3RN5dFR4O3dIci/s?=
 =?us-ascii?Q?SBBkgnckjdoxStbLDq3pZrhXy3hIdvGMilNcMxsI/xSuuZECPQip82NgcGMG?=
 =?us-ascii?Q?JUo5YjvceXYXi++88qKv/qF/u8CTl9yRbucdrRR0C3TQjn7TVXf5nAFx9w1s?=
 =?us-ascii?Q?0pkoZw84zC9Gmja7s+lS9FB2HCLnmTeQFObB6tZ5L9Gdpa/SjDxn+/uxvYG2?=
 =?us-ascii?Q?AwM39/0NoG3eGazFyH6mwBHyfJZBrWey+vSiQYCnjUX+6akMTNzZuufqhfcV?=
 =?us-ascii?Q?KmaLWubSHZUEgC74VUYRFTOwNQXkXC3uV9AiHp2HQuKx8SQ08e3k3jyyZb57?=
 =?us-ascii?Q?t/5LF59QAFb0dsYmnV8ZSasJwc2IjgaSs84tEP/XalbZbO+wV8GfwmbWN9rM?=
 =?us-ascii?Q?Ksvri0xDoSHcvt9GY2kwqH7rFQpkQ6EF6Gbnyt8aDnGN+Buq6mqmPjuvurSw?=
 =?us-ascii?Q?kQb/di97PVcI07EXCesQtBTpBLDf3/R0LPTS+hcU+a2D54L0TXOo8DH24TRj?=
 =?us-ascii?Q?QM1xxhKS6EgjBHTLia0O4Z+K0hvXoLnww3yHP8PdEIdR21VPk+zgF3Qs08a8?=
 =?us-ascii?Q?Q0r3kHjr7p2TkAqMoXZ1DA/LdFEhaTfKWhme1mPD2zUd/m4NK2pUEeFbvbd2?=
 =?us-ascii?Q?lPp2KKsRUMBL9nB6euAPzc86jHEFSGgOG/FeWI3nQNeiyp9/PxjQGtdzt2pM?=
 =?us-ascii?Q?gEfF4LCqntUR+PFmU3vRcioxXOv9gzETK1Zk/ihJa6xSPENC4P4dRYB1G2Pa?=
 =?us-ascii?Q?vdXRQMm3ZEXwABHgtvYUcoZ4kYKPohJy8Wbeo47km0vL1s8TWCA+hr0E80UQ?=
 =?us-ascii?Q?njnAe6jBWLsOCXq1ciqILXE1N5j7V3uLBR53RGJ/OY9Ui1AoJ8hqgZIiHK9t?=
 =?us-ascii?Q?RAX+WeZdh+lr1SWFLDedZn9zk8Mx2hMhE04E7GDU+Pdzcn/xiFfHr3OjIkJT?=
 =?us-ascii?Q?3HnP61ILpAJ/Pm3aBIOI7m80hWKonB23Wez1SEMlDS0ZoFdE0maFbQAShRvD?=
 =?us-ascii?Q?+irAwNfPBmaqzjIk5DDvbTqbWvS6hJNo/5Jy8m5o0CXYw5AWWCaubNXzDB45?=
 =?us-ascii?Q?OPIkWkuV872O1Zk8tWBt5mGEEHChwLHJFYJ/vtZxsas5y/L3Mn7fbS7+sk6X?=
 =?us-ascii?Q?UNQvGbOxrxDz8NfEh/xIq96Q+mjsJwFC+yKW+qgxwnN0Y2QE?=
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
X-Exchange-RoutingPolicyChecked: VpuTpPMBMEG/1ln3jCbCQ0YeNcRmy5p8v95FsS43ybUG7ph+N1FhmryceF7u/irkwIECTkN0o//P0vbMNjGxjrDPo2ZrCLC9wTy3xeJb34dNc/C7SJAx9hbBBCbwjorUe5yEetbzit8UDdHSOLY88IraqMNDXp6yPJVvqEXza5vgfsA2w1Mczvvt5goNsDQFnwWtjtz5CQlN/Zr3KR/RCM8MTnDeKSsLCMqEWZ1VG9Sdf7BjmeVAXNsanP4RLy3QUmCtdznWBNiY/KrtM6lt1e00rBIw8tsX8spAJT9C4ihSekFajhDgXKjNoNHmj7kw2n26/eDNR0etdNuLrge8AQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB7704.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4363f7b6-53e3-4726-bb9f-08df5f23a631
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 05:31:22.6056
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: bRT2DB6XC3VSa8nZZeofhwOlgzEkFSEOTNS+2/vpOknAe5nKJBjicmjO6taQMcjzz51YPBLx2IgFBaxdrwcVwQ==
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
> Subject: [PATCH v13 5/6] HID: intel-thc-hid: intel-ipts: Handle system sl=
eep
>=20
> Take the port down before system sleep and bring it back up after resume,=
 with
> the HID device still registered: the hidraw node survives, so a daemon ke=
eps its
> file descriptor. resume_noirq masks the interrupt early.
>=20
> Signed-off-by: Emfox Zhou <emfox@debian.org>
> ---
>  .../hid/intel-thc-hid/intel-ipts/pci-ipts.c   | 48 +++++++++++++++++++
>  1 file changed, 48 insertions(+)
>=20
> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c b/drivers/hi=
d/intel-thc-
> hid/intel-ipts/pci-ipts.c
> index 8bcec19acf..eb4c332177 100644
> --- a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
> @@ -494,6 +494,53 @@ static void thc_ipts_remove(struct pci_dev *pci)
>  	pci_clear_master(pci);
>  }
>=20
> +static int thc_ipts_suspend(struct device *dev) {
> +	struct thc_ipts *idev =3D dev_get_drvdata(dev);
> +
> +	thc_ipts_stop(idev);
> +
> +	return 0;
> +}
> +
> +static int thc_ipts_resume(struct device *dev) {
> +	struct thc_ipts *idev =3D dev_get_drvdata(dev);
> +	int ret;
> +
> +	thc_interrupt_enable(idev->thc, false);
> +
> +	ret =3D thc_ipts_start(idev);
> +	if (ret)
> +		thc_ipts_stop(idev);
> +
> +	return ret;
> +}
> +
> +/*
> + * Mask as soon as configuration space is back: the line may already be
> + * asserted.
> + */
> +static int thc_ipts_resume_noirq(struct device *dev) {
> +	struct thc_ipts *idev =3D dev_get_drvdata(dev);
> +
> +	thc_interrupt_enable(idev->thc, false);
> +
> +	return 0;
> +}
> +
> +static const struct dev_pm_ops thc_ipts_pm_ops =3D {
> +	.suspend	=3D thc_ipts_suspend,
> +	.resume		=3D thc_ipts_resume,
> +	.freeze		=3D thc_ipts_suspend,
> +	.thaw		=3D thc_ipts_resume,
> +	.poweroff	=3D thc_ipts_suspend,
> +	.restore	=3D thc_ipts_resume,
> +	.resume_noirq	=3D thc_ipts_resume_noirq,
> +	.restore_noirq	=3D thc_ipts_resume_noirq,
> +};
> +
>  static void thc_ipts_shutdown(struct pci_dev *pci)  {
>  	struct thc_ipts *idev =3D pci_get_drvdata(pci); @@ -508,6 +555,7 @@
> static struct pci_driver thc_ipts_driver =3D {
>  	.probe		=3D thc_ipts_probe,
>  	.remove		=3D thc_ipts_remove,
>  	.shutdown	=3D thc_ipts_shutdown,
> +	.driver.pm	=3D pm_sleep_ptr(&thc_ipts_pm_ops),
>  	/* Bring-up waits for the controller, up to a few seconds. */
>  	.driver.probe_type =3D PROBE_PREFER_ASYNCHRONOUS,  };

Reviewed-by: Even Xu <even.xu@intel.com>
