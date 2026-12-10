Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796884447;
	b=QG15Aa49hTJlYNZVxjRH9ZNbylnwpYcp0UWGtG23dpjCdyrIoO0dpvHT5seimevxWoB3
	 7Ncb/ZmpQZRFlthhgQoBNTbU1HtJ6XddqQ9yckSlC32tMHmkdxvu82pIWfS1Lqjb7fPzO
	 TBieu1vRFOqgdYF2Mvq7ckun5C885RSSKWLkTvXw4MOQi+Y1c8gCAulBidYBSZL3l8Kbe
	 S05Am/jKgFCKFRhdWZXRhFEkTIKu/WdX72QvmmcCN2lJQouOWHh9qjVo67Kk6dCB3Q5j/
	 fl1Gg4KphhDXb09uAo3q6KQFizhPb9TWiFDGcSCorVLxZBNYwgdEhubSdWfLCeOEaNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884447;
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
	bh=eOhXN4JP7ViWi2APDADkb4ljuzZUpjBY6d2XQx5qA6Q=;
	b=SedtiJd/Nzl3MB8d8fbCUwgePTUD0yjGLxo/xu+eJkkDauycqiThRQVenDggms7lZNc7
	 y47mMgvVPKeoLtQFOynyuWco+itle7kM3Yzo1hn54uwUqa4vSsObB6AM8SW3eFFmjYsQ1
	 lCJo/2Rfit//zeI+9vyh0tCh/G4wExngeCjuULIzzS0KmJEdzBogwv14t5lLBU2Pv8ny2
	 fGGpUUcemQ3dUTRGJ/P6rbrP+Y52Dlh/zubl+4jzIsP8KxJ5FuIKtmAY8DEzdVoqez1Tx
	 LxyCd3JMSuhdK7FYyKXZo8DL/afQcDvv+OqTrZ5meQnO23u/Qanja5f2CTsN+JFS5Zw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D4Trj6Tw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A602606A32D;
	Thu, 10 Dec 2026 06:34:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A602606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D4Trj6Tw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796884448; x=1828420448;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=eOhXN4JP7ViWi2APDADkb4ljuzZUpjBY6d2XQx5qA6Q=;
  b=D4Trj6TwDK2E9VJShVDZMW9XzXcVQuxW7O84ONnw5+R03e6+IJGGR3cI
   2uMQ+IWz/EhIt8ZQILX8oj5xhHfNle4IJ8nYonA5CoQxn9SrqewYzpOqN
   oht1Pgh98hSWPiUJHE8sOChixZNAUAZjJfx5GGYNBtJnFh4SKUr4bXsZn
   V7sFvfnenRmT1EZymI+yt8HtOoypUGsTQqCZlRndCVLwnAhdikDnoEOlb
   KV667HQWLQsTJhGWEuuxTqYJhQtrwLHpddM9Stsf4RIPzY5pwco8ZUEpr
   e02KItAslA5rdAtgFU8X485k4dPkwxCTo9bfShtICcIE/OrSd1wCvSO2T
   g==;
X-CSE-ConnectionGUID: VGIoFv/yQHKPNv+k1j0TbQ==
X-CSE-MsgGUID: R9HLXbeLRrKO54IVjScSlQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5742667"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5742667"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 22:34:02 -0800
X-CSE-ConnectionGUID: WfdNx1bJT5KwegpvsfH73g==
X-CSE-MsgGUID: +K/rURR/Sd+kr4bZDGeanw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15461406"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 22:34:02 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 22:34:00 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 22:34:00 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.27) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 22:34:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vzn00TpjqkcKzuiXST8ivZJGGHyCqwdMh3b4tSLtGVkx5jp1j0c0GYeTlt4+minekJKXlLUHhqzqoJiNojSIhRBRpv627FUGQATEuSaqXUToElyEbzIhmdkbNW9ZfrwMOCJ8sOSAkz3FzH/gPYgQdqZaCfcQhxjkhGkLzHaD9ts6O24E6/KlxVAyje+iFa40ycHk46QCKNs/3T0l+lY8owhZjqoCaRQ5UFr8a9j2pFs3lEuseR5TbAKr3+w0F+DeyVW+YSvQqxYAGWvcuFtLfBsXcjrvYxMRMBeYEbSIWkbyYqO4xsX98BL0OZIjDnM/oqY9CtyFpnfvKxOJyWc6Mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eOhXN4JP7ViWi2APDADkb4ljuzZUpjBY6d2XQx5qA6Q=;
 b=AYd9/94L1sDeTnriN6HoteqV6GMMfqCNbOZAUJ5rlq7Nkw8kbVSif9n5xGd69Mj1w8GbkmJj0nW5BUXjAbikiXV5XS1gRCRvBLAne+AKHGCAWqQAHU7hA5uneUzedD7Fnb5IUx+z4zc1l8njS+AwyewXzdUiYQf+BHyLlPakH7aWXmVw65GyxLRotHORFSC0Ar/qKr6ozN50Z5Euf7Wnv2ngUVjv8ZFSYpRr+ewyER40fiQVmYGcApKbIHg1ZhiabUrrBZpVhz321u+IgoUWZ/iENtqlITYzkhhvw0+On/KxN7ZU9FUkwQwf7vCQxzLm4fxXsapEEuA4wRYePA524g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com (2603:10b6:a03:4e7::5)
 by DS6PR11MB989080.namprd11.prod.outlook.com (2603:10b6:8:46b::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 06:33:58 +0000
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5]) by SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5%6]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 06:33:58 +0000
From: "Xu, Even" <even.xu@intel.com>
To: Emfox Zhou <emfox@debian.org>, "Sun, Xinpeng" <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
CC: "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v11 6/6] HID: intel-thc-hid: intel-ipts: document the IPTS
 mode
