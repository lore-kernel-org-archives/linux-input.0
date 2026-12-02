Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796192484;
	b=LvNPEVLE/2BP0wqGg5gGVzJ5YWdO3y3jDVowbN2dFMprRPC4nNT+0v5DpGAMTZFeFgFx
	 21lsaaO3S8ZmtI0rnrDhFTz/RyeCupILeicZ5JOnkI+RfmVBhn/sKL201gPdqRWBTw6hH
	 xpwenfjgpfzRSJC86H+lEbJQjVq1hFaSKi1HSTiofAkXsuIP8QQ0A292z0VzZpSphjQCg
	 EwSpKtYVga5lkQVvJav47GEf60u7v3hpVjGaG7oUrkw5da5FX8KUK3rWNlf/sMtPOyfcY
	 CreyASg8+YL3CqD4TEKSZcn0sZC+OzcIzTqhnYNnG0UsQwR75czt3g/YxhR7/xWOttQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192484;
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
	bh=+q3Bl5FUNjBj59ATfp5H5XiUxbQM6Dllpj4OF3jgKqA=;
	b=olGpsXv6iaqkqbxqJV1S5+auoxZZZZ1STSg9N/WZOKuAiBh2qUXYHd1U+FWVrCkLG20N
	 BCcGldyqus8/vW6eEMU2pNilTnV/7CgaPMNlaoWmpRTby16R8Y+eiGby9OExoMNU3rFlu
	 35lOQFsdm9EqU+KxvnBk3L+j5cvC1JjMbewaUpigljDGDse/UJH3d8Oy2kXtFqnkNmAD7
	 FzCLsx7xZdctXTyfiS5w5IWDD2kRS1QmcSyGAF9JUsaBWz4PqcFCJGl57I5I6DJaV3qrM
	 AqpCoT/Jn9X6xqk3GAsagCHmDEM29Hyi8V7/uGchUgZJTXF0UL0CPw7ejur8Qxk6ymg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KZK8n+nY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9146606A31A;
	Wed,  2 Dec 2026 06:21:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9146606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KZK8n+nY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796192484; x=1827728484;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=+q3Bl5FUNjBj59ATfp5H5XiUxbQM6Dllpj4OF3jgKqA=;
  b=KZK8n+nY7gpfvT/mQ7nsalIteUytt0FJ3qZcHtj2YxCr4uXZm6ikPZgX
   GSzHqs/6tcGUex5vs1NaGWcCJvMPVsZXcaPfUDm5oq1+jtj5AQPxFDkOZ
   Nj3xlX6VZWSEkfANK5hoXIASctAf6qGVedtWGpEn6Oc3o11z8p6feXiQE
   PBj0WeMhwrq0FRhmCFkBvk/4BhMvyXFUsfHQOMnMwQq4g+Sqzdqhi7Ww0
   p0tnaw9CD6fOubYi9huJ4xWnHC0y8jSV19CCd23ULAWjwSJzeWnREBsHZ
   nOZXij7v0yrZhavuEYP6LsTuoyDQvqljbH0Kqr16rV13mQq1SrhT1GXja
   g==;
