Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796947394;
	b=HPSKFsyqZwYQJIdhgsmYWDz+cOtV416/SQrhsderpTyDbB5JLOQjsU1Mu12rBHHH4+EJ
	 DoYuij1J/wI46js3FZP+v+on09Phz19ucvRAMCEIXEZlssHy9ijgDzTvl53arFsAOAlpd
	 /OMKNsIy+Q9esStJZppV/uyaLNoggnIGoiQonVhABn9Q8D7vfa50UJd01T2TIG0/U7pAk
	 kjvvo0tTYkz0uj8HMkzTgb7lFQDc+FjE/YlCP0liA3fY1JuxHnFB3bs/4ktySSegwbNGV
	 D4ckSKBgmQrd9qtvRJeAtKKR7GdKzxSAYNUofHmQRt1hfU5XmVfrjeZYPMh+T5Fwuzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947394;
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
	bh=kB6H21N9x2MTy5lztz8KYwc8K8HAYRm6TYXmb9y7zos=;
	b=lNfCCi72y90POhyHUry0V5lkinM2BmzqQxQxVMmn8vku5sxyY+1HcFVXMaBDpDFXRY33
	 fEPhQQgnY2vXBCahNZ0NHw9EypDJzKn4tiiDUAAvBoKVhkVamLWnj1KOQwSjA7jI8U5t4
	 +mILqTFmjxLU/7UznkCVwpsm9lQzoKQh5E91FBQT0BNwQYnyTZIzBnFDKlGjkRpgjoaNS
	 x6UNkh8ANgOMEJwzD2Lr/PwJpfrPEeALCXLy8v/4ST0li2kTgbVPebg7SYsRdL4GdCPX9
	 Da2PHazOXU3ylLdM2IL/vj4a0RHwQIL6WB6jKaBOPkuMsiNxDUG6B0bplQV61nG15Yg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Jua7mun4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.18
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010018.outbound.protection.outlook.com [52.101.61.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D6A4606A339;
	Fri, 11 Dec 2026 00:03:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D6A4606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Jua7mun4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KRzfN/JBvRwnCyD/Dk0TT8pvSOB0rvPjG1U2C/sYK6CFwUSP1eXTrGHs2VDJkCWSBKk8H8d+iNq0kDnQBvvZCrZ04ZsQuhXTMCKR6xIT9Ub36AMASV0+usz2ygrNfT3bhQcS0sTApchKXk9A9O4IYd9K7JXFJCi60jd3zituJXf5+PnTLXVwotoGSFUsvrv34/d4R9wcgjEvJQU5dbg4ZSvgdrSfzYhHdxh1h4rz9RzVO5ZwJUJ6F/SqU7treaNT75vIrjqwQdl6R7NSwgMbiiCUeicL76XfK9IktB6RPclqlB+ZqwXG1a6BKLL9mxE6yz6+Ye9kzbbuty5asy7hNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kB6H21N9x2MTy5lztz8KYwc8K8HAYRm6TYXmb9y7zos=;
 b=AH4Ekhp9g8fEFK8w9AcoXl4ZC4YjMbPmvjQJofdsoi9wzCwymXD5pJ6b+QCQSl0cwfrD8UURnjpusu097YkZbPzjHeLU0nqVly75r/Sa4xtd+N0VkPrcFygGlsvEq+RxYaktaszJ2/XKZFHSTT4WfKgtNwxJAf+4yJM6VItETE87vGBdE9uf1KS0JhXYB0CAd5eoN/JHT+HID3U1nfj6LzBJqTYgM2MAOI5Qw+TLCc/4x4OmFuuOJL/9I89TmLHcQjnffSbXGoQlH++N2YetPLTrA5/qm6Oq15ZX4oi6q6sSEkbfjBT8vjxft5a3By1Wfz1qXOKIipPxjBcFcMbFuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kB6H21N9x2MTy5lztz8KYwc8K8HAYRm6TYXmb9y7zos=;
 b=Jua7mun4BJ3ONsZW1LcXG1qoCBebDLOKClpo3a5njNT6l9T5i57fnOQ2x0VgYFkTP3mI/4ohEMvlUfx/bUi8xvuFWYo8Jf7X96n/uq2PUtt12h2pZWHLIphsnijuEUp6dxpWrCykMq0da9PHoZSo1tp4xhTLj4EDZIWbgVpXtj/aQsCi6AbhX5/ZUzYlCc6zcU5BP4cWB7Xal+eDrs5TdhMV9CJ1FzPDQ5KnkIjsCv7g6K+jkrKD8VcoON8gYUwbFWDKLVEbdkoMeM64g+6S/1D0rgpNK3LhoimoBZamrdtTzjA4A/xF9h2XDQTpz2oTgilAU/C5dGqXvwnGJFQMpg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by DS7PR12MB6096.namprd12.prod.outlook.com (2603:10b6:8:9b::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Fri, 11 Dec 2026 00:03:10 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%3]) with mapi id 15.21.0688.011; Fri, 11 Dec 2026
 00:03:10 +0000
