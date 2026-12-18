Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797562860;
	b=WU+Ttj/LcBcJXypPwu/pFH4ro/VzUmLs22wS6uERNq8PxTXoao0oTv5yLdiMVXBmiClx
	 3Ia0OJnXIqOMR4tQOjZab2g1H0a99fbvY2cyu6D1GNN6pRDFJTpS74bSKlx/1u3wJTQwS
	 qmxQ1F4Cviy7cbgJk6M8UzRaUhL/n5E6/5dWo4h39S1c1ecc7UzVNZA7/qwWecSUEnN6F
	 UWniNSHNu8L+ARNU4sRfeIAx3xWKjwOjxQcG9Jg7g/dcTtzJGhCykMae6KhPHyXnVp/m5
	 vVhpnoZ10wZWv6K5uGiSiTFCUrFU/JlPtTg6S3BgDb5x3rGXcrrjwfKC/4uymW3FrWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562860;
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
	bh=/U08JWKmCWPyp2ATvqgBzmX7zH/E5L7k5QO3fZbpbxk=;
	b=uKbMcJhIWCBWN42yI/rLRyZgUNyNc+nrC73cvpJZaTyLBuDbAdDxkGZDTyGChqNsRKkw
	 tqQjZinapxERmUEw66sIA7nQkM7vVl5StveueLhyj0zwx+3mw//DAoTyXV91I7fDQa27c
	 ywsDZDjd/0wOomn7m2hZERIBIZ0ZHHxPTfijEhRm4Dh9zT0GXmAG3e/ZL0MZ6DiAF1kPS
	 EUK5FYTp3xpRhac3PSpgWbpRUvXJcuOoxwAVKjxtUSyI7TrVNCtlY30EFJxi89uuHs8u9
	 AUfkKtkIHsm/9A5Qzuh453TIum7UZo/X29XPIjWoDIK5IjNPpqGDSuCwE2H38ksccGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="iS+lQh/W";
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4A3C606A31D;
	Fri, 18 Dec 2026 03:00:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4A3C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iS+lQh/W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797562859; x=1829098859;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=/U08JWKmCWPyp2ATvqgBzmX7zH/E5L7k5QO3fZbpbxk=;
  b=iS+lQh/WOUnQQClv9zENypHmvhNWIMRro4G6W60vDj8akz7CQIW/XIPU
   8wyjT4gFUqmsyZ3OgBStRGz93dBrMfXJ7rUSZbjsmqS+qvwVXrKn7ozmY
   lmLXaqJsdEJupnbq/MKCwl4RiXhi6pJ6ZGPw71js8+N9Al1uCmZu7eJ/n
   Ij+pcKKPEsWbjnM2/gtIhAE3dT+dGRnMKHzdEptKoBFlZVyLpHO9VlGT7
   9E1YwP6J8GezWjH/8iOVFkKpaK+AUo8F3mqd3rYimWEXXO1MDkHGfxt+5
   Ku56syXdVXS5tLsvtUK4OHff6L3iOTnv+Xp+y/5Hc4zNT5L6R01T6xf2q
   g==;
X-CSE-ConnectionGUID: SfxxCRMDRJaeucJROLdMsw==
X-CSE-MsgGUID: eQLwnoVBQYOBBZJG2O06kQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6579852"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6579852"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:00:58 -0800
X-CSE-ConnectionGUID: 42WYRXJ3TaWNJ6hr8rzd7g==
X-CSE-MsgGUID: yUlKeWEcRhyXqAc33mLPOQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18390480"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:00:59 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 19:00:57 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 19:00:57 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.8) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 19:00:57 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M/K+BftQBVMVbaN4PSdEdottynX+MSRohFfivAujmrbJzZKL3mfv3RzYpBHmzObiU6vZPwweRyQao3BelEoQDkFlNH0oPLAO8u40WF1gUXxQ3biPzUaQ/Tj809SzdTVJTHLde5i0VLsoOuf6tH1RTpF8+y808cIMyU+Yset7Klg5DiT78v6MTAPC1RlnE/YXlDTK3XVHkvBMfnl61Q7X4KZzm79wwPEm90AY4xsbnRgUSlUZDDZq4kgCG4LXPfVcVK7h4TQ/gOMe0mAX/ley6flqWoGoEuqCNslUBz5PESfHUXgEwb3VrtFOaYoUBjle+/cuBAOAGaNMpEfElG6lZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/U08JWKmCWPyp2ATvqgBzmX7zH/E5L7k5QO3fZbpbxk=;
 b=LYOfK7HqBWuHKKDqNx6AoNMKZLT+1bsh9L9XFTVLf4uAVndd5llKeIYPW+hDQVVYRIGk9bPivklh9y/1Z7Wexlo16hQ5ILAlDHZEozbEWBBDJd/6nR5syVOI4e1dkYLXcdM0YBa5EdU9cESdMr92+GlGfrOJtfdwKVRFmZBCaMGQi6H87K36j5qEA0eKqOSz5Q0tljB0hgfNbsQIW0sfGKboVr9JCJ64RpJZNbtjp39yJ2OuVop5/6HUp5cvhPCQpAcyFCGpu8OADhJbd6JPYufA2mJKu46EjPZ8X0cVt5d0Z4ZcJqyCS/K0pJOxMVzzp5Hq46lFRBRQM1vaTG1tuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com (2603:10b6:a03:4e7::5)
 by SN7PR11MB7640.namprd11.prod.outlook.com (2603:10b6:806:341::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Fri, 18 Dec
 2026 03:00:53 +0000
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5]) by SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5%6]) with mapi id 15.21.0688.013; Fri, 18 Dec 2026
 03:00:52 +0000
