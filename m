Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797834766;
	b=Iss6D5hXCtXc53RlSWrMf4OquMtzMCxVOc1DfI7mn7Ifyfk7kXybmX+DbRtX/fgvcjVZ
	 y89m6ybUIeelJ1Rhuoj/X/8f/Q5fvNeTmDYQTfW58/zyKdsmUldxoPNXapBe35n94yULD
	 Sv05OjGha5lJsg1hKSJSIjZaGCuuvXiVXQ5Tqp4jcSxKgWNRfejIuefoUEiDQLDpsoWNy
	 8Dt7D+5tPrbGrLVu3TbeHuCd1MLHvGNPtr/2Slfo56sxe/jlolijFT2JGDWEerChhM2/6
	 uUGSoQHf04jGMVsii3rKr65VanxxOw8h9oIjgESfRXGPDBl4ym4nEndjR3/UU7uT7Yg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797834766;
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
	bh=9dLSJ4mOQh4ocCvkp8aapwnq6Pc0oDtBnE7FHuzwhd4=;
	b=Yy4LDL0DZajCGiHRwcHZLFL5cqyzKoYHZ0Y3keDirGuHjBQuaA3DNbQQk/1ouQxAMsUc
	 9jVuXknU3Cfg4epT+Vlp6xr3zsWaAndD0qMFOfZutimIQP2lxX7iKRaw0VzcRvGbiu97k
	 J8OvaQcLmG+Nvgo7eZBd7IJx3bD1H2uLc8s7pm5Af24cD//0L46TmIxskLzTJmX4sib6b
	 MH/g8EH3uHbNDM/I133EkHjvjk8hH9hNkidwj3dgzpmB18qKI2dLXYFY2s4MIRMJgHrCu
	 hRyT6ItZCnvBYdjitr/TKiM4RzaUt84XSsYMfeqws2pgYa+ijUxDLGC6gridz3dcx5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T0sk0f8G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF499606A31A;
	Mon, 21 Dec 2026 06:32:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF499606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T0sk0f8G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797834765; x=1829370765;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=9dLSJ4mOQh4ocCvkp8aapwnq6Pc0oDtBnE7FHuzwhd4=;
  b=T0sk0f8GX1aqaJAI08Fttl9hgHcspWcrSU2qn+KSq1J0Y9CLgrYbsE+i
   01u5CyjvQ3fgJ4a5bJeVfS0KU9gwu9l5Tkl+LxjfQMwEmESfiNQ077D73
   D076pY2DJFO2DwTmfMNG8RaGyrv/wM7d0KZTn1Y4fHK6F1m4k/zovLa2f
   FRcorFSeJMVaJrI6OMH7u2737ikVebDwcDBxnoBwk17YTfD1LyB6YtnHX
   YHpAXSP37DJVhDebM0NXg/mEvr4bCojY6FvBktwbDRK3jkdlTtYT4IbnS
   dbxobsp8+wwhtunsZi2Ttdn6NA8izGzekX/ER+BlsUVKMYSOESLPoNIXb
   w==;
X-CSE-ConnectionGUID: jJmmgynrROmrHcFIlNrCwQ==
X-CSE-MsgGUID: 85DPDD4wTKasarDb8ccs2w==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6792820"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6792820"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 22:32:44 -0800
X-CSE-ConnectionGUID: ka1mljoaQZyeNHaXZJlAXg==
X-CSE-MsgGUID: a8YLNox+Q9W0+2pw5hoWqw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18531079"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 22:32:44 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 22:32:42 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sun, 20 Dec 2026 22:32:42 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.29)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 22:32:42 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mcBwstR2qHIGT2NwpGPt0rxOnY8cJeAmUxApbB2aQjx/229S90USASlhBEeXOJW1+wODWfNQXk6qKnzzSefmkMfanuw0w8/OlM9XZuwaHMxCy3grLHJbbhyNfwfdAKXIdKViU+YCJztXB3Tu9GKh5tU76k6+GS5/zd5/4qSrGH6iz+ebfpBnPh/zI+cwnMYheoZOL+fyIynohUgREn926fnDAcxu9/lOfMDELrbr5qeqPtuV96I0hA0v7jNUxc3mDvsLLqksLY6m/gIsdUzKuoscxbKCbyEni54RMzZCr4Tzvhwkd9faKNf6AMKiqIo53ZS/Rzr6KVchLAp2ow0OjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9dLSJ4mOQh4ocCvkp8aapwnq6Pc0oDtBnE7FHuzwhd4=;
 b=LaRnoKbCxFNdyzVUw8VL9qb2HoIF43P+OPb9WL0ocFgxBFQ8ho5HE3SaGaI0TRR3WwDG0+L5RT9oKxNLtWQSh+T0JmLU3hldWchliYKliL4pNEiZRXaMwSgTDLaeAOThcUGgk/0fpR8OE2SmTRI72jLU0CJi4alAWbaRinlAGe4DYTFAnBuJ/Dw3IcjdyAXCUvOkyNZCAbR1imT1+r8YPuEbbgjZaF3R9/LSOjFxGb0QTbC3zrNL0cqFGA5SdmTAmCR2+t4veOrPT/y4lDl1PZb7HzGrYZIF+xZpg5whKcnVwqt+eMpbyqvN3031VFGcNL432O3+M2ChLPEgSFgm4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com (2603:10b6:a03:4e7::5)
 by IA1PR11MB7246.namprd11.prod.outlook.com (2603:10b6:208:42e::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 06:32:34 +0000
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5]) by SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5%6]) with mapi id 15.21.0688.013; Mon, 21 Dec 2026
 06:32:33 +0000
From: "Xu, Even" <even.xu@intel.com>
To: Emfox Zhou <emfox@debian.org>, "Sun, Xinpeng" <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
CC: "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>
Subject: RE: [PATCH v13 3/6] HID: intel-thc-hid: intel-ipts: Receive reports
Thread-Topic: [PATCH v13 3/6] HID: intel-thc-hid: intel-ipts: Receive reports
Thread-Index: AQHdj6wTx8ShHSuMn0y8e0Qp++0LqLdnBAeg
Date: Mon, 21 Dec 2026 06:32:33 +0000
Message-ID: <SJ0PR11MB77044B64DD189392A0BD9CBCF4592@SJ0PR11MB7704.namprd11.prod.outlook.com>
References: <20261219112741.11-1-emfox@debian.org>
 <20261219112741.11-4-emfox@debian.org>
