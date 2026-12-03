Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796285826;
	b=bwzMk5fI+iRJo8i7VdjyU5gTmuaxy/po1VUDDFjTqIAOe7yogRwLFX7Z41w/XN+5lITc
	 p9G/7kfTpEhdGZ4W/WeUmTxM1ELpQ44D0UWxytvstwYruQBvoJm4JArUzat4kbQAOvENZ
	 DvxLBnDCx/g63WLxe+0loiKzoNtLXiU0iy0I4WBU/Yw7y70XOk9B5Pl7+x+v7lrWWnP1g
	 rDfaHC8dyy66c1lxp2RSAJqjzBTLVLKjDsIfxrLP3Ifhw8PMHNuj+b6gF1kgFI3O1QpIN
	 0x35A1twfH9ZwfqhnkZOAdgM4QF4ZSYDpZdArqcaNglUo0p3nLFsOBIpAzYo4CLsYaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285826;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=XzYOq+fkr6c0CKMB1lYa+dRd3fytc1w6lGF7uvienk8=;
	b=cG/4OYcojIhlDdr+4xXVuKBtnBsbKDeJ4Qd6tNZCHgeT/7/G3J3tjDtt/BVPjbr7onUn
	 BjP/azDiLLpP16KKfnWgZYnlyxv1IdUBI0L9G7yYBRgw4xIaBtYZSyA18iq6QTSVJ/PAz
	 9KjpCC2uNy/3706Ggl39aw8PgrzDfwlWuQmjk0eahTyyQyKU6syc16t2LghyS7P3gEHDm
	 e+pQlPOVPKT6KkH1KiBMOf2MgLcFbQJF0XLJNdBbIGEsB9oTZO/1dp175Ya/+mK1Ryq4+
	 ldFJ1vL5nHotQscraYQLdW0+WPV4sSwfgZX2u1kK+nm8q/AoVO4nULT8l8go8AX0D1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mNUmuTCz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB611606A334;
	Thu,  3 Dec 2026 08:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB611606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mNUmuTCz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796285825; x=1827821825;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=XzYOq+fkr6c0CKMB1lYa+dRd3fytc1w6lGF7uvienk8=;
  b=mNUmuTCzngeK0Z+kXb1dqoYVXxD+dtDuMoVL9JOqeo8yMjPWVU4cBs1c
   7q+tJCMLEZxoCLV4R3thsE5yiz428EgGE0yevuLPm6l/YqWccuc6xp3TT
   9tM01UHCTa2k/xgNHNEBbXiISF7iAkCYNy25Zv37vjEHDCzxjyYIslmPc
   gb6BKw4mo9X6LhHj0oeH6Z8kcbqyd0Iya9wS+VPHGuQZOyIeRbigVCeAN
   hCYhvW+POwmpunZ82Fao8EboM/okwFEeF/z2UFqiVVnP76U0NdwceyXP6
   e6U+blzHxbWgbCiaoysyJjn+CalUkz2W1jY2KkNg0KNYUp9wuPZIiAW5O
   w==;
X-CSE-ConnectionGUID: WiiT02qXTDuxKogmANtjmg==
X-CSE-MsgGUID: gIQr33MCQbOI7yLDUSw4zw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5147964"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5147964"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 00:17:03 -0800
X-CSE-ConnectionGUID: Opr63Ny1QvCmvpcLXQDC2g==
X-CSE-MsgGUID: KAipE8OQQBSTizw3DNfcAw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13887966"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 00:17:03 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 00:17:02 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 00:17:02 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.43) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 00:17:02 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gSYsoxgTJJ2SwuvaVK9fa3oBzseuT1i1w1VA3WmTjB3/L/qvBbJFnPBjdHUb5ICjGSLeho02jHUwtjRzEo16iQpwljZybSDTkTpP1711u1vdTOD4+3OvsSCuYqB6o8GTk5bFzSsY9eZWngGLMoeNTUmZRc8RMZQ75w9cXdWXCS9Z3j1gtlMx/zM3SZ5rTq0q21azd6DoG1CQswvk9aYnzEWHQPJsogdhjmokBf5bahp/DFk/2OYi12bOJ6T/dnvYWprflEAbNNSsTPlwpVCUjO1WWzjKY+MEAON8TLn3a6St7DlKdVmt8QN9HMebJQTuNKrlYa807LmbDPQl3zb9dQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XzYOq+fkr6c0CKMB1lYa+dRd3fytc1w6lGF7uvienk8=;
 b=uv1JmWOOlN7Q3qHe5mD9lymC8IkqJq8mNC+w+mH2E/q0jGxpfwvy7Is8dkbJULKzkaM2ihH8xAY31E1UhoN6cHJ0Ni/Cj8S9sXFwbO2/EnC1ceO1LcWRi7fcEucX4Mm4JCmsANw13gW4jFK8YR/T6AnESLqYqxlRSk7Ruu3Rv/jbYyFmQTgCTHv+zF70/SkdygjWsoQG3pPnZUoTQfd4jVcaDc2/ZnvzMT13wTaneWT1tlgESySxWwcvh9E1eIUGI6DYUxl1fcd5wZ1OnRTh2wAE1mjRh5kJArfNZhBh5hzIPVqA5gN9NPyuSRXvBo/qe9w7Fbs/Mif/dQIP2uk31w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by DS6PR11MB701697.namprd11.prod.outlook.com (2603:10b6:8:4c6::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 08:16:59 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%2]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 08:16:59 +0000
