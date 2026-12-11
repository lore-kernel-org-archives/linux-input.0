Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797008083;
	b=mVFLafXN5N9OvRmBfJcBKwTDyN4dloJW+9nSFzbAvEkTo7u8rd96CtRTUiDUetnDCgJX
	 /a/4RvbgfxVyfIn2ZT/2ctJx3ebqNWXmWaYVMQHgDr21rr0xe/GW04OKiU6eiN6n+AT8e
	 6R/88qNvX37IiCVClmUessOHSwi6H/uVL3CFeAB2seVDis8sh5GOFBdwDsIRQKmaP7SdX
	 AdgxwLtcYNDTiLs8mVgZPp93f3ETnxAi0FRMy+t/cLLKuVfiLjSbNPLXZ/3sZz7gEbJOO
	 5hYJl1VX+6HCYgc6TTGWxd45pze2qED1eiDpsXV49zNhuRcJ96dmSC/k3G5XPDbWtmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008083;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IygsW/KDkkgzxzeIzjaTOGGBeHPgmEdPT4zhTerDdfc=;
	b=IEyR2ZvyUg15m/mY4MFhmhQ+5Kbni+J25IjligdsAo9GhQriXAPMy19+fhBClSRwD+Ut
	 WIJxgawoLQFCerOVFS9cbMHt39kTNv4qqJQkH2UjXvPPx5LAayn0SScQC5UrXMfCxSVtQ
	 iT0Xq5gjxOEu90//DTq20n4hyv3Z4vvbkGdv3s4svL3zi2f/Qj38PCNRN3EFBmfVGVxYF
	 MtGOqGjhIYYGFsbagJI5jlYbi14POs+K7+NKDFfe/aNObMZdM/+oJhs8Pcyvbco4xp/WG
	 tsreOkFNzX9vMaUrq45wPGlOQtJ4CFTbEYPTZtibNyd/bMIV+AQXczol5HAG2ulO+9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=P3EabYAj;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=txxoIgbp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40ED9606A325;
	Fri, 11 Dec 2026 16:54:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40ED9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=P3EabYAj;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=txxoIgbp
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBF0kNI3428987;
	Fri, 11 Dec 2026 11:54:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=IygsW/KDkkgzxzeIzjaTOGGBeHPgmEdPT4zhTerDdfc=; b=P3EabYA
	j24PIpgLuRRlD7FsHMxx1cRjjzNtibUdRhqV4/nuNnb5SldgJXgZaAIEEIhXEypC
	W9BKtJhbN3h5AXpJfQOrHxNmlymT9aqkdbGYqeT+NyGhDhJnRxu0G1rcqvTDdprV
	QBuk0Yaujs9Bes1DldmIcCPQ4VI6lrPTR3sGqUloGUwsRxQGWhw1rXJicXYZkNkj
	d/Lz8DPu1wtrieMsWbijnMO8iJZRDT7aej13U8Diw+FvoUiPWAMSpKZBO+s052cj
	wADtt1PEtOPXyb36I+p9rLAwiFe515pZ/EF+T92s4kLP47AY8Io40kN/XbRX1tk4
	ETVlNtjF1UFqbiA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=IygsW
	/KDkkgzxzeIzjaTOGGBeHPgmEdPT4zhTerDdfc=; b=txxoIgbpxh6lLf0TZi3cO
	YfuMJzAA0sB4MyTzgWSj8+YvH7QRw6rlPZZEzyrVYty2he1fyrOOQk1uCeH5aouP
	RJgZjjVVmReOUKJ8HHmlhCxQBNRwb7jS2nvJ7upUkr8zHnvFJxEgMY+4QTabzDC2
	whPVKqqap/5U9WbatrhWzGQjloWTL+3qC+smAjHUwuFMpDZnayKB7TUugf0OlprJ
	6m/0ZIVqVyJQj0neJfjWGt//4iQid+4TZlbWoez1m4WiF21lOuetZGBDpkkqpWJa
	oVpNQpa4uE2FExJB0KcoywWH5xA0UBNVzmagLW+1GceVfUikMzPuVsj1g4KnX9AT
	g==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011018.outbound.protection.outlook.com [52.101.57.18])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jg7fs3kan-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 11:54:38 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I12iWxg81B8YMRl5da3XqLd/Zk4eUrZc8qgRpHouTXJIibGyKi1EMrYebKOhv02Opvjm28YasLQD/NinpwhpwxFlIZRkyXm0g0l6s+yUjgLJTkS5a5y+WK/yxwH9nCbKWrRC77VHnBgcQUdkKDbPrtO1Ec0Bfm4mbaDiUK8y1UQlrwbfbSsf03pEIjnPfC89akzEHf150iCf4haGMsm0ry2u7nCo4EaET/i4XRAhT6gJZlahvQVw8T+BiG8qYzbzfcSsa7/IJZ6uc5M4EIJ1+0NsRWpkA516RPy4PK8Gf4ymUK3MSEyLTNx3qhE4NYb70I6Ig0HgpVjKXxTNdrCjrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IygsW/KDkkgzxzeIzjaTOGGBeHPgmEdPT4zhTerDdfc=;
 b=aAV/bDPgVfcNzW8BBWWjiLFxilK8aLdamvXQsTY+kTiZ2pUqJcN04sk/o4ytNTt2RWEyZBxaPl/QF0XgpCSVjFfFP9P5q3HDhyK0fomcUYQ3p4Q1JF+rTtMFyZ/dZoE5p7gH5Tkqxr4yIEPD3CSNcH/67sSVs3sN6PD7igMKET3Xx4qEYJueGTfQYhO8so6DcqpmWxpWRWP3sGZ7qOmc5B8DqH1Mj7xihhTc4etXJQCusv5N9QghGiUKrQWk4IpYYXrVHWyjOgkBK0qSJZY503rQM2NR691p/QBkJUvXaKAMVLAh3Hgh9Zp0CVo/pRSSGQgXqgXqBxyiI7hAbQmNCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by SJ2PR03MB7069.namprd03.prod.outlook.com (2603:10b6:a03:4fe::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 16:54:26 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 16:54:26 +0000
Date: Fri, 11 Dec 2026 16:54:23 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: Lee Jones <lee@kernel.org>
Cc: Jiri Kosina <jikos@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
        Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>,
        Sanjay Chitroda <sanjayembeddedse@gmail.com>,
        Archana Patni <archana.patni@intel.com>, linux-input@vger.kernel.org,
        linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH 12/12] iio: pressure: hid-sensor-press: Validate raw_len before reading samples
