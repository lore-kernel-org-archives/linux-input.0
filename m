Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797389369;
	b=ItN2ytOt8XiGY+LrxxzPDmyUHKzj5m7XYvp40C/FeOZcuIGVufFbIqxjURPGbhNjF905
	 a8Wj4SoUf5JjlXpc5XGQrqDWTqt1E/f6JJwNhI3zRg3gFmh/pkFK0bV95DfHpK9pbgoNA
	 HwZmDc9fCap9YRURddy59moctnG/AMmBnpcsSD2nBuImEiYrVodcCYs36BrKHi76eB1OK
	 ebEygSITk9SzDVOmcxVIYP9Qt8ll3XU4FX3B+HXUHCWB0zLUvNHmca1lxC118tvievuxx
	 ShwsZu2ivygSOlLM7vupTxudYolsUc20i1gvhdcyzBZkGqpLTf5U7yqH9LIdrbwO+jg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797389369;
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
	bh=dIJgCNzvfba+6AOemPde4tvpMQon/K83hyQGWLCOdrc=;
	b=gE4OmCoBfPxH6kYzI7s2TDhvC/zCuXEmwaNnEG6pF34VsWWEJoBDGomO4PB/HyIe4uHt
	 J7Vb5XqqIMoNP3YcYSkuvNvUdork7F/+zNWN6oRD93zepBv7wXij6VL03SLyEEiZKiWS3
	 oXjcrnTnqszMLZmCsNl2Oy2jQ2sjHVVF8pe0FZyAsSJQq3IHhpaO6PFsq3Y0o91HQjZsD
	 UaUBKsTI+iigNaq02n+xb/CL3HeBk1Oj1iVJEXJtfTn9uU7+95J3i3tNG7+ybz6zqyowr
	 ERK220Gu/JGStld84V9BwLKLRQwM9CBLHzGLysb1oMbXnt6GE+uOlYp+lwEUUFyr9jg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ORu3WSBF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE754606A33B;
	Wed, 16 Dec 2026 02:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE754606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ORu3WSBF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797389369; x=1828925369;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=dIJgCNzvfba+6AOemPde4tvpMQon/K83hyQGWLCOdrc=;
  b=ORu3WSBFYYj4p0/N/sFhBfDyjxwrHdSGln042bYUtJ9r6RojhFp4Jc0v
   YI3CRZiBaXE9RNXyp0kCpwIEWG9sH+qLnLcN514zFPE1IiM1WgZKa/V+H
   S1kOZgcKKrAaZZ02tjb6QZiC5wIdF4o+0dh9iD/armN6usTLX07iBJVy6
   Fydu1o6oeTw27MdeTPlTAUIPoWOXZ1QAIFqY9KN9GZiO3FACMy+bjZepM
   AtQ53OxJ7ggQ8aazdiv0BhdPt4X3h08/CJ5YXNnwMhmhcDuJusk06lNpu
   15GGupm3qCGJdu5gM50oW38SXxMmnVTBXSCjIn+iKEZ43f6I6zGb3XPVv
   g==;
