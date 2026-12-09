Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817233;
	b=LU2onA2us8MpDxDf2GhMzEXtEr5ypnNBzttQc+tKDQmDEO53MyTTVzsB7s1pgk0L64M3
	 r2B4qlkqooLZYgt29/DpMfcwpcVcx2nauujzUGTz1glwMA+0nsfp8NAdBbHLk2pmPz5z5
	 kNswppm5nZ3PBtDUwKqP7F/KnmYQoxnZd5r6TAJO9F7EZFTgh0MLjJXVbW0tzByIj/9Fm
	 Gje7YPykc/5d/mxlVVvqifgB+VT/XN+Rgd6qJQx/2wcT4w8UC4b3E7Yaxehb4kSnfaTkt
	 TzNZ20qmZLrRF3OOkpUkmI7judOvUImbGHF58z+HhPyLhyXEQTsb+d4jz+FHYajJlmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817233;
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
	bh=DodfjCYC5Z5kxlIud5BHXPBatQizJAOHbtaFLvUby4M=;
	b=3ATvriTS4GLGoWJDeYFOf+la0kvay/38QD+EjtIHQF8UT+JVlu0zyzZtEcwEuGlvpy3F
	 KU5eA4Vk64961XdZz0ezVooxfmxsLJ4F8r31NXBZImkAa6F9UgYMdxJ+x/mi/5EbHWTRh
	 Y6s3biLJ9YkBctf4v+wtHu4pVaxhPuAABdBpFfc8NIztHrPjFGcXvOCdWLxrhzv5NVvxt
	 V1N8x1AXPLwpdTN16nz6CSxLEIrY8kA7aTuxqDgmPVySAtTOdcI0wbBW47opXlLZrPqr/
	 Vop9hOcjrLTLPa70TL4Mkn7ZFIO/eRH5FwpIYodqH+OAPs6BSiDzvRaKfJZA8Go743Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZTpbQbuB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.61
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010061.outbound.protection.outlook.com [52.101.193.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57442606A32D;
	Wed,  9 Dec 2026 11:53:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57442606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZTpbQbuB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RJuP/bS0S31kdCRDIB+bf/FnqP8NVuyzCbNl8uLK1lbVmJxXXNsjke/+DY29V8ufH1UAMqy4bOJtOqPxs7zmWy3mA3qkl/mVK7Xagks+AtDe8a3/D3Edtk1NmOu8qTkn3kH+xJrgRhzgSDXOvmPPNJ/s94YKedDxX5DOSVzYLrygMTeWPETJhH27s7FD83/MBhYXmc60Avcdr7GNXIBULX/dJmj2nCmVJWNJ9M918czblDH71mRjEX2564c8G+O08KONmbvCyVnMmLTTiuQ2S7NSIXfAIhVeXE+P9V3H9lCw5PkWnYCjf0/tSuLqSwjJvOixeKtbZC1Sd89Vfqc4mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DodfjCYC5Z5kxlIud5BHXPBatQizJAOHbtaFLvUby4M=;
 b=vosO1G+4x3M8oiHRCaSfV8ly5tcgN58wnLuYKYf4A/oHXxZbWPoEF2wx2u2qrL3iyVau7rImYfAj+AakbZ/d9FfW2cQjAyhFc2UXjl+uFq2jG9lHMty+zs9+i62/kn+Yy6KhVRLjmDJyL9ZUmCPm/idC/Nctx9CSpbBFGRd1wIG/fBtU8XcEP5UZVH3X125XDVrFqETI6C3NufQLpAVDhXuHpENhdfV8MkXqHlXqCyZGXGz3AQVBn2GBqfyWS0yPuLC5ax9EljUHZnIZwkAimAw2Rwx0ZDNdGy7kkfRiheWfCZMxklPc5t941sga2Gt2fYBNngnEozGWaw5c5ADbmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DodfjCYC5Z5kxlIud5BHXPBatQizJAOHbtaFLvUby4M=;
 b=ZTpbQbuBwD1XjOLUNP24bmYCnpk08G5jALWaGdw370W6LttdoHZB2Pzo+ncz7Ia3JE2/bTqVAFuxVyeRf6YbEKRUJ5K9rjSIvs8tkAQe6XeZfXhlXXdAEozbqO7PUz4DtsS49sbeIRG3S0B9MQG9qtXh8Je124RewhCRd3aOMPZnBJJrULZY70QdVkVJT2OIZ2XuvZrORjtkPZ+EvC+8cQ2b0WjFU5wL/u1MaFz1omu1D8pspRy7chnkeStkQbL5gznOzyXLhF228mBdI6Zh9x/4rLh+kd/KpJZJxw1TGoElfmnHMTEHHOvE0W8iAOCSR/G0P56xX8z8Xgd9pwRrhQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by SAEPR12MB181460.namprd12.prod.outlook.com (2603:10b6:802:200::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 11:53:50 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%3]) with mapi id 15.21.0688.011; Wed, 9 Dec 2026
 11:53:50 +0000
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
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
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
Subject: Re: [PATCH 2/3] leds: multicolor: Refuse multi_intensity writes while sysfs is disabled
Date: Wed,  9 Dec 2026 12:53:45 +0100
Message-ID: <20261209115344.454496-2-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208203832.1813551-2-aambrozewicz@nvidia.com>
References: <20260709101210.104975-1-david.lee@trailofbits.com> <20260709103011.60FE51F000E9@smtp.kernel.org> <20260723112813.GA3363113@google.com> <20261207-leds-unregister-v1-0-aambrozewicz@nvidia.com> <20261207-leds-unregister-v1-2-aambrozewicz@nvidia.com> <9657f122c07b9a933632d2447112b9c5707a79ff.camel@rong.moe> <20261207210156.3639516-6-aambrozewicz@nvidia.com> <a4da758e6ede676db923e426cd8508614a751cd7.camel@rong.moe> <20261208172701.523788-2-aambrozewicz@nvidia.com> <875145c3aafc573cffe893080fca59de7b65e804.camel@rong.moe> <20261208203832.1813551-2-aambrozewicz@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL2P290CA0014.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::17) To PH7PR12MB5974.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB5974:EE_|SAEPR12MB181460:EE_
X-MS-Office365-Filtering-Correlation-Id: 187f52ae-e2ed-4fb3-4222-08df55eb16cf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|7416014|376014|1800799024|22082099003|18002099003|10067099003|261022075727099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	SsSdtGcUE+Q3Uz79h/eDstxMfjPLFoe1kG06lfzH+wD/Aa60oH2lz8uOxcj5SFi49B0Ujd9ZQKlt2hj7uNkRuhOwO7k1Y1Tgfk9bg/x+0BOhZaENW/8REU1aM+o3zvzRC/YOUcRBRn/cvUkse+x6Ef+WsbfuRJyot/wgRgj8aqZqvloHDWPAPdpycv7S+MxOpMBw5F4d/p2sYderlEktBSQb6HtC5WMDSMCqo1V/p6RJbwkPS8kO4Sx+qqXMOaEL9McGIvjpUFXl6Dln8bAMbZ2gs1JU4uWQ1AKM6vE+vztDoVICdLbw514w8ZBUJYHys6ojk/5lgMZML7srnPkf1DZ0s7cud4+T/IVzUs+McDpZizka+2i37tQJI12nAARa3Ve+Ji9H1BBFcjQ/toPE0G8SxBaExOLBXzKBNwmzA18YEKjktSN+J3AIqx4yFHJbkNcbq687iJRNdJpK33opCWw2uLZVRhAomv5iWL0/OlfzECxFJ/ocauOVTjBIKMGK0sRHnVujOJA0kQMLGHAdhICOfaVsMu1OeZ9cw3p2y9Avideph3vjwOceqUYHiYUFB8cTUhcih/UWMBq24GzKJEVWTC6rxpsUlNwCIeXlg26Lj//n/mMbKEiH2rcnAxqgb3KQKNl+OsWxlBtlTybKZ1Ck9hQ8Igl2sws9ENQRzJo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(7416014)(376014)(1800799024)(22082099003)(18002099003)(10067099003)(261022075727099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?AWVPbCEJypUhXE4EMR7lqz10nZjGIvvMurA/uaa7/eBkweF8KkW9tMi1q/QE?=
 =?us-ascii?Q?FWvZexHY065HhCTC3KVhpnfmO4QxyU7PzOQzd38NgrPslxu4Cd6IHyYazNII?=
 =?us-ascii?Q?gvMhAa5EK5jtViPBHxrUKHkj3+gViTU5WHguO5lyGprdNTMT/yTm5eutQ1+l?=
 =?us-ascii?Q?7A/F6o993xjAoXsGYCSN+UlmLSQxLLsFT6HvBZFtgWSPsPUEX41COrI75YGc?=
 =?us-ascii?Q?PCpykC/AypJlzgvrVYyG2SS1kpWxFu6PaA1D6+C0O8xK/7ldcwgaulvnYqhD?=
 =?us-ascii?Q?/Txwy9pBUCLphSx+M/Vvle6WeSC/71wuPIy9PUbNE3vfiKw0od1P5l6heX9s?=
 =?us-ascii?Q?Boj2WiWFJ52gxY8ZiwGxHtzzaViIy0LVgbcCGJBeqtDPTIrDXz9u+/EhkwiE?=
 =?us-ascii?Q?8piyNmo5LTUB6AJfAmcK7RJuR3bTgrqNxk+nO1sjiFIcCHvLxA3V81rBlyQf?=
 =?us-ascii?Q?bvVOz8uNZZ+oenmqRcDE0vOPWvogkULoxiKATqyg44GWWBHhnDyrzB9eOxQW?=
 =?us-ascii?Q?l3vwREnpwiauLcI1sfwexioheW349Ng8sR9ZUje2geO43oEy1XyIWUQw1wNM?=
 =?us-ascii?Q?ub43tZ5BwYKiaqAw7cQ8mpeoIPZm8ZIIpAoKnTpHTLxzUnK4+N8CzAE20ieJ?=
 =?us-ascii?Q?Gn/2Mh9IFPOCv+lCOfXSLThbgZnAawT5/2MS7EwL+RL+0GlasF2EB/QxUi/Y?=
 =?us-ascii?Q?g2zuL2M3wIG+zKYknrkx/3zIisEo2XaKBC25eABes35njMjfBSffqHWsjP2y?=
 =?us-ascii?Q?g+5Nfzsqnq2ucFzKqrCHHI/dEfe67MNs+cBdGEuyF3q7jttjACEB5v7d3tGm?=
 =?us-ascii?Q?Mx7UdSaSr74yY0aQzDUkYVxtpR+UqpOzDjGj6uehzTWaZClAjCeK0P/MBfF6?=
 =?us-ascii?Q?jFo9zpyyrF/D/npZY+f2T3k6Z7PAk7Rkf6/A8Ik30sBrYEI1EQe/kergV8us?=
 =?us-ascii?Q?4jAa5taTZkymF5RLtc2ojkGo4EbE5nDPAAPU30E/BXYNVRmI8PKxNZ4MqZYg?=
 =?us-ascii?Q?xG9cy9GFomVbKQgY2KGogXcplyj34j5pMcdRSO4jmTLnAkE0wX90C+e6Qwly?=
 =?us-ascii?Q?zzTtIEu2BRk7kJ6Dj1fzZ4TW/9agGzAVK0xxErmZRVdpLiFpdo/V9d96dKsO?=
 =?us-ascii?Q?a/9oWnK5V2PWst9pccjSRchwoElLm9dWxsXQYhp+X+TU8Zg7/aS2L2za9usM?=
 =?us-ascii?Q?xttW7O712YSf4ZVZUwCMoOwnHc8MoWBLiFc/wuSqsRPgHENwOek+Hebz2Qx6?=
 =?us-ascii?Q?roxzpqSe+R6rYJnwTEQvGsSn+6x4JVAmk2p3dOjqkaYw5ZI9OYcN7aD89i9j?=
 =?us-ascii?Q?KbX6bVJ12R9nhLdFyuHi9EBKVBsSROE5BteVdijgxOJSGE8BmJAxycANyLaV?=
 =?us-ascii?Q?PGsyTF54O+UAWHpwHmP5fUC/8HdT7tTT0SfbAp3s98eVrrl5iFFOeEE3AauS?=
 =?us-ascii?Q?vweFNVm73j02SS0IYRuEsPJDt9MnhE9NRuIdIJQPlsOCYI+nGAAm0IhVhTur?=
 =?us-ascii?Q?i22BgV4GVzRc8pkc3yRKw9d92NTFX4fuGnED4sqIzbjWzSQLLirTBs2DLnou?=
 =?us-ascii?Q?Or47cMOy5M6YCtI5+XYqfTksUAR3oqZWaVR7Z5pP5L2OJNYtkJbgVLJjgmTO?=
 =?us-ascii?Q?BzUx8nuuKpPQ6e0DxlVz2isC4qwshaux2lC1uibOUPZsKUbrqXusJAIcecIZ?=
 =?us-ascii?Q?5tSKlDwaEBsJW6r/aM+++WgemF+TUsyNzo4ne2vI+9JXlAdjxIavdGyGBOSw?=
 =?us-ascii?Q?DhUT4yCTgw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 187f52ae-e2ed-4fb3-4222-08df55eb16cf
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 11:53:50.2596
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GeZeCCVbLX09fn5mjTZ1JrTADnyy+B2AwAFaRIcEpKFIT+4OgFlwRdWHunzFZJV175yuHdkUDJsCrzANbpg8yA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAEPR12MB181460

Hi Rong,

Two points on your "leds: multicolor: Update brightness when reading
multi_intensity" before I send v2. Neither is new: brightness_show()
already calls led_update_brightness(), so both can happen today through
a brightness read; your patch adds a second way in. Both are from
reading the code, not reproduced.

1. With a blocking setter and a getter (the G13 in hid-lg-g15), a read
   while a brightness write is queued stores the old level in
   led_cdev->brightness, and the next multi_intensity write applies it.

2. silicom-platform's getter writes subled_info[].brightness, which its
   setter uses as scratch. A read during a set can change what the
   setter writes, including the final off in led_classdev_unregister().

I plan to keep your patch in v2 as is, unless you would rather change
it or leave it for later.

Adrian
