Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.209.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798225877;
	b=o/qacmtlpMc/PkEdAU5lsWoyHOpRUywCjIwl7rA87O6CcwoeIZtPdnkOpMe/V9vrOncC
	 5Zc8xBFgTVdiIemW6gqqnPaxqo/NUabGSHwG1DK9prm4jpqoLTnf8mNoAA5r6xnp7t3wL
	 Kw5L9wG07EvG7I4ikMgZBP+rVuw0M/NaYCKllFYdGQsHew15+seGmVaNoVu8sjxM7Tf5h
	 MY2t+VxygLMM9vXoDbOJ+Nn5ilOwiqMMv11XlikWAwzZaoIT/f9irJ/dLvFcJHxrnxXMd
	 zOMIS72yPjfBwzCN1zZrP70uXmIP0MmWWUIEhRiF4KELI5JQza+S1jzqsTJdIno9s7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798225877;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ew3iSu4BTGOg+e/hHKUpO4XZJBtZSkemZByMwvO3jE0=;
	b=T+16ShhvAe2j8x8K5xXsRnT+06hKAILFBYW9PBLsBjVR370ZhmP+zkswjqZXC9K6jdkb
	 YPxE3SNumQX/oIKOAezWgFgF/Gd4+JLH48zyy+HpneChLO4uoZfvwq9a342z6+GPf5/oZ
	 vOyCV6nUSkYX9nuIGIAM/WcnDDhUHwtVN5KdlADHe4e8pHdySksq9tslSoG+41FI1aI8s
	 TXtfiqFX5WZ8hYaEo9uEwIWViu+FyrsOrVkMIEF+aez6IMH64/ivj+m/O73sSc0gzdMcv
	 5KbEh7ydcT5Vpb4kcpMbOP5YAy8RUkUS17k0U//zv48pLpHPodOeUCUxHxz0tnds2ng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arescorporation.com;
	spf=pass smtp.mailfrom=arescorporation.com;
	dkim=pass header.d=arescorporation.com header.i=@arescorporation.com header.a=rsa-sha256 header.s=selector1 header.b=hHxTi6nQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.209.58
Received: from USG02-CY1-obe.outbound.protection.office365.us (mail-cy1usg02on0058.outbound.protection.office365.us [23.103.209.58])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5226606A31A;
	Fri, 25 Dec 2026 19:11:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5226606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arescorporation.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arescorporation.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arescorporation.com header.i=@arescorporation.com header.a=rsa-sha256 header.s=selector1 header.b=hHxTi6nQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=vwIW9II50jGNRXhxVFEKrIt2FmssRJ7J+fFo6n8O9jVW76y4EkT1doeJTNDt44d1XTDZXYWf1gt7mG/NgTjC20cBO/OfmFGkenAc7YSgJET1rXTpX06LrjUR3C8EEzCdLeB+TlDCUSTk7A6cB/bcNkGoRtrxInHjBT9S93evJtooatHc4F8iwquDFiMt8aQmYzRwmejmrlCvB+DSG/ejE896KMPMu0N7j5dU2ZvE4awpMVoPQ0Y0GcL/ebOfQdAFUewCyM7Zg1Wi8Xy+nzyIqNVtS65EfLtdefBMixiVn3k1Byr1iZjq9Jne1LGTsM/6mj6FcYyy7wNno+JQpP8+FQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ew3iSu4BTGOg+e/hHKUpO4XZJBtZSkemZByMwvO3jE0=;
 b=EKup/C7SDWWTRGnAJI6J06P75kMubP79hCr058vNGsOLFWR2BRtACD63yfnL+Ln+W+Q0vYnTzS8TMTPXcClIZSoXK8XeG8PFoyhME3BtbMjMfI+2XT8zHYikSV+OMEuTj8r7mvyNWkss2IF13GbtCrSisy+ti9G4mY+Q1SPFYjOIahTDDlIEybGkmr4kRr78VQr8JTs61b8HTb6q5CwCDsw+0PhXtWcwz4RBTdX5zTfKSydo5/PDFTreo/iCW3IGPfw3Noox70oXTbSLKHjGF/eZs0YwbIz20pRikCFa+bVsExXA2IUV0IQRxlkBfbMY4WzeBC46CGYZ+1+sJdiNJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arescorporation.com; dmarc=pass action=none
 header.from=arescorporation.com; dkim=pass header.d=arescorporation.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arescorporation.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ew3iSu4BTGOg+e/hHKUpO4XZJBtZSkemZByMwvO3jE0=;
 b=hHxTi6nQTBgh3HIgKWW9RSz9OSElnxigFciSse9iaYDgja0CAFrg8eZZRB3y+VAkYLl0DACO0jYCDBj1Uy7JCk4ZFQjCGing7sLv2wsoanFE9qlCAhfx9AUeid9S1bMv6oovFYhpGB8TxAnEJwuMka1H4nKFhivW+BVEzdMRRjSMCfnowHkejcgaikqTWFUzR5KyY8nnH5ifb9OalMmpzV1JsGWLr9EFxGx/AAXvDyjh0n8K8OBEpIOJX+UUeOOQo9Hu7+lv7l3U8PtVkx2QKN0Ob5w3/gxU5+qhwpLEbJm7r7LCR6xURsj6jAaBmhAsVjA2qyDHzj9/cnh2bObKHg==