In-Reply-To: <20261219112741.11-4-emfox@debian.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB7704:EE_|IA1PR11MB7246:EE_
x-ms-office365-filtering-correlation-id: 91811365-7891-40ce-5470-08df5f2c3234
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|38070700021|10067099003|261022113327099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261022115727099003|261009223027099003|261102123227099003|261026140227099003|261026121527099003|261026135527099003|261026130827099003|261028144727099003|6133799003|5023799004|56012099006|4143699003|11063799006|3023799007;
x-microsoft-antispam-message-info: zieO1stt82ObZ86Hb997ukYGeHJ3i7KogR97kHO+gI20FXeiX0uYAti9DktBiQpD9HJDZoN4Uo5ZxN7hvvllx8i1zBrZOYcEqm8vuVS8KPXOpA67/uMI2YVMi8i26RjNtW9JAXVRP9h3z1+3OEcb8rHjFEvwssS13vjUwZTilGhfy3leHnM4xIWtyXBn4hfGamobv+tPqh3kNJYNtYBfUy9ZildhrMylgaPQFuDKosdHK5i0vtYZIqtMDqachkrmIwGH7jcKfCp3W7DgsK0UhLUFyrJQkpawCnZycHgZooBmKSWEzP80L2Uy4/YgDdreuwb7AuNEJlh9wyErKLV+2zXFBFBolvWaLf5poR7Q9VcRPuJzzuBKLqVLq1hCa55324hB8KAl4v52nwGGvWfgQVwUlW0FwacTTlt0aC101kbMbeHudgllYLdKAVr0VzEGDX9g0D7Sgx5xFakNc+7UVn+xHTRpKyNROxpko89p51FK7ORAwvLOBWO36VskmR/VZEonQQR2tSqjp7lsY+ZU2NotkmN4Rbhoq5K3RLEb6YtuFcQ+pMycOKUrLFOM7d9EFcKYUz3d37HGRtMhYSEBHC1CQD2ZkJ8hY7mzcysrRsY9Q1W5Wmk8RyOlnFcH5rAtOv1Z8uSVfzULNhzv2fIYAESkMv1SfPA2HuwqbETa+dadA/3GuRLVJOB2+qFqzaiV7CINYiPMnwHe2rlq4yYOFdzIi/aJIlR0+V5BucPdnho=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB7704.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(38070700021)(10067099003)(261022113327099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261022115727099003)(261009223027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261026135527099003)(261026130827099003)(261028144727099003)(6133799003)(5023799004)(56012099006)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?35LdBduW7YBZWd2XjnNRPL8S/y7LagquBOOBYeoFPKdVBC7d5O2YsOcUr41V?=
 =?us-ascii?Q?GR9ZlRgvtZFeFhvBjLjEsiN+bQJoU9Mr8SYZnzaa4YNOmwYbZtEij1755yVE?=
 =?us-ascii?Q?ZoWfKRiagHHzXU2lZA7prnom1zT2cx0Kt/7a+9j6uPG8JkjpTHO+zGGmOMio?=
 =?us-ascii?Q?T9di/u3H6p/TfufQnZexNgskHaDLTRqVXifM+9fwvF+DSrpgEIuBiVK0V+zF?=
 =?us-ascii?Q?iFvSaKpn434rj1fkkKat+a6VYn1HuWefbuJ4FJXjSIrYKCbyxJRJOPICQZK8?=
 =?us-ascii?Q?BF+QkKbGR7TkLV/pXxiVeP61enyTUFPlYrIhog5qR9Xv+tAPaQ3QtSc4EC7x?=
 =?us-ascii?Q?I/TmG0UYBCxea/RPJVAyjikOJ/0kg8jDEAy7vw0B1I2QnKlDu3I6Pmv8ew/Z?=
 =?us-ascii?Q?S7DnpPF20J4Zo3aF28w3RaW1fwMPqbshSzfcy4KO7Xha5+VCnYM9JJ8Kqkxn?=
 =?us-ascii?Q?9hwW2YH0duPxc9eTF6Y92sjYO5T8IS1kpL75toq8pKfqgxfoP3PKc5yfuc0U?=
 =?us-ascii?Q?57aps8FvOAbf5tXJ/k5aa3IoHNqsJcRSHAC7WqsFHrmeWBLr+eZRcoY1HLy/?=
 =?us-ascii?Q?UlE2aWGjEYmOmoMTYIyPF7E24eBeHFm74WlLNbB3WEr+W10abechBPSc1adx?=
 =?us-ascii?Q?bsKXFJmZPT46w6oi+sPhHA5/Wl1UaTOTHFE0R9kA9/P1uKPTGO6fyjAaLZKB?=
 =?us-ascii?Q?Dv2w2l3dNCzBfrxEs6XZov/FQkZpN+UVHGBptGiBPJkZoFPmjQVMMsPhMriB?=
 =?us-ascii?Q?1Blov6ec/hQrUpFo6eNVxJTUDj3ub91EwCWse/9s3KxSsPcNUOp2dC1n/Dmm?=
 =?us-ascii?Q?HMF6O/aGZncUhyTArI8nwVwdgwaPdoMN4kjAsasNpx4vS4DBNm0nJfGLqUBQ?=
 =?us-ascii?Q?enX4rLmQxYXaDy6Bb/heFh4x2WjAqAXSx9666d7rX21nYUXkyBH5u/TF6JPh?=
 =?us-ascii?Q?mQbYhsrJJn7Y1Zl9pYSr3VUy932pU+LCzREhxRHzQeeVk+oTAYx0z1bO7rcd?=
 =?us-ascii?Q?VoNg+4eBv/qxvMaL3g9fruzQD0agz+BoOgJVtLV5z0YN7oaolpIbLqDRxEi+?=
 =?us-ascii?Q?KyeEIOjlLoinBT8baNiNnlhiLfFk5/INqdKi04SjSgT3pKNLtF3WV8Qdi1ks?=
 =?us-ascii?Q?D/IzDjTP+BI8p/SdPoHq+l7yre0UC2HIepQw5MS8+31LPdlwyf3I1Ex/L8WG?=
 =?us-ascii?Q?wk/1uDoyJVXUMQYH+u42A77gClmCbFTzogTH+UrsDLbC+4mfGQRcPEJBBI8o?=
 =?us-ascii?Q?QaXiJkH1pck/KsLhJZukcdWKjWCqe3SJgJOFQgCxuITjjNOZHYNmYlSjFDu0?=
 =?us-ascii?Q?e7A/UuTVizvuC5UtNHOftxGJ0/W13ndCVDxvcsMZdRuUJXojePpKebCuk7Xf?=
 =?us-ascii?Q?orw5l6KnIZiZHQdwAZD290KtvEioPupgW3+uC8Aq7g61gNfgRD8DtYhS62sQ?=
 =?us-ascii?Q?w9fVMZ18SX5Rt5EXmqloT3QBzraDRoEij+JnY2mipD07vZ7GrYALHfIBmaZc?=
 =?us-ascii?Q?AGE5xtkbJ5BYSY7A/9Sp8upV90VFPE15ILiDuw+zHPBALmZiZXxGdi4Jy8gH?=
 =?us-ascii?Q?H9g2IEvVKmKdPzxXL35U/RVeVUOfwcT8ERFWEhiiGi+fdNuwdAQqphFb2c7J?=
 =?us-ascii?Q?YwZ0goNt23xFAGHu81gX9ePKcTKfTjYgSq2kC5Ze0BCFLtEI/1ppfi1kF+On?=
 =?us-ascii?Q?r9SW0v79WV8dOjcZ848IFod8ZdF6eukYXxXVd2RUmxNn3M8X?=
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
X-Exchange-RoutingPolicyChecked: jOrZ2foZDx4qE4ffw3zCHMzP1RJ3IQRu/6/4N9asGCTJQVm8b0VF8EOh9Y6apiE6iRa6Q3ZXC3m/MF+SSbgHnBp4RGNql2xx8lg2JqRSJ+wXNJpXSdhphJES5rdNQ+0nVaOGfHxtL53Od2+e1tGUSPEGueKsMpKIhDF7/Kx/HihmHkE1poSv2ZqF+EzIa2mFrn9nKAFB3IpBw91PO1CcVZOG7FZjNfARyWkrc8l5YLZf6n9fpCDIC+nTNb0InKJtEHQkONHTfhfVgfwdYMD5V2wQXw5GCScPxo7cfLhhnS37BcHwEje8CrSu6OCbvbM+k/HlfP76MsrP//Asyagc9Q==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB7704.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 91811365-7891-40ce-5470-08df5f2c3234
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 06:32:33.5354
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 6aPYSiosB/Kfza61rGyOnxm9oryWfltl/V0+5UTj3iovHzt3LazfZHHav8KsJtVV55oI/nrQKCdU0YQiDBZrVg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB7246
X-OriginatorOrg: intel.com