Message-ID: <4c6e8177-bd68-4ee9-8554-abacf1e2039f@intel.com>
Date: Thu, 3 Dec 2026 10:16:51 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC v3 10/13] mmc: sdhci-at550: add SiRF AT550
 programmed-I/O host driver
To: <yogo.0917.sabu@gmail.com>, <linux-arm-kernel@lists.infradead.org>,
	<devicetree@vger.kernel.org>
CC: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, "Radu
 Rendec" <radu@rendec.net>, Daniel Lezcano <daniel.lezcano@kernel.org>,
	"Dmitry Torokhov" <dmitry.torokhov@gmail.com>, Ulf Hansson <ulfh@kernel.org>,
	"Jonathan Corbet" <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Russell King <linux@armlinux.org.uk>,
	Arnd Bergmann <arnd@arndb.de>, Alexandre Belloni
	<alexandre.belloni@bootlin.com>, "Linus Walleij" <linusw@kernel.org>, Drew
 Fustini <fustini@kernel.org>, =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?=
	<u.kleine-koenig@baylibre.com>, <linux-kernel@vger.kernel.org>,
	<linux-input@vger.kernel.org>, <linux-mmc@vger.kernel.org>,
	<linux-doc@vger.kernel.org>, <soc@lists.linux.dev>
References: <20261127-at550-rfc-v1-v3-0-f2221008912b@gmail.com>
 <20261127-at550-rfc-v1-v3-10-f2221008912b@gmail.com>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <20261127-at550-rfc-v1-v3-10-f2221008912b@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DUZPR01CA0156.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bd::19) To IA1PR11MB7198.namprd11.prod.outlook.com
 (2603:10b6:208:419::15)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|DS6PR11MB701697:EE_
