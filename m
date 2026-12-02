Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796199769;
	b=cMZ2k2RgImH3Qo2meIBbLOQjdxjcNo91jiLz1kFoJY+zuHBKnKXrgsKXS7yj/1cFNdX1
	 vpVIEJEdTr4vBHDzwa1XpCYvc6K7CbXN8twc9iVVZvLWWqFrmfV28/XoUeLNJh6ulffPf
	 FkSYj/IVUZ5ZYexXS72yC5JXm2REu8m+nJcms6H6a9LlIJbycKXObn006V438Ayv6bsDv
	 9wr4K5yEvgY0lTssgrN9xySRED+YRRlPke3P1HaKKJ6SY5Yah0vDiu4v9j1Zutt1xT05h
	 grZ6yI8iRD78tky6t406xPMmt8vmJMa0GxsOnDd+IMCC5gfH5sP48BBvgaXwZ9f77jQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199769;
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
	bh=I74SqUb5J8mdp4Y5oPvooZTvWMybD+vQAYYXfYmtpSQ=;
	b=E8YhC4FssowUIeVfALxe/86NoleU8mO/PhZh5jTZBpSnju+HPUuoKc6HEpzTsbmSXjAz
	 otR2wVCBrC8EEKS69OC6f31VWcTK/aDkXOJ/Gn4YsnTCXlmzpENsAUXYqSUcq/hv8v0nH
	 29x/uHWXIIXUFIISt2SjNIBhDVcXYasqp6ziPcYgdw7VpwejG56YlawwLE+ze3zRFZJ4e
	 GKwYjb3fREID5gqBFX0nfOAjzm74DjCrXzl4Kg9OuJCeFNGWBRUdq6OsMqTN1iIXxzD/7
	 G+n5iQypStjy0CDzBjlzp9viibU9fxKdV5iFNWetTqoZwChzjaDVirxrrKeQi4yCYNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HhLSq4vY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D4DD60A260D;
	Wed,  2 Dec 2026 08:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D4DD60A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HhLSq4vY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796199768; x=1827735768;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=I74SqUb5J8mdp4Y5oPvooZTvWMybD+vQAYYXfYmtpSQ=;
  b=HhLSq4vYFQ3wvoB8LQXsdDhEGImhbTwUAnWhgK36CjdRrm3UA6oAH1Ry
   fhQMkDc0KmTXyUUHLBrRt6PFR+VIXPaI6hK01jbfPugnq4WV2RHxWEJEv
   7wOd0//n3Cv9z/WcYDWWlcTTRD7oug+/VNbbSpgPDn+o3CBowvKKKbZi3
   pLywSsanWGnu0+z90b0JXrGNzV0sq9+SsM6mDIcRhz+hM8/XQSb18/zjt
   vwG8E1FmKZIVdhTkpThs8ARH21Cb2yKV3nQ4t+EtCa5W7MBXLdL0qNqsV
   AqKj1AIc46Q1m7D/jowJUPSVimz/m3WqN6DRx/mhjFggYmJ2rrBXZ1qEb
   g==;
