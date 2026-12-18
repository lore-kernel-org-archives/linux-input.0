Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797553961;
	b=t8Rv1uJiyQOvYOOkc02oaJFwtPMHc3zTjNcetucM4cVA2G0EP304XoyxogfGOcmIpwhI
	 3ISw/4xlBFd2GSEboRcklKUxIGgfq2VJ5/3u4pRygtGSiSNX4A+11eqw2SLoKMxkj+KwE
	 anvCkC+CrASKeSrJsp9Rc4ZoIibwEmJo4GxTphBHRcjl3AdMIp7prG4Y9InlzvbBsoAAO
	 viQpihhh5ZVQp+uBE7BxyECCFxWk/inGJIsZ+kSL7A34FJCl25zkPBsTjLRltCf2fy839
	 /h5ieFljCPB4OOEnJhaKJSe3fTHlI7v3NYuy1wMjQACEKpwfZzVwW8oPkx0G/bkhMBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553961;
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
	bh=u1wq8JtmZemHtJBy5tQCg158vhi5PhBp/sVstRasYj4=;
	b=dpsrFqQkLrdl6FB1B7sXFxQ2echvuRORjtwBjRVy5aDtkcl4vdgXpdyy3R/yK0+M8W8x
	 ALnbYB/zuaQYYkpUXqlD6lpmm5/UDOmAHluzVzHLTR41OlAZqu+nq0aBBBsaH21DoQuJI
	 25VU82U2HHeo22TVlpCj0n36QROQDtQkLrYUWLTEvV4cmpCy85byE9FRZ08fAr/AZ1baN
	 d0I+VO3dv5KDTaH5AAGAZeBM9tQQ0Eix4lYX4s5MhYFilCD1hc+c40a/+/JjsvDubpO2V
	 kiML4kDDr/WV3XuSn6XiCiaOVNSMq6TFiaVLSsMavK6CkMK8GTmjlQI0N44kBF+yDzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jxJFc88G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5539606A31D;
	Fri, 18 Dec 2026 00:32:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5539606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jxJFc88G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797553961; x=1829089961;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=u1wq8JtmZemHtJBy5tQCg158vhi5PhBp/sVstRasYj4=;
  b=jxJFc88Gp3UwgiqCXfc1qntyan7GwUUwzXTHqYpx1p2bblLzGK5PobFC
   Z5g0clVbJwhdZzQnSJeZYSTxFTlM/vDDaPj15hnM7t01ihiqB37NLxeFj
   8DGp+w8SnD055EZeKeelRCiRiWnuOo+X5Hnojm7Qr/HQ26Qj5LkNeB6jp
   1s1M26rjiI7hDjaEuH3m2RNIZeJw709ecS8FPcYci9ASFKX+wGRlTGJHd
   qarVI9AUljwmNjJ5cGmBVttpn814bHDtGkFFlUPZB5gXLhdd41D5DbAgy
   6baiQAGjx47wogYczZsyyeH4swM+LN+ZF8DY6iFrrUjLrO/qFwp+YPOIS
   Q==;
X-CSE-ConnectionGUID: nV1N3WoXS62Npwc4Ky/YoA==
X-CSE-MsgGUID: tSfvHz+uQEqqbbBtsyTyXQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6619782"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6619782"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 16:32:40 -0800
X-CSE-ConnectionGUID: 4J2abFABQ1WIeIji05K/nQ==
X-CSE-MsgGUID: +L4qu90FSm+W+C9SntfCuw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18358319"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 16:32:40 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 16:32:39 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 16:32:39 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.19) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 16:32:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rK2UrNoTkktbNYxxVDhKmK3S9S+XqedfkF7NGp2PeQrEhLdIiNnGNoVmy1PmigtmGMscY2uP9K5+mA9AmohANnSkwH7m2drCeaellfxdt9IMKNG7kA1vgymwhgdzxWb4KTTZrDCoOPL9kx0L21towPPbBghTn5dFdofXPvaUqKj1USi9c6p8D0muSNE2jklgat5WlOtBC7jL8QfvkTtJxjIW6ABtO9gaDRQAPC4CXK6IONL6sjcBoXnh3VtRIQnNjOfuB+OOftrVPO4ccDDdM1CTaw/gARhZn+JIvxa0ylZoBW8MZihwn3CpJh1x/wBWo5ltCXVhcl/TTnlCjYXqUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u1wq8JtmZemHtJBy5tQCg158vhi5PhBp/sVstRasYj4=;
 b=AWrQc0FFo8lgwyRwfYa2EgXaz78iz11ZL1Cpa76u2cqJQgR8OzHa1q3ZJjhtIryOqpcbuQ7gKUjTsA14cSJV/a3n855d2lsUCqKVLYNhsXLHBK5WyjiEXuhjBHjsvtjW3wKTjITz1QD4Y8ud5uUgbc+DmpIZWsOAg/uXDGdUSaox+0YCzlt+dzfHj0uf3hK0VlcwPCbJsTR8HYh4dhznnhi/7F8erLxJ0VThqHSA7eFEkeOKncEvdwaLxlc8V6JD/re1HNN7m54HywqSC4hQ/ZFP4iI89YD3Oe2cHqmxbtSfFN2Su3ZFP5MjnH70dwHYM5vOzEHqBgvOHmWRcqCoDg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com (2603:10b6:a03:4e7::5)
 by SA0PR11MB4655.namprd11.prod.outlook.com (2603:10b6:806:9d::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 00:32:31 +0000
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5]) by SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5%6]) with mapi id 15.21.0688.013; Fri, 18 Dec 2026
 00:32:31 +0000
