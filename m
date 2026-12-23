Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798026148;
	b=fm7ziL5DGB5vYck5F9JLzXEInuIZwhx1xm/48/9Urq7eOX0Zas+IAHaGMwdpWJLcaW7I
	 qySXdQMLvnOMlkDRkqtzsWGA9+pd4bagVfYR03LRhpGyxT5vbi6wKELlROouFVCK8XOWQ
	 AYbyGfXi8btr7RSk5uqy9LtpW/D90TlqHLnlMDAQBU3VU1UyFVaHx6Q6QTaRQICZdnkOr
	 rxYQuwRv7c3xfTfXAStu5FssXT0pCinqUfDtL3d+IgRhiE5pBke0IO3YceUWYvmc1PZ+E
	 SMPLDp8aPWwZx1PUGXXoDFBSfYgk1v7cyz2Y5WIRNE5k+cexdHpzprtTe0dD9/vBsuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026148;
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
	bh=PFXrU2tpmu9vJTeVrK97eJVOCreAwK0xNCy6+/4rvYo=;
	b=T/HxmxaofFssMxdqkNGNnexCDWetVmUFJlaXLWt2DlKxeIMZ4qeZ+LZg1HtUKmhoKVPb
	 G6DukyMeTnvhRXDmtEcOnDjX87W+z/Tzju1sz9tDqycDL/TfD2XvpyYzV1AdzsDugGOiu
	 qPCHlgHSwcG0VzLWkB0MYFeAvutDeKtdYTNLWBV6kOPmxYGWh68jZnN/SIEsXaJz/rWR9
	 B1BMxRiXKn8+OPK4C5rXdRZhACR/vG8Qm1HSBabKmwJWCkQiQKJjM/q6jNMSIcZCbx2T6
	 NTo7SnuPUonhS7XXemD13dVdt5/7ASXL8+8MEcrLXA5YvTRTSQGQwMR7q+4wXhYEQBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=UuQD9ltA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.6
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010006.outbound.protection.outlook.com [52.101.69.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC470606A33A;
	Wed, 23 Dec 2026 11:42:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC470606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=UuQD9ltA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Zg3sLypzVjKBwb5t4Wb4LSCxieG0vb5Vu6z6qIXCwszFHvhoEEKMUuG72b32psn5yZ3wV8DRiUMfX9Wx0R2oMFUsXrwsmX8hP9iS8wuD2Mag+TM1by0iYpvL9ig/njQpRxgJYFAfZsnU2GKO5hMpFNMgmZpYGeoPGNpKF030Z3T86lgg5/l7of4lpm1XN85aFAmi7+7GqN3qiDK5+xFUS7cMIQOwoMnq5xZZr66FPKom/SWE08rdChV3rYS/UuqhyVO2cwhFPBb3E4a8jCjKQsuxeX4uKtChQjo2NuduZ4OctUU+r1aa0D5MVfAm0E9Gv0UNhm1KnGcLyu8cwkeOjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PFXrU2tpmu9vJTeVrK97eJVOCreAwK0xNCy6+/4rvYo=;
 b=i1LNOtAZjcM7UyCokDAYsbXi4qYSWfhZb40lLxq700/4dMgnWlSetCks7M5rT3Ck1RDig7ClX2jcn2XwHzw7kttEZ/BB3t0MyijlFwf8QE37tAJxoty7CeibkWCdPGKurySIsYbWmRjLPOtbwNQBLNxmLYE+2gDM4MnaNtSYSvT9H3gNWZWuUcr11mlVeomQY6dGhflWyBc9LyQ+6Bg6FbJEgQer7+pDFS7k4flabz6QWw+AyYgNwvvhCwAFKzm8XQerN/2eH6v5zrnWP0Un2YEYnn0nhorqJugLT3Q/F6hapeKFq5H923VpXshI9EUUpr7Ugij+z98rXRVs/DVrGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PFXrU2tpmu9vJTeVrK97eJVOCreAwK0xNCy6+/4rvYo=;
 b=UuQD9ltAZwVCsKdfQlpegdFNwpegO19TjqZdaRi4H3lV7W2v0dVJj0v1DCfRqW9NDSNczeydXysvQN+1w+Rg9CxNho3wT3avlhrf1Xwelb0SdeDyQdNb17gEOTZGAjDF52E+el9EPHINJtvIoMsxgUSYbB0LD8+kUO7IlV42B3l8CSTlE3Gpv+ARUmWX9gbZx5G/i6n3Oq8sRnfynaYl0cLl+2VT9v1yfrUQQs2cNLUtWCwZBctC3sbd10FnDegWqGU7whIzPRlpmpB+gcgtba8NabUVBAHMweKQEninjXC64HuROOgqb7QMSCk097FqmrfTFP3gA6I9qBQAoiOkRg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by PA4PR04MB7742.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 23 Dec
 2026 11:42:24 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%4]) with mapi id 15.21.0731.010; Wed, 23 Dec 2026
 11:42:24 +0000
From: stefan.ghetu@nxp.com
To: sofia@schn.dev,
	jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] HID: hp: Do not report a battery level before the headset sends one
