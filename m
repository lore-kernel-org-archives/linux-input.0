Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798134962;
	b=iLCuxGONeocX5DqwuEUOT48teK8UBDG+VLQGKl1qujcmj2jUf9mz/4egNyH6iOXQNuis
	 bRmziRaGClX8oiWYWjHj19PIrwAX/LUHIqXEEB3Sec3i0mPouLGJt2cEkqth12k1gzy6k
	 OFCRYgK5yFcyGT8YZ1Bhzpv60QQfiUwpPbGtbkDwDXZZPzrNieZam0JJnYbuwWzaWTpXw
	 BLaNS4Lcp8zaA3Ou+KjcSTUaDWXVGGWAuCgJLfGbo1RzeSgm6ZCvZoN2rlBnVuwYN6Ve4
	 87gywXtJYbKx2PJ2nxaRt7RXFFCZJ7B80KVUzjKMKjUMla8i7kZKsE0PScVPMQe/piw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798134962;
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
	bh=0NP3Gp5jacnk87iniBOzvv3MK+Bsh6Gnxx+zezLtAEg=;
	b=oa4XDzSZn9C9w/LRWhQ0++Zvzwx5h5PFAlsM468SEA23Gn3YjkKxhN/uIrwfk+cqTcww
	 T/flUE69jEJmWQD+LUl2/7zC5NMe6AOyfJ2N1lH2UXFpGrogqISwR1dQZiDxxfSjOcccy
	 ejnMum/Y7ZCBgiibsHfB6rWGMuSnjQU8kyeYJpIxhMl60KvAFu4fc0RJIOZtbe/M4l0vF
	 1S1AH3IHimLQUa56lkRe+X8lWFhyJ725cNEiw1Si5AZqJgjkbDlAdFTyjX/IaELqdqsh6
	 MiHQYAIGHrCSosjkwXwO6OBfF9GLGRLseOYO+B0O+pDaNLq3FU5setBodnuTPj4zD1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=aYes8X1Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.43
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011043.outbound.protection.outlook.com [52.101.70.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B6F7606A33C;
	Thu, 24 Dec 2026 17:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B6F7606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=aYes8X1Z
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NgsGYedLLFqvSJvNBZ+0DdYvcV1cHGPeGzp7hz0l9WG4hi++uMtYXb1aVX3AN1276Ifqq0n1CnrvluX9ReIqi+/2qd6uATpaP8rgRYQYn15w9Si+xYDFLH0jjq/5WEEeaF8X/TqNr/j4KUyH7qItmDVtF/h1AEgbXH6fYiIrJ9mAFHlAT1T+3guOCIA3IfLc/uylS2q0LEKQskvI8dxOT/IuIwInCA4ZP/a5+Sdg5gYF+Hu8D7O9qvMU+t4mE4+QC4GlJZbibPwXGKYnRp/eoM6nP6GTknnJZUdLQDNgEzlDHXQcb1v0IDX5wVG9PMYNV0FNBB7Fh7uFCLTMSHXO3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0NP3Gp5jacnk87iniBOzvv3MK+Bsh6Gnxx+zezLtAEg=;
 b=Z/ZWVFt3YzOpAmdc9HEwvwa0keUaOfMbyvcrI9V3AZmnHR+BWVaBRvETzVYpwIdU0rW/ozZhxBs0rCM903cGm8I9T91l/wyfZ5tNFV4ljvOkvo7/0M6a2uECcH4mdgsVqDOkTi2JTyoe+M7W/JVRn5/NK7NjOe4HPkt6ABwgD91vOkk3MjP7dAT8G622DYGsTHSpYGXOPbL32hB5pW8EvU/V+erRM49V2k7YDYQyvT/7WRRBeVM1RnCk4V8T+LK1g2dXebpU/LjNsIV7FQZLGTgSPh1KGtXrEunZ2p6heR3Fe83MYhv3pHk3QqCsvp96MCw6pKnMXgXAsI0hSjVXlw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0NP3Gp5jacnk87iniBOzvv3MK+Bsh6Gnxx+zezLtAEg=;
 b=aYes8X1ZUFRfKQQn/SHDRSpeETBm10rg19GZFLRH4/GwdbltJVt0eRSQVdIcZlwobaXag0BvhX/xzQmBjkAGiShUsyXGLQAwUWmvcS8eawOHmTH7qUFENAGSpCGpJhtJ3wn6Pdnruipb6O9KUQc+zzpEuPCUDJ2MS8GHr5GCr1jgQd1IcqyfwU+jPF8BeQQAwcSf+8KO9AIdH6RWqSGki2fBR8Ei5CDlI4NZ+giJ8vYIYaR2jJbCT+iONcBE+J/QtELR8r9OB0xhQzWYzrok3Ggb7QBzYf89TJH74U21rDzFnLd3MbqOyGCLGP+cIRQHGbRCqb6C7Kw4qFD8Ej+f1Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by PA4PR04MB7853.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 24 Dec
 2026 17:55:58 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 17:55:58 +0000
Date: Thu, 24 Dec 2026 19:55:49 +0200
From: Stefan Ghetu <stefan.ghetu@nxp.com>
To: Brian Mak <brian@bmak.me>
Cc: Sofia Schneider <sofia@schn.dev>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 4/4] HID: hp: Add support for HyperX Cloud Alpha
 Wireless