> -----Original Message-----
> From: Emfox Zhou <emfox@debian.org>
> Sent: Saturday, December 19, 2026 7:28 PM
> To: Xu, Even <even.xu@intel.com>; Sun, Xinpeng <xinpeng.sun@intel.com>; J=
iri
> Kosina <jikos@kernel.org>; Benjamin Tissoires <bentiss@kernel.org>
> Cc: linux-input@vger.kernel.org; linux-kernel@vger.kernel.org; linux-
> doc@vger.kernel.org
> Subject: [PATCH v13 3/6] HID: intel-thc-hid: intel-ipts: Receive reports
>=20
> Start the DMA engines and the port interrupt, carry frames in both direct=
ions
> (input reports, descriptor and feature answers) and recover from a transf=
er error
> in a work item. The buffers are sized from the configuration block and al=
located
> once, then reused across starts.
>=20
> Signed-off-by: Emfox Zhou <emfox@debian.org>
> ---
>  .../intel-thc-hid/intel-ipts/ipts-protocol.c  | 212 +++++++++-  .../inte=
l-thc-
> hid/intel-ipts/ipts-protocol.h  |  21 +
>  drivers/hid/intel-thc-hid/intel-ipts/ipts.h   |  64 +++
>  .../hid/intel-thc-hid/intel-ipts/pci-ipts.c   | 387 +++++++++++++++++-
>  4 files changed, 677 insertions(+), 7 deletions(-)
>=20
> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c b/drive=
rs/hid/intel-
> thc-hid/intel-ipts/ipts-protocol.c
> index d970215ba6..f01a626a50 100644
> --- a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
> @@ -3,8 +3,13 @@
>   * Transport for THC ports in IPTS mode: plain SPI with a private framin=
g.
>   */
>=20
> +#include <linux/cleanup.h>
>  #include <linux/delay.h>
> +#include <linux/hid.h>
> +#include <linux/math.h>
> +#include <linux/minmax.h>
>  #include <linux/string.h>
> +#include <linux/unaligned.h>
>=20
>  #include "intel-thc-dev.h"
>  #include "intel-thc-hw.h"
> @@ -82,6 +87,160 @@ static int thc_ipts_touch_set(struct thc_ipts *idev, =
bool
> enable)
>  				 &touch);
>  }
>=20
> +/**
> + * thc_ipts_send - Send one frame to the controller
> + * @idev: port to send on
> + * @code: frame code, see the THC_IPTS_TX_* defines
> + * @data: payload, which goes out padded to a four byte boundary
> + * @len: payload length in bytes
> + * @seq: set to the reset counter the frame was sent under, may be
> +%NULL
> + *
> + * Build the frame in @idev->tx_frame and hand it to the transmit engine=
.
> + * The lock is taken here rather than by the callers: none of them may
> +hold
> + * it across the wait for the completion.
> + *
> + * Context: Can sleep.
> + * Return: 0 on success, -EAGAIN while a reset is queued, -ENODEV when
> +the
> + * engines are not up, -ESHUTDOWN while the port stops, or another
> +negative
> + * error code on failure.
> + */
> +int thc_ipts_send(struct thc_ipts *idev, u32 code, const void *data,
> +		  size_t len, unsigned int *seq)
> +{
> +	size_t padded =3D round_up(len, 4);
> +	u8 *frame =3D idev->tx_frame;
> +	int ret;
> +
> +	/*
> +	 * A request from the handler thread would wait for a completion only
> that
> +	 * thread delivers: refuse it.
> +	 */
> +	if (current =3D=3D READ_ONCE(idev->irq_thread))
> +		return -EBUSY;
> +
> +	guard(mutex)(&idev->tx_lock);
> +
> +	if (test_bit(THC_IPTS_RECOVER_STOPPING, &idev->recover_state))
> +		return -ESHUTDOWN;
> +	if (test_bit(THC_IPTS_RECOVER_PENDING, &idev->recover_state) ||
> +	    test_bit(THC_IPTS_RECOVER_RUNNING, &idev->recover_state))
> +		return -EAGAIN;

I think these Recover states are mutually exclusive, so there's no need to =
represent the recover state with bit flags.
For example, you can init like this:
WRITE_ONCE(idev-> recover_state, THC_IPTS_RECOVER_NONE);

Then for this block:
If (READ_ONCE(idev-> recover_state)) {
        If (READ_ONCE(idev-> recover_state) =3D=3D THC_IPTS_RECOVER_STOPPIN=
G)
                return -ESHUTDOWN;
        else=20
                 return -EAGAIN;
}

> +	if (READ_ONCE(idev->state) < THC_IPTS_DMA)
> +		return -ENODEV;
> +	if (THC_IPTS_TX_HDR_SIZE + padded > idev->max_tx)
> +		return -EMSGSIZE;
> +
> +	put_unaligned_le32(code, frame);
> +	put_unaligned_le32((u32)len, frame + 4);
> +	memset(frame + THC_IPTS_TX_HDR_SIZE, 0, padded);
> +	if (len && data)
> +		memcpy(frame + THC_IPTS_TX_HDR_SIZE, data, len);
> +
> +	/*
> +	 * The handler thread delivers the completion of this write, so mark th=
e
> +	 * wait: a reset that is queued while it runs has to leave the line ope=
n
> +	 * until the completion has arrived.
> +	 */
> +	WRITE_ONCE(idev->tx_in_flight, true);
> +	ret =3D thc_dma_write(idev->thc, frame, THC_IPTS_TX_HDR_SIZE +
> padded);
> +	WRITE_ONCE(idev->tx_in_flight, false);
> +	/*
> +	 * Counted under the lock, so a reset that takes it afterwards drops th=
is
> +	 * frame.
> +	 */
> +	if (!ret && seq)
> +		*seq =3D READ_ONCE(idev->recover_seq);
> +
> +	return ret;
> +}
> +
> +static void thc_ipts_descriptor(struct thc_ipts *idev, const u8 *data,
> +				size_t len)
> +{
> +	/* A late answer must not overwrite a descriptor already received. */
> +	if (len <=3D THC_IPTS_DESC_PREAMBLE || READ_ONCE(idev->have_desc))
> +		return;
> +
> +	len =3D min(len - THC_IPTS_DESC_PREAMBLE, idev->max_rx);
> +	memcpy(idev->desc, data + THC_IPTS_DESC_PREAMBLE, len);
> +	idev->desc_len =3D len;
> +	/* The bytes and the length have to land before the flag is seen. */
> +	smp_store_release(&idev->have_desc, true);
> +	wake_up(&idev->wq);
> +}
> +
> +static void thc_ipts_feature(struct thc_ipts *idev, const u8 *data,
> +			     size_t len)
> +{
> +	if (!len)
> +		return;
> +
> +	mutex_lock(&idev->feature_lock);
> +	if (READ_ONCE(idev->feature_state) !=3D THC_IPTS_FEATURE_PENDING ||
> +	    (idev->feature_id && data[0] !=3D idev->feature_id)) {
> +		mutex_unlock(&idev->feature_lock);
> +		return;
> +	}
> +
> +	len =3D min(len, idev->max_rx);
> +	memcpy(idev->feature, data, len);
> +	idev->feature_len =3D len;
> +	WRITE_ONCE(idev->feature_state, THC_IPTS_FEATURE_DONE);
> +	mutex_unlock(&idev->feature_lock);
> +
> +	wake_up(&idev->wq);
> +}
> +
> +/**
> + * thc_ipts_handle_frame - Dispatch one received frame
> + * @idev: port the frame arrived on
> + * @len: bytes the engine delivered, header included
> + *
> + * The header carries the code and the payload length; the payload is
> +handed
> + * to the HID device or kept for a descriptor or feature handshake. A
> +frame
> + * shorter than the header, or one whose length runs past the buffer,
> +is
> + * dropped.
> + *
> + * Context: Can sleep.
> + */
> +void thc_ipts_handle_frame(struct thc_ipts *idev, size_t len) {
> +	const u8 *payload =3D idev->rx_frame + THC_IPTS_RX_HDR_SIZE;
> +	size_t capacity =3D idev->max_rx - THC_IPTS_RX_HDR_SIZE;
> +	u32 code, size;
> +
> +	if (len < THC_IPTS_RX_HDR_SIZE)
> +		return;
> +
> +	code =3D get_unaligned_le32(idev->rx_frame);
> +	/* The header may claim more than what actually arrived. */
> +	size =3D min_t(u32, get_unaligned_le32(idev->rx_frame + 4), capacity);
> +	size =3D min_t(u32, size, len - THC_IPTS_RX_HDR_SIZE);
> +
> +	switch (code) {
> +	case THC_IPTS_RX_INPUT: {
> +		struct hid_device *hdev =3D READ_ONCE(idev->hid);
> +
> +		if (hdev)
> +			hid_safe_input_report(hdev, HID_INPUT_REPORT,
> +					      (u8 *)payload, capacity, size, 1);
> +		break;
> +	}
> +	case THC_IPTS_RX_DESC:
> +		thc_ipts_descriptor(idev, payload, size);
> +		break;
> +	case THC_IPTS_RX_FEATURE:
> +		thc_ipts_feature(idev, payload, size);
> +		break;
> +	case THC_IPTS_RX_RESET:
> +		dev_warn(idev->dev, "controller asked for a reset\n");
> +		break;
> +	default:
> +		dev_dbg(idev->dev, "frame code %u, %u bytes\n", code, size);
> +		break;
> +	}
> +}
> +
>  /**
>   * thc_ipts_start - Bring one port up
>   * @idev: port to start
> @@ -100,6 +259,13 @@ int thc_ipts_start(struct thc_ipts *idev)
>  	bool supported;
>  	int ret;
>=20
> +	clear_bit(THC_IPTS_RECOVER_PENDING, &idev->recover_state);
> +	clear_bit(THC_IPTS_RECOVER_RUNNING, &idev->recover_state);
> +	clear_bit(THC_IPTS_RECOVER_STOPPING, &idev->recover_state);

Just init as:
WRITE_ONCE(idev-> recover_state, THC_IPTS_RECOVER_NONE);


> +	mutex_lock(&idev->feature_lock);
> +	WRITE_ONCE(idev->feature_state, THC_IPTS_FEATURE_IDLE);
> +	mutex_unlock(&idev->feature_lock);
> +
>  	ret =3D thc_interrupt_quiesce(idev->thc, true);
>  	if (ret)
>  		return ret;
> @@ -123,7 +289,6 @@ int thc_ipts_start(struct thc_ipts *idev)
>  	 * before the controller pushes frames into stale pages.
>  	 */
>  	thc_dma_unconfigure(idev->thc);
> -	/* Free the tables a failed reset left behind. */
>  	thc_dma_release(idev->thc);
>=20
>  	ret =3D thc_ipts_spi_set(idev, THC_IPTS_BOOT_SPI_HZ, THC_SINGLE_IO);
> @@ -141,7 +306,6 @@ int thc_ipts_start(struct thc_ipts *idev)
>  	if (ret)
>  		return ret;
>=20
> -	/* Out of reset from here: a teardown has to put it back. */
>  	WRITE_ONCE(idev->state, THC_IPTS_RESET);
>=20
>  	msleep(THC_IPTS_BOOT_MS);
> @@ -200,6 +364,16 @@ int thc_ipts_start(struct thc_ipts *idev)
>  		return ret;
>  	WRITE_ONCE(idev->state, THC_IPTS_CONFIG);
>=20
> +	/* Sets the type field to invalid; RXDMA2 start writes the real one. */
> +	thc_interrupt_config(idev->thc);
> +
> +	ret =3D thc_ipts_dma_start(idev);
> +	if (ret)
> +		return ret;
> +	WRITE_ONCE(idev->state, THC_IPTS_DMA);
> +
> +	thc_interrupt_enable(idev->thc, true);
> +
>  	return 0;
>  }
>=20
> @@ -215,11 +389,39 @@ int thc_ipts_start(struct thc_ipts *idev)
>   */
>  void thc_ipts_stop(struct thc_ipts *idev)  {
> +	/*
> +	 * Refuse requests, then wait for one inside thc_dma_write(): its
> +	 * completion comes through this handler.
> +	 */
> +	set_bit(THC_IPTS_RECOVER_STOPPING, &idev->recover_state);
> +	wake_up(&idev->wq);
> +	mutex_lock(&idev->tx_lock);
> +	mutex_unlock(&idev->tx_lock);
> +
> +	thc_interrupt_enable(idev->thc, false);
> +	synchronize_irq(idev->irq);
> +	cancel_work_sync(&idev->recover_work);
> +
> +	/* A recovery work may have unmasked on its way out. */
> +	thc_interrupt_enable(idev->thc, false);
> +
>  	if (READ_ONCE(idev->state) >=3D THC_IPTS_CONFIG)
>  		thc_ipts_touch_set(idev, false);
>=20
> -	/* Keep the touch IC in reset until the next start. */
> -	thc_tic_reset(idev->thc, true);
> -	thc_interrupt_quiesce(idev->thc, true);
> +	if (READ_ONCE(idev->state) >=3D THC_IPTS_RESET)
> +		thc_tic_reset(idev->thc, true);
> +
> +	/*
> +	 * The tables are not devm-managed; release them even if the engine did
> +	 * not stop.  A port that never reached CONFIG was never unquiesced.
> +	 */
> +	if (READ_ONCE(idev->state) >=3D THC_IPTS_CONFIG &&
> +	    thc_interrupt_quiesce(idev->thc, true))
> +		dev_warn(idev->dev, "engine did not stop, releasing anyway\n");
> +	thc_ipts_dma_stop(idev);
>  	WRITE_ONCE(idev->state, THC_IPTS_DOWN);
> +
> +	/* Wait for a handler that may still look at the ring. */
> +	synchronize_irq(idev->irq);
> +	thc_interrupt_enable(idev->thc, false);
>  }
> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.h b/drive=
rs/hid/intel-
> thc-hid/intel-ipts/ipts-protocol.h
> index aff52c0e91..def108d3a1 100644
> --- a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.h
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.h
> @@ -19,6 +19,13 @@
>  #define THC_IPTS_CFG_TRIES		10
>  #define THC_IPTS_CFG_RETRY_MS		100
>=20
> +/* A report descriptor arrives with eight bytes of preamble in front of =
it. */
> +#define THC_IPTS_DESC_PREAMBLE	8
> +
> +/* Retry budget for the report descriptor handshake. */
> +#define THC_IPTS_REQ_TRIES		6
> +#define THC_IPTS_REQ_TIMEOUT_MS	300
> +
>  #define THC_IPTS_CFG_KNOWN		40
>=20
>  /* The block as far as this driver reads it, padded to its full size. */=
 @@ -73,6