X-CSE-ConnectionGUID: MRkuVZ+RR42TH3z3nAW13Q==
X-CSE-MsgGUID: BGJ5iRe0RN6kJYF9Kh0wJQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6484446"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6484446"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 18:49:29 -0800
X-CSE-ConnectionGUID: 8BbfTeWSQweTZTNJcXKwkw==
X-CSE-MsgGUID: o0I9BP2dTbaEzgLy9alrCw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="19202421"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 18:49:28 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 18:49:27 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 18:49:27 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.59) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 18:49:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DmxKJAuoTVFMf0mzOaAvCZar9a1V+qgjyabFXWAjyvIgVqUWb45nYe9DRX63ZaQ+LoqhBfiQtw8zY1CPGaUwvA4JnnwQ2fBPgMoF291UlREhq2REn4K8G7a4VUS7xojKAhzmd/XeqytpHirOfBojf2OR2AlEYNvT0oMr88Psf5fEyl/XePliLM1z7DQJcCpYWzQpgN2sCEb7zaf76mOamnV1SRbcUc9rvpPZLXnM5LQmK280KQ8clsY6agZ+panVP0gsf9W0yZTrxVDMWzRm3qiBA++LHL6ykMttl6bj8sde+DQl57SIXPb1un/zcO14wDBORXKtVcOXTQFBSSu0CQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dIJgCNzvfba+6AOemPde4tvpMQon/K83hyQGWLCOdrc=;
 b=KBVwnxydEOKtzsskw07ahs4vk9055ZwgVQ+rzgEkVKQQWgorWT97W/iJwHKb/DF1+CvlK8dX/AYIAb44RkqspVPmGYXkK41+rg0KHYacbSxwHXmeO5pPxbXDNgPruxDUfYldJiAAJTH9Y8/kxNV3ZRFfKRhJcyhrXYmO3CBqi/MomXzNrvmohR/Wwu1qB37nb32jQppJLsEXz3cJhr8xd8D0mvwajCuLTY/iihWs+41iwxQOCuoJgBAcBtRk3ZJZaU32WYjP/LHBjC5jfwCPufP3pVOiEi98r2N7NLU7BV0oHkY5jxETmZtzGp522HjA1z75oY4Nmfw1et9SKnAegQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com (2603:10b6:a03:4e7::5)
 by BN7PR11MB270268.namprd11.prod.outlook.com (2603:10b6:406:8d::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Wed, 16 Dec
 2026 02:49:19 +0000
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5]) by SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5%6]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 02:49:19 +0000
From: "Xu, Even" <even.xu@intel.com>
To: Emfox Zhou <emfox@debian.org>, "Sun, Xinpeng" <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
CC: "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v7 2/2] HID: intel-thc-hid: quickspi, quicki2c: skip an
 empty read
Thread-Topic: [PATCH v7 2/2] HID: intel-thc-hid: quickspi, quicki2c: skip an
 empty read
Thread-Index: AQHddoIh2UZ4HGZr30ySFLMtUkGVXrdfImQQ
Date: Wed, 16 Dec 2026 02:49:19 +0000
Message-ID: <SJ0PR11MB77040275FEC4D7F90E83FFAFF45E2@SJ0PR11MB7704.namprd11.prod.outlook.com>
References: <20261117105427.319242-1-emfox@debian.org>
 <20261117105427.319242-3-emfox@debian.org>