Thread-Topic: [PATCH v11 6/6] HID: intel-thc-hid: intel-ipts: document the
 IPTS mode
Thread-Index: AQHdgsrMxBhNfTRCd0O5/WAp30sHXLdV2jiA
Date: Thu, 10 Dec 2026 06:33:58 +0000
Message-ID: <SJ0PR11MB7704122E9129D4DCD0536FEBF4542@SJ0PR11MB7704.namprd11.prod.outlook.com>
References: <cover.1796215044.git.emfox@debian.org>
 <20261203020433.2631656-6-emfox@debian.org>
In-Reply-To: <20261203020433.2631656-6-emfox@debian.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB7704:EE_|DS6PR11MB989080:EE_
x-ms-office365-filtering-correlation-id: 2a130440-823c-4ed0-8ee7-08df5687921d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|261022105027099003|261026140227099003|38070700021|10067099003|261021123027099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261026121527099003|261022113327099003|261021121427099003|261022075727099003|261022115727099003|18002099003|22082099003|11063799006|5023799004|4143699003|6133799003|3023799007;
x-microsoft-antispam-message-info: p1dhuo0YUQ1PF2IEA/DR5CxCnAK7XnLADCoAXXCq5AcAfMWMw9HklB62EsXpGdGbdu5lxtb9Jqvoyfhe2smZ3uryTavAqy88F6eAjnWD+W3ktVV7M6NiD1jWnIBc6hOcbxoMDiVnh605EYBijGQxP02LwYXNqfxec4O89huZdh1YoqeSBUDKiGh2kPIJnRd2xDeejRKHkK/Wx82i6619Omu8n/9+pjqriQDcPpYnsQ8EFOpnFmbUTYgP1KWi6AhQg53PNgdn9PN26y1lG7bq01dnf7irqInys09G0+2BIuMIVzJ+gPw0CUBP+bd9D8PzuYaHrnvfOVQQd4/aSKlAIkk5znS6XbPdYGKRyyTc6PC0FIvLGCs54lXw7700wzT/mhmnveIIm1Cve0SCbbC7yJIENYyJfLtc+yCgKkdSq9Utrgl33mnqCTT1EZeOFgkppIzDPz9arnYj7MbdUKepPwlA7bnHnC8PoTeyZLmVfzCzs/ERH/i/F49AQfrfLkDQPKE2CXC+p3Kf+8fbWxoRUa4Ya+CRPv3iBjBhF7PFXn626J/KGWBtuMd6HjNpvRivSRRKqgqptVusOIRXlPb07s4cu9vSG5Utn949HZHM66I0FzmWY6CkHL2NU9HgCp0dQvcV1faI5ud71rRmCt7mUKnTGx7dEgv35dPeT1ymrNgPb5T2FagtJPKFL6fqrjQQQhUhdjtCdG+PecgCLsMV+ADXbRedSPzCkKycbxGMTM4=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB7704.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(261022105027099003)(261026140227099003)(38070700021)(10067099003)(261021123027099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261026121527099003)(261022113327099003)(261021121427099003)(261022075727099003)(261022115727099003)(18002099003)(22082099003)(11063799006)(5023799004)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?fS6dLUk+SBopxlr3OTgbIjR2pcJSMJ6wg+c94OGh8rf2aIrBBAQQCTNpEOB8?=
 =?us-ascii?Q?PBnpGj98vZKZ6+gHRe0tthxiXHGNNQi/iBlmvPdCQDKJyJ003hl88QXyU97w?=
 =?us-ascii?Q?soH9qlSogYdvwSQMdRp2xQbDoPtJL4OBCLlteCLOaOizWqHc6KBOkc0SKKUE?=
 =?us-ascii?Q?EA8CXgx2PuwmyWyNMCCbPo3Mc9yGMQ0U9MteqylfBPrN1hz3KUojpiTr+p7B?=
 =?us-ascii?Q?FBpG2gHpJdZLyMCQ6YCtBWplmSjkNelH4jTH85NCcgyw2elCTSS+N6yfca9o?=
 =?us-ascii?Q?AqPbvsswiDMj0bSCVpscgqD/GPSDULPD4m6u7sWJ19xlIJiPt18LGWaKOBIk?=
 =?us-ascii?Q?SH+eJsLI6Z8Ox3MAg6M1Am/QhZKSEbL1YbqstuTWWLlNFFhvV4UawM8ffpTf?=
 =?us-ascii?Q?wAi2sGOjdBgk/YQ4L49E0q9myqN5DHkh6GOXsY8Zj5SL08X9UQvQ1j8BzdXh?=
 =?us-ascii?Q?GwLrMup8S/4N5wtoaU+bnjsKKon/TYIqeYhTN7LUaKnYlXuasmIZk8jMYihc?=
 =?us-ascii?Q?P7hszeCCVfkxsMv3qXNGlmZepdcaNVFkMXIAQZcTUdepNVHbN3/jfxptNgBz?=
 =?us-ascii?Q?NmmHEhQYGIa2R3CDPJM42zKDetg8wi96FkL4noz7m4OKiByAjQ6l+NpUrWMn?=
 =?us-ascii?Q?jZ1JqgHtXh5FN6iikfwlq481hqKMbmi5Zq6x27a5qhB72ZkPOry3UstS5mpY?=
 =?us-ascii?Q?EPqyIYz6/dAVtALIocyIsytQVi7NQKGbqpKnCXzEVfyTEdR6cojl7rPpldVM?=
 =?us-ascii?Q?KhF9h4d/bogQHv/AWZj3v3O1YnfeXT4H3gWdAMdHGrv0JUttQ7SwSSNX2XWi?=
 =?us-ascii?Q?gArc3gDKQ8preleCnjsZBz7rOoDr6YpZAdnR5K/uU7Q3bQf2oXsw2Iy8hYTx?=
 =?us-ascii?Q?YxLhu6bR5jIecFvHyOA3B8r5/LoDE5uNMBkDOjjs2bVFIezAyu342S2FXk+A?=
 =?us-ascii?Q?NSE8YXyGYx1Jxb/mAAMxjeelpmfoeCvolz0vb13MfHCuCSuYZ/na3GBYG12T?=
 =?us-ascii?Q?7xXCYb+gN1eG1uKFCu1Msn6CDpLXoPrQpYZq9pcWAiZysmiwVz5apwYKdv8Y?=
 =?us-ascii?Q?CIRoWKT2wUe3H3kCn0gKiisePIvU4LypjDvkBHdqzVITOhnEqanYCnl2P5R9?=
 =?us-ascii?Q?GrNxeLBnAlNMinQEIMOoWuUrNQ2xfNhJQInrovtoAIAankkzUiHg4uwb3x1V?=
 =?us-ascii?Q?cV27OSaNMteKI8P3zl7SpHuXt4Sm2SpPkRILAAXYTcQwGV/RYxEU1HCMSD9/?=
 =?us-ascii?Q?IkVGlnHZQ6uhXAqZqIs1hU137kVbNE1SAhNhI1P0erTP80Uj7YRPedpUtpdB?=
 =?us-ascii?Q?4Rw0IYIdrGL3v134w5XnvkwT9JwJ4fh8GeKplsnbErMbq6tEuo/TjsWz7dP0?=
 =?us-ascii?Q?Cuk5ZulMCgXYXmjoJjUPT7gswtTaKUUVYSpCblk/pYTIg7dzYvfPm3lxsc6y?=
 =?us-ascii?Q?ky8d3i81xsGubouUTUyUnwBB7Q6VV4osz/yrbaPminNmWB0C8kUUkNjb+j7g?=
 =?us-ascii?Q?noB/r7J1+3SwTxJLvEZUIEDBoLdToZx8ijRAbe6Ra5LWRn1JrBwjqx3jBOhA?=
 =?us-ascii?Q?itWFdBjIneROnS+lT8FRlcbbpwZPBueM4vIO4cNu4OIHPYUOpN0u0+EJjv+P?=
 =?us-ascii?Q?xo2AxYQjijUDQDOyhUzZ81AWD6jt7YtrG02RrCQso5/q3mGjgFauCHF4UL2B?=
 =?us-ascii?Q?CawpWcO8U7TmcS531yYlcWODD9C5SaJy1/vDpWFvNaPZR8MQ?=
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
X-Exchange-RoutingPolicyChecked: nwoYsQWjwjFxKPqiER9j0TnJ/3GV/iaMDS9XW6yfe0VakBiOB90JHMP40xmQnnnHhScKMfGmhuAnWjdhFKiskoxE+AWYWHKu2ZYE58nF+1Mg3tTvVyIvxt4qTr6uCs06FKKNJ5gTaFvqhNjY3ciWLChaGpdjY/uXGocmhZlM4m/pcrJuCNESXdP00GW6xIca/tbsEhpIx4Xs2LbTbWGI9hSvIi2APXLdUMz5YjfvX+xNn3AgycMRNsct7OontcsL2mIOGL5Ofw1TNi6Y4/Z8TaH1dpDQPcMqqSlkBIRD+c33EMJRgHKDZRfp+3s3f9nfMNmMelKHj4hamgXcknVgTQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB7704.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2a130440-823c-4ed0-8ee7-08df5687921d
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 06:33:58.1634
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: nJmQabpo4R6o7S5J6rUKPNXZl58RBQoL2uGCsRSe0XkQnmfNJX++QDooZuuUZY4s+u2ciLaddTRehlzRDg4dzA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB989080
X-OriginatorOrg: intel.com