Message-ID: <20261211165423.563747b9f8ccea91@analog.com>
In-Reply-To: <20261211153035.4095032-13-lee@kernel.org>
References: <20261211153035.4095032-1-lee@kernel.org>
 <20261211153035.4095032-13-lee@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA3P292CA0068.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:49::6) To SJ0PR03MB5469.namprd03.prod.outlook.com
 (2603:10b6:a03:28a::17)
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|SJ2PR03MB7069:EE_
X-MS-Office365-Filtering-Correlation-Id: 3f397cf3-c7b1-407f-8e63-08df57a76a07
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|7416014|376014|23010399003|1800799024|366016|11063799006|4143699003|261009223027099003|22082099003|18002099003|56012099006|261022075727099003|10067099003|261021121427099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
 g4D2xPXHDpJlQI4Yf4QnM2bYf7zGtM5FeKhV7qIc9SBERppvDtQDSX7TTL493ou0ZiMduOHtU8vZe6YQFHY/6pJb/6qFDsjrRgPm+AjSdN1XkWhNt500KiEX5v55mlMUMXLSzsBt1ciapyWQb21ZO3i2DJ6T1R0EE9gJEkcDRCz+b4DeXSSbmDcbhw0fdsR+0sZEDUM6bThuJtW+5p/cVCQLGupJBFoOx0pRN+Oq201koP/3WUlhZNdQonnj737oBtwqkRY5TxkzTac4easdJAWFt0nvEyM3zz7V9eIglVrfsyUF86p70S3pusHeFp/VIM/jxHaRhvQ/8AfyJEiWUdB/sK2N6LutFCSjFfrUxzF/1FSZ/CTSvfq278v8MZaZ9Ptc49Up8RjvYssTa5TDjOn9IKxOjk0+YKlLecl3Na7eQAmGjJAuWKon6ecmFsFaqF2sbyFaq2xxNLH/lS3lEiCokRHgoSHyffvdqrhP25/dZ/v+IiQjpukv+UrJqH0ba2PYyCr+2+Goo8Vdsxz5JPy7m82YgGcGvjwW9sdWKS+u0fqI7D+DYy7dCLP0elKwwTn1BhotjPD8u1+WkEEAU+V0Ak5teTLkhlEYX7Pl1vQ=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(1800799024)(366016)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261022075727099003)(10067099003)(261021121427099003)(261102123227099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?us-ascii?Q?BaBC6/hZya/3364doo8a99d3GjgxsFXycSj8FAJI6b0kMcjdFQ6Uo18WH7TY?=
 =?us-ascii?Q?NWqW1m57IiQgvIofbWBnJfVrMXEzVH2/94Z/I3xMYn0xaMr2mAwr5gxeKIlp?=
 =?us-ascii?Q?Z/ZiNDtyQNRdX6YeymhwKX92Mxyn3/8yBreajIMZgvhJchuRBqCc5HRf4c2s?=
 =?us-ascii?Q?L07YDsp+9sHEI+yECC0PUxCVckKrrRrhT4uTc6cRgmivFIVri1cfZuLEKmaj?=
 =?us-ascii?Q?xSWx0yJGSXyAApX0ZC9dR5nMVMqN6w5E55uv2ns/cSGiji+37T/firHEEHT+?=
 =?us-ascii?Q?3MuBwtRxq1H1eQ+ybRt6SLByYYqWyDyXe7/BX0ZCKay3+C3ocROyvdfplH3t?=
 =?us-ascii?Q?od0XkhElvzRJKew94GQn6Y8zrhuAfva2N5WmFrqVTyoFdJUoeNbP7cfomRnh?=
 =?us-ascii?Q?2k3qGdSuInKp1WCSBUJltYxUO00X3zF9TbSpNZFqtECeqA6SMlptDFK9jHMN?=
 =?us-ascii?Q?58m32Da0P68fbXDBWG37cvohB9vvCthPbHL7QPw0nymD/N2/A8Nv7B1y6W+s?=
 =?us-ascii?Q?hBLM/85aU0pmWKy4QSXgtI1Ln9/BrAam4AEgUVTpLodTuIVeJJ3v2OvhINIy?=
 =?us-ascii?Q?JmK7FwLs9ZrlmMts3IdNFz7JBTljfkk0IFCXe6voqogDS4JeVCzxuD1NdpHG?=
 =?us-ascii?Q?CVS4d8/1SCBfGsQPz4+PnqOMIP7rcBeWznCy7P0UNotAzLK5xLmx9DPUxaq9?=
 =?us-ascii?Q?pyv+DA3W6/3LdTsdVJRMn7+NIaX96ygLXnz3whEnzjxTpNimTi4gZ64YFXrr?=
 =?us-ascii?Q?8gZ53Qo4bD6Ryl5l+wT52OcM8aS8OulYNeiyGTrtZNTjLdzdPsSfBOCIXuUT?=
 =?us-ascii?Q?c4GVKn06bIpG/LIK16i+TtmIV0ugHk3Q+Y0XoiaGilw5USgadUCwv3ljTkvu?=
 =?us-ascii?Q?B1aZ2bFuLRI7DGIIhxmnowCMjZWoi/JcnLMWXLePo7/Z3SWJlDLokvj8Nj3K?=
 =?us-ascii?Q?MWsUCQdRKenrYoGwYej7VUzHDLSIFT+w/CRZi8yUCWhV/o1ggaCAdP3AGAmc?=
 =?us-ascii?Q?eueEqU03VpZXLKd+Z0HnhbMQ/Msy5AdMnTnsC5lNf6Hbr16E6V7GKajJEBBx?=
 =?us-ascii?Q?VbI4uoTK8ZZxu0YDvzoQVyYFt90Naq+vMGGbQcBloC62Q9NilX4LjQTedIR7?=
 =?us-ascii?Q?qFRVF1Pq+4mn3qZPd/Qf8y5kELXUNcLJOUl7PRw5IIBi35Mg64gphswSHiL9?=
 =?us-ascii?Q?817QCUoRQacH7pVQNupOeE6Kg0yElpsUCkMr16Nhx6vUgaQUk4kRmj/OgOtU?=
 =?us-ascii?Q?0c3T+EYgtON+RLz+FX5+DImPeufC1h4WyH3CIC5N1nedzxs2kOK/jkrn/x9g?=
 =?us-ascii?Q?hgoD3iwPq4HsKd3LrbRWoFq3Pw0JdJnRAT8eyvMu5qz+FFB+wkbaZAT4aa+d?=
 =?us-ascii?Q?DXDlJbU+BS2DVGwxgK4z0o97zG1ylx8VPaBJhCH6yoO+QN5ZxhDJSvz9NVXs?=
 =?us-ascii?Q?U/nE/fxwcQRDqt1VMDwL5Z6khulSVHJeRSSSyLX8X7w4G1Tc4SXqrmjXyki9?=
 =?us-ascii?Q?vB5E7GP6UJHKM4cIM16u74pMakcWRmERrPD6pX5oNMobLuPv3Ec84c8PO0qO?=
 =?us-ascii?Q?PeJH9+Az8Y+F5BXG74HCjSy5/9bLNuf0qindHPVYJCQhCpm69mVhYMQ7uRm8?=
 =?us-ascii?Q?5xNkeU4iZMa+AJ9CJrtibGZ9FG67QkSXfaBI3QJC1h7RfMBfOkJgdn2qgCWa?=
 =?us-ascii?Q?i3zTe/WX/S+XmI41vl/KmnBZvN2RrrsfXJGNiISP3yAPCs0itS8KB0wWJReg?=
 =?us-ascii?Q?qVQxXPl0hQ=3D=3D?=
X-Exchange-RoutingPolicyChecked:
	Id0e9edQwNhg+x6sTWePEaxrnhBzOgeQUcaCMwVkt2zUTqLY0VAz0hv8GiY9DqZfOYhzYm9kcNrlecFVFsm2X2tY0eNgP2dR7grFUFTa5RxyS6y8Q9KOEOi1m1gKqhc6QTS4tqxTXnW0klzx6HhG/N4/DQW9PYTcoBDhIhYParDRr4lNkNCLVyey65eYUZG/EUqud6dIFIko0DkPPm8n0DsJaXWHGk9oPblDx+oZQcLAy4IFh4hHqbISpZqXcZnWyC1tar+Lb/KK+X8YJWb3JEfBySMbTxWaJb+xA6MxVvbgNT+cKygOdSmb53oXncbYAyhvOWJg5h+qJXwnLFgDlQ==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f397cf3-c7b1-407f-8e63-08df57a76a07
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 16:54:26.0889
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fLiG0Wx/FYWGWKCQDN3/M3ugC+Q86VryQ6usu1VjQN7oXR0alUSw46OFxS/I7CSrSRClPVpa9yGBYYn6riRTCA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR03MB7069
X-Authority-Analysis: v=2.4 cv=Ccydd7rl c=1 sm=1 tr=0 ts=6b1c2ace cx=c_pps
 a=f2oOq7llzQIcdXl5NAnHtg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=N--XFCr6TIEc_64PeIT2:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=1uy1NClpc7pdh7o7H6wA:9 a=CjuIK1q_8ugA:10
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: 8McCz6YiszzZteFiotnCFTT-qJOYyN5R
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2NyBTYWx0ZWRfX0XAtGz83pw+c
 SV6sS04lCmjFRUcM3QActT//QHSHptYPHBZaiiZLceW/C5XdNNZhlKBJCQufJW5TN41X0mL9rYJ
 6fx2UlyrjmIkq4KQ0cc/oDQQ8T7P/+0hd3WNpNPQfrrTkFJU62CF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2NyBTYWx0ZWRfXykFEY8wHQAJs
 qhUz5cfXt8ACBZ1lbKuly164uT2q9eD7jSOzCtuE4uDsITEBukWQAIuKGVLA4UxcV5KIb0GKu1d
 KSGVAWe59C4SFHT7NwYdzF6Qi7g5jzs+wBpUkhQFT2zOg5vPgNBZkBn4pLN6zQ1BRmAAhyayUEJ
 KjQSGWYq5JyVTIrWgkbJj9py/79opcX1qA+LiCj60EIUOOVA6JKa/rNwmgI4+5n9tgm6dlCpSbq
 uDi/wn9a9xMkhm2D7/TG2gH4aVHmfK0iYCowaxWMxfdoEG2AVti38X1vynGDLH5Vhnc/U11iwvn
 RjWXC19+QeQMhuxN/y9YYtL9lYpM+EPWXnwvD99M92P+t1rY5LOY+FDrf8aTDh9swaz7rE41JiR
 Y5/GPTkvaWgFfJ5WboNainA9zTriPtmaTLyIF2xuR/NPddU7xez+AxpnFivpsM7WNLw+9VLCC9L
 zWvPKTZQLo7mvW8LGtw==
X-Proofpoint-GUID: 8McCz6YiszzZteFiotnCFTT-qJOYyN5R
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 clxscore=1011 lowpriorityscore=0
 suspectscore=0 malwarescore=0 adultscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110067

On Fri, 11 Dec 2026 15:29:26 +0000, Lee Jones wrote:
> press_capture_sample() unconditionally dereferences raw_data as u32 or
> s64 without checking raw_len, causing out-of-bounds reads on short HID
> reports.
>
> Handle 1-, 2-, and >= 4-byte pressure fields (returning -EINVAL on
> unsupported lengths), and require raw_len >= sizeof(s64) for timestamps.
>
> Fixes: f64a799b8a49 ("iio: hid-sensors: Added Pressure Sensor driver")
> Closes: https://sashiko.dev/#/bug/linux-47e5af2a-d772-46e3-a9ec-eef6a3b60420
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/iio/pressure/hid-sensor-press.c | 20 ++++++++++++++++++--
>  1 file changed, 18 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/iio/pressure/hid-sensor-press.c b/drivers/iio/pressure/hid-sensor-press.c
> index 8b41e1461993..e15dfda34cfa 100644
> --- a/drivers/iio/pressure/hid-sensor-press.c
> +++ b/drivers/iio/pressure/hid-sensor-press.c
> @@ -8,6 +8,7 @@
>  #include <linux/platform_device.h>
>  #include <linux/module.h>
>  #include <linux/slab.h>
> +#include <linux/unaligned.h>
>  #include <linux/hid-sensor-hub.h>
>  #include <linux/iio/iio.h>
>  #include <linux/iio/buffer.h>
> @@ -181,12 +182,27 @@ static int press_capture_sample(struct hid_sensor_hub_device *hsdev,
>  
>  	switch (usage_id) {
>  	case HID_USAGE_SENSOR_ATMOSPHERIC_PRESSURE:
> -		press_state->scan.press_data = *(u32 *)raw_data;
> +		switch (raw_len) {
> +		case 1:
> +			press_state->scan.press_data = *(u8 *)raw_data;
> +			break;
> +		case 2:
> +			press_state->scan.press_data = get_unaligned_le16(raw_data);
> +			break;
> +		default:
> +			if (raw_len < sizeof(u32))

Can it actually be bigger than u32? WOndering if (raw_len !=  sizeof(u32)) is more correct.

> +				return -EINVAL;
> +			press_state->scan.press_data = get_unaligned_le32(raw_data);
> +			break;
> +		}
>  		ret = 0;
>  		break;
>  	case HID_USAGE_SENSOR_TIME_TIMESTAMP:
> +		if (raw_len < sizeof(s64))
> +			return -EINVAL;
>  		press_state->timestamp = hid_sensor_convert_timestamp(
> -			&press_state->common_attributes, *(s64 *)raw_data);
> +			&press_state->common_attributes,
> +			get_unaligned_le64(raw_data));
>  		break;
>  	default:
>  		break;
> -- 
> 2.56.1.987.g2ec0ab4260-goog