From: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
To: Rong Zhang <i@rong.moe>
Cc: sashiko-reviews@lists.linux.dev,
	linux-input@vger.kernel.org,
	linux-leds@vger.kernel.org,
	dmitry.torokhov@gmail.com,
	lee@kernel.org
Subject: Re: [PATCH v2 6/6] leds: multicolor: Update brightness when reading multi_intensity
Date: Fri, 11 Dec 2026 01:03:02 +0100
Message-ID: <20261211000300.2073871-4-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <9964ccaf406885e99e2a90d7e7f7ca412c299e9b.camel@rong.moe>
References: <20261210-leds-unregister-v2-0-aambrozewicz@nvidia.com> <20261210-leds-unregister-v2-6-aambrozewicz@nvidia.com> <sashiko-outbox-260850@kernel.org> <9964ccaf406885e99e2a90d7e7f7ca412c299e9b.camel@rong.moe>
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB5974:EE_|DS7PR12MB6096:EE_
X-MS-Office365-Filtering-Correlation-Id: 0e3e56e2-7f9d-425d-151a-08df571a2437
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|4143699003|11063799006|18002099003|22082099003|10067099003|56012099006|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	LDWb3XAB70JH4PLuO+ysv8l8WPCJ1nlWPoOZq+OYV/72y1i4I8V/grvR+khJGzInQgTKSNclLduy5BHp7g1H0WwJsc1P6AOvW5dW2T298Wc97IPV1HXvEd2dDOmL9GXcFfyxmCDTcI1nmutudqRghSkeatc53mVYD57Sod/7T5AwzfVf3ulWiOqqt0dEf4sxwFzYOaFXX9Mi6U+t2TnN1LjaJCXrCOIzkUnv2JV3WS0OSTbWpgV7phk0b0ifFU9tMeHgnR6PY3otuBDAWXXFggZYQOA2Jhlr394M7LsH4oTGtZzJiEjVug5Yh6jNruahbtZsPGBOVYtpy4ClI+rsBOYSzpD+2t2UQLSliAXvc1I6IlBuq6c8p0qukMhc+3xeGIsa1McO4XpuKLXYQWmsaPSjyRn3J8lHekoZXyC+vWkwH/tUN8RR4ZDSDU47T06MQG41OVFliRf9SECCG8BEVumFNYdhv15YFYYSUtOEmioOZHPbhyFOlhds64q0Y+dtVc5otsHOJ+5yK4FvnUhOY1A4R9JxowRU4VzHZDOGE9fljJGZc+6wWYKWG/Jl4mSDD8at6n33gie+OejouXYbh3L4b4mrp3q8w2PGgkmQkUJl4pg5lPp8RtOhzfGTfK5KjVLJjnYjgFtRQIBp8aDTxeuEcFUm9bdSqqncR2uGUXE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ZuCFpUrYNbKB6s/oudrLWghk2L7QhFCuaHMNyigWC8hu0Gfne7nmWLTxdVlH?=
 =?us-ascii?Q?VtKINiYk25zXpNnnlGqdkM2tcgxn48Ix7vinAvatu61z9QQIzB6t/csWDRvu?=
 =?us-ascii?Q?EhJPeVkxkd1SSEPmd5Oq3ReoeU9AxcgEj7FvxdlPsRiAat61qR+j4IBMdRBm?=
 =?us-ascii?Q?qsYm12watLbySD1sc+PB0GiDZQK4izsW+eGcut2FJjy5No3IwIr/RXuOoj1U?=
 =?us-ascii?Q?jimzP7sFx7qJ3z7XTKPH7ljDpTZ/Z3LO18alA2uR0mK1kASiqPYEVFqfKxQE?=
 =?us-ascii?Q?HrEOVMnL2RvrgMgXPBEBaVIolsqw7QSjfC/H43ZtbcBprNjcj8JPaoyFrNeZ?=
 =?us-ascii?Q?YjeoHfD80WFcZg5C+/MsF4c2Rzq+jIZweuNt/KmTT4s/s+WHOq37SkGP9dXU?=
 =?us-ascii?Q?my9OFO7MUQdI1x6p1GBwBHSj0pRPibBOJhIdU7fcA77AQxtOAw4VIRteqK2p?=
 =?us-ascii?Q?htQLFz1AACSJdzS/Z8otgjrcoylXFjVxbdLoQVv4h7x8Bnbbm+NOZtqFiGcp?=
 =?us-ascii?Q?BH3qPLnF6AJpOAQ0xIGxf393SlurieruywfFvpFCl9jUZY9ORiuJg7FejyZe?=
 =?us-ascii?Q?oP/zT3iDWzmCmJfCcV5uG816v+ZAS1nP0YD4aDmi0JTOl9otvvZ1dwBtdz2B?=
 =?us-ascii?Q?MmcHadFgxmOxLzP5yXq7vT/r4u5Hhretj9cNN7DQZuwwBpa+PLl8t60XQbqN?=
 =?us-ascii?Q?TSTqwZqPYfjjtJSuafjNTI7H0YTNuCAQTrC7mqUlvhSY7MEtKhAIDvDmcssO?=
 =?us-ascii?Q?oDpV4jXv5x7gpNWTTjFFdFfOXyyNogbPrKSrqBSarOTqUBY8yiom8UhH3dw8?=
 =?us-ascii?Q?xTZ4L6y0gmR8p27a6aXDc23kGOg0MgNOSbWtOiZXSQQZYw0cjOQjE0K8Nkqf?=
 =?us-ascii?Q?cUdXFRTDszAYAHweBYkeYd1Q1oFJ8oMRx1RZ+xMfOGaMYZCw1lkwkqXmXjK9?=
 =?us-ascii?Q?Fs9ogN3VOZFJk512pp70155l0/FRthEj2RAkkNeHEMrPUnoed/REfSkAdKqk?=
 =?us-ascii?Q?4uTzUdkXtIBvLVWnHe1aJ8E6vWsSqgbXcsEwVH2xZXet+bDd16RhuhPnC+wl?=
 =?us-ascii?Q?I+xKVdDX6jEGG8Ai1F2TRcBr876sDV24aAqfY3oNEwGmaMOLVCJ8P5oxvZvR?=
 =?us-ascii?Q?EGcQIIxyYyZ+dk1EAHRBmQcSgLQsMZn+bINLdC4DDyCzo0v7DyNn957/pK9H?=
 =?us-ascii?Q?FajcuH2+p+7qyb4IHctmoXQUQN49AaM9Y8xnoeWNmVYR3TYZ+K9SvFQCu8PN?=
 =?us-ascii?Q?ySZnEnCALjO+SHYdMDY5c4aNA7525QDp++WzPQkOQh69zCB+6oiGoTNLFqWG?=
 =?us-ascii?Q?X7GEWnfyyOsldysCLrNd3xsEr4MrQXJCl4E8GizpLIk6UVJnyXFQe1bzeT5O?=
 =?us-ascii?Q?SuvDXLPfjCYPfzNwUrpBhs/RTsHBG3QarxYQmeopUYap/Vsq4dOE27b6GO0x?=
 =?us-ascii?Q?h1y7UzfcjJf5LcqNOI3NsS2HiuYQZT9WPehbJe7St1p31D9xuq7+cvAVfFx+?=
 =?us-ascii?Q?yP/L7ieByuSQKpKS/BGIJ888dR9/uwCy1mo5Pye5CP5dHFngrnnDaN4FMvQP?=
 =?us-ascii?Q?8NeymvW0wRRwW1LloofvOxH1N0iaojfH2r7J0XAPgLbPgej0ZhDpvjZZCacf?=
 =?us-ascii?Q?gkqLMLymr4GBzJx5wHiSvKzQ8QP2ovPqxLrpBJOHwO9aM5uPwcf3OVp6XeZC?=
 =?us-ascii?Q?uwFmuCZSYQAGYqx7foT+av4+oSQhTyQHbaHC6+CKM+ncdio45pqg/SPCjeG0?=
 =?us-ascii?Q?yuhOrmkHCA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0e3e56e2-7f9d-425d-151a-08df571a2437
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 00:03:09.9209
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MlkOLgLb23bT6LpnaR24UWumJ5XoHVNRB1oBvTb/bS8cLIGvcGIMZHhZd1YvJB0XVy0z6o+TsXYaA1DG22f5lw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6096

Hi Rong,

On Fri, Dec 11, 2026 at 02:49:45AM +0800, Rong Zhang wrote:
> Too much fragility has rooted in led-class-multicolor's design. Since
> fixing it needs more work, I'd suggest you drop this patch from you
> series. I will figure it out myself.
>
> You can also drop PATCH 3 if you found it troublesome. PATCH 5 should be
> fine as it has no blocker (though I am also OK if you want to drop it).

Thanks, I plan to drop this patch in v3 and keep patches 3 and 5. On
patch 3, see my reply to 3/6: its stable tag does not break the older
stable trees.

Adrian