From: "Xu, Even" <even.xu@intel.com>
To: Emfox Zhou <emfox@debian.org>, "Sun, Xinpeng" <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
CC: "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v9 1/2] HID: intel-thc-hid: intel-thc: Restore PRD tables
 after DMA reset
Thread-Topic: [PATCH v9 1/2] HID: intel-thc-hid: intel-thc: Restore PRD tables
 after DMA reset
Thread-Index: AQHdjidC0b9InzIuHkClopg5U0/HEbdiF6Nw
Date: Fri, 18 Dec 2026 03:00:52 +0000
Message-ID: <SJ0PR11MB77040830FA0F19CE0957D747F45C2@SJ0PR11MB7704.namprd11.prod.outlook.com>
References: <20261217130443.11-1-emfox@debian.org>
 <20261217130443.11-2-emfox@debian.org>
In-Reply-To: <20261217130443.11-2-emfox@debian.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB7704:EE_|SN7PR11MB7640:EE_
x-ms-office365-filtering-correlation-id: 822937eb-4d0b-432f-da63-08df5cb320cd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|56012099006|5023799004|11063799006|4143699003|261009223027099003|6133799003|38070700021|18002099003|22082099003|261026140227099003|261022075727099003|261028144727099003|261026121527099003|261102123227099003|261022105027099003|261021123027099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info: uYoDG8js4rvJmuzpwrbaF5xzfWF1V2xERWZvcWqVWCLnejS3IDa0z+nteWfHfH+Rz7djiI93YAv18ilxLKmxCP4POwM9QKM08kAIxCOnWb3HDOkQTOkQIXOjN0zI4edWOkbwDXCfqa9YVvKcDuZpiSS8NKHHOSYCnI6redBe/6X+iiwMshGCULLybBYdz/JYPIJy6bDieCdQP4KamBQiUaDcfrxPP7MrSR9omdssbPAfw+aF6/llQxIVAezV1wpczZ2VciC5/UNN9M1scaBZUrskHK984kCNNAXO6cTPUlTewvwIfHDls6guKC05BQyofojUHxlBaKY6X0BUpGvNaKAkJhTCSfKMHEKMI34jUL0AwGC2WDESXTnNPaZXnmB8tl+cYhrGJluUF+rkPOqz3KXXUlldfyETvqDYEzzlNvaR4JWOFeERqt1l0WfK6KPS2+dXSII3ARd53XJ/lzhdTSF8gdcrFpntEQzgHNG7IcgnqL5YZNGlAQAgNtGapblcEkthLGyKtvMaRNVSN6cnr5r7/zd2tadb92KsBf1p1Yt4lUe3POgf2fM/T8NgQ19JjazZuq04A2i4b9kY2dWrqtD7wT6jRUZd5oT82aFrBszvRA7srYy1aT+eFqWBS/Mg8GfzKBahRoyEnbKpNXeedtJsK9ZtTMyHQ366q0sdhRRPVV3kTVKP+A7GnTUmZVYpyHesYPfW0uj1p846eLvtieGHB3pNqlPi1V4dHwZLsFo=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB7704.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(56012099006)(5023799004)(11063799006)(4143699003)(261009223027099003)(6133799003)(38070700021)(18002099003)(22082099003)(261026140227099003)(261022075727099003)(261028144727099003)(261026121527099003)(261102123227099003)(261022105027099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?PKxB1IvixXYR4J+eRpsUEg1MVZTWBV0ehEwW/b+4lN7xEJfJH3536a1kf7q8?=
 =?us-ascii?Q?q8rrSPxuxF/k4k+haZXJ9MTSCvBjQaj0Qv98sqzR6ly/zO9BWPqqCUeZh2Al?=
 =?us-ascii?Q?qBj4d+ZYKjql5uDhq1s/ZqD5vkXVp1NfWBsw4MuyqktoDol0dlimOwquMmcq?=
 =?us-ascii?Q?xVaaAiZDpYhodDy5wtAONF+HA+gBzuuzCOleWHKYdRq6L9wIDy5Q1vOx+iEl?=
 =?us-ascii?Q?ovlAAvccWuCnRchtvc4sMXjwhGQAvxqeGyeYIP7kRY/GOq32LzDGoQiyk6yy?=
 =?us-ascii?Q?yjo/KrC5nFxSMP8zEfKOvD49+YilmyzDneh6hfmJGFF8TvC6IQ1l1EnR4uZC?=
 =?us-ascii?Q?x5pjAK1ibZTnn48hSBIdtGSyRC+nO7jfjnPZJNoKXQP3qnlMX6d3IiCtIkby?=
 =?us-ascii?Q?Zm/GvuQBcxHbEIlL8t9UyLp1Jg5wgDFVHI0lmg0AHG+VFv3CagBMHC1NOKi0?=
 =?us-ascii?Q?o7p1K9G/wghrcl0zk2R+4QXW6rz8fg9MQTr2oVNQJKWc9xmghAxtEckFkYwl?=
 =?us-ascii?Q?GkAQA34wJQjmvmFmKnb22V9zRapHMuHh9DubajrzA+X6IMCjFHaurHERU/tV?=
 =?us-ascii?Q?cEP9LDoV9ZXCh+cOb5VNhc8eJny+1Lr9GBQP+wLF14OJ91323Kb6B4qpb2h3?=
 =?us-ascii?Q?eI0yL4e3lwsHTpdSt0llgE/79jt2hLLRXLVMAcBTMfuXtLPj7AqqJx2zPEqN?=
 =?us-ascii?Q?uTT3m26W8OdpNK5lD4ANvojXo6aQ1bhCpSGitFGVGTuVO7trFSHv62D2LTh8?=
 =?us-ascii?Q?GMO9a5AJW+Euf7E9YyqBfCRDORvwoQbomjTfBt67t2b/2iV1K3TxFr22+1ZR?=
 =?us-ascii?Q?7eTYPjVzziqsHAOIEO0VsnVIHWPlrurNEkY5IxZvcXtNqhAZkSCFRcNkryEE?=
 =?us-ascii?Q?COHKvN3hVOdDSSKOL1k+KCGaj3OvOY4JXBMK2/9qLy8y/HOVWNj6PgxxoTsm?=
 =?us-ascii?Q?/Ssb/VAE4crS3VgRe4+5ueqN7Hw0y8XsGfHQE8nbqmO6GibA6omKVDOZQ2rJ?=
 =?us-ascii?Q?oF430TSm3EYshr5y+MZXeCD43xqr7im0TO92Y3JpRJVXgK/+A/7dDw4v4ClU?=
 =?us-ascii?Q?nhK0XE7xmuzvixMzJqJGU9e6qsTA1FA76tL+Dq6elFRMR9V+AzQqywbP6HoV?=
 =?us-ascii?Q?7D6bOACt0q6LBD37FL2H5uEoAbMsjhWGyy+IhhBW89qA9oeML4CrxFQp3EsJ?=
 =?us-ascii?Q?etTQJm0t82D11rk6LJ8UXd7gmm1J9MFpC7jp9v0OQ5Ms8oV2xmCyl7d3eQDk?=
 =?us-ascii?Q?GA19Y0GCJUw7jlpNvSutSr0WYJPECDpDIWSFYXhUFfupM6r2bWzEoW+yQfUd?=
 =?us-ascii?Q?Oy1gP35qu3U3+ujp5SAJQhfxTVN2GI78xxPHSTlc0dij6CWKqY7wlqp3U7DC?=
 =?us-ascii?Q?pAGfodwP1IAcPz1zk2WIxSGdkGaNtEg+xiU+haUEm5VmSCwiMv0VY8jk7oLZ?=
 =?us-ascii?Q?js+kOn4QoKwvFmHLRmUoZ95vRUq7bXRtPhDkXBZjn1sy9g6Rw1Dz2NOfa+Sz?=
 =?us-ascii?Q?BIPV22xGtX4TaEzv1Lb8YUX8UL55ggv0e7Wp68jWFOFIHkVscwusQKM6UYCX?=
 =?us-ascii?Q?xFDe5aNjYCK7q7hdKKKa6mONws/y++zowBxCXAMiy6ay0TjmtemYic9u2NKu?=
 =?us-ascii?Q?y1C2MhNlOUyJzbUjqOJJ937zfUtdW5IABqbjGhJDQzJNSyMmGYJ8M4EFGZze?=
 =?us-ascii?Q?7Ha/XdFfrS3/UXwhVFCyAa9J3wiY5DBLiZXv1az37wUN3v4N?=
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
X-Exchange-RoutingPolicyChecked: S6Wv7qk5xns0hJ0ddVgedIzuZFgnJrT0e6qgf2QO184E3XB7e4qlOHpbz5H4pLdlYsUtSfxA0omDcwKPjuOmnCIZ2wtMJLQkldcC+jDg2R6H03hOq4SLPlVqxafkgz7YHG1zroqU4iQJpfeu3nkENjtAyNdXbuvhDtdDq8L4dyjOKSmr8rlebufFyy7le8lcXIdZ3AyB9Ee5yo0uRhyl4oupKipZRAVon1OH8qdgwJrHQSm7j3b2fE7YNQH+fiBkpEi8/v0Gh2GPJ4/8CL78Grti3dnoU8icXsbvqZwh0vInnbjVqIf2hdEvlEKXLxTIow/fBCIytxJFrWQ+dZrLKQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB7704.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 822937eb-4d0b-432f-da63-08df5cb320cd
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 03:00:52.8549
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: C33VEOr5DYhNX4ZZYkKXBTKM2Bw+JyCQuvUhJ9uob9HUP3pkRdVhb+l8EnR+kMFjgvUi7lnlquCp9BQJYVoXXw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB7640
X-OriginatorOrg: intel.com



> -----Original Message-----
> From: Emfox Zhou <emfox@debian.org>
> Sent: Thursday, December 17, 2026 9:05 PM
> To: Xu, Even <even.xu@intel.com>; Sun, Xinpeng <xinpeng.sun@intel.com>; J=
iri
> Kosina <jikos@kernel.org>; Benjamin Tissoires <bentiss@kernel.org>
> Cc: linux-input@vger.kernel.org; linux-kernel@vger.kernel.org
> Subject: [PATCH v9 1/2] HID: intel-thc-hid: intel-thc: Restore PRD tables=
 after
> DMA reset
>=20
> The controller updates receive PRD entries with the actual frame length a=
nd
> marks the last entry of each frame. The driver restores the entries to th=
eir
> original capacity before the engine reads them again.
>=20
> A DMA reset rewinds the ring pointers without restoring the PRD entries. =
If a
> queued frame was not read, its entries remain shortened.
> A later frame may then exceed the available capacity, causing a buffer ov=
errun
> and another DMA reset. Since the reset leaves the entries unchanged, the =
error
> can repeat.
>=20
> Rebuild the receive PRD tables before restarting DMA so that each entry a=
gain
> describes the full buffer capacity.
>=20
> Specifically, rebuild the RxDMA tables during DMA configuration and when =
an
> SWDMA transfer completes. Before starting SWDMA, wait for that engine to =
stop
> and rebuild its table as well. Skip disabled channels and channels whose =
tables
> have been released.
>=20
> The threaded interrupt handler can read the ring while the tables or DMA
> pointers are being reset. Add a PRD mutex to protect ring reads against t=
able
> rebuilds, engine start and stop, pointer resets and buffer release. When =
both
> locks are held, take the PRD mutex inside the bus lock.
>=20
> After a pointer reset, the ring can appear non-empty even though no new f=
rame
> has been written. Track each channel as THC_DMA_NONE, THC_DMA_ENABLED,
> or THC_DMA_STARTED, and allow ring reads only while it is THC_DMA_STARTED=
.
> Update and check the state under the PRD mutex, and read back the control
> register before publishing THC_DMA_STARTED.
>=20
> Fixes: a688404b2e20 ("HID: intel-thc-hid: intel-thc: Add THC DMA interfac=
es")
> Signed-off-by: Emfox Zhou <emfox@debian.org>
> ---
>  .../intel-thc-hid/intel-thc/intel-thc-dma.c   | 116 +++++++++++++++---
>  .../intel-thc-hid/intel-thc/intel-thc-dma.h   |  15 ++-
>  2 files changed, 116 insertions(+), 15 deletions(-)
>=20
> diff --git a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c b/driver=
s/hid/intel-
> thc-hid/intel-thc/intel-thc-dma.c
> index ff5d145b4..58ed07488 100644
> --- a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c
> +++ b/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c
> @@ -16,7 +16,7 @@ static void dma_set_prd_base_addr(struct thc_device *de=
v,
> u64 physical_addr,  {
>  	u32 addr_high, addr_low;
>=20
> -	if (!dma_config->is_enabled)
> +	if (dma_config->state =3D=3D THC_DMA_NONE)
>  		return;
>=20
>  	addr_high =3D upper_32_bits(physical_addr); @@ -30,10 +30,20 @@ static
> void dma_set_start_bit(struct thc_device *dev,
>  			      struct thc_dma_configuration *dma_config)  {
>  	u32 ctrl, mask, mbits, data, offset;
> +	bool is_rx;
>=20
> -	if (!dma_config->is_enabled)
> +	if (dma_config->state =3D=3D THC_DMA_NONE)
>  		return;
>=20
> +	/*
> +	 * Arm and publish under the lock the read path takes: a ring that was
> +	 * just rewound still reads as non-empty, so a reader in between would
> +	 * copy an entry the engine never wrote. TxDMA reads no ring.
> +	 */
> +	is_rx =3D dma_config->dma_channel !=3D THC_TXDMA;
> +	if (is_rx)
> +		mutex_lock(&dev->dma_ctx->prd_lock);
> +
>  	switch (dma_config->dma_channel) {
>  	case THC_RXDMA1:
>  	case THC_RXDMA2:
> @@ -92,6 +102,17 @@ static void dma_set_start_bit(struct thc_device *dev,
>  	default:
>  		break;
>  	}
> +
> +	if (is_rx) {
> +		/*
> +		 * The mutex orders the flag, not the write to the device:
> +		 * read the register back so the arming lands first.
> +		 */
> +		regmap_read(dev->thc_regmap, dma_config->dma_cntrl, &ctrl);
> +
> +		WRITE_ONCE(dma_config->state, THC_DMA_STARTED);
> +		mutex_unlock(&dev->dma_ctx->prd_lock);
> +	}
>  }
>=20
>  static void dma_set_prd_control(struct thc_device *dev, u8 entry_count, =
u8
> cb_depth, @@ -99,7 +120,7 @@ static void dma_set_prd_control(struct
> thc_device *dev, u8 entry_count, u8 cb_de  {
>  	u32 ctrl, mask;
>=20
> -	if (!dma_config->is_enabled)
> +	if (dma_config->state =3D=3D THC_DMA_NONE)
>  		return;
>=20
>  	if (dma_config->dma_channel =3D=3D THC_TXDMA) { @@ -119,7 +140,7 @@
> static void dma_clear_prd_control(struct thc_device *dev,  {
>  	u32 mask;
>=20
> -	if (!dma_config->is_enabled)
> +	if (dma_config->state =3D=3D THC_DMA_NONE)
>  		return;
>=20
>  	if (dma_config->dma_channel =3D=3D THC_TXDMA) @@ -179,7 +200,8 @@
> static void dma_set_max_packet_size(struct thc_device *dev, size_t size, =
 {
>  	if (size) {
>  		dma_config->max_packet_size =3D ALIGN(size, SZ_4K);
> -		dma_config->is_enabled =3D true;
> +		if (dma_config->state =3D=3D THC_DMA_NONE)
> +			WRITE_ONCE(dma_config->state,
> THC_DMA_ENABLED);
>  	}
>  }
>=20
> @@ -211,12 +233,27 @@ static void thc_copy_sgls_to_prd(struct thc_device
> *dev,  {
>  	unsigned int i;
>=20
> +	guard(mutex)(&dev->dma_ctx->prd_lock);
> +
> +	if (config->state =3D=3D THC_DMA_NONE || !config->prd_tbls)
> +		return;
> +
>  	memset(config->prd_tbls, 0, array_size(PRD_TABLE_SIZE, config-
> >prd_tbl_num));
>=20
>  	for (i =3D 0; i < config->prd_tbl_num; i++)
>  		thc_copy_one_sgl_to_prd(dev, config, i);  }
>=20
> +/*
> + * A frame that is never read leaves its entry short, and the engine
> +reads
> + * the table again on every start: put the capacity back.
> + */
> +static void thc_rebuild_rx_prd(struct thc_device *dev) {
> +	thc_copy_sgls_to_prd(dev, &dev->dma_ctx-
> >dma_config[THC_RXDMA1]);
> +	thc_copy_sgls_to_prd(dev, &dev->dma_ctx-
> >dma_config[THC_RXDMA2]);
> +}
> +
>  static int setup_dma_buffers(struct thc_device *dev,
>  			     struct thc_dma_configuration *config,
>  			     enum dma_data_direction dir)
> @@ -228,7 +265,7 @@ static int setup_dma_buffers(struct thc_device *dev,
>  	size_t buf_sz;
>  	int count;
>=20
> -	if (!config->is_enabled)
> +	if (config->state =3D=3D THC_DMA_NONE)
>  		return 0;
>=20
>  	memset(config->sgls, 0, sizeof(config->sgls)); @@ -266,6 +303,17 @@
> static int setup_dma_buffers(struct thc_device *dev,
>=20
>  static void thc_reset_dma_settings(struct thc_device *dev)  {
> +	struct thc_dma_context *dma_ctx =3D dev->dma_ctx;
> +	int chan;
> +
> +	guard(mutex)(&dma_ctx->prd_lock);
> +
> +	/* The rewind below discards the queue, so no read may start. */
> +	for (chan =3D 0; chan < MAX_THC_DMA_CHANNEL; chan++) {
> +		if (READ_ONCE(dma_ctx->dma_config[chan].state) =3D=3D
> THC_DMA_STARTED)
> +			WRITE_ONCE(dma_ctx->dma_config[chan].state,
> THC_DMA_ENABLED);
> +	}
> +
>  	/* Stop all DMA channels and reset DMA read pointers */
>  	regmap_write_bits(dev->thc_regmap,
> THC_M_PRT_READ_DMA_CNTRL_1_OFFSET,
>  			  THC_M_PRT_READ_DMA_CNTRL_START, 0); @@ -
> 293,7 +341,7 @@ static void release_dma_buffers(struct thc_device *dev,
>  	size_t prd_tbls_size =3D array_size(PRD_TABLE_SIZE, config->prd_tbl_num=
);
>  	unsigned int i;
>=20
> -	if (!config->is_enabled)
> +	if (config->state =3D=3D THC_DMA_NONE)
>  		return;
>=20
>  	for (i =3D 0; i < config->prd_tbl_num; i++) { @@ -316,6 +364,8 @@ stati=
c
> void release_dma_buffers(struct thc_device *dev,
>  		config->prd_tbls =3D NULL;
>  		config->prd_tbls_dma_handle =3D 0;
>  	}
> +
> +	WRITE_ONCE(config->state, THC_DMA_NONE);
>  }
>=20
>  struct thc_dma_context *thc_dma_init(struct thc_device *dev) @@ -327,6
> +377,7 @@ struct thc_dma_context *thc_dma_init(struct thc_device *dev)
>  		return NULL;
>=20
>  	dev->dma_ctx =3D dma_ctx;
> +	mutex_init(&dma_ctx->prd_lock);
>=20
>  	dma_ctx->dma_config[THC_RXDMA1].dma_channel =3D THC_RXDMA1;
>  	dma_ctx->dma_config[THC_RXDMA2].dma_channel =3D THC_RXDMA2;
> @@ -441,6 +492,8 @@ void thc_dma_release(struct thc_device *dev)  {
>  	int chan;
>=20
> +	guard(mutex)(&dev->dma_ctx->prd_lock);
> +
>  	for (chan =3D 0; chan < MAX_THC_DMA_CHANNEL; chan++)
>  		release_dma_buffers(dev, &dev->dma_ctx-
> >dma_config[chan]);  } @@ -484,13 +537,15 @@ int thc_dma_configure(struct
> thc_device *dev)
>  	struct thc_dma_context *dma_ctx =3D dev->dma_ctx;
>  	int chan;
>=20
> -	thc_reset_dma_settings(dev);
> -
>  	if (!dma_ctx) {
>  		dev_err_once(dev->dev, "Cannot do DMA configure because
> DMA context is NULL\n");
>  		return -EINVAL;
>  	}
>=20
> +	thc_reset_dma_settings(dev);
> +
> +	thc_rebuild_rx_prd(dev);
> +
>  	for (chan =3D 0; chan < MAX_THC_DMA_CHANNEL; chan++) {
>  		dma_set_prd_base_addr(dev,
>  				      dma_ctx-
> >dma_config[chan].prd_tbls_dma_handle,
> @@ -519,7 +574,12 @@ void thc_dma_unconfigure(struct thc_device *dev)  {
>  	int chan;
>=20
> +	guard(mutex)(&dev->dma_ctx->prd_lock);
> +
>  	for (chan =3D 0; chan < MAX_THC_DMA_CHANNEL; chan++) {
> +		if (READ_ONCE(dev->dma_ctx->dma_config[chan].state) =3D=3D
> THC_DMA_STARTED)
> +			WRITE_ONCE(dev->dma_ctx->dma_config[chan].state,
> +				   THC_DMA_ENABLED);
>  		dma_set_prd_base_addr(dev, 0, &dev->dma_ctx-
> >dma_config[chan]);
>  		dma_clear_prd_control(dev, &dev->dma_ctx-
> >dma_config[chan]);
>  	}
> @@ -541,7 +601,16 @@ static int thc_wait_for_dma_pause(struct thc_device
> *dev, enum thc_dma_channel c
>  			((channel =3D=3D THC_RXDMA2) ?
> THC_M_PRT_READ_DMA_CNTRL_2_OFFSET :
>=20
> THC_M_PRT_READ_DMA_CNTRL_SW_OFFSET);
>=20
> -	regmap_write_bits(dev->thc_regmap, ctrl_reg,
> THC_M_PRT_READ_DMA_CNTRL_START, 0);
> +	{
> +		guard(mutex)(&dev->dma_ctx->prd_lock);
> +
> +		if (READ_ONCE(dev->dma_ctx->dma_config[channel].state) =3D=3D
> +		    THC_DMA_STARTED)
> +			WRITE_ONCE(dev->dma_ctx-
> >dma_config[channel].state,
> +				   THC_DMA_ENABLED);
> +		regmap_write_bits(dev->thc_regmap, ctrl_reg,
> +				  THC_M_PRT_READ_DMA_CNTRL_START, 0);
> +	}
>=20
>  	sts_reg =3D (channel =3D=3D THC_RXDMA1) ?
> THC_M_PRT_READ_DMA_INT_STS_1_OFFSET :
>  			((channel =3D=3D THC_RXDMA2) ?
> THC_M_PRT_READ_DMA_INT_STS_2_OFFSET :
> @@ -695,6 +764,18 @@ static int thc_dma_read(struct thc_device *dev,
>=20
>  	*read_len =3D 0;
>=20
> +	guard(mutex)(&dev->dma_ctx->prd_lock);
> +
> +	/*
> +	 * Nothing in the ring is ours until the engine is started: after a
> +	 * reset the pointers alone say nothing about what was written.
> +	 */
> +	if (READ_ONCE(read_config->state) !=3D THC_DMA_STARTED) {
> +		if (read_finished)
> +			*read_finished =3D 1;
> +		return 0;
> +	}
> +
>  	if (!is_dma_buf_empty(dev, read_config, &read_ptr, &write_ptr)) {
>  		prd_table_index =3D write_ptr & THC_POINTER_MASK;
>=20
> @@ -750,7 +831,7 @@ int thc_rxdma_read_safe(struct thc_device *dev, enum
> thc_dma_channel dma_channel
>=20
>  	dma_config =3D &dev->dma_ctx->dma_config[dma_channel];
>=20
> -	if (!dma_config->is_enabled) {
> +	if (dma_config->state =3D=3D THC_DMA_NONE) {
>  		dev_err_once(dev->dev, "The DMA channel %d is not enabled",
> dma_channel);
>  		return -EINVAL;
>  	}
> @@ -803,11 +884,16 @@ static int thc_swdma_read_start(struct thc_device
> *dev, void *write_buff,
>  	if (ret)
>  		return ret;
>=20
> -	if (thc_wait_for_dma_pause(dev, THC_RXDMA1) ||
> thc_wait_for_dma_pause(dev, THC_RXDMA2))
> +	if (thc_wait_for_dma_pause(dev, THC_RXDMA1) ||
> +	    thc_wait_for_dma_pause(dev, THC_RXDMA2) ||
> +	    thc_wait_for_dma_pause(dev, THC_SWDMA))
>  		return -EIO;
>=20
>  	thc_reset_dma_settings(dev);
>=20
> +	/* A transfer that timed out left its frame length in the entry. */
> +	thc_copy_sgls_to_prd(dev, &dev->dma_ctx-
> >dma_config[THC_SWDMA]);
> +
>  	/*
>  	 * Max input size control feature is only available for RxDMA, it must =
keep
> disabled
>  	 * during SWDMA operation, and restore to previous state after SWDMA
> is done.
> @@ -892,6 +978,8 @@ static int thc_swdma_read_completion(struct thc_devic=
e
> *dev)
>=20
>  	thc_reset_dma_settings(dev);
>=20
> +	thc_rebuild_rx_prd(dev);
> +
>  	dma_set_start_bit(dev, &dev->dma_ctx->dma_config[THC_RXDMA2]);
>=20
>  	ret =3D thc_interrupt_quiesce(dev, false); @@ -921,7 +1009,7 @@ int
> thc_swdma_read_safe(struct thc_device *dev, void *write_buff, size_t writ=
e_l  {
>  	int ret;
>=20
> -	if (!(&dev->dma_ctx->dma_config[THC_SWDMA])->is_enabled) {
> +	if (dev->dma_ctx->dma_config[THC_SWDMA].state =3D=3D
> THC_DMA_NONE) {
>  		dev_err_once(dev->dev, "The SWDMA channel is not enabled");
>  		return -EINVAL;
>  	}
> @@ -1072,7 +1160,7 @@ int thc_dma_write(struct thc_device *dev, void
> *buffer, size_t buf_len)
>  	u32 sts, ctrl;
>  	int ret;
>=20
> -	if (!(&dev->dma_ctx->dma_config[THC_TXDMA])->is_enabled) {
> +	if (dev->dma_ctx->dma_config[THC_TXDMA].state =3D=3D THC_DMA_NONE)
> {
>  		dev_err_once(dev->dev, "The TxDMA channel is not enabled\n");
>  		return -EINVAL;
>  	}
> diff --git a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.h b/driver=
s/hid/intel-
> thc-hid/intel-thc/intel-thc-dma.h
> index f6152b420..b7c4cb898 100644
> --- a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.h
> +++ b/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.h
> @@ -6,6 +6,7 @@
>=20
>  #include <linux/bits.h>
>  #include <linux/dma-mapping.h>
> +#include <linux/mutex.h>
>  #include <linux/sizes.h>
>  #include <linux/time64.h>
>  #include <linux/types.h>
> @@ -84,11 +85,18 @@ struct thc_prd_table {
>=20
>  #define PRD_TABLE_SIZE	sizeof(struct thc_prd_table)
>=20
> +enum dma_state {
> +	THC_DMA_NONE =3D 0,
> +	THC_DMA_ENABLED,
> +	THC_DMA_STARTED,
> +};

It's better to use thc_dma_state name to avoid confliction with other commo=
n DMA name.
Others are fine.
Reviewed-by: Even Xu <even.xu@intel.com>

> +
>  /**
>   * struct thc_dma_configuration - THC DMA configure
>   * @dma_channel: DMA channel for current DMA configuration
>   * @prd_tbls_dma_handle: DMA buffer handle
>   * @dir: Direction of DMA for this config
> + * @state: DMA channel state: none, enabled, or started
>   * @prd_tbls: PRD tables for current DMA
>   * @sgls: Array of pointers to scatter-gather lists
>   * @sgls_nent_pages: Number of pages per scatter-gather list @@ -104,7 +=
112,7
> @@ struct thc_dma_configuration {
>  	enum thc_dma_channel dma_channel;
>  	dma_addr_t prd_tbls_dma_handle;
>  	enum dma_data_direction dir;
> -	bool is_enabled;
> +	enum dma_state state;
>=20
>  	struct thc_prd_table *prd_tbls;
>  	struct scatterlist *sgls[PRD_TABLES_NUM]; @@ -123,6 +131,8 @@
> struct thc_dma_configuration {
>   * struct thc_dma_context - THC DMA context
>   * @thc_dma_configuration: Array of all THC Channel configures
>   * @use_write_interrupts: Indicate TxDMA using interrupt or polling
> + * @prd_lock: Keeps the DMA read path off the tables while they are
> + *            rebuilt, armed, stopped or released
>   * @rx_max_size_en: Temp flag to indicate THC I2C Rx max input size cont=
rol
> feature
>   *                  enabled or not, only be used during SWDMA operation.
>   * @rx_int_delay_en: Temp flag to indicate THC I2C Rx interrupt delay fe=
ature
> @@ -132,6 +142,9 @@ struct thc_dma_context {
>  	struct thc_dma_configuration dma_config[MAX_THC_DMA_CHANNEL];
>  	u8 use_write_interrupts;
>=20
> +	/* Taken inside the bus lock, never the other way round. */
> +	struct mutex prd_lock;
> +
>  	bool rx_max_size_en;
>  	bool rx_int_delay_en;
>  };
