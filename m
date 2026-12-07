Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796677334;
	b=J87xusz7Sfjr/hpsDRsIRLRzKsvF+wJ+AVt2S8LdDUflYthqAEsNMQZ+PKWEFm3Sd9/U
	 TzDLYvGp5k61XrMUdpWXPFp4gYfZYoU8uMn80hqg3wLR4hOJebHyYjbli6lJHxMvK8zpq
	 K2hQdIotDh8lM9iz2M8uFIZNUHRybVuXHfMFuTnphw1Xt7GBbqVoHCEFKYFKho3tKyxwr
	 i9e37YiLCQ6yn/me51tDkNDb5zli9SpPReNkzMEMH+u2xevpUtmUzoCa39oXoGq9JYTbC
	 QmbK7LTM4pWMJQcPwWKJd51LAhxRqBtj5wuUr+uCIoy5VDZT09uuhwxyPt0MXfnzkKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677334;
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
	bh=XMojsAYVpQboIZww00m8HSLajq/Qy+miqgPqcXxChFc=;
	b=BY6eq0fPr+CX08D2Y8BCeVDozQ/FQ5UOzgpt5L1FvJl5SAcbkxAucaIxRoeUXJOCqfVD
	 H2XCJdrdjBGACwZ46b68Rp1v7iss/t4CjIq8+RwARKE05WYb7HGGG83gwfNx+Bd6p3htt
	 neK/0w4Ih5l1NURf4vJOXsUSbxQbyjtLPIuqC5qRLS5eAQkexl6mh2YaINqqh/d9ykR8G
	 Vd8w57x//ZMIz/cUZ6IirWfKW3yEJlkL2Uv9S+9CD1MxBak6yxZFuCFbRjsCGTd2JlF3a
	 ovO1/ibHfUv8zYJzsNU/SqNPN7uKHrLrnWrqGv2/0Dt1p87UUdnIG5zjy6hp1BNWUIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="AEt2ta/m";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.64
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012064.outbound.protection.outlook.com [40.107.209.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE7DF606A335;
	Mon,  7 Dec 2026 21:02:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE7DF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AEt2ta/m
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ecb9WkfVvNtNSJZqw40ngHo265XIwSwukyTayLUizQ076nZrUZq41u0cT02VN0udbbq9NCIqAyl3z1VtfEtnswAV/Oaqp4gnaEv6yZ2libAFOIcpjp4Uj4sZL5e6ULhrSQrTfq+TjFigK6EMajTFY4egHErmRg5kDWtLq5KbTW4kftEFYOI+8dgnhuFFRjj/Fxc94CYLsjY0Y8qI225EuCH2m8fjljg9Aplw7OnnG6eLlr4VGPWFPACx69Eavwi6wTvLeJQQcNpVtQG/z9EPmR4hYhYR3X2mb5p8L4sETquC0RSQqzSMYAC0+RV2+57a7yhPx15BAzGxI2AzjasfVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XMojsAYVpQboIZww00m8HSLajq/Qy+miqgPqcXxChFc=;
 b=YAIA2DMvCZjWzevLzZussj/qRg0SUwy06jYGUDr6dR1iE1lEsZ9a+bhGbU+PymGAAc482soAWugKAaIA1jRUersn7T/Vv7aw7zgNZuExxj7yR6BYGdizADJCMOgBqAP5H/QGQzT2UgOYcyDZvlR9Qeo40ib7KncucAa3Q6dsgsMZCW++ZA9Ad/sfR6xHZmtoL0iTeie3pz2/V0Jw7BXl2gaky0ZGJFR81KMXXOoiQkRSgPKNZC7yOGiC+lLf2xLoASQavf4cibm8ZIjvOc/OTHIOhEaSvdwc1DVQa+rtIlCKtqFxdCNWQOAMVKPZb0kmlJalfc7oBg5z38D+ybH+Kw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XMojsAYVpQboIZww00m8HSLajq/Qy+miqgPqcXxChFc=;
 b=AEt2ta/mMGZib9gGm8kBFOWuUlbx5BzWVmnkPrJtb0XYIrZxQQxmUKg7SgjidOE81Dw8v/Ff8kamqIjba/UeR8+ovCfFZiTVftYvbqygzc7wC5Klg618CwV9XEAg46Zsa9zKOhR0tTw0oYh8+pKHfnDxJ3Xh/bmhjE+rp7CrUnOf2IeWDS2CohZ+WOHRtrMeHeriqXzlH013OJTybb+4jF0ik2RjS9ysCK4/CMxQb/1oOKaCsUEOipqumYONxiQryeTDA+GJk3+NULG3SBRf88B0Y3vadQRDpS8x3j5tlr+PNtS8y5Cu8Ok5ADwnU0nm3BANa+GJnlZ97xmW8h8XJg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by BL1PR12MB5851.namprd12.prod.outlook.com (2603:10b6:208:396::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 21:02:07 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%3]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 21:02:07 +0000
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
Subject: Re: [PATCH 2/3] leds: multicolor: Refuse multi_intensity writes while sysfs is disabled
Date: Mon,  7 Dec 2026 22:01:58 +0100
Message-ID: <20261207210156.3639516-6-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <9657f122c07b9a933632d2447112b9c5707a79ff.camel@rong.moe>
References: <20260709101210.104975-1-david.lee@trailofbits.com> <20260709103011.60FE51F000E9@smtp.kernel.org> <20260723112813.GA3363113@google.com> <20261207-leds-unregister-v1-0-aambrozewicz@nvidia.com> <20261207-leds-unregister-v1-2-aambrozewicz@nvidia.com> <9657f122c07b9a933632d2447112b9c5707a79ff.camel@rong.moe>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL2P290CA0001.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::19) To PH7PR12MB5974.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: fb11bf09-0889-4347-f7bf-08df54a55a32
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|22082099003|18002099003|10067099003|56012099006|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261022105027099003|261009223027099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	74G4JORRRFOEHmLO0OfOeRBUoOygappcxelScF4ySsbrLy0pF8u3oJqFzIFdg61BwjkG5lNl8kV8rmhJ6Nvvl+04wUs50bErpVh2+z43B1NjqzrL6VX9Q6wQuPxuZTAYT4yh3wWFEtmK14Gu2+9b/8xsxR+7AeZZjk5TTLIDEH+c3ze1xPNxNt5oRL15SqV/mFCl9YGcTOt5/OkDb4QWp/bbz6kKHHFI2J/b/Dyc07NCWaCT6N7VbZs4tuC9OS6hhv0Hdwl0Q95jH5ptvIVwwrVtJmbQBsmhftXrmy6JihQBtez0X427We7li+xt4VDbEN5mI/33bUpTqitmucsIIpz1IddZuz1qN06gVavNoizpekLGe2Ki87kAUF5ZP9mk3PCCf9JGrxnzAvKHZKOjab9QiKCrw5tE+Hm0WISi7wUQbxYYBI6wv4P9BhSqWAiwFUzLAaNwwSmvWm5CCfAdqXN4UdYkMvamvma7eE/Wy3A2S+6Onq5I/eMFhUGGUhKtFSpDn7Eh9tSiijKxq9uQmzGvGtPv3iaPKOs5Oxpqo8TIVK39X1siWwUBBLDvjOqf/cirpMjakHEncFE+qaGb22gqs/Px7O64956TGgl424mE5ka0TTzlRJPQ302MvCJqKLQtxng4tIoUbudEf0bh6LS+i/WVmfK/hJN6Sbi7l/Q=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(22082099003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261022105027099003)(261009223027099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?yv3/xR3nOy0RGhJm8ih3/9Wl5YU5kIYA02hnrQkg31/N37BKL82uforJjJ3X?=
 =?us-ascii?Q?3QVzyayY1TJvMmdnwdNU6EaAC/tXyPJvL9gxbOmU4IrTmZ1vGZldKbUyW8RY?=
 =?us-ascii?Q?rWDEuOog8OqIcT2cL7wj3mziSyk4cbM8cQaVA4GiqBA6Xdjt2oqkXL3TgiXm?=
 =?us-ascii?Q?FhOvK5FHvP50kPllDuGYnenhl2fIINOK2pFTZAqEw+A+5HVCXSoWZ0tXYYoo?=
 =?us-ascii?Q?igd7Q3SI+yYArCJGeq7qWralmxPf+IOY1e9lEfuYg7QBd4XiiWBtDVDL0fN6?=
 =?us-ascii?Q?JyXHkjrCvsE8XSUu2jhUJ86rMBPw30pda7ERf4ojjRv/7H7mGONqn1KQT1Wt?=
 =?us-ascii?Q?xtypITFtZFIM3Am4J6bI2HjA+VnUXA1HZpZctpStdEfisi3LNXa/8EF44a0/?=
 =?us-ascii?Q?WG1f/OzIMwx+I4NQvrr7atyJkwJoNgeUZ328kSHdaaaxfG+dHQANgYmndpku?=
 =?us-ascii?Q?ff7qTvIcuREla5Xaw911J63QftDKETPFBV0vEYXahovR21XdRHOe/jHCl+nn?=
 =?us-ascii?Q?VmhE3PuSnUYgPvQvuq8Cd0aBb+ywm/06x4PC9dZeqYr592DGLeo3TOtlQgF7?=
 =?us-ascii?Q?vLe3ny7kGXJ10xArimJ6iPeSDVhd+U1ndsA8hBv5vAyiD9UXZd1T3oadDATT?=
 =?us-ascii?Q?bv6pWHOB0jrri8w+DFXwa6o4e8eziACg4fgZZjPaRrYjH7EeYSI3FZBkMRkE?=
 =?us-ascii?Q?8VWqkAhJhZVuWo5Zj+pqpV+EP0YgyL6fKNWbXwfAX252ACEXumcAmPrPu1CT?=
 =?us-ascii?Q?rFxT+syNeWh5rzN3QqkLFS6ubxBTx4jqdCzgmdGClCUwh4s8pyv73CO2fwEG?=
 =?us-ascii?Q?0XbXBYo4A123gJ4QNE44wWSAYEfjO79TkP4SmwoFPueZR1SYIDoRMpnbxhDV?=
 =?us-ascii?Q?NOEGM8UUVvVouED4UfTmyO11xrEeZDdSEnDgi9vJaOMS5gGk74n0P1NRiwEI?=
 =?us-ascii?Q?C0pFmWMhquISzO/VNYLFZ/aQCfhmwixWwAEBGXMrbzB81jZO3HhySRGSWKs5?=
 =?us-ascii?Q?hSTKIEd3zsim4Oo6DTz8VNjq59HV3MFdkT+Balgu6Wh5EZczY45aCExE6i6J?=
 =?us-ascii?Q?jAgEZ7UIj7e7PX/ssoeQlqslqHLwOWX+doIN89yRA/vwK6uLIBw+Gt7LCeLn?=
 =?us-ascii?Q?NolSDQzXA1Ltve5dP/V/9UYPpmJMmGsFkhSCPK4Lf/wTiUUhBtR7T7OlNkiP?=
 =?us-ascii?Q?WAD7C+fYnxB5K++YUgtWgWGm+iKtm8Dx6UcGh53LqIeeQKGIAgplsy+FD5yc?=
 =?us-ascii?Q?uUOdeT+IMoMWgHShAfkFJ0xQgNNAREpbAD3C08xUUQfB78kdZN4s8ehDDuqz?=
 =?us-ascii?Q?1ea2CSYRoS7I2/4jglTICKQT19BA9u1/smTDt1Y0tfWqA4Ai9S/5IcH0fKsS?=
 =?us-ascii?Q?KV6/aKE9rGglOHFSVE4la8HPeoycG8Vs/VOe144nVEtIx+6oalwNVdz5eftX?=
 =?us-ascii?Q?9fvEd0tea3yHOYHz51+Oh8uNzfQmTnVTZwLo7NLLNz2ZS/6qy+M6LCRbCXo4?=
 =?us-ascii?Q?lJ66wmYRfrFHj3Nw3fYDVzsX880BUts/LmJTIC1Y0e89l6r+ixkPGzkVyW8I?=
 =?us-ascii?Q?sN4j/OFR9QGagvhCrP18MkQO1DPTJO1XjzQkOqKrul/tS6wCpBdY5kfesAiZ?=
 =?us-ascii?Q?sKyvcZpvpBoz1laJuVwOoozlD/PrspWVQiu2soVFtW8eGXVD/W6ltf8MBJeG?=
 =?us-ascii?Q?2E4VeFhm5E+PlzwPWbccRjHPsaASzAA/vsNqa/hSmN/FaKM5x+bDMRfTl7pi?=
 =?us-ascii?Q?LUP/yDCeWw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fb11bf09-0889-4347-f7bf-08df54a55a32
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 21:02:07.2752
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ilGRHtdu3iRorX8lCCE2tqb6qxV+wP1mIBCVjVxcZmJf5okcozAGYqaNDHOXl+1lUfgDoh7YX4MXGKCvJYZ/JA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5851

Hi Rong,

On Tue, Dec 08, 2026 at 12:21:35AM +0800, Rong Zhang wrote:
> I am actually planing to submit a series to align the behavior between
> multi_intensity and brightness. Since it will anyway conflict with
> yours, could you kindly integrate my patches into your series?

Thanks for sending it [1]. Both series change multi_intensity_store(),
so one has to go on top of the other.

Our three patches are Cc stable, and our 2/3 backports to 6.12 and 6.18
with no change to its lines. Rebased onto your series, it would also
depend on your 2/3 there, and your 3/3 cannot stand in for it in those
trees: it calls led_trigger_remove_hw_control() and
led_trigger_is_hw_controlled(), which they do not have.

So I would rather keep this series to the three fixes and suggest that
yours goes on top of it. Rebased, your 2/3 would turn our check into a
plain "return -EBUSY;", and your 3/3 would drop its own copy of it.
Lee, Pavel, if you prefer another order, please let us know.

[1] https://lore.kernel.org/r/20261208-mcled-brightness-get-v1-0-d21cdff48269@rong.moe

Adrian
