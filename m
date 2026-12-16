Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797410373;
	b=q6VRXlrAkbezUpgeOqXoHu2uuvnWVf2NjkflC3Bv5agho4gfGBGAi0cPqtYAUnuxQrlo
	 SBW0BoKvPs1apd7pkfucc70cBdMNYErfmTdMGdCnv3tC6r6jEAvWDSlG2TR5/W8GN/gaz
	 vl5InL5++fPQCOIB2N2D7DpkARZi1JN279r/fqOQ0LD58aUaggKDnDvi+OgNHVUv39sw/
	 6JXG6qwlpvma2ajNFe2x57Co4RJF+bYM+a5NyD0dUpHDYwps7tQiK9C4Glc3zcOfOARMk
	 pEXK317Qjuw/YDlz28RcSHwC+g80FHHy8LLnfltmIVHajXcsxAbuPbC9XY1uyGT+UDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410373;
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
	bh=5JVMbyP0XuAgEqyJGHrRs6TzratSOVv5Q6ipCId6UqE=;
	b=rKPklk+j+6UV3gQ2II8aamxoT0somLcgG4qum1HUK3JCBMI9njWUTTY+eWWWKFmB+Y6g
	 RAx46I5/XGP4hB6pYQIGzYlSciGpbQ95Pl4s/5DIyD/+priYCJUtxaDPl7MouI7/43nFE
	 QI9evovkQJzKjd1Z1q/khbd+ztd1ncDjv7dImpwe1SBjRMiKrSRYaW0OhEi/uBIdwguGW
	 /ouXy8sPGgiX/wYUse80UqPedsYeX7Prm+0/U5Ahjbw2e9gk7k3q88FbWryK7ZYGLdcNi
	 N8IoOC8BQncH5Hdc5tkhPyr8j4vf89cYlnLIJChzdQw5BqorayHyC9iQu4Dli7PrboQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=moxlH4Y4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDE16606A31F;
	Wed, 16 Dec 2026 08:39:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDE16606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=moxlH4Y4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797410372; x=1828946372;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=5JVMbyP0XuAgEqyJGHrRs6TzratSOVv5Q6ipCId6UqE=;
  b=moxlH4Y4fQ3p4FHQbywi+kyhxKhy861Y1Lmr6K1lo/4MbtbzmKovA0zq
   fPDdNVH6kN4KTBm9dGvdzb36vAUiUK8YGgHv4VHwb8j2rmA5Ye19tMVGQ
   opuscXxJJ3GGHGJxaSMDXcoxbtSbjK/C6sWkBiI59nxNE+DP7ShpKY1Nu
   IT5ME6bMxLRlwlNV2/BNbBWXbcipKFDIHdnBUSDtuKmzsTEVQAzurcQFP
   OYEOW8qsWAv9qsRgHSMwT5E9+V1QGmA6782uM8fLk+0bLYrW2imAV5LcC
   MKFVhne0K5RUALN1y1n9TRyEj9RpozsCflSu30PgFhsP48ekaXop1+i0F
   g==;
