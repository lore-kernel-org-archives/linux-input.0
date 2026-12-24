Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798129532;
	b=vFOr6K5WOnlT7JGuqxbCQlyin+qgiyBsbH9TT+SF1qDJVeAnGf5uWbHr6DV23ZiaR9nN
	 SfTozsOhowrEQ9Q8o5tewrD05hAkrzO27yxd1qg9KytEqvdpfnKKIcNchUSlz46iiyNbc
	 WM+7Djsh6yfTwYuypxynM7IpE/71U6wIKK5HAa+/Um9lPyaZBDBlepQZpW3xM3U+5k4gm
	 QtIcXXQoEkVdB3RQF+/rEIUFIyzhj4QPPLt1Y7VPGXSNvg9k3pzIdIO+ccasCnKrs5lpL
	 WyKC6QcOMID4n1mHnhGzzmis2sKYApxKP7zWTVYJ9xHhN0RLas+KFIO39XyjkUzciNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798129532;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=34/xN0Dg3m2zxkn6UfUAQCx2PGsvWnyU1YMvRZcfplA=;
	b=s5Z4+HuGJSTSxmFbPn+w0mF6efUEO7BeWTpw5vHB7+i5pgbrKC5Ryqi1HH5Rg7Rh5YyQ
	 pwVJyYFhkB9k+uYgTWTvvYMfXCvqSC6pWvUjd5LymR54fgn4lyC2VFNjUJEw6DHCYannb
	 7eEuBsbMmNWG4zvlB1zZ73iadVgEJMZ89Lf9BcuvO7pQ1SfTaPbv1JQGtxasj0VVOiExF
	 zJ1NQOyOjqoLEZ8JAgPwgRHh8335Cpu6DE2gHRVFNi/c46rOqrPR/dEjOoikqFaqRj58r
	 Kzldh0tXEjqiaxFUOuOW0F/XFgme6Pl8r3ND7Sq8gMM+I4JcROcoc3hRj5/vCgbnFWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=I9ICPptN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.4
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010004.outbound.protection.outlook.com [52.101.84.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 029D0606A31A;
	Thu, 24 Dec 2026 16:25:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 029D0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=I9ICPptN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fEz+Dv6ebvjxbrWr3pTD618C14oe73SiFCOvAHnRWkeVWYLEb0AhQOdJr6rVAoiUO1ntM/f7jFbxYrOJWA/8K8EJnisaAd5LsrrIAruipJAVKnYq4izO4myQmKAjYUaaL+HVlkqhrraq+fe0ATXBQ1/8FGcuQLH4MJvwVQepe9GXaxjJMVrQtgFztZYwQGHggQIITacuukNkPhTolNRHsIE77p0R96fsKyOVD+y9g1PTy5BHrrdYIY0OIBvsKMHGgJxu7XqdnheKmJtgGvrfUgXD82GL/CLTqid2JMY0L0NudYa547zMiK8e987xsIVsSRdUBCmEnrqtUs3rqNUjwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=34/xN0Dg3m2zxkn6UfUAQCx2PGsvWnyU1YMvRZcfplA=;
 b=u41YwgwnOAnuv+a9EAnQ9yygO69zi8bdaWrBA6WarO09X6OcejKuOE8mJuybUyM8WuBhN5S0G5Z1pXYqkOOXWZE4vVesXibWo8avWIrebPKBEYn0ygcMW+CgiNWrZlsIfdQxc2+ZHg/+lA2HFT3Uq7ZfRQv5NObCVliTMS7JyNe3oTFeOx1veHFdfLReVpZ6TVy12aN52UUeBXJdfCchmFdYhVreosm6QDsjp7xsRNXTIbJj9zPYZl0Gc/Z7jwBoPCcZldXPOksXkD6mZh27Gw5cFecvNZtxPbIqca3Si5QLlseDekw6F9JFPQbXegBqNxcUs/xcgVrZVDs9jw/aog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=34/xN0Dg3m2zxkn6UfUAQCx2PGsvWnyU1YMvRZcfplA=;
 b=I9ICPptNzfwLH4z5OG/XcYsWuqOP4/Bkp8FH/JQKYyrm6TdbRmrsZK7dPKTM3tfByw3Zc+e5fuD0mz3qfvCAkRrgz5MBgmJFZjG1us1NOMA/J0eK22gZF5PhHI9Z9ybyTeDrDRN7K9RUc5jyv0CouAzrjiiuIt8Frym66VPEjWJ3eSEq9EdwL5h/WY5UiYyw0mTtkqLJqn1YOYXzlhZc+MWdV0iTy89iRGQlmZUFYxTLtHV4SrdiiRHu99sy3OFrAJYx1v20/WWp6M9tTQorUuPAapaZBmV0QUeZ8veJzgYtjAnIiGAffD+OjTdhkBGhaMyUJAXoFFtEw5FzNdnV/A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by WA4PR04MB343709.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 24 Dec
 2026 16:25:29 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 16:25:28 +0000
Date: Thu, 24 Dec 2026 18:25:19 +0200
From: Stefan Ghetu <stefan.ghetu@nxp.com>
To: Brian Mak <brian@bmak.me>
Cc: Sofia Schneider <sofia@schn.dev>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, Miffe <miffe@miffe.org>, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 4/4] HID: hp: Add support for HyperX Cloud Alpha
 Wireless
