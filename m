Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796762321;
	b=vtOZzqjt3RLRqE2BbDDJGDCRDZSlqvSdGWCcqZXKvk0EDxPmGsoYSGcb0UvzSQ9Yg9ak
	 YXluICBbHDDNdJ4XZbm3lCwLZI8Lwm0Yr5ZNFPWxEVH5pwJN/SPQkdR4jj6lLivp+VrQ1
	 57WPccVZ+OoSQOV7umtmOj+OOR3CrULubXv58VmuX4w0chPS87z0XQLplSIf+fkziVgDc
	 UI8HlYrXp3Vq4HQN7r+T9E3OcPL+xjh1BoyOS2CtaywK/BZzT9gHhDIxGJBpR66qe6n9c
	 d7vjN0xhmftxbyO/bBOTaSs9SSDZV1bRkwafx5Tan7i6FwiFdyS5RoYSWGq0cQPs4bA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762321;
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
	bh=PI1jiltUQasy70NhUlL0Btw6lCTpZKl013XGt1ufiFw=;
	b=LQk1KpZNiWSbkDYxNt7fcV5Y13ONLVvuMm+6xdySuKMyhcqM2Yo05suPq+1hA0lzl8d2
	 d3O0WRVOJ8vEtzoAjulVNUs1R6P9kzqUnZ6otTCtcl9mpJtfWQzbbBq1CHWrDctIp598w
	 U4U6w2dC2u64nLHImJJ45YH1vGX+73f3Q+pEIUwFg+ebPRbJpuJR9sBwllmEJhsgdb11k
	 hluxnuKPEyFnaT9NMeylNiHyRTUBFq9hcBSzKhK8yOCiHzwdXE4lOneZx7vIWEATFObrR
	 LkxAV1rCeJczRXB+4ZilYOwe8wT1geO33vruR0MoFzjNWvTP3ivw3aTjFT+WAN6cjDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DHYV58Yt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.55
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013055.outbound.protection.outlook.com [40.93.201.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B24E606A33A;
	Tue,  8 Dec 2026 20:38:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B24E606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DHYV58Yt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hdA/G6yCUKm+om9K3Fwr44coh2Lxjb7bx1wzQ6nKhO9aTNs2ez/fNGKzZSapdVK61QvM1x3Y70f76LhgpS3B7KT6YW+c4Juj3bpa6LgtPmSVpuJxAG9CIhtybQ9ApCFLMfRnhURqY9qsziDfqvdBtETRY7WkWa05HSep3IEXBlUx7iaFmEaqaIXaK47c+nN0qsaNhWxx/P229yIrY9KbGLlBTy/0Qf5vNZ0N5HA56+57NlzJIUkTiwXBdery+WpPdLQZyIVX4a5LZOUgQr9v+CS43I+DM3aNEVsPUznqQyQtDX/Ufsrxb0foCMF7yrdw400WpnzDPfUd1NyiYnn30Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PI1jiltUQasy70NhUlL0Btw6lCTpZKl013XGt1ufiFw=;
 b=MA6g3Ym3r0EEeMGRJOHIFxNnlfRlbUYGnX3qvKZ1oQ+PBoKTndMeFNNvHd1ggKPeMZQFaaFHlxPJvL+PCNTRK+9C+tsM9LHprzVz0IJCoxOt/TxRgxwgPQpD7h44oH2SCQoQBQ1wxeLTeaw94tlx7D8atHjWedeS5rM+MRMkSr6ie2K1SQjdnVPcBKouj6Fax9wOOOAy+S7Rk+512UkApWSvzyV4e/9sdw9htcLsG6purO5l7sZi4udiCJ/IupxeKs09RLKEE1mzc5vfrml/HSIalLxKO38CWh94lHLI4bk/4gt67Y2+az2HaPVp/K0EL5xMzMT+RQNgs6GFov7BtQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PI1jiltUQasy70NhUlL0Btw6lCTpZKl013XGt1ufiFw=;
 b=DHYV58YtqSFRtAbcYvR9RoNXVDgCoSOweE1fyKaohUzYxcUwcNNKxZamYiaB2moAgz+mrfQeaa35wSLqDQdOnTdAnb6/sy4MosDpZ/h8E1S75kVI4ZNhzzw+OMjXk10iIVAFXkSFhhgTocK0SM1nBMdljgLVlcOsh9NWEsCsaddMjqPZ0FLJ5G02BnfWkbEc/J+maU8TbWK6+SvXBYtxSLw0D4Zt6CJki/Hv4LU/i7hejODczW+e/p4OMWxTdlsfG6WeLLDpvkb3NNMOOZ6bjl+oxA5TKyhISnIFslIMj2wMMg3Y5tfY+OuxKmOUnK9thOmdbc0wi9418zCJiapgZA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by LY0PR12MB991900.namprd12.prod.outlook.com (2603:10b6:404:215::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 20:38:37 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%3]) with mapi id 15.21.0688.011; Tue, 8 Dec 2026
 20:38:37 +0000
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
Date: Tue,  8 Dec 2026 21:38:33 +0100
Message-ID: <20261208203832.1813551-2-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <875145c3aafc573cffe893080fca59de7b65e804.camel@rong.moe>
References: <20260709101210.104975-1-david.lee@trailofbits.com> <20260709103011.60FE51F000E9@smtp.kernel.org> <20260723112813.GA3363113@google.com> <20261207-leds-unregister-v1-0-aambrozewicz@nvidia.com> <20261207-leds-unregister-v1-2-aambrozewicz@nvidia.com> <9657f122c07b9a933632d2447112b9c5707a79ff.camel@rong.moe> <20261207210156.3639516-6-aambrozewicz@nvidia.com> <a4da758e6ede676db923e426cd8508614a751cd7.camel@rong.moe> <20261208172701.523788-2-aambrozewicz@nvidia.com> <875145c3aafc573cffe893080fca59de7b65e804.camel@rong.moe>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL2P290CA0002.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::12) To PH7PR12MB5974.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB5974:EE_|LY0PR12MB991900:EE_
X-MS-Office365-Filtering-Correlation-Id: c8c60f21-0c8e-4028-5a13-08df556b3c50
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|7416014|366016|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026121527099003|261021121427099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	KgBq0/WBO+7YL8imLAXZjhPhRijKxaEe2jK/1yM0lFSjqbJCcSepRC11mKTJHvW8ooaFD6odqY0JbQdkxkSe/nfoxQjMLL+ZnQuXi9UXAXcmI4ogBCrCGVrhm4glDGyyc2fM03zulF/PWCDELmT/uFXwFmAZRNvHGlljfubsKoqEePEhKSVI6zTZVz2n2Dg9y0idWqJmZN4kbk/YJRp/9j0BzRG+gDx7CgwfXR/UueGfx70g9EIFFnxc8Ge4ASOooPU1GZ8+F3E1JPFElYqqD79gs1xv4L3pNvMOS9dTfFFPnaXGSycg5HvDF2Jh2FB7ZplCRxn5CYMdNvhkwLMHW4XxwKPIYrAjRV2AKWj1m3r2EzgtFkitysJ5I7DXAEDAZ7NPY+n3qAr58iXT2IR3bZO2rsaNkvlpQyd9EvI6hwvGwSLUh2sLZ4osKFrSthRIjhmGP9N2AHFuK/DKtkqp+gveTDfSKgigzTMqasNGn3CJwS8qwD7itkpAvmX1oRGlReeIS/8Z/gPDOWRp9ExVvxDeBWxow3E4GHxKS1eMq8OpvSr1PGFkOVOb8MoEKPLjRuEiRlnKFzABDIcxrK5t29m0+VT9zzy+5vjt1OD4N1OIOa350moyLvvnpwj02cOA6HxPlWuQigZ2Y1ETSe/+XODDu4moyFwYVYHXR0mUIOc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261021121427099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?V0d7uvS5JcH14Fc9W9xy4U3OuCuPhsLGMYxnI+JFaiKlAC/cKFKLaN57QXKA?=
 =?us-ascii?Q?N8zJbVx9Mo3xQBpJvgSuvH0RfG6B3+KcrtPREqRM4feXFIoVoQ3W9fPX8J/t?=
 =?us-ascii?Q?QaAMOT4+xS8dTcBEnqjCeYP8BAeD6XnNsc0Xzl/HUmnU4YlnnxpV6Nu+Qcma?=
 =?us-ascii?Q?AwiGwizDeL5Zxj12+DocpLhgH6dTMu7JM/324BY5nu2sL+N4y7ywt9YmUj2y?=
 =?us-ascii?Q?gIhGbf7PlTanhX7oepAvP8FTp6dTZwczWUXsWkeNu7qLkzezte2MwIzk8Y7+?=
 =?us-ascii?Q?Iiu36mMtw/KfOQip6if7pw2KSheab2FsNp5O5n55v/zTQvi9M1ychbPBn26p?=
 =?us-ascii?Q?uSRq07KTt2IYC46DtOqQ8+x5H5dxvZCUC0To+v/v90leJQWPpPCjaVsZeXtP?=
 =?us-ascii?Q?LBLlAhzZ4s/RkvoiM9OZqeWjqK8G8QoRaM1SETrUIGypl8+WIBZfH5BSnzL0?=
 =?us-ascii?Q?TqKNq96vU0dxiX9fQ6lNGfg0OVgqE6BdycSQa6IMmnAwSK8UIdUuLdJ+CDlz?=
 =?us-ascii?Q?RU801qYCj+uAj6LPbtD2DW/AkPa5cLLtN4y88UgVMycqGkcBKOZEGFdV09qh?=
 =?us-ascii?Q?+8pZDNWkI+SNdw8CFFp565tifWuvbvThrGNCS/45VWe6F9umvR0dIOgZCshL?=
 =?us-ascii?Q?edLjZYd3a06rFWq+lJ/Gq7pdokniDNUBOcg8sbp9DWlFMn+UfR411g+KEq95?=
 =?us-ascii?Q?wV4Lp8Lk65cilt/Ozx5uaqG85ej2rm/U1ALMEqueBTtNYZx+OobtltzEkc5b?=
 =?us-ascii?Q?mo+4S1LB/khPSOkKv0AQrmNIFEosvlupHNVZZDTercdbZk0QAiS/pyt3lJsF?=
 =?us-ascii?Q?OVmDzPKF1B5asd/mfgnngzIHO5mBynzCuYDM5dCOZke/wxitNpTMj5AQYKLI?=
 =?us-ascii?Q?Axq60M3VvTmWZ1yPLlC6hLxK6cLGtQAnjEp7sV2+ZDAmgXy+4p5ld6peThts?=
 =?us-ascii?Q?Cl4uKqd9BOaZ5P3bSd76lGfju7ZqsQCdmXuOgfJyr5t4xQ3bt2nPWUNOjLT8?=
 =?us-ascii?Q?3F1sUioFsZAxIB4UBTSuR73ScrZz1tFq3dzpuqm7WkHWruyP3YCTPLv2DLhx?=
 =?us-ascii?Q?vCgr3b24PRQTgL2oqSNuTe1E4Xjf9+Bb1MuZBo/TjrYS01TwAipPKvFZWWSO?=
 =?us-ascii?Q?DyEnYr1vYYoj+jO1DgSfnywNLG0hl7J8i/22NV9S6jlbC58Og4KTpuNPGxEy?=
 =?us-ascii?Q?z3Nkje8Vj4EVZLYgc2sDkC3LZnQIPbNQ3V+9qPoQECXzKgSRo3SKJ3FVkSdL?=
 =?us-ascii?Q?0TiO8hGN+PXs7VWOez8hzt6AigQI4C2j5kRMV+PLAQrsJEnyoOBJf3d/9wJC?=
 =?us-ascii?Q?LZfNOIiCUHur7qk9BuY7S5RUtNvX+PgXsKjUMRzfPwQhGZjMnnm7t66ub/TB?=
 =?us-ascii?Q?SLfVXI3M7PXRIJKpjggD0vmVuWmu4bLS4NKwXvk/orBGTg6o4aRAavFZraAu?=
 =?us-ascii?Q?8WrIyKwi30Yt6GsPxGwLC+Wwr+pxVABMUYLxpchyuW7slgNhH9F9Trv/J40M?=
 =?us-ascii?Q?FjjDXCFavy9wtpqIr9bc2Ra3DDRsh5fb9rnyvFIzlrpo7AmwBe238GMfY08m?=
 =?us-ascii?Q?F3qIxYu4qATjzSF92LtyfGSG/AjsPOR/xTyqy5rzXukyAVkrVA3/IL8RrqHm?=
 =?us-ascii?Q?k2RyBeV2qQDakJfWRrd9aANOi+EggijRY5PYKibO+N0aZbMyp1vT/zVZMjyn?=
 =?us-ascii?Q?RgMKrSgtKZVIhgCsrBibeIRLN3qbYpmBGsTxZFoKlRDQXJgO9Iki73HPZ1ag?=
 =?us-ascii?Q?ELxeuRoNmA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c8c60f21-0c8e-4028-5a13-08df556b3c50
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 20:38:37.3436
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vR92rLJO576K5Nl7FTyFmBgvgoJ/IMZYulBi+sUCTITvZoCZgpv9hskr9ILn35FE8qcrWmKZdPM7/6DIZFriVg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB991900

Hi Rong,

On Wed, Dec 09, 2026 at 01:58:13AM +0800, Rong Zhang wrote:
> Usually it's preferred to avoid back-and-forth changes as long as you can
> rearrange patches to get rid of them. For example:
>
> Your PATCH 1: leds: class: Refuse sysfs writes once unregistration has started
> Your PATCH 3: leds: trigger: Do not attach a trigger to an LED being unregistered
>   My PATCH 2: leds: multicolor: Adopt guard() for mutex
> Your PATCH 2: leds: multicolor: Refuse multi_intensity writes while sysfs is disabled
>   My PATCH 1: leds: multicolor: Adopt sysfs_emit_at() everywhere
>   My PATCH 3: leds: multicolor: Update brightness when reading multi_intensity
[...]
> Does the order make sense to you?

Yes. I plan to use this order in v2, with Cc stable on your guard()
patch, since our 2/3 needs it in stable.

> You can keep my tags anyway.

Thanks, I will.

Adrian
