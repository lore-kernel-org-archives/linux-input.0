Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796884439;
	b=U6XpQeEA4p2OiZA3dg5e7xmOyWtJ1xK3X+kWa4tvDBxe2MFJiYw+7QYRSS/x0doxFv74
	 F9c7dCI26hT2srIcRraukuLvFxxOhEy/k9w3JwXvqorH7+X2g2EmhRzfWqKeEKJFLQUF6
	 IeX2S4CK2ti3Xyjdq9vOYDeteMaKujMODZvlc3Bbyp7/gu7b/+y+KwICaf9q+jbv1RWrH
	 1xoRkm2IOJuvr32M1QOhmCtqlTCu62yoInY3WQ5mVseOeN+y8MmOwO6hVX5KUj/Y5zu3K
	 S3aM/WBm3+zVI4Erg/FyYpqfkp6EmJdjWFSmmoR+OlxICdz2ormi1eXIpmMOAZWrQnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884439;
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
	bh=Ff5Ah81/1a8xW/8fJDyPpHer9BgsG2oKhqOYTwiuev8=;
	b=R5lGFAxaB2g9IC+PKb4gQpHjsquqqifhryPnATwwdR/hKgTC4TM6FbL7Ka6487alvmLN
	 YIkENLNFWQj2FkwmA7XV/8tHIbnbVMX65CnYdjtLFzk85H2k+J3noLrBbn20BmYcESu57
	 N2dze/TKmvUyDD+wK4Jj+yNe4iieQgV950EnnIc+WLfaTV2L9cP50kppWS6y0rQVLPyn1
	 8tTU3I4hXwheVRx0m9rE+RrsmsnxTltmbR9p7C1AMnbsYmT0E4GJBjL8fDnRO8voofEEm
	 C+mEAMAzitMFJp0ifyigR+wm4viypo5DO/xb9nHrUbcz45KXsD4j793vkTIXO/Nz9nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WiiOt+XG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FBBC606A331;
	Thu, 10 Dec 2026 06:33:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FBBC606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WiiOt+XG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796884438; x=1828420438;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=Ff5Ah81/1a8xW/8fJDyPpHer9BgsG2oKhqOYTwiuev8=;
  b=WiiOt+XGrupeM+jwHyI4oCSqLjRUFIaIiWtusdsl6WZa0QLZBLlmHdPA
   BPOQhOXB1xZ+MaW5DA441oU0spgiPVwAFPRUqujhxh4Sk75z3vbgoCUPb
   80dXW7+P2QLN8q9EPd6Phd42PzTE2c4qrL0B80HJqT7ZEVHUQOARb8fQy
   ifXcKi1uigUfAQLDU+40P4qTghvgvAuSIrf/8LeoUeWKp73LJqLXquUp4
   jN3L4p8iVpCDFSo7Gp9UnY1hZ1D7XkbDYilojzYqm2TE5q6eVhFEkZlBA
   UyWeGSc8etIYSE12pWFbLcdONxcUTm2tzKWCVLgr36KU0h7F3r4yRVcZy
   w==;
X-CSE-ConnectionGUID: ZVJ5y7v/TMuNPw1AJPBIrA==
X-CSE-MsgGUID: QTx1k9C9TMm1ty6bo5QIqg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5949346"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5949346"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 22:33:58 -0800
X-CSE-ConnectionGUID: f+7xy4+FSL6NwmUFMEw8uA==
X-CSE-MsgGUID: zrnUFMtMRRSUcyWDz4EpxQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15618200"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 22:33:59 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 22:33:57 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 22:33:57 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.38) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 22:33:57 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RC3JxsPSpIA8T1oy/MV9MzBtzFrEL06lOrthUdlC0jUwXmcAWA8jQlJjnOhRiQJcIdVnhzuZNadp4SQq+RdOEqPFq3AZd1AkebHlwXDcafYLkbja+33NTcW/u1w90ENr8XT1DJIirf6VUvsnoxdjZSVJDTxeT1tz77JsLY9fjMEKwSaibvcm3UgRhGXQNl6N8Cn3+MSfBhmF+bjMT6mzexD7nX+vkAdPrA9pmkPQkerVOP75QFtRl9zrP9+3yoDHMpoOAmrNkQvZnaSczEGPNphG2gqNEf7NNJPSZp7ouEBD7GYQe/sKyySAUonl6KERcRkTK4KO9LXy1EAEr2q56Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ff5Ah81/1a8xW/8fJDyPpHer9BgsG2oKhqOYTwiuev8=;
 b=BNdX4wNSOx72Tfd4STSrCzVz0Sj1pWO5hmIxtxQx1zqyvt1fqkcpQOLgvls5BFgag7dxeXYTXnvQPeS4hWIu4CNuEFGjb0abUtnCaxEvzewomnlYHby4qrMCudiHZaZ9IrM2/PSa+dJfiAhDkhhFK4lSx9913USo2tDvVFP//U0iVYgJ7EY2UVeLqCYcfuhHjm95tugPfl+qvjXaIdIkhecmJnZXEIzK29VCNiT9dbBj9LcpdMtFySfYeMSGNdZtAOX9BYwA8TI0iu9II6jUlQWuAj0qzT58dLWI1M97nViiFizeJPyVlFH08V4dQlYZ4/KLWKADM2kn6FHe4gQbBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com (2603:10b6:a03:4e7::5)
 by DS6PR11MB989080.namprd11.prod.outlook.com (2603:10b6:8:46b::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 06:33:51 +0000
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5]) by SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5%6]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 06:33:50 +0000
From: "Xu, Even" <even.xu@intel.com>
To: Emfox Zhou <emfox@debian.org>, "Sun, Xinpeng" <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
CC: "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v11 4/6] HID: intel-thc-hid: intel-ipts: add the HID
 device