X-CSE-ConnectionGUID: mtalGVLETDGPJGlkO4rSMw==
X-CSE-MsgGUID: YVPz8j14RwKtKgBMSZmpAQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6488713"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6488713"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 00:39:31 -0800
X-CSE-ConnectionGUID: NOBNxxYrQkiJQ+TYH6hgmg==
X-CSE-MsgGUID: Nnrc8qg+T9ORB4Jv9synLg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="8804259"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 00:39:31 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 00:39:30 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 00:39:30 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.5) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 00:39:29 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hfZ0CS0F+Xhp41/CU2+EzdV5629xOce7449JWEolJRTf8ZakMwoat5Qk/ri6ku+/maPk++oeYiZawaGOXZNdCMqy5XT09DRjotM20ESPrC7Y/sRBn0XmSha6ymY8bakz+pn38QzRFwwlgWEjHxiAp3/omth6MmPCY24T9rmbdojiHhWQJhTSkhhMyOoska2zHDKRb/SZxDbXo4evUPaS+7A4BkzfrTB+PsV7/1uluRGYJECJGhLqM6fud3TdSbSNB/Kt0vEbrpBauhaeO2wXIJ7GH6o2UBImfZzUxhn4L8OcC+875h7dT1tG+5rkW20mhk3GICK0TfGGN475WjiLuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5JVMbyP0XuAgEqyJGHrRs6TzratSOVv5Q6ipCId6UqE=;
 b=RyKpdnH7Nra7GY8l1e/HRxwaBQ3L244D6GtZX9/+hU2Az2qwlLt4UNspB8XBP69yKFmB+FkRSXlcDv6Qg9LzBIvOapA8NtDfh3c7pGslnYVKPLJJUAo4mcp/Cw8OPwRL+9o+6mdB+d8J5DU9XqWPIlEcXppfg113tCp3kNsnHNkYsoZ+2YVCZAyqFgIrzc2g4dJkIkkrXp/sAxt5RoEYPpHttSTz/WfB1SGDV4OgkaI3qYYk4CIVJhA/r7B1f0O21g81Zk6oj2069q+k0vsUMYj3Spa6XmnYVi65T9l6C/22TM3pfj3SBYMiEWC3OJ4kzDnkvKVf+NXt4tEHfSj+cQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com (2603:10b6:a03:4e7::5)
 by CY8PR11MB6841.namprd11.prod.outlook.com (2603:10b6:930:62::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 08:39:22 +0000
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5]) by SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5%6]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 08:39:21 +0000
From: "Xu, Even" <even.xu@intel.com>
To: Emfox Zhou <emfox@debian.org>, "Sun, Xinpeng" <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
CC: "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>
Subject: RE: [PATCH v12 1/6] HID: intel-thc-hid: intel-thc: Add two APIs for
 IPTS mode
Thread-Topic: [PATCH v12 1/6] HID: intel-thc-hid: intel-thc: Add two APIs for
 IPTS mode
Thread-Index: AQHdiVB9zCl2s8ozRkm4FgR7mkxfYbdfVgRQ
Date: Wed, 16 Dec 2026 08:39:21 +0000
Message-ID: <SJ0PR11MB7704150E97F24AF2DEC56828F45E2@SJ0PR11MB7704.namprd11.prod.outlook.com>
References: <cover.1796968819.git.emfox@debian.org>
 <20261211091726.724817-1-emfox@debian.org>