Received: from PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:18f::12)
 by PH3P110MB3057.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:1e9::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.19; Fri, 25 Dec
 2026 19:11:08 +0000
Received: from PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
 ([fe80::b13:b5ad:6cef:718f]) by PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
 ([fe80::b13:b5ad:6cef:718f%4]) with mapi id 15.21.0709.020; Fri, 25 Dec 2026
 19:11:08 +0000
From: Daniel Owens <dowens@arescorporation.com>
To: "jikos@kernel.org" <jikos@kernel.org>, "bentiss@kernel.or"
	<bentiss@kernel.or>
CC: "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH] HID: roccat: add timeout budgets to busy-status polling loops
Thread-Topic: [PATCH] HID: roccat: add timeout budgets to busy-status polling
 loops
Thread-Index: Ad2UozWqzGkV4R2STdGiR11y3h4miQ==
Date: Fri, 25 Dec 2026 19:11:08 +0000
Message-ID:
 <PH1P110MB1363D2EFBE2B880223CED285DA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=arescorporation.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH1P110MB1363:EE_|PH3P110MB3057:EE_
x-ms-office365-filtering-correlation-id: 508f78b0-af57-434c-b191-08df62bad4f7
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|41320700013|366016|261223233116899003|23010399003|1800799024|56012099006|6133799003|261009223027099003|18002099003|261026121527099003|261022075727099003|261026140227099003|261028144727099003|261021121427099003|38070700021|261021135927099003|261022105027099003|10067099003|261102123227099003;
x-microsoft-antispam-message-info:
 KlOhXwvxMTHYUmHXbASySJzuj94u4icRaulY9VHC2LhFE732QssBT7qs4tfzhEemyx8NtvIoh9udSCst9jYIeh03sYzypgTZvBVAObeWrVsALeEpkJtR9Kcv6FqTPE++005NbMzBJkJCZ2z+NV+99BQXALjvinRinvvAIiqU/4CtJzRfBbSd21+8gMXfGxeEzuFeoCaEJ58IR4fYmPM/DnuWNrdZUxqNGReLxfAVZ00PRNO9DRaHTxUekwHjdsVJWr3Z/AWuOyA92sT2GxoketnkeP9pHtIkNXPz8uGMs/n52MwSceRd62EmuyL3O7uD/Sol/sAtWb6HLBe040WZzgqQae1h6JKkvRCyUGh+hQ7HhAlp1Y7LV8+6p+4/EhGIhXN9+wb000KE9/YBEfZXzt86V/HrdMlRFmQHDdSJUkZCOWAbjpmZq2AiJ+aJ3x7Fh+/HK2vF1D5dPhIiupzYGDfWZIwMLiYGeNBzjLgbbUri0kzWKGpOzP5f3jFh3W96bmx4qqpfsSv+DrzY7UvVWWmOUJpjb+nn13X0jdnORRwRN+BdEpCQDGPLdBAZd8N+ZMe5PjO553xQiGifoY5ZOhm+ygP1pvBaUvDmnQ5G10nv508xliCZkJ31CKW1GGrQge5bijq7L5suNPf3eLj8G7FkgF2nRTMSrqIlcvkutWs6SBUbpHVRvWPVtDeA1nu7Ciht0xYvRInXaBCGrlS5b4GsrpyFEwYlxA+tCjAqhGs=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(41320700013)(366016)(261223233116899003)(23010399003)(1800799024)(56012099006)(6133799003)(261009223027099003)(18002099003)(261026121527099003)(261022075727099003)(261026140227099003)(261028144727099003)(261021121427099003)(38070700021)(261021135927099003)(261022105027099003)(10067099003)(261102123227099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?QyVwMG6jphXjp2k/n+3xuYEYUI1Gzcb3JwDtyK0nzICV/NzXFMuU9oDzNLAH?=
 =?us-ascii?Q?YBfCj2SKpjGedl6yIskQLMnQd6dK79+N19GNkpK+ypQiIZLEEA/Z0N8pEIr2?=
 =?us-ascii?Q?Bs7kWR/aoHabwjdvUG9pBBZXBOZZRvxXnwvcjkHVCzD4rjD8rwehleU2yXbU?=
 =?us-ascii?Q?HtbqG33UfidI9ZwfbAKV/Fb60/97WkcOfAirfn1Y313fjbJFmu5rlM62fKl5?=
 =?us-ascii?Q?9vagyvz4Cqfstq6PTr9+g349ACtF7wDzaZn5Ggd57+P2J+MA8F7JqRvlQDy1?=
 =?us-ascii?Q?hKdAOu4g/dTXn2VongkywA2fco/ypXCOHt+zfn7cNJXYrYFj6ne2/FrPtBkO?=
 =?us-ascii?Q?Hxlz4rhHtWRsoI4qNrqNjTo7Hh+BlJyTr4oFnyTTuAnnQgLa3LpVfJ/UrZQw?=
 =?us-ascii?Q?qYFwHSiUx7AwNcFaVVsW154wz2MPzwFrJ7Gt9TNjJ8Ub+etQjPaYbI8mBQfk?=
 =?us-ascii?Q?DJ8QhA/QWsImg0PtORrrRmWA9k8PFyOz+OGlH9GSqGszR9xZ01c7pMzjzHKK?=
 =?us-ascii?Q?TSxefXLfKh9DwAPj3OmwjLbOH4/zbxfI20rneXfGSZe3VgTPBHujaVInuFp/?=
 =?us-ascii?Q?m8r/4EfGc17Xvn3vTqKvRw0Ro3qwTO1/e2scN0oi+4NE5bc0VipYWA1oSQ67?=
 =?us-ascii?Q?fHQQjelhVXj18YK1/SAP9urC5wwLJiQgyQGmkfHY3BIrvkKx/Ws8LvzCxW4u?=
 =?us-ascii?Q?JgfCf0nfIynsRTheiUQ5/Vbj8S6+UZydP4h8law5p9pXp0lrEdWp1tNtp0O8?=
 =?us-ascii?Q?T/fu93QChrdSqpjySzbZB0EMOxZlAXJNtfQ9jh/04hhrDnDVu3bPMLU4d2Uo?=
 =?us-ascii?Q?kRpHa90sWdYn6X14QSI/f8jR53bP4B4cERiDXgxRLNk9o5ik+Gd8Wx92Zt7f?=
 =?us-ascii?Q?w6VTgqUczXkBM8IlxPCHh7gEYNZZ/PweqVKVzfN4MGZm9N8C+l28pav+gsL1?=
 =?us-ascii?Q?J1y9N0L9UVC4FBxCZD8Rj8pUV/+l5ODCI2ty9iGxkwNEKHeDlZqCY6UPdiM5?=
 =?us-ascii?Q?jIAkDOibKUKis9wpecsKL+SAgSHqzHh4iqywi3Q2J4w4v0upT7/2XujP7xjj?=
 =?us-ascii?Q?OgdOMH8O7xsOKJrFhJvd3USyGfbk+PXv1sFXPvkTomMD8gPbgNdCY8xrsJgZ?=
 =?us-ascii?Q?I+PkTTGbMJ6D7WHNDD9nau09P3JxtcuuSul0ejc30+nz22R8PFgurePZjUFh?=
 =?us-ascii?Q?kXup808S6UfWAKZVIrpU/REGpv2AWltktTxOVUOEEhXs7Tvf/Hvt3sbnAIwB?=
 =?us-ascii?Q?IAIvn1iwuDwuWpHCTlePiF2ZVXX60rkNB/VU4tlmbZX1MjNcht+/gQZMpmM6?=
 =?us-ascii?Q?uI+8idm9gsTBYhDbjibRpTPuYtQFT0fk5O+i+uK3kUzg6j/oKbVuevu2H84z?=
 =?us-ascii?Q?wymDqbDwqLieTs+pjcyauAJ35O0CfNoTFV36BfVr2w84Maq4BqvFlWPjmfur?=
 =?us-ascii?Q?GoUH3NTJT9VeAkd1hmcBGfws+Ed2/9ThYfdUe0oP+PbyCSLWYKP58791gLdG?=
 =?us-ascii?Q?DL/1rO+e5lbZi8w6KFqmZfCCf4b3FwEtiukAFN6PmB2sgyJER7XRhz5Mwpzv?=
 =?us-ascii?Q?kLd8LGr8E7tusJqi6E7ujD97+7czJ1vIRPJy2RCmRjRnFQMMeKEjDwnO39np?=
 =?us-ascii?Q?t+oPWgpyYvHhexgdOrasVyigTrWu+H6a/SxNYglEStxkmfOV0Xopxe/oixRK?=
 =?us-ascii?Q?ydHSIQ=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: arescorporation.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 508f78b0-af57-434c-b191-08df62bad4f7
X-MS-Exchange-CrossTenant-originalarrivaltime: 25 Dec 2026 19:11:08.6227
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb73d9b-8318-4520-b9be-149aab393ed5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3P110MB3057

roccat_common2_receive_control_status() in drivers/hid/hid-roccat-common.c
and kone_check_write() in drivers/hid/hid-roccat-kone.c poll a
device-reported status field in a loop using msleep() with no retry limit
or wall-clock timeout.

A malicious or malfunctioning USB device that keeps reporting BUSY holds
the calling task in TASK_UNINTERRUPTIBLE (D) state indefinitely while
holding the per-device mutex, leaving user-space sysfs/ioctl callers
unkillable and triggering hung-task warnings or panics.

Add jiffies-based deadline bounds to both polling loops and return
-ETIMEDOUT when the budget expires.

Reported by Daniel Owens of ARES, Ron Edgerson of Amtrust, Cory Dunn
of Citizens Bank, Logan Coulson of RSM

Cc: stable@vger.kernel.org
Reported-by: Daniel Owens <dowens@arescorporation.com>
Signed-off-by: Daniel Owens <dowens@arescorporation.com>
---


diff --git a/drivers/hid/hid-roccat-common.c b/drivers/hid/hid-roccat-commo=
n.c
--- a/drivers/hid/hid-roccat-common.c
+++ b/drivers/hid/hid-roccat-common.c
@@ -69,8 +69,18 @@
 	ROCCAT_COMMON_CONTROL_STATUS_CRITICAL_NEW =3D 4,
 };