Thread-Topic: [PATCH v11 4/6] HID: intel-thc-hid: intel-ipts: add the HID
 device
Thread-Index: AQHdgsrJ7eIv/CU9wE2r9fRFdTaTWbdV13ZQ
Date: Thu, 10 Dec 2026 06:33:50 +0000
Message-ID: <SJ0PR11MB7704CA52C43555B5EC3D1F8CF4542@SJ0PR11MB7704.namprd11.prod.outlook.com>
References: <cover.1796215044.git.emfox@debian.org>
 <20261203020433.2631656-4-emfox@debian.org>
In-Reply-To: <20261203020433.2631656-4-emfox@debian.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB7704:EE_|DS6PR11MB989080:EE_
x-ms-office365-filtering-correlation-id: 11b671e0-7508-4779-c3f7-08df56878dbf
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|261009220027099003|261022105027099003|261026140227099003|261021133027099003|38070700021|10067099003|261021123027099003|56012099006|261028144727099003|261102123227099003|261021135927099003|261009221227099003|261009221727099003|261009223027099003|261009223327099003|261021130227099003|261026121527099003|261026135527099003|261026130827099003|261022113327099003|261021121427099003|261022075727099003|261022115727099003|18002099003|22082099003|11063799006|5023799004|4143699003|3023799007;
x-microsoft-antispam-message-info: I3IYNqim6omLQvSNFgJkSsqfOA21xBYOxsimcJ++tneAVvdmTXhAcSRWT6Lh8+4t8eGb7WkCWjJK6/yIc53DOm+YoqV1b4O/zlsPlFEkPNVhQSHaVBeDo6TxyvhJRVrXAfMLa+yDhOIgEHATUxMiMGuEWoY/zc7Bv2MX2apm05d5/5co4/nGRvxIJzJMUAUVzlsVRrQVI3xs/q//mr9sPf/ZKF+B+5RM1D0Ffm95Bk7g09Jdm+dBKNuo0mBnAYWVZFUy0f1R8bybwDMioqMBIjPzHMMkz4+l/ECcT7+h73KB88C5JmVEynwdW1ovsl1lMnxoSjOCBZ4FJ1K4P6RBFs9W/R2sxEYzihHuixINxgPysVuBEnJsLWddkIg8euJ/LD+W7+8789itFnfJ8DawIjmXY1TToIK3JTl3hY4LeO39JI0BF1qzQz9EY8b6mw1MoLCwRTBkY1RitJ/i6nwmCEELB/5/+6kGDe8uJGorLWQapPW0QUzBfbtmmd8aqiRSf7obP5If0uhDYcGb7BEDLKXOrePVZY1gfCJV1KxqcqYehoeXJ9b9ygO3quSHtusFZSypGheJvTDS8s/SUtnDbczmlUgcgJJSkLyXMFd1uJtS0BZKm6RgedLU//ienU8q3ma/9RY+29K6nQT+cIn+beMhs7kWVUgEtchkv1ljsHRC/YWbZdmLVbj80OgMy9dC7W/440h9pDIm9jg/SipYFqq+0Y4VBYy48dEmm2l6HOs=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB7704.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(261009220027099003)(261022105027099003)(261026140227099003)(261021133027099003)(38070700021)(10067099003)(261021123027099003)(56012099006)(261028144727099003)(261102123227099003)(261021135927099003)(261009221227099003)(261009221727099003)(261009223027099003)(261009223327099003)(261021130227099003)(261026121527099003)(261026135527099003)(261026130827099003)(261022113327099003)(261021121427099003)(261022075727099003)(261022115727099003)(18002099003)(22082099003)(11063799006)(5023799004)(4143699003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?1hPu4A2DHs/yWZFVC+z8s16zAcwluuhl9uB448iTK6F73Qh6zVvGovUyl0Ua?=
 =?us-ascii?Q?Zf9s1otDQ6+QHg4RGNNKqzN24t4z2vcs+EJJAAZNFrftfWuO+rATbNJlTtzb?=
 =?us-ascii?Q?3ngT/TLs/MSFDSWajV4oUshfdM3pY+rzUlATg/5GU98MQoq8yjXjUt2vmKP3?=
 =?us-ascii?Q?au34GifWtl2/7WBzsIiS8fkBzVq6+uA70hXOKETHYBFE3zECrok+4CoL6AHp?=
 =?us-ascii?Q?iSipLega2IUushFbZvw/7u1Y1uSN22WFJWl4kx8YIr7Owk79KsryWk03MRTr?=
 =?us-ascii?Q?KVfdDsmUpOJO0MSYugINZDDL1gKnGf76XKv7TZaSYB82by6eScLG377Pspkh?=
 =?us-ascii?Q?9C5gnM5KWj7YvuxrcFitBIfMa+vlRixJ8Fy6s2wpsWDaZ1souOBt8wObbHeP?=
 =?us-ascii?Q?XYz2O5iYM7v3IW4bDZBbjCM4pPJill2EUB0wI5iL9dklwwssxtdVC9GHTOFd?=
 =?us-ascii?Q?GzJOVjP4RHyJLErgJ1nS6o6LOITmT4f7LgcEqL9gTY3ntAv47xzGqq3VO8Nn?=
 =?us-ascii?Q?KIFTjrOnVuiru+SZoKYU0va63TkWbDOxAji8Bh1Bb7iySE24100k+Rc7T0VT?=
 =?us-ascii?Q?pSzxgwnBiOha8zS2LX8ayF1ry9smijL4KrPGT8KTMyyFUFFfWpPzWeOXxtEf?=
 =?us-ascii?Q?jNdGS9d0LnQzKzgRYEiY0443eHJS2F3oENikKSvk30/k7y6BgSb3agkYhCV0?=
 =?us-ascii?Q?KN71NbQ6UwvRh7jGEmPGcpdXopDm2tau88D8kMzxOMzCzkxovEO2lz0zeuBI?=
 =?us-ascii?Q?mffCso/F+aC2TwBupm5eKwLnf3E9eVPCecdJUI3d8uKzS8TEySRafycz3Fmj?=
 =?us-ascii?Q?f4qyIMyvEGao0GeFWu4//aF0EQZk4fubj6uKqQl9WVGi5pyKa5Lt43l6h59a?=
 =?us-ascii?Q?VT5f84XSfvMvr2WaoysIdG9aUiLfRC1tUhIJcDgokQk2NFxZxiwOsSQlZi8L?=
 =?us-ascii?Q?G2ihba9MnMSzzYElc4KZuuZ/U7EYADZXkddzrXcVPHU8EGn2iNb641LHnKyo?=
 =?us-ascii?Q?wGZYcjqspsJhrSwHnJuZLeqpbkwPXKePBWWwK+q/upT1lkXay3K5GtnfAgOe?=
 =?us-ascii?Q?PaH1NAu1Gcu1eSFk5+0ORBeb+dubMj2924ttcrFEwg9CEvuQwnDX7n8fAOYI?=
 =?us-ascii?Q?86bYTmzuN9P/+2BrdVsIcPIqRujynj02VUn8g9jCdII4s4gcZpsUHbhqOdxl?=
 =?us-ascii?Q?o+XuTQ7mPlsWVSEFkmb/841TguVe0DxioFItiOpfWvldNDggs1v1kS07bTdG?=
 =?us-ascii?Q?7iGTyRuN2LeRYNfJkctU9PmEaqQwI9Ja3TG9C+3bZy6YXMg8z1Oubx8x2w3f?=
 =?us-ascii?Q?JEwqM//Ioj6IlqfW/bSv+rSS6hNLeeT95iQdasiSyWzSn9HiQOojvuwUm5cp?=
 =?us-ascii?Q?kQ2dRk+dyO9gZF0/2aQHP/VwMhn6+x2YYxc716VkKIqZ254YEia5QS9NrG93?=
 =?us-ascii?Q?F5dsuX3eZcRvAp6ux7VthHPDFOQfLKePcJc4VXGk1xmnEiL+BwVIKvB9II02?=
 =?us-ascii?Q?xMiH+REsaJTHcSrSZ1nGgTWUt/uGL2ehLBC9ExYESxF0s+6mGap4ukLHFSqu?=
 =?us-ascii?Q?j+q83+UriGQK8r+fGMld/E7RuoG4YWTYMF+GglU+8ESNjJLKFtlUf9LnMmq+?=
 =?us-ascii?Q?WHrH9KSvuEq7wVPszcZ/58SIItqgFTT+joJNBSQk7J5n//o8rqmWJyYhzwHf?=
 =?us-ascii?Q?zbTkT1F5yBUXEKM0YvRNf/ENqHwrtMFP+SoxJZHyqauRYdNL?=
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
X-Exchange-RoutingPolicyChecked: hhWdjN0V52sUyLcm1MlweVilwj85aM5xlNQdabvM+I5I6Rga0oJIC3QGDIExakvbSsh6fAX0AnAS0OBIvo4p7T+xbYNFCrC18lcJ4Yhn/j05MBYEvN654rrjb18hBaypKHsvmeOMp2lz8JM8Or51te95eazIOFS7brGheP++DCAm+0XkRUFNsgUafZTXZh+UGWcq0hfJYsb9Zdmoqp/k5xdjMvUTMFbRl3nh893v+akAoJ7daxj39SZa/FjoA6aDKeQ6En1LFY6UyPok2SN8tz/3nULAQU3FU3yqCP+PCOhWr7/7qt0bf6W/56huHjNx6MeEWXGijJZyIYFQrIfabg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB7704.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 11b671e0-7508-4779-c3f7-08df56878dbf
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 06:33:50.8147
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: t9E4ISYszbjGX1HB+jaOxhuXtILd6Eq7a/oIKu+Sfsi7mYiYuqfTqRRjiPV/l+GAJfDHQHve48ky22tilw5zTQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB989080
X-OriginatorOrg: intel.com



