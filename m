Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797328633;
	b=k4jTtsYTOWCrpvgqCPmJ2EJgqBSV4DOQOozyGSDmN4ME4hSoD75wsb7M+bw5UqWJGa13
	 QAGxmNvxzgTOxDX9pmDa86kTmSdUxOzI4QfAn7W1oHq6P/fYbeXk8eFiZ/GqDoqwKcQ4X
	 IPcT9x0DSmN+6LTGu60jsqSpHi0x1aVVAwNQ/BLkqlczJ+vCR6Ljm4VZqHsFz92t2RghL
	 O4+hFfdDq9m/HKHLrDq/UKF/i/6j+SVbwajCdZb4izlV+sZyDAM4f8UB4tYlrc4mMXBNE
	 9Hay8RjjHHtQqVoI0kmd3z+55RrHhHp6MLqu8W3bY156KI8J7dLZz62CcX37YrJiyCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328633;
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
	bh=ggIOgCFK1AyWmtrlmGVgKlcufnn/7BitHL3eltgXvUQ=;
	b=T46bC5hrbdeM75KAlizVk2KGlIFSL26tLw1BHSVm2WmcETVf5qbCcZQItI5WUhUg1wdC
	 KfJ5v0ex1TY9h2WGDlVGoZk7Uvhs1SoG/6Fpg29fQWMJnhHa6dL+I/OQKyebZKJnVE0Qm
	 J4PKyiwtkoaxM5zvaPrBz2XfLR6B8g63Hd2Z23khqAd2skHqnObYYYzIr6wxXX4JchT9V
	 Z9mUi9z53js6u6ipPNrTLdIn1z49SuggvbmV30HvUrvMYmL922t2y0Mmk5vEvNs0sQ9Ei
	 zBIOrfOQngCsHI7bHD21KEpge/wXOvKb9jSFltlszsVrkZ2imRJIXmfXirsuz+Kckyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JF1AktQL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.51
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011051.outbound.protection.outlook.com [40.93.194.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC6A606A32F;
	Tue, 15 Dec 2026 09:57:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BC6A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JF1AktQL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GJPd0cg0nkotDL3gVWePdb2AM8cRifjNQ2KkyswcKIZ0P/GKTcdn3hL5USfLYTkG6tiBTPus3xNHhtrM1tkXo0E9aOszSQRiCzdg22364yg7CBDZ2v0umxvbyfCva7stMvBhntdolmWfG3+OemfTai1BIBDs1rb1KrfuJyUnLpN3k3eEJfn6g5Iq7svFhimc/T5SypJ7ZqiRDDMKSbB7YUYRoxE0BMuUYbmFg3IurP9Plq/BT35F7/MNJ7XfRBWwnqK18tuMWVCdHNY8Mkjl8aS0R7R922NXESbvj59ZEG2terEt+gbwyPqvRrF6PnMOdlHxH9GJHqI54HbD59H3QA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ggIOgCFK1AyWmtrlmGVgKlcufnn/7BitHL3eltgXvUQ=;
 b=I2zPIdEZd/aHMAzRnb4jMrgIoa0kRw00nNzTJ9oQRSLOJevnSS2zldcQbO4hQSmw/YYuA/Zz4CZfcl40wmgphV+sQGpTk6Y38LVKTKiohetTW22sPOwPFBYhk2HPQkokcKG4ZYVeas9s5weYpUWOrdlHR8JXQJWt8yg+LB1MffNMx9zBcatC6vzD0oi/Vk3pGh7dZPioftEWwmEqSBzTmwOUReXkMTFmfJ6wmaV7uc9jQIOCGp1TcqUumhKMzzI160IN75IfD3qhyqdly/ePHyyMDTWMO9CwBgxdceGliyQnLx6UzQOiWMbAVaMHu5bkmgGaCd0X6WdLysw4DTautg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ggIOgCFK1AyWmtrlmGVgKlcufnn/7BitHL3eltgXvUQ=;
 b=JF1AktQLHhhLEb4fe6hi3JoBsYvrmS3RuJ4fgCiTkcLCzzRbIyxa3HB4z8e+EwnMsNF+0KekqwWFxMzTsXeP5GPdcnoshqJU/FHLKqRWa5b+EbO2Zc2QkVH83Krfv2ENbQuc1uLxQ3tNMWhJp8wUAzhe5d3DaNec/P+gFWNrwUsi+51vRe8eba2cDyAOChqdPz8CjPIH4yskrmZMAxohshITPyWv6JaloULONqzME1QXHWt0O0mS1DffLrbpxVB22StQPlnJu9/l1sIIpohGNeWX/zOnYNGoZtxjazavfuJ81npgvW3Hl6n95uQYYQJzLawpPPDCNmfGEJaawLhUmA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by CY8PR12MB7681.namprd12.prod.outlook.com (2603:10b6:930:84::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 09:57:07 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%6]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 09:57:07 +0000
From: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>,
	Hans de Goede <hansg@kernel.org>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Corentin Chary <corentin.chary@gmail.com>,
	"Luke D. Jones" <luke@ljones.dev>,
	Denis Benato <denis.benato@linux.dev>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	David Lee <david.lee@trailofbits.com>,
	Rong Zhang <i@rong.moe>,
	James Ye <jye836@gmail.com>,
	Armin Wolf <W_Armin@gmx.de>,
	Dominik 'Disconnect3d' Czarnota <dominik.czarnota@trailofbits.com>,
	linux-input@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-leds@vger.kernel.org,
	sashiko-reviews@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 5/5] leds: multicolor: Adopt sysfs_emit_at() everywhere