From: "Xu, Even" <even.xu@intel.com>
To: Jiri Kosina <jikos@kernel.org>
CC: "bentiss@kernel.org" <bentiss@kernel.org>,
	"srinivas.pandruvada@linux.intel.com" <srinivas.pandruvada@linux.intel.com>,
	"linux-input@vger.kernel.org" <linux-input@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH 0/2] Fix THC Wake-on-Touch Dependency Issue
Thread-Topic: [PATCH 0/2] Fix THC Wake-on-Touch Dependency Issue
Thread-Index: AQHdjc81AVjuMfEYhU6aerIToUIUcrdhTs6AgACjooA=
Date: Fri, 18 Dec 2026 00:32:31 +0000
Message-ID: <SJ0PR11MB77041D256F05CA69B6A26FB3F45C2@SJ0PR11MB7704.namprd11.prod.outlook.com>
References: <20261217023610.1419268-1-even.xu@intel.com>
 <s784nsn2-06pq-8803-104n-s3868073o26o@xreary.bet>
In-Reply-To: <s784nsn2-06pq-8803-104n-s3868073o26o@xreary.bet>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB7704:EE_|SA0PR11MB4655:EE_
x-ms-office365-filtering-correlation-id: f2207251-268e-4e2f-31ad-08df5c9e6722
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|22082099003|18002099003|38070700021|261026140227099003|10067099003|261028144727099003|261021123027099003|261009223027099003|261102123227099003|261022105027099003|261021121427099003|56012099006|4143699003|11063799006;
x-microsoft-antispam-message-info: 9eYh+3DZQyL4jTmaYSp2lsVB+QAuUlr/odlUZ64OKyUt/xmI3gcwurc+cSa6bNVlC2ecKLPSnw/Lb1vIR2iTNfOT39M96t6mEA4noHcUjQGQBHG+pBCnsYpSPOZ6Kc+H6FNUs05HEw6nSw8Hb4BOzJghM7ygKxfgFjlumqmN97/aM4+382/d2hfuj48qANRoetpjLC2iCiIvooghaGkg9nXkFdF1y5o7bvNEA/9jOBFpLYRNbV1bTCNypn3+JMQFzojpIvdC1BbI+N9ibe2HeZXvYyL1IzmJ77vvzOtYKvblcn98rU/kjMQQ1PNA5WYGrmRNYmJSQ+rPGoosY/b1MzSiEYaLWCZ5Cq3v2k9LiI7GiAoynpiDB3O4rOSr+NIjEZCU12i6V78slYVeiRupq6yl7KnFOMogTAqiQF7TGeaoG2gyZ8xzy8GMfKuSkUcfEPi14KAcaWz7wGaHFs0EUzeqhCsspcJW6hpNzZgfV4zS3fTs4YOuws+CJSBN6vktu1vuTuHG2Ay1JbTC/ELQ6riVYtgk8dr8vlCuPj32DVGAmZYwYTCkFXMrIahQdjoVCLBClXvMygNmSkCmIg/RImqVouUJA8/UZkwYS+ZE0T3kmYaWPY4onyVu1bruMR5T15xG5OSWxspLvuFTvPSs9vzytETQtutIe8jLzan/amLYB/bAT46B//GKw0Zk7AmlkEfE0RTv8Mzso81QgynUErbqF0qmt4jXVBQievR8KOY=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB7704.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(22082099003)(18002099003)(38070700021)(261026140227099003)(10067099003)(261028144727099003)(261021123027099003)(261009223027099003)(261102123227099003)(261022105027099003)(261021121427099003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?bEldERPVMGO+Zjb6tvv9FZRG204M678bcj7Nv1zJx0Snh/L+dIkzvVr7N8q+?=
 =?us-ascii?Q?+cdycUZxMCWZpkvXT8Bu2hjqmlaLdt/qBsBNtYjTWc+egh0cA8pLWhfTECH9?=
 =?us-ascii?Q?0vAe2+1B1PGnzqZiUwqaek7XzhTYQH28U7jbvXFukc7qlJrKL1tqCkkf4RyU?=
 =?us-ascii?Q?OKzVVrTnRtQl5p41I6TB6cU9c2MZ7j3iJLnKXLJy4ctyzGkrzLfgSZT/5tO4?=
 =?us-ascii?Q?OY9p3zGcfXMKpoC5TPil4MR0qVu1A0/k8Gk+OBTtJVV1KWIpZnIqh5SQ/n3o?=
 =?us-ascii?Q?uXxE2e+NAhB82bxxqdj6c7Rl7EgLeJytWntjELwzhjeUMHvDeg3cSdckoiG2?=
 =?us-ascii?Q?7gvpQjBc6gV5jiAQRM196GBy5sKJHaLZmlidDetpwfPDq5A0ATZj4TTfC3T/?=
 =?us-ascii?Q?/meHm+2zpQFWnKH03Bs7ZsuebijEYJH7SbovmmwB2DFN4RYt0BDtvw7KD+TU?=
 =?us-ascii?Q?VLeuPPtc5FPg5mQ1tqHrukP1wHi5VI5tITdVxORtPU3MKT49riPGnYCnXp7Z?=
 =?us-ascii?Q?4nwWax7gVbey39BrdREO+bkLTYWC8LHd/Sb9R6/8XAgNArbHXm+65BBwZp5r?=
 =?us-ascii?Q?EWnmVyxK3GTgU4w9+P0ULW05LTTZtC1ffyKrWn26n9jUA8GpUz7qOmTLvedo?=
 =?us-ascii?Q?6M1KuESsh7EipPqks1/iKEvyzaUnkoVvvqDREQLAyqQyxpKXw0I8hxjEW9XM?=
 =?us-ascii?Q?J46/RL6WFsfUOr4Et9IEwJyMKLJyTG4tEY2AGDFPvAVH14ZHP61bb/nbrpw+?=
 =?us-ascii?Q?CvXyvTf2J//wlSjz8Rv2d+wP9uOyuvPlXdjFnyIvJS01wGI3gEg2r34tSw6j?=
 =?us-ascii?Q?q1I4ZjJ3tAuEHGCZvTOjTB9oML72c7RjBo4L0Jsj4HXJPNyfDIU+QvZbzJ87?=
 =?us-ascii?Q?ZdlGPCis+2GiNDoY8mdilh2grNt0LVbFchkto8CY6baYM0EsuJPlTjWXSTAh?=
 =?us-ascii?Q?dlwUIUpwODj36t6LhQclGKi70Yc6bqw4jYMhOZvcNGSu7KYlhUURSl/Chtg4?=
 =?us-ascii?Q?EoYrQ6YsshA+FXDXe70IFR8oJyiL8lxu1+9MPTCArLycO+qBc5BTSeMADaew?=
 =?us-ascii?Q?72aZUhUPWxAV77SEmcZOwhHtGYb3Ik+KE9Dn0Nyw+ao0emJqpNR1IjxbFd7z?=
 =?us-ascii?Q?DEf8KwNMbnLwULM0Q89QX4TJVRc5IBhb1mU2DVC+1vcZiibLu9qC4+RbYIld?=
 =?us-ascii?Q?GL7Xn+lY3ZuGRyXwFabsylgVUbSgYd5V5UbF/L1/UDmqwe5j79xVPgqvl+JQ?=
 =?us-ascii?Q?V4TVec7ytg0wKIy21+tAezqB9Ru3qkTW4DiHsY7fxp28rJb+MvRci9SlhgLY?=
 =?us-ascii?Q?M2VfpVEBLp/1VCd9/tpPAxEGEE9zbQK0OnuiiozUpeCWyZJIwa9lr3MU6n51?=
 =?us-ascii?Q?S2Dn3GDjPuKeStGebr9dsFkByyMrudljkEJJ3k9YUFTonoPDKsabg/wM5JI5?=
 =?us-ascii?Q?f8Xap33BaRGqzrTPRA/M46tiUaIfKBGjPF0reoPW13JQAmm7ydnrP86TPCU5?=
 =?us-ascii?Q?eiIIl0KHsRZsvG/AMNeVkZAY5UCPi8ORi/YuLr4ZFm//iNAetv3aToPnLVgs?=
 =?us-ascii?Q?uU6Gi5wbUVXgO/AkEzGjvjRCc8423cW5dYkOTu4PlG2Cn5S+em0PIu+PHNHH?=
 =?us-ascii?Q?J34IUjQU1gHHErDKv3nfnXmIKErr2coP8kgoXiJX67THe4IqfYcuzpxeIbAB?=
 =?us-ascii?Q?ZjvRqQw00Nus6qYG39MM6Ku6t/Mzw564hFFqdxuFYf3T3u/N?=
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
X-Exchange-RoutingPolicyChecked: IQvG/xr/hXU5jkjf+02ORPVpyU6lBdLIFgsUW1LBwRLWKYYSecFHV+erQRR5JUTohmfOlwGaj4yW3J9PRijdRumkCo9kgTMyIRQ6o5eB/ImpHu/XT29Fj2k8m+Dsj8Wsvf7Mhz8mOXJMvkAUsOXyImp5Jl/8rfVm/Gxp0wgYFoFNx0yPpDadeEnSzc7V4do/sSXLRcJBfewjSD+gpAnDv7/SOhPlLWMYOE/fc5qli6Fsl+yQAYcivCIDltB0YBjHqnOjbKaA2bIVbou1yNgcgvHKpn9VMzc/uaOcUdw3GpZN/Q7bTJegJkNnY/1snf3AHzpeWUEQIXyL/0PuyHwb0A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB7704.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f2207251-268e-4e2f-31ad-08df5c9e6722
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 00:32:31.4520
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: qa9ihKJPbAN5eJhKKeCB2jRImzhlk/3o+Hn7iPkUiS7ZuiKD88RdJC6fJ6hrmXJot4FYsqd2ZrBNzxmJ1Rfsqw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR11MB4655
X-OriginatorOrg: intel.com