X-CSE-ConnectionGUID: SxVdA7/JSCSIeCwntC0PWA==
X-CSE-MsgGUID: sMeojpO2QoWR0CM4pTJ89g==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5127800"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5127800"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 00:22:37 -0800
X-CSE-ConnectionGUID: JznwPXGRT2eeX+1ZY9sM4Q==
X-CSE-MsgGUID: svaeBQwQS4KyRqO/Bjul9A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="14019354"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 00:22:36 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 00:22:35 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 00:22:35 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.63)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 00:22:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Kg3NBwM0heCezyq27s94RXHKJqgTCgt0NwOSHP2azkhiW9Q8bVBNKh4NytACiKLGzwQsUvYgn1hqbgviMKZ0nSO6MFuPQts37nDVYMJUsVm4CuJeQuJ7+9PDv9wD5Kpnfao0/xlEJ3gLw5tf4VGFitWtCnAGCeq9kTyErdXBmFKLkSzgd5dNJSUjsaeEdH91fWRA9XApo/Om0zjBTC1bET97WQgpZ0UU8eIfF9WKZqkc06/VF+XYz9uCIJm5lelXgpfYB8P5TqjyZm9OS+5aLWz2zMWdiSNk0mTDGekLSGya6e6QRWscqzt3SFg/8r3vBPVCkkLT1bYMiSbxYir//g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=I74SqUb5J8mdp4Y5oPvooZTvWMybD+vQAYYXfYmtpSQ=;
 b=pVHa8HX2WoTA/2pDUqhowXypguMWPBaYCfZQcqlrEfNlg3yTC864wruvtE2TiTZydG+lrvLOnBmMp+v++vcJAxwxW0jgWZPf2wF5SXpn3/401SPT2Ytn+JQhykzQ+8dPtj0Yeh8eWsZJuW/mfv3OXBnBPQt+Yhz36iBEWOW4n7Dl4TXdM02iULebt2C/ovwGDmT6rQqwnr0PsSQBuXHDSpX84JUqeQwvZRpmZBD4vXKoIVEmUTMzNSyP6amhFAxeQ5md+jkyfjf7kxESMZ5Mg4uduC98XgxhlbWpLIcB2J7fhE7J//0PdCGck+v1YCJ0siHG7oA/EGVWtdU8fMVbFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com (2603:10b6:a03:4e7::5)
 by CH3PR11MB092614.namprd11.prod.outlook.com (2603:10b6:610:346::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 08:22:24 +0000
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5]) by SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 08:22:23 +0000
From: "Xu, Even" <even.xu@intel.com>
To: Emfox Zhou <emfox@debian.org>, "Sun, Xinpeng" <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
CC: "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v10 3/6] HID: intel-thc-hid: intel-ipts: receive reports
Thread-Topic: [PATCH v10 3/6] HID: intel-thc-hid: intel-ipts: receive reports
Thread-Index: AQHdfodOvWPzmOgK+kyp1Z+4P9+oE7dJaoSQ
Date: Wed, 2 Dec 2026 08:22:23 +0000
Message-ID: <SJ0PR11MB7704D0F656376B1B4F7CDF30F44C2@SJ0PR11MB7704.namprd11.prod.outlook.com>
References: <cover.1795794049.git.emfox@debian.org>
 <cf9ec2b7e10689426fe07ac127cdce884879c8b5.1795794049.git.emfox@debian.org>