X-CSE-ConnectionGUID: v6RU3F9vR1SUz1g5eE8qMQ==
X-CSE-MsgGUID: CkIJEAvATQuGivr6nrbVSA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5092586"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5092586"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 22:21:23 -0800
X-CSE-ConnectionGUID: rhJ+sCZMReOYKOBjnUcrsg==
X-CSE-MsgGUID: b+SFeaL/Quaja75czmxFzw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13282369"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 22:21:22 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 22:21:21 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 22:21:21 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.24) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 22:21:21 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=khAGJtpgxUtCgrep+c512bjOELi9j26uPqGZTUG3Br9voeXGzvuIv9nc8/DfKF+M+5DGFtWLbPt2Vqakm0xrjYgC21wXPRDbLpWxYQt91R7b4Tv10SOYahlYXHqRSd3KGzeL08v4KiW0+DXLdW2Efa9N5iwtkaUQ218Tjo1uJxwar2kj1HUWUVOB3JvvWnrER7vLN5AD8rra8J6NCKKzQF8e8zUbMi0qCfNO+zoI1esoRiLF9IRtIt0P9NoF8Wh4JQ7wa+EaNS1NRDDl6r+S0oPbNTrUn/hDvaV9iFpVR5AtstcE2p5a81zS0HaBlyrf85c9uQuse9FOEt0U9Nv6QA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+q3Bl5FUNjBj59ATfp5H5XiUxbQM6Dllpj4OF3jgKqA=;
 b=zBaFwXchH4/cOQAzECjp2HwnhbKDIvhP02LqamRRCoomcu/4hpTDMh1wP1gUU5uTtmO/VHKPspc8VC9rDEi5XTk0rwq1hg5TMBBe30baQhdrAQ8rMveaCbykVuBHPNut54xYnQiW++4UYGy4Ljv6hlBie3JmRO/y3p13oIV6kNYjY3yVchD3r05wl7mwzrP0TXCJX/93Z1gFZGAyL4EpfZT/aMyVfhx4XifXOgDq6b2JmJOsV5mvAhq0PxwjazTlzHgduevaTT49kifHGU+BBgxnlmZRvZdw7+hc5AbiOTJnXPK9nAO8ADFSfMRRUgTyrBNFc1IUhfdjddEjg6sp8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com (2603:10b6:a03:4e7::5)
 by LV0PR11MB946334.namprd11.prod.outlook.com (2603:10b6:408:60e::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 06:21:19 +0000
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5]) by SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 06:21:18 +0000
From: "Xu, Even" <even.xu@intel.com>
To: Emfox Zhou <emfox@debian.org>, "Sun, Xinpeng" <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
CC: "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v10 1/6] HID: intel-thc-hid: intel-thc: expose the
 operations an IPTS port needs
Thread-Topic: [PATCH v10 1/6] HID: intel-thc-hid: intel-thc: expose the
 operations an IPTS port needs
Thread-Index: AQHdfodH/lHRCv4byUOLfIaxAQiNbrdJSNzQ
Date: Wed, 2 Dec 2026 06:21:18 +0000
Message-ID: <SJ0PR11MB7704E6861DD87DC5483395B5F44C2@SJ0PR11MB7704.namprd11.prod.outlook.com>
References: <cover.1795794049.git.emfox@debian.org>
 <306c05c7d1ddc7f96fd6d3aafb5d6645d04406ed.1795794049.git.emfox@debian.org>