Date: Tue, 15 Dec 2026 10:56:39 +0100
Message-ID: <20261215-leds-unregister-v3-5-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215-leds-unregister-v3-0-aambrozewicz@nvidia.com>
References: <20261215-leds-unregister-v3-0-aambrozewicz@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL0P290CA0004.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::17) To PH7PR12MB5974.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB5974:EE_|CY8PR12MB7681:EE_
X-MS-Office365-Filtering-Correlation-Id: 6639d82f-4061-4104-c92d-08df5a91c78e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|23010399003|366016|22082099003|18002099003|261028144727099003|10067099003|261026140227099003|261009223027099003|261022105027099003|261021123027099003|261022075727099003|261026121527099003|261021121427099003|261102123227099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	jLlptXxdClkf9j6Ca/iqgzssPo100OA4/xXh2qAmMXRErIuPcGTVba2Uf2iVLwdd7BRrZZ0HqIrLGinstYMooYBhF9u3iBKnLMLQ7pTnbQuVgCkdH7MdBDi28yxdksznrylXj/PMKDEkUqduP4HHJ8MtveXHnyxmCV8nimjJk6UgAYXmCcbzL+WOtnskj6x9aGt5y+D/ykJq1J0tm+gLPFDKSen+MfYkqvF0GGSBsHoeJFNX97mChdpfR3yFPdoA9WkNGs6C/ulKlC+tTpfFkTgzauZNoH5tWGXwwNPl7jOgII9YvNyiqAuw3KpLbX+Hh/XOdUwXzePVEXcTGIAhByaw5BbLf+bxuAYrTnKYXAoTuWpUuLf7tTGpbVMo7K5CnTO8he9zVFL3uYO/Rpbzw+6X6t5juaxA6tKUQSiVN0XHDN/4I9t4B+kT6/nWf4vdbdfkmsa+ru09LY0ZngPiELZkMy7M5OSy4CxpmUIqhBB/ppwc/QICiuVhTDYAWQsf4Jwv0OA8Wm4k22b1eVr836walhDYPsrcAgwTkv0o3XWEfloYyfMIGuxg/Swc9Q9/4pD+XKChLwOzClPHFWILF53tr7BzXJevw6h7unFF3JGlHEMilKp+6M23zgJ7/1TSXu6JN3AeRkQ4iGphsofQfmy9M9UZ/8w2r6rQPKyQvdQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(366016)(22082099003)(18002099003)(261028144727099003)(10067099003)(261026140227099003)(261009223027099003)(261022105027099003)(261021123027099003)(261022075727099003)(261026121527099003)(261021121427099003)(261102123227099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?yK4R60eI6pjJG/wnSrsUqaNvw6TLxw/yyRZlk4x0fOqQssLf4KlORC9XLVYc?=
 =?us-ascii?Q?/xs5AmYJHGbBdjDwAz41zNkWEsGfiSqVgPsq10xKYBzYa8KkuXwp9MkYza/M?=
 =?us-ascii?Q?F6RBOusnLDtcySFMBshvpC1NK+OoXAFthtoG/SfjPRw9W4hyo70ERGFZp5ss?=
 =?us-ascii?Q?NGtTKc7xMdQuFFIZBDyLYB2nTYieEi8XrdBUz1Ll5EDvPRK4EK/fM6F6oChh?=
 =?us-ascii?Q?y5UpG4cJoA8dXYdc8GP6uc4FTbAIgCTmbCDwjz+tXhvD6kKdZ38fsKfcxk3I?=
 =?us-ascii?Q?0TblrgV0IDV2PVnrW+0MsRrf/kbwy/nEUP7Z2GCt1Ng9CyZU1BGRl3g+J9UC?=
 =?us-ascii?Q?Nf5BGlRVZvMS9vPhHes13zuGzJqcFUaHEb9sN9QL27+PepRvsCOOESsU6nwI?=
 =?us-ascii?Q?cwxxXbbxIhKI18nzdSctBV31UlRI7tzzX/WFVLafkjBmhv4qBbHc0cAe/glx?=
 =?us-ascii?Q?Y95JjzGpf/Dl92TJfsF+qrTC7EGTSQwz3S6lKp1R+nlPhVAOms1IxEn2SDl0?=
 =?us-ascii?Q?NXUSDtKpVLHRnRDoLYn9yfX+TePsHiaqL4egArle8mjEQ0GtWhSWS3yvx2wa?=
 =?us-ascii?Q?9Vrf2GHs3DUbjOuXN7g9WzQwOnnebUMU9bTdyiVY2JQipgq/eXPIHSfgZ9NI?=
 =?us-ascii?Q?Q4xsczn+HuXAiU9cWOtKJi6THCBA7Erk9S6K6AsbHpBkj8TrT/3cYajc7XSO?=
 =?us-ascii?Q?YqhdCHbYsQl4ONlXKEZY1GKlc9CG2NgpdUFEV7XAzRp2CB0esa5ZOnYRNvB2?=
 =?us-ascii?Q?Jz3InTwp64UjPbja7MKPTJcWtHAnLgPL9U19oJFsTUU/FtUbNXdifToP4FW0?=
 =?us-ascii?Q?vP30BUJcCd82hkGpBJ7l/iG12mOHVnhTItAd208IXKdAMarbQ5s9csWs5tkb?=
 =?us-ascii?Q?Mi6x2K9FnZfC1DrLnZGoxwTXAIFsdbP6gE5aiZAevdGoQ3lb4gRUFqVCvqKb?=
 =?us-ascii?Q?w650pDffALcREaGbHw34F04rJhNS1GQvXw+LlpOZHGAlrNsLn3AkSpZsQoke?=
 =?us-ascii?Q?8phQdKe9MS5ZTp8roykLe2zRSsSYIVpebpoUZVdenYG+HiRxMnw/2AAy7UtL?=
 =?us-ascii?Q?mVAXjY8a6fO9tSMAaa5JNNBKd8/U2BOBFOwwfvHivO19kn1ZYPGQmmsftTOt?=
 =?us-ascii?Q?1Ml7UUWLJORsqjvvvZTuazWka4hvvtdFVaO/+oxL8260A0QwfQATwbhXdlP0?=
 =?us-ascii?Q?t253MNRIuZjk1tBNuDZs/IKgvg5y3jZcjWVW1cf/1UQSxpiN0iLpVYTxrgKI?=
 =?us-ascii?Q?VqNS8tpGQZe2MTHukaA0QfZO5OLr0a1SSOg/vBVIm3ACnC0Be0EmktvQkqFc?=
 =?us-ascii?Q?nBpS/tLwdoBfmiiY6r4N6F3pZYeZ7Af4kExnAWfbSi951phNRNAi7bH9p1sh?=
 =?us-ascii?Q?7QEYs/nZwmlWHA5nyUQitIm/HJ3fis9xq8qBhsImfJTzobDOF3400HHFL9Wq?=
 =?us-ascii?Q?bh3MbQUTkUsVGacw11RR56oO+FmHf0an7UIcaYS/7oeqgETs0d9B9fz+PL7+?=
 =?us-ascii?Q?ooKR4wn2ZaMtlYeJNGrQYkEJe7/cRiO51iBv0f4YAAGO2uTZ0fC6Vw4wbwfc?=
 =?us-ascii?Q?LMY/2K67PoR/3Yf0ALpHvDfGOzYpJccA+AMHF5eAEbj53qnmmcn2g4AbK67M?=
 =?us-ascii?Q?DujLc8zHJYuQ7yBVzXewduyU04NyZajJc6PoWms+o3i1qw7RvJtOO3kV9wzu?=
 =?us-ascii?Q?leeANUsE7imTiVEeflD2VeeDq+spOOMAdxgSmpBdq1VXOC98CuJ/ljMq0Tc9?=
 =?us-ascii?Q?59N3ZDAwkQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6639d82f-4061-4104-c92d-08df5a91c78e
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:57:07.5512
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SIhlAgi2TREzLzbcNngC9v5FVk9FDmMl6v+d4iLmtnpAQO+7c0ucz+NWWBOitUYUYLg0xGIO+swwxpgnYKHi/Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7681

From: Rong Zhang <i@rong.moe>

Most multicolor LED attribute's show callbacks use sprintf(), which is
not aware of PAGE_SIZE. It also assembles the string in an quite
inefficient way, where the whitespace separator is appended by another
conditional call to sprintf().

Adopt sysfs_emit_at() in every show callback, which emits the content
and whitespace separator at once. Once finished, the last whitespace
separator will be replaced with a line break, eliminating the said
conditional branch.

Note that mcled_cdev->num_colors <= 0 has been rejected during
registration, and a !CONFIG_SYSFS cannot reach the relevant callbacks,
so rewinding the buffer after the loop is always safe.

Signed-off-by: Rong Zhang <i@rong.moe>
[aambrozewicz@nvidia.com: dropped the <linux/sysfs.h> include and the sentence on it; commit 97893d4e6f5a ("leds: multicolor: Constify sysfs attributes") added it]
Signed-off-by: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
---
 drivers/leds/led-class-multicolor.c | 22 +++++++---------------
 1 file changed, 7 insertions(+), 15 deletions(-)

diff --git a/drivers/leds/led-class-multicolor.c b/drivers/leds/led-class-multicolor.c
index fa39e615ed5c..b1b2fe271dfd 100644
--- a/drivers/leds/led-class-multicolor.c
+++ b/drivers/leds/led-class-multicolor.c
@@ -60,12 +60,10 @@ static ssize_t multi_max_intensity_show(struct device *dev,
 
 	for (int i = 0; i < mcled_cdev->num_colors; i++) {
 		max_intensity = led_mc_get_max_intensity(mcled_cdev, i);
-		len += sysfs_emit_at(buf, len, "%u", max_intensity);
-		if (i < mcled_cdev->num_colors - 1)
-			len += sprintf(buf + len, " ");
+		len += sysfs_emit_at(buf, len, "%u ", max_intensity);
 	}
 
-	buf[len++] = '\n';
+	buf[len - 1] = '\n';
 	return len;
 }
 
@@ -118,14 +116,10 @@ static ssize_t multi_intensity_show(struct device *dev,
 	int len = 0;
 	int i;
 
-	for (i = 0; i < mcled_cdev->num_colors; i++) {
-		len += sprintf(buf + len, "%d",
-			       mcled_cdev->subled_info[i].intensity);
-		if (i < mcled_cdev->num_colors - 1)
-			len += sprintf(buf + len, " ");
-	}
+	for (i = 0; i < mcled_cdev->num_colors; i++)
+		len += sysfs_emit_at(buf, len, "%u ", mcled_cdev->subled_info[i].intensity);
 
-	buf[len++] = '\n';
+	buf[len - 1] = '\n';
 	return len;
 }
 
@@ -142,12 +136,10 @@ static ssize_t multi_index_show(struct device *dev,
 
 	for (i = 0; i < mcled_cdev->num_colors; i++) {
 		index = mcled_cdev->subled_info[i].color_index;
-		len += sprintf(buf + len, "%s", led_get_color_name(index));
-		if (i < mcled_cdev->num_colors - 1)
-			len += sprintf(buf + len, " ");
+		len += sysfs_emit_at(buf, len, "%s ", led_get_color_name(index));
 	}
 
-	buf[len++] = '\n';
+	buf[len - 1] = '\n';
 	return len;
 }
 
-- 
2.43.0