In-Reply-To: <cf9ec2b7e10689426fe07ac127cdce884879c8b5.1795794049.git.emfox@debian.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB7704:EE_|CH3PR11MB092614:EE_
x-ms-office365-filtering-correlation-id: 282f3106-af2d-4270-5927-08df504d6439
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|38070700021|10067099003|56012099006|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003|261022075727099003|261026121527099003|261026140227099003|261009223027099003|4143699003|5023799004|11063799006|6133799003;
x-microsoft-antispam-message-info: rPa/9J0OxMFmZiXzIsMA6XP7XGk+wMVlTwACK+thKQ/WQJQWMH8MR7e1JZ5lk25FROQhOsR0QxxJLxhK6ynZ2+HUsV99ABPAJ9vN5ecH9KBiPMPaafZDzmyA9bsD/381oHb1bQcQn4+0hJWQANFTm/hx5Op7sYbmRbbLwiFmmUMhC9etBm8qcX4sgMwpxqnEmG1PV7LoXbC7/uqSluvuu22G61pXoqjEGZ9Zu7UopefcvtMISN3yFOg00IAK3RvDMUSUJ3/a7fcZiNDVo9Df3OXeXRPv7jVJnAXbgF9/geoJEuo87i6QWIxxSlhbkoskHKyn5AUwA+docUcNjzFMiQZ4K26Wq0hi9vr/4HCDPVaak2Z3HfGyRh8gg80SjX7iyGmjthyeDxgntdwOnPNfdtxXWgFHcpCqVEPPMNkxNlduwmJDDnDbLmlTGVDXB+itkjnHeWJVU9m/sCfcgfaMGOmK120dbo0VUAQ8MQ5Q61QEfBWAVVDUyZqpd3lr2xxvKBpCrukYw6HY4pdxWbsEsgFCInKdMqOVIC0hijWYzKZIGh/qxIhTsKwo28j6zrinHCE8ofQ+2K1fU5AQrN4bHFtuaXUwFE6OOlVKaPMOxcrCwJUBz42814YYAPGdKoBq5mrQTbtfhZumfrqmyCcrZZMnVuamQJpfiLO5ZHPVVP2yqw0baVl1qLiLGdqO8eZs3IzJuEPQLbvWUMT0RXKJChEr+SSfUMt5QH7SDjqlEVo=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB7704.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261022075727099003)(261026121527099003)(261026140227099003)(261009223027099003)(4143699003)(5023799004)(11063799006)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?vGqkIsvdLP0jvPAuYXe8l0fjwSG8ao5RylCqT5r03pfkTb6krrSdAMEGeILe?=
 =?us-ascii?Q?KDump1aLJnJzA2Y5EZCTcdhXwxjYbABvlEQLAP3H/Y7jekCtfiaKxcmXJDtJ?=
 =?us-ascii?Q?T05dtn1fEIio2G7my4/dnjk/UTzN1BjUPToAK4eFEFvWlFQfmSJWpFFf91p1?=
 =?us-ascii?Q?3gLy0qrw302OmO7HnQa44GBR34N9sFyraVwiSbw9wA7sXQGv2Yi3Bj8BqYvx?=
 =?us-ascii?Q?JBC+XTIx3u3ke30g5ZVohA46hyVgCwj6fcIgsEJtXi72Rm4deiWGEgj7FZM9?=
 =?us-ascii?Q?mXTBwGIPZK+LJHWFhJ+s/oKf73QOHcc5rfA01B9Ka/huuvYyRLwjyV7cWxJC?=
 =?us-ascii?Q?g/DZr/7wIKQlfQw5KJybuF3DT06f7dnaMWEsbDeVLPzZuwt90QosuoNcqKfW?=
 =?us-ascii?Q?CGdh7UWsSjj2fhriOcYJy9bb9AIs6CnL1nhnjmvC2ybu8xApYdIbD3+PlHMq?=
 =?us-ascii?Q?Lizoas3GTPrMb7GWF6nlvjBBrzJytpPEIxnHQrWWrzRvH7iFAT43okkpWf5T?=
 =?us-ascii?Q?M09xurKsZywO+sSSfe7NVr+Q/wk00YopgwZuGliaH5y526SPBBX99RAKdN61?=
 =?us-ascii?Q?KFhe+5Sy2tZEfakqCJchA6caw0611X+VizAwsxDk81lCXCF2kkRSzcED6+YK?=
 =?us-ascii?Q?MQzklkc0H+pc/4BPznOBU3IQBeUe0Jt2Jk1R67T1d2vxpGSdzHCyEAw+V9zD?=
 =?us-ascii?Q?cErb2b9swD5bexuOrIwxjdVnDurkRPd/NyKfWhVc9jAs5DrvlL/HcrGLehJO?=
 =?us-ascii?Q?uPhFsBl0nOGbm04h2dquFCE+V0eNhKhRxrNlZ66/ff1upSIeN+6bujJbB+wz?=
 =?us-ascii?Q?gejyIIqmL+52qEEDFri7wjZdKBwi+3RALHaBpV7HIVMCIw/Zp4i3sUd0EsDD?=
 =?us-ascii?Q?fMCnh+5op4VilMMj3vhUapvPlJOzDzEKrYz3OnDdwXlAFQ8ByIr7A5ZJtO2F?=
 =?us-ascii?Q?iIfOB5nYEFLyL5kS35LVn3UXfnAsdbpHEVvLA9AxF6qMtoX64EJQZ3mJJIyK?=
 =?us-ascii?Q?P6imUQNdWUZguraU5TVCE3HBCyeS5x2MJgyrQ6UWmUrCSoX0RNH98BWE2K9t?=
 =?us-ascii?Q?SKwnPb4DwVRoiSXcL1DXGu/2iwlMG0jEWr8uTprHq4eVWtCxiEuaPdz4bRpF?=
 =?us-ascii?Q?zzNLqEQrMiRU2id7bUWNM6i1y5gGWVkfm8JxwM4phJy32gV58l6ufeKcPmp2?=
 =?us-ascii?Q?okcp6q2uW1ntW7ct2ODRfhjxtUKXi20thm8YsmyY8Z6fVtAxcbqvFBztIBy0?=
 =?us-ascii?Q?O7WBc9cq/uhScTPtxO1Evc8CpYYLsVtzC75X0XKpoRiCmWElAVz3gqDgH7sh?=
 =?us-ascii?Q?MRBY6+9XfiNZrWw5Lbr8SxdjCA0so8suFlzs9G5h1eVhvtKxMFVRF8YgcjVw?=
 =?us-ascii?Q?wV8eAau8hsxcPoj/K+wqyYORfVkW2EVfP8qj6wsZH/OGufGLDHotxMIwWuTb?=
 =?us-ascii?Q?NDhaBowyuMhl8ZwTOi8pxf/WFErBUoT3ocnEOe5gt3+WB/nzZzfLw3W98OhX?=
 =?us-ascii?Q?upMUgXXbd3Y/FRasnXhNnF3rkN1FMI1xppi3tHU2mzi1V8ABB1T+KEafS69G?=
 =?us-ascii?Q?4+zaPX0Wtfava+9DwWzIjcz10g3GVjqH/zYXq8/kke3HvO2ZsMAB3PfelNJu?=
 =?us-ascii?Q?D2+NUxJqBhyiivlLl3uIG/jKh+OCRRoM35LxkvDFSrXnIEVqZC1ikNCoIxz3?=
 =?us-ascii?Q?QpvfZPaLhfFhbE6olLIZ3VFZ/J5zUXg0bjit6TilBMm2z9yg?=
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
X-Exchange-RoutingPolicyChecked: DcYk9+QOikIzAKNLOuQtmlwF5vz5JIiJw3tKxjOYw49H136T9AIqzUhXODkbwEZIQuUPYu+4FJor2nq7V8+ww44kLgckENvKA6lgmzi8qN+qgmLLR8Py8rx1/auJkO8G+OteYtaov23CHq7sUSBsT4GjeWsXlbj0OaR/yO0/4FAumnQMaZYxBaq70Ncl1UNvvp0cvlVWn+EX/zEh7RuY6VqIprO2Pkc1qsrG+zvTP/eWizwgloOj1fE5gopCmvR9Jd2LeYTaM0TDWCVavHB4Nh+jAUub5qjp08iZYvPUnRsZlnXXoDqmDG1HZapyIkjwQjXaay4hMwEOxSFqNMRF8A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB7704.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 282f3106-af2d-4270-5927-08df504d6439
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 08:22:23.3515
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: uMrhTAs81dvm61Ea/59SSHhL17ilIIqE96W01Z/tWQQPSI0mAHoY6PMMXXOKJxjX51ceOKNxpxZjYpL8Acmcbg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB092614
X-OriginatorOrg: intel.com



