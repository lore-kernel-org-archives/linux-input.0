Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796183538;
	b=yNv2i8QAtvGqHnHfXn4cz6fkMpEUaWe/niRRscJgLGerQ9XEqPO5kx05bebetrA4sY9g
	 poRnnp7dG+LIMkJCCEvOHkHh7fS7Tt9A+TwvN2zyfseY4UcMyfhp3NFZZMNBoVNAa/Wam
	 ++gKG1rMvlBSiPF3s/iHYiIyTh964NaYkgTaFvwCUqbTuES3/+Zw0A6kVVb35B3PtBEpG
	 F2GtG7QznKNFWp/HThxNJXkMcd5JDr1ALW0xia5DZh3HUxWVV/Kjd2O5GKzRyNnxP6SOg
	 6Lr1i+QJGk64oNThl6VynyBZ+OSwfWpIEa61r7J7vaznidJ8A/8ysLlaECWxp6uY71g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183538;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=bDAAbaZYpco+W79hFw2LhJ+rrysDXnLqp4UCd2NAj/o=;
	b=UNSuHdp/0oxuuI6AwiFMlJq205tYfBOOs65mfyW0bUJLR4keck1LIJTOka+GtXtKZpe3
	 zn2FnR6oeyeDMulRyKJ2IDktlsON8MZWsM4EFACBZwPfs0II4QANBI2hu9rqJQdwdpQfl
	 D14UIbLJcCmbCy9DHqJ4KSd3dnEpurYcaCHFM2ZLCaAiigscUsJnkCf8Cx61+jKfr5/EE
	 tDy/2Ix/7uCbb0NFcoiNXpgb6avYtel9ggR6rV9iJ0I6UUBVc/xmgayi6Gd35UBwxoR5v
	 25CakS5HmSWimHofTHBL6Q6cbvGecVTh1P7QkWCt6M+uYuC/bhwUFGBwkcXBNycwZRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.in;
	spf=pass smtp.mailfrom=outlook.in;
	dkim=pass header.d=OUTLOOK.IN header.i=@OUTLOOK.IN header.a=rsa-sha256 header.s=selector1 header.b=aVHbgPVk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.61
