Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797295991;
	b=Qc090Epk1FaPh5Y6Sclu2w12RpxhAV97gaayRjuq8WpT7Oi0/h1jh/VCrNYCz8LGl1t0
	 G3ciFGG8OT6w1cWJMt7LHWi8Dek3CvgAiv/xwcq9AjGD1TR8V2kToB9XdlRseLpZE8gyo
	 U9td5P5cHwG1NN/NasjMud1L33Jm5axIgNw5X3otYpLI8z2uMGTl52ASEd9blCzD/grkD
	 ZZypLE8jKc2+XlnB5gQc794JZOOJT+CH3g7njQUfHUFa41v0b83MlGuN+tVuqJeii5Nlx
	 pvKNgq0FjPri2DJReFWfCOwEBx7DLcnLtfFBAqoyNXJsG/AdukcalE3Ls/tjwORLANg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295991;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=K8r0t8NrhY40536uMubo0QIa9a9rI1sabg7uDrqtbU0=;
	b=plaei7z7SHdYGM7O+LpcACeL8e2TvOqyJKi74QeluFfhGIpVcKOy2PJ2octdF2ZNicYH
	 zLVNPmB6cKBVxtPSfVduxZ3Xkrvk6plho21ih/C0WT9lRJmQHLbtj04K6tRrs5Nf9fQ2S
	 TDNLpgSeFN1wgvKUrMpx8gWXTdcJ1QjupSRgEYEQ8w5ZPlCrQ3OeSc+cVs1a0ORB2vxot
	 KU4b8Wb6NqIBEFFQ/evoJZEzWnHEpato5eFxpNWn5DJQVpRWnQflZ9RxouQs9OmwsNRzj
	 HwiKM8jHnMzsBndPgfxJt0wpRxnOfw5Q41LGz+BMXFCkYYg1arR4+9VwK02j+yZ56/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=gg6B+vU0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.8
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azolkn19012008.outbound.protection.outlook.com [52.103.23.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55206606A68C;
	Tue, 15 Dec 2026 00:53:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55206606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=gg6B+vU0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XElkcGKI//5CbD03WhKTIECxMKGz1CZBmHynxUCAA+EvZKBtdG8T4CDrjYbRwboIP2N8EIHzaGYPz4jZ4TAckTuTNVzNPA1tEuX8PM87gRxHD+nNZB4JbA4R99qsit9kZrhmeEx8Ppyt4c5LwyHKOCb9NoqRFVhA+ObuFv/OehC22BJZTauJwonFYlREfpowsSeTD4l+jliTOAV0kbnGvZz258P53LXM+4BY56/AwAR1gZPYFX3oRiJvupmERcJFN/Cbz/nY8yMEpSMpZ/antom4wAeA/mzjng3Aon3ReWXuCgnAKRNAhuS1UrU5WomGqW5wn3D9TDQImlmxk66nSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=K8r0t8NrhY40536uMubo0QIa9a9rI1sabg7uDrqtbU0=;
 b=bXwUW+yi0xLKLxjcGJOJcn5FLGLRUAZQuhjW7xWX7hw/sX8vZvgLCiiCf0TdBIIDcMTJenK6SUobHGBujzHYCMUQuvL5AHRNliL9CZH6aaNy12oxpTzmaIvhPnpBc5rZxG0z48hMPo68+yC1EScsiAP/0+iyjrycWGjkyNae++c+miIGLwS/3buIoAytBELq5EflIQ1vah7tKpUwiuwdf+ms+ysVq5ysezILtMTHb4NnYlDsFApOhErRvsLXVm8XV3Goj5cKS4RANkRR6ZN1AC3tjvIpeBl/rwM61buBqg8G/83R3HJN4Dtdn6Zts2VBR0McMs71cJl5ybv4g2qeig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=K8r0t8NrhY40536uMubo0QIa9a9rI1sabg7uDrqtbU0=;
 b=gg6B+vU0PxrqO1BFP/yqDxsGnUSKoA360Pzltu5GXAmdHBtOCFypC/ctPNDTnh1sVxn5mJIiziTZy+p8wuavOrzEhET6bDbP3d43Xwu+W+fwiCL7b8fA4DB+5pI6+Qafb50YYVow3sYdmzJeRQKQ4L/kzCEFu7kReU2jbZP72nK3QMHp0Zrfm2aiJASnbSzOS/+ups3e8kHBK+o2GEfx3qYiqwaWX3+eNN0VCElGREW1vA3Sep4t44pE5l5J8Ox6UiEsUcFJAaEyMNzEy6kxeIKUEwY+2gYolSCjYQiszGJmJmNL+6HHMUTXJdKYP09VQnoEm2QvX2eR2F/loi2OLg==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by IA4PR12MB957498.namprd12.prod.outlook.com (2603:10b6:207:100::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 00:53:09 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 00:53:09 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: Marius Zachmann <mail@mariuszachmann.de>,
	Guenter Roeck <linux@roeck-us.net>
Cc: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	linux-input@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>
Subject: [PATCH 04/10] hwmon: corsair-cpro: remove initialization order workaround
Date: Mon, 14 Dec 2026 18:52:25 -0600
Message-ID:
 <SN1PR12MB2528E2369AEFA3A1C00920C5A55F2@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <SN1PR12MB2528477FB56F241E10893D71A55F2@SN1PR12MB2528.namprd12.prod.outlook.com>
References: <SN1PR12MB2528477FB56F241E10893D71A55F2@SN1PR12MB2528.namprd12.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0PR08CA0004.namprd08.prod.outlook.com
 (2603:10b6:610:33::9) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261215005236.14062-5-chernyakin.victor.j@outlook.com>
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN1PR12MB2528:EE_|IA4PR12MB957498:EE_
X-MS-Office365-Filtering-Correlation-Id: 53673e28-aa59-4b33-bb3e-08df5a45c971
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|24021099003|51005399006|4140399003|25010399006|24121999003|22091999003|8060799015|41001999006|5072599009|260925184616899003|19110799012|15080799012|23021999003|40105399003|26121999007|261111164911599008|440099028|3412199025|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?dGPoH7xIBedtPaRSVPIdCbCNHRy9Ltyb8GkXNtxX7wZ819M4Ag80DaUaqlzb?=
 =?us-ascii?Q?zeVMVF2DIRHjHn9F07EANix+ZSeR14vw0L71M938yAv4eeC+TRY3kbcVRhXK?=
 =?us-ascii?Q?BoYGDZMH9m/6FH7lbWVJYM+4W0XPYKX+UdNAw8uwOCD53R4mx5+CCkgJfhno?=
 =?us-ascii?Q?Qj8vqMVYe9GuwSQnAZ5eGgGvmEEeVMug1BUqBfGgfgwev14YEuXyOfQ9q/lu?=
 =?us-ascii?Q?EyGtl9cj6ASef2h8mIiiNnSUess9TUG+OIN6O+U8d/5WxXxkwlBU9K4jCtPp?=
 =?us-ascii?Q?3zCTwByTB3OiI3RS6MCx95RQD99Z+yLIExoWCNhpbiMpVH1On66pM9Sju5hK?=
 =?us-ascii?Q?uoPNyElYJBZAXOlOXeDijutUzOsBzBOyyGoe1ZxMYyw9G4yTL4NatYNOBAl3?=
 =?us-ascii?Q?caW0gnho1FiC1GrUpPn88X6KvobtNNswoXe2qQ/eSwW3TfdHQwgkquzhOKM1?=
 =?us-ascii?Q?/uzUrfT1qLIo6bMzGNticctOjBR8DqUr/vQzqNhlwTvDT12jlTtx6ed5A9bP?=
 =?us-ascii?Q?qQILmKej6q25mv/Ce+U9M1gnEoU++ahXUA9jUd41ELjT8g/9wpxauWJjBNQZ?=
 =?us-ascii?Q?3hZw0dgTeFT0eY5CmnyQzs+hkXtrgG/ry/+tbT/r+Hy9jZ6auejua9ZbH3qS?=
 =?us-ascii?Q?etJalUOI8ke3TssqXaAmUgrW8F2kn5mH1biuqomNyudvCadaVN7tQjml3Kr5?=
 =?us-ascii?Q?L5AZ9Noknb52biW7yfquXYoRAUqWaJ1T5wXAhdi8faLP0Y7XeR7mKXuVzUhB?=
 =?us-ascii?Q?Y82c/yEnx7l2In4U4YneSZAnq7RHGmVwXFE+4R55T2AD1wrG6ZG93zm8zsj5?=
 =?us-ascii?Q?Cps/zwd95iW5sJxuyOKUJZpXz+1XrCkEGHJoC4A31OsCpDIML7BoKhEjcfUa?=
 =?us-ascii?Q?HwSb2aNjvkDFc48gU0LmCD1/vuygucfBBKRY/RDKjygwIKF+ccuH/PvjQIQI?=
 =?us-ascii?Q?ZZb3licA2NexTbPekPJpngPNesPcK7zTlylN3SmfWSElVbauEkhEaTg/sfid?=
 =?us-ascii?Q?nKG1oir4hgUuPWRMB+imKDhRNUR1eAkw/EdpZ4KrTVYAflG2EXKI7MeLsQY5?=
 =?us-ascii?Q?arboPHllKGt3DGGM2w3QjiD7BjfZaIIsyz/eRJxVUtlhDkFRwOQ=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?s4WvzBq93u52/kw16B3tcI+lJdNrmrS5tN2VMuwKOem9AjF4B27cy5BFTSo1?=
 =?us-ascii?Q?9yccWD/wuT8UUfYLjyGq9hsMKa54WIKSEPc3CdJ5VoNuEyuYfbErpYSvC2nF?=
 =?us-ascii?Q?Oj92bgCbsX29QFc6BIl/B/JuvdXr65kI8Qx2DMsT+3xy6NDpV6QPAJWvgi5x?=
 =?us-ascii?Q?C+mQ/4hEvjMLHMDFiR/v8NoZUUUK+7J5CsE2PTK4jXB/veAjQwRQ1kZ8CADc?=
 =?us-ascii?Q?Qbz20bcWeRqVgD3wjhtc3cjWnUFyzUs39rQ8PWvTlxj99c2mVXvGppuWPrXQ?=
 =?us-ascii?Q?MI8v+6eGUL95bsMPjgpJOMOoctKBTu5HAqB+EpRrsZGryINuTuzDWCS4NkjB?=
 =?us-ascii?Q?1lKFyVm43iF3y+KWktrIEPal8UiYGh1FjACR3Vs1m2tWbK+u6eRzHdpqGn2c?=
 =?us-ascii?Q?O5U9qz3pksF/nn/p5of/e2wQRvhxqXPhj+dWNNFnm+K60GXjko8/zTnkBKmf?=
 =?us-ascii?Q?jcqJJfJIFr14wg2fx8GfJhmX4keEB7x3+sUfAE5RHE5Z4DWr9MNsFmrt3Cfn?=
 =?us-ascii?Q?Kv6KmBWKB2htgGiAV3C8BQeKcC1vZqA1UwrcY05V5EnWO99OU2rw+Ce0rVsf?=
 =?us-ascii?Q?d+oW/p/NzOpH6MP9TbyA3mFtOfogrnsTjSE8XCPHN8LP/WBLM/x9q3oJqi8r?=
 =?us-ascii?Q?XvmqeMZghEN+MwOwzZa2EoUoWveIOVObBxegwgIY/p6ElnORSlUlei3DzOJP?=
 =?us-ascii?Q?Quf2GvEqoKj56php+LwfcXVWnk1zEU5g0j8RnPCGbHzEJMhVSMe4Jpc/dY/D?=
 =?us-ascii?Q?p2CKTECmZ1qNEFYeSmcVI7/B93ZIAFnm/W8VeNFB7eA3Lz1puuk49IjAkdWp?=
 =?us-ascii?Q?a9fgn6ojZv+gcRPQ+f24ygjOXKfjyve20a6TAZsM/wyHj5BZuWXlVpZBET66?=
 =?us-ascii?Q?D/ceowWULNgY/riEZa25gj94b/DiMCBpLpRtg0N7c4mKePpil7Fpr2LsAtA8?=
 =?us-ascii?Q?5Z0dghvKnqApqifh0E3yJNQJfZxPWuDM8qjFnO0c4ZHSD5ACimZhWwj+8j6E?=
 =?us-ascii?Q?tf65GxUOiNR3YYAzwd8jlI99HgmyLCTvuiPHXVLJY0+L9f5BfqWnJTOLQF9j?=
 =?us-ascii?Q?FXveXp39NcX5dDypI295+1Njh4GDE61OHfcxnr8T6GNvVCbsDiJ5o5Vg+h73?=
 =?us-ascii?Q?QkOjzXYAcbXu548HX53E+pyT/Lzwdn7VxALKTynfocq1DajHbJXVnqfmCK9N?=
 =?us-ascii?Q?YJIueZWlfiMooYPSo85RC4pz4kyQyeKuz94GEnhRWtgLFd2UuWVZNCi1pX1g?=
 =?us-ascii?Q?5y56zkQaqqoBCQl5FWfjJjNCiy3CRiDKkU7yv/hD0fqj5RfZrBJ0hp7LPXri?=
 =?us-ascii?Q?4SDIwDR6wV9e0kmLpF+s2asGMzeXn9Od8pSwD/mR7k4bEWGIaIOM0fxoiES5?=
 =?us-ascii?Q?QxmnQzCX9qn08GyNwwGpMgs+uti0lXDplDptY1ag+pjZUgNBlw=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 53673e28-aa59-4b33-bb3e-08df5a45c971
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 00:53:09.2375
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB957498

This driver avoided using module_hid_driver() so that, when
built into the kernel, it wouldn't be initialized before the
HID bus has been registered. The init priority of the HID bus
has now been increased, making this workaround unnecessary.

Signed-off-by: Victor Chernyakin <chernyakin.victor.j@outlook.com>
---
 drivers/hwmon/corsair-cpro.c | 18 +-----------------
 1 file changed, 1 insertion(+), 17 deletions(-)

diff --git a/drivers/hwmon/corsair-cpro.c b/drivers/hwmon/corsair-cpro.c
index c09645152613..d9b7d10b0132 100644
--- a/drivers/hwmon/corsair-cpro.c
+++ b/drivers/hwmon/corsair-cpro.c
@@ -682,24 +682,8 @@ static struct hid_driver ccp_driver = {
 	.remove = ccp_remove,
 	.raw_event = ccp_raw_event,
 };
+module_hid_driver(ccp_driver);
 
 MODULE_DEVICE_TABLE(hid, ccp_devices);
 MODULE_DESCRIPTION("Corsair Commander Pro controller driver");
 MODULE_LICENSE("GPL");
-
-static int __init ccp_init(void)
-{
-	return hid_register_driver(&ccp_driver);
-}
-
-static void __exit ccp_exit(void)
-{
-	hid_unregister_driver(&ccp_driver);
-}
-
-/*
- * When compiling this driver as built-in, hwmon initcalls will get called before the
- * hid driver and this driver would fail to register. late_initcall solves this.
- */
-late_initcall(ccp_init);
-module_exit(ccp_exit);
-- 
2.53.0