> -----Original Message-----
> From: Emfox Zhou <emfox@debian.org>
> Sent: Friday, November 27, 2026 11:52 PM
> To: Xu, Even <even.xu@intel.com>; Sun, Xinpeng <xinpeng.sun@intel.com>; J=
iri
> Kosina <jikos@kernel.org>; Benjamin Tissoires <bentiss@kernel.org>
> Cc: linux-input@vger.kernel.org; linux-kernel@vger.kernel.org
> Subject: [PATCH v10 3/6] HID: intel-thc-hid: intel-ipts: receive reports
>=20
> and decode the frames that arrive.

Seems missed some words here.

>=20
> Interrupt remapping rejects the MSI requests these ports send: the reques=
ter ID
> in them is 01:05.0, neither the port's own function nor a valid DMA alias=
 for it, so
> only the legacy interrupt pin works once remapping is on. MSI is the fall=
back for a
> platform that does not route that pin. The pin is shared with other funct=
ions on
> the PCH, and such a line only takes handlers that agree on oneshot, so th=
e
> request asks for it only if a sharer uses it. The hardirq masks the port =
itself, so a
> foreign interrupt costs at most a few register reads in the thread, and i=
s reported
> as not handled. It also turns away while a reset owns the status register=
s, and the
> run of the thread that finds it in flight acknowledges nothing and claims=
 nothing: a
> thread that returns IRQ_HANDLED is counted as having handled the interrup=
t,
> which would hide a peer screaming on the line the port shares.
>=20
> Transfer errors are recovered from a work item and not from the threaded
> handler: thc_rxdma_reset() takes the bus lock, and the core's write path =
holds
> that lock while it waits for the very completion the handler delivers. Th=
e port is
> masked as soon as the reset is queued, and the threaded handler stops tou=
ching
> the status registers once the reset runs:
> acknowledging a frame it is not going to read would lose the interrupt th=
at
> announces it again. The thread masks the port on entry as well, because a=
 sharer
> can queue a second run through IRQTF_RUNTHREAD with no hardirq of ours in
> between. A run that is already inside can unmask just before the wait for=
 it
> returns, so the reset masks the line once more before it touches the engi=
nes, and
> the thread leaves the line open only when neither a reset nor a teardown =
is in
> flight.
>=20
> Every frame carries a code and a length in front of the payload. The rece=
ive side
> decodes that header and logs each frame.
>=20
> Three details of the bring-up are worth spelling out:
>=20
>   - The interrupt configuration has to be applied before the DMA engines
>     are started: it programs the device interrupt type field to the
>     invalid value, and starting the receive engine then replaces that
>     field with the type it expects. The other order would leave the
>     invalid value in place.
>=20
>   - An event that arrives while the thread runs leaves nothing behind but
>     its status bit, so the handler drains the status registers instead of
>     trusting a single delivery: a write completion taken for granted this
>     way makes the next transfer wait for a completion that never comes,
>     and the port stays unusable until it is reset.
>=20
>   - Bulk transfers have no address phase, so the SPI opcode is zero. The
>     opcodes the HIDSPI path uses make this controller ignore the frames
>     altogether.
>=20
> The frame size the controller reports is bounded by the receive ring, one=
 page per