In-Reply-To: <20261211091726.724817-1-emfox@debian.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB7704:EE_|CY8PR11MB6841:EE_
x-ms-office365-filtering-correlation-id: f6c072ef-eec2-4a4f-90a8-08df5b5014df
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|38070700021|261102130727099003|10067099003|261022105027099003|261022075727099003|261022113327099003|261028144727099003|261026130827099003|261021135927099003|261022115727099003|261026140227099003|261026121527099003|261021130227099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|6133799003|4143699003|5023799004|11063799006|56012099006;
x-microsoft-antispam-message-info: mBEwUjHC7HfP9kkzhdcmALxHlxS3FsgC6dyHBWOkLkomL8WMALzenm+Zqvf8I8iapb1NJXWVBWyOHw8RRPr6sVmapoflzECasXDQ+de/FJhHU1oT2uA9Tq32xuBrCGktGSsEFIaqsUHLwZHn0uemz9+Vb0cuIh5cRC/fX62EpnuiUw5YcNf8R1a69+lzO6Brp0+1Sh7dQ2aUfQeBz2mz80M5oUg1z/tUKt8J1316wjbGxSqgpaWpPrec16tajhVbsXY3qZxE5DGSu1+JvozuasgoR/32VgFV6pmxnDaFw6Ox7NEVGWz0B8tMJjm1rYeBQqpVXNL8siitlLOmdMJ+XqNoJmwYEBRmjswIuxsNZc7tvGo/6iG/vxI5vnVjYoKc+y4l1QTbVPVVRywIFVkdVZgdYwozROhb6WwpxdreFwvomWoR1YhzDYwqWKVgO8W8DhjkBASbmYlNIGHyq4KlB/bkdtjosKz8LGvzP6yey0Zcpa3/w1rbyb5v0qF5pYrkcGpcZz8Oknfx7W9AhkX9MXWnDxZyLVUNF2yYV5simQ/Z5JrP2B5XflVRmEBRCqjDUBv3GsBXJ5nStqeevDNeg3s/4EFU0OY0sAsJj4/ZlTdSkNBf4tCDds7Ug6nK21yDvuxFcT5RhdU8219wiqnkloXceiqctwIPynmgvYA2Iez/MfvL8DGfRt7pmLyqotUgglUUcgqRd1dYGYvYJBbo8eP9R6VRpajYdPjlX8QSn0M=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB7704.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(38070700021)(261102130727099003)(10067099003)(261022105027099003)(261022075727099003)(261022113327099003)(261028144727099003)(261026130827099003)(261021135927099003)(261022115727099003)(261026140227099003)(261026121527099003)(261021130227099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(6133799003)(4143699003)(5023799004)(11063799006)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?vBT6pzSscGkIROdX5YEpwlijrSWEAGdgUqiws+ZigBzRNnIryD5q4gBPufkO?=
 =?us-ascii?Q?Qm/8pbSPmP/xRji0gc2Jx17X5S1aDvVxL9XZsvV9hDCLwmKdfS4fw682vsvv?=
 =?us-ascii?Q?3kqwuySCBTNhWautm9cbO65HNC/LESOQYrmp6fwp/VO1QVVK+ZxYGPuHoreZ?=
 =?us-ascii?Q?duyBUrFsOYcsTagL+RPBwcJU2EbxvBfSmksmkB4/NCtfVAhiaRnTO9PgNk3i?=
 =?us-ascii?Q?NYF9GamRo4vqRERKdZXx2jr34cV/rNIQR3Yy/0Dvetfkh/1LKg3lVATsAP6J?=
 =?us-ascii?Q?9bTPPvICyCb5uq/8BJEvdRHXPgy8LFviJ5mNWP9vFbGbuf5sttKgXg9oSFGj?=
 =?us-ascii?Q?RQW1fs94hvfn5j3W0mpy41paFHRXqgzcN/JNWmeulMXqjpOSc7IkEiDW8Xmi?=
 =?us-ascii?Q?8mLtAap2H+RsDAgqw0Q5z4PhicvENS7WsrWtHNXcNWehEN2jv5MocHqH1/hh?=
 =?us-ascii?Q?W4G1TdVPMyz91TwakNGFmvF8g7Oj6qi0PRILpVtrF3aL1v54+5RvPGn46Me+?=
 =?us-ascii?Q?hWzz0cVMSqdApSMMsC9FfxDyhIczZD7L1xD6c6YVzKuiV1GsTnVmA5KQJ2fL?=
 =?us-ascii?Q?rUFhJ/HcpEua5tqOG33VZ0jhEI+fafkWhxT5Y11tBqWM/1vLLGEa6asAbxxb?=
 =?us-ascii?Q?SGJ+K4lsjQs38aYhpTDOIqDBiFtsmIKAjf6FT9s68Lcq7iw8fZbNSBXST/s0?=
 =?us-ascii?Q?AA5UL/RbLMD9WlsXUTzbZ4XxSLwybaRa93FRLv6Ri/GGX+pP/zNyUCebuWq+?=
 =?us-ascii?Q?m8fSgbmsmXXrBCyTRS7b1sChrbLLu0OeyZCY3oUlP5nNdjS+llqR2BruFn+9?=
 =?us-ascii?Q?qf+INhtEn1/QV31UXoY4f9+vos+NXdrEwLJQaRDErXEfWuYnA2rQ7ZMjsVKw?=
 =?us-ascii?Q?AXrJUGDwNREuCqRywN2udHjv/nNA0gSMtS0lJhcScNi2kPNAR+5KBbMECHrg?=
 =?us-ascii?Q?dyOZ7UOcSX1q/VwSpT43OnGh+OgpSS2ZPjqTEud/28N+W1gOWYwvzlic+QhG?=
 =?us-ascii?Q?N1w7myi1Q7JlG9gmJFMkkU9Tytgm2TB8Vbk3iez7cH8M4cwsG80hdOxF+P9U?=
 =?us-ascii?Q?mz4OyDyiDQTDBS8BrZweJY+UsvFZwRdNgIj2Q3PwKm17Tx8i5pO7lxv+pFXN?=
 =?us-ascii?Q?J8UJkhmPDbPpArqlAt1OfqCVzlnB94B4A4MqPngnzDjHQZSvmBRe7VS+xT5B?=
 =?us-ascii?Q?H272uhSUv02To276ZGSyyGO045elt07gfdD+OkdtfVu1fuMwL3xwndh8o4Ey?=
 =?us-ascii?Q?b7M1h5oIxvO1KY8WHfcgZRO681LuBU1JdEus7VTV2IY/Z/ZcUPUkxMVbvkch?=
 =?us-ascii?Q?Eweg1tfAR9QQ5WgxhFKH/lF3uiILRaakoqDFYgXC28cvIAQ/AqJOQX/2gyFB?=
 =?us-ascii?Q?ktmAyukmZoQARajvfK91yBAXXZO3X+GNS8ImVDpf6/5NVCxubIcT1m4HgE/K?=
 =?us-ascii?Q?FDbrSdsJeeo8vVbcf8O9VfHdZGZCY0jvzk+lHzcwGXHAwYKExJLNJb4L6XcD?=
 =?us-ascii?Q?4xCeluHYLYvgtITad9LNXwBAn3hdjp/2vfbNjDfg8AoXklokTHvCNacDhm5Y?=
 =?us-ascii?Q?4WUz91b6MtxmZlDzttlPeEl/SXlPagHqbXt72KZT4/SOJZoZNrYVSQ0DBRlZ?=
 =?us-ascii?Q?BTTHqefKJDRtZ3ma1Pi7hVEZpO/p0QVYtcPyHTCk2MCkobUV4hYMPMrmqAIA?=
 =?us-ascii?Q?KBjrcf/igeNam+3HDZBRKqXlewYJxnAD6LwQgHAemFZBA4Mi?=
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
X-Exchange-RoutingPolicyChecked: CrCciIKVcnmRtescFhG+mJuS3Ft8Z8Vb4GPzhOIzfh+M3eMfhsn4AoyHKHD/3m5eReZeAytq1YLIskJECHolIGvyR0RwUPfm1Fj7z+LwUoUx2+qqoh8h/q5BhOa0+OABmqHQYBDaMW/wqeWP5zRMeHSe/KL58prQk/9MPLSR/g27Yw/rgcG1FPCpIVbcmTFxIA6jUK0n3RODZi3GkcKhZm2ck3phid3sS/iF42Y6yTKUl0DArvZV5y30xkygq3LTNLQNeAgUXbvhWVcgGv2gllSRUGT3siJzvnqe1SUXo5LrhQA4ZxnhWOPqExpYRwlGATMRZ2hDNSblltI24MJMLQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB7704.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f6c072ef-eec2-4a4f-90a8-08df5b5014df
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 08:39:21.5352
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Ftz8G7MLUwwdzdq4RvxueJwTLmXN+L66PCFFVVyJOzj+YpGHl4EH29f9FH4ll3sjRSqeoswnmkjrP+9ULxDUbw==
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
> Subject: [PATCH v12 1/6] HID: intel-thc-hid: intel-thc: Add two APIs for =
IPTS mode
>=20
> Add thc_supported() and thc_tic_reset() to allow backends to check the po=
rt
> capability and control the touch controller reset pin.
>=20
> Signed-off-by: Emfox Zhou <emfox@debian.org>
> ---
>  .../intel-thc-hid/intel-thc/intel-thc-dev.c   | 55 +++++++++++++++++++
>  .../intel-thc-hid/intel-thc/intel-thc-dev.h   |  2 +
>  2 files changed, 57 insertions(+)
>=20
> diff --git a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dev.c b/driver=
s/hid/intel-
> thc-hid/intel-thc/intel-thc-dev.c
> index 03d3b60b3..67541ea22 100644
> --- a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dev.c
> +++ b/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dev.c
> @@ -1111,6 +1111,61 @@ int thc_port_select(struct thc_device *dev, enum
> thc_port_type port_type)  }  EXPORT_SYMBOL_NS_GPL(thc_port_select,
> "INTEL_THC");
>=20
> +/**
> + * thc_supported - Tell whether the port has a touch device interface
> + * @dev: THC device context
> + * @supported: Set to whether the port can drive a device
> + *
> + * Read the capability bit of the port control register. A port that is
> +not
> + * supported answers nothing on the bus, so this is worth asking before
> +the
> + * port is brought up.
> + *
> + * Return: 0 on success or a negative error code on failure.
> + */
> +int thc_supported(struct thc_device *dev, bool *supported) {
> +	u32 ctrl;
> +	int ret;
> +
> +	ret =3D regmap_read(dev->thc_regmap, THC_M_PRT_CONTROL_OFFSET,
> &ctrl);
> +	if (ret)
> +		return ret;
> +
> +	*supported =3D ctrl & THC_M_PRT_CONTROL_PORT_SUPPORTED;
> +
> +	return 0;
> +}
> +EXPORT_SYMBOL_NS_GPL(thc_supported, "INTEL_THC");
> +
> +/**
> + * thc_tic_reset - Control the touch IC reset
> + * @dev: THC device context
> + * @hold: True to keep the touch IC in reset, false to reset and
> +release it
> + *
> + * Assert the touch IC reset. If @hold is false, wait at least 1 ms
> + * before releasing it.
> + *
> + * Context: May sleep when @hold is false.
> + * Return: 0 on success or a negative error code on failure.
> + */
> +int thc_tic_reset(struct thc_device *dev, bool hold) {
> +	int ret;
> +
> +	/* DEVRST: 0 asserts the reset, 1 releases it. */
> +	ret =3D regmap_write_bits(dev->thc_regmap,
> THC_M_PRT_CONTROL_OFFSET,
> +				THC_M_PRT_CONTROL_DEVRST, 0);
> +	if (ret || hold)
> +		return ret;
> +
> +	usleep_range(1000, 2000);
> +
> +	return regmap_write_bits(dev->thc_regmap,
> THC_M_PRT_CONTROL_OFFSET,
> +				 THC_M_PRT_CONTROL_DEVRST,
> +				 THC_M_PRT_CONTROL_DEVRST);
> +}
> +EXPORT_SYMBOL_NS_GPL(thc_tic_reset, "INTEL_THC");
> +
>  /* 125 MHz / (8 * N), with the low frequency bit set. */
>  #define THC_SPI_FREQUENCY_2M2	2232143
>  #define THC_SPI_FREQUENCY_2M6	2604167
> diff --git a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dev.h b/driver=
s/hid/intel-
> thc-hid/intel-thc/intel-thc-dev.h
> index be8a9605d..1b392c6b5 100644
> --- a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dev.h
> +++ b/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dev.h
> @@ -135,6 +135,8 @@ void thc_ltr_unconfig(struct thc_device *dev);
>  u32 thc_int_cause_read(struct thc_device *dev);  int
> thc_interrupt_handler(struct thc_device *dev);  int thc_port_select(struc=
t
> thc_device *dev, enum thc_port_type port_type);
> +int thc_tic_reset(struct thc_device *dev, bool hold); int
> +thc_supported(struct thc_device *dev, bool *supported);
>  int thc_spi_read_config(struct thc_device *dev, u32 spi_freq_val,
>  			u32 io_mode, u32 opcode, u32 spi_rd_mps);  int
> thc_spi_write_config(struct thc_device *dev, u32 spi_freq_val,

Reviewed-by: Even Xu <even.xu@intel.com>

