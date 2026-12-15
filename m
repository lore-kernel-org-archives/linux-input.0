Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797328614;
	b=nBHnxbug/ITqIQROQXN+NQteNDdnM2hvAf1M9FgeBX4cfL955JOBhr9wwpL2ZsJl//5O
	 /oT8OchIiHIG3HN2tfRdHj+VcFMuuff3D2c9ZrIVwYHnSQPU//LA1mVQL7qWGiLUQjJnX
	 KqV3dd+073wRiCoa2UTg/oFmrfa2SkpE9WwLNw41z6Q/EAeAfR2FkhuEjhVviYSDmqmEs
	 5kw54tINrfXU9gKhGyYIEtCP2oQIlrIBtXKnTwexH+dQ0Y0xa0p67VmmNH+4JCY/OAU6+
	 VQT2EVuGgSjt0CtT+iORdPitIU5vvEF4lmoy8EPAWyotN2qtzV/klXftDFW9J/OSa3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328614;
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
	bh=BUFw6J0FA6DnDs0ZSe+A4uAf+hxAuMt+R/XPhaimRJ8=;
	b=Ed6uz8BkWx9hox8FM5rslT1SbtvX4lRBbSb8YV6NWJjkRVb4Sbu66OCl9B93ISU5OSVd
	 rnwGYqDdaClaLJd1XYo/cV2SEo9cnMJUoDDLhQXnew/RsU+ZYRdi46LXha6z9dcUkHQx+
	 brDEOu3sSxVMaXIgwUS+VDypu5IAt3KM4jc4jYFJWnao1KczKvOHhg9JYUsnvcHQ4MVXK
	 9/TSROLRUSw2DbINDIcddvdSZ+DaZKM3wgK9sHoX4dF5javpKnHjDBcw3/J5/dr9laZh4
	 O9SD9IPa5/BXawLRmKZhUXdB13rIYESMecJRsFbjPtoxTuiW1IWNot6eC1J7S2JK+PA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=U005cDnE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.35
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013035.outbound.protection.outlook.com [40.93.196.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0604606A326;
	Tue, 15 Dec 2026 09:56:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0604606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=U005cDnE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dRITz9/O3SxvstZm7O/VGs6CZAYKKSZuoTinxHffSFEr7QS74w4iQQ8NMS4DWiZEXngsLN7XbI4X5eNtK3/EIAmF0IXp4WBQ5/+GrxPZV9l/3cBFyOdez3twUf+vo+gDKHBdvT6ssQDG9DiouXcEtPR5dGv8KJXl78DCw1JcPbFWhUvQVthUQ8MMQBBNA6DIR7u9cT8Ee7NOfeM8OgAD81hmKZgHWHUReaMCvkbrH9hiS4JnNh8PYFbpnbB4DR2dEkyhC0Zmjjvsxa8xa7CN8ybHhgLh9zZCjzh42I3BypbUuHK6jTy5K7zRRF0mx0n2o73Rwfsl6voE8nVwZdeqNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BUFw6J0FA6DnDs0ZSe+A4uAf+hxAuMt+R/XPhaimRJ8=;
 b=WAp03aa5jmA/Io4LJB5/uOaici7MtTvcHANCqL5Y1kiZMrwfP+jLqs7m+1bBFxyLYCRc/0n0AoXYrApYAr+56l9z5q0TWQNoauXmG87c4G2jTDK6ESuUHTdeNkzycEkq6Eiz/Q7GgTUyYpsanGfaS1QZ4ZB0K1B3fQNB8kCXz4GqWLNRk805kaL/HeMY9nLmul4Z72me+ELlrBwhkXygbvsbCeoU4Fuc6ZeeZYFmNiHXy+tS+TZwxU8/q2Ra1F5RzwYQNCv137rw5YX7cJzKX5+LESKGoQreArefngZZ2LyNXqEFSkneHCZjs+wySEu56pSU2tj59SxIxEFhSorxTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BUFw6J0FA6DnDs0ZSe+A4uAf+hxAuMt+R/XPhaimRJ8=;
 b=U005cDnE69966EHVCwQkjooGvtsbXzECFTF2wp3Je28r0mVBy9royFOVE6hxEYQBfRe0JfRE3RGcPYeMTMqt3oAEhkvGYw8CmPRi74ai3UjuAa1TsdJTw1PWaPhbPZRFVt7S8CdfzmDNvfP2qJ+FPB/pavtgK1M/KqP5Ds5ygmKXqx/zTD0wdVs0zWFNmZiT4WFBNRKI92PD3QPacgV3/i1H10CdRaVPiONxvPnHdMfIa1qxxS0u5warLouvYopjHxyO/Gh+DnnxJNMrXI3cxNDNPNOE5C6jRNM7i+xUwBNL5kwL+VYQVcwF1G6i987tc7bMqxWcA/c6ZI4te0mMEA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by CY8PR12MB7681.namprd12.prod.outlook.com (2603:10b6:930:84::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 09:56:50 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%6]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 09:56:50 +0000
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
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/5] leds: class: Refuse sysfs writes once unregistration has started
Date: Tue, 15 Dec 2026 10:56:35 +0100
Message-ID: <20261215-leds-unregister-v3-1-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215-leds-unregister-v3-0-aambrozewicz@nvidia.com>
References: <20261215-leds-unregister-v3-0-aambrozewicz@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL2P290CA0020.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:3::9)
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB5974:EE_|CY8PR12MB7681:EE_
X-MS-Office365-Filtering-Correlation-Id: 0c2ff2fc-2d7a-42b2-b515-08df5a91bd4d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|23010399003|366016|22082099003|18002099003|261028144727099003|10067099003|261026140227099003|261009223027099003|261022105027099003|261021123027099003|261022075727099003|261026121527099003|261021121427099003|261102123227099003|6133799003|56012099006|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info:
	rTTftbKoqUvauxbXFA8tde/t04LVXXWHhmu7akq9Peav4Fqjqk0fjb58R7tQk7xxGuLh1W1X5QqKXLXfL+s2F+G+f3pazVqJmLDQAL/MfsiP7lKvBQ0yJmRsjq6OI7dLbpRf4bFhQI6MkCAfntJxP7JCaMWqScGACqIjEpRoO3JKMS+QFCmz0CYpldHE9eP3gOlaw8rwY/smlvrbLuugIs6+PkxGfCFcwdbP5cvj/rtF3UmtQMJBWMK4mpQ46sVh0sJ8d0FKvkZkmlAUS7J8vlaL89kOlZ1sSWIcy/Yv43xBLbHAVbPNjhXY4OGxfjthkyiMGAaf34brozf5Hi1XTsPJqY/xeOILapjcLO+tt75K+t7fPXKUzMp4N8MC/1b1E1WS+or0uM1mbsyP+bn8ncIhPPC2IQmLiuAkjHUcE/eSkNLi5XSdN+yD1Y/zXGrrph2KO8WYLp3teu8Yt0Pfij7vhedjk2Z6/UNKnNFuIcZEX7rgGaPO8d9XdaCPO6KNui5I5zptpN0ySwfQN90zSQ0neMZyPkLRxTR2ZLrH0ZqnGFuTYMhl4u5/zD3zJt1WgQ+VCs4/vNR3aYzBNJdrp+BgL2aXvRM8WamDGmIy/klrar3+jnVEkm/sGqGHM2kWX2cUL/z8PYKC6/9zdtCG6VJsY9EEZOTdrdhUqxOZW9U=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(366016)(22082099003)(18002099003)(261028144727099003)(10067099003)(261026140227099003)(261009223027099003)(261022105027099003)(261021123027099003)(261022075727099003)(261026121527099003)(261021121427099003)(261102123227099003)(6133799003)(56012099006)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?gnMuiVfJSYBpg5lnIPt9PHnMeNc7U5MWnfA4wRFax1natb+JZLyNkfYzqX/1?=
 =?us-ascii?Q?lXT0viPpjnkxZ5qa1h81k/emlC9iZ83SFc0EL7teOhzKh5yX1M8oXAcbHKqx?=
 =?us-ascii?Q?z7snPMSvWqcVkWQivOmh9/ZOxCnTYxtmrEeBsRBbYHapPPohuD0MHUqJQHWH?=
 =?us-ascii?Q?deaQEvcwtleTKG2vnNztj7rp+WZLd2DdztrQ4jH13XV9aFMLqcRpnKYye2dX?=
 =?us-ascii?Q?14IEh2t98m5Kh46qzeKrQ/HPxpnTHVUNyhWE8MGC+RRcm1IWG1TiIV3VJlLV?=
 =?us-ascii?Q?aHcfHmimO6TADVPP2jVb6S9wBzmZALTsDCjHmItp8VTSiDUgewab67HHhram?=
 =?us-ascii?Q?KPaPgxQKizQDdKuZuMelLo3b9kXHVzzxpcgi6a/NzQ+AUnpL/6guWbufsOKp?=
 =?us-ascii?Q?mG/Jq4kl12wW/3d7X3imntoR+hWgdoADa8QIJ4xF1nOTpxLjZYSoMCQVkijL?=
 =?us-ascii?Q?YJ1VeMTm+MwVMY1b+KZXJOSwwn1QPVPivwdS2o9VpryYcgDcxPCkVkm11KFa?=
 =?us-ascii?Q?l2cNf9dORAblGF0DE8VjvrifL78Pbm6D4ofV0fIjuEKVmnj78br64u2anv6r?=
 =?us-ascii?Q?q6Y1G5kNyeIe4tPyM13Vzg6QHlGs2MtrRKzp0gpSxcwYSRQNHiaf9veNMZq8?=
 =?us-ascii?Q?epFH2CyoBjU/RDmxQBGV4FaS4f51Qb9yOqketlfZyjQ3TMysd0nhDQgJCn67?=
 =?us-ascii?Q?oT9Fktv7pbVFxduINtN4NmXNysELO8e+tLWezSvkYecSWOp0OWW24j78Fheu?=
 =?us-ascii?Q?R9XtgBbxLFYfT33XpzakP8yV7Q/wVNPmKYJRS9sWq8To80PB5JhemP9b4eWI?=
 =?us-ascii?Q?geUnOnKJiNMnPST9aTxm4a373LJANddTieq6JESoJ0Hokd7b4XjSEM5SY6ev?=
 =?us-ascii?Q?b/bZLN1yvYNBKXlmvQV2vIKkpxVBgbkK05vzzsYN814ixo/sDH9LLe3e59c2?=
 =?us-ascii?Q?7CSu4ayIEKrArClqSkTnqfvdOcOJXAY/LYpjHqv+bX6klXM4zVVxRwQhh8YS?=
 =?us-ascii?Q?Y+xDrSyGkuweOyp0mt4vG6PhDUnTzJPWzRL4Mpp6ro5fxX8dCTi5wBCr9MQ/?=
 =?us-ascii?Q?928zQDQr1Gh56mVNsJTqUl/SGrLsRdoTclc71dtiSTeJsDBIJt1OIuK/u5DX?=
 =?us-ascii?Q?1JXtH41HoPDwGTvOJTYYOCB6Gk7UQJQxqFsgmWCA2RwwxemxYM/GJ8lSMibp?=
 =?us-ascii?Q?d+NuUJNzjy1hcaXUpdQyLc/lQ71RH9qZV2XXP44pcaIfVznGGNPxTVn66u/2?=
 =?us-ascii?Q?A+S4BhcxEK1LCAUlTTEyIRJX8Pno64v/xx8tFWCfIaJfp5BGjZbs+Grd1c2l?=
 =?us-ascii?Q?+pqQzlCNNPYhoQE2t52VyzVFq/q2lsvgMrcSM8ZGfoUumKrCB250ZXQu2ErA?=
 =?us-ascii?Q?1AYe2SYQ5Qi+ehJLeNG9FeQwDWJkuGidl0cgilNiJrNcN+hHp+gFTVc2jWQW?=
 =?us-ascii?Q?x/tP2XRB0cIQ5hTwWddI0D2yhiK+PileyvgwE03t6/0cBnvoBCbZ5qQ2VNzX?=
 =?us-ascii?Q?1vhGAkkWZ1XhCimuwgibmSAR64pmzAFqE1evR/l/yFXVvfU66YNuvCuLTY5d?=
 =?us-ascii?Q?454CI0PkuRxw7rNblcpDx30S0Krl1FWQtMAK6l/aaoBFLCRIPMdS45uolObt?=
 =?us-ascii?Q?RslRiQg+HZ17smv+X2W367fQdikqy+8N+hHNP0cii92pMBLIt8mZr5euktUx?=
 =?us-ascii?Q?X/CtQpC6X0/goNr464SAwkPLzcl1FxIHvTHqZvUMn9ka60ZGrXSQQiZ8vxlM?=
 =?us-ascii?Q?Ofx2q4DUbA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c2ff2fc-2d7a-42b2-b515-08df5a91bd4d
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:56:50.3549
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: a7BOej96LSyQ2NZsESB1fGDYVGAjXczG2e7iWVklCUb8N8oqem064ZWEbWc4ITN/q3mEkytTxu8SiesWE0rndg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7681

