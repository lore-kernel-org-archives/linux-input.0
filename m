Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796677336;
	b=hKwYBLUxYvT91yCX9/sHqs6iR3l0W/89OYcQ7bSTPOgCLo399J071ZXf6hwMlXGc+5mH
	 IlFQZyuH9inNrNzbsuAXLk/QFAOg271NVzVkvsGWHtlWqfFMoRpTpw7UZiNN6YqnlZqZX
	 c5hzL+jo/WYXr9K7iNpHso+/AvW0730S6MyXo3XW03Pu8MNrM/LGtsODjZBHZLORBodaC
	 2o1C1PZzlEfXEocfyt0ihcaOuU0/ihM+p69R3uf4UIiA79xakwvRe4B7LsivAx7yaXBBs
	 hs/edXh9w3eeqCsHOdT3a63AWsuayEhD4xIWZQ345eKDrx3qlmuuTKXaFdqHdgu4sYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677336;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=mWdkpADm1oeQ7mloX1Up2PLVEiSm2N4SYjfdPM8xtrk=;
	b=x7Hnk7+VNsikokVKfVUoe+KoFx+W7M10RJ8FG0Tceue2gIm5ZrLONJkpQXejWH98rQHr
	 hrHjcK+LacDFXpBPkPBMDrYkuUPWNZNKt8rW3UR1MR31uOh9bploaRhRfbuXvr7xYGunF
	 Hi28/CzExwJ0+Ull5H/TcBIfqU3vCaXZZSgGC+b9qh4nudqXNQ5Td0W08jgwlWOl7Gbz1
	 FJNFrpjsPoPDnBKVXF7GOTCw6wD55zY2dnjOZPUfRYda2ubu7zKJZGHZGt/FZaLZdJ6N+
	 J/kopMYqvSoByRdsdS6V+zwbxdXTOK7TQPdZxjiojhm7hQeB3eneLicTkVLgDqaNahw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=V7AmEjZl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.63
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012063.outbound.protection.outlook.com [40.107.209.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0436C606A689;
	Mon,  7 Dec 2026 21:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0436C606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=V7AmEjZl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FOUDLuq6ueqV2xrzXGkLYyw/wovRgM95TqUt+7zOrNELg4mc3vEPMFVXcCcnoZsezjtBC4MYhnROnd5bhGD4prZTmTu3YpS6ygVu2jTO+UmH7JB0pv678F5gmnZnBgltp6+Vayp/riyhp56A8Gp/SA5Ss0WRFuzYS/R1fmaQodtp/y0U1N/+PiaFfAcTDcbnevPb6kQSqQU/Ic49WB7Xlsqs3JgDxXmici12CGh/OZ7T7UXsrnTO6WS8K1GxhfpDrBBN5X4F7WwAEWYpo0b6xGsJOWNgtKSdzmN588ugKFMjbNt7NY/nTxF0H+nBsw2+9Pm5Eq0FLqZ5uMFqVoHJJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mWdkpADm1oeQ7mloX1Up2PLVEiSm2N4SYjfdPM8xtrk=;
 b=UOZJX58XQYTpCUkKMBhoombDqPNJfx676BJeDPRTZSi8gBujUxLkBQeH31vRItoNDThZRH26Wg7E2Bgj2x+z1io5lycmnancf/b+BSesS20785MD2EaQaeTYz/X8L5MiHu0IiYH01er0bTfA18iRljzz6qw5K8pwNW/YJAox3AHscAb6YtVG9BYE326DK23ynCNk2GRvsBHA4DxO/5vCyGjNmoE7MZwsLzSOVa99ZPzLMsT7s8SK92dGovRGpekI58Bw8VRK2AJhEgDD155fmUSLk3f/C0A/iCP7ooL5uMJALxR0wQGZu4qAjCbg0XPXN5FyPUngYwIYmdkCtyaiwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mWdkpADm1oeQ7mloX1Up2PLVEiSm2N4SYjfdPM8xtrk=;
 b=V7AmEjZlldZUaiieNh9HXP1S52avXdvCKtjymv8FXrdXjxWjjTKBPIdRJHKfkyjW+/luZKZ0rk8DzCJUmwJaTbWS1aa+V8FtT4m7Fc11WJ6quNCO+4dIuVTdhpCcEvx7mX2aBCESDg37rJnKGJVilQ8p1AkO9qYXOkJXa0mEZVnkegs/K7LYgbtQBAdqJoJwyNDnGhsfvPKTSyzYb3tS0c06V5TE9crH1dFkFfnMLvHV3cqE5TnrxGwI/ciD5DgHjoZZDoKOT4vE99orvY2gszHGM5iJYCeDeQuizh0FX/u1KiMFyc0ni1gWCH2eHlBVP++jw7PfFmXqbO770CX2Wg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by BL1PR12MB5851.namprd12.prod.outlook.com (2603:10b6:208:396::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 21:02:11 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%3]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 21:02:11 +0000
From: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
To: Rong Zhang <i@rong.moe>
Cc: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Hans de Goede <hansg@kernel.org>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Corentin Chary <corentin.chary@gmail.com>,
	"Luke D. Jones" <luke@ljones.dev>,
	Denis Benato <denis.benato@linux.dev>,
	Ilpo =?UTF-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	David Lee <david.lee@trailofbits.com>,
	James Ye <jye836@gmail.com>,
	Armin Wolf <W_Armin@gmx.de>,
	Dominik 'Disconnect3d' Czarnota <dominik.czarnota@trailofbits.com>,
	linux-input@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-leds@vger.kernel.org,
	sashiko-reviews@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 3/3] leds: trigger: Do not attach a trigger to an LED being unregistered
