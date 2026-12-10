Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796884438;
	b=4kmvE3Ro4iYPSb2mtS/JrDSPbS/HF6mNAWXrptM7qJA7JSmCu2oBTUxJNDOSBR2L/UNU
	 BDelxfV2r4YGqSkkEBQ5wKa5ocdnMRV+zBKGA2eKwEM1s/ghfs2A00NRqAE8rywH8GA7K
	 vXAqMA3l8fAk5ZLjqhDp4BcbSip3kxV7BcqRq4dw7whzxFPJug/Yqtod0PbpDC4Z1Yfw/
	 C9UGutcCnvYgfUxBKp3liWcxM46XYNXbVPDm2gv8XWAFxSo4UH6Qck5t0xXj/6M+mpolm
	 jKLH6y+JRCUecGLacMjfYDcNup8mAFPZXsOGZvENkwrzOiHh2d4zb7b9i2PVrruFW5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884438;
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
	bh=zSzVi5RgOd5CLDpczt3HtT4LxKMxCcnCN+BUPMel700=;
	b=DnIzH64VxONU5lzPeteFulOxE2k2frdgB0udPfEFg0qg8RagdYozd8X3ABQiI+NqJBdy
	 1TJI7cHtemBmhDJE46zp3MoDwtShVEZLoK8l9QajmsGgBeK7U+W1ze0k38/TsC/oBqclQ
	 6y/w90LZL6kB1aFDkqjRf5v+BZA2FzwhgIurJ8VoPiRUaBsJhOut2qTNWEA+6ocBRdLn0
	 zwBfqh0sAYcotz6wT5NzQuL3SLBc1/JpbBhEsaPn/SB0SGFpWG2GfGwc0v6IkOtXrfvYX
	 2CPK1TV35qRDCmZJ55RvmZ8gXCkgSXV6BOnS0rWC8UcKX9NNCW7JhjF95HPzOXbFwxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jtXBRgXx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D10EB606A323;
	Thu, 10 Dec 2026 06:33:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D10EB606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jtXBRgXx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796884438; x=1828420438;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=zSzVi5RgOd5CLDpczt3HtT4LxKMxCcnCN+BUPMel700=;
  b=jtXBRgXxsvPrDI5zZEbPsYQMCugrjvHrgHGe1baA6BeASooGm+b303CU
   P+SLGBLIKBtoBrCLxMca4zZc/PzC/UgrW0PG/qX2xVPh3aa7fG6nwSUG/
   FEJGeBDfVixzvkXV7iYNKo0nD3ukJRkC3PXDB8KZlH88sndN4Dgnhq9pH
   8lnIK6p66hpjVsOiDsByhQ2qqnaCCVRldQ5i0lm4QdKizOKq3ueyxGjkP
   GWTHXVE+xpppwsIM6i+AuS07din7OoJCzH1vjyOGfaRjRXzXdKBaXMofo
   oAcdG+WLPoa5f0BdHC/sVuMRc7wwTDkwaxsi1lo3BOdxnSuI9Hi8l6qPc
   Q==;
