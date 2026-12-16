Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797389189;
	b=NguD2OxRPcr5G4ixGtoxe5VOgakO+OUenoVXNbkNnFOeCpwmaQPZCijjRWUW8N21LtD4
	 R7zYwq55eKlzhJR9aeOUDEQVt2/at3Q5GB53MRBPzMRw9rBkR1Tj423+DFwxdnAA+t+J3
	 MedTv2EJZLIVY2BlREpfcZJNxOA0kRnEfBPjB44Z6h90apa9lAU+G4c8OjqqrxIcKYqL8
	 xgjdJP5YAWnvmcPt2GS/yDFY2cu/9we/Z9Tlvv4DFrhiX1Cmescqe7HyVtN5ls3YLHJZB
	 KSBsEY11/RSri7N695+/dq/dlKHatCJawxnjSC4Zm4H+8CKnC40OqLIYawcGUOzjs7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797389189;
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
	bh=iYBc6cDgYiE7GKIRMZbe+f5Nrj4ylqieOj9FMcN4YGc=;
	b=2LAaf4GRpB/d4ii3pAGpmx0n8N8XacjD6S4oJyBiY2TuPkhDtFOPLpgfwRAbJIWbbVyR
	 mvotK1S1jOVRwcMfKxQyjDe6LdsrGAAPuTWoZjQB+QjHz5JAIPqk3Jj06c5OsG9v8qHPE
	 inVrbIOLerZhJ7K1fV2P9E6Pl+qanuQL2jfHb40Bo6ZIBj6jEgUc2pC/Cu8MauQs0pALy
	 CjKwYTKHDzuLUOvadc/iIfmRpOxMpfqzpldoyOxJayV7zG7HfVokCzpicu7OsksFdExLn
	 pyFSBCdh8P/R7WwR49BX0ZIRdKNzSN1dPLeGvJmbGbvgI0Jg4rV30sS3LH+13tuZ6zQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lj2bSGdS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A318606A33B;
	Wed, 16 Dec 2026 02:46:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A318606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lj2bSGdS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797389188; x=1828925188;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=iYBc6cDgYiE7GKIRMZbe+f5Nrj4ylqieOj9FMcN4YGc=;
  b=lj2bSGdSPH45ToAwwyIwLStAK0Ng/lgc0tmGk+TS5ko0vEXLC01LraVu
   Wt5KqtC3tHTnOYHvr1KeJCM2RBoW72kqWBMvyzSHJ/gBd6LbKhhfNHT66
   5aIsAcuT93+mVpO2fjoFFtkl7lMKPrKdWlod4rrlYLYxGAcIZq54XdHLS
   nwGALzr+cZ+5+qVT71mgwsnbF00Z9V1BQabek7znswA3a6jJk48V9FWAm
   5dljWOdXqEBxcO1MioqMakyEvb6cmOM5fBNo5LO4B4W4SqvU74dhfOyti
   axDr01wlVnpR4AnYd8UOKApB1o7gIiCte4KqIJs96QUz4O21GY3LuTcT9
   g==;
