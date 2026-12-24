Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798129001;
	b=Rx7ceyJeRMSErJ0DDQuqqV7YDpqZPAD40Uq58RvNQQuoO7dY34QPHuDpHNCDQWOvs7zT
	 OzUL8WRxfGCqUPu36ELozEE++TFDR/GqqylVRPvp2re/enxJ6MnRL7xnWRAHCZKmh+KDF
	 pFwM3mr0d23sBZ2E30/EEaWteQed0ZreJ+PQcXHoTBirleCX5gYbZsOK3LzdU3xbOD/sq
	 eEGFCncxY1m20JD8+axsMQtzhELDPNHh1PfWAgNEBvRb27y+Yyr7rtHYHPCqvbcvMr0CF
	 Q6N/K3vrcPozW3rdusI0r0E8Wz77p44jIWH7HCM1sd3v7sSbn4XbNshdzabrhM/iqgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798129001;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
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
	bh=qe/1Uf0coVQd16JOajXnj/cG+BphLC3DmVZaG5TGfzM=;
	b=MqqUeyQjH/+YzjcsicO2TfhpMJ5wk62My9s1fLdI82Lf2aA+YsrqYLuWFnp/ZnWRD0w6
	 3cw7BGmnr0AToPVkmlNVq0lDFQ+iFZ4Atw5J4U0CEIFHllncb2l88pbXGClxn7dJNcKp4
	 JZ4tc4tLOYKshXyqkbGZ+/kkFhoLaTZty+qacoX8ppjzbt1nSyphE5uZtBUfRK3aIyiGZ
	 XRLMP8aGIpQaSqGAs297pBGiEsoe+RWQzxytR4rUKSmJy5grHibnQXmUEunjmDvAHGm66
	 h9cTa0GU9+MQzXsN/CrU2dwEBq+aJi1+t9tNWAwPLrR+jlSeWvzwBvEwNsrzqXhBrNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b="TtigxVE/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.51
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011051.outbound.protection.outlook.com [52.101.65.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2806606A31A;
	Thu, 24 Dec 2026 16:16:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2806606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=TtigxVE/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aYx7aLnBoCQ329hZBnkVJ7gMWK8aAmJN3+Xv0PE+Lz+07LUrBx7Vu8GojjvJqRHrBLBRuTE652rlpBb31GvGQ4e18lsuSKHTF/9CAdQCgvLbOATHrC+uQvcSPZhDIlzE2hW1NxYHPTeNwVKdj8ADK4LoDKmYfmRqZ7i+Cn6Mrn3+aIclNIAJo2D9ENV6S+OslVv8ILARTxMbIMr6p1pzScznYNHdhNrhnX5mZq1YFoWADDcbJbWLDn6ba5Mav/0T+NbFJ1zbtsGO4XD/SS92TI85GkpsvMkARQ3JrMr7mUsr69aANJC0tvyunELgxSJ0cbYvpPlYwOUV+1DEW31HAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qe/1Uf0coVQd16JOajXnj/cG+BphLC3DmVZaG5TGfzM=;
 b=I49S8NY+lSWQZLC3BNLAF+4or6jNsG2L9KzSv8n2t7XyohtFWYqvCFb4N9aGYwJCg6ha2OWl1rIoapSI2WKK+Ihr4rHYKRsILR3PK10N015Qv6wPUASkI6G12WHPRcOxHh8hR1dDmO2pA8/rt5gUvDfH1KBD3JPJhBS7oiX7AR7I7c+6KDjZSaDFrOF5KfdrL+93LHpMvCfrZKJmVeYhIYuTGg8XG7bqCAtTChO/04XNw5qs6M1nF2391JBIJGQ3mMP00N9DlJIwZni4exse2sW/k+K96hxVicq3/wOvOCR2DbYyBldTJlXFuLfYZWOZdwq48IebIgf5CGw6F8WJdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qe/1Uf0coVQd16JOajXnj/cG+BphLC3DmVZaG5TGfzM=;
 b=TtigxVE/ls6Kvy2970wgVN94BclULcgHiF3i+EEhudQRcn1HA3dVRhE+OT8V4y/ygFd3frAF3+BdEH++JoUCyISxXSH+bm1rz5WiSuz7dOlHdC/IpujXWaayFBsyNKQbxzPH263uhPN51MD3RSdT8wxC/TH8R63feEL2BnAj2a4aijt5dxT9t3xRSdJWt2lQsqtWcNWA8LXFcW6UgVsjw3mjY9xMn752uXCIWMgG7uuuTdTRczcH22vqZoRzxMkf4VZsNRjouGBpY6NhZTZjelc1fwor8mhO4RD5rhlZj8iZCSsdKXZWd5j0hbVRxzj61ZgP78Yvmzj+4jjDkRV7Zg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by AS8PR04MB7909.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 24 Dec
 2026 16:16:37 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 16:16:37 +0000
From: stefan.ghetu@nxp.com
To: sofia@schn.dev,
	jikos@kernel.org,
	bentiss@kernel.org
Cc: brian@bmak.me,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] HID: hp: Do not report a battery level before the headset sends one
Date: Thu, 24 Dec 2026 18:16:27 +0200
Message-ID: <20261224161627.2452003-1-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR2P281CA0122.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9d::11) To AM6PR04MB4472.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|AS8PR04MB7909:EE_
X-MS-PublicTrafficType: Email
client-request-id: c02a84cd-40e5-45a5-8fe3-5e2dabba5645
request-id: 1b38e8b0-aed3-4210-6baf-08df61d948d5
X-MS-Office365-Filtering-Correlation-Id: 1b38e8b0-aed3-4210-6baf-08df61d948d5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|1800799024|376014|23010399003|19092799006|366016|18002099003|10067099003|261009221227099003|261009223027099003|261028144727099003|261022075727099003|261022105027099003|261021123027099003|261026121527099003|56012099006|261021121427099003|261026140227099003|11063799006|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	o3RsuZWiJC3z86pB8dEgwAqoS18rmRYQ5LndN/gw6cJ+85XTww8dRyEiTVUA6O4qCVFYb+jgt+Y6zJutdiB1l6/Zps/wqxbLoSddlY5x76VKPDxqsZB0hK0PxG/kUN58xgvsZgUnwSXe3Rox6M4fRXkxbRgda4kpuZA+4nmAF0qnfUDQa0ovawh6ggcCOhpBaVCGfwFJ12vBenZ4sn6sd34fR4kaTqhi1MZe+FHVGL4kQzPYp7ZcEMQtWO/+S/PEZOb7wHoGgV68sGcMXA/w2pf5OD4U3/mUnuYH2E8MBaJYpBaazQbtDmghtuQ8Zt5qxWuoUlgPAiBImAOOpLxkT9aXRLvjdylgGlax6BYobZkk9FO4tmH8bLRqDrQbbfUDFxL84vT2I2SfFyf69GsdOXV1zsiCdZHRGSoGi/4XXPv+YFR3cZywCgmvk8+7neS7RY6Nm4CZzQJhUYcRPEm/88in0NJ0V72aKiPeb2CcYrV2KTu+Ap5+OOY5g4OoX0yw34Y+mQEPhfR8vv6jSV6xiUDF9Q5reQyuTOdr36si3KkGc7uB1PCPoE8QcxYK6VyaoXAhwJSiFuh97gGL4mY2eymeqyZrgqfwnwWb+sbpTCxf/4aqAC1GiYtrYy7cIol9
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(1800799024)(376014)(23010399003)(19092799006)(366016)(18002099003)(10067099003)(261009221227099003)(261009223027099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021123027099003)(261026121527099003)(56012099006)(261021121427099003)(261026140227099003)(11063799006)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Iu0FFCv5UPwTKe3lySvsgwGq0Fb3oB4yHyizJgh14utpYMrdAl2TG6+i6/Ky?=
 =?us-ascii?Q?XNcB73lT32akpS6Y1hSmRvhyMJPZpm69eWoXjAYx2WByMReeH1MBZ2uINOvt?=
 =?us-ascii?Q?P5jhnUm5RXkZ8aIPCGURS6krYM7jm12DvldN0XhtTMGjkzwfaDcQpewuyz4q?=
 =?us-ascii?Q?OZ2ArJC0OIgWZTmVUdyejm6lMu0ep18KpDJDBNAhXcVknGV5P+c3o9IOg6w4?=
 =?us-ascii?Q?GzJuthlJEyXzvxp0OwOLPk3hU856UhfZ3WjqOfG0VstQhCgbe7ezE5XrncLh?=
 =?us-ascii?Q?HpPQQ0bDQBUf9b7ODqJQnJvV/UHzfy2739ApdlAx8n4H0Y2LnzhoSXWmJfDQ?=
 =?us-ascii?Q?EsKElmDAaCO3NMVIINjYCScHyf7BmL2DrkDoDWDJKWxtZ5YMu/P8W2+qsXb/?=
 =?us-ascii?Q?KdAXo3MWHB1u/ODVowCE7SI0Q49r73pK9PkMvoDVWHBJkY0N2NrouHgUIzzr?=
 =?us-ascii?Q?IA+9H7dCgaiQzoPcdQCzuejJvuKhkIj28kZ6iCw/ZbaygW50iH34FSHJrJGH?=
 =?us-ascii?Q?oHDoCvd84X2O8vy8QVryj9G2uKJlkI2q2M1vYWfdmRqQbMJt+CRP5FE2pEx+?=
 =?us-ascii?Q?Np7TqMI5L+et5GDjbzQBXi33/Cpl3vkpGQ3tqQTzTqPAAUdFqtL1MnF15zAY?=
 =?us-ascii?Q?CNOBzGHqprd6zXALrUE4C22bA+5ADOH+Vw77xMWDEewYk8aDsTDs68sTcevV?=
 =?us-ascii?Q?ylNf1oG9XYcaerMqJlU69PIyfmQv/cicjsg8Uqz1SQcCfau8IFGUrpH4zdXy?=
 =?us-ascii?Q?BkeOGRUE5+r0fDdEu1kJxA/oQPV0DQmkJWFIyBeTHEOvKyvCzgnCvL98mlFX?=
 =?us-ascii?Q?8DtA7Bf6iM+4KwDA70v4Q9smNYfWtH9bJ10w+VjnsLUW+G1nzyQIHwdwBUtB?=
 =?us-ascii?Q?F8/06/ADnMIFp31n3jqk1HLWRRJUCzBK4fDO+O2X8knT0V7pp1D5bHY3s78u?=
 =?us-ascii?Q?EVRTWd0HTSowTkBSRvk41WxqurIc/B9p8hK0QXlNYPqCUlz1bOVZGVoim/4P?=
 =?us-ascii?Q?dFGQfJOWz6Jrv62vA+6J3jCs8ubv/IcFRVZYcZKdHRo1txoQA3VEQuccoV61?=
 =?us-ascii?Q?6iT0dg02LF6Nt9LxHpwPEjkoCibwz4mk0WcrHeY6voiyNEsbwQZLOwF7Pe7x?=
 =?us-ascii?Q?Iy37dCcsdoghq19eOuXoJjHPlvh5ucCReUBprHdLQfCFn0kfidtzEmwOm3RD?=
 =?us-ascii?Q?1eT9MqhUfsZL4p4U3Y4OK3zcgzrr/OOvOvX6BQDfZxFvmi0HPWY+0D146hQh?=
 =?us-ascii?Q?of1bCZg3iVrq3aD12oknPzupbD0oskBGRlj2tuD6W5IM/ywxAISt9ZAMV4eK?=
 =?us-ascii?Q?PIScSmoM2kngv5FF1V8w8t01ohFQaHo54S/9vrGjIhSXC6MJSPfTie2uVHNj?=
 =?us-ascii?Q?sKodTUpkxqKi9loHfv7AVF/ataX7J0i/RDrko+4aDhEzOpIh+hmZpyzyLsBR?=
 =?us-ascii?Q?BBOP2BtM0YmsULvrcAt01gusfomYWB5kbIBmoaHvcjT99Ex16o2grchkAdq4?=
 =?us-ascii?Q?Jg+Jygcze+OP5uYRP65XFyK6yEqMFfOfkf9wesKtagQcECODrjNK/ihKu+Gg?=
 =?us-ascii?Q?q4KAEAlX4vveQF1Bpqmuz9Mj6QjEEmRagq6V0dUlwiuNADxPFPfLm8bP5ZV8?=
 =?us-ascii?Q?VoyeqBgYwVuJjgIVT/3EV8v+GFcyN+jiYJeLxYkI/QKl2ZWe4wtpDzTeXmc6?=
 =?us-ascii?Q?lnilpBQSScSLXy6u/ROBct0A8eFrvIbRp2zD3layeR/D0Bh4NaGfjxjUx15C?=
 =?us-ascii?Q?x6jWNje7Ow=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1b38e8b0-aed3-4210-6baf-08df61d948d5
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 16:16:37.0049
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SOb5ShEJjjVPb+GT29BedcKXERNvKjiqleWriQE6C0x2kqyC4W28C6kOmRc8X/hde69NJJUy8JNxiNRJVlnDrg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB7909