Thank you very much, Jiri!

Wishing you a Merry Christmas and a Happy New Year in advance!

Best Regards,
Even Xu

> -----Original Message-----
> From: Jiri Kosina <jikos@kernel.org>
> Sent: Thursday, December 17, 2026 10:45 PM
> To: Xu, Even <even.xu@intel.com>
> Cc: bentiss@kernel.org; srinivas.pandruvada@linux.intel.com; linux-
> input@vger.kernel.org; linux-kernel@vger.kernel.org
> Subject: Re: [PATCH 0/2] Fix THC Wake-on-Touch Dependency Issue
>=20
> On Thu, 17 Dec 2026, Even Xu wrote:
>=20
> > The THC Wake-on-Touch feature depends on the wake GPIO providing
> > interrupt functionality. In rare cases, the THC driver may be probed
> > before the pinctrl driver is loaded. The wake GPIO lookup then fails,
> > leaving Wake-on-Touch unavailable even after the pinctrl driver
> > becomes available.
> >
> > This patch set checks the wake GPIO lookup result to distinguish an
> > unavailable GPIO provider from a system with no wake GPIO resource.
> > If the provider is not ready, the driver returns -EPROBE_DEFER so the
> > kernel can retry probing later to let Wake-on-Touch function working
> > properly. In other cases, the driver logs a warning that Wake-on-Touch
> > is unavailable because the GPIO resource could not be found.
> >
> > Even Xu (2):
> >   HID: Intel-thc-hid: Intel-thc: Change thc_wot_config() to return
> >     -EPROBE_DEFER
> >   HID: Intel-thc-hid: Defer probe until the wake GPIO is ready
> >
> >  .../intel-quicki2c/pci-quicki2c.c             | 10 ++++---
> >  .../intel-quickspi/pci-quickspi.c             | 10 ++++---
> >  .../intel-thc-hid/intel-thc/intel-thc-wot.c   | 29 +++++++++++++------
> >  .../intel-thc-hid/intel-thc/intel-thc-wot.h   |  2 +-
> >  4 files changed, 33 insertions(+), 18 deletions(-)
>=20
> Applied, thanks.
>=20
> --
> Jiri Kosina
> SUSE Labs

