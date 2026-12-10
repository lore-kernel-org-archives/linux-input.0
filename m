Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796926008;
	b=rGudCrzv2JojBmz91xAeoN3su42yPsBmkXbxcBBPw9BoBFMgWk6HsODcQcpIFwhPdN2k
	 jsE5X8res3Y8iydMgHGDf8Lc1l5nUdU58LDp/KGggaleih1ZtOZviyOIz/o9oNVMwzXcC
	 iomMaKPorpgKIJvlWKWYXAkt104zeU4JfBQ1i3+jUx5RUlndfWCqUw2UJK8oqvexJbqWV
	 RSE5lrKGjuuxQykobMR8k7H1+VPXCvzOxwsR/2rOza607wMxt8ZVqcjmBWyhPuzH26NOY
	 9rB+XkE9HambxCbmP8ay2IEPPZDrkjdT4GIlbatr0R/2lDc5gtb8HcenKpum1TP4rpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926008;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=QridflCsC0CfCd5GJcciCDQV7VniTyNXBFizrGdGGO8=;
	b=wB+YsWogBUYrLa4JnKxQo7rxqFpSl7U56pTQos2R8lFULpUN+JN4xh+O798MLJoPPJZy
	 GggecENrs5zlliPZ9KGZK2I+ja6r8rJZJ8qIEcYMvVG2Tph3B1X4F0Ddk+ajHm6/1zdYa
	 ofYpAROerJScsRRZ57lbn1+wAlSlKlHBVnkOgm6AFNuiakgZYZXskoBTvs42jRA8AX03i
	 pmVXnTN0iW2dPwtuXSr45klNcEfOJ+oHR3UoTlR4cnAyZbzNsGxZZdPXLnvqHo49aEmnR
	 oNagA4CRaVzCMWlQW8OHsJ6rXBWgJzdnZVDcRH1hQeQ4bhHs9qR5HYG3//DVrGqTZ8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=XuIxHov2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E3F4606A31D;
	Thu, 10 Dec 2026 18:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E3F4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=XuIxHov2
ARC-Seal: i=1; a=rsa-sha256; t=1796925882; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=NJZ9Kw8L16a4PYjpwhJJ0qIzAP+AQRjcfAOsCCc1BrLlD+UVaty5MeaedTa1EbTmvBf9pT1vD0nUtm1zVL+p8uAzb22Jmu5Dok3sVArDecd4ORDSrYpmH71lTmW16GYtepLjnT/KCKUia92AALv01AbJRdNdFE+vemtGTyt37Z4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796925882; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=QridflCsC0CfCd5GJcciCDQV7VniTyNXBFizrGdGGO8=; 
	b=ULy8k4fuazb7zww9uBfu4wlcKK2A58HhxA7QTxHfZ/pnt6cXzigsk7ABdBqVggjwdu4e5hFrjke0ujBuWpGLosTSW8vZ9fLYC3keQFGmyt3ox5Y8YyIoHJ/zImDE8hFp6ir5qfDRpIclFsT4KLf9S87bTl/9ZNxTUS2qINeTQfM=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=XuIxHov2ZoIRkrcykoAGtG3yeI/ZjE4M8psIgS8wvIrAF5L4J7Vs0TG8j4vZXwRXqwOlSQna5kGPwUnEbJWxsHGs/NVZSkqbgdGWxotki8rWCUM2ooGPzSaMzI7dj4ah5oczoSd0zXMQ3kDJ3tik1JIwHneZKuULHsuLeQ59YxpERFGAC1fI/FjMHAV/+C5tbCRM1Q2f8D7e1bZgcwbSFPODkDSBFZ0gH2gJTMmWFm+lCJH3wagZCmAEuqKS31oAw0u+9+1azAEFv0rf0/j6B9Z5Vb9yUnPa+U0GRzbJgpEUGneMPMbA7+uTZ4U/IbgAzimGPosQ4UoogqXeV/KQ6Q==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=QridflCsC0CfCd5GJcciCDQV7VniTyNXBFizrGdGGO8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796925856986318.8191720581232;
	Thu, 10 Dec 2026 10:04:16 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Fri, 11 Dec 2026 02:01:22 +0800