In-Reply-To: <20261117105427.319242-3-emfox@debian.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB7704:EE_|BN7PR11MB270268:EE_
x-ms-office365-filtering-correlation-id: bbd8dc71-b979-43e4-b50f-08df5b1f2ee6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|11063799006|4143699003|56012099006|261009223027099003|3023799007|38070700021|22082099003|18002099003|261022105027099003|261102123227099003|261021121427099003|261028144727099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info: +gsjZHxZo3QYa3d7TwsEWEkLC1l742+F+yXw5zlzg11+IoSnRrhK8NZG7/SyXfQNBFaaYWYv0qhxeMKp3QArJemKQrn5/r8dRPWzowpRoL0G6+t4DDblmR+h3KZve/BlPBTIQ0IcsecRkOkC9dxVLnYnZaSkSu2sP8SNbcIBBOepmxCEOh4T/MYdoRuXwVweeQ4Ko+3zJ8ct7H+zjR2FPd8yDnfVmJ+HAgTkwlKbjcC08NBkLlp3bAGy9EB4suuELnRzlK61LkQOTCHxz94sg1k2gAHpG+KenCyxkY9bCcDEQVEBtwBKBoBlcPfcALIwrsLKznmfcqW32KoOaq+w1rHtIz9jld5+HSdVevBoLwZvMimAfhUemefVXijs8Lezi0pd1+qvyJwskllYOfzt4nEwxw7+GJ7PUUPBcAxm42xjkxqnFOR8TMj2M5gewpXugiV6IfiEpay782fpUy3/SnQ3I60R6kk9TLkJnfHnU7b0eXZhUR0wlbjVTwB6WyRRNU0C/NY7+Q9pAwSnpmlUOnOP+w1EDD7mR+A0K4Onx81YV98s60zA9obI1ILUmZ2QE5hhD2agewvgk26Ygck7OvKttiD50InKVBsbDlVbLVbV8Xz9BX9pjcBFPy7gTy2jiA9JWzdfrT96mE3trlH/zvvkAtmZNN/qWTF6ZVShjlHJ/F4IGy5NPIZ/3L6kHccw9hd9FQbRBGGitp3mMLGzIhpJUrRmMErw8bt9KMDs4ZQ=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB7704.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(4143699003)(56012099006)(261009223027099003)(3023799007)(38070700021)(22082099003)(18002099003)(261022105027099003)(261102123227099003)(261021121427099003)(261028144727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?bk79u/dxnTENYBVhrTSL0CuOA8cLumEQff0PPJ/K3oQo8ebQIUDMAHuC+FS2?=
 =?us-ascii?Q?0Jo7s/lQcbh0PkQNt/gfWdR6JEuU0MrJNWg0wy4N/9j0rl1hKrtmDIHwuvrv?=
 =?us-ascii?Q?KkZSNzcfw9zi5Ks5vTghxsoPxUJWwX9Sb9nrR9egrk+AaN/EOzOVxXui9dW5?=
 =?us-ascii?Q?GWDfidzAvzUCAHrRV5IiDBXfbjq7+1oOEnB4FYoswcTP5YTdiy/HUAMpopGR?=
 =?us-ascii?Q?0063pSNss0ITmt1Rv+kKJOwq66pmNc8BcLrbTuq2sENBeofXTFq6OX5ch3nH?=
 =?us-ascii?Q?fls4yoQYjRYWGcPLhjHXIUtscpK9gmiLhf/GL51ELSWzp58WXRjNO17HFLG+?=
 =?us-ascii?Q?8v8MNJRt3vsCOBbvdd12Qtm1GQr4hWWHarktvPBFQ7c6dQ6gP7O7CWp/ZMS7?=
 =?us-ascii?Q?10ofc6N8zisvWBDg8aELCIycNIdb30/WBdEKXvrbuVyPnxYZ83E47Ft2NTPI?=
 =?us-ascii?Q?I8PQOxDHeCqZ95X5DHXPNgoKEk8oQW2JkpubpK/YK1oa7J7Wjc1CPyXSQygw?=
 =?us-ascii?Q?5r66VCWqkmzenTZdqcxHWKQuS0a/kllZE3FSD0h79HA4GIE6yxRasVfgKIMI?=
 =?us-ascii?Q?Rhefk8a9mc/FC2Itv7p6BPrJABOsr2u679fIFPEckbpJOXY2JYNswd2psW+X?=
 =?us-ascii?Q?7HJGEhA0V6lWvR7yq0I8QRQzNuOnEauYLygwMP5CjrqY5Zgx0aVJAmZVv7RX?=
 =?us-ascii?Q?pyV3WvpOqCCyYmGtZXUrnnmxeufGdqkZLekn8+5qTCGR5q22Fy2oKtJcyvDA?=
 =?us-ascii?Q?S96mNHz6qMu+9rthaxjrD4taH0iR+Vt1GvY/YRh5BGC09w8X9ot2Pqs7bIUK?=
 =?us-ascii?Q?wBcm7yrj3fpVcZi3o+TK8mu8Ei8qx4/78qfRc5xkj9i81ToiG3FIEcMir3dr?=
 =?us-ascii?Q?Gczc1TZ6Mek/OpMgGII4/gAKJdtJ6qqoTIAqsGflxfrYgeX7EHtwexw9S0Ix?=
 =?us-ascii?Q?sIBqk4m9G70qD6teI/hnKDQhwZl5X7GjnYiTI9fQtRYvO+w9okGfJStBAu9m?=
 =?us-ascii?Q?BMoHbd7FTFiFi5I9fHBhVPUSh8GT5iVz6qt5fUEnxQUw64Uowr+D2Vj2xzNK?=
 =?us-ascii?Q?rS5JZ7FFvsZWuQDjA9hpRBhJETV4r7O53U7bIpMj9T8Cajop6U3IL4X7yGRR?=
 =?us-ascii?Q?teLfalVgk23IkFwT7yBqNJWamFg0JTaU8uc86iOramgRRTo6WdGg6rHAAZO5?=
 =?us-ascii?Q?MnAP/rzy9O5bu4x3hNIBh0dfO8etzdgDCtfZafPG8YBzz54dhzupsiEAb19L?=
 =?us-ascii?Q?xkD+mUH6uWXcsSQemHkzExwyZiZmqd0sjlzzYTuix++H0rO0o8HcCJk1jPCc?=
 =?us-ascii?Q?GDdGQZAWO1jJDdODq4OBMT7FFGbM3dkr8hg0oWAwao0+HTCQkjv8OqhtUB3d?=
 =?us-ascii?Q?BS3fYzeKon77WhJjMf0UUJKtJoMs/TFXibYM06dUlBa2gyPdcBFQESOhsspr?=
 =?us-ascii?Q?HhloJ5+PV0wl/cfbEZHMaCIkSG0qinXR0mqtvbU+Tff1UpMegPjGdgwEr2Ff?=
 =?us-ascii?Q?3EyH6kG5p6T2SBI8c9D3xFHZSVd+6JKl/9lHfjVhDYGekDf6RrIJz91fMRVE?=
 =?us-ascii?Q?9NXB/MJMU63pp4BeAM/vTyHkSCokK2oGxC3ECyzO90gisVDVwalt4C2kKRSr?=
 =?us-ascii?Q?UXVWfl37QJWZy02fnFrcSbo44eiVCKQtajP4jn+HQTyQ/7e7Vp+hQji03JhM?=
 =?us-ascii?Q?ossKItnRqq2jwU16IU+kFZ97PKToETYuiSX1wtWJ2GUJVTQ3?=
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
X-Exchange-RoutingPolicyChecked: QlXPoBAXwTs4BlGOdbgyIlk1djASJVxB8iUr1Eam/9Ghv8xXMJ+uPsL+YVdTH9LfW8XtXitaNPIynEU+Krl2ku8TaNcL70r8ATRzPtu7ksrC4PWzSatwKa43V+gOzS+zxE31f028nTOIzyPzl95niOs1sxKT+FXv5DzQ+gipZsK9pQtRFQsIlNnu3zY3DmcoxXGQKyMLeVCiSGZzGyonEUmojfhdsrmyulP8pg4ywvQjST5j7b8kA9La5LfkB+pG6froqTRx6BUH8iEcWwGzjzGIyGxKJlyX723m0bQH6JqiPEbFDHxjm73MSkKmZwT9V/xIcUCfpZWL3cVDhGUtSw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB7704.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bbd8dc71-b979-43e4-b50f-08df5b1f2ee6
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 02:49:19.8271
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 1slwHnDWEKCCrwpmNjygs2aEBBjFtfvsq7Vii5QGx1+3NLtTHlYUNRudLem3ePafyAx/+uxCOxx6rjXkuVn+Sg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PR11MB270268
X-OriginatorOrg: intel.com



> -----Original Message-----
> From: Emfox Zhou <emfox@debian.org>
> Sent: Tuesday, November 17, 2026 6:54 PM
> To: Xu, Even <even.xu@intel.com>; Sun, Xinpeng <xinpeng.sun@intel.com>; J=
iri
> Kosina <jikos@kernel.org>; Benjamin Tissoires <bentiss@kernel.org>
> Cc: linux-input@vger.kernel.org; linux-kernel@vger.kernel.org
> Subject: [PATCH v7 2/2] HID: intel-thc-hid: quickspi, quicki2c: skip an e=
mpty read
>=20
> A drain ends when the ring holds no frame, and thc_rxdma_read() reports t=
hat as
> a successful read of zero bytes. Both handlers go by the buffer instead o=
f the
> length: quickspi hands the zero on and its own length check then rejects =
the
> frame still left in the buffer, while quicki2c reads
> pkt->len from the previous frame and sends that report again.
>=20
> Tell the two cases apart by the length. A frame with an empty payload is =
still a
> frame, and quicki2c needs that one for its reset ack.

Just refine your commit message:

HID: intel-thc-hid: quickspi, quicki2c: Skip empty DMA reads

thc_rxdma_read() can return success without reading a frame, reporting
a length of zero. Both interrupt handlers currently process the buffer
even in this case.

QuickSPI rejects the stale buffer as an invalid frame length, while
QuickI2C interprets the previous frame again and may resend its
report.

Skip buffer processing when the DMA read length is zero. This still
allows QuickI2C to handle a reset acknowledgement: its protocol length
field is zero, but the DMA read contains a frame.

Please have a look.
Others are fine.

Thanks!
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
> index 29319b622..8e3f7f3f6 100644
> --- a/drivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c
> +++ b/drivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c
> @@ -298,6 +298,9 @@ static int handle_input_report(struct quicki2c_device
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
> index bf49d8ce5..812f743f6 100644
> --- a/drivers/hid/intel-thc-hid/intel-quickspi/pci-quickspi.c
> +++ b/drivers/hid/intel-thc-hid/intel-quickspi/pci-quickspi.c
> @@ -331,6 +331,9 @@ static irqreturn_t quickspi_irq_thread_handler(int ir=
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