Date: Wed, 23 Dec 2026 13:42:15 +0200
Message-ID: <20261223114215.2112485-1-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AS4PR09CA0011.eurprd09.prod.outlook.com
 (2603:10a6:20b:5e0::13) To AM6PR04MB4472.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|PA4PR04MB7742:EE_
X-MS-PublicTrafficType: Email
client-request-id: 781120c5-0ef8-4b7e-86d2-84d5f4e6b582
request-id: 79e2b8b2-fe1d-4a8a-cca5-08df60e9d01e
X-MS-Office365-Filtering-Correlation-Id: 79e2b8b2-fe1d-4a8a-cca5-08df60e9d01e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|19092799006|366016|1800799024|23010399003|261028144727099003|261009223027099003|261009221227099003|10067099003|56012099006|261021121427099003|261102123227099003|261022105027099003|261021123027099003|261026140227099003|11063799006|18002099003;
X-Microsoft-Antispam-Message-Info:
	g2BqwPBSlkAJzUjNYep+QZEmjO4ut2e3743YrbDD9bVSK9YtnBeau82KJ8+4v/ffWF0zT4KiVdsMWrkl3KukApJS8/5/HqVXSac1X87FBVQqLxf1vG3r2OkcD5dbzX11t/th2i4JRI4VAqGb2684D3KCfrOQiL6zCID7ZaS5DuHzs/yebcCoonu4CkHseIWZqGWoH+VEEiL+NRx5fAE64/itsQ1P3lhTjnqr7BL9Em9Mmf3T+X3Wy822iIWw47LJYa0H6SQ5q4o8NGMQHka3+oyTU36uSLdDFKzocDblGlbFfGl8Gvd1KGgqdAARfby1dGBHBQGQQDdkC4uNn/2C5VTN1AV7AuVAY7Xgaqy9myKCXvmVVTLsIm3rUqr5ZXRVLYROZng1kltQcnpUQttGFg3yxiX4vanwq183c7D15m5+Qw8aK3T99fwRkejz/LPPATVocVMtoZjD7AudhkWHspxBF41e/k3NS+pNTquIZ/7jaGjMd9Dx+M8nU2u5HU0WRGv74NHQaPLWJHClCyaQpRfpOvJ8So3G6pKLWxlLOjndhmIqWwrSV3e6L1iJL5uBkqUH55dVF13OiRAbXONr1PVI/4PEAcCqPOoKGe/5uZaJAuwTpI8/M4jktqMge6skSCZsHE0n7o39mEAsnw2Nwnts/3VSZZTVNUtQsuXW4Qw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(19092799006)(366016)(1800799024)(23010399003)(261028144727099003)(261009223027099003)(261009221227099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261022105027099003)(261021123027099003)(261026140227099003)(11063799006)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?DY8vnUb3E4FZn8VtJ0Fbd+D5MXjyxQNkEa+WQ8GjEjqmhGaVQ6viEQ/MDG13?=
 =?us-ascii?Q?uxkK6hQ97scsici/0ayLdtgdsS/zM0yFzCp76VrsA4uFGXtox9mPdOlMjy6w?=
 =?us-ascii?Q?SjCjIVABoDeEHgTxMKKGyZvK86rE9fYZbMFs7nFdwIdP1TeK0WXR68+2KqPL?=
 =?us-ascii?Q?U3EnTfAxuqMLwGNYDFIChyZ/y76zyXSmVYHTqs850M6TyddZVvxrvkysjFVF?=
 =?us-ascii?Q?tvgpERm4/OVq0eXCyKZULxWGHE76G46mCt0rDxQJ39xSColjZHXT2o/VA4YM?=
 =?us-ascii?Q?ih8l+OJfiahSttk11KZKR4ViImiLpaJY9bS4IiZyakkuV7xYKz/+z/WdTpq/?=
 =?us-ascii?Q?bJkNcA6IP0ej6xyjTZuCTJHamGCDnCMTj00pb9dozP4XYOPcktznCIYV2TKM?=
 =?us-ascii?Q?EYlZcU027MjOCJrnWZlJ2BB+KzfT414hIj+kFv1BrKmC4J6GII0jWxztKC6s?=
 =?us-ascii?Q?saivQGGymPUw2A6vCcaRDd+kjTvKNGGX/cZKue6tHsByCHvHROPT7d0Rq3Jj?=
 =?us-ascii?Q?MBOlqyVR4tflBMscIwX53f1yEszDY/zYvZy/Kf2QUkeTsOswGS6YoBwHvIr3?=
 =?us-ascii?Q?WSd9w1EPbtYiUTloid/dcHPsHA/0LU20wdsNME0RB5SnqYFfuRP9YrNGhYrL?=
 =?us-ascii?Q?60k/LQgRNIimgEnoNRqetbPa0qqgqDzzwmgRenPYeqkGIBCwYJ0jCQiA+QTh?=
 =?us-ascii?Q?w/n4kZKJV6rbwUREnebBGUzhzO9eazl4uGrXcMfyhuEVQWkQxyCUIkuBq48o?=
 =?us-ascii?Q?2FlYogUboLhOls7fFP7OuRsOTS9OmCGbqNz8wFm6hGZ1CXlbCvw2stka2YhW?=
 =?us-ascii?Q?ymD1+YnC/jVypbXNpy34KLkn+d4PXNcMCGsPmCIZ2iwn5V1eXrZxlhqj951B?=
 =?us-ascii?Q?OsIdG9pBxmo6AMHUAyWpLflw6MpuzQogGEDEYGUSBsjOBaofzR4/2bFnrA7z?=
 =?us-ascii?Q?HFVDL07QXA8u0jh7LBgsnEHRqYi2/ApKHH5TIMdpBAgXz2lzydoAYzmC6mnC?=
 =?us-ascii?Q?hgLzMElMKLaPtJTN2dXO9qIxgBf9KtLNgjl220Sy5dm63mpKueDgMlK71mNI?=
 =?us-ascii?Q?xw5tI4mRiAbUcAMkAg3tQ2vPSfMHJdWLdJBZLk5JRUy8tPC4Fr9FvlmoLtga?=
 =?us-ascii?Q?2zTGQ+gH1P2rbnP3NRdzWNpCdpnrKguq1T3xxSe+y5Kl59xfrJnqHjdnWLFx?=
 =?us-ascii?Q?D76n9BRHkv2ywZkFKkuUbb5uwfVRZZn71hHRBGDbuyRHOc4cTX5A23bMw0cw?=
 =?us-ascii?Q?JuweSqjZlP6teTHZlVOTEaZjDapihPKkccSwI5MOA5fvVB6bsHh6ToglnD7A?=
 =?us-ascii?Q?ezz/j1WGNA8zQkExG4sVVRAWu9yk/IkqFuIUXDaTqLtSLIW2rhkP9EKq3KaA?=
 =?us-ascii?Q?xXBIpfi9qny98Ld+d9ShU6+eKVm6uC8poejX9PcE96zH1UmzOXzOrRmnw35y?=
 =?us-ascii?Q?ao0J1m229NPsqxoj5H7j7uXbzNj3XM4PyQRdo77Z4vIUQjjidSXwbbyv5bvb?=
 =?us-ascii?Q?dwO/2GLZyhhW/IYLw+Q/Xel+KQ3s3qTCnIaILM/e5CCGG3kAiUKMqQts+tQc?=
 =?us-ascii?Q?ZVWzyuZ+TNB8/B88KYV0v7qDYEPqPnIx/VzuvK/oaLv8CH9xL/8/EXZob/qk?=
 =?us-ascii?Q?TbEPxSu7i/QQA4uQfw3kfCZBuufhktI3Yi5YrY7yN5iMr+vkJqbheep8H8xg?=
 =?us-ascii?Q?kdhxKIlcAkKjcXxnfl9GCa7eVEbmjupoytcUOOB+SHe1ll1VAgFhPN2hAUuz?=
 =?us-ascii?Q?2Z/SBLU6NQ=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 79e2b8b2-fe1d-4a8a-cca5-08df60e9d01e
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 11:42:24.7133
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8wggvqsO896AqO3Lh+oVxK/u17R7B7lDtBgKMWyJlQSCMFDJdza9ThdtWoeE0PbvIeBQcOUEksc2MNeLQq5Owg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB7742

