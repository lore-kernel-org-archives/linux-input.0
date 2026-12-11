Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796947389;
	b=ksHAaznTrvqdE1ZK43TN1U3Z7d5xf3tgtkW1cx5Q8F5fIDcRjBAiWT/rEm7JLefE+2X6
	 AnbXx9HnGQmvJLKjdrz2Zr10Fswbo/rdzJ+j31+C498jXtrnj1NbB+Szi2IgMVyLXe31d
	 tGJDyyG84YRVeayzlI2TwOkLfx58qBTUkeZe5Fdh5wuNaAuJj0JaTId+O/TYkwCt4SXve
	 tsoh+G40lqAgs24zHRPRfCiLBoHIC69w9Hr+zxf1cKVQLB0eO6aTAohBpvgG/9bmjY0vi
	 PRgR6EFEbgwlS9NnWRelbo/10uIH/rI/ptZqy5qu7QkpKVOYuryaCUGg60fAktc0uDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947389;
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
	bh=V4LEDde39RTWZ26FcJTDs7zxzzVyNcWEjqCbC2GSW/8=;
	b=LKvwQdA6SXa/uKuAZT0S5iTvznfcF9Bv0PoNKt5bfgomNlQoa+r94/FhjVdFbbovFtnT
	 1AUV+z6Ai4j1CuUiRMcgTwgpE8K+XVdOVzlP2cEtVH9GtPT6Wl7lUlQ66LPklz048h/eN
	 GEP6LSUpl3WJo6+kkl631x/ZSCjt01jE9y2BAxKO9bnuVRm82y3/reI1GbaN6VS61HfaF
	 BewzSU3c9exqedfnFkWzaFQTaBbC6Y8AE37DpGgJQ3MWHrRcdcE2GDcj8Jt2vs2kppmSd
	 safy4MjpdppwSJO1O0aktWXtZRYCYl5HB/t1fB0KgEXUsRaHE/GHdn5RRhiaPWhJFlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sy5UGnKM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.60
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010060.outbound.protection.outlook.com [52.101.85.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB26606A31A;
	Fri, 11 Dec 2026 00:03:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFB26606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sy5UGnKM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DA6lf3sfhZDwyfz+FeAkf6IDHAzK996nuxflSruD9SpJHfO4i6XtUOuMisIm70GVuylZmjD7MW3aIOHKcWzE12rQPji19YgA0IAqwhPmGmgLsE6FUzIhXE/Re7pmB61v/yYL0vr7+lKqLST2nx4FwvqJy9J7jWi1LFRLJOJiZBG1XKeAgLk4UCd6uuPt0A1hV31QtryWb6+LVNp/O1g/TpO/J9/GebTmCe58r3xUE01Pw9U52XO6sSQ6vY74JH8Q1y+iEEa8O4FmnUJpvjSv/MQVoxVJzZMExRo4fKimwXiuNScgYPu1598jZnYKi7JvRaR9Q8zZg8pfQLqvZ3OK1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V4LEDde39RTWZ26FcJTDs7zxzzVyNcWEjqCbC2GSW/8=;
 b=DZoybQUqNDkKqlRA/yXRHXj/WIO/7/onegkDwT4HF4NPjEuw8divn80TosyyhhODQKTtx4zn1u488/CfSRhS2+k1pzvcq2vDu82+NUPG7LdE/xZQWsj8kxm7duUT3vs+C+8dDBkQ47gUpEf2bP9JeElboDfAvaT3D/vRAFFXy/dIrN/rJ2GDjcE5Pyp/Pr19faMi1ysQT76EPDCmV82Oo1NcpxOz36hmXrDzT7QNnyx8thYgv7Ulc8KI+9u+edMO8780vX5XzNt4nvcKv3lDSRcYjSEhn+/EQqPbSX1s2CVUVzLaAH+ri+BrCQxgZ/g8Txb5ZhuW++mh/t0bWpzkVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=V4LEDde39RTWZ26FcJTDs7zxzzVyNcWEjqCbC2GSW/8=;
 b=sy5UGnKMMsFb0FpBlBVyXJDNxIfyGGIfRO5kBnPPNd2R/B1HWL7gBWqHjnYIzCCgPinBi/V3oDZC4CaUA6uyAumfhbFcPPqsmIJLCmG6fWuUPjsyMRaDt3k9cB5jefLTNg3mGEpXVSltKVstqaKyrYwvH/mAbaiOgFBZvMJ5SN6QclR6r5uWjXHsTnTzr62M2QCZJik4gQr+gjfEh3SIuugg9d/TO8yDZPbj3F8jJtJrnV3MxJGBmtLLzh/jMUl9SmzlEW3rIE7b1r9XMOkgyU3UdwGBAWyTfIDc/y6jOqbLwJ1FYaNN6Lm3rEWbEQNJ7oHyWx0yZwEEqvzArSP/Bw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by LV8PR12MB9619.namprd12.prod.outlook.com (2603:10b6:408:2a1::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 00:03:05 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%3]) with mapi id 15.21.0688.011; Fri, 11 Dec 2026
 00:03:05 +0000