In-Reply-To: <306c05c7d1ddc7f96fd6d3aafb5d6645d04406ed.1795794049.git.emfox@debian.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB7704:EE_|LV0PR11MB946334:EE_
x-ms-office365-filtering-correlation-id: f56581a2-0459-4a02-5417-08df503c79f4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|38070700021|22082099003|10067099003|56012099006|261026140227099003|261028144727099003|261102123227099003|261021121427099003|261021123027099003|261102130727099003|261022105027099003|261022075727099003|261026121527099003|261009223027099003|18002099003|5023799004|4143699003|11063799006|6133799003;
x-microsoft-antispam-message-info: mCxQ/d4LVbsDtyvR+mjgOf2EkNVV2yA91Kv6FaXP94RqtnASzXtYOZad5GjeMXLOpd3x4/8F1Y48669mRfeQfOqyJBbG1SSu1/Z8pSMXtG37LKEleT3xRmRzntMjfFhuwNfM4Up2gHhPQ96/LaxBtOeGym6BSsJeuFpU/yu4aRR3MjGXmUvbbRefBvXKN6hpgeU6UopD+gt28GjWpIKyH5dqt84VEGrnoosDqDUo/HhpjUisg/b55O5wczYfUL+aCeccd02mNSVnemlz5qu2i99AOQH9KGX1PnvhFcuzr22NpN+j1Ux2B0nCMS1KzOA4bfJplKXCqdtOT2J7Nk8ca3sQUAVglmYUCs9uQlOVNhgyEDWhhRu56WE8F73mis/iqrFtHrnssN+N87GRn7XbGX1hX5TAQ0Nsbixi21nJNcvxHVlhyBT6cbLJT7awQYy1IgRWUxPq4/CX9fVo15v2/SxC347Gup80zMI5dnJfQSw4Z2g8psiOmHg6cLlcvOznCiiO7TcflqyBjTsroLlH/WP/d29EbCPdIyWfBf4Zkh+XItQC6SN6o8ZWy0iWwrjw1DKKOtbT5PDdYssirjx3b6bi3Aw6EU0sl4dT7jztTzNHwQ6mKs/JTwdpT6rrHMWE2DD6jcxwfaB7URk0Xhy3llXNuqAbo5V+xXc6sg/s2BthWMtkAXYBIg7renlNyd25VQh1OmGrzrvLMD+YdVrdpzAWitdfxQNCoeX0ThMIdMM=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB7704.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(38070700021)(22082099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261102130727099003)(261022105027099003)(261022075727099003)(261026121527099003)(261009223027099003)(18002099003)(5023799004)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?Es3kJdxoLyt1FDCQj0y4rxuCSo6aRBt+4Wde1ZA01VfjLweU1cSyKAEofv/r?=
 =?us-ascii?Q?ByDiFUafZrBK9stz7jx69axzmDrYHpVvzmYG7eStwy0kYF1/kRyGofn7A4Bn?=
 =?us-ascii?Q?ty/q/zqCFyBgN0Q1FhCHWwQZEeIjFFhSCrTaB73yGzawzvII/KVFrG94xzfk?=
 =?us-ascii?Q?VO0z7WVdMPX9Ah816coHh5ZB6sYwqOTpMVcfurkIlEAhSkSribZghPqfYBOI?=
 =?us-ascii?Q?KjmXrzyqwsbJPn7oHJc78raoG2q5dxUt3i41VgKj0zK7fERl8FTTRQk6ILxC?=
 =?us-ascii?Q?xsG9DYMM7Vo5mWsKmqKOjxUCGsoxiVSbqeGF11+nfoZX+9J5IimUErGV7+vi?=
 =?us-ascii?Q?cRCSfNgWTNYaQ/yb3y3FA7qUxaSBpLE4GNEVooGvEbR2hqessbKjjBWqps85?=
 =?us-ascii?Q?eMRuqd3xbaK0P0Ordn2w2iMO1at8DcTDjmwA5avAQQrjGjxw2zmDqg3p0DkU?=
 =?us-ascii?Q?g/l2Zi6cdQ8JTqDwB3nhX4wZshbg3Ad75onTGGrK0PA8b1YFevyv4SHmu29O?=
 =?us-ascii?Q?Q5A4o/Ta47T4OQl9ulflpc/ACLYrbM1RJeFqp7Hp3ifmNGT+O2QCyzSNErlL?=
 =?us-ascii?Q?HsvB7jt6+B1mSk4YFiHps8+kiWQJ98ibQ/d6zPZLj8qK819dcnzPfVY4h3OI?=
 =?us-ascii?Q?dhmD2+sjKyLfAHLXZeQ4/8eZyskaGh2mAkKhBIJGWOLdalo9hF3DSjQcdtBv?=
 =?us-ascii?Q?gGbAQJnbo+17zDRhuDtiBnaPxAROVLtab9sZZwUDaGj/VrChMFUclhmwN0zH?=
 =?us-ascii?Q?QsUs4UhgiM4id1wxv7pxz7MFKjb/5NCVN80tbQj/07iObb+vuMnCJPb4bWUd?=
 =?us-ascii?Q?oLwk6o8MtYLG+YUjLNIPOzJpp1H1UM4WXfXYf8D/6WzzgG/17EigSOquWNNN?=
 =?us-ascii?Q?ke3JsXflpL5a7obnSYFrFu8tTBBUeUc8H5gZAECs+s3auaockwnux9kG0OMf?=
 =?us-ascii?Q?9IleJeHGDQQBhU3EcBMCD7cYQkicMD+FECKUyX9AS96EpBygDE5w2s1JGRGr?=
 =?us-ascii?Q?imZ1+olzvBWi97TXe32fFy9aFPyOiXvkIEvUtfG6CG7lkafuzHV5LqgAVUoi?=
 =?us-ascii?Q?/JhG/NgK2iTJD9FhJ74lg0H/UcH5N5ycYLTxTjTa7RNCYOOIN1r5ezFvv2p1?=
 =?us-ascii?Q?G0SED4riUf6UHknRY6z8W2/X+sxjJO5ImXOZ2kjG0+Wrm8zKz8XNWXU8m4SF?=
 =?us-ascii?Q?xzKncavW/ZKMCaH6tYTugDYA4g5DRuxROmH1+N+QKmt/kuFSNB8WRLjIfkXv?=
 =?us-ascii?Q?0Dn9LAP+OLuJkm7QHqLtSt+vm+OaP2MwGaylELNCp8S9jhS2fvGOdWXWjbyW?=
 =?us-ascii?Q?I8HMoNhEHhgXd5zyeZWQo9hjaMRlVbFkuce3tCJUmUIIcO91eD7sgDIYqLFW?=
 =?us-ascii?Q?aQnz3aLuqrMemA1n7YfjiO9Gud9egcbhMvFS/IWUnMngoX5ddM84uwzKEzzk?=
 =?us-ascii?Q?I3IWwQBuNlB0wxRkEvxJNLOY4/IVOhnaTn2ludRvBkBSVVY9C6bW8h0YIpuL?=
 =?us-ascii?Q?F8ynX78ArVNeiWPNRQi7spOUbxpwpNb05JCoF+27GStZMR8T1JsfQ5IOUQFG?=
 =?us-ascii?Q?AmWVCyS0BKXnXSXGAJEzYjbZfjbiVjZw7HQ6U2r7xSJwNQLmu3NAEwzp0RjY?=
 =?us-ascii?Q?xDDXGS1/qlAhXbg9tvCl+scOINjK0szo7ptfDnxaagxTvzlFSAkUFOaxHplH?=
 =?us-ascii?Q?Wvw9XH348AmjXWLbJRSX37XB2Jb0QKESzVPNxGPVS+ErC9a7?=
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
X-Exchange-RoutingPolicyChecked: LJXi2LQTcuzKlex/abfPHVofZweomA0C1GjIa7VMZ3Sh87LFewIKVwGDen1vtYy1EvmEo478vg5D6ykq/esaE6cRLpAcKSbMMX/13OsjX7BZwZN79b41M6x/R5p6b0nh7nHx7g89cqF8gGJsuoRXMlWBxfAj8I/ZAUNVo6X0BrR0oW7iVgXWvtOl6WvBN0c+vAQvqpjo5Fl17/PQGxPtdHRVAaLsWQifnsJJHgHwDwxegQNak7YaXI/n+Y5qhPXi36k0gm8aWu1GS3WTMBUhYTTyoeAaADdXRoBFikdX8JZKQ2xZiswdcV8wdiYR1nMrx0BqahSmdxcHyFv8BTuEFg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB7704.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f56581a2-0459-4a02-5417-08df503c79f4
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 06:21:18.3822
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: pgeAaco8BpZJoD6zUYrXb2ZzdNdlAu7+MC7i99u0ndodTPD4NhUkRqypEGcpMA3xemEGkuq5LBlED8SwM99n4w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR11MB946334
X-OriginatorOrg: intel.com