From: Stefan Ghetu <stefanghetu9@gmail.com>

The battery is registered as soon as the headset reports that it is
connected, before any battery report was received. Until one arrives,
userspace reads the initial value set in probe, 100%, and the status
"Full". After a reconnect it reads the level and the charging state of
the previous connection instead.

Mark the level as unknown in probe and on disconnect, and return -ENODATA
for the capacity and "Unknown" for the status until the headset reports
its level. Clear the charging state on disconnect too.

Fixes: cdda4107e527 ("HID: hp: Add support for HyperX headset devices")
Signed-off-by: Stefan Ghetu <stefanghetu9@gmail.com>
---
Applies on top of the pending "HID: hp:" fixes, v3.

Tested with an emulated headset (uhid, with the report descriptor of a real
Cloud III Wireless), not on the headset itself. Right after the connection
report, before any battery report:
  before: capacity 100, status Full
  after:  capacity -ENODATA, status Unknown

 drivers/hid/hid-hp.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/hid/hid-hp.c b/drivers/hid/hid-hp.c
index 4140f0c..af0ca30 100644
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
@@ -255,6 +260,12 @@ hp_headset_parse_connected_event(struct hp_headset_device *drvdata, u8 *data)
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
@@ -281,7 +292,7 @@ static int hp_probe(struct hid_device *hdev, const struct hid_device_id *id)
 	drvdata->hdev = hdev;
 	drvdata->is_connected = false;
 	drvdata->is_charging = false;
-	drvdata->battery_level = 100;
+	drvdata->battery_level = -1;
 	spin_lock_init(&drvdata->lock);
 
 	drvdata->battery_desc.type = POWER_SUPPLY_TYPE_BATTERY;
-- 
2.53.0