X-CSE-ConnectionGUID: xyKXn1AyR8ib+1zmUgIpUw==
X-CSE-MsgGUID: an4NJ49XQUSEhByAl4X8jg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5742623"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5742623"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 22:33:47 -0800
X-CSE-ConnectionGUID: SvV+pwTTQNCkwMuHeEJIaA==
X-CSE-MsgGUID: c+aKN5L2Thygra4Qxa4k+w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15461311"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 22:33:47 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 22:33:46 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 22:33:46 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.15) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 22:33:45 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XCELYxWFiW69L4xA9qo03ztP2IUt9N1QDgI0TuIZLrGvMPnJ3CmMF9bsNiu/sbRuO4TNuMdIa2d8foGiIBhyVPDTpkq0jgZkdTl5P1+t9Od20k1yehnlwB6S4jXYwQbNxW+WK/EuSXpW4Xi3P5vcV/1YqFmh+qeJiEVtiZ51xJiygW50nR9kqQnAsst57Lhr/AKiCms8t1ILj3h4eGrGAmHAPt63kHBQyHzWM+3GW7tY9aBux0GrezVVvduGkrMrTK+BdTQ8n2OlSnNd6WzBFMfkjTSTJJ+m/U4ChiKoQInQDkvrDddJxRrA1ZGbYuSlT+ACT/efocRAXFiw4yjNMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zSzVi5RgOd5CLDpczt3HtT4LxKMxCcnCN+BUPMel700=;
 b=ytljEtW1fZF4i8bj0MblwmlYQIWS+N/9AGx5dyNrJX0lASpB6Jhv52IX4jyHXVAWmdjQFIOtZtMKLqvpLMWbBrOsccWK2iGA8+ix1q9EIIY5IBpazYEn7n2Wx76g9bHwrMM9+rl1D7dqhKeGT/Zm9YpbeAuBpfWan0zglUl/323XiN8odlGTinbJIPl7JcdPK4tngen0hNF9Ty5lm7LziGXorJhaEGDPIOLy1uDuNEotnkjmJPL/aw9e7IFNQTnunZ8fY5NN3EmZQOcvCLTTeRiBEGOIq/wc9r7ytJh3mC0c2VAwiTR7bqhbfj4gkeBSFGUule03ZIpRq/mdCP4dlg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com (2603:10b6:a03:4e7::5)
 by DS6PR11MB989080.namprd11.prod.outlook.com (2603:10b6:8:46b::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 06:33:42 +0000
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5]) by SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5%6]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 06:33:42 +0000
From: "Xu, Even" <even.xu@intel.com>
To: Emfox Zhou <emfox@debian.org>, "Sun, Xinpeng" <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
CC: "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v11 2/6] HID: intel-thc-hid: intel-ipts: bring up the port
Thread-Topic: [PATCH v11 2/6] HID: intel-thc-hid: intel-ipts: bring up the
 port
Thread-Index: AQHdgsrI8TAzVKLZEUO/ES0C5VWjlLdVoynQ
Date: Thu, 10 Dec 2026 06:33:42 +0000
Message-ID: <SJ0PR11MB770454E76419CDB6E3E1489BF4542@SJ0PR11MB7704.namprd11.prod.outlook.com>
References: <cover.1796215044.git.emfox@debian.org>
 <20261203020433.2631656-2-emfox@debian.org>