> -----Original Message-----
> From: Emfox Zhou <emfox@debian.org>
> Sent: Friday, November 27, 2026 11:52 PM
> To: Xu, Even <even.xu@intel.com>; Sun, Xinpeng <xinpeng.sun@intel.com>; J=
iri
> Kosina <jikos@kernel.org>; Benjamin Tissoires <bentiss@kernel.org>
> Cc: linux-input@vger.kernel.org; linux-kernel@vger.kernel.org
> Subject: [PATCH v10 1/6] HID: intel-thc-hid: intel-thc: expose the operat=
ions an
> IPTS port needs
>=20
> The IPTS backend sits on the same core but cannot reach everything it nee=
ds
> through it: it writes the reset and port-supported bits of THC_M_PRT_CONT=
ROL
> itself, and keeps a copy of the SPI base clock to turn the divisor in the
> configuration block into a frequency it can ask for.
>=20
> Add the calls for those:
>=20
>   - thc_port_supported() reads the capability bit. A port with nothing
>     behind it answers nothing on the bus, so the question is worth asking
>     before the port is brought up.
>=20
>   - thc_port_reset_release() and thc_port_reset_hold() write the reset
>     bit. It is the reset request, and reads as one while the port is out
>     of reset, so it is written and never read-modify-written: the port
>     has to be told either way, whatever the bit reads back.
>=20
>   - thc_spi_hz_from_div() applies the base clock the gears are fractions
>     of to a divisor a device reports. Keeping it next to the gear table
>     is the point: a frequency computed from another base lands on the
>     wrong gear, and the table compares rounded to 100 Hz, so this has to
>     round the same way or divisor 3 falls just short of the 41 MHz gear.
>=20
> thc_interrupt_quiesce() also stops warning when the port is already in th=
e state
> that was asked for. Every bring-up and teardown path calls it on both end=
s, so
> being idle at either end is the normal case, and the warning says nothing=
 the caller