> -----Original Message-----
> From: Emfox Zhou <emfox@debian.org>
> Sent: Thursday, December 3, 2026 10:04 AM
> To: Xu, Even <even.xu@intel.com>; Sun, Xinpeng <xinpeng.sun@intel.com>; J=
iri
> Kosina <jikos@kernel.org>; Benjamin Tissoires <bentiss@kernel.org>
> Cc: linux-input@vger.kernel.org; linux-kernel@vger.kernel.org

For document change, please also cc linux-doc@vger.kernel.org.

> Subject: [PATCH v11 6/6] HID: intel-thc-hid: intel-ipts: document the IPT=
S mode
>=20
> Document the IPTS mode: configuration block, frame layout, data window,
> enabling order and driver structure.
>=20
> Signed-off-by: Emfox Zhou <emfox@debian.org>
> ---
>  Documentation/hid/intel-thc-hid.rst | 136 +++++++++++++++++++++++++++-
>  1 file changed, 135 insertions(+), 1 deletion(-)
>=20
> diff --git a/Documentation/hid/intel-thc-hid.rst b/Documentation/hid/inte=
l-thc-
> hid.rst
> index 8b378c57b..5ae93a5dc 100644
> --- a/Documentation/hid/intel-thc-hid.rst
> +++ b/Documentation/hid/intel-thc-hid.rst
> @@ -590,7 +590,141 @@ To debug THC, event tracing mechanism is used. To
> enable debug logs::
>    echo 1 > /sys/kernel/debug/tracing/events/intel_thc/enable
>    cat /sys/kernel/debug/tracing/trace
>=20
> -7. Reference
> +7. IPTS Mode
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +THC also supports IPTS mode, the private Intel Precise Touch and Stylus
> +protocol. The port drives the touch controller over plain SPI and moves
> +the data through the same DMA engines, but the framing is private and
> +the parameters come from the controller itself instead of ACPI. The
> +``intel-ipts`` module handles ports in that mode, which is what Tiger
> +Lake, Lakefield, Alder Lake and Raptor Lake hardware use.
> +
> +This section describes how the driver uses those ports. It is not a
> +specification: everything below comes from observing the controller and
> +is limited to what this driver relies on.
> +
> +7.1 Configuration Block
> +-----------------------
> +
> +At SPI address 0 the controller exposes a 64 byte block. The driver
> +reads it over the PIO path after releasing the controller from reset,
> +and retries until the tag ``$TIC`` (``0x43495424``) appears, because
> +the block is only partially filled while the controller is still startin=
g.
> +
> +Two steps come before that read: the DMA engines are unconfigured
> +first, so engines the firmware left armed do not keep writing through
> +the PRD base it had mapped, and the interrupt trigger is switched to
> +edge, without which the first read is unreliable.
> +
> +Fields the driver uses:
> +
> +=3D=3D=3D=3D=3D=3D
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +Offset  Meaning
> +=3D=3D=3D=3D=3D=3D
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +0x08    buffer sizes, ``(size / 64) - 1``; Rx bits 13:0, Tx 23:14
> +0x0c    touch engine control: enable BIT(0), HID reports BIT(2),
> +        power state GENMASK(5, 3)
> +0x14    controller tag, ``$TIC``
> +0x18    SPI timing: clock divisor GENMASK(3, 1), divide-by-8 and
> +        dual/quad bits
> +0x1c    vendor and product ID reported to HID
> +0x20    product revision
> +=3D=3D=3D=3D=3D=3D
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +The driver enables the touch engine with reports and full power, and
> +clears it again when the port is shut down.
> +
> +The offsets above, the frame codes and the header sizes below are
> +compiled into ``ipts.h``; a ``static_assert()`` on the offsets the
> +driver reads makes a mismatch a build failure rather than a quiet misrea=
d.
> +
> +7.2 Frames
> +----------
> +
> +Both directions carry a code and a length in front of the payload.
> +Frames from the controller use a 64 byte header, frames to it an 8 byte
> +header, and only the latter has the payload padded to a four byte bounda=
ry.
> +
> +=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D
> +Code Received from controller   Sent to controller
> +=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D
> +3    input report               set feature
> +4    feature report             get feature
> +5    report descriptor          output report
> +7    reset request              get report descriptor
> +=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D
> +
> +A report descriptor comes back with eight bytes of preamble that the
> +driver skips.
> +
> +7.3 Data Window
> +---------------
> +
> +Bulk transfers go through address ``0x1000`` of the controller, not
> +through address 0. The DMA engines have to be pointed there explicitly,
> +otherwise they write into the configuration block and the controller
> +drops the frames without reporting an error. The input header address
> +is zero: that is where the controller writes the interrupt cause word,
> +at the start of the configuration block.
> +
> +7.4 Enabling and Flow Control
> +-----------------------------
> +
> +The port has to be released from quiesce before the driver enables the
> +touch engine: quiescing holds back the device interrupt and the data
> +path, not the configuration access, which is why the block above is
> +read while the port is still quiesced. The interrupt configuration
> +programs the interrupt type field in the device to the invalid value,
> +and starting the receive engine then replaces that field with the type
> +it expects, so the two have to happen in that order.
> +
> +The controller starts streaming once user space asks for it, through a
> +set feature request on report 5. The driver does not do that on its
> +own; the daemon that opens hidraw sends it.
> +
> +7.5 What Is Left to User Space
> +------------------------------
> +
> +The reports carry heatmap data, and turning that into contacts is a
> +substantial image-processing job that already exists in user space. The
> +driver therefore stops at the HID layer: the report descriptor comes
> +from the controller and is not written by the driver, the report stream
> +is available through hidraw, and ``iptsd`` decodes it into input events.
> +
> +System sleep tears the port down and brings it back, so the hidraw node
> +is destroyed and re-created: a daemon has to reopen it after resume.
> +
> +7.6 Driver Structure
> +--------------------
> +
> +The driver is split the way the HIDSPI and HIDI2C backends are:
> +``ipts-protocol.c`` owns the port, the configuration block, the DMA
> +engines, the interrupt and the frames, including the frames that carry
> +the report descriptor and the feature reports; ``ipts-hid.c`` owns the
> +HID device and the callbacks that ask for them; ``pci-ipts.c`` is the
> +PCI glue.
> +
> +Bring-up is one sequence: quiesce the data path, select the port,
> +program the bulk data window, switch the interrupt trigger to edge,
> +start with the slow SPI timing, pulse the controller reset, read the
> +configuration block, apply the timing it reports, configure the DMA
> +engines and then enable the interrupt and register the HID device.
> +Quiescing gates the whole data path, not only the interrupt, so the
> +port stays quiesced until the block has been read and the timing applied=
.
> +
> +A transfer error is recovered from a work item and not from the
> +threaded
> +handler: resetting the receive engine takes the bus lock, which the
> +write path holds while it waits for the completion the handler
> +delivers.  The work item masks the port before it touches the engine.
> +
> +The report descriptor and each feature report are asked for over the
> +transport and arrive as frames of their own. One request is kept on the
> +wire at a time; a request that times out shuts the feature channel
> +until the port is restarted, because nothing on the wire tells a late
> +answer from the next one's.
> +
> +8. Reference
>  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>  - HIDSPI: https://download.microsoft.com/download/c/a/0/ca07aef3-3e10-
> 4022-b1e9-c98cea99465d/HidSpiProtocolSpec.pdf
>  - HIDI2C: https://download.microsoft.com/download/7/d/d/7dd44bb7-2a7a-
> 4505-ac1c-7227d3d96d5b/hid-over-i2c-protocol-spec-v1-0.docx