From: Stefan Ghetu <stefanghetu9@gmail.com>

The battery is registered as soon as the headset reports that it is
connected, before any battery report was received. Until one arrives,
userspace reads the initial value set in probe, 100%, and the status
"Full". After a reconnect it reads the level and the charging state of
the previous connection instead.

Mark the level as unknown in probe and on disconnect, and clear the
charging state on disconnect too. Register the battery only once the
level is known: UPower checks the capacity of a peripheral when it is
added, and ignores the device until it is removed if it cannot be read.

The level can become unknown again shortly before the battery is
unregistered. Return -ENODATA for the capacity and "Unknown" for the
status in that case.

Fixes: cdda4107e527 ("HID: hp: Add support for HyperX headset devices")
Co-developed-by: Brian Mak <brian@bmak.me>
Signed-off-by: Brian Mak <brian@bmak.me>
Signed-off-by: Stefan Ghetu <stefanghetu9@gmail.com>
---
Changes in v2:
- Register the battery only once its level is known, so that UPower picks
  it up. This folds in Brian's change, posted with his Signed-off-by as
  patch 2/4 of [1], which can be dropped from that series.

Applies on top of the pending "HID: hp:" fixes, v3 [2]. Patches 1, 3 and 4
of [1] apply on top of this one.

Tested with an emulated Cloud III Wireless (uhid, with the report
descriptor of a real one), not on the headset itself: the battery appears
with the first valid level, disappears on disconnect, and does not show the
old level or charging state after a reconnect.

