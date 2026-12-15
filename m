Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797293546;
	b=nHPu/5VbSEKBs/INWFMqtlj6Re6mZzGZ4EgyuiKPACJt126azkt0Ic174oNKPdKvevrb
	 +ttfkI5t7OEo1jZYq7C+IpV41wC9gwqeYGk/1Y8wWXS+NAB71bCZco3stFEzziK/WwLuT
	 DGxMKnYqScCSG2JJ07h+zebswyMvlph1KQxIwLd+qvlk9CORlH1IuNF6BpFEXmtKYuoot
	 tSzxhTWCxGuVQCX+lq0hAgZSYLm9nDXUqcvlzlE7PJbICFqMudLlIcWDK3baFBxo25Ssx
	 Mx1ZkvImQSEiyu9BDDjRK25MXtgus3W7S1gP1GwJB5aXmmJSHyvVDyuefuDHnfw0E9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797293546;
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
	bh=ja0Ge73YlU25apV8WNsWRkyBfPv40M6ENZbU6/Zch2Q=;
	b=CEnTrZuMd3Ix/KL2ErhsCJGMmpWIb6Wlwi5vXRX8C4eZOm82ARHNuDlifupGnAVZP30t
	 D5LZMsS8zHxe+q/GolL31FoUyseg+Y3+jehZ8kjxZMC7p1dtppOhkuBhf64Vc7Tz8VSzE
	 u63k3OymCvN426lBDnZpH8cW1D7Wb5n+aS7fQXiz/q1DdgL6HtBSCTkFGHnlLdjZ1GEeI
	 i2GVt8qPGBu824XgGB3eN6d4OhL84GIi/MPzMoVtdv8y6ShFjCV7FGoTQiBpr+qLoDYo+
	 hD7sx1Ybo0uHiplLUIaayUoDLA0pF2sQkxT1nsfmAMBbcX0EJnk91oDZ0JG2U/uU+aw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Cx1dNV0m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5231F606A31D;
	Tue, 15 Dec 2026 00:12:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5231F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Cx1dNV0m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797293546; x=1828829546;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=CBUW+c9MhWp074bTyweWD5AM0H5uRTQnp21aXSHxTeY=;
  b=Cx1dNV0mcMVj40M5mOngktFlIGs1F5ZED097uOUxgw0xF1gI234bGkxH
   jStp6VpWQuL3rrKslhJrqohWmUB9cL3gSdu8IENVwwW+Th7n1dydTC9FI
   8wp97MSS9z7pbhp1CkaG/DPyBbSzwkLPdDVHE5T8qA7kMphrDjdbpACvN
   J9YS0CN7JwRDFMJ8qq+REfgsbeYrBBLkxiPEzmKjZHazxr52IYAiEAc0h
   r7q3IK6Wfv4GcBixROkf5rtwRqTTMY+SUSk7gDE+SBChx/2pzl1DNS3tb
   UmHO73HycmTkMbikaewdokOFxx8re01OOP9Y5x00xnzXuYa3tOegpHhnO
   g==;
X-CSE-ConnectionGUID: r8jdQI4XRH+XJC+JJ9jgtQ==
X-CSE-MsgGUID: 6rQt1pu0SH2qAHZvgJSQGQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="618666"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="618666"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 16:12:25 -0800
X-CSE-ConnectionGUID: lL+PBCgxR3+bjnVQ/Dn8LA==
X-CSE-MsgGUID: bu3xP4wnSjiwG8OMxZu9Aw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16726701"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 16:12:24 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 16:12:23 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 16:12:23 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.15) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 16:12:22 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tOkpHNA0axr7leVL3wGdu9FRl3OA2JmvX54hbFNm33tfBWjHastXGu8W3sTH+SUhufmMMUnCGxi7jdMffgUathp6Yz3hgG2xsqIhPODp+fjAP03txPAHIjevDAhQvZ25ahnkqn28QlWsm0+WgzeMvkOE5lHi+9bZnj+wZS8+Wr3+jMGtC5FYcMb9JFYNqRhKL5gcI2cj+M2qLYBPlsA/F3pz6AEfD72tVyDWAEN2N9mwQbzf1CLpR5Qhva44Z79vb+S+GiJehfkAe/MXA+FPChRHdlT6sIxgo74rY55en4oZfVjZg2gAwfTxK0SUhfLD19hDtblxvZTHrProps+VRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ja0Ge73YlU25apV8WNsWRkyBfPv40M6ENZbU6/Zch2Q=;
 b=gq6kiH7sX6FZoM7K0tBvFn5zVAMo7uXJEqcn/7y4jqj1CZx9Dv4V/WQX6ccMUqw0zXSmn3pFVNgz/hra0hlvkARs4PpL9um0/9NmFaoqzI9XwrQjH+jfbgdLMXwOxUtGAGbDB9GziZ8PzMcx//5w9inwXt4lvcSx0pj30vrAASgFIw+f6Ch7A/2h5Kozd7HseuRSrXyfNYI1D8koA9dkPAmlpr0pzpyljihhCRKmq6mXaFdWCMMtVmdkwo00T4lQY797dWUg7S1ONDk14oHbhz7TSOKJskLRTcPqGHJpsoDhThFrEicWv+NrKMVnKomI14p1iDJw6s5RNz20u9or3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com (2603:10b6:a03:4e7::5)
 by DS4PR11MB459708.namprd11.prod.outlook.com (2603:10b6:8:50b::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 15 Dec
 2026 00:12:20 +0000
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5]) by SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5%6]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 00:12:20 +0000
From: "Xu, Even" <even.xu@intel.com>
To: Jiri Kosina <jikos@kernel.org>, Emfox Zhou <emfox@debian.org>
CC: "Sun, Xinpeng" <xinpeng.sun@intel.com>, Benjamin Tissoires
	<bentiss@kernel.org>, "linux-input@vger.kernel.org"
	<linux-input@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH] HID: intel-thc-hid: intel-thc: rewrite PRD tables on
 reset
