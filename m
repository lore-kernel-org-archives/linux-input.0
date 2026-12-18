Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797562863;
	b=a1FfakeGumFev3E/ZzisYy+zOOEZ167+FgUh98L9NVBhch39+Baxqh/KiBRF52oi5kJt
	 vNYnDMkL6UJ/N2DwcmOJWr8AQp6QybmObbmqgI9ErcMiVXlHhaH1dm/VCR8ui8qMxwH0F
	 jpbUwVe9uugfPX/TEs2crthFm8MVzp1WCDImWyspeFL3HEsTH+WCSBgeYN7lPRauQ1aw8
	 votzOnLRPqY1KKcV4m28572hzF9s41HcKSmf4JtwJ4RxWA2ZKr6jiXG1MkZ4xwzQ4mF0c
	 1o5co8O8A1VJD0x3FJEdMHK9Xn34OoSsW2q6iZ3LHDSgtHIcuBzpGb9SSSLldgfMC7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562863;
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
	bh=796MAbCxdG0obRlSDKx7MEcsyq6R+3os+GaJbw1m6lA=;
	b=EM/9kxaPeBJ4hpwAJ1vb/+h8xn0BgzIgQ6KwQN6gKFK+dlymblbA60tCdXoLV1Or9XSY
	 aJjHpdi7I7nnC37RkATjX9lNSKTM9Q2F1NvA+pefG3TqnNczSa2P6yHD15uHOh6lid2aB
	 cBxUoY+JFykTjWOUJdbo7886xF/D/AiTJWLkX0B8yTsPaD2eCH4KSnQq8wctQewFinPB+
	 ZGfXKYTMdjFqJ1k5ZBc+V/SyHIS0ww17NNuQmxPpf4SrNB1gggon8n+MErVIagGm7ctvl
	 JojiRxXNaZLejUT4v6fameof/puS2I2ytGxp9TV/UuPiBeZEKrXdzXHCfY+gBcakSEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EJNYo+xH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA3B5606A32D;
	Fri, 18 Dec 2026 03:01:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA3B5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EJNYo+xH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797562864; x=1829098864;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=WztEQsv9dO94xi4QUIBXW0D1NODa+8v1kWUF+kp+DE4=;
  b=EJNYo+xH85Rd4ZXM4npocmxWnIREP0Vi45CDAkA1wpDZ7Vv82b9oHt+5
   AdWA5C57hRFqZ03/ZCcoDFg8OEEgaaxZmOzMW94A3JZibBHiQVszCJXbJ
   xx9EA0EFELs6kzoYEVgE1j+q9IW79R10xFIQJ9hGl+YdSX1AZgh1Zq9Cn
   dBBq+NGyUXyHjf5lFFww8ab+R3UeDFrWmDrWLylM8AGUg0/2RS5paIGzM
   sczWtJGGi+v92VvTh330Jj5lQ8rDBoG+xdn7p87WwgSQYR8tPL1AZ/3yz
   qBiLWydFATo0C467vir2eLhfuuICxgJ2/PLcTkq6/PirOi4e1wd7kKEnq
   g==;
X-CSE-ConnectionGUID: lR20E3VtRreGnNhC6NxWKA==
X-CSE-MsgGUID: Ix9+23LjSFSNCtjH/5p3Uw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="180306"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="180306"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:01:03 -0800
X-CSE-ConnectionGUID: 4T0hdiY+Tr6H5M5eFHwVIA==
X-CSE-MsgGUID: 84fFT1yeROi7eIIQJkkDVQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19827213"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:01:02 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 19:01:01 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 19:01:01 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.63) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 19:01:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XboLRLPEFpkHcx9EvDFeNIEiV1+7Gcz6Fyxr91AnZ8t0GY8/y9m6BQCeJ6NSPLrDqNnqedAI/NPAwQsa9q5Dam+Gz26iQ0A6VXfgipeWK5Kgu5DK02EdhLHbLTu+vCf6AdMwURJnhxVMFxJuKPYu1BR6qpafYoPClJA1HS5z2lr1jg8T7wiKoxqvZvr45vaT4d7KYVFyloXwFEBWVKWa9oM5tQjlRMQOWBP2qFkUqj8gKKm0O0IDhzh28uqbsYuZoJPirrEI7z+AXgG/mXOf+EZntmOy/ImB1i0CupuBxuqt9NV5ZjRbickAeyxJd2S6y4crZW3mk8y48xHkVDe/rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=796MAbCxdG0obRlSDKx7MEcsyq6R+3os+GaJbw1m6lA=;
 b=WZXHAF9iWLshGZtC2qAV8BLyr7wWuSmRWlOFKA4nwX5bPRjJzOaYcQz6syrNzwP+QMMLqMUZ3D4p1pzwLvDy6eP3RP2DoW0ku/dFra3ePSBFt+WQmwQQsiIpb3j7Awvi74+6yGfzhM0hvVDGbd1AWUSjYKwLan04b5sgZTSvmdOFcO82IP3XUnN230SdWsRnS8rCHHSRUHU4O3s8mKsZkAB6h01IEb5DJp/fkowtDdstMBFYF2IpZXsfH/ZfW2wTPlYMeTKMcgiWA/ouhvqkp97F4l4XhQBdoboeerDKY5vMhSNzBOlp6PZx+YWWGUBdfXNZNGi0o9tb9x9JJOI0TA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com (2603:10b6:a03:4e7::5)
 by SN7PR11MB7640.namprd11.prod.outlook.com (2603:10b6:806:341::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Fri, 18 Dec
 2026 03:00:57 +0000
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5]) by SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5%6]) with mapi id 15.21.0688.013; Fri, 18 Dec 2026
 03:00:57 +0000