> +80,17 @@ static_assert(offsetof(struct thc_ipts_cfg, device_id) =3D=3D 0=
x14);
>  #define THC_IPTS_RX_HDR_SIZE		64
>  #define THC_IPTS_TX_HDR_SIZE		8
>=20
> +/* Frame codes. The same numbers mean different things per direction. */
> +#define THC_IPTS_RX_INPUT		3
> +#define THC_IPTS_RX_FEATURE		4
> +#define THC_IPTS_RX_DESC		5
> +#define THC_IPTS_RX_RESET		7
> +
> +#define THC_IPTS_TX_SET_FEATURE	3
> +#define THC_IPTS_TX_GET_FEATURE	4
> +#define THC_IPTS_TX_OUTPUT		5
> +#define THC_IPTS_TX_GET_DESC		7
> +
>  /**
>   * enum thc_ipts_state - how far the port has been brought up
>   * @THC_IPTS_DOWN: no controller, nothing set up on the port @@ -95,6
> +113,9 @@ enum thc_ipts_state {
>=20
>  struct thc_ipts;
>=20
> +int thc_ipts_send(struct thc_ipts *idev, u32 code, const void *data,
> +		  size_t len, unsigned int *seq);
> +void thc_ipts_handle_frame(struct thc_ipts *idev, size_t len);
>  int thc_ipts_start(struct thc_ipts *idev);  void thc_ipts_stop(struct th=
c_ipts
> *idev);
>=20
> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts.h b/drivers/hid/in=
tel-thc-
> hid/intel-ipts/ipts.h
> index ed41f3ecb0..9d029e077f 100644
> --- a/drivers/hid/intel-thc-hid/intel-ipts/ipts.h
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts.h
> @@ -2,8 +2,14 @@
>  #ifndef _IPTS_H_
>  #define _IPTS_H_
>=20
> +#include <linux/bitops.h>
>  #include <linux/device.h>
> +#include <linux/hid.h>
> +#include <linux/mutex.h>
> +#include <linux/sched.h>
>  #include <linux/types.h>
> +#include <linux/wait.h>
> +#include <linux/workqueue.h>
>=20
>  #include "ipts-protocol.h"
>=20
> @@ -24,26 +30,84 @@
>=20
>  struct thc_device;
>=20
> +enum thc_ipts_feature_state {
> +	THC_IPTS_FEATURE_OFF,
> +	THC_IPTS_FEATURE_IDLE,
> +	THC_IPTS_FEATURE_PENDING,
> +	THC_IPTS_FEATURE_DONE,
> +};
> +
> +enum thc_ipts_recover_state {
Add:=20
              THC_IPTS_RECOVER_NONE =3D 0,

> +	THC_IPTS_RECOVER_PENDING,
> +	THC_IPTS_RECOVER_RUNNING,
> +	THC_IPTS_RECOVER_STOPPING,
> +};
> +
>  /**
>   * struct thc_ipts - state of one THC port in IPTS mode
>   * @dev: device used for resources and logging
>   * @thc: shared THC core context
> + * @irq: interrupt line of the port
>   * @cfg: configuration block last read from the controller
>   * @vendor: vendor ID the controller reports for its HID device
>   * @product: product ID the controller reports for its HID device
>   * @max_rx: largest frame the controller may send, in bytes
>   * @max_tx: largest frame the driver may send, in bytes
> + * @buf_rx: allocated size of @rx_frame
> + * @buf_tx: allocated size of @tx_frame
> + * @rx_frame: buffer for one received frame, including its header
> + * @tx_frame: buffer for one frame to send, including its header
> + * @desc: copy of the report descriptor, past its preamble
> + * @desc_len: length of @desc
> + * @have_desc: a descriptor arrived and has not been consumed yet
> + * @feature: buffer a feature report is collected in
> + * @feature_len: length of the report in @feature
> + * @feature_id: report ID that was asked for, checked against the
> + answer
> + * @feature_state: feature report handshake state
> + * @feature_lock: protects the feature report buffer and its state
> + * @wq: waited on for a report descriptor or a feature report
> + * @tx_lock: serialises writes into @tx_frame
> + * @tx_in_flight: a write waits for a completion this handler delivers
> + * @hid: HID device the reports are handed to, once it has been
> + registered
> + * @recover_work: resets the receive engine after a transfer error
>   * @state: how far the port has been brought up, see enum thc_ipts_state
> + * @recover_state: recovery state bits
> + * @recover_seq: number of resets that ran, to tell a dropped answer
> + apart
> + * @irq_thread: thread the port interrupt is handled in, once it has
> + run
>   */
>  struct thc_ipts {
>  	struct device		*dev;
>  	struct thc_device	*thc;
> +	int			irq;
>  	struct thc_ipts_cfg	cfg;
>  	u16			vendor;
>  	u16			product;
>  	size_t			max_rx;
>  	size_t			max_tx;
> +	size_t			buf_rx;
> +	size_t			buf_tx;
> +	u8			*rx_frame;
> +	u8			*tx_frame;
> +	u8			*desc;
> +	size_t			desc_len;
> +	bool			have_desc;
> +	u8			*feature;
> +	size_t			feature_len;
> +	u8			feature_id;
> +	enum thc_ipts_feature_state feature_state;
> +	struct mutex		feature_lock;	/* feature report handshake */
> +	wait_queue_head_t	wq;
> +	struct mutex		tx_lock;	/* transmit frame */
> +	bool			tx_in_flight;	/* completion awaited */
> +	struct hid_device	*hid;
> +	struct work_struct	recover_work;
>  	enum thc_ipts_state	state;
> +	unsigned long		recover_state;
> +	unsigned int		recover_seq;
> +	struct task_struct	*irq_thread;
>  };
>=20
> +int thc_ipts_dma_start(struct thc_ipts *idev); void
> +thc_ipts_dma_stop(struct thc_ipts *idev);
> +
>  #endif /* _IPTS_H_ */
> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c b/drivers/hi=
d/intel-thc-
> hid/intel-ipts/pci-ipts.c
> index 481a6a0823..0a776291f1 100644
> --- a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
> @@ -1,16 +1,30 @@
>  // SPDX-License-Identifier: GPL-2.0
>  /*
> - * PCI glue for the Intel Touch Host Controller in IPTS mode. Ports that
> - * the HIDSPI driver already claims are deliberately left out of the ID =
table.
> + * PCI glue for the Intel Touch Host Controller in IPTS mode: the DMA
> + * engines, the port interrupt and the frame buffers. Ports that the
> + HIDSPI
> + * driver already claims are deliberately left out of the ID table.
>   */
>=20
>  #include <linux/dma-mapping.h>
> +#include <linux/interrupt.h>
> +#include <linux/math.h>
>  #include <linux/module.h>
>  #include <linux/pci.h>
> +#include <linux/sizes.h>
> +#include <linux/workqueue.h>
>=20
>  #include "intel-thc-dev.h"
>  #include "ipts.h"
>=20
> +/* One page per PRD entry; a larger frame cannot be received. */
> +#define THC_IPTS_RX_MAX			(PRD_ENTRIES_NUM * SZ_4K)
> +
> +/*
> + * The core reports one cause per pass: allow a pass per cause and one
> +to
> + * confirm the status is drained.
> + */
> +#define THC_IPTS_IRQ_PASSES		(THC_UNKNOWN_INT + 1)
> +
>  static const struct pci_device_id thc_ipts_pci_ids[] =3D {
>  	/* Lakefield */
>  	{PCI_DEVICE_DATA(INTEL, THC_LKF_PORT1, NULL)}, @@ -34,9 +48,328
> @@ static const struct pci_device_id thc_ipts_pci_ids[] =3D {  };
> MODULE_DEVICE_TABLE(pci, thc_ipts_pci_ids);
>=20
> +static void thc_ipts_buf_free(struct thc_ipts *idev) {
> +	kfree(idev->feature);
> +	idev->feature =3D NULL;
> +	kfree(idev->desc);
> +	idev->desc =3D NULL;
> +	kfree(idev->tx_frame);
> +	idev->tx_frame =3D NULL;
> +	kfree(idev->rx_frame);
> +	idev->rx_frame =3D NULL;
> +}
> +
> +/*
> + * The sizes come from the configuration block, so the buffers are
> +allocated
> + * once, on the first start, and released when the driver goes away. A
> +start
> + * after a resume finds them in place.
> + */
> +static int thc_ipts_buf_alloc(struct thc_ipts *idev) {
> +	size_t rx =3D round_up(idev->max_rx, SZ_4K);
> +
> +	if (idev->rx_frame) {
> +		if (rx <=3D idev->buf_rx && idev->max_tx <=3D idev->buf_tx)
> +			return 0;
> +
> +		/*
> +		 * Not expected across a resume, but a larger frame must not be
> +		 * dropped into a smaller buffer: the port is quiesced here, so
> +		 * the buffers can be replaced.
> +		 */
> +		dev_warn(idev->dev,
> +			 "controller reports larger buffers, reallocating\n");
> +		thc_ipts_buf_free(idev);
> +	}
> +
> +	idev->rx_frame =3D kmalloc(rx, GFP_KERNEL);
> +	idev->tx_frame =3D kmalloc(idev->max_tx, GFP_KERNEL);
> +	idev->desc =3D kmalloc(idev->max_rx, GFP_KERNEL);
> +	idev->feature =3D kmalloc(idev->max_rx, GFP_KERNEL);
> +	if (!idev->rx_frame || !idev->tx_frame || !idev->desc ||
> +	    !idev->feature) {
> +		thc_ipts_buf_free(idev);
> +		return -ENOMEM;
> +	}
> +
> +	idev->buf_rx =3D rx;
> +	idev->buf_tx =3D idev->max_tx;
> +
> +	return 0;
> +}
> +
> +/**
> + * thc_ipts_dma_start - Configure the DMA engines of the port
> + * @idev: port to start the engines for
> + *
> + * Size the frame buffers from the configuration block, point the
> +receive and
> + * transmit engines at them and arm the engines. Only RXDMA2 and TXDMA
> +are
> + * used.
> + *
> + * Context: Can sleep.
> + * Return: 0 on success or a negative error code on failure.
> + */
> +int thc_ipts_dma_start(struct thc_ipts *idev) {
> +	int ret;
> +
> +	/*
> +	 * The core refuses frames larger than the receive ring: fail here
> +	 * instead of in sgl_alloc().
> +	 */
> +	if (idev->max_rx > THC_IPTS_RX_MAX) {
> +		dev_err(idev->dev, "receive buffer of %zu bytes is too large\n",
> +			idev->max_rx);
> +		return -ENODEV;
> +	}
> +
> +	ret =3D thc_ipts_buf_alloc(idev);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D thc_dma_set_max_packet_sizes(idev->thc, 0, idev->max_rx,
> +					   idev->max_tx, 0);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D thc_dma_allocate(idev->thc);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D thc_dma_configure(idev->thc);
> +	if (ret) {
> +		thc_dma_release(idev->thc);
> +		return ret;
> +	}
> +
> +	return 0;
> +}
> +
> +/**
> + * thc_ipts_dma_stop - Stop the DMA engines and release their tables
> + * @idev: port to stop the engines for
> + *
> + * The tables are not devm-managed, so they are released even when the
> + * engines did not stop. The frame buffers stay for the next start.
> + *
> + * Context: Can sleep.
> + */
> +void thc_ipts_dma_stop(struct thc_ipts *idev) {
> +	/*
> +	 * A failed reset leaves the state below DMA with the tables still
> +	 * allocated.
> +	 */
> +	if (READ_ONCE(idev->state) >=3D THC_IPTS_CONFIG)
> +		thc_dma_unconfigure(idev->thc);
> +
> +	WRITE_ONCE(idev->state, THC_IPTS_CONFIG);
> +	thc_dma_release(idev->thc);
> +}
> +
> +static int thc_ipts_read_frames(struct thc_ipts *idev) {
> +	for (;;) {
> +		size_t len =3D 0;
> +		int finished =3D 0;
> +
> +		if (thc_rxdma_read(idev->thc, THC_RXDMA2, idev->rx_frame,
> +				   &len, &finished)) {
> +			dev_warn_once(idev->dev,
> +				      "cannot read a frame from the engine\n");
> +			return -EIO;
> +		}
> +
> +		if (!len)
> +			break;
> +
> +		thc_ipts_handle_frame(idev, len);
> +		if (finished)
> +			break;
> +	}
> +
> +	return 0;
> +}
> +
> +static irqreturn_t thc_ipts_hardirq(int irq, void *data) {
> +	struct thc_ipts *idev =3D data;
> +
> +	/* Nothing of ours is pending: the cause belongs to a sharer. */
> +	if (READ_ONCE(idev->state) < THC_IPTS_DMA)
> +		return IRQ_NONE;
> +
> +	/* Level triggered and shared: mask first, or it stays asserted. */
> +	thc_interrupt_enable(idev->thc, false);
> +
> +	/*
> +	 * A reset in flight owns the status registers and acknowledges nothing=
,
> +	 * but the level it is about to clear is ours and stays asserted until
> +	 * the reset has run: claim it here, masked, instead of feeding an
> +	 * unhandled level to the spurious detector.
> +	 */
> +	if (test_bit(THC_IPTS_RECOVER_RUNNING, &idev->recover_state))
> +		return IRQ_HANDLED;
> +
> +	/*
> +	 * A teardown still needs this thread: it delivers the completion a
> +	 * pending write holds the bus lock for.
> +	 */
> +	return IRQ_WAKE_THREAD;
> +}
> +
> +/*
> + * Refuse new requests; the work item masks the port once a pending
> +write is
> + * done.
> + */
> +static void thc_ipts_request_recover(struct thc_ipts *idev) {
> +	if (test_and_set_bit(THC_IPTS_RECOVER_PENDING, &idev-
> >recover_state))
> +		return;
> +	schedule_work(&idev->recover_work);
> +	wake_up(&idev->wq);
> +}
> +
> +/*
> + * The reset waits for the bus lock a pending write holds.
> + */
> +static void thc_ipts_recover(struct work_struct *work) {
> +	struct thc_ipts *idev =3D container_of(work, struct thc_ipts,
> +					     recover_work);
> +
> +	if (test_bit(THC_IPTS_RECOVER_STOPPING, &idev->recover_state)) {
> +		clear_bit(THC_IPTS_RECOVER_PENDING, &idev-
> >recover_state);
> +		wake_up(&idev->wq);
> +		return;
> +	}
> +
> +	/*
> +	 * A write on the wire needs the interrupt this reset is about to mask:
> +	 * let it finish first.
> +	 */
> +	mutex_lock(&idev->tx_lock);
> +	set_bit(THC_IPTS_RECOVER_RUNNING, &idev->recover_state);
> +	mutex_unlock(&idev->tx_lock);
> +
> +	/*
> +	 * Mask, then wait out a run already inside: the status registers
> +	 * belong to the reset.
> +	 */
> +	thc_interrupt_enable(idev->thc, false);
> +	synchronize_irq(idev->irq);
> +	/* A run may have unmasked on its way out: mask again. */
> +	thc_interrupt_enable(idev->thc, false);
> +
> +	if (thc_rxdma_reset(idev->thc)) {
> +		dev_err(idev->dev, "cannot reset the receive engine\n");
> +		WRITE_ONCE(idev->state, THC_IPTS_CONFIG);
> +		WRITE_ONCE(idev->recover_seq, READ_ONCE(idev-
> >recover_seq) + 1);
> +		clear_bit(THC_IPTS_RECOVER_PENDING, &idev-
> >recover_state);
> +		clear_bit(THC_IPTS_RECOVER_RUNNING, &idev-
> >recover_state);
> +		wake_up(&idev->wq);
> +		return;
> +	}
> +
> +	/* The reset is done; clear both flags before waking waiters. */
> +	WRITE_ONCE(idev->recover_seq, READ_ONCE(idev->recover_seq) + 1);
> +	clear_bit(THC_IPTS_RECOVER_PENDING, &idev->recover_state);
> +	clear_bit(THC_IPTS_RECOVER_RUNNING, &idev->recover_state);
> +	wake_up(&idev->wq);
> +
> +	if (!test_bit(THC_IPTS_RECOVER_STOPPING, &idev->recover_state))
> +		thc_interrupt_enable(idev->thc, true); }
> +
> +static irqreturn_t thc_ipts_thread(int irq, void *data) {
> +	struct thc_ipts *idev =3D data;
> +	irqreturn_t ret =3D IRQ_NONE;
> +	bool need_recover =3D false;
> +	bool reported =3D false;
> +	int pass;
> +
> +	/*
> +	 * Remember this thread: a request from it would wait for a completion
> +	 * only it delivers.
> +	 */
> +	WRITE_ONCE(idev->irq_thread, current);
> +
> +	/* A sharer can queue a second run: mask again. */
> +	thc_interrupt_enable(idev->thc, false);
> +
> +	/* The port stays masked while reading: causes only leave status bits. =
*/
> +	for (pass =3D 0; pass < THC_IPTS_IRQ_PASSES; pass++) {
> +		int mask;
> +
> +		/* A reset owns the status registers: acknowledge nothing here.
> */
> +		if (test_bit(THC_IPTS_RECOVER_RUNNING, &idev-
> >recover_state))
> +			break;
> +
> +		mask =3D thc_interrupt_handler(idev->thc);
> +
> +		if (mask =3D=3D BIT(THC_UNKNOWN_INT))
> +			break;
> +
> +		ret =3D IRQ_HANDLED;
> +		if (mask & (BIT(THC_FATAL_ERR_INT) |
> BIT(THC_TXN_ERR_INT))) {
> +			/* An overrun repeats until the reset: report the first. */
> +			if (!reported &&
> +			    !test_bit(THC_IPTS_RECOVER_PENDING, &idev-
> >recover_state)) {
> +				dev_err(idev->dev,
> +					"transfer error, resetting the engine\n");
> +				reported =3D true;
> +			}
> +			/* The teardown has its own reset to wait for. */
> +			if (!test_bit(THC_IPTS_RECOVER_STOPPING, &idev-
> >recover_state))
> +				need_recover =3D true;
> +			/*
> +			 * The core stops at the first cause; a completion behind
> +			 * it would time out.
> +			 */
> +			continue;
> +		}
> +
> +		/* A reset is queued or running: read the status, not the ring. */
> +		if (need_recover ||

Here only need check:

READ_ONCE(idev-> recover_state) !=3D THC_IPTS_RECOVER_NONE;

It will be more sampler and clear.

Just my suggestion, you can think about it, if I am wrong, please feel free=
 to point it out.

Best Regards,
Even Xu

> +		    test_bit(THC_IPTS_RECOVER_PENDING, &idev-
> >recover_state) ||
> +		    test_bit(THC_IPTS_RECOVER_RUNNING, &idev-
> >recover_state) ||
> +		    test_bit(THC_IPTS_RECOVER_STOPPING, &idev-
> >recover_state))
> +			continue;
> +
> +		if (mask & BIT(THC_RXDMA2_INT) &&
> thc_ipts_read_frames(idev))
> +			need_recover =3D true;
> +	}
> +
> +	/* Only queue the reset: a frame read now would corrupt the ring. */
> +	if (need_recover)
> +		thc_ipts_request_recover(idev);
> +
> +	/* A port below its engines has nothing to serve on the line. */
> +	if (READ_ONCE(idev->state) < THC_IPTS_DMA)
> +		return ret;
> +
> +	/*
> +	 * An overrun is a level that stays asserted until the reset has run, s=
o
> +	 * a queued reset and a teardown keep the line masked here: opening it
> +	 * again would only repeat this run and keep the work item from running=
.
> +	 * A write is the exception: its completion only arrives through this
> +	 * thread, so masking here would leave it to time out.
> +	 */
> +	if (!test_bit(THC_IPTS_RECOVER_RUNNING, &idev->recover_state) &&
> +	    (READ_ONCE(idev->tx_in_flight) ||
> +	     (!test_bit(THC_IPTS_RECOVER_PENDING, &idev->recover_state) &&
> +	      !test_bit(THC_IPTS_RECOVER_STOPPING, &idev->recover_state))))
> +		thc_interrupt_enable(idev->thc, true);
> +
> +	return ret;
> +}
> +
>  static int thc_ipts_probe(struct pci_dev *pci, const struct pci_device_i=
d *id)  {
>  	struct thc_ipts *idev;
> +	unsigned long flags;
>  	void __iomem *mem;
>  	int ret;
>=20
> @@ -45,7 +378,11 @@ static int thc_ipts_probe(struct pci_dev *pci, const =
struct
> pci_device_id *id)
>  		return -ENOMEM;
>=20
>  	idev->dev =3D &pci->dev;
> +	mutex_init(&idev->tx_lock);
> +	mutex_init(&idev->feature_lock);
> +	init_waitqueue_head(&idev->wq);
>  	pci_set_drvdata(pci, idev);
> +	INIT_WORK(&idev->recover_work, thc_ipts_recover);
>=20
>  	ret =3D pcim_enable_device(pci);
>  	if (ret) {
> @@ -77,9 +414,51 @@ static int thc_ipts_probe(struct pci_dev *pci, const =
struct
> pci_device_id *id)
>  	if (IS_ERR(idev->thc))
>  		return PTR_ERR(idev->thc);
>=20
> +	/*
> +	 * Firmware may leave the global enable set: mask until a handler is in
> +	 * place.
> +	 */
> +	thc_interrupt_enable(idev->thc, false);
> +
> +	/*
> +	 * Remapping rejects MSI here, so take the legacy pin; MSI only if no
> +	 * pin.
> +	 */
> +	flags =3D IRQF_SHARED | IRQF_COND_ONESHOT;
> +	ret =3D pci_alloc_irq_vectors(pci, 1, 1, PCI_IRQ_INTX);
> +	if (ret < 0) {
> +		dev_warn(idev->dev, "no interrupt pin, falling back to MSI\n");
> +		ret =3D pci_alloc_irq_vectors(pci, 1, 1,
> +					    PCI_IRQ_MSI | PCI_IRQ_MSIX);
> +		/* A message interrupt is neither shared nor oneshot. */
> +		flags =3D 0;
> +	}
> +	if (ret < 0) {
> +		dev_err(idev->dev, "no interrupt vector, error %d\n", ret);
> +		return ret;
> +	}
> +
> +	idev->irq =3D pci_irq_vector(pci, 0);
> +	if (idev->irq < 0) {
> +		dev_err(idev->dev, "no interrupt number, error %d\n",
> +			idev->irq);
> +		return idev->irq;
> +	}
> +
> +	/* Oneshot only if a sharer has it: the hardirq masks the port. */
> +	ret =3D devm_request_threaded_irq(idev->dev, idev->irq, thc_ipts_hardir=
q,
> +					thc_ipts_thread, flags,
> KBUILD_MODNAME,
> +					idev);
> +	if (ret) {
> +		dev_err(idev->dev, "cannot get the interrupt, error %d\n", ret);
> +		return ret;
> +	}
> +
>  	ret =3D thc_ipts_start(idev);
>  	if (ret) {
>  		thc_ipts_stop(idev);
> +		thc_ipts_buf_free(idev);
> +		devm_free_irq(idev->dev, idev->irq, idev);
>  		return ret;
>  	}
>=20
> @@ -96,6 +475,10 @@ static void thc_ipts_remove(struct pci_dev *pci)
>  	struct thc_ipts *idev =3D pci_get_drvdata(pci);
>=20
>  	thc_ipts_stop(idev);
> +	thc_ipts_buf_free(idev);
> +
> +	/* Free the handler before the vector goes. */
> +	devm_free_irq(idev->dev, idev->irq, idev);
>  	pci_clear_master(pci);
>  }
>=20