=20
+/*
+ * Wall-clock budget for the status poll below. A device answers BUSY whil=
e
+ * it commits the data it was sent and the loop backs off 500 msecs betwee=
n
+ * polls, so this allows roughly 50 polls before a device that never answe=
rs
+ * OK is given up on.
+ */
+#define ROCCAT_COMMON_CONTROL_TIMEOUT_MS	30000
+
 static int roccat_common2_receive_control_status(struct usb_device *usb_de=
v)
 {
+	unsigned long deadline =3D jiffies +
+			msecs_to_jiffies(ROCCAT_COMMON_CONTROL_TIMEOUT_MS);
 	int retval;
 	struct roccat_common2_control control;
=20
@@ -101,7 +111,10 @@
 			return -EINVAL;
 		}
=20
-	} while (1);
+	} while (!time_after(jiffies, deadline));
+
+	dev_err(&usb_dev->dev, "device is still busy, giving up\n");
+	return -ETIMEDOUT;
 }
=20
 int roccat_common2_send_with_status(struct usb_device *usb_dev,
diff --git a/drivers/hid/hid-roccat-kone.c b/drivers/hid/hid-roccat-kone.c
--- a/drivers/hid/hid-roccat-kone.c
+++ b/drivers/hid/hid-roccat-kone.c
@@ -103,12 +103,21 @@
 }
=20
 /*
+ * Wall-clock budget for the write check below. The mouse answers within
+ * 50 msecs (see below), so this is far more than a working device needs
+ * and only stops one that keeps answering "not finished yet" forever.
+ */
+#define KONE_CHECK_WRITE_TIMEOUT_MS	10000
+
+/*
  * Checks success after writing data to mouse
  * On success returns 0
  * On failure returns errno
  */
 static int kone_check_write(struct usb_device *usb_dev)
 {
+	unsigned long deadline =3D jiffies +
+			msecs_to_jiffies(KONE_CHECK_WRITE_TIMEOUT_MS);
 	int retval;
 	uint8_t data;
=20
@@ -129,7 +138,12 @@
 		 * "not finished yet, but it looks good"
 		 * So check again after a moment.
 		 */
-	} while (data =3D=3D 3);
+	} while (data =3D=3D 3 && !time_after(jiffies, deadline));
+
+	if (data =3D=3D 3) {
+		dev_err(&usb_dev->dev, "still busy when checking write\n");
+		return -ETIMEDOUT;
+	}
=20
 	if (data =3D=3D 1) /* everything alright */
 		return 0;
