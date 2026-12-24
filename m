Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798134961;
	b=QQxALX4hh5Oy/RnfSkmFmbaOoBibw4mfL18qJDTcQqRDdcJinkP+0qQ01AX1FAELUG0k
	 1GhdYjPHTAHggPHtcJWPB6iAJHA/XTKbRCldVWNTr543mzE/oP4W3JdTU41p4nwFFwPvC
	 JbgybWgi2T2CTZthvwn+TrbeaI90VaVb0bSbBAJl0V3PEMVuiLw33pg18fXpNuNokKhfj
	 4PZV8CWMr2c7C93ov69Z7YJmz6rQDZUGsxsYoq8gLj6/Y39x/NIY+7rN9DgIMYmMX0k7c
	 fZDvX30SHUzHb6Lzob1ZPcR1DplJWrgXDPUobOJfwWPAt5Yy+8BQLyXKgIWYL8pGZlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798134961;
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
	b=oqGmysnd2YRFk+TtsCYQBUX23339l214PfcZ/VQE/Qc+PoVPyhOkeFHXUeV6I/u9KofZ
	 AnGFOphTfLBQM0KFuEGU3oIcmA5aV5PujeLuvV3J4d2hv7YLfi8T/pJ6b1/ataXKKeTo7
	 j7LYq7iZHGk+Q4AtImFYLhwt39qeffYJ/r4IwYcCweYBjrkwOoTwzfD4f4kgf+pYA4iKh
	 lhbXIYrkduEHpyuRp2KEv9Wd5NQlUgTDrd6GqzEWm/5UaxevC+ZG4JR+EDo/pz8XAU8kC
	 FJOPXSnJQoh9HDAfp9HTHN2UruT/IR7laCe5vOhl0u6reG5ci5VQK/OAKlgvAQeXuuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=PykqaLDo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.68
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011068.outbound.protection.outlook.com [40.107.130.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A594606A321;
	Thu, 24 Dec 2026 17:56:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A594606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=PykqaLDo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UOai5nJChLxUPe/vDVvpUItzJVt2ZkZOevAxVieQPVzUOkHpXpXelPOQ3Gn1EbJ6+xnvrbINtEnW2iqBa7Iz0+Ki0rokILTe7NUoCLSO+vRUqgxQJ4S2gE57BNpfE62hvu+gR+Z0O+hEC7VZ9Rkpf6XqT+QgjAew4uFXs7jHP4i2FArr1YWtRv8CEElUi03mKcgH6fai84I2p0uMkLtz3gVBojN+ORwrTyF0hsMDJY/MIr64F8iXSjdsvSMJZ1OIYCx9aH3qKVSTPW3SHbWaiHsHwoavqt6Sd9u21mObRM7aVgpYCH+wmXUqbuKWhoIQebaDa+rWVEmRQ0OCImP4GA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0NP3Gp5jacnk87iniBOzvv3MK+Bsh6Gnxx+zezLtAEg=;
 b=EKOqx2Lvx+KlCr3DDLoWXKjzrOXZmbOck39Yxxo4JyF2KaGurvJ3AaDVvXmTks/ZUzkfbDDYoNEBgl4OZzY6ElV39p33YwSHbBOksfT8bGLV5kH38/BYhEOZ9PqfMkRmJjje/MPUSVSRtjuAJVd+XUAGWMaGpRe+/tAxXqfvE/IY+ZVLSWkeVZ7vpsCD0k5juqR2c3J39VwIRHebLdGu5cgtMyLmStLBN+vw/GV/utC/42LtFrsqyY5fjBBOIn1X39f/3DzWnHf4x1nU1JxpQAqONKnK9D3ktFNnJHJ5Vf2xWGm4/FsIkMQPpNv1ADrJM0CO2m4FnWLbioiG40lIPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0NP3Gp5jacnk87iniBOzvv3MK+Bsh6Gnxx+zezLtAEg=;
 b=PykqaLDosv1MLD7RT2kzejYRn3NJi4oG2RBPlwpku6nMBWVdGTq7LiKQWv24gSn+az5uXaZAoUAlNeBbYfYS60ZDLworeHGQJsqZSdcCNHlrfwMnWd4dWPD/eDlLsIxVxzgH6/2r37le8uJkKMYwT1/S26U+yfCnLyzUkoJ0ERFLG0+1tf1c0W29srh0UuPYAYHPDYxbk43+yLnKfJcQGvZiq/gsFjpAJvlolxiDJx/ukt3WDJKu0u0R7T6n6WXk669dUDE0C313YphDwDRC+5FQHq2yZPrWhAEcHYVwnuscrFyb5H/IB+q1uVU3N46/mz/yhfT8VwTPVQ2MjrohHg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by PR3PR04MB7306.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 24 Dec
 2026 17:55:56 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 17:55:56 +0000
Date: Thu, 24 Dec 2026 19:55:47 +0200
From: Stefan Ghetu <stefan.ghetu@nxp.com>
To: Brian Mak <brian@bmak.me>
Cc: Sofia Schneider <sofia@schn.dev>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/4] HID: hp: Describe the Cloud III Wireless protocol
 in a struct