> -----Original Message-----
> From: Emfox Zhou <emfox@debian.org>
> Sent: Thursday, December 3, 2026 10:04 AM
> To: Xu, Even <even.xu@intel.com>; Sun, Xinpeng <xinpeng.sun@intel.com>; J=
iri
> Kosina <jikos@kernel.org>; Benjamin Tissoires <bentiss@kernel.org>
> Cc: linux-input@vger.kernel.org; linux-kernel@vger.kernel.org
> Subject: [PATCH v11 4/6] HID: intel-thc-hid: intel-ipts: add the HID devi=
ce
>=20
> Register a HID device for the port and implement its callbacks, with the =
descriptor
> and feature handshakes in ipts-hid.c.
>=20
> Signed-off-by: Emfox Zhou <emfox@debian.org>
> ---
>  drivers/hid/intel-thc-hid/Makefile            |   1 +
>  .../hid/intel-thc-hid/intel-ipts/ipts-hid.c   | 267 ++++++++++++++++++
>  .../intel-thc-hid/intel-ipts/ipts-protocol.c  |   7 +
>  drivers/hid/intel-thc-hid/intel-ipts/ipts.h   |   2 +
>  4 files changed, 277 insertions(+)
>  create mode 100644 drivers/hid/intel-thc-hid/intel-ipts/ipts-hid.c
>=20
> diff --git a/drivers/hid/intel-thc-hid/Makefile b/drivers/hid/intel-thc-h=
id/Makefile
> index a3d6f8b18..34e8aaeb2 100644
> --- a/drivers/hid/intel-thc-hid/Makefile
> +++ b/drivers/hid/intel-thc-hid/Makefile
> @@ -23,5 +23,6 @@ intel-quicki2c-objs +=3D intel-quicki2c/quicki2c-protoc=
ol.o
>  obj-$(CONFIG_INTEL_IPTS) +=3D intel-ipts.o  intel-ipts-objs +=3D intel-i=
pts/pci-ipts.o
> intel-ipts-objs +=3D intel-ipts/ipts-protocol.o
> +intel-ipts-objs +=3D intel-ipts/ipts-hid.o
>=20
>  ccflags-y +=3D -I $(src)/intel-thc
> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts-hid.c b/drivers/hi=
d/intel-thc-
> hid/intel-ipts/ipts-hid.c
> new file mode 100644
> index 000000000..491029468
> --- /dev/null
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts-hid.c
> @@ -0,0 +1,267 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * HID device for THC ports in IPTS mode.
> + */
> +
> +#include <linux/hid.h>
> +#include <linux/string.h>
> +
> +#include "ipts.h"
> +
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