v1: https://lore.kernel.org/all/20261223114215.2112485-1-stefan.ghetu@nxp.com/

[1] https://lore.kernel.org/all/20261224033418.3235929-1-brian@bmak.me/
[2] https://lore.kernel.org/all/20261217215752.707057-1-sofia@schn.dev/

 drivers/hid/hid-hp.c | 28 ++++++++++++++++++++++------
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/drivers/hid/hid-hp.c b/drivers/hid/hid-hp.c
index 4140f0c..5a99aa9 100644
--- a/drivers/hid/hid-hp.c
+++ b/drivers/hid/hid-hp.c
@@ -41,7 +41,7 @@ struct hp_headset_device {
 
 	/* Protects battery, battery_level, is_charging, and is_connected */
 	spinlock_t lock;
-	u8 battery_level;
+	int battery_level;	/* negative until the headset reports it */
 	bool is_charging;
 	bool is_connected;
 
@@ -76,7 +76,10 @@ static int hp_headset_battery_get_property(struct power_supply *psy, enum power_
 		val->intval = drvdata->is_connected ? 1 : 0;
 		break;
 	case POWER_SUPPLY_PROP_CAPACITY:
-		val->intval = drvdata->battery_level;
+		if (drvdata->battery_level < 0)
+			ret = -ENODATA;
+		else
+			val->intval = drvdata->battery_level;
 		break;
 	case POWER_SUPPLY_PROP_SCOPE:
 		val->intval = POWER_SUPPLY_SCOPE_DEVICE;
@@ -86,6 +89,8 @@ static int hp_headset_battery_get_property(struct power_supply *psy, enum power_
 			val->intval = POWER_SUPPLY_STATUS_UNKNOWN;
 		else if (drvdata->is_charging)
 			val->intval = POWER_SUPPLY_STATUS_CHARGING;
+		else if (drvdata->battery_level < 0)
+			val->intval = POWER_SUPPLY_STATUS_UNKNOWN;
 		else if (drvdata->battery_level == 100)
 			val->intval = POWER_SUPPLY_STATUS_FULL;
 		else
@@ -164,16 +169,17 @@ static void hp_headset_battery_work(struct work_struct *work)
 	struct power_supply_config battery_cfg = { .drv_data = drvdata };
 	struct power_supply *ps;
 	unsigned long flags;
-	bool connected;
+	bool connected, known;
 
 	spin_lock_irqsave(&drvdata->lock, flags);
 	connected = drvdata->is_connected;
+	known = connected && drvdata->battery_level >= 0;
 	ps = drvdata->battery;
 	spin_unlock_irqrestore(&drvdata->lock, flags);
 
 	hp_headset_set_wireless_status(drvdata->hdev, connected);
 
-	if (connected && !ps) {
+	if (known && !ps) {
 		ps = power_supply_register(&drvdata->hdev->dev,
 					   &drvdata->battery_desc,
 					   &battery_cfg);
@@ -189,7 +195,7 @@ static void hp_headset_battery_work(struct work_struct *work)
 		spin_unlock_irqrestore(&drvdata->lock, flags);
 
 		power_supply_changed(ps);
-	} else if (!connected && ps) {
+	} else if (!known && ps) {
 		spin_lock_irqsave(&drvdata->lock, flags);
 		drvdata->battery = NULL;
 		spin_unlock_irqrestore(&drvdata->lock, flags);
@@ -216,6 +222,10 @@ hp_headset_parse_battery_event(struct hp_headset_device *drvdata, u8 *data)
 	spin_lock_irqsave(&drvdata->lock, flags);
 
 	if (drvdata->battery_level != level) {
+		/* The battery is only registered once its level is known */
+		if (drvdata->battery_level < 0)
+			schedule_work(&drvdata->battery_work);
+
 		drvdata->battery_level = level;
 
 		if (drvdata->battery)
@@ -255,6 +265,12 @@ hp_headset_parse_connected_event(struct hp_headset_device *drvdata, u8 *data)
 	if (drvdata->is_connected != connected) {
 		drvdata->is_connected = connected;
 		state_changed = true;
+
+		/* The next connection may start with a different state */
+		if (!connected) {
+			drvdata->battery_level = -1;
+			drvdata->is_charging = false;
+		}
 	}
 
 	spin_unlock_irqrestore(&drvdata->lock, flags);
@@ -281,7 +297,7 @@ static int hp_probe(struct hid_device *hdev, const struct hid_device_id *id)
 	drvdata->hdev = hdev;
 	drvdata->is_connected = false;
 	drvdata->is_charging = false;
-	drvdata->battery_level = 100;
+	drvdata->battery_level = -1;
 	spin_lock_init(&drvdata->lock);
 
 	drvdata->battery_desc.type = POWER_SUPPLY_TYPE_BATTERY;
-- 
2.53.0