Date: Mon,  7 Dec 2026 22:01:59 +0100
Message-ID: <20261207210156.3639516-7-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <c6febb5ce7d0f6d805ede1d793e4a6e6abe2e629.camel@rong.moe>
References: <20260709101210.104975-1-david.lee@trailofbits.com> <20260709103011.60FE51F000E9@smtp.kernel.org> <20260723112813.GA3363113@google.com> <20261207-leds-unregister-v1-0-aambrozewicz@nvidia.com> <20261207-leds-unregister-v1-3-aambrozewicz@nvidia.com> <c6febb5ce7d0f6d805ede1d793e4a6e6abe2e629.camel@rong.moe>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TLZP290CA0011.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::19) To PH7PR12MB5974.namprd12.prod.outlook.com
 (2603:10b6:510:1d9::19)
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB5974:EE_|BL1PR12MB5851:EE_
X-MS-Office365-Filtering-Correlation-Id: 55e0c7ba-8bd0-4d86-3560-08df54a55ce7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|22082099003|18002099003|10067099003|56012099006|261021121427099003|261026121527099003|261102123227099003|261009223027099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	OhlKHVzYiFlyvQnDbzK51CfuWuflnKd+fAFNaDI3BFoDJifdoqPxIDD9imFmbMmImuGZcRF0btyafsZLqaDc4K4W2LVHAsRfFLrg5dF6m2ZNFveL5Xt5pZazK993xZdzbdEZJNeWBz60oT/FiwCgNoUlYyfc5uTqQr+tUNF+lMNTw1IQ6ywdWmSdTPqRSp4dvcgzpZtu7LHSFSA3VKe+IWU1yhpg3RxNdn5P+SBiYHEXDBTyu5KAleWbLGehbYs259P9xv1+pFgYR+qZ5+fp8oYKHjjBlLNibgmerAAyOxiyRw2f+XSB8f7E6gR6ldBa2jGOciC+Be4JU9TA2qF/C+0F9YwfTfy41phQPcx4E5fgSnqdJYim+LEeiy+ghxl/tKM0SNEdPhCZtNIFsXVvn+ceNlpZ0Z8xZsEBCbKHf+gF9DyBvpKiwYTrj1y44RFBdCczjNVw/kfIfksIH5VxxZmiRCdWqKhuHdnROAzLBFqXmHypyBtv3arGYq4SJ315nSH+MMY50Cfl3yrQmNbuOJMg9GDQl3OK4X3TGtTUXOe/K/KM+Gk52QAi6Z5gwV/9ocRssHjKLxMcLUtaXDV05eyX8l8xxIkKxBYrauwFN2CnPhDigEj12RTxpauFByeQX/9qW2ICUKLGdgkJ1GF8NR7I4+t9MZ1NTts5hq8UpIE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(22082099003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?J1XVIjfQ+zW3Cv03407alNLS9H0b2rZcn0i/fuxqc9yU1yaJVfHC2eP818P2?=
 =?us-ascii?Q?2QLuWw8lihk1N8rVxjZORNp1KDxVSlYmUUxz5QLWCGXwQryLfIMhTwadnkZb?=
 =?us-ascii?Q?EbNEcXNV2cH3Rqw4p2/FASmf1hDXo22baRtV0hi1rgLPMFuRv48Ufs55oF1n?=
 =?us-ascii?Q?He9f7djt7SOGab16T4lRNqNq/yteHsuFHllaRc5yDjSJ7/8fWltLw3YWp+GJ?=
 =?us-ascii?Q?ms1rB9JTLEb29RQRlDf3gQKdCp3QIKTQMjfwKkln0Rfd6OjoFUptfvZ0S7Gy?=
 =?us-ascii?Q?02BbD8qsW5UaiIc4iaAFgSLRrgmTbeup/7hPpPXzpgBKt7BT0DBGBF7I4S41?=
 =?us-ascii?Q?/sKuubKkaa2sIdBjYFyaWKyLCe7FqaMqc4vHolTKgKDSqIiSEIMP0xnw/DjL?=
 =?us-ascii?Q?heqGfUgowBy7553jFUBkVDf5CEwM/3+96YG4AOGIemR+7BpyWMw9GcJCTVy2?=
 =?us-ascii?Q?Tj0cMJUfi7I+HRIHVJWy+7cPEgWFqKFxv/tG3EfBRj2LynTHMoGF9EU4RzqR?=
 =?us-ascii?Q?3C6/YqCyOK+818n/xjOvaul0UP0XZKgYt1oAOtDyUFfo81JUg+BHTGOmfFJE?=
 =?us-ascii?Q?+hKNgX+9b22cNkwj0ztzoviDEGEuNYCneL+A5FeQi0oTbcz/GyaJGMFqkwF5?=
 =?us-ascii?Q?BDI6Pab8OKdX0BJill6P+S1/HuZkkOAlCOAZUA0ZxAbTKnG+QohEzrel1s8e?=
 =?us-ascii?Q?gk7LvQmuLBpD8hyci5N2Htl6zAOLCvqaUHCQ7LC6VbMp8dyQwGCzyHPlC4Nh?=
 =?us-ascii?Q?35/ms3QHvncwgldpsxMkIc5hIvTsFbEIu9L7Seh9OTAzBQXjwN+kdhJfg7jz?=
 =?us-ascii?Q?Wo6+p5+mtNwrMOwp8FPS1axxEoNibzu2DQj3I0nu92WqXW6qmAE6OxtC1CbO?=
 =?us-ascii?Q?I96sIQyoHaDnosOzMo9gxy3w6+rhlrYCE2Cr7iIsbKx8dShOULM7tli3AJy/?=
 =?us-ascii?Q?Zx30sfRJpcOOA3y3KKPshehQEAcMNqPPhYKPB8/kW1mKDC/orCeGO1yuDPSZ?=
 =?us-ascii?Q?eTLksoVfEZ1D8lv0M2ItQ9CHApm6fZMY0PKuw8vIqDTbypogxMv8dIZEpDdH?=
 =?us-ascii?Q?+HB/ocBdR/fa/qop34kXe/iMGQ9vvco4WlBzxZ6U8mTauW3P0SwQXc6l7FUv?=
 =?us-ascii?Q?MVm1mmRcfg5oGt2ur3FXehk3j54hiisswMsf/HcIl4Hr3K6zGNoi7mSIAgSn?=
 =?us-ascii?Q?5QjyM6kRmkcULlbsOXCc+bLW7UJi7IDBppwaMdJebv92345NwgWGdLNZQuXT?=
 =?us-ascii?Q?lK2m2NPtNwPxZDfSh2QQo85CPWr+EgT4SaY+8HpfTQPULHPyQ5GbxIqtj5Lc?=
 =?us-ascii?Q?G2SZ+tHLO0n6KSUOdHYopWNU9c3tv6Tpda1o6hCNrMqIrf4DvAYac07Ny3vi?=
 =?us-ascii?Q?/VNwheyByVFzBop9kg/xpT5h4lplFkWlohn0o5ptdVod2ol6kXU/GHEeGrlM?=
 =?us-ascii?Q?nkmHkvjt/Gqn6cfokNQmUZtB0gKvukDu95yesyGQlIqeot3a98deF8WSpF3g?=
 =?us-ascii?Q?tI2YwQd+FKE8LoWkw28Lmy5AyaBNvVwNSO6fyOjt60XY0l0K7kc9YBakLFPT?=
 =?us-ascii?Q?iumQAN23+Zg7GPi+26Z+vVA3XTAuy0V8TMEsyVKMf526Dj3DDXdQWd1YUEkA?=
 =?us-ascii?Q?jxYCpEXDjqeUnJqt/LaCEKpyrduGSyAamLFYG2Go3Pm6YLMD6gQJ0hlqM66e?=
 =?us-ascii?Q?ZLIuE1siH2spmgMxmLzIbOvlL50BLQydD/7cZwEm1YJjdipyXBVHHCx3EyBm?=
 =?us-ascii?Q?Qee0quI/pQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 55e0c7ba-8bd0-4d86-3560-08df54a55ce7
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 21:02:11.7504
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1NqzJ5ujH5ZDXb/M2CFrLSetdjLQPukw6ZqG/unJV/S2ctTnchM/MSr/DM6vNKqh0zx+AaovmKEBDYmSGwj63w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5851

Hi Rong,

On Tue, Dec 08, 2026 at 12:28:21AM +0800, Rong Zhang wrote:
> Now that PATCH 1 has protected led_cdev->flags, this should be fine as
> long as `led_cdev->flags &= ~LED_INIT_DEFAULT_TRIGGER' is dropped.

Agreed, thanks. For v2 I plan to drop the clear and, as Sashiko
suggested, check LED_UNREGISTERING in led_match_default_trigger(),
under trigger_lock, so that the bit is not set for such an LED in the
first place.

> I'd also suggest that, if you are interested in doing so, you can convert
> all RMW operations into test_and_{set,clear}_bit() or similar atomic
> operations (in a later revision or a follow-up series), so that we can
> get rid of the RMW nightmare.

I can look at converting the flags updates to atomic bitops as a
separate series after this one, though that would not replace the locks
these patches rely on.

Adrian