Message-ID: <ay1Hby9B7oKRJ7JH@pc>
References: <20261224033418.3235929-1-brian@bmak.me>
 <20261224033418.3235929-5-brian@bmak.me>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224033418.3235929-5-brian@bmak.me>
X-ClientProxiedBy: FR4P281CA0330.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:eb::8) To AM6PR04MB4472.eurprd04.prod.outlook.com
 (2603:10a6:20b:23::20)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|WA4PR04MB343709:EE_
X-MS-PublicTrafficType: Email
client-request-id: 276ffa50-6e60-4818-9bf0-9748fbf36f24
request-id: a84f2864-f081-42e8-fd13-08df61da85bd
X-MS-Office365-Filtering-Correlation-Id: a84f2864-f081-42e8-fd13-08df61da85bd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|19092799006|376014|261223233116899003|22082099003|18002099003|10067099003|261026140227099003|261022105027099003|261028144727099003|9063799003|4143699003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	Ob1Rj+2Sb5mTv3c1d/mafHUyjbC5ZqjPkA3m6lPyRL4epXWitt7w0mYLBdWI+27C5pAk7OfYjoR46d/vD2inbKKWZbRF0LJ+SYjz/KiXAyuO6lnJP90FTpi6pVZh0gdUbfWFE7S6DAiFfYXN3Lk36tbQHV5KjLNQ3TP97N3DzlDzQRxOYvvAVjojxtEuLa0gRzyaN9z41qmJYE7qWVrOcVB9D+wUzHwoKYjwSsCXkGarl+xKXVX9gizYThFxTJvYXfUZ5e2XdOb/MowQhEcyYTqeCu2C8LQUdNsOE/zHjUAkG74pDalofSzYhoyBKnl9Qge90s++6oYyIZfKNijNf3DiAJ+znHlPhQ0ODt1mlbrxif2t3c7nZDE5G4KpWPDPaQoiJtSA2eTDbBMZWs8WgNOgUQDBcPQ2y+ZsyapmPwEGnWAGhbYm8Oxo5nLBcURFC202yZ5nDXIJ7Dlww2GE+b2lh8bRd97+dmvEdmZFMOIZBKoP9vsiH/f1510CCPEkyVCxP9V4BOcFWeK9LYdc+EC1A8gr4U7mSXa3o79NedSQGwiPTQjPAk0XldEmts2GEL0EJHOJbFWL1dQASv8gTFykK80Vz7ME8W5cAepDUW4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(19092799006)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261026140227099003)(261022105027099003)(261028144727099003)(9063799003)(4143699003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?9XTh5v25/zhxxiRUSEYX2wVc9EMf2hjCGB5IJMF+G3Ca8VxTG/fOoqr0tIEp?=
 =?us-ascii?Q?3tDuDpxh11TesYGgeQwRQkpQctmvzdKqrecBopmWymOdhZ+fh2QJCmehUqFl?=
 =?us-ascii?Q?wHyJ/um9P08gfAITLCCMHsOBvbKCXPQFY7444KuBlqfNNZ8REcOZJRiZVFw5?=
 =?us-ascii?Q?dv7tgsnqi+3Mu0yRJ2m69nv0HfPJFvivczMpXWRRynfFJSH6+C53ct2nyeEr?=
 =?us-ascii?Q?I7nDjGYgHn4og12aPSeuuhdyLopPByxbYHAnMv1agmjeLk4W1YkrHlGIZ+Kj?=
 =?us-ascii?Q?arzs3FXngqOvCKyIBUvrFrBZN3FfsqZdAvu+VU9nBcVGyJuZx6vOYx6qNt0p?=
 =?us-ascii?Q?Alq3kd5Qb+0DYFLKxRN9Xv42IO+6136K1e/3ExrZOJbIhhbv0/XdlU/Rjg2i?=
 =?us-ascii?Q?UobQxaSJ5vwDnYui7x0+eaehdw1O24KtiGbIGx/6joSd0CiZegV4Exbj4NjI?=
 =?us-ascii?Q?kbtF+0AYaLR4LBGkOn4NO5tspSh4GYSDAtfzI9be7hU19s8m/dIcikWraAyO?=
 =?us-ascii?Q?diKK1MEqG4IkOBw+juCwdlck52sijT9uivrb5t76cqCqKTamQaZz2fpCFbPR?=
 =?us-ascii?Q?tUZF9Pkl0nBUQ0hSGFqrt/sRCZVwGfuoeXegLAh6wXrvk4vkYs7D6pRg24zU?=
 =?us-ascii?Q?NlT86GwzE6cBG8KcPl7tOGkmbsax4OwjqcLHcxWLd5UhDHOlmIoJ4UINQNEt?=
 =?us-ascii?Q?jovLh/25OgZuufSbxIhZB7vIY6xCb5cu5g0QqMluZna/80b4vpFCGvOI1Y3u?=
 =?us-ascii?Q?zYjZY8YnG6T6+AFxOlnBU0LIHyTM2x1rHM8NBtvrN4l5wW4EF9rWjVUe7tCo?=
 =?us-ascii?Q?LRajnbJ1+/jY8OS/dEAxL2nG15zuxEWY1s+4OsqrEh7vy1/x+KrizdanrM1G?=
 =?us-ascii?Q?hdQJ70Co50TI7YEEYqeIqyxu+vo4dvi/acnYzneJirlSLOTF1Jx/B1bSGaiU?=
 =?us-ascii?Q?gW30/rU9MHgK8POIpNLFZTvQ3Pe5TpIQFG38Ii2lkGN4pIli1qcI+s+R6yo5?=
 =?us-ascii?Q?um0liB/GO3OMGIKFONWlV4ZumAIUq0wozjwlB5OQU+xyT1A2vhxoA6wXW3CV?=
 =?us-ascii?Q?RC381IIJUbyOaskWdFyJNgWr5nc3sInsk8ic3pKYAeKIKme9M8nwv17LD9J4?=
 =?us-ascii?Q?YGB6aIs6LwWYhH8PQyLIb5ckD/eB3bdV4b0tv/Nww5PnK4Z4cwrxhu6dhf9j?=
 =?us-ascii?Q?eQYRjzcYNdMYfkz6VsprRAZA5j33DY5UpUztkK7eVEKDeuTaSNqw5TVmO9bz?=
 =?us-ascii?Q?5iQZLvbxPhTUKntnFhkEsljDTH+TIm4dQhpORNsBf3qfmDFG/U2InkwtsPct?=
 =?us-ascii?Q?gIlWCbJwdKCpxFEuyDUgqvH9skdVXRnJhEaOJzaFhp5EFl0YftAFI5j8hUSn?=
 =?us-ascii?Q?SkLC2dixyKI3pso5NfDQDJSmDgfR+dZVKyalTJbxCQIAaY6MDt/xZbgWSw8m?=
 =?us-ascii?Q?EDrGRdj60vFVsbdYxXwVs5d6hxc/EGm/KDpwNuRx0YcS1SV7ya1r+kSgQbUZ?=
 =?us-ascii?Q?LLNc8KRcYTOdkcLeGWT7LX229YuHZdkzVnNoDeVacnAonfwk51yTCYHw3YCL?=
 =?us-ascii?Q?reBD2VuBPu4vUdZwRopv+CxX2RxcsNe8HgesdGhXe1CsNKWEUGP2CO0cjz2O?=
 =?us-ascii?Q?f/aWZL0OjpMYV/XX2PyixRxO5sJU0Yq2+gtmRmerIhLnNrnijdi0JsMeRhMS?=
 =?us-ascii?Q?+4sATKsDz1gO9gmmQBJF9BRBhCBEQIamX2ECQm8/6FlmrMan?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a84f2864-f081-42e8-fd13-08df61da85bd
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 16:25:28.6012
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SUkIAj1BO0eCOe8b97Uq6/1N7ggV/Hj8N7gkv7Jm7vMREJPWahip8hVYNPFH0venKf0IuvhA/I9ZgXVVa1ewsw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WA4PR04MB343709

On Wed, Dec 23, 2026 at 07:34:18PM -0800, Brian Mak wrote:
> The HyperX Cloud Alpha Wireless (03f0:098d) currently binds to
> hid-generic, so its battery level and charging status are not available
> through the power supply class.

Hi Brian,

I folded patch 2 into my v2 [1], with your Co-developed-by and
Signed-off-by, so you can drop it. Patches 1, 3 and 4 apply on top.

There is also an earlier patch from Miffe for the same headset, in
hid-hyperx [2]. Only one driver should claim 03f0:098d, so it would be
good to agree on where it goes. I think hid-hp fits better, since your
patch 3 already describes the protocol in a table.

I ran patches 1, 3 and 4 on top of my v2 with emulated headsets (uhid).
The Cloud III Wireless behaves as before, and connect, charging, level
and disconnect work for the Cloud Alpha Wireless.

Thanks,
Stefan

[1] https://lore.kernel.org/all/20261224161627.2452003-1-stefan.ghetu@nxp.com/
[2] https://lore.kernel.org/all/20261125012602.177917-1-miffe@miffe.org/