Please follow reverse Christmas tree ordering for variable declarations.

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
> +		 * Both dropped the frame: try again.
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
> +static int thc_ipts_get_feature(struct thc_ipts *idev, unsigned char rep=
ortnum,
> +				u8 *buf, size_t len)
> +{
> +	unsigned long timeout =3D
> msecs_to_jiffies(THC_IPTS_REQ_TIMEOUT_MS);
> +	/* Given by the send below, which only a frame that went out gets. */
> +	unsigned int seq =3D 0;
> +	int ret;
> +
> +	/*
> +	 * One request at a time, and the wait happens without the lock: a
> request
> +	 * from the handler thread would wait for itself.
> +	 */
> +	mutex_lock(&idev->feature_lock);
> +
> +	/*
> +	 * The answer carries only the ID, so a late one cannot be told from th=
e
> +	 * next: after a timeout the channel stays shut.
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
> +	/*
> +	 * A refusal wrote nothing: the channel stays open.
> +	 */
> +	ret =3D thc_ipts_send(idev, THC_IPTS_TX_GET_FEATURE, &reportnum, 1,
> &seq);
> +	if (ret) {
> +		mutex_lock(&idev->feature_lock);
> +		idev->feature_pending =3D false;
> +
> +		/*
> +		 * The frame may be out there: its answer cannot be told apart.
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
> +		/*
> +		 * A reset dropped whatever was queued: nothing to wait for.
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
> +		/*
> +		 * Only a timeout leaves a frame out there.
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
> +	/* The raw request returns a byte count, which hidraw forwards. */
> +	return (int)len;
> +}
> +
> +static int thc_ipts_hid_start(struct hid_device *hdev) {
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
> +void thc_ipts_hid_remove(struct thc_ipts *idev) {
> +	if (!READ_ONCE(idev->hid))
> +		return;
> +
> +	hid_destroy_device(idev->hid);
> +	WRITE_ONCE(idev->hid, NULL);
> +}
> +
> +int thc_ipts_hid_add(struct thc_ipts *idev) {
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
> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c b/drive=
rs/hid/intel-
> thc-hid/intel-ipts/ipts-protocol.c
> index 9ef4b3cfa..4877ad87a 100644
> --- a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
> @@ -629,6 +629,11 @@ int thc_ipts_port_start(struct thc_ipts *idev)
>=20
>  	thc_interrupt_enable(idev->thc, true);
>=20
> +	ret =3D thc_ipts_hid_add(idev);

Don't think adding hid device in every port start is a good way.
thc_ipts_port_start() and thc_ipts_port_stop() will be called every suspend=
/resume, that means driver will create/remove hid device every suspend/resu=
me time.
This not only wastes system resources but also prevents the HID device from=
 waking the system.

> +	if (ret)
> +		return ret;
> +	WRITE_ONCE(idev->state, THC_IPTS_UP);
> +
>  	return 0;
>  }
>=20
> @@ -672,4 +677,6 @@ void thc_ipts_port_stop(struct thc_ipts *idev)
>  	/* Wait for a handler that may still look at the ring. */
>  	synchronize_irq(idev->irq);
>  	thc_interrupt_enable(idev->thc, false);
> +
> +	thc_ipts_hid_remove(idev);
>  }
> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts.h b/drivers/hid/in=
tel-thc-
> hid/intel-ipts/ipts.h
> index f27ad7f03..f9a09343e 100644
> --- a/drivers/hid/intel-thc-hid/intel-ipts/ipts.h
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts.h
> @@ -212,6 +212,8 @@ struct thc_ipts {
>=20
>  int thc_ipts_send(struct thc_ipts *idev, u32 code, const void *data,
>  		  size_t len, unsigned int *seq);
> +int thc_ipts_hid_add(struct thc_ipts *idev); void
> +thc_ipts_hid_remove(struct thc_ipts *idev);
>=20
>  irqreturn_t thc_ipts_hardirq(int irq, void *data);  irqreturn_t thc_ipts=
_thread(int
> irq, void *data);