In-Reply-To: <20261203020433.2631656-2-emfox@debian.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB7704:EE_|DS6PR11MB989080:EE_
x-ms-office365-filtering-correlation-id: cc473d8c-98c7-408d-f361-08df568788c0
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|261009220027099003|261022105027099003|261026140227099003|38070700021|10067099003|261021123027099003|56012099006|261028144727099003|261102123227099003|261021135927099003|261009221227099003|261009221727099003|261009223027099003|261009223327099003|261026121527099003|261021121427099003|261022075727099003|18002099003|22082099003|11063799006|4143699003|6133799003|3023799007;
x-microsoft-antispam-message-info: gZCNMWBf02+AzlETBAYxYTXwnbScsYFvh6uD/ukAuUhk73CduwT4voLqCC3cUDDu+OKBYC+peUufQNa0jmXJgWeft9rSznFoUZY3FQiT1s2qgAro9pofXaVjwuuk26KhKGPxPlvuWgglXsotiMCmD4+lgMk9cLhl8I2Wq2x4yvSCa/p27PTY/UEUEhoAKT7oq5xr8Rx+PLKnNsVDBjBn51ceZCRLy1xR60rdTLwSxyC7oa1Kp3wA7WncDxOycISh9K8iPG5BXYjHtM3P7pPb+DiDw1S3H08ynsOvMIhSXv2CHPxUQSuArpNbsQHduWVDOtBIMY+RvxNUoeIBrl1s1ABKQYg9oOPKotI6zOcrOZZdhMnUpfBbRIvyG0GgS5HMk8kcxYTiwQITH0miR9XYPRIKCfKTtSFvf6VEM9PZ8uy1gWJl6v2NYzGTUO3h2NxKY9U4IuuC64l2K6b2IeVntkxUBCy/fvxy2XGfEkz0EPPNdprXsSmPdnJu30JTitEoYlMTsed5XqHV2ZTVQ/gOWTEMH6WWq1kMVijv1JY0Z9s03hcsW5sh/KVB7FTxEmOwlCP/OHezsevbRFuS2lpPqHQdbzjOIgXDjIdqSj2r/wabZRvhimRCOq6DT8lGMqVQgdjw3Q9V0mfPygqi9aw2EqrEhL9XR0rYqoWpSTO02dSGLs7xlThhbi/VM863YaVVTYflvnJ0MG9Gfs4XOantW9G4yhfxSWgXtPc+7ctdKAI=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB7704.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(261009220027099003)(261022105027099003)(261026140227099003)(38070700021)(10067099003)(261021123027099003)(56012099006)(261028144727099003)(261102123227099003)(261021135927099003)(261009221227099003)(261009221727099003)(261009223027099003)(261009223327099003)(261026121527099003)(261021121427099003)(261022075727099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?Cwy+3HYMshZ9Yvlp+kwzpAFnr/+FF5oxtP5ebts9Q77z70UxSLW0GCywTXSY?=
 =?us-ascii?Q?8DkgutaeOpq1RykoK7/+/qFikVPiUPOMIcPLeEzwB1v+MYSP+VGpt5b7YYGQ?=
 =?us-ascii?Q?XMmvwdMryXJDThOGIWu9kfvYwf9i0ihxeBjjUHvakORrE5D4mTm8drrDt2wk?=
 =?us-ascii?Q?FH1KybKzw7pZCFfJ5513z11tgX9ZSMzDdsUUkKuXYYuDfo4xeVTPaOSo0Co8?=
 =?us-ascii?Q?/pyeWYfOLtcfr0k6EPnqM0LDGZs9I3LJDhfXbkNovROnLf56R7c9C/fzU/MQ?=
 =?us-ascii?Q?TAuAGQrnkYfYc33lqfQq/28x9aAQO3soxbJmhRm+sIX0ovIndVdJm2bFQExl?=
 =?us-ascii?Q?wkZiHoaa0zN3zRJvQYkr0yWm3oJtit6asDuDu2DuVUJ41IMaX1aa42N3LBR8?=
 =?us-ascii?Q?35xzMt+JuZokQ42kQFMRfoYTAIMuD2qmOpZX7l3YtbJMpJXf8DTooTBujQjr?=
 =?us-ascii?Q?3irV806y7DDVJLWpV7irt7putfh6ZwpMLqDC20fK0t8NdKx0y3JBQOE2FMoy?=
 =?us-ascii?Q?gIB19qhor6haODIafWkzpGtJPh2BrkekgdoMhZQ5xykhxD2caMiXBlYZCb24?=
 =?us-ascii?Q?nqLYcOdMmYBWvjIkBNkQsT7evMPfoMGST3GSkqxXi94hTjC1XRasATJ45xrZ?=
 =?us-ascii?Q?WUSYCx6v2o188bQl54/BAxiZM6R2NpGQ3rWSVnGiwHx+9eylPKlEGoH197Qw?=
 =?us-ascii?Q?BZtFSufhDgWDuGZZFS/mYTd43yFT6s/evUUB9fzw+BtPotiTgeBTG+TDW6rB?=
 =?us-ascii?Q?ozJKPY0VdwCWSm9aYIJNt8+gZ7l8/RYFKNFNQ21azsg8b2lSCBoHzRN1z17g?=
 =?us-ascii?Q?7kQ5FxwY9EV1beNZoQWi4gNVXln+dBYhIYkzCom1fD40+BoCMVh1aflN38ra?=
 =?us-ascii?Q?DNPoyCkavR2mSarjweCOP5AsgaBJEIicqXXU62QtdlY6y1gzY1uFZCP4HmFb?=
 =?us-ascii?Q?orxwraWd0mOTkPfE5DLOl22t5CGbH7fgMtFtstGcs/7sn3oo+w3Nv8x7QOFI?=
 =?us-ascii?Q?e0ZIZKOrG0kwES7c3PfVVGVe6hDbvHh5RzzurFDLRC7TkNI+WJTR7Ttuj/Wr?=
 =?us-ascii?Q?RNgfwO3/aEim2Z4Ja5/D6EgT7H27ZVfTjvNYdbS3XZb9YNxjFnAMWMbBA4Ar?=
 =?us-ascii?Q?KExrzl7zpQfrVhzwdAo+HRS0FcDIIPCzf5Qfnhe6BLytPWxME3LNLH2mpknW?=
 =?us-ascii?Q?Nl1mVd7pf2H/LdVSYMBtGGvRoenJiFIzJpNtVWgvqMepwT1N55H78AzdkU/m?=
 =?us-ascii?Q?k1mdW1pLIroLw9xGd8yPtERMxYSknZNlDnSpyymzoOuRlaiOIfm0xdLeuHL1?=
 =?us-ascii?Q?lfMyL/2y0MeW+YAkQZiuiOOaarid98jOcjijlRGYgMtwa8P0vt4G3B9ayB78?=
 =?us-ascii?Q?46VyvMMgJBD0wEOibWWvOjf92lYdrW5lam7C2mY25PPP6AKaMhoBEsK+Qiir?=
 =?us-ascii?Q?yBtr6P3OAOf4wWSi6TrN2FWmc2pAMqVMxReG8bMV6IHymVBkBsLVS7QURv2W?=
 =?us-ascii?Q?NNWVzkBUktID/e5p2tYcVciRGedt4GNo/fsY7vWH4wV6FwpSf6IfeX5B9Hhi?=
 =?us-ascii?Q?q/zADRfDkJVOUN/eiYBGA/pAXeBNL1hQVZ6LEgc4m+zgrqFbLm8b/P/P8i9K?=
 =?us-ascii?Q?6WTak68jwbTQR5Yv6g76SUa/Nw4bZ4A0ja5p+pf9X654hx3YuLz30BYTOeq/?=
 =?us-ascii?Q?ZxScRLGiODNKiru4046Hyj9Uck5Id3ogLpSEFneFmQS3M4bo?=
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
X-Exchange-RoutingPolicyChecked: PGkgBdIG+0ih9BlSTrG0rU1Dl2arFEZQVZtvr6EKQTIQXa3ahYKg70DaOQv5uCuKCceIfmW4+CKABBBeJAOtq3cRptGRJfFOy+8VCKAGmtXZqFYn1Z50hzW4o7QM51VOjmFj9fW6xoxcP8f7MySkSA0f+6GuKwoMXGDLYs8VeNJ/gTdhBskm/AvTjOvyXjGR8uwkeDxl71YOZtrqz639q9wb2B5sRd5aZXQ9SU7gM4cQuJ+vOUMjIypMewAPNToRM5pmyLXbtjEYNze6fFZsNqnAWChCowxXjE5x4OdHXsw8aXi3jTPgzfEHzKjVLZCyb9adrE/J7e1p/9JE5GZkpw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB7704.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cc473d8c-98c7-408d-f361-08df568788c0
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 06:33:42.4472
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: SbkJW5vaHHdmds+qmBzKehEHRotcdeiPIWS8AuyJfcCZ9o2oAVo3kQPihNF5bFRkST7EY6PNV0/mEilIJjq5Og==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB989080
X-OriginatorOrg: intel.com



> -----Original Message-----
> From: Emfox Zhou <emfox@debian.org>
> Sent: Thursday, December 3, 2026 10:04 AM
> To: Xu, Even <even.xu@intel.com>; Sun, Xinpeng <xinpeng.sun@intel.com>; J=
iri
> Kosina <jikos@kernel.org>; Benjamin Tissoires <bentiss@kernel.org>
> Cc: linux-input@vger.kernel.org; linux-kernel@vger.kernel.org
> Subject: [PATCH v11 2/6] HID: intel-thc-hid: intel-ipts: bring up the por=
t

HID: intel-thc-hid: intel-ipts: Add the IPTS driver framework

>=20
> Add the port driver: select the SPI port, reset the controller, read its =
configuration
> block over PIO, apply the SPI timing it reports and enable the touch engi=
ne.
> Teardown holds the controller in reset.

Some THC ports communicate with touch controllers using IPTS framing
over SPI rather than HIDSPI. Add a IPTS port driver to support those cases.

This patch adds the IPTS driver framework with PCI device matching and
port initialization and teardown support. This prepares the controller
for IPTS communication using its configuration block.

Generally, a commit message should concisely explain why the patch is neede=
d, what it does, and any impacts or limitations (if have).

Hope you can go through all your patch commit messages and refine them if n=
eeded.

>=20
> Signed-off-by: Emfox Zhou <emfox@debian.org>
> ---
>  drivers/hid/intel-thc-hid/Kconfig             |  13 ++
>  drivers/hid/intel-thc-hid/Makefile            |   4 +
>  .../intel-thc-hid/intel-ipts/ipts-protocol.c  | 212 ++++++++++++++++++
>  drivers/hid/intel-thc-hid/intel-ipts/ipts.h   | 140 ++++++++++++
>  .../hid/intel-thc-hid/intel-ipts/pci-ipts.c   | 124 ++++++++++
>  5 files changed, 493 insertions(+)
>  create mode 100644 drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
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
> index 000000000..5d3d8d400
> --- /dev/null
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
> @@ -0,0 +1,212 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Transport for THC ports in IPTS mode: plain SPI with a private framin=
g.
> + */
> +
> +#include <linux/delay.h>
> +#include <linux/string.h>
> +
> +#include "intel-thc-hw.h"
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
> + * thc_ipts_port_start - bring one port up
> + * @idev: port to start
> + */

Not full kernel doc format=20

> +int thc_ipts_port_start(struct thc_ipts *idev) {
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
> +	ret =3D thc_port_supported(idev->thc, &supported);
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
> +	/*
> +	 * Free tables a failed reset left behind.
> +	 */

Use one line comment here.
=20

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
> +	ret =3D thc_port_reset(idev->thc, false);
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
> + * thc_ipts_port_stop - tear one port down
> + * @idev: port to stop
> + */

Not full kernel doc format.

> +void thc_ipts_port_stop(struct thc_ipts *idev) {
> +	if (READ_ONCE(idev->state) >=3D THC_IPTS_CONFIG)
> +		thc_ipts_touch_set(idev, false);
> +
> +	/* Keep the touch IC in reset until the next start. */
> +	thc_port_reset(idev->thc, true);
> +	thc_interrupt_quiesce(idev->thc, true);
> +	WRITE_ONCE(idev->state, THC_IPTS_DOWN); }
> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts.h b/drivers/hid/in=
tel-thc-
> hid/intel-ipts/ipts.h
> new file mode 100644
> index 000000000..f8a55ac45
> --- /dev/null
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts.h

As you already splited ipts.c into HID part and IPTS protocol part, I'd sug=
gest you also move HID part and IPTS protocol part out of ipts.h and create=
 two new header files for them, and only keep PCI device/driver related def=
inition in ipts.h.
It will be clearer.

> @@ -0,0 +1,140 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +#ifndef _THC_IPTS_H_
> +#define _THC_IPTS_H_
> +
> +#include <linux/bitfield.h>
> +#include <linux/bits.h>
> +#include <linux/build_bug.h>
> +#include <linux/device.h>
> +#include <linux/interrupt.h>
> +#include <linux/types.h>
> +
> +#include "intel-thc-dev.h"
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
> + * @THC_IPTS_DOWN: no controller, no buffers, no HID device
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
> +int thc_ipts_port_start(struct thc_ipts *idev); void
> +thc_ipts_port_stop(struct thc_ipts *idev);
> +
> +#endif /* _THC_IPTS_H_ */
> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c b/drivers/hi=
d/intel-thc-
> hid/intel-ipts/pci-ipts.c
> new file mode 100644
> index 000000000..5e826d092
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
> +#include <linux/workqueue.h>
> +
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
> +	ret =3D thc_ipts_port_start(idev);
> +	if (ret) {
> +		thc_ipts_port_stop(idev);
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
> +	thc_ipts_port_stop(idev);
> +	pci_clear_master(pci);
> +}
> +
> +static void thc_ipts_shutdown(struct pci_dev *pci) {
> +	struct thc_ipts *idev =3D pci_get_drvdata(pci);
> +
> +	if (idev)
> +		thc_ipts_port_stop(idev);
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