From: "Xu, Even" <even.xu@intel.com>
To: Emfox Zhou <emfox@debian.org>, "Sun, Xinpeng" <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
CC: "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v9 2/2] HID: intel-thc-hid: quickspi, quicki2c: Skip empty
 DMA reads
Thread-Topic: [PATCH v9 2/2] HID: intel-thc-hid: quickspi, quicki2c: Skip
 empty DMA reads
Thread-Index: AQHdjidE8krQ22NZpEKeztH4+ccjC7diGApA
Date: Fri, 18 Dec 2026 03:00:57 +0000
Message-ID: <SJ0PR11MB7704CC8B084AD2BC7FF8B683F45C2@SJ0PR11MB7704.namprd11.prod.outlook.com>
References: <20261217130443.11-1-emfox@debian.org>
 <20261217130443.11-3-emfox@debian.org>
In-Reply-To: <20261217130443.11-3-emfox@debian.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB7704:EE_|SN7PR11MB7640:EE_
x-ms-office365-filtering-correlation-id: f0581477-61c0-45ee-ba4d-08df5cb32366
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|56012099006|11063799006|4143699003|261009223027099003|3023799007|38070700021|18002099003|22082099003|261026140227099003|261028144727099003|261102123227099003|261022105027099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info: 1+izD7ZXSR04LO/+T8bm7XrszLWaybL7sJKDZZWIG2pfeRTkysyYUAsrXbLKGqweb4IW6/5xWS0Aa7gWu6kZShjIGFUD+xcwQm+saf3yQU0kis/eHomUWOUey6IN7rYgQkW+Yvp1ck7QYhxyu1NUbFtDX01UqjU4viYz1w8eZwY1yGH8m5m/vhrqWr0GW71/1J+1p5ble8dg41tdpN5uQVpo1aytae4w3yAyWZ6PyOCJ8egYga9l18LlJ4LXFKhRyfRYwRT2iLGK/8gjvCbR52jco5vs+TJ7wHtXeaqB2RSih78W2Ucsi6Gz0QlKSTJIxkrwWuAbLxpKKebJYfxvtqooI1IzKfTeqKntC9tgWQ7DACr0QHZbKCVrV5NMFiHTlJtCtjMvnYd5vNPvlWQWZ86vKMIe2ISCcIwEnGTDQuMkqHjkwPkE+ORr2cj5JPt7dkqWZIgdmxROEaZ2X1+xvHmPi8IuiShOtlnnlTaeT2oQzv9Wi9W6vBKjDBHts3LSXQHQ/AhaGAtbOh+szI0xhuT6Bkxv2pgZ3BqrJ/lvqUQtagkfOS+vPEAmBKsP9PkrAZN8ziUO1aF4ry4XSM/Vqxcs5EebY9HTpzTinOhMUhKKHILLi59cqLCGkvhEJkTSbItL9txWJZqdMgt5cUWcqhpT9lOGg452RPbuyjuzRPQXGqUOXVDqyjp9hfEWMvOT7iEf49C7VUnz+/0I7eG5c32U0H1KNBy1T+/tCAdFg0Y=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB7704.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(56012099006)(11063799006)(4143699003)(261009223027099003)(3023799007)(38070700021)(18002099003)(22082099003)(261026140227099003)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?4d8mf4Vxy9HqZsFPR+1UZcPFH8Ryr89BlJqpb0+7NbnqyZafcCUqT3ZtmZNy?=
 =?us-ascii?Q?DZ8H5YNHBebbb6LC2qT0tY8QSBekHuTH3RGHur+/WVYyv2ZyMMVMWE4UgKOp?=
 =?us-ascii?Q?HkxXt3em5G2vdthMKS5cuTa02dHQQRvZ/BnAvNWCfg6KJI6nmEEfyjfVmEMh?=
 =?us-ascii?Q?QsvVHEYjc2AQJMKRmVyqc7Or2581p1I5qC/Qr2bVqWXK+Fam0NicLrI0AaIl?=
 =?us-ascii?Q?EbZ18mb09MBJWeAh65kDf2IaNMRcwJ0A84AbgwsGaft0QWKUiLx3oszHk0sH?=
 =?us-ascii?Q?TJgU9SF/UzdtC2MzlCT3hNUdyKWjml0B4aGx2I8GXbUIsbmZUSVNKEum2O2a?=
 =?us-ascii?Q?2DKEwN6imYP5YFEFige4GpNsUXxbmpzRfgJYpoC+4sPu9zbLW72XU17ehWdD?=
 =?us-ascii?Q?SloRwiJW8nwnYFun6fdSIvwSK3jYDq0xDWoGdFqaAtglJiWTllnTugUG+6Ls?=
 =?us-ascii?Q?DGQ1R/IuPvP3fkck0UbMDaeMkbBNwuhV3+2O+iHQv/hHIUbRckxYXQ11BGCi?=
 =?us-ascii?Q?7O4zqM1C6kEcjnOo05wWINe+RdDWYmNrrrf3vvt61jGM3KF6CeEWuyTGdz2c?=
 =?us-ascii?Q?TtO+KeqbRM/c8KNqgbW67CLSObE3LVH1ABI6xOMSpt0ItmRJYc4T5dtR9Jgu?=
 =?us-ascii?Q?fgvaed+2oSB4jptwyoHPRO/HIAxhk2FyLNz4YMaEJUZ5uu7lBi1jpr7bb/iH?=
 =?us-ascii?Q?pvDi0vLScYTTM02Unkky0ddiKnauucJzhQJ/W0wgbnViYUDdvxqzl36Vv4+W?=
 =?us-ascii?Q?V9xjlq+nNYiDKojyrS62oXuGp+ZDmkkj5LXsiKuCVnE3+ruZr8MJUY6EeBTT?=
 =?us-ascii?Q?Zt8Bm/L1uD/lBQ8y6syZ5j5SCfryEe+n1KHLZrp7bvUqlTlwbigbbk1j33bl?=
 =?us-ascii?Q?K+9VzEgGjRFDvweSHHmLuHv+fE0/meDPcNTqKp/2szuOLpcW2eJ2VNT8EJvZ?=
 =?us-ascii?Q?sCrSlJd9utCGLXrxhb4F8WESUK+qtEP3yEl8tI580pnD47cEvSRTzqfzsrjj?=
 =?us-ascii?Q?iczdfwPQxS1IGqif0rl1McBw+11IO/zf0Mhb7LXsF8LnQmgZPhYq/jwY34Ut?=
 =?us-ascii?Q?7pB7UgCJnkYBJGctwTvEmuyktNUtovfmJtC0H0l5bn60TfG91iYUEgu2pAd7?=
 =?us-ascii?Q?/gv+zj26vZqKnphS2ULdqrHwiAGI/awis4rSRp2TY4jW3jiJDooigIk/8a4M?=
 =?us-ascii?Q?e8vZoadhh57eHsbrTzDi2kCO88DPWq+ifbMc/FgZY9LZxPJQByVPzEs5taHw?=
 =?us-ascii?Q?uok+bm7ypVao+pqJEaL6EyJXgvM3hgUgi2ugSyGPjgrGCfUnboskdXY/cmL9?=
 =?us-ascii?Q?e/eKxnJ79GxsP+BgC3VQm3A4bjD5B1gJNXh9bcFsv+HwPQaq9n5LkBsHHJxt?=
 =?us-ascii?Q?Z0ZF/h6Uly59lR5tw0vHuUvU1ymhbe2WAcjMo6qwLZYLl8HdpIMoTBIjX99x?=
 =?us-ascii?Q?rd3IqqpuKm3kKijgVrNNVWyr6ZwRwHxLo0CEKJ46EnKAO+Vlm7ivpsKOLrsJ?=
 =?us-ascii?Q?10j8x1Me7c50xliDjv4vsHvEdH6EGoVpRXvCXRPEegkxPHKo1yWT7Kfk6e+l?=
 =?us-ascii?Q?uh++CxtOLMQuf42UCGjHCLsL1UTcG71w+an+8PK0GLrkxmVptZN4repJqE41?=
 =?us-ascii?Q?pjYPhsixP7jmBWqcIV4UaTkzuItkcq6y8a8qVA81aGAQR4cd+9OGUG4BMczW?=
 =?us-ascii?Q?czIAXlY4IiJGgjS0neSmh+vSQYRSLT7/nKAJKZ14kV8pbINE?=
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
X-Exchange-RoutingPolicyChecked: MiubM8T7gTh9LqkxybsyGoc62nICxc0kMAGlEImyQzDHPltnw6iu+GG2VtIe3fdQu2xs1IWMB6ZOC+exhIauOeoYRJV+YxYBoJI07M7G9IucBEUhWN9a1Liknk8E78C/TTo6YizSHkjaJYhPXppM4dbMwdBsY7y8FUoMdKcfC6Ckx3EfZZD0kBzFrbz5uuh6tbUASvf/Y9WaWY3h45gQoRN3fsoTfmRYRDG1ENBikiyDwUKDrIcceL2K6hqqFiOnZe0oZ41D0IeT/KNasL+GfcFTYRNVSwSKRPlj3r/jWhWBOpMH9IIvqdx61EOlS7hxr2n6dQMJFPopQYV4yThWbw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB7704.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f0581477-61c0-45ee-ba4d-08df5cb32366
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 03:00:57.2566
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: akXCWgB3ChmYWNr9S1aJd/S9wjZXYyZc3nlFXsiZTzM4vygcnH+wFP2PHlZ+e+NOKjfrEKnyooAMghIKasGCGA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB7640
X-OriginatorOrg: intel.com