Subject: [PATCH v8 12/15] HID: haptic: Decouple from hid-multitouch and
 support other devices
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-hid-haptic-kmod-v8-12-5cdd4ade6c42@rong.moe>
References: <20261211-hid-haptic-kmod-v8-0-5cdd4ade6c42@rong.moe>
In-Reply-To: <20261211-hid-haptic-kmod-v8-0-5cdd4ade6c42@rong.moe>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Angela Czubak <aczubak@google.com>, Henrik Rydberg <rydberg@bitmath.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Aaron Erhardt <aer@tuxedocomputers.com>, linux-input@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Rong Zhang <i@rong.moe>
X-Mailer: b4 0.17-dev-ce4c1
X-ZohoMailClient: External

Currently, hid-haptic only works on multitouch devices that have passed
the pressure unit check.

According to [1], a Simple Haptic Controller may be either a Collection
Logical (CL) or a Collection Application (CA):

A CL is contained within another HID application. Choose the HID input
device associated with the said HID application to reflect the same
hierarchy. Haptic Touchpad and Stylus usually fall into this category.

A CA is a dedicated HID application, i.e., not associated with other HID
applications. Choose the first HID input device to attach the FF device
as other drivers do. Haptic Mouse usually falls into this category.

For non-INPUT_PRE_APP devices, the collection hierarchy makes no sense
anyway, so the first input device is always chosen.

Fall back to the above strategy when hid-multitouch didn't choose an
input device due to pressure unit check failure or non-multitouch
device. In this case, hid-haptic works without the integration with
hid-multitouch.

With these, hid-plugin now becomes a generic plugin, so also add an info
message for device identification after haptic is connected.

Link: https://usb.org/sites/default/files/hutrr63b_-_haptics_page_redline_0.pdf [1]
Link: https://learn.microsoft.com/en-us/windows-hardware/design/component-guidelines/input-haptics-implementation-guide [2]
Link: https://learn.microsoft.com/en-us/windows-hardware/design/component-guidelines/haptic-pen-implementation-guide [3]
Signed-off-by: Rong Zhang <i@rong.moe>
---
Changes in v8:
- Match the hid-input device's original application usage against
  manual_trigger_report->application (thanks Sashiko)

Changes in v6:
- Print dev_name(&hi->input->dev) instead of hi->input->name. The former
  is its kobject name and is unique, while the latter is not unique
- Update the Kconfig help string to reflect the fact that hid-haptic
  becomes generic
---
 drivers/hid/Kconfig      | 11 +++++-----
 drivers/hid/hid-haptic.c | 56 +++++++++++++++++++++++++++++++++++++++++++-----
 2 files changed, 57 insertions(+), 10 deletions(-)

diff --git a/drivers/hid/Kconfig b/drivers/hid/Kconfig
index 04ab152b3d54..a804bee08cce 100644
--- a/drivers/hid/Kconfig
+++ b/drivers/hid/Kconfig
@@ -112,13 +112,14 @@ config HID_PLUGIN_CORE
 	bool
 
 config HID_HAPTIC
-	tristate "Haptic touchpad support"
+	tristate "Haptic usage page support"
 	select HID_PLUGIN_CORE
 	help
-	Support for touchpads with force sensors and haptic actuators instead of a
-	traditional button.
-	Adds extra parsing and FF device for the hid multitouch driver.
-	It can be used for Elan 2703 haptic touchpad.
+	Support for devices that implement the HID Haptic usage page, for
+	example, touchpads with force sensors and haptic actuators instead of a
+	traditional button, as well as mouses and styli with haptic feedback.
+
+	The plugin adds extra parsing and FF device for the these devices.
 
 	If unsure, say N.
 
diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
index 45034a38a6c5..5d736d9a9c67 100644
--- a/drivers/hid/hid-haptic.c
+++ b/drivers/hid/hid-haptic.c
@@ -11,6 +11,7 @@
 #include <linux/device.h>
 #include <linux/err.h>
 #include <linux/input/mt.h>
+#include <linux/list.h>
 #include <linux/module.h>
 
 #include "hid-haptic.h"
@@ -551,14 +552,54 @@ static int hid_haptic_check_prerequisites(struct hid_device *hdev,
 	    !haptic->manual_trigger_report)
 		return -ENOENT;
 
-	if (IS_ERR_OR_NULL(haptic->input_dev))
-		return PTR_ERR(haptic->input_dev) ?: -EXDEV;
-
 	/* Check the prerequisites only. */
 	if (!hi)
 		return 1;
 
-	if (haptic->input_dev == hi->input)
+	/*
+	 * Honor the HID driver's choice.
+	 *
+	 * If the driver didn't choose an input device or failed its
+	 * prerequisites check, initialize the haptic device without the
+	 * integration with the driver.
+	 */
+	if (IS_ERR_OR_NULL(haptic->input_dev))
+		haptic->input_dev = NULL;
+	else
+		return haptic->input_dev != hi->input;
+
+	/*
+	 * A Simple Haptic Controller may be either a Collection Logical (CL) or
+	 * a Collection Application (CA):
+	 *
+	 * A CL is contained within another HID application. Choose the HID
+	 * input device associated with the said HID application to reflect the
+	 * same hierarchy. Haptic Touchpad and Stylus usually fall into this
+	 * category.
+	 *
+	 * A CA is a dedicated HID application, i.e., not associated with other
+	 * HID applications. Choose the first HID input device to attach the FF
+	 * device as other drivers do. Haptic Mouse usually falls into this
+	 * category.
+	 *
+	 * For non-INPUT_PRE_APP devices, the collection hierarchy makes no
+	 * sense anyway, so the first input device is always chosen.
+	 */
+	if (haptic->manual_trigger_report->application != HID_HP_SIMPLECONTROLLER &&
+	    (hdev->quirks & HID_QUIRK_INPUT_PER_APP) && hdev->maxapplication > 1) {
+		struct hid_report *report =
+			list_first_entry(&hi->reports, struct hid_report, hidinput_list);
+
+		/*
+		 * Some drivers manipulate hi->application and could potentially
+		 * cause double input devices for the same CA. If this is the
+		 * case, the second one usually has nothing to do with the
+		 * driver's input, so choose the first one instead by matching
+		 * the original application usage from the report.
+		 */
+		if (report->application == haptic->manual_trigger_report->application)
+			return 0;
+	} else if (list_is_first(&hi->list, &hdev->inputs))
 		return 0;
 
 	return 1; /* Waiting for the relevant input device. */
@@ -567,17 +608,22 @@ static int hid_haptic_check_prerequisites(struct hid_device *hdev,
 static int __hid_haptic_input_configured(struct hid_device *hdev,
 					 struct hid_haptic_device *haptic, struct hid_input *hi)
 {
+	bool driver_integration;
 	int ret;
 
 	ret = hid_haptic_check_prerequisites(hdev, haptic, hi);
 	if (ret)
 		return ret;
 
+	driver_integration = haptic->input_dev == hi->input;
+
 	ret = hid_haptic_init(hdev, haptic, hi->input);
 	if (ret)
 		return ret;
 
-	if (hi->application == HID_DG_TOUCHPAD)
+	hid_info(hdev, "Haptic FF connected to %s\n", dev_name(&hi->input->dev));
+
+	if (driver_integration && hi->application == HID_DG_TOUCHPAD)
 		__set_bit(INPUT_PROP_PRESSUREPAD, hi->input->propbit);
 
 	return 0;

-- 
2.55.0