X-CSE-ConnectionGUID: qUbIAY8NT+ec3vZraWnYOg==
X-CSE-MsgGUID: sh8GC5MWRLGuvExJwy9unA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6484231"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6484231"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 18:46:27 -0800
X-CSE-ConnectionGUID: W7L4lAhdT7+ddtqA541rZw==
X-CSE-MsgGUID: L+AP5ZWYS+abbVFxhkvkfw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="19202022"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 18:46:26 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 18:46:25 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 18:46:25 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.33) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 18:46:23 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uye/vDBhvzYu/GgMjGY1bgEDZpAX/5ZYBKp/1203AN0GE5yobaY4FqvL+ZKkbs9tIUX+7Hrm7i8fBxWa6TDD3IOVVVyLP1P/jHIJknsKwqSUlOnl1kXEro2VzK4sTx7bKFxNpFR0hoAc1K1bYUI0N+c0PWZWyoHmDv/8tWpI5sOsE0B6UwXQTMP4EP8SeismBIVEn1jLLTtQa4tM7WRh48afUnU1BQLl/zAsnrmMwtsz0jbDUtEe4Oyq2ciEackk0O4LLNWoDk3w8sqQTjbxaidsozhfW33a15ibFNEo0ECqF1e5q4++qoa+pSQOPCUK/UcYHHzwL5I05A3XuGYdZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iYBc6cDgYiE7GKIRMZbe+f5Nrj4ylqieOj9FMcN4YGc=;
 b=LCfC+iuIsSHpfRFjZdtjVSjXkU2TMwRxIGyZ/7zXKodpd7PxWtKEovm9i4pIIelgQMVlI9c+SssNthknqeprRfajSp+v1HrGQd7jlWWZstrRw6fceRTDmIk4z2z6iYOtIJ0Ib57sw7nF0TV+h73O0zveKIxgxgeSZOoQXv+ax2RLrGtIEVIvJ82FmHpj5b15iYTITl1xYCauoKx5lUgNy7ElVlHmHLLYSVtCPthCenNq/ZJatixk206UbHTh/6N3JNqXTc3HFcv4UfSIgC2C3NNbPjd62FVMUQ3n3ZP2GHyhp5hxYw/1bGAJu1hau/o+nSkRnvLYP7Lg/NBR/hfwAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com (2603:10b6:a03:4e7::5)
 by BN7PR11MB270268.namprd11.prod.outlook.com (2603:10b6:406:8d::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Wed, 16 Dec
 2026 02:46:16 +0000
Received: from SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5]) by SJ0PR11MB7704.namprd11.prod.outlook.com
 ([fe80::a8b5:7722:c11b:63c5%6]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 02:46:16 +0000
From: "Xu, Even" <even.xu@intel.com>
To: Emfox Zhou <emfox@debian.org>, "Sun, Xinpeng" <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
CC: "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v7 1/2] HID: intel-thc-hid: intel-thc: restore PRD table
 capacity
Thread-Topic: [PATCH v7 1/2] HID: intel-thc-hid: intel-thc: restore PRD table
 capacity
Thread-Index: AQHddoIiRzJ8OjTnAkOYXPmY/TW9vbdfF+SQ
Date: Wed, 16 Dec 2026 02:46:15 +0000
Message-ID: <SJ0PR11MB7704C8F0B41DEDD734755CEDF45E2@SJ0PR11MB7704.namprd11.prod.outlook.com>
References: <20261117105427.319242-1-emfox@debian.org>
 <20261117105427.319242-2-emfox@debian.org>
In-Reply-To: <20261117105427.319242-2-emfox@debian.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB7704:EE_|BN7PR11MB270268:EE_
x-ms-office365-filtering-correlation-id: 56259092-c993-445f-dfb2-08df5b1ec144
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|11063799006|5023799004|4143699003|56012099006|6133799003|261009223027099003|38070700021|22082099003|18002099003|261022105027099003|261022075727099003|261102123227099003|261021121427099003|261021123027099003|261028144727099003|261026140227099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info: wyuunXXlme3049BiLDu6QrgzHwBg8Pf8pNXdrQMQW3FUqZLg8WdmXhcXFl3aXlpY3AO3lVHX83q9x9y9Fg2Nt9yPsMGl2hmELTAVnmq4D6bGKPMpE5Lr5fuqCPm47rFqNG7buf4MaKEbTnuRkKvchJBpcs9QOsgiNlthAhdxTjheOMArp3NJVGLVxze35us/u/hJe5zgKpyakM242Yvo359FSYJmPSLa+gcfsNVAluc5h3lXeERpz23qncliTdxg5YyE3wqOfU69mP5vAvc63KSAm1xu2gIutDD2J4XELkA504zRjVXys3cfe9jNO/A4fR9xhYFd296nsyJD89pYyijWUUMa+QPcqXfDeQlYihBC8qbHnJ5t5QP2yDHpiy/vGdUBPALRJIH1OJhMmh4Cr0GnYp2DzMmbDunCfOaH0Z4qlz1ZyKdswgjqNdEu2RQVT63YR5JgiP6Fc8pjWNqCqEtzYo0u+q2cWONReU949wPMsP5rH/L+6oyAklnr7WXyqBv241TkGtfi2OdNPct+UpZrY51kYPKtHurPwY16tYOfbMoacSUCBX7S1W94PRoocBTA18/edm9CzlscaiFPt3Jw/2H3uWzq4qQFNF4BebIEggtC17omKFoEIcpaIf3BaDrxS7KcFBVbT2fLqyFp1Nngjvt60SUF8XFj4wiq5pLHWprsek8D1CYG1WGfwHttFXNaettQjMZBNlxzdh7leMY+qkMJGEacrNADmsmQZm0=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB7704.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(5023799004)(4143699003)(56012099006)(6133799003)(261009223027099003)(38070700021)(22082099003)(18002099003)(261022105027099003)(261022075727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261028144727099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?1KzwDy9h1g41dG5Tpahv1qQFLxOeRKMAN7ooCsAswy/xV8ocJHS3WzA9o+Zm?=
 =?us-ascii?Q?6EEWtV8L9iEzXLmNY7azfBNGqWO3HD3FTUjdBZpFbHKvftqFVy+gt/FLhF8U?=
 =?us-ascii?Q?oVXdPVg7XeLxdd21IJMaFGDtfGpUj4Rmat35zkVuZDVSVBB4CWNYCcsoINOL?=
 =?us-ascii?Q?7U4NGKu4G3EmFDHbhbllhNoKLFDLjat1zWoskWGJIr9EkMxLTbo1t3iakhJp?=
 =?us-ascii?Q?SD0MzPFIzLHRf4oTYObWU3+k5xYyzVDTmxKNmTXluNmZkoABtSg71v/Ssdwp?=
 =?us-ascii?Q?YMHkAHKRNHDMWG1x3RB9eNzrFBfpYB97xMz8oETpnzAW9kl+TmcSRvL6dq70?=
 =?us-ascii?Q?CCdDvOH67eLpWrLaUJ4MqXYIfXoNrVIWRQ0Gh/c9htqMeStPlf9Rz39Pab4a?=
 =?us-ascii?Q?39UNM272V55qmtBIEO5mBK6x1cvIL+QpNUacGY//QmJwhDHoI7vw5NIpF5ho?=
 =?us-ascii?Q?z9UTRcJ93oicKIZhkaS4t/vnRHdfyKRwpNsNKc6V7vXUo9WZGFfUwbysWstU?=
 =?us-ascii?Q?68PrI0BoFZqRxruecbV9HN9vYJHbkw7FwLEfkwL9JwLVjWTZnsyUeEyrvRKc?=
 =?us-ascii?Q?Vg/X9wkeumfi0EaSyFwCrpW3/gy1pjntAD60b40jhcWmFpluWdR7+nTALhU8?=
 =?us-ascii?Q?Tnsx9QmrqPJc1ozg/mrJ24PhZ9tLxQyfvRYd9zlCKos8BeD/LSPI2eLf2VG8?=
 =?us-ascii?Q?zgbKZt7VQD3FBHeDcA3c5cMCCCpk7WyrT6KJ30pQ08xJu0hH+jwqsgNS7km0?=
 =?us-ascii?Q?NTFpGOJUWzVukg/Wn+J3pMzmrVNlzkxnZppdVQ++3BESRXOy1caGVF4uq82M?=
 =?us-ascii?Q?keLjTgQfDbx+vyU226GFyOTb28TwH9VP8YgNHI8POTJizAhCFWYy1D5WZvQ7?=
 =?us-ascii?Q?jfEd6GOfUFcrYzWUWJTguw+LGUG+VU1LN+LIbNem99Y4FZYlGrx/n2UJ4gkO?=
 =?us-ascii?Q?Th61NXc4wo/TvtHPoJ1pQ72PWRxsJPc04puTh4yaQTPc764GnrfrGDDTEG4h?=
 =?us-ascii?Q?fYldHwyCcy+zkTfNDVjXzAB88nKjTCFKyN21AwRXJdnz1yVFc78IPq/C+CWJ?=
 =?us-ascii?Q?IS2gc/rKS4XtmtvnWWjT0q618/uryaqbp8/tKXOB9O3TbhZYIzaaq5CKj9YI?=
 =?us-ascii?Q?62pQ6ZnTGNXvDQvFyeGfXCEa1GlCMhdM2bm0/pEIX8Rb3zmh78dF6LRHAWUe?=
 =?us-ascii?Q?vuHKLFvSJS4lBoWh8iG6sIkjtNoGtI4S21a2flEw8JpPpT+GnBowYyihpEYc?=
 =?us-ascii?Q?ROd8dwTQO0hTxsknF7pr5ugrXy1sMXqTFQh1elc0lrovXiIUDMkyIICo4jRS?=
 =?us-ascii?Q?m41pLcKM/g00/ybnsIWrPLaKIAt+05HdTVBJMKECMi5Iiz0AeGeoVuGIwk9U?=
 =?us-ascii?Q?BZgRN5818e9mla223Bmi0erHXfhqz3NxO+aSVAP9ZiiiqGm4dQ7I/Acxsc3e?=
 =?us-ascii?Q?k3uCUO8Npdztg+SABwTthw9InWmjz4wPxFmCBoJ6yOQRqbBuDjXyn69qf+45?=
 =?us-ascii?Q?98dEzCsLGcpuZpf6ebf8T3rWakMW/YR7eYLMGGtuz8eJggK21h45yCqbQOFX?=
 =?us-ascii?Q?ZAkANyGdQBXs4C8OVvcuUMOWClHg/HPvvjJj4gz5+Ys0Sp5ynJPo/0dmlxxG?=
 =?us-ascii?Q?aD0RZNNc7VOohu1K8OkrZDo0nNCSmHs5alT5tbX/AKdBuEBxgXSGnBEZlFdn?=
 =?us-ascii?Q?DNvdCcfnC14/WfgMXviTVMUIX4lya4+a2FtA07OTXHezvB0k?=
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
X-Exchange-RoutingPolicyChecked: lCl25oQS8eMjZZ4K1u6VHj5cKTYDi/wDCC/PZ1XPyy+V9h4B5TlY5LsITzdVNwbXiomKHAXAkfXJvVLOVpIQlyCXTr4YKEFgL6oaDe9mD5Sik7sXyv/MverJECXii3wquV6Z/ZesLsAXSY1eAwdK0HDCrStblmsRZRfk3MtMguwKMOKof6Pfw6gKYXkl9VXZz2RF9rO05HFeuQFNF4vuCkYQATJpR1AtnAekzQBxD8dtHMv3KXFkggTFDXuktf4SWGB1pU4lFerg2311mEY3ZPtlXWuc/hbOXSsd99uObPM3EKdQ7AKVU6LIgMBTKNna8SbKbfFlti+28OYNreUAZg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB7704.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 56259092-c993-445f-dfb2-08df5b1ec144
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 02:46:15.9449
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ckEbaaBBb1eeh//u4FlW9qq3ExS6ym2COEgqopdLltzYT/KucFOATl/WN+h6qtAJ39TaCil5sO6qPSx49bWWPQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PR11MB270268
X-OriginatorOrg: intel.com



> -----Original Message-----
> From: Emfox Zhou <emfox@debian.org>
> Sent: Tuesday, November 17, 2026 6:54 PM
> To: Xu, Even <even.xu@intel.com>; Sun, Xinpeng <xinpeng.sun@intel.com>; J=
iri
> Kosina <jikos@kernel.org>; Benjamin Tissoires <bentiss@kernel.org>
> Cc: linux-input@vger.kernel.org; linux-kernel@vger.kernel.org
> Subject: [PATCH v7 1/2] HID: intel-thc-hid: intel-thc: restore PRD table =
capacity
>=20
> The controller writes the frame length into the PRD entry it filled and m=
arks the
> end of the frame there; only a read puts the capacity back.
> thc_reset_dma_settings() rewinds the read pointers but not those lengths,=
 and
> stops the engines: a frame still queued when it runs is dropped, the next=
 frame
> that does not fit runs past the end of its entry, and the controller repo=
rts a buffer
> overrun, a transfer error that leads back into the same reset with the ta=
ble still
> short.
>=20
> Rebuild a table before the engine that reads it is started: on probe, res=
ume and
> the RxDMA reset, on the SWDMA start once that engine is idle, and where a=
n
> SWDMA round trip restarts the receive engine.
>=20
> A drain in the threaded handler reads a table without the bus lock. The r=
ebuild,
> the arming, and every path that stops an engine or moves its pointers run=
 without
> that lock as well, so a drain can land in the middle of any of them and r=
ead an
> entry of a ring that was already rewound. Give the tables a mutex taken b=
y all of
> them, inside the bus lock where the caller holds it; no path takes the tw=
o in the
> other order.
>=20
> The rewind leaves the read pointer at the start and the write pointer whe=
re the
> last frame left it, so the ring reads as non-empty while the engine is st=
opped and
> a drain would take an entry that was never written.
> Record whether an engine runs, and read the ring only while it is set: th=
e flag is
> published under that same lock, after the control register is read back, =
so a drain
> sees either a stopped engine or an armed one.
>=20
> thc_dma_read() clears *read_len when it takes nothing, because callers re=
ad that
> even when the read succeeds, and thc_copy_sgls_to_prd() returns early for=
 a
> channel whose tables are gone.

According to your patch, I refined your commit message as blow:

HID: intel-thc-hid: intel-thc: Restore PRD tables after DMA reset

The controller updates receive PRD entries with the actual frame
length and marks the last entry of each frame. The driver restores the
entries to their original capacity after reading the frame.

A DMA reset rewinds the ring pointers without restoring the PRD
entries. If a queued frame was not read, its entries remain shortened.
A later frame may then exceed the available capacity, causing a buffer
overrun and another DMA reset. Since the reset leaves the entries
unchanged, the error can repeat.

Rebuild the receive PRD tables before restarting DMA so that each
entry again describes the full buffer capacity.

Specifically, rebuild the RxDMA tables during DMA configuration and
when an SWDMA transfer completes. Before starting SWDMA, wait for that
engine to stop and rebuild its table as well. Skip disabled channels
and channels whose tables have been released.

The threaded interrupt handler can read the ring while the tables or
DMA pointers are being reset. Add a PRD mutex to protect ring reads
against table rebuilds, engine start and stop, pointer resets and
buffer release. When both locks are held, take the PRD mutex inside
the bus lock.

After a pointer reset, the ring can appear non-empty even though no
new frame has been written. Track whether each read engine has been
armed and only allow ring reads while that state is set. Update and
check the state under the PRD mutex, and read back the control
register before publishing it.

Please double check if they are suitable.
>=20
> Fixes: a688404b2e20 ("HID: intel-thc-hid: intel-thc: Add THC DMA interfac=
es")
> Signed-off-by: Emfox Zhou <emfox@debian.org>
> ---
>  .../intel-thc-hid/intel-thc/intel-thc-dma.c   | 89 ++++++++++++++++++-
>  .../intel-thc-hid/intel-thc/intel-thc-dma.h   |  8 ++
>  2 files changed, 93 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c b/driver=
s/hid/intel-
> thc-hid/intel-thc/intel-thc-dma.c
> index c80ef8c20..944db6150 100644
> --- a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c
> +++ b/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c
> @@ -30,10 +30,20 @@ static void dma_set_start_bit(struct thc_device *dev,
>  			      struct thc_dma_configuration *dma_config)  {
>  	u32 ctrl, mask, mbits, data, offset;
> +	bool reads_ring;
>=20
>  	if (!dma_config->is_enabled)
>  		return;
>=20
> +	/*
> +	 * Arm and publish under the lock the read path takes: a ring that was
> +	 * just rewound still reads as non-empty, so a reader in between would
> +	 * copy an entry the engine never wrote. TxDMA reads no ring.
> +	 */
> +	reads_ring =3D dma_config->dma_channel !=3D THC_TXDMA;

Could you use a reasonable name? Such as is_rx,  need_prd_update ...... to =
let code readable.=20

> +	if (reads_ring)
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
> +	if (reads_ring) {
> +		/*
> +		 * The mutex orders the flag, not the write to the device:
> +		 * read the register back so the arming lands first.
> +		 */
> +		regmap_read(dev->thc_regmap, dma_config->dma_cntrl, &ctrl);
> +
> +		WRITE_ONCE(dma_config->is_started, true);
> +		mutex_unlock(&dev->dma_ctx->prd_lock);
> +	}
>  }
>=20
>  static void dma_set_prd_control(struct thc_device *dev, u8 entry_count, =
u8
> cb_depth, @@ -211,12 +232,27 @@ static void thc_copy_sgls_to_prd(struct
> thc_device *dev,  {
>  	unsigned int i;
>=20
> +	guard(mutex)(&dev->dma_ctx->prd_lock);
> +
> +	if (!config->is_enabled || !config->prd_tbls)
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

Does these PRD update need protected?

> +}
> +
>  static int setup_dma_buffers(struct thc_device *dev,
>  			     struct thc_dma_configuration *config,
>  			     enum dma_data_direction dir)
> @@ -266,6 +302,15 @@ static int setup_dma_buffers(struct thc_device *dev,
>=20
>  static void thc_reset_dma_settings(struct thc_device *dev)  {
> +	struct thc_dma_context *dma_ctx =3D dev->dma_ctx;
> +	int chan;
> +
> +	guard(mutex)(&dma_ctx->prd_lock);
> +
> +	/* The rewind below discards the queue, so no read may start. */
> +	for (chan =3D 0; chan < MAX_THC_DMA_CHANNEL; chan++)
> +		WRITE_ONCE(dma_ctx->dma_config[chan].is_started, false);

Here update all channels, any impact to TX channel?

> +
>  	/* Stop all DMA channels and reset DMA read pointers */
>  	regmap_write_bits(dev->thc_regmap,
> THC_M_PRT_READ_DMA_CNTRL_1_OFFSET,
>  			  THC_M_PRT_READ_DMA_CNTRL_START, 0); @@ -
> 327,6 +372,7 @@ struct thc_dma_context *thc_dma_init(struct thc_device
> *dev)
>  		return NULL;
>=20
>  	dev->dma_ctx =3D dma_ctx;
> +	mutex_init(&dma_ctx->prd_lock);
>=20
>  	dma_ctx->dma_config[THC_RXDMA1].dma_channel =3D THC_RXDMA1;
>  	dma_ctx->dma_config[THC_RXDMA2].dma_channel =3D THC_RXDMA2;
> @@ -441,6 +487,8 @@ void thc_dma_release(struct thc_device *dev)  {
>  	int chan;
>=20
> +	guard(mutex)(&dev->dma_ctx->prd_lock);
> +
>  	for (chan =3D 0; chan < MAX_THC_DMA_CHANNEL; chan++)
>  		release_dma_buffers(dev, &dev->dma_ctx-
> >dma_config[chan]);  } @@ -484,13 +532,15 @@ int thc_dma_configure(struct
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
> @@ -519,7 +569,10 @@ void thc_dma_unconfigure(struct thc_device *dev)  {
>  	int chan;
>=20
> +	guard(mutex)(&dev->dma_ctx->prd_lock);
> +
>  	for (chan =3D 0; chan < MAX_THC_DMA_CHANNEL; chan++) {
> +		WRITE_ONCE(dev->dma_ctx->dma_config[chan].is_started,
> false);
>  		dma_set_prd_base_addr(dev, 0, &dev->dma_ctx-
> >dma_config[chan]);
>  		dma_clear_prd_control(dev, &dev->dma_ctx-
> >dma_config[chan]);
>  	}
> @@ -541,7 +594,13 @@ static int thc_wait_for_dma_pause(struct thc_device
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
> +		WRITE_ONCE(dev->dma_ctx->dma_config[channel].is_started,
> false);
> +		regmap_write_bits(dev->thc_regmap, ctrl_reg,
> +				  THC_M_PRT_READ_DMA_CNTRL_START, 0);
> +	}
>=20
>  	sts_reg =3D (channel =3D=3D THC_RXDMA1) ?
> THC_M_PRT_READ_DMA_INT_STS_1_OFFSET :
>  			((channel =3D=3D THC_RXDMA2) ?
> THC_M_PRT_READ_DMA_INT_STS_2_OFFSET :
> @@ -685,6 +744,21 @@ static int thc_dma_read(struct thc_device *dev,
>  	u8 read_ptr, write_ptr, prd_table_index;
>  	int status;
>=20
> +	/* The caller may look at this when nothing was read. */
> +	*read_len =3D 0;
> +
> +	guard(mutex)(&dev->dma_ctx->prd_lock);
> +
> +	/*
> +	 * Nothing in the ring is ours until the engine is started: after a
> +	 * reset the pointers alone say nothing about what was written.
> +	 */
> +	if (!READ_ONCE(read_config->is_started)) {
> +		if (read_finished)
> +			*read_finished =3D 1;
> +		return 0;
> +	}
> +
>  	if (!is_dma_buf_empty(dev, read_config, &read_ptr, &write_ptr)) {
>  		prd_table_index =3D write_ptr & THC_POINTER_MASK;
>=20
> @@ -765,11 +839,16 @@ static int thc_swdma_read_start(struct thc_device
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
> @@ -854,6 +933,8 @@ static int thc_swdma_read_completion(struct thc_devic=
e
> *dev)
>=20
>  	thc_reset_dma_settings(dev);
>=20
> +	thc_rebuild_rx_prd(dev);
> +
>  	dma_set_start_bit(dev, &dev->dma_ctx->dma_config[THC_RXDMA2]);
>=20
>  	ret =3D thc_interrupt_quiesce(dev, false); diff --git a/drivers/hid/int=
el-thc-
> hid/intel-thc/intel-thc-dma.h b/drivers/hid/intel-thc-hid/intel-thc/intel=
-thc-
> dma.h
> index 715423453..d05d16ea1 100644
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
> @@ -89,6 +90,7 @@ struct thc_prd_table {
>   * @dma_channel: DMA channel for current DMA configuration
>   * @prd_tbls_dma_handle: DMA buffer handle
>   * @dir: Direction of DMA for this config
> + * @is_started: The engine is running, so the ring may be read
>   * @prd_tbls: PRD tables for current DMA
>   * @sgls: Array of pointers to scatter-gather lists
>   * @sgls_nent_pages: Number of pages per scatter-gather list @@ -105,6 +=
107,7
> @@ struct thc_dma_configuration {
>  	dma_addr_t prd_tbls_dma_handle;
>  	enum dma_data_direction dir;
>  	bool is_enabled;
> +	bool is_started;

Form above code change, I prefer to use an enum dma_state to replace is_ena=
ble instead of adding is_started.
Such as:
enum dma_state {
    THC_DMA_NONE =3D 0,
    THC_DMA_ENABLED,
    THC_DMA_STARTED,
};

>=20
>  	struct thc_prd_table *prd_tbls;
>  	struct scatterlist *sgls[PRD_TABLES_NUM]; @@ -123,6 +126,8 @@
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
> @@ -132,6 +137,9 @@ struct thc_dma_context {
>  	struct thc_dma_configuration dma_config[MAX_THC_DMA_CHANNEL];
>  	u8 use_write_interrupts;
>=20
> +	/* Taken inside the bus lock, never the other way round. */
> +	struct mutex prd_lock;
> +
>  	bool rx_max_size_en;
>  	bool rx_int_delay_en;
>  };

This patch fixes a corner case bug, just wondering do you meet this issue o=
n real device?

Thanks!