Received: from TYPPR03CU001.outbound.protection.outlook.com (mail-japaneastazolkn19012061.outbound.protection.outlook.com [52.103.43.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB6DC606A31A;
	Wed,  2 Dec 2026 03:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB6DC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.IN header.i=@OUTLOOK.IN header.a=rsa-sha256 header.s=selector1 header.b=aVHbgPVk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JGJPxFc+k75N5uoCePJ3gg2H+jTvh6yDjgOJysXb3SNilgPsP8zGRkbwIFF5IxUdJsIVKhtrhCSwNo6GLIu5oNU7C4ElMa20WOvZ6dWgIh6CUdt8MugAdBzTo0IH28S1T8+h/awqAAXeD3jj81gmcCLobaFVqjdV3E8owr8Ccz3QucsKxrtUpgiahVVZWnincFb3l8nBioMhHG+bI1CSPqV0KkymwCsToyfOlftI2uMKZ0LW5EbOAgVkfTAgocfOmTD+cuaHoBcOZ75DnBatloKGkXL0/brTzvFUYUwP0jf6lyBnyFkQemOboaNWTnnrFYNH74LmMSqtQXqUzrgV4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bDAAbaZYpco+W79hFw2LhJ+rrysDXnLqp4UCd2NAj/o=;
 b=xVdB4yMrq9Y+XDhwTVJyut7b+RUtw9K9oFHwasRia3hRp67KLZ5kZLPwn7rc+/3eeeEiSCz9xVyrZ5pkoEeVxAyKvLlpuMkxHP2k/0YQ6XQSdyWho5/gkyOQndD1DwRhufbkF1fNC9zvxPOWlM6z3egGo4uJr+h3YY4x7J1UTQSoaT7ZrHFlTavxbFr4Vz+IpVaKhNSAKdOGdK9sc3mgZmz0K37e1wBSjbsVvrzckf6HwSDOIELGxz8cvqSnfJ5D/TOT8WxuaahTr+jQEn21gaHW7bxwEpBYGjIQXDOqrFetPfdevhnqrVJvqmp/cMfuNgEtwQJKaLl3pr+nFaZJzw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.IN;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bDAAbaZYpco+W79hFw2LhJ+rrysDXnLqp4UCd2NAj/o=;
 b=aVHbgPVkQyLjejSEqOuetnDdLAqn4BbxjSMipfrjVXL+UWWszm11aigkmsUVeWyEJBmZUsx4cpi9ZqiR3/EkrroDEKujl1TqY4KsW6l1j5ZJlZ3kBGB9WvNodtKBycUNVWWgMQYeBfwoYj5o0xTcqvr7sCiNL10DlvVVdLsqHXGR0lVHrlSHCatrBhjoc+Zk6dpo1T5H+bcFUvpBtAWCCfYmkTjQe71ZpNsLTme9MNmEEOnEEwU8ry+ky5Ihq+A3LQc6b0MuupdUoMC5606mP9UAHhMSB+jJgZEL2AvHWvYv3v5huIZ1wo4MT73tN4kXSjmXDeDnw30CG674vG/B0Q==
Received: from TYSPR01MB6204.apcprd01.prod.exchangelabs.com
 (2603:1096:405:53::14) by SG2PPFF5F77FF35.apcprd01.prod.exchangelabs.com with
 HTTP via P2P; Wed, 2 Dec 2026 03:52:12 +0000
Received: from TYSPR01MB6204.apcprd01.prod.exchangelabs.com
 ([fe80::fb31:bf3b:597e:24e3]) by TYSPR01MB6204.apcprd01.prod.exchangelabs.com
 ([fe80::fb31:bf3b:597e:24e3%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 03:52:12 +0000
From: Shujath Mohd <shujath@outlook.in>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Matthias Schiffer <matthias.schiffer@ew.tq-group.com>,
	Vincent Huang <vincent.huang@tw.synaptics.com>,
	Bjorn Andersson <andersson@kernel.org>,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH 0/3] drm_panel_follower support for RMI4
Date: Wed,  2 Dec 2026 09:22:01 +0530
Message-ID:
 <TYSPR01MB620488E16385E79D817E390CC34C2@TYSPR01MB6204.apcprd01.prod.exchangelabs.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20260911-topic-rmi4_panel_follower-v1-0-c1b2cf1cdb62@oss.qualcomm.com>
References: <20260911-topic-rmi4_panel_follower-v1-0-c1b2cf1cdb62@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0270.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:21d::17) To TYSPR01MB6204.apcprd01.prod.exchangelabs.com
 (2603:1096:405:53::14)
X-Microsoft-Original-Message-ID: <20261202035201.161962-1-shujath@outlook.in>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: TYSPR01MB6204:EE_|SG2PPFF5F77FF35:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8e0f315e-01c8-494d-bbe9-8b375971bccd
request-id: 765c82ba-cfaa-4fac-570d-08df5027a53b
X-MS-Office365-Filtering-Correlation-Id: 765c82ba-cfaa-4fac-570d-08df5027a53b
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|25010399006|4140399003|19110799012|260925184616899003|8060799015|24021099003|55001999006|6090799003|5072599009|23021999003|15080799012|52005399003|40105399003|26104999009|3412199025|440099028;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?VWJ2aGYvaTdYbWkzTlZRMml5aWJWOFR2NXhPYXFkS0Jya25xKzdPTHJ4T0Nh?=
 =?utf-8?B?WHdIMThFZldwUlNhVFhyOXBDSUlWUzNxdlU1TWpLQ09RbDg0cVcyTXE5UFJq?=
 =?utf-8?B?aFp1NGZ0SlBEa2F5UWdtbTg3L1UvVW55aGpOUW9TdXl6dVB4bUdMemx4Tk9P?=
 =?utf-8?B?ZkgwYjcrSWxmN0ZPTU5ER09oZ3ZBRjZISWQ3eHl3NjFIaEc1a0pyN2tCY2Ir?=
 =?utf-8?B?a09HNjNrdEthSlVkbm9Sc015NlU4ZWxBUDdaTTcxbDB2VUc2cDJIcjQvdFNo?=
 =?utf-8?B?SnNnVG9GVHZXVVlabUt0UGtHTnAvSW1yV1dwVU1DZldMVTd6ZGxRcXIzVnNo?=
 =?utf-8?B?MDZEY1UvT1JDLytmSHZtYVQ5SUIvd0R3UmwvampicVc4WUFlYktYOENSWHg3?=
 =?utf-8?B?TGM0Vk5kbW01SmVWdlZ2Tk10a1JxQlJyellHT3BjVHoyUCthV25GcW1pZzFE?=
 =?utf-8?B?dFRsY2kvYWxyVGhTa1REVXVGaW5UWmJXb1JwQm1WOFJURjB4Y0JQckIvdWpK?=
 =?utf-8?B?TkR5djBheWZJV0tLOXZjRzJjU1JnV1VWVktlYmFqSllVWHJxdEszdjBNUGZJ?=
 =?utf-8?B?YXhLS1htZ1RnUDgwU2h0TndYaVgxOFJRNnNwd2tnc1E4MUh2czRzb3BYZEth?=
 =?utf-8?B?UGdFbCthd1ZibWhNVlplVEJaWWhOK0NybU1TTVpuU0piZmVBU3VKUnpISWw1?=
 =?utf-8?B?Nk4vRzk4VDJxMlA5SUZOUnZXSmluSmNEendOZzZFZGNMcUFraUZxU1c0WG94?=
 =?utf-8?B?ZkFvdDlpaEowZDFlc2hUajRQVmVycGVKTnBacHpubFlpUFpjdkplZ3dWa1d3?=
 =?utf-8?B?aDh5clovUVI3WGtGVEdFUC9kQ2FBTms0MTF2SFkrNm9IblV3REthT2J2VEha?=
 =?utf-8?B?bmpybkl0YmUvbFhYZlgvL01QQjV5V2xVc0trZ0s1Q3I1dTFSU2F0K0QzU0Zu?=
 =?utf-8?B?TGdpUFEyRVJNRm9XVTZJbmN1U3ZCY1BjbzFWdkNRME92Rm1VV1BqSzlHcGJ5?=
 =?utf-8?B?T1Z4dEUvVm00cjhrbU9LSWJodkt1UEc0dkgyT1o1Zzhjc28raGZwZm9BdWtU?=
 =?utf-8?B?bDBMUHh4cU51YW9FbHprQml5NGdNc1JveXc1d2pJVlZyRVltaWZtVjNyeXhs?=
 =?utf-8?B?QjA4OUJFZXlFUmJtWnhTaHNoNWs0emdEaUJEMU1QNm93Z0d2UmVWeGk5V1g5?=
 =?utf-8?B?R091V0lEMVh2QXFmK2VjSVFXTWwzSHp4clBIY0gvNmZUYlZJV05CNVRTazRC?=
 =?utf-8?B?YXBhOXdtZU4reVhmbmxNOVNvWW5HTUFkTWVsTXMxN00wQklwMEE1dENqaGc2?=
 =?utf-8?Q?4fnojq7eDXxdl3tISTMr5cu50M9Wtfy6Jk?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?clFvNmluVjVuZTdpU1pWM21Ha3o2VDZIZEZ5Nmx4ajd4NlpESHkyTGlQZTcx?=
 =?utf-8?B?QkF5TGlOWmNHcVRMdFRwdnVSN2VORVNmZ1Z0OVU5SXdIM1ZVUFJHbGhrVGVK?=
 =?utf-8?B?M3ZLNGlyeUVaS1loYUh1aFVUSVJ0WkJaM2M1MHhGRFpSd0xhTHZQeXppRGg0?=
 =?utf-8?B?WUdTVllpRWtuQjM5a2I5eEF1b2JpenVzem5WaUFqSU9lRTJRcHFqMzdITlNo?=
 =?utf-8?B?NThicXk4T2x5UDNZbzB0TWU1Y09ndWVraUJ0NEd1bTlURmhrd01BMEhrckpm?=
 =?utf-8?B?Q2Rqek1JSXNlbkprekRoUHk2MG9ySlBIczBrZUlBRXRmR0FyT04vV3NEWVo3?=
 =?utf-8?B?ZVhxVVRVeDZ2UDNKVStRTE5zTHp6dkFhMFN3OWJqRHFRbnRQQUlEYWo0VlRv?=
 =?utf-8?B?MG1lSU04UnNsY3RHdExEM3QwZWc4RDZJbzkzUDE0a2thdzV6MkRlQ1Q1bElh?=
 =?utf-8?B?TXJLVVJweEQrbHdzNFdMYUlnbWhqS3Fjc1ZKYVF1aWJOUWRJQzRiMERhc1R3?=
 =?utf-8?B?RGtHTWxOWGY4VDUwd2FaTC9yblNJNHFYSnRyTXhtM0dCVnpVejdQMHdrRGFs?=
 =?utf-8?B?d1pIZVdvQThuUlVNYTJJdVJBLzEvdW52UmlYeUR3SkRBZmZuTWVPaWlQSHV1?=
 =?utf-8?B?b1kvU2dmK0poT2d5L3JjRTR5SFVQdkRUdkdoeXZaN1d5VTBxWGFRSG9GNlFK?=
 =?utf-8?B?c1pRZ1RRRCtSQXVnNHZNeHp0ODVLRnB1bFZUdWRmOVlaL3llRTg0OG5Ub0hz?=
 =?utf-8?B?blFIczdVZ3NkeGZyQm90bjJyWEF0OGU4U2xvT0g0a20waHdGbElzTHVvTlJ6?=
 =?utf-8?B?Sk9DZ0NqZzQxcklWRmxaa0h1TlVzeUU1cUNhRFgyUGkzMGlWZ0NwZVVQblN1?=
 =?utf-8?B?VVJ1RHRuenJXd09BeTBpOTY5bjZHdGYxZVo1UU5XajBHcFNyOTJocm5Mbzhl?=
 =?utf-8?B?WGg4T2VGSkdyOGVjZEFsQ0F5NVc0MXd5aEg2TXY0ejF6cEN0ZlZ0NG5pWDFG?=
 =?utf-8?B?WGJqOHUwZmdTSmRrL21acjRIM28zZ1k0MjR2T1B4UjRjL0ZIYXFOYUhLK0pu?=
 =?utf-8?B?TjlGQ0VYOUtQakZjWHJ5MUVla2hvRDFab0F0Vy9XMXY1SWtXUFlPZnFFdnBa?=
 =?utf-8?B?OE9jSmNSKytSaDNJQ0RESGNKNjRLZWR0YWE5RTBZS2V3VU5JYWdlVkZnRHdZ?=
 =?utf-8?B?bk15NFQ0UWtOZ1JHeFgwOXUwZFFhaXVQd0FnTC9DRnBqZkNkakZBZSs1WlBl?=
 =?utf-8?B?MWp6WGE2YmszZEt5SDhmcVpYOE9UcHU4cXA0K2x0ZUJ1TWg0RjBmc1dpOUZT?=
 =?utf-8?B?UEpjVEcvTU44eTFjMDRDYk9lNEhzSisyd1p5aG9uY3lrNkQ1amNjZ0NrSHdq?=
 =?utf-8?B?dGpuYlRmNCtsSHVML0t2NVhsLzF0OEx6MGN2MVlieUg4MDRYKzJMTnJwL1V3?=
 =?utf-8?B?TFIySXcvTXlYRTlWQVR6REs4SGIrRE1PNURDQk5PUUpvY21tUUw4VTJ5QVNC?=
 =?utf-8?B?UHNhZjdURVpqOURRMC9zYWE0Rnp6NGwxNlVPa3NISFdBb2F0c2lLWDNURkpu?=
 =?utf-8?B?czF3ZU1QQzVGdGtNbis2eVNBUjYrZC9zRi9GeEVVYUtyYVlHVmNPZ0F4Vi9V?=
 =?utf-8?B?NVlWSHkrMk1wbUlkZGFJNTVKd3ZTZzRMc1cwUllSa3F0cmI0RWF5eFNBb1c4?=
 =?utf-8?B?ZVdLOHVicW1aT2dJeitzUnZ5SHFqUEkyenU1b1B0eWpJeU9FdXYyeHBuMHpE?=
 =?utf-8?B?Z1hkblFWbWZyempmUy9rTStiZk1Td005Qi9TUVFvUzhibjJQTkkrcmtnVUFh?=
 =?utf-8?B?ejhSejdsNnBnSXpqYWQ3Y2pKRUJDVXVYMXJ1WkZCU0xFMWY1YTUrTmYrQmNP?=
 =?utf-8?Q?Z0BbFLNBdzHI0?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-3e488.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 765c82ba-cfaa-4fac-570d-08df5027a53b
X-MS-Exchange-CrossTenant-AuthSource: TYSPR01MB6204.apcprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 03:52:11.9685
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SG2PPFF5F77FF35

Hi Konrad,

I tested this series on Sony Xperia XZ2 Compact (apollo) with a
v7.4-rc5-based kernel (the patches are not in that baseline yet).

With 1/3-3/3 applied:
- touchscreen@2c uses panel = <&panel> (the old fake incell-supply is
  gone)
- rmi_i2c waits on the panel and logs "registering I2C-connected sensor"
  after prepare
- Synaptics TD4353jdi shows up as an input device and is usable

So the drm_panel_follower path works on Tama ClearPad / in-cell as
intended. Happy to retest a v2 if anything changes.

Tested-by: Shujath Mohd <shujath@outlook.in>