X-MS-Office365-Filtering-Correlation-Id: fbb9593c-dfd6-488b-73ed-08df5115cd69
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|4143699003|6133799003|22082099003|18002099003|3023799007|11063799006|10067099003|56012099006|261026121527099003|261028144727099003|261026140227099003|261022075727099003|261102123227099003|261021121427099003|261009223027099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: RIsTlnKmZlg+m7rrhg6P9m2qqDJE9sxKWsk3ZfFF5drK/X4CsF1VRrWiLy+dTSfBrCcd7gWFsnMzIha9/q/j3qJaCryNHMW/jWaVnum1M+CL6wfmuc6MoIC2/9g/vUQKnkWKaqU2kuzbgiZoq+F7xZRfJeyhdGOdXI0Ptl9K1zGC3kBvArVBxgvj6XzwxKj483GgpeovfY9fLyNzFN4iLFy41v5Joqks3iITYZSaZoEeeLy4IiTctjH/bTGFBlWj8/yWrLM54IUuqupP8LYqAn+Oqfgy88yukFskFHql/4liH/HNOoQqGkCxYPT/aE0GDWfASyjO5EaTh2kpRsP7+if05lDQ0oIG+ajDYeC0+Z64RJUlentGQ8Whaty0eWFZXo29SaoMa2ngPUB+5pAp9b0GkkNJhZUCOE9NXKhNoRh8llX6fOB1bgVtp42Wgb6rx4ChX/6rPlebVPLnzfxKKTMR6LWLtNOPEajAmwJp1Xo46niX/+9JlODP6uzCrnfAP8myWue3bwhbPMmhpVUcehVyj+8d8TqlGwkYJlbsj67P8UwCRNp767vgQLPs8Socm2vx4S69hbB07VrsxvYt7hsQTwtYvA81qNvM6A30W5dQwTIUPbQKyEcUymtB+O73dDbNQgg2KtRNzkfpZdRs4shLQkORQJK9lqCJtL/0GF4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(4143699003)(6133799003)(22082099003)(18002099003)(3023799007)(11063799006)(10067099003)(56012099006)(261026121527099003)(261028144727099003)(261026140227099003)(261022075727099003)(261102123227099003)(261021121427099003)(261009223027099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?K2N5d1l1QnlKMVFKbU5oUmJSRE1ZVUVjZWlhSHJqTHJGZHhBNnpHOTM0ZDNT?=
 =?utf-8?B?SSt3d2dGL3pIUmxja09VQjJxc0xQblJrVDhoWEJsM2NEQkNCYXhhYTRzNE4r?=
 =?utf-8?B?WTJhTlVRQytmTWlxRGVFSVpzNFNRWjdUMWN2bDBERzFZZEFlcXMrT1ArSHRo?=
 =?utf-8?B?blpLY0E4QWQ3MWM2alMxdGNCL01zTkJTNWUxV0hnRnh1bUdHTitncWkxT1FI?=
 =?utf-8?B?dkcxYWJxNWg2TSs5aUNtS2RjMXowU3NrVFNsY3duaDZWelI5L2ZSWjB6Sk5G?=
 =?utf-8?B?eEYyOTlNL2lYNEkrdk5heXRXK3J3a3EwdThwT0JzWGlwQUZseWdIUHhxWTNt?=
 =?utf-8?B?TnByTzVMNXhkQlhaQU11aVlvMVFoeVFvaHRMQmFPNmxBSjAwMmE0Qm5TTnpU?=
 =?utf-8?B?NkQxY3lHMmZFWmZZenRLR0RtdHpOZlVoTGhWOVd3OXdobkg3QU9uOHRDcERy?=
 =?utf-8?B?VjAzTHhHcHlCUENIL05GNFRaOHdEbnJVVEJkck4yN3lEeWlETWRXUjFUdmtl?=
 =?utf-8?B?Q2RkOGVrdTZDYkRRbFpmZ25ZangyVkJ4Z2d2Y05KdjBKOFFMZFFTdVMyK0N2?=
 =?utf-8?B?ZGc3TnFqTkJ4cVRyaWIrSHYvbmtrUVZEMENZeEZobWkwcFgyenhNd3l5N2dh?=
 =?utf-8?B?OWl0Ky9vN2Q5WHUrTk9nL1NiYStuNHF1S1VGM3R3dHFIMlp4b29FbnZjbHlD?=
 =?utf-8?B?aUd0QU1rYTF0b0tPaGFWMkxPY1BzcVRuZWNYbytDRi9OS25hY0hmZFZWV20x?=
 =?utf-8?B?WEoyQ2d2aGZGU1BCTTRhRkZxeER0UUFRdFpkaW9PZEpMbHNyTU1BbHZoOVly?=
 =?utf-8?B?cHFURHdkUmNDa2xrRUVuYVBmdHVKekFxMFRnaTVXQ1VEN1FKaUdidlhyK0p6?=
 =?utf-8?B?bXZXVWVwbnVOUnpFNTVycC82V21CYW5zZXY5cmhSajRxMGc4QmYyMGRvQlQ2?=
 =?utf-8?B?ZFFwZ0ZLSHhQY1lRS1YvY3YyK3ZWeGZKR2IvZmlCeGp6WjlwSGN4VGZOMlpG?=
 =?utf-8?B?QmVaOTYxaGZNVWd6RVpWdmFvU0J3cnBFaWJ4VGNGRldvWmpTS205Nnl4T1NM?=
 =?utf-8?B?WHFQS3IwS3BXOGE3Wk53U0FIVlR0YWE3ZGZreTRvQmZvQUk1MkR6dEZ5aWlw?=
 =?utf-8?B?N1VibldnVU9HeS9vUEQxbWdqTmlaRDRTWXRCaXpDc2VzVDlKTXgvdUZKSmpp?=
 =?utf-8?B?QkdQb0tPZlJsTEppTVJnQW1FdXlqaEpueTloTEU2YWZxRElPWE1BbVQxRG5H?=
 =?utf-8?B?UHlzN1pwcjdwWm0zZDRCSGJPaHIzOExiSW96c1hiL2MzZWF5TS9MRnRqOUtO?=
 =?utf-8?B?aHBMeGc1ajB4YzZQVXVjUlJVMUpuOG9CeEc2YXBNbFJuWHk0dTUwaGRNNW5E?=
 =?utf-8?B?OFYzV2JMRTVRSERQV2wyMjc2TDFnaXc2UjE0TURJbFR3S0ZZbUhYSElRRWtx?=
 =?utf-8?B?Q0ZqeC9jSlFlVm9WNGxGY3V5aThuSmdwbVF1bnprd2MvWGdGQ2h2dnZvUkVB?=
 =?utf-8?B?VFFpdjg2RFJzWENHZEV0MkNCdFFNcFIwVVhHT3kyaktsdEdPblJucmhxS0Ra?=
 =?utf-8?B?eCtEK2lVL2d0R01FMDJyd0UxTVF2SUVLTjVYZklDRHhHMk8va1FCY2tWbThH?=
 =?utf-8?B?NzI1Y215YjdpaUwxMTZvRFU1L1h5ZlF5QjBKcGx5dHNNR3I3ejFnOTBOM080?=
 =?utf-8?B?MC8rQnkvdEdOa1cwV3NLRkhmS2REb1J6MUNhYU5LckVIRkFmVHJRb09DM3VR?=
 =?utf-8?B?a09LSUx5QUJQQjluZG5QNWlXaXpUUUQzVU1pOEZpY3NXby93OG5XcVhjNlBs?=
 =?utf-8?B?dTFScXg1bGRsbWJ5VldGNFZ1YTdqbUttLzU4RTVHUEdHRFVGTWVOTFBnYmJz?=
 =?utf-8?B?TytPWDZBeVVWSlZ0RDdlVjhFT05XVTNTVldDTmVCdlE0bkU3WjNqeGdWVUhp?=
 =?utf-8?B?NDJlS09tNlFYcDZhK2U3bFVRUCsyNlJuaDJ1WFEwRXFHYTlvM2lQVzI2b3ZR?=
 =?utf-8?B?NVRoK3M3SjhXTGlVL2YxbVMweURtRjJmMXk3M0VRYWRmWXkvczdGdFhGUUFz?=
 =?utf-8?B?QkkvSzZmSEI0a1hBWlZtdEtCeEVCQzFzbjBPejVxUFVQSXgyc1NtRVdQUlBR?=
 =?utf-8?B?MjNjdWxHZm4vcFlrNEFobCtmYUxnQUlvQTFDY2tNd3ZZdkY2Zi9mVEJyaGNj?=
 =?utf-8?B?NEp1Um9jZUh4NUphNUlWNERCcFBiWmVKU080ZTZrK01HTmFLMkRYK0NraFpl?=
 =?utf-8?B?UE9xOFcxZXREdi9qU3ZDK01EREx4SXd0MjVkQ3BEaXp4UzhkcU13cnFqUlQr?=
 =?utf-8?B?MG5RWGNBRFBMaGluU2ZNMG5hRnhRd2NOSVFBRHFZbGlyd29yQitjZWhQY0Vr?=
 =?utf-8?Q?RP/961C6Oiy2p/qQ=3D?=
X-Exchange-RoutingPolicyChecked: Y7+zIPi05IlKxLCXp7Z+WWfkHDFcKT01jcOcnpujqGkY7H6t3+vkN54AwPDtod6VNM6Mj77Q/FezA22tJOAZq0y4W6z3+0xGTtSIA3DrgOEf6EBQd95M9dAYxtUF4pQNCLKydKJtQHC7az+JX6pYtn6ryrnjep/uE6SPKmtQXyHgNxr20eog1WjTsZ1VUGhy12Ir0rIgosa/ND/QS/mjMoDRKzRcUb+bmGaSLhSi3S8yk2tiWMURwPB6XCGNo4ziTzvfVUPx+9XrnksTwNLm7WWbMCyEZZUwgoXol6N7yTR4zlZfHA7TRL0wTwEseA7OxQoGc1FC57yqvHe3eaFLsA==
X-MS-Exchange-CrossTenant-Network-Message-Id: fbb9593c-dfd6-488b-73ed-08df5115cd69
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 08:16:59.4877
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: O406yu+we5oyb72j3w+K1oujCNwojpzF1O8dUapXUp1wJYwyTkpdtgkePCoRC65IAkqr7uuq+Q/fKMsRaKCxzQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB701697
X-OriginatorOrg: intel.com

On 27/11/2026 12:13, Yuugo Yoneda via B4 Relay wrote:
> From: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
> 
> Add a platform SDHCI host driver for the SiRF AT550 using programmed
> I/O, as CPU-to-controller DMA address translation is not yet validated.
> 
> Use sdhci_pltfm_init() with default platform ops and
> sdhci_pltfm_remove(), leaving bus width, clock limits, and
> card-discovery constraints to the device tree.
> 
> Signed-off-by: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
> ---
>  MAINTAINERS                    |  1 +
>  drivers/mmc/host/Kconfig       | 10 +++++++++
>  drivers/mmc/host/Makefile      |  2 ++
>  drivers/mmc/host/sdhci-at550.c | 50 ++++++++++++++++++++++++++++++++++++++++++
>  4 files changed, 63 insertions(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 1164152dc..9d02a79a2 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -25858,6 +25858,7 @@ F:	Documentation/devicetree/bindings/timer/sirf,at550-timer.yaml
>  F:	drivers/clocksource/timer-at550.c
>  F:	drivers/input/touchscreen/at550-ts.c
>  F:	drivers/irqchip/irq-at550.c
> +F:	drivers/mmc/host/sdhci-at550.c
>  
>  SIS 190 ETHERNET DRIVER
>  M:	Francois Romieu <romieu@fr.zoreil.com>
> diff --git a/drivers/mmc/host/Kconfig b/drivers/mmc/host/Kconfig
> index 79bfc425e..72e7c279a 100644
> --- a/drivers/mmc/host/Kconfig
> +++ b/drivers/mmc/host/Kconfig
> @@ -1125,3 +1125,13 @@ config MMC_LITEX
>  	  module will be called litex_mmc.
>  
>  	  If unsure, say N.
> +
> +config MMC_SDHCI_AT550
> +	tristate "SiRF AT550 SDHCI host"
> +	depends on MMC_SDHCI_PLTFM && OF
> +	help
> +	  Say Y to enable the AT550 removable SD host using programmed I/O.
> +	  Firmware must configure the peripheral clock and pin multiplexing.
> +	  DMA address translation is not supported by this initial driver.
> +	  Card discovery and bus frequency are configured by the device tree.
> +	  To build as a module, choose M; it will be called sdhci-at550.
> diff --git a/drivers/mmc/host/Makefile b/drivers/mmc/host/Makefile
> index fd043afab..6f7b0dd14 100644
> --- a/drivers/mmc/host/Makefile
> +++ b/drivers/mmc/host/Makefile
> @@ -115,3 +115,5 @@ endif
>  
>  obj-$(CONFIG_MMC_SDHCI_XENON)	+= sdhci-xenon-driver.o
>  sdhci-xenon-driver-y		+= sdhci-xenon.o sdhci-xenon-phy.o
> +
> +obj-$(CONFIG_MMC_SDHCI_AT550) += sdhci-at550.o
> diff --git a/drivers/mmc/host/sdhci-at550.c b/drivers/mmc/host/sdhci-at550.c
> new file mode 100644
> index 000000000..c1f7399ad
> --- /dev/null
> +++ b/drivers/mmc/host/sdhci-at550.c
> @@ -0,0 +1,50 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/* Standard SDHCI PIO only: do not assume CPU/PCI DMA address equivalence. */

What has it got to do with PCI?

> +#include <linux/mmc/host.h>
> +#include <linux/module.h>
> +#include <linux/platform_device.h>
> +
> +#include "sdhci-pltfm.h"
> +
> +static const struct sdhci_pltfm_data at550_sdhci_data = {
> +	.quirks = SDHCI_QUIRK_BROKEN_DMA | SDHCI_QUIRK_BROKEN_ADMA,
> +	.quirks2 = SDHCI_QUIRK2_NO_1_8_V,

But you are already using "no-1-8-v" property

> +};
> +
> +static int at550_sdhci_probe(struct platform_device *pdev)
> +{
> +	struct sdhci_host *host;
> +	int ret;
> +
> +	host = sdhci_pltfm_init(pdev, &at550_sdhci_data, 0);
> +	if (IS_ERR(host))
> +		return PTR_ERR(host);
> +
> +	ret = mmc_of_parse(host->mmc);
> +	if (ret)
> +		return ret;
> +
> +	sdhci_get_property(pdev);
> +
> +	return sdhci_add_host(host);
> +}
> +
> +static const struct of_device_id at550_sdhci_of_match[] = {
> +	{ .compatible = "sirf,at550-sdhci" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, at550_sdhci_of_match);
> +
> +static struct platform_driver at550_sdhci_driver = {
> +	.probe = at550_sdhci_probe,
> +	.remove = sdhci_pltfm_remove,
> +	.driver = {
> +		.name = "sdhci-at550",
> +		.of_match_table = at550_sdhci_of_match,
> +		.pm = &sdhci_pltfm_pmops,
> +	},
> +};
> +module_platform_driver(at550_sdhci_driver);
> +
> +MODULE_DESCRIPTION("SiRF AT550 SDHCI PIO host");
> +MODULE_LICENSE("GPL");
> 