led_classdev_unregister() removes the trigger and flushes
set_brightness_work, but sysfs attributes stay writable until
device_unregister(). Since commit 32360bf6a5d4 ("leds: Introduce ordered
workqueue for LEDs events instead of system_wq"), brightness_store() does
not flush the queued work, so work queued in that window outlives the
LED:

  BUG: KASAN: slab-use-after-free in set_brightness_delayed+0x2e9/0x320
  Workqueue: leds set_brightness_delayed
  Freed by task 1:
   devres_release_all
   unbind_store
  Last potentially related work creation:
   brightness_store

A trigger write then leaves a trigger attached to the freed LED, since
commit 14b5d6dd40b3 ("leds: Fix race between LED device uevent and
actual attributes creation"). David Lee posted an earlier fix [1].

Make led_sysfs_is_disabled() report LED_UNREGISTERING too, and set the
flag under led_access before removing the trigger: a class store write
checking it either finished first, with its work drained during
teardown, or fails with -EBUSY. The trigger core changes led_cdev->flags
under trigger_lock alone, so take it too. Clear the flag on registration
so re-registered LEDs accept writes.

In QEMU on a v7.4-rc1 based tree, a bind/unbind loop on a test driver gave
724 KASAN reports in 300 iterations under brightness writers and at least
1587 under trigger writers (log cut); none in 300 with this series.
Found with an AI coding assistant (Claude).

Fixes: 32360bf6a5d4 ("leds: Introduce ordered workqueue for LEDs events instead of system_wq")
Fixes: 14b5d6dd40b3 ("leds: Fix race between LED device uevent and actual attributes creation")
Cc: stable@vger.kernel.org # needs adjustments for <= 7.4
Link: https://lore.kernel.org/linux-leds/20260709101210.104975-1-david.lee@trailofbits.com/ [1]
Reviewed-by: Rong Zhang <i@rong.moe>
Signed-off-by: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
---
 drivers/leds/led-class.c | 14 ++++++++++++--
 include/linux/leds.h     |  5 +++--
 2 files changed, 15 insertions(+), 4 deletions(-)

diff --git a/drivers/leds/led-class.c b/drivers/leds/led-class.c
index 7577f0b682e3..4abafcdbde68 100644
--- a/drivers/leds/led-class.c
+++ b/drivers/leds/led-class.c
@@ -561,6 +561,7 @@ int led_classdev_init(struct device *parent, struct led_classdev *led_cdev,
 	init_rwsem(&led_cdev->trigger_lock);
 #endif
 	mutex_init(&led_cdev->led_access);
+	led_cdev->flags &= ~LED_UNREGISTERING;
 	led_cdev->work_flags = 0;
 #ifdef CONFIG_LEDS_BRIGHTNESS_HW_CHANGED
 	led_cdev->brightness_hw_changed = -1;
@@ -693,6 +694,17 @@ void led_classdev_unregister(struct led_classdev *led_cdev)
 	if (IS_ERR_OR_NULL(led_cdev->dev))
 		return;
 
+	/*
+	 * The attributes stay until device_unregister(): fence writes now.
+	 * flags is also written under trigger_lock alone.
+	 */
+	scoped_guard(mutex, &led_cdev->led_access) {
+#ifdef CONFIG_LEDS_TRIGGERS
+		guard(rwsem_write)(&led_cdev->trigger_lock);
+#endif
+		led_cdev->flags |= LED_UNREGISTERING;
+	}
+
 #ifdef CONFIG_LEDS_TRIGGERS_HW_CHANGED
 	if (led_cdev->flags & LED_TRIG_HW_CHANGED)
 		disable_work_sync(&led_cdev->trigger_hw_changed_work);
@@ -705,8 +717,6 @@ void led_classdev_unregister(struct led_classdev *led_cdev)
 	up_write(&led_cdev->trigger_lock);
 #endif
 
-	led_cdev->flags |= LED_UNREGISTERING;
-
 	/* Stop blinking */
 	led_stop_software_blink(led_cdev);
 
diff --git a/include/linux/leds.h b/include/linux/leds.h
index a2b5373460e2..2bde5fdd895f 100644
--- a/include/linux/leds.h
+++ b/include/linux/leds.h
@@ -468,11 +468,12 @@ const char *led_get_color_name(u8 color_id);
  * led_sysfs_is_disabled - check if LED sysfs interface is disabled
  * @led_cdev: the LED to query
  *
- * Returns: true if the led_cdev's sysfs interface is disabled.
+ * Returns: true if the led_cdev's sysfs interface is disabled, or if the
+ * led_cdev is being unregistered.
  */
 static inline bool led_sysfs_is_disabled(struct led_classdev *led_cdev)
 {
-	return led_cdev->flags & LED_SYSFS_DISABLE;
+	return led_cdev->flags & (LED_SYSFS_DISABLE | LED_UNREGISTERING);
 }
 
 /*
-- 
2.43.0