Thread-Topic: [PATCH] HID: intel-thc-hid: intel-thc: rewrite PRD tables on
 reset
Thread-Index: AQHddI59hDLeKik1ek2QpAEwc2YDH7ddItgAgABFt0A=
Date: Tue, 15 Dec 2026 00:12:20 +0000
Message-ID: <SJ0PR11MB7704E8B93E293AEC62169904F45F2@SJ0PR11MB7704.namprd11.prod.outlook.com>
References: <20261114231733.3916070-1-emfox@debian.org>
 <oq3nsnsn-3qn5-1qr0-pn5s-44127o9o37p3@xreary.bet>
In-Reply-To: <oq3nsnsn-3qn5-1qr0-pn5s-44127o9o37p3@xreary.bet>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB7704:EE_|DS4PR11MB459708:EE_
x-ms-office365-filtering-correlation-id: 398fb562-d0d5-4c53-0f33-08df5a40161e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|38070700021|10067099003|261021121427099003|261026121527099003|261026140227099003|261102123227099003|261022075727099003|261022105027099003|261028144727099003|261009223027099003|6133799003|4143699003|11063799006|56012099006;
x-microsoft-antispam-message-info: FQQlZ7BKm6RlSBPh+Ki8lKVjJE68rBSvmzeHf+pyrIJ1Jc1fPJTSWrPDmNwodWzsVK2zsYHmMGRUdo8s2mOlqiP1DZ1yQnZi+x1KKQkRB5byVGFQKDhWySPZixeQZXeUMQBkwi2JfbnpvtD+NkwFRj511CHb0HmalVlYizPexpqb94YaQohx6m043n/O4x6YzOZmk4cvpCpl1gL1vpIqHetrqMrgRX5u66gqiBqz+rJZh5fHOP8s8DD1A9CRMBL1hnycZpwVI6zrPuxB2w3/5rbZiTaZaVGtYYsJ1btI22vQ+PFxDs9G4hGPvPQiRUjG8Ve1Yo768YmvjaW82P5ArueRAE6ptgHIJvcTmXzhDLy4W9AxJ1qtg9ojNfez/EpM5gBH2fEYWJ4Ix2UH2CQ8fsm/w7cMDeOL+0O6svoS61pgTaJ2MrO/QZ2Ls0yjZ2H18iNMqYMmmlli4U3fgdHco8ZEM/yHLVdtzgWUp1GbVIfuc+E3jOLzk+CKsG5Jg8JRpJje9UkOpmjSVIeE2yKIQyeUnDx+2J+B6Qc95Oxm3ZYrJjlXih8dY5s6beRJqmsle5mxJ0ZvwveF5wT/sGeGHDpLJn/5sEWUs7Wac2ZUfh8PRIxp52Lc0PaVTlVx4aY9yoKyHXI1ceM9iDcDDVFKeyillaylf5lySrwjMfeEwEUjkWx9GNdj7O1l4Lr7tgXnrH9SObUxY9nrxM5yjYpW9+6owx2PXkcPwpX24siVUSE=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB7704.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261021121427099003)(261026121527099003)(261026140227099003)(261102123227099003)(261022075727099003)(261022105027099003)(261028144727099003)(261009223027099003)(6133799003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?p2d0eHs6Y38ayJFd04usOQ6q1DFLJM5U6RE5gGUq4QdoDJDiFQEVMn+d4ZNu?=
 =?us-ascii?Q?tceoJwidEARsR1JpsBu0fzCIcbE3YnMtmEYA164800NjN6Be+BP5Pj1xemoc?=
 =?us-ascii?Q?6bQpe6DyZi82JQR2fdGJE3NQunPrHOJo1wGMXKNovf/CSH3mOyQ4CaK/Bg4l?=
 =?us-ascii?Q?9SPyPhTXJDXQ6YaKsdjiU7ozWBCdtrozpVOS/rn+6WL1i/Ufk2vcKuii17xo?=
 =?us-ascii?Q?kOtv6hA0XU6SfHl9KExbrHPo0f+MN7DKub/mxYzFQao6BtBYn+Mu5K39A2Fx?=
 =?us-ascii?Q?FpzCOlpyQo9pEdvPGxZx2NJSze/uAzhac/DpPV3rF85mX0snXbIDB5JJd/T9?=
 =?us-ascii?Q?svRFqkzH6k2yMPJX/NoPQhHCL7MLtkZf0fVSqJ9zwEttgk1JftqdD27U3g1G?=
 =?us-ascii?Q?sQV/noSs7VRidqSkAmJmwt9UfPN3QCpQDCgzaUR+4EBnnYL758e57WTMluGJ?=
 =?us-ascii?Q?dLORf9Ytwz8vuAo6EOTewCdGgFUTt2O+TWnEMEHUuAtOWkaF9M6+DWsvLrzm?=
 =?us-ascii?Q?iG+hcJZx0E5cJXs+HJK1gzy591fnW3IdWuNzgKc8umBpF2ozI6Asq0hgb2xk?=
 =?us-ascii?Q?an8pzAdAQY26oe/wawIEnnA3WQJ5fPe9ZtO9PK9i9tPaSSL5ayD6y4Ac0cb/?=
 =?us-ascii?Q?tWkM5bV+Hm3K5rI6C/hd+P5AffguxktznVzbNMCfUKB0iI2lkI+mqt8EvT7V?=
 =?us-ascii?Q?Hosq96wl7ZpzEtXLaqcm7BT+3FsricXmZcpIeGXLkaAfwFrRTeUdatVej8M9?=
 =?us-ascii?Q?7zldDnweGv8xa0Qy+bJcg2tG5t2HuQ85ZxOAuFawsADMRjHhVfpjO4cawxtE?=
 =?us-ascii?Q?NLs9LeMPlGuy86vjWZ6ucVKzFpZve1y1iP4Mfy5ny+9rP8UgE74FSoHreMOa?=
 =?us-ascii?Q?7HWsgH9cIGcwi9xHxQumPm0ldeWbvpKPubokMg1ge8TtDneDkmKcUJro7Tn/?=
 =?us-ascii?Q?BwDMMvI3T6jfK30Lgz/TDU9SQuS3jNX25znYiF3LiTngLClbC2YpTTQ09fRk?=
 =?us-ascii?Q?vgq3EQZ/SavkYbdZGoIgG7Als4l6TetApfhMcc1bZ6otW+oYdX6q18bnwe40?=
 =?us-ascii?Q?HuQ+RkDc40tLfNYLns9gLMoaf/yCnRACe+OqVn9jJB3MMOxmCnon8hvIntLc?=
 =?us-ascii?Q?cwS3lDSYL2dhwmfLo5YEqrLUlpVmoPdnT7NrJ8bDGd5MG4uzON8XdroSIdkk?=
 =?us-ascii?Q?g2WwG7RpmvyS1Gp7Uw22iEnQ3Z7S4yyXidqL24RWwdHSXOQB9esP45VGYKTY?=
 =?us-ascii?Q?W1l6eNyLc9RZyYAx0oIATT3V8x1RKXEpPq/mfXHVF3bPK9C21QSlDr6QASV+?=
 =?us-ascii?Q?Ukp6in4cqEnzpPZpaqiHhn0KlODcnTM1nf4q6tLXlbCnomxkRUrkksPWoKiC?=
 =?us-ascii?Q?M5vVPP08ijji3LxrUbweNqVaHPDG+lJUEpBXj6/tVVvfnHOxetIkk+Tuwjv9?=
 =?us-ascii?Q?ZVBKk/VDoqcC74GSIfpJ6NH7JH1S4yV0LNB3btKbmLkmv1SKpqVAsLwKkJAE?=
 =?us-ascii?Q?q1oaHncXGKTWSVQZw3CyEUtRS0Fh1J4sPri5cFR/e7qS4OQs1ZREVY3MV1bE?=
 =?us-ascii?Q?UE5BiN2XzbVnA1pe0DgoAKUN4JE6jhLLsWi1iO+/1RUicpnvd2pyi9088Qz4?=
 =?us-ascii?Q?Ycszq2p4VHvrrMq9nDcZrayAYPADIj8I+aASlvmoR4nfk9lAMkp1L14O+ySy?=
 =?us-ascii?Q?WPUy1PRzOALU7Hto/op0n1ArxomWLFnWfv1Q+1Vw7KBxyuaY?=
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
X-Exchange-RoutingPolicyChecked: aoaZYpvmdyHj+5HsmN6ourucFnjHJOqOnqKeWw0/DOqAt4IRPSzQeNh0jgJTlpQQDcshD600Zj6vLJJGk+sHmoEA4bd4qpCdV1hJEJex0GkMktAKH/hFj7Mh7DhEDn8wcqnA5Lzi6xdy+4A7PNeWKZMDIRDbpZaAP0ZFGjGay5aGve+7xS5LNHBr1NnWo7wROIrjg9F45T3iQJbfAgbVGaHxk6V5HKJi4m1LFCiOqi4vTHRUMJydQgjsvibXb66sWMAZImjzEygk7fVAWTWJCLZ8ySKvr2ozJRwLbrclxLj4f/MifZuErT++tkFIirM2nuLRVQmmf6x7g8TE4/TMVQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB7704.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 398fb562-d0d5-4c53-0f33-08df5a40161e
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 00:12:20.4797
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: EyhATk5tM6rSpNj5Okria0VmaV6PlNUSojOR1BLPJgYvIqspxuVhRk7DmIyyWajQ5UNaLuULmbqsxG6tsRxmjQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR11MB459708
X-OriginatorOrg: intel.com

Sure. Sorry for missed them, will have a look.
Thanks!

Best Regards,
Even Xu

> -----Original Message-----
> From: Jiri Kosina <jikos@kernel.org>
> Sent: Tuesday, December 15, 2026 4:02 AM
> To: Emfox Zhou <emfox@debian.org>
> Cc: Xu, Even <even.xu@intel.com>; Sun, Xinpeng <xinpeng.sun@intel.com>;
> Benjamin Tissoires <bentiss@kernel.org>; linux-input@vger.kernel.org; lin=
ux-
> kernel@vger.kernel.org
> Subject: Re: [PATCH] HID: intel-thc-hid: intel-thc: rewrite PRD tables on=
 reset
>=20
> On Sun, 15 Nov 2026, Emfox Zhou wrote:
>=20
> > RxDMA reset takes the DMA configuration down and puts it back, but
> > leaves the PRD entries as the controller wrote them. A frame that was
> > queued and not read keeps its shortened length, so the next frame runs
> > past the end of the table: the controller reports a buffer overrun,
> > which is a transfer error and leads back into the same reset, with the =
tables still
> untouched.
> >
> > Write the receive tables again while both engines are paused, before
> > the configuration starts them. The configuration is the wrong place
> > for it: on resume it runs with a frame that arrived before the suspend =
still
> queued.
> >
> > Signed-off-by: Emfox Zhou <emfox@debian.org>
>=20
> Even Xu, could you please review this one? Thanks.
>=20
> > ---
> >  drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c | 7 +++++++
> >  1 file changed, 7 insertions(+)
> >
> > diff --git a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c
> > b/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c
> > index c80ef8c20..28a1aa97b 100644
> > --- a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c
> > +++ b/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c
> > @@ -211,6 +211,9 @@ static void thc_copy_sgls_to_prd(struct thc_device
> > *dev,  {
> >  	unsigned int i;
> >
> > +	if (!config->is_enabled)
> > +		return;
> > +
> >  	memset(config->prd_tbls, 0, array_size(PRD_TABLE_SIZE,
> > config->prd_tbl_num));
> >
> >  	for (i =3D 0; i < config->prd_tbl_num; i++) @@ -598,6 +601,10 @@ int
> > thc_rxdma_reset(struct thc_device *dev)
> >
> >  	thc_dma_unconfigure(dev);
> >
> > +	/* Still paused: the configuration starts the receive engine again. *=
/
> > +	thc_copy_sgls_to_prd(dev, &dev->dma_ctx-
> >dma_config[THC_RXDMA1]);
> > +	thc_copy_sgls_to_prd(dev, &dev->dma_ctx-
> >dma_config[THC_RXDMA2]);
> > +
> >  	ret =3D thc_dma_configure(dev);
> >  	if (ret) {
> >  		dev_err(dev->dev, "Re-config DMA failed during RxDMA
> reset\n");
> >
> > base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
> >
>=20
> --
> Jiri Kosina
> SUSE Labs