> PRD entry: a port that asks for a larger buffer is refused with an explic=
it error
> instead of failing in sgl_alloc().
>=20
> The reset covers the host side only and leaves the PRD table descriptors =
the
> controller rewrites in place: taking a frame puts its entry back, but a f=
rame that is
> not read keeps the length the controller wrote, and the next frame that d=
oes not
> fit ends in a PRD overrun. intel-quickspi and intel-quicki2c recover thro=
ugh the
> same call and have the same gap.
> Restoring those descriptors is the core's job, not this driver's, and a s=
eparate
> change to intel-thc does it.

I believe almost of above detail can be moved to documents.

>=20
> Signed-off-by: Emfox Zhou <emfox@debian.org>
> ---
>  drivers/hid/intel-thc-hid/intel-ipts/ipts.c   | 328 ++++++++++++++++++
>  drivers/hid/intel-thc-hid/intel-ipts/ipts.h   |  24 ++
>  .../hid/intel-thc-hid/intel-ipts/pci-ipts.c   |  50 +++
>  3 files changed, 402 insertions(+)
>=20
> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts.c b/drivers/hid/in=
tel-thc-
> hid/intel-ipts/ipts.c
> index c680b0926..f5f2cb3d2 100644
> --- a/drivers/hid/intel-thc-hid/intel-ipts/ipts.c
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts.c
> @@ -4,7 +4,12 @@
>   */
>=20
>  #include <linux/delay.h>
> +#include <linux/interrupt.h>
> +#include <linux/minmax.h>
> +#include <linux/sizes.h>
>  #include <linux/string.h>
> +#include <linux/unaligned.h>
> +#include <linux/workqueue.h>
>=20
>  #include "intel-thc-hw.h"
>  #include "ipts.h"
> @@ -15,9 +20,19 @@
>  /* Clock used until the controller has been read, the slowest known-good=
 one. */
>  #define THC_IPTS_BOOT_SPI_HZ		7812500
>=20
> +/* One page per PRD entry; a larger frame cannot be received. */
> +#define THC_IPTS_RX_MAX			(PRD_ENTRIES_NUM * SZ_4K)
> +
>  /* Time the controller needs after reset before it answers on the bus. *=
/
>  #define THC_IPTS_BOOT_MS		100
>=20
> +/*
> + * The core stops at the first error cause and reports the rest as a
> +mask, so
> + * reading until it finds nothing can take a pass per cause plus one
> +that
> + * confirms the status is drained.
> + */
> +#define THC_IPTS_IRQ_PASSES		(THC_UNKNOWN_INT + 1)
> +
>  static int thc_ipts_read_cfg(struct thc_ipts *idev)  {
>  	int ret, try;
> @@ -101,6 +116,291 @@ static int thc_ipts_touch_set(struct thc_ipts *idev=
, bool
> enable)
>  				 &touch);
>  }
>=20
> +static void thc_ipts_handle_frame(struct thc_ipts *idev, size_t len) {
> +	size_t capacity =3D idev->max_rx - THC_IPTS_RX_HDR_SIZE;
> +	u32 code, size;
> +
> +	if (len < THC_IPTS_RX_HDR_SIZE)
> +		return;
> +
> +	code =3D get_unaligned_le32(idev->rx_frame);
> +	/* The header may claim more than what actually arrived. */
> +	size =3D min_t(u32, get_unaligned_le32(idev->rx_frame + 4),
> +		     capacity);
> +	size =3D min_t(u32, size, len - THC_IPTS_RX_HDR_SIZE);
> +
> +	dev_dbg(idev->dev, "frame code %u, %u bytes\n", code, size); }

No real function body. Place holder?