> can act on.
>=20
> No existing signature changes, and nothing else changes for the two modes
> already in tree; they can move over to the new calls later.
>=20
> Signed-off-by: Emfox Zhou <emfox@debian.org>
> ---
>  .../intel-thc-hid/intel-thc/intel-thc-dev.c   | 107 ++++++++++++++++--
>  .../intel-thc-hid/intel-thc/intel-thc-dev.h   |   4 +
>  2 files changed, 103 insertions(+), 8 deletions(-)
>=20
> diff --git a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dev.c b/driver=
s/hid/intel-
> thc-hid/intel-thc/intel-thc-dev.c
> index 03d3b60b3..d98c450c2 100644
> --- a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dev.c
> +++ b/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dev.c
> @@ -642,16 +642,13 @@ int thc_interrupt_quiesce(const struct thc_device
> *dev, bool int_quiesce)
>  	u32 ctrl;
>  	int ret;
>=20
> +	/* Every bring-up and teardown path calls this, and a port that is
> +	 * already in the state that was asked for is the normal case there:
> +	 * nothing to write, nothing to wait for, nothing to report.
> +	 */
>  	regmap_read(dev->thc_regmap, THC_M_PRT_CONTROL_OFFSET, &ctrl);
> -	if (!(ctrl & THC_M_PRT_CONTROL_THC_DEVINT_QUIESCE_EN)
> && !int_quiesce) {
> -		dev_warn(dev->dev, "THC interrupt already unquiesce\n");
> +	if (!!(ctrl & THC_M_PRT_CONTROL_THC_DEVINT_QUIESCE_EN) =3D=3D
> int_quiesce)
>  		return 0;
> -	}
It's better to leave a warning log here to notify no quiesce status change =
this time to avoid something wrong.=20