Message-ID: <ay1cpaPLqv3iyJnJ@pc>
References: <20261224033418.3235929-1-brian@bmak.me>
 <20261224033418.3235929-5-brian@bmak.me>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224033418.3235929-5-brian@bmak.me>
X-ClientProxiedBy: FR2P281CA0142.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:98::8) To AM6PR04MB4472.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|PA4PR04MB7853:EE_
X-MS-PublicTrafficType: Email
client-request-id: 25a9c237-e3ad-439a-abac-5cd5d77bb837
request-id: ad26b0c5-76ef-4840-f157-08df61e72a75
X-MS-Office365-Filtering-Correlation-Id: ad26b0c5-76ef-4840-f157-08df61e72a75
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|19092799006|23010399003|1800799024|376014|261223233116899003|56012099006|11063799006|4143699003|18002099003|22082099003|261028144727099003|261022105027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	6olchCzO06qHjm/IZnoezCzqE3T/SOSvIYlOFD5KOZIZ64eVRK7tEA775wHWKI6DxOjFDnPDR0M40ipUfGKdpVzik1ta3PM+jsLULncI5y6CD8qeeTWNfWG6Jga7ine1V1w4GLPl0+rGbvsq8oV3N5hwExXeyNJCEsP4Kl08J7lE+XAfG+bEccTbalrQScs2oRjyEX0+Ad8lVdyhd36k+eIZwoUhxHzmlJipJTbl7H5iWv7ZU6LnIjK48u7PV2dwcZrq6gdZYIz8WZjYV9u4C86e2sYjbYjiGLyiDogycy99lw0i7S3ahlGxM7CfUADbeFsmg/xpjJhlkq//h6MLxAMu5r5LSFeBg6Kann2WvR5/2DYjRF6GGhV2spO96Ic9oWcvs26rCrsh9SUgG4E2KYHza3ULAnQlMplfPdFis8OZN+15u9vfMGxVcNR1VG7o079bv6ye8JVhqadAgPO4CWwwOKMaSdfJ9VYoQ+5jBRkkxr7vAq+twvoz+jWWZRAS6PaA1Ys+ZMCiw3X6UqU7PCyBnTqJHUpzPS2KeHek7ZMv8ahG78eHOjR/ez6ZCePk2ZuHlJAY+062vjng21mT95SJ3nZMPgfEbgjAALtRX6ZaW/iK9nt1ygd/C43yr+GLW71GdQzVSpYgObdSwPc5ET+zwuVXzXCDouRMSDAOlWo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(19092799006)(23010399003)(1800799024)(376014)(261223233116899003)(56012099006)(11063799006)(4143699003)(18002099003)(22082099003)(261028144727099003)(261022105027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?mt7SXxAFtKkwgDH/BvsCtuP3yIKcvIhISNb63A0BfDPn1wRMQ65eFqxhBo1Q?=
 =?us-ascii?Q?o3RBUBHt2yIONrRJAMCuuk9o8xWnrp76eIqTj7NQE1qMODsatRIcwWhzyyEb?=
 =?us-ascii?Q?7MkVlOamGa5OWFNu90880e9qIqbAzz6gYlYPDRxDKgoc7hIY78YCy6oALdiC?=
 =?us-ascii?Q?6ht6CWmy+KUUrDrmOGPgbnXNzA71X0vzC3GWPnMZg3G+uIFemit4StX6HzIK?=
 =?us-ascii?Q?Kjb764jJb6c+fnTCci9C6Nrc5BDS69/SSxK4A4d+pn8ujooEK5BIhJy8thID?=
 =?us-ascii?Q?7ow0VT5hrhzlpg2xfQuDzPdhvr420E7hO4JgbmmmkFPXqZJN+TMkjEoSSFVa?=
 =?us-ascii?Q?EuGZTj6wc9uYMKdY7f7hAMCDhdnTgtR2Le0FnXGoPj7fN0vimzztIdSaWVny?=
 =?us-ascii?Q?gRB/h3pal1oERsBE9ioVO+kDifltgtzPcWqL4XzekPxtgLt4CIDIR7KW5Xt/?=
 =?us-ascii?Q?7eEuL7zqPx8P/MDPfkyD/GfesO98E9lRqFxAVj97I7ZNc1FTaaSywI2yWo0K?=
 =?us-ascii?Q?CK3NX/WzGN6SIrkvE6VZ4JfyyWG5sm7lQOq5tKBZD+3BqjVVpLoxmBkb1kLW?=
 =?us-ascii?Q?CCPuw7tdrLEnmkky14zQVn7k1LRfYT3KijyjL7rcPu+mLZw8jcqfnj9RdhyP?=
 =?us-ascii?Q?BWKmJ911YbDyQ3OldRTw3wZLT3r8ea1xZ5B9i/XR7Gxjw7Z7ZqcRGiE/+tXQ?=
 =?us-ascii?Q?BNbk3DmlD4p4FioAh8dKDiYpebU5agkCYJa06iH/KtYXAoSDMX/7BMgcGT3l?=
 =?us-ascii?Q?wcznzp/Du0gIeUzpm3tI63D+9ZKCiO6JNKS/hkqqmaPGIbH47PyOW2RMoodL?=
 =?us-ascii?Q?AwJ67nu+mRHFMy7RGMUqvvb2CQqKdR0RF/ndVxJupcn/sBAonvfNtW4Zfueb?=
 =?us-ascii?Q?nMAfvbDYqY2RmeXmAHyx/N6ozlk2l05UN4PkqI7N4xQN/fpipuyDFiLgvDKB?=
 =?us-ascii?Q?ShUokx81qbq/jMhIcGOPJYktusVN/c+WGo+kw+dhuRWYg6zrSv+YGV4MsdNc?=
 =?us-ascii?Q?t3as3ms0p5lj94ia0RljRG7O+4Y160vIk+vWih/NfOgcs6mJD+jlV0+VaMtk?=
 =?us-ascii?Q?JDsyOnuPGodIUBzuBkvUxtw4QkrcsSXkADvdJtPeZ5IVN7SeAEP7dtk0OVJx?=
 =?us-ascii?Q?z7AHSaFOQA9a5skdSnXH8qMhxAjVg7DozV1eP1VSpbzAD6gamngE/CbY6IVi?=
 =?us-ascii?Q?f//cCgkXxyxsYDR3muUOENb4sqz6ilskvQRtcVMgz0v7lJUsQy9At/Iau8cG?=
 =?us-ascii?Q?CJV0sWnRtoZrSE7WUIwPDFuOk3v/t7dcpX4I37QUUDBhKWyD5mLMDoLY7qJb?=
 =?us-ascii?Q?e4DopRp9+YWa/v0TqzNi7AQPk0B+IyeYq0WPrfQN6RmmMUqX4/lYKXLWL5V1?=
 =?us-ascii?Q?DWLSsGuFXhSotZlskUfKJIZOdGCJ2/1vn7rQPxfXPhg3EMu25QyvI78+wjgk?=
 =?us-ascii?Q?ZFRVrR0jsBWFCOgyKj7Floi3EiGgE63YUJJot6C5qBWK48wuIQVrcZcRPJs8?=
 =?us-ascii?Q?sb3dZfNGlmB9is1uCoJgZQVH9Z/xpr/9qrfENVid7bPyh+P2hc8yu55jCHsL?=
 =?us-ascii?Q?8UwZXfne6zXqxSg/49m8j4EAV4QHerc1eYHZ9q/kqtsBzueHuU0DcXUOtG6M?=
 =?us-ascii?Q?QzsJfYex41xFYX78gJPpZOEIC0Q3H9PQvrcKY6GdXw95LDPu/gqL3fD009OK?=
 =?us-ascii?Q?AwmP3G3z6baEpsd+aDDxeci7brjpAFi/4A4n02kPwDMokrp+?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ad26b0c5-76ef-4840-f157-08df61e72a75
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 17:55:58.8475
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hwxDJGmE9Yt1InuivrsuQzuPCusDJn8RZVI3/ig7bP/Kentsn9ezC2OidJY0LSehPURUJd5wC+qMepe+pDnhPw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB7853

Tested-by: Stefan Ghetu <stefanghetu9@gmail.com>