> +
> +static void thc_ipts_dma_stop(struct thc_ipts *idev) {
> +	if (READ_ONCE(idev->state) < THC_IPTS_DMA)
> +		return;
> +
> +	WRITE_ONCE(idev->state, THC_IPTS_CONFIG);
> +	thc_dma_unconfigure(idev->thc);
> +	thc_dma_release(idev->thc);
> +}
> +
> +static int thc_ipts_resize(struct thc_ipts *idev, u8 **buf, size_t *have=
,
> +			   size_t want)
> +{
> +	u8 *p;
> +
> +	if (*have >=3D want)
> +		return 0;
> +
> +	p =3D devm_krealloc(idev->dev, *buf, want, GFP_KERNEL);
> +	if (!p)
> +		return -ENOMEM;
> +
> +	*buf =3D p;
> +	*have =3D want;
> +
> +	return 0;
> +}
> +
> +static int thc_ipts_dma_start(struct thc_ipts *idev) {
> +	int ret;
> +
> +	/*
> +	 * The receive ring has one page per PRD entry and the core refuses a
> +	 * frame that needs more: bound it here, or the port fails with a bare
> +	 * allocation error from sgl_alloc().
> +	 */
> +	if (idev->max_rx > THC_IPTS_RX_MAX) {
> +		dev_err(idev->dev, "receive buffer of %zu bytes is too large\n",
> +			idev->max_rx);
> +		return -ENODEV;
> +	}
> +
> +	/*
> +	 * A resume can report larger limits than the probe did, and the
> +	 * engines would then write past the end. Follow them on every start;
> +	 * the receive buffer is rounded up because the core rounds to a page.
> +	 */
> +	ret =3D thc_ipts_resize(idev, &idev->rx_frame, &idev->buf_rx,
> +			      round_up(idev->max_rx, SZ_4K));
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
> +irqreturn_t thc_ipts_hardirq(int irq, void *data) {
> +	struct thc_ipts *idev =3D data;
> +
> +	/* Nothing of ours is pending: the cause belongs to a sharer. A reset
> +	 * in flight owns the status registers and acknowledges nothing.
> +	 */

Wrong comments format.

> +	if (READ_ONCE(idev->state) < THC_IPTS_DMA ||
> +	    READ_ONCE(idev->recovering))
> +		return IRQ_NONE;
> +
> +	/* Level triggered and shared: mask first, or it stays asserted. */
> +	thc_interrupt_enable(idev->thc, false);
> +
> +	/*
> +	 * A teardown in flight still gets the thread: the status it drains is
> +	 * where a pending transmit completion is delivered, and a write
> +	 * waiting for that one holds the bus lock the teardown needs. A reset
> +	 * needs no such help, it masks for itself before it waits.
> +	 */
> +	return IRQ_WAKE_THREAD;
> +}
> +
> +static int thc_ipts_read_frames(struct thc_ipts *idev) {
> +	for (;;) {
> +		int finished =3D 0;
> +		size_t len =3D 0;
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
> +/*
> + * Refuse new requests and queue the reset. The line stays open: a
> +write that
> + * is already waiting for its completion needs this interrupt, and the
> +work
> + * item takes the port once that write is done.
> + */
> +static void thc_ipts_request_recover(struct thc_ipts *idev) {
> +	if (READ_ONCE(idev->recover_pending))
> +		return;
> +
> +	WRITE_ONCE(idev->recover_pending, true);
> +	schedule_work(&idev->recover_work);
> +}
> +
> +/*
> + * From a work item: the reset waits for the bus lock a pending write
> +holds
> + * until the threaded handler delivers its completion.
> + */
> +void thc_ipts_recover(struct work_struct *work) {
> +	struct thc_ipts *idev =3D container_of(work, struct thc_ipts,
> +					     recover_work);
> +
> +	/*
> +	 * From here the status registers belong to the reset: the threaded
> +	 * handler must not acknowledge a frame it is not going to read, or the
> +	 * interrupt that would announce it again never comes. The flag alone
> +	 * is only a snapshot to a run that is already inside, so the mask and
> +	 * the wait below are what keeps that run out.
> +	 */
> +	WRITE_ONCE(idev->recovering, true);
> +	thc_interrupt_enable(idev->thc, false);
> +	synchronize_irq(idev->irq);
> +	/* A run that unmasked just before synchronize_irq() returned leaves
> +	 * the line open: mask it again, the write is idempotent.
> +	 */
> +	thc_interrupt_enable(idev->thc, false);
> +
> +	if (thc_rxdma_reset(idev->thc)) {
> +		/* Nothing left to reset: keep the port masked until it
> +		 * restarts, and let the requests fail with -ENODEV instead of
> +		 * -EAGAIN, which would look like a reset that never ends.
> +		 */
> +		dev_err(idev->dev, "cannot reset the receive engine\n");
> +		WRITE_ONCE(idev->state, THC_IPTS_CONFIG);
> +		WRITE_ONCE(idev->recover_seq, READ_ONCE(idev-
> >recover_seq) + 1);
> +		WRITE_ONCE(idev->recover_pending, false);
> +		WRITE_ONCE(idev->recovering, false);
> +		return;
> +	}
> +
> +	/* The reset drops whatever the engines had queued. A run of the
> +	 * handler that sees ->recovering clear must not be turned away by
> +	 * ->recover_pending afterwards, so that one is cleared first.
> +	 */
> +	WRITE_ONCE(idev->recover_seq, READ_ONCE(idev->recover_seq) + 1);
> +	WRITE_ONCE(idev->recover_pending, false);
> +	WRITE_ONCE(idev->recovering, false);
> +	if (!READ_ONCE(idev->stopping))
> +		thc_interrupt_enable(idev->thc, true); }
> +
> +irqreturn_t thc_ipts_thread(int irq, void *data) {
> +	struct thc_ipts *idev =3D data;
> +	irqreturn_t ret =3D IRQ_NONE;
> +	bool need_recover =3D false;
> +	bool reported =3D false;
> +	int pass;
> +
> +	/* Reports are handed to the HID core from here, and a driver callback
> +	 * that sends a request would wait for a completion this very thread
> +	 * delivers: it is recorded so the send path can tell.
> +	 */

Wrong comments format.

> +	WRITE_ONCE(idev->irq_thread, current);
> +
> +	/* A sharer can queue a second run of this thread with no hardirq of
> +	 * ours in between: mask again, the write is idempotent.
> +	 */

Too..
> +	thc_interrupt_enable(idev->thc, false);
> +
> +	/* The port stays masked, so a cause that arrives meanwhile leaves only
> +	 * its status bit: read until the core reports none.
> +	 */

...

> +	for (pass =3D 0; pass < THC_IPTS_IRQ_PASSES; pass++) {
> +		int mask;
> +
> +		/*
> +		 * The reset owns the status registers while it runs: a frame
> +		 * acknowledged here but not read is never announced again.
> +		 * Nothing is acknowledged here either, so the line is not
> +		 * claimed.
> +		 */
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
> +			/* An overrun raises this for every frame until the
> +			 * reset takes the port: report the first one only.
> +			 */
> +			if (!reported) {
> +				dev_err(idev->dev,
> +					"transfer error, resetting the engine\n");
> +				reported =3D true;
> +			}
> +			/* The teardown has its own reset to wait for. */
> +			if (!READ_ONCE(idev->stopping))
> +				need_recover =3D true;
> +			/* The core stops at the first cause: a Tx completion
> +			 * behind the error would time out under the bus lock.
> +			 */
> +			continue;
> +		}
> +
> +		/* A reset is queued or running, or the port is going away: the
> +		 * ring is not ours to read, only its status was.
> +		 */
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
> +	/* The work item resets the engine and unmasks again; a frame read
> +	 * meanwhile would corrupt the ring.
> +	 */
> +	if (need_recover) {
> +		thc_ipts_request_recover(idev);
> +		return IRQ_HANDLED;
> +	}
> +
> +	/* A reset unmasks when it is done and a teardown masks on its own, so
> +	 * the line only stays open here while neither runs: a write already
> +	 * on the wire needs the completion this handler delivers.
> +	 */
> +	if (!READ_ONCE(idev->recovering) && !READ_ONCE(idev->stopping))
> +		thc_interrupt_enable(idev->thc, true);
> +
> +	return ret;
> +}
> +
>  /**
>   * thc_ipts_port_start - bring one port up
>   * @idev: port to start
> @@ -111,6 +411,9 @@ int thc_ipts_port_start(struct thc_ipts *idev)
>  	bool supported;
>  	int ret;
>=20
> +	WRITE_ONCE(idev->stopping, false);
> +	WRITE_ONCE(idev->recovering, false);
> +
>  	ret =3D thc_interrupt_quiesce(idev->thc, true);
>  	if (ret)
>  		return ret;
> @@ -193,6 +496,16 @@ int thc_ipts_port_start(struct thc_ipts *idev)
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
> @@ -202,11 +515,26 @@ int thc_ipts_port_start(struct thc_ipts *idev)
>   */
>  void thc_ipts_port_stop(struct thc_ipts *idev)  {
> +	/*
> +	 * Mask the line, then wait for a handler that may be holding a
> +	 * frame for the HID device which is about to go away.
> +	 */
> +	WRITE_ONCE(idev->stopping, true);
> +	thc_interrupt_enable(idev->thc, false);
> +	synchronize_irq(idev->irq);
> +	cancel_work_sync(&idev->recover_work);
> +
> +	/* A handler that read ->stopping early may have unmasked. */
> +	thc_interrupt_enable(idev->thc, false);
> +
> +	/* Stop the controller before the buffers it writes into go away. */
>  	if (READ_ONCE(idev->state) >=3D THC_IPTS_CONFIG)
>  		thc_ipts_touch_set(idev, false);
>=20
>  	/* Forced: the bit may read as clear and still need the command. */
>  	thc_port_reset_hold(idev->thc);
>  	thc_interrupt_quiesce(idev->thc, true);
> +
> +	thc_ipts_dma_stop(idev);
>  	WRITE_ONCE(idev->state, THC_IPTS_DOWN);  } diff --git
> a/drivers/hid/intel-thc-hid/intel-ipts/ipts.h b/drivers/hid/intel-thc-hid=
/intel-
> ipts/ipts.h
> index 0f8bcb8dc..d5b6e6316 100644
> --- a/drivers/hid/intel-thc-hid/intel-ipts/ipts.h
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts.h
> @@ -7,7 +7,9 @@
>  #include <linux/build_bug.h>
>  #include <linux/device.h>
>  #include <linux/interrupt.h>
> +#include <linux/sched.h>
>  #include <linux/types.h>
> +#include <linux/wait.h>
>=20
>  #include "intel-thc-dev.h"
>=20
> @@ -116,24 +118,46 @@ enum thc_ipts_state {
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
> + * @rx_frame: buffer for one received frame, including its header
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
> +	u8			*rx_frame;
> +	struct work_struct	recover_work;
>  	enum thc_ipts_state	state;
> +	bool			recover_pending;
> +	bool			recovering;
> +	unsigned int		recover_seq;
> +	bool			stopping;
> +	struct task_struct	*irq_thread;
>  };
>=20
> +irqreturn_t thc_ipts_hardirq(int irq, void *data); irqreturn_t
> +thc_ipts_thread(int irq, void *data); void thc_ipts_recover(struct
> +work_struct *work);
> +
>  int thc_ipts_port_start(struct thc_ipts *idev);  void thc_ipts_port_stop=
(struct
> thc_ipts *idev);
>=20
> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c b/drivers/hi=
d/intel-thc-
> hid/intel-ipts/pci-ipts.c
> index 8386d9250..d3c06b09a 100644
> --- a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
> @@ -38,6 +38,7 @@ static int thc_ipts_probe(struct pci_dev *pci, const st=
ruct
> pci_device_id *id)  {
>  	struct thc_ipts *idev;
>  	void __iomem *mem;
> +	unsigned long flags;
>  	int ret;
>=20
>  	idev =3D devm_kzalloc(&pci->dev, sizeof(*idev), GFP_KERNEL); @@ -46,6
> +47,7 @@ static int thc_ipts_probe(struct pci_dev *pci, const struct
> pci_device_id *id)
>=20
>  	idev->dev =3D &pci->dev;
>  	pci_set_drvdata(pci, idev);
> +	INIT_WORK(&idev->recover_work, thc_ipts_recover);
>=20
>  	ret =3D pcim_enable_device(pci);
>  	if (ret) {
> @@ -77,9 +79,52 @@ static int thc_ipts_probe(struct pci_dev *pci, const s=
truct
> pci_device_id *id)
>  	if (IS_ERR(idev->thc))
>  		return PTR_ERR(idev->thc);
>=20
> +	/*
> +	 * Firmware may leave the global enable set, and the line is shared and
> +	 * level triggered: mask it until a handler is in place.
> +	 */
> +	thc_interrupt_enable(idev->thc, false);
> +
> +	/*
> +	 * Interrupt remapping rejects the MSI these ports ask for, so take the
> +	 * shared legacy pin; MSI is for a platform that routes no pin.
> +	 */
> +	flags =3D IRQF_SHARED | IRQF_COND_ONESHOT;
> +	ret =3D pci_alloc_irq_vectors(pci, 1, 1, PCI_IRQ_INTX);
> +	if (ret < 0) {
> +		dev_warn(idev->dev, "no interrupt pin, falling back to MSI\n");
> +		ret =3D pci_alloc_irq_vectors(pci, 1, 1,
> +					    PCI_IRQ_MSI | PCI_IRQ_MSIX);
> +		/* A message interrupt is not shared and nothing else can hold
> +		 * it: neither flag applies.
> +		 */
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
>  	ret =3D thc_ipts_port_start(idev);
>  	if (ret) {
>  		thc_ipts_port_stop(idev);
> +		devm_free_irq(idev->dev, idev->irq, idev);
>  		return ret;
>  	}
>=20
> @@ -96,6 +141,11 @@ static void thc_ipts_remove(struct pci_dev *pci)
>  	struct thc_ipts *idev =3D pci_get_drvdata(pci);
>=20
>  	thc_ipts_port_stop(idev);
> +
> +	/* The handler has to go before the vector it is bound to is freed;
> +	 * the vectors themselves belong to pcim_enable_device().
> +	 */

Many wrong comments format, please fix.=20

> +	devm_free_irq(idev->dev, idev->irq, idev);
>  	pci_clear_master(pci);
>  }
>=20