> -
> -	if ((ctrl & THC_M_PRT_CONTROL_THC_DEVINT_QUIESCE_EN) &&
> int_quiesce) {
> -		dev_warn(dev->dev, "THC interrupt already quiesce\n");
> -		return 0;
> -	}
>=20
>  	/* Quiesce device interrupt - Set quiesce bit and waiting for THC HW to
> ACK */
>  	if (int_quiesce)
> @@ -1117,6 +1114,66 @@ EXPORT_SYMBOL_NS_GPL(thc_port_select,
> "INTEL_THC");
>  #define THC_SPI_FREQUENCY_3M1	3125000
>  #define THC_SPI_FREQUENCY_3M9	3906250
>  #define THC_SPI_FREQUENCY_5M2	5208333
> +/**
> + * thc_port_supported - Tell whether the port has a touch device
> +interface
> + *
> + * @dev: the pointer of THC private device context
> + * @supported: set to whether the port can drive a device at all
> + *
> + * Reads the capability bit of the port control register. A port that
> +is not
> + * supported answers nothing on the bus, so this is worth asking before
> +the
> + * port is brought up.
> + *
> + * Return: 0 on success, other error codes on failed  */ int
> +thc_port_supported(struct thc_device *dev, bool *supported) {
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
> +EXPORT_SYMBOL_NS_GPL(thc_port_supported, "INTEL_THC");
> +
> +/**
> + * thc_port_reset_release - Take the port out of reset
> + *
> + * @dev: the pointer of THC private device context
> + *
> + * The reset bit of the port control register is the reset request and
> +reads
> + * one when the port is out of reset, so the bit is written and never
> + * read-modify-written: the port has to be told either way.
> + *
> + * Return: 0 on success, other error codes on failed  */ int
> +thc_port_reset_release(struct thc_device *dev) {
> +	return regmap_write_bits(dev->thc_regmap,
> THC_M_PRT_CONTROL_OFFSET,
> +				 THC_M_PRT_CONTROL_DEVRST,
> +				 THC_M_PRT_CONTROL_DEVRST);

This register is used to trigger a reset pin signal which is used to reset =
touch IC.
In order to avoid confusion, you can chang the name to thc_tic_reset_releas=
e().

> +}
> +EXPORT_SYMBOL_NS_GPL(thc_port_reset_release, "INTEL_THC");
> +
> +/**
> + * thc_port_reset_hold - Put the port into reset
> + *
> + * @dev: the pointer of THC private device context
> + *
> + * Return: 0 on success, other error codes on failed  */ int
> +thc_port_reset_hold(struct thc_device *dev) {
> +	return regmap_write_bits(dev->thc_regmap,
> THC_M_PRT_CONTROL_OFFSET,
> +				 THC_M_PRT_CONTROL_DEVRST, 0);
> +}
> +EXPORT_SYMBOL_NS_GPL(thc_port_reset_hold, "INTEL_THC");

Also , it can be named to thc_tic_reset_hold().

> +
>  #define THC_SPI_FREQUENCY_7M	7812500
>  #define THC_SPI_FREQUENCY_10M	10416700
>  #define THC_SPI_FREQUENCY_15M	15625000
> @@ -1130,6 +1187,9 @@ EXPORT_SYMBOL_NS_GPL(thc_port_select,
> "INTEL_THC");
>=20
>  #define THC_SPI_LOW_FREQUENCY	THC_SPI_FREQUENCY_17M
>=20
> +/* Every gear above is the base clock divided by an integer. */
> +#define THC_SPI_BASE_HZ		125000000
> +
>  static u8 thc_get_spi_freq_div_val(struct thc_device *dev, u32 spi_freq_=
val)  {
>  	static const int frequency[] =3D {
> @@ -1207,6 +1267,37 @@ static bool thc_spi_needs_half_div(u8 freq_div, u3=
2
> spi_freq_val,
>  	       spi_freq_val < THC_SPI_FREQUENCY_15M;  }
>=20
> +/**
> + * thc_spi_hz_from_div - Turn a base clock divisor into a bus frequency
> + *
> + * @div: divisor, zero when the device did not provide one
> + * @div8: divide the result by eight as well
> + *
> + * A device that describes its bus timing as a divisor has to come back
> + * through here rather than through a copy of the base clock of its
> +own: the
> + * gears thc_spi_read_config() programs are fractions of that clock,
> +and a
> + * frequency computed from another base lands on the wrong one.
> + *
> + * Return: the frequency in Hz, or 0 for a divisor of zero  */
> +u32 thc_spi_hz_from_div(u8 div, bool div8) {
> +	u32 hz;
> +
> +	if (!div)
> +		return 0;
> +
> +	hz =3D THC_SPI_BASE_HZ / div;
> +	if (div8)
> +		hz /=3D 8;
> +
> +	/* Geared frequencies are compared rounded to 100 Hz: round the same
> +	 * way here, or divisor 3 lands just below the 41 MHz gear.
> +	 */
> +	return DIV_ROUND_CLOSEST(hz, 100) * 100; }
> +EXPORT_SYMBOL_NS_GPL(thc_spi_hz_from_div, "INTEL_THC");

Is the function real needed?
THC already has frequency to div calculation function.
During initialization, TIC reports the max supported frequency, just calcul=
ate to div and configure to register is enough.

> +
>  /**
>   * thc_spi_read_config - Configure SPI bus read attributes
>   *
> diff --git a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dev.h b/driver=
s/hid/intel-
> thc-hid/intel-thc/intel-thc-dev.h
> index be8a9605d..e766bcef3 100644
> --- a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dev.h
> +++ b/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dev.h
> @@ -134,7 +134,11 @@ void thc_change_ltr_mode(struct thc_device *dev, u32
> ltr_mode);  void thc_ltr_unconfig(struct thc_device *dev);
>  u32 thc_int_cause_read(struct thc_device *dev);  int
> thc_interrupt_handler(struct thc_device *dev);
> +int thc_port_reset_hold(struct thc_device *dev); int
> +thc_port_reset_release(struct thc_device *dev);
>  int thc_port_select(struct thc_device *dev, enum thc_port_type port_type=
);
> +int thc_port_supported(struct thc_device *dev, bool *supported);
> +u32 thc_spi_hz_from_div(u8 div, bool div8);
>  int thc_spi_read_config(struct thc_device *dev, u32 spi_freq_val,
>  			u32 io_mode, u32 opcode, u32 spi_rd_mps);  int
> thc_spi_write_config(struct thc_device *dev, u32 spi_freq_val,