Message-ID: <ay1co1vmwXe_gG1T@pc>
References: <20261224033418.3235929-1-brian@bmak.me>
 <20261224033418.3235929-4-brian@bmak.me>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224033418.3235929-4-brian@bmak.me>
X-ClientProxiedBy: FR4P281CA0267.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e8::15) To AM6PR04MB4472.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|PR3PR04MB7306:EE_
X-MS-PublicTrafficType: Email
client-request-id: 128a91cb-59e9-4217-85a3-818c3d2f666e
request-id: a2c2a115-4f85-48b6-cc13-08df61e7292f
X-MS-Office365-Filtering-Correlation-Id: a2c2a115-4f85-48b6-cc13-08df61e7292f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|261223233116899003|376014|366016|1800799024|10067099003|56012099006|261022105027099003|261028144727099003|11063799006|4143699003|261026140227099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	m+GnDsKCl0Iv7R+DJ9wRhtojVJKfirvgRI5LhumD8VKs08wyGSFKZ0RlEX3Ie/xlyKTKVRNC43bvBHK60gKx6FIbuQ+9rU8aqMaamBdjE6acGzEDpK6gzDyKPuJV7XOhcGHBpjUsuAH6DbB2e2MTrLYKOg5R17zCxiTZUnJyVeMf0OqDrxrXvHQO6WhAseHmpbkGwqoHg40TAdS1L8ALZm4zScm2LQi0zYdmfk2/DIW/7tN7tpLeF6kpWJk6LnVBJW7FAeFtk7LW35cQgXMIoe4bJyqafunVdAHDiS0cFqJA/DTbrg4Vc+I22CHGmTCgLakNh6MSz2HDPDOM1NTvMzN4qL3wcLMcODD/FTxbN8YTZ5ew44zKRvhaK9FEmPkkp40Y0uA4Ca95/Q2nTnUzPx/UwXTK5kZFUR0TyH8G5Dn/TTyMPMj7thXmBe48OXTq6d17jABuZPKzBbzZ7y06zCr/cDzI9cOnxSVM4bGNGnXzM40F+oI7323JLK+1fj3M7knOdwoPQET4BiYRYghctKHvuDENpO7XegbceyVhnVmUtvsYtZ+o3zdXoJ844iYCniTLlXRqc09Db97pDOEiWbwpZ6zl7G4FwwWgqx7k2/oMuqnLj1muzhTtr/A1tkUc7h9M43dLWzHEdjLlzYN8geaYYiMtr77oKeY1kOUABeU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(261223233116899003)(376014)(366016)(1800799024)(10067099003)(56012099006)(261022105027099003)(261028144727099003)(11063799006)(4143699003)(261026140227099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?LnuUsNFWirIxTqsG5gUDys4YMk5a73khVXTQuk/Y3Hr5PRCfKShDAboQzCMV?=
 =?us-ascii?Q?0G0/0nPiCzemGW52gmuytNFHhsYGBPYj+CObyq9j4Lr3PrccTVMj+Gs5+Fvx?=
 =?us-ascii?Q?DTc6kUjKnowZNfg+x96jJ5viT1LwHfjVUqpVMK5U/y5WqI7smWVoJXeCQRJv?=
 =?us-ascii?Q?aUSyoC8JyDT2ajeYhNq2mkZ/nnY/XpTRBNP/urtmXDDAjhM0fLg+f+arp8rm?=
 =?us-ascii?Q?F1vpiPFs42pULBsKjvDrtbT5WcF+s4ZfFdTzD0fIO9TSYaczbDLHX5Bmo2uD?=
 =?us-ascii?Q?WxkEJa5mFGPVMMtzz5VqtvbroDGMWieh/nDg4IVKmxDwdtRd8BnkrofdbRBB?=
 =?us-ascii?Q?t7DU/Ifv5JTF+3gu5OK5nyaxTnH669l2CnXGtdbAw324DHwo3EDmAt+se4Ov?=
 =?us-ascii?Q?+LgMfTGeG2QtPWCQHIjDvMUF78uckwjtcFd+56XoinGsrmpVfNiLi/2qvK7N?=
 =?us-ascii?Q?8/JFdmLTOqJC54rvOl/otd8KaGNCH9AivXnxYbxzcY5vZ4Q3PzXJcLY2SR9S?=
 =?us-ascii?Q?XoIqpBSXrO2jCbl4q5NvN/j5OOUvspFe03POkph/ZuoJONIroRQCLBv7FVgH?=
 =?us-ascii?Q?54ZmuAAZJgDa/cFd+rqx7n9yOS4inDhrTbh05CkPNowS1nnGwVPQb+fmJ50e?=
 =?us-ascii?Q?CcNvE3xAa/C+pO6z0X6j8COLhKnh6S1COE3c8T6E6DK4ZDNk1gsgXQz203sy?=
 =?us-ascii?Q?MAdlE7BGoVW4TxIiooednY6LgGQgLaP9qJmqCAFuX0ICz4a9EixIeo61jIUt?=
 =?us-ascii?Q?l0sbGg7RKyXS/UGLaeydeF4HpHgAIOF0n8q23N4+q92p0t7sDsGF2Odni1R6?=
 =?us-ascii?Q?3uPkv/5gMEuDVxI7o4X3Vp3EaRMxPzmQzGB9mKZm+VK61I2cmynJnezYeQvo?=
 =?us-ascii?Q?8cYl0KgA9SBlrIOmchpbgQJa84AzXOpDTI9x85kU4azbR3Hrht+JshQ/wVYg?=
 =?us-ascii?Q?S5FAAvUfpjnA/YdAHre0XY5fgixhRct8GKsID9LsZovIS2RdUWy91J7gsKAr?=
 =?us-ascii?Q?kadgmkuurR4VeA98gYuD293tbO8hPY6ivRlY6F7u4bW4u8Pzf8FJWzE4TNR0?=
 =?us-ascii?Q?XG6eQHWqjmivw7rN6Cnt7wkpdjL4PZEn8qM60y9uIcBilc9q6hTaVehksFp/?=
 =?us-ascii?Q?7JWkHoYKh8cH5y18fiVlF0s5fS0XVVJqt91TBbZg4ZA1kBXrrvG8ZdmM5XId?=
 =?us-ascii?Q?01VoUrcl1sZPZZYUnqtzbFKAqE5468JOJ7MQ5zsTzxPfoGiAwIsRQo2b8z/K?=
 =?us-ascii?Q?U0nrzerxy0ajm4EI/kHRowugmqwV8zmzhhYNFii7il4bk4A2MKsIZxB/LPQm?=
 =?us-ascii?Q?2U+S8pKh7QS4If5VqMKKmrV+zbImIT/S198PTxW/udI5l5xTRRmMFeQOe2Jr?=
 =?us-ascii?Q?1MJPyHLtdKhzAwvi2pltCsPAXwAFEf6AzXqK1eHPJRHiu/ylnavFFpEPiiFq?=
 =?us-ascii?Q?ReeW+UxGdLIReZKW2WtcLF1+NFNEtpTLKGLFl5E1FcEdMAcuHhDPVN70Qy7g?=
 =?us-ascii?Q?0pXKazOKqLQpMpyPKJRxdwCd57CFI+2K+zriAM7BmYlyR38ZKh5rCcL5Rc/B?=
 =?us-ascii?Q?FLnpoQPKLK4O3i2Gw7KFhQAcoqcH8VqT49p7nniXo7JVOASek6sQBYKL11Rt?=
 =?us-ascii?Q?Gwxw0/WDVsvhmWwKbjw6CL6MuvgBDlloUXgx10ojrpJu7cN/JGyUv2XAkbE9?=
 =?us-ascii?Q?ckNhSD4+JygvJyNTqn0ckbR9t3gSZ/RRnKjBaTPIyRQI5ggrsqx2j9jBkCdh?=
 =?us-ascii?Q?O11NEFNyXA=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a2c2a115-4f85-48b6-cc13-08df61e7292f
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 17:55:56.7262
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pqMbH49SKYSWZIrDvhtNFu0nTbL0wcwzFvDAbGf1Ola4Awidkn+W6mKWC06vhwFbDPiTKyDEWNf/7O2kyypHMA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR04MB7306

Tested-by: Stefan Ghetu <stefanghetu9@gmail.com>