From: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
To: Rong Zhang <i@rong.moe>
Cc: sashiko-reviews@lists.linux.dev,
	linux-input@vger.kernel.org,
	linux-leds@vger.kernel.org,
	dmitry.torokhov@gmail.com,
	lee@kernel.org
Subject: Re: [PATCH v2 3/6] leds: multicolor: Adopt guard() for mutex
Date: Fri, 11 Dec 2026 01:03:01 +0100
Message-ID: <20261211000300.2073871-3-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <e24f31f58f16b5a664391af794f604e33856ddf5.camel@rong.moe>
References: <20261210-leds-unregister-v2-0-aambrozewicz@nvidia.com> <20261210-leds-unregister-v2-3-aambrozewicz@nvidia.com> <sashiko-outbox-260834@kernel.org> <e24f31f58f16b5a664391af794f604e33856ddf5.camel@rong.moe>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL2P290CA0006.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:2::6)
 To PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB5974:EE_|LV8PR12MB9619:EE_
X-MS-Office365-Filtering-Correlation-Id: 0effe549-c323-4943-cb9a-08df571a218b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|56012099006|261022105027099003|261028144727099003|261026121527099003|10067099003|261026140227099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	NChFCoybOCn00lGYqG0K8KUIlvHbZ8QRAdjFfahLecYJVIbfTCR6WbPTZp0DZR2v2vs9UHjEa44gAwpBg+lPUzPxHna8duHNweNwYQDI1mOY0reqdwILyYTskOoNlyJ/uC0eSyDiRaSKR9AyPwou+TFOIsva2kfOOu8BZGyqRQkuSKtsDzXiaxcNVnndTPtcpLD0muWxJsH/6mh14mirFkCvBX3aG0TkNagXCBczH45i5tvqdEZpL8VQU5q2fLjJ2SA6cMW2tMGuZi+UQyqAD6hU0/8FW1h1M3eQVs8oJuK9hkGe6sF51HGSlQHHilW+FyhTLIWgkVVHtPCNzgfmwYtSg0PbSJ+zKBEQfxjIRjckqZ1DTGFCaSgsuOhx1n4Lm7Wg4u09XZ8405iH0zeciDbq5zSTv4L/gDmo78ZX+FG63iqbPuOG3XK/y1dZYbCT8cbSZ4vH5e3QSFWVL27KyBzqKP7MoW5EsZpGBiN5ZqUa3XkJplYWR/I5Qf2l+0jy9dbmVH7RHTg69+D/5XjdZ1JWVnMer4qxz8KlI5r+m0xHiNLtftB1O+30uypvjcPscn+2XVCxng66Lhr3duyy8i7RgkuPj7XQDlelLr925diZZbI3OnkZlKZECnhZawmYlsO26GJNijiH/e/3emkSPVc+EXibl4mYeeyAqgLymf8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(56012099006)(261022105027099003)(261028144727099003)(261026121527099003)(10067099003)(261026140227099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?b0vcfms0NUlVcF9/O7dgEmLguYsHJeZWXgoK4zJFJCxTfst3l2MpmtPwG+lH?=
 =?us-ascii?Q?oeMRI+/DETMJR9TyJT357YI/6Dv16U3qy/3fKlZAjk6wcX2MlFz5ctFwmQGc?=
 =?us-ascii?Q?plf56uDPEU0p2z/IzRs4oTmXdFHcuNeRblb3f8IaEf1qaXnylygf1zv78NJG?=
 =?us-ascii?Q?FvvMCZQTbpMRKoh732wtMRrljrBinwOnjG4CgbgS3+x8m/aU68KY8dxoTYdD?=
 =?us-ascii?Q?dImn9LRQZ8c6idC15sSVGgMoAGQeI2T2DhTZl8Vct+ciPFJQi/qpT7DhBHhB?=
 =?us-ascii?Q?6Pnv1pGdTdIpSjEFjCbi3K6tdFLUtl196UCTQySv0g17HZtESAOirJJ4i1Ze?=
 =?us-ascii?Q?JQBDObIfEyCJ+1Ecym490IdyFrEH0vf2gJynoXmtK71wz7oFJc+Z4iT3wv4/?=
 =?us-ascii?Q?5YHo2ufOYQxTxQwjvqGHiMZhwllZpWYlwov4uj/+z5ARxK9PhICLV+16CHqO?=
 =?us-ascii?Q?LEssJhr3FxU8QGYcPZNsFNM+ueRJXh5qpuiYp1D7zVwKO9uc7+2/IsXP/++O?=
 =?us-ascii?Q?zFEOUuIFcwiiEvlyVq5ySBBb1Ql1toG0dLDebeQQhfDS2P7jEPpOGmv2qnVn?=
 =?us-ascii?Q?LkQJ4TraU6MH5IgmaCpSwrpgzNL8a40jdSUIyuAkQw5srT2LExT69nRADvix?=
 =?us-ascii?Q?WLSxFyP+SlPDtiIYyIJFzqbNIss0KbcwI6hYwIMo6glyxUQvbAJExbDImDPN?=
 =?us-ascii?Q?16Y7XolMdYmTw5JAPXZy/L49Hd0426CgloLUlee1xmJeHX02NTilR4cHI7Br?=
 =?us-ascii?Q?Pr9yoiMspnlGBDfJarkm//VIbLb2zD2dJrOk0eLCsDvMRExy5S44stGN0Wfw?=
 =?us-ascii?Q?h5u1z2yJlh4jZ0zPUAUTPNZpZjz15GcRDKbNww/BKkAf4YyZv5BCYjopA606?=
 =?us-ascii?Q?Idr+p2bQEYMWwHXwp+GsmK0hcrYJhyGUelRk8Wt4sT1ymYyhP5h6sfYNdnlt?=
 =?us-ascii?Q?wj+BbkQLQfTiPF52vXyV0wrTlcSxIy6e9QIuLSLu8VJ0NqysjykVFC8uN73u?=
 =?us-ascii?Q?0juKkkjSiUkDYrQF98XLGzrXGg4dYDGWB2/otfqobWd6gVRh5WgmqOEgQ9if?=
 =?us-ascii?Q?XNc201UZZKqidNqj8CaJX2Z5OKDbvbPQxzdaeZ4FBAW7zSDpHGh8I7ukm+u6?=
 =?us-ascii?Q?3UHBmnFdk36jB5hFNqcRpbI/w6AQdloNUTgxUprjDV2MtvzGcD8AB7UIUz9b?=
 =?us-ascii?Q?DnFAkmWNPkLLXdfVlJbjlmz0eif0GZH1ir+5ONSlUGuYIiXF3uzjo+3gjBam?=
 =?us-ascii?Q?3h6T79KNOh/g1wIY+QuEuWz839QGi7Oc1/RyAJeUXeFG5aw9IY4v0bxjZNSA?=
 =?us-ascii?Q?T5UYRT54vn8ZE9kCCwf13XcpYZJKy8PLv7hgI8qORT6xm2P657U5cxo2uj8k?=
 =?us-ascii?Q?bFcqGCsBAF6AlSq8jbk5sQ+9ZEabOe0lYynJmVXij4YPdBRkGlm4D7VGbvAY?=
 =?us-ascii?Q?chxxn0Fqazi1zXIN4w1gZaXrw7Hkp/q18z247QPA7opWEGwDEUqudii61oh4?=
 =?us-ascii?Q?ADzCBWMZh/bcLESS7JtVEf4xy+BnzQIVkyVDnAerOneyQG/i48iYbyajEQwm?=
 =?us-ascii?Q?BabgtizFboHlF5lNftY8y1AeFNXVnv6BFY0DpRjDKmTm9kUy5rirBKkAFnFe?=
 =?us-ascii?Q?t474XELJs9G+gQbrMtKCzlgrkwTzMMLc5Zz7hbbkCOLUKITbs0wFFXPwECib?=
 =?us-ascii?Q?l1iHei2wtkAI2IOO2yJmhCgq04yuXC4XUuRxvnU6x6CJAgsOxkHW6pTUGY9p?=
 =?us-ascii?Q?HL5IXJq4/w=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0effe549-c323-4943-cb9a-08df571a218b
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 00:03:05.4829
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ui/Xee4i8e1/e9f0EtsU23zADtashzpN/hPcPKIZqGrkYO5sGWV5G1CJAJIiJhP3eoqEpZwEB/lh5tGTRN7Mjw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9619

Hi Rong,

On Fri, Dec 11, 2026 at 02:37:31AM +0800, Rong Zhang wrote:
> Usually cleanness is preferred over backportability, as it's always
> possible to submit a dedicated backport patch afterward. Thus, I'd
> suggest adding a v6.5+ version constraint to PATCH 4 with a comment
> separated by `---' stating that it will be backported to v6.1 in a
> dedicated patch.

Thanks. I don't think a version limit is needed, because the build
failure Sashiko predicts does not happen: cleanup.h and guard(mutex)
have been backported to the older stable trees. include/linux/mutex.h
has DEFINE_GUARD(mutex, ...) at line 228 in v5.10.276 and at line 250
in v5.15.227 and v6.1.194. With patches 3 and 4 cherry-picked in that
order, drivers/leds/led-class-multicolor.o builds without warnings on
all three.

So I plan to keep patch 3 and both stable tags unchanged in v3.

Adrian