> -----Original Message-----
> From: Emfox Zhou <emfox@debian.org>
> Sent: Thursday, December 17, 2026 9:05 PM
> To: Xu, Even <even.xu@intel.com>; Sun, Xinpeng <xinpeng.sun@intel.com>; J=
iri
> Kosina <jikos@kernel.org>; Benjamin Tissoires <bentiss@kernel.org>
> Cc: linux-input@vger.kernel.org; linux-kernel@vger.kernel.org
> Subject: [PATCH v9 2/2] HID: intel-thc-hid: quickspi, quicki2c: Skip empt=
y DMA
> reads
>=20
> thc_rxdma_read_safe() can return success without reading a frame, reporti=
ng a
> length of zero. Both interrupt handlers currently process the buffer even=
 in this
> case.
>=20
> QuickSPI rejects the stale buffer as an invalid frame length, while Quick=
I2C
> interprets the previous frame again and may resend its report.
>=20
> Skip buffer processing when the DMA read length is zero. This still allow=
s
> QuickI2C to handle a reset acknowledgment: its protocol length field is z=
ero, but
> the DMA read contains a frame.
>=20
> Fixes: 4138f21115ae ("HID: intel-thc-hid: intel-quickspi: Complete THC Qu=
ickSPI
> driver")
> Fixes: 66b59bfce6d9 ("HID: intel-thc-hid: intel-quicki2c: Complete THC Qu=
ickI2C
> driver")
> Signed-off-by: Emfox Zhou <emfox@debian.org>
> ---
>  drivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c | 3 +++  drivers=
/hid/intel-
> thc-hid/intel-quickspi/pci-quickspi.c | 3 +++
>  2 files changed, 6 insertions(+)
>=20
> diff --git a/drivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c
> b/drivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c
> index 387a2d643..a91a3bb76 100644
> --- a/drivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c
> +++ b/drivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c
> @@ -301,6 +301,9 @@ static int handle_input_report(struct quicki2c_device
> *qcdev)
>  		if (ret)
>  			return ret;
>=20
> +		if (!report_len)
> +			continue;
> +
>  		if (!pkt->len) {
>  			if (qcdev->state =3D=3D QUICKI2C_RESETING) {
>  				qcdev->reset_ack =3D true;
> diff --git a/drivers/hid/intel-thc-hid/intel-quickspi/pci-quickspi.c
> b/drivers/hid/intel-thc-hid/intel-quickspi/pci-quickspi.c
> index 636c8dd79..f7e6fc7f6 100644
> --- a/drivers/hid/intel-thc-hid/intel-quickspi/pci-quickspi.c
> +++ b/drivers/hid/intel-thc-hid/intel-quickspi/pci-quickspi.c
> @@ -335,6 +335,9 @@ static irqreturn_t quickspi_irq_thread_handler(int ir=
q,
> void *dev_id)
>  				goto end;
>  			}
>=20
> +			if (!input_len)
> +				continue;
> +
>  			quickspi_handle_input_data(qsdev, input_len);
>  		}
>  	}

Reviewed-by: Even Xu <even.xu@intel.com>

