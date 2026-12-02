Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796236716;
	b=FQDKGOnIm6KxGYAS4+RzczeWfGkqm2maUQ3GzHHkUIwTPtuwCZfkRLO2veCYhl3p+BLT
	 nYvuaWId0zIPBSbJ+DlnzerzyAuNgLoOfpNByxLOJZGn4EtLL4/JFv7pai0clH1dsIEQs
	 DBQEiL3JXdWnybWqvlV07gI0i/jsaSKywSCh9XFGd5bPOoe0FSUavQoNqhqJeW7wUqnLj
	 iqd1wa8EbdXAgTwQTjogAKDaiJ1DPCWFZHE0C/9kqmT/dpIQMEEe1feHIHUJRB941SmM9
	 FYkRNyAcS0K6NXmblaXhIt4Yo+ySGn9QG3WIPSzdOaLj+ew2si5uDnrm9f1t7egg8qw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236716;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=D6P5zy/EgcnELng6pN/Vwy3YRRGtlHEzeGXe5mdE1EA=;
	b=zhO1gQQAmbsNOOkjskE9PgnLBqozdfFd01HfS4P75bkspPkqlBJ3U9jO6Ibl+Z0orDwn
	 S9OadCnGXzNJc8qgBLYAGYLUearDmUVekkkq3uV/98CJrMFV+Lo5EU3h+fjmsctM3rCDg
	 Kj8Sp0CwY3Jqnq9z4gW5slZrx2Kldq7OUaIvKJ7ci62hLGd0QvBH3JhEzL+846etHMmNW
	 pXn4DHb+vy2pLQDzmSm1NWmUpqHU1Ef+BJwqQ97R7rDvK1BuzfWIE0O3pz/1VnUDOgcj7
	 un0W9buxkw09dlF43xwZpwxPaH8QbM/l2MTDunM/vOBTouOnMTFZmN2xPm1qmI0x4Rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=I4Et8IJ7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
Received: from sender5-pp-f112.zoho.com (sender5-pp-f112.zoho.com [165.173.182.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A0E4606A6A3;
	Wed,  2 Dec 2026 18:38:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A0E4606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=I4Et8IJ7
ARC-Seal: i=1; a=rsa-sha256; t=1796236453; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=PSDzOReogBwzoMDcH6Zbhh7opR0cYFTIEmN128D+SPHwvFUxmzx8T/3vZY7XqQJHoQBs/ta6VrI1PUKCP2SWmHdNe6oLUfQ1L6r18GvOjmsMoOK39hVliY22mhkFBclXTx/vQ49R3XGxRdY5cPsqurYZ30YhF6w2SRvF0BiUVn4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796236453; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=D6P5zy/EgcnELng6pN/Vwy3YRRGtlHEzeGXe5mdE1EA=; 
	b=QXJWzjGfkLfYTWdxLAPTvEqsdn3faDhp2CZlviIqkQ0Mes/Izo1EQ1Plam1rhyIiYhagI882r8L/w5yNL7p3RRn7bTAXiiFakK0OAqMVNf8vKMCWr6bgqFn9u5QNukLwJ1uwP7NXOZKXWzEsqxZYYf4gu1zsaLEKpvS6O+OS2Q4=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=I4Et8IJ7fCQ2iLGVu205tUjxuSpgfl53JBk/ERQ0xebk+Nql4iBSfjKhxyo2SMVKU+LHeLEsrsQkpepdyGypsUqgKxUxBb9UeX+SEjuWfdevzmvGjQgKiaX/sdDQGKJQSjwjtFdx1TncAnWd8VVCeHf0f4jnDgKupYwhkrYGe1Mn2ku4VIAJHt3Y2FsSXZtAp20/yjVqJgNAXyuuL3hWpF8JkTCao7vET+OF1ThirJsO2tS7D1uaebv8Gc2mLXOse4lqKOgdSvrqKhN6JZpwUQSARK3orYW1fJxp4iWw6XiwTqe7KHjL+DaYqlyjHMHlNbJ3sUhDdHNWmxVoAiTUtg==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=D6P5zy/EgcnELng6pN/Vwy3YRRGtlHEzeGXe5mdE1EA=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796236450444627.2511129423802;
	Wed, 2 Dec 2026 10:34:10 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Thu, 03 Dec 2026 02:33:26 +0800
Subject: [PATCH v6 10/13] HID: haptic: Decouple from hid-multitouch and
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
Message-Id: <20261203-hid-haptic-kmod-v6-10-95a1273b9e40@rong.moe>
References: <20261203-hid-haptic-kmod-v6-0-95a1273b9e40@rong.moe>
In-Reply-To: <20261203-hid-haptic-kmod-v6-0-95a1273b9e40@rong.moe>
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
Application (CA) or a Collection Logical (CL):

A CA is a dedicated HID application, i.e., not associated with other HID
applications. Choose the first HID input device to attach the FF device,
as other FF drivers do. Haptic Mouse usually falls into this category as
long as it follows the example in [2].

A CL is contained within another HID application. The HID input device
handling the manual trigger report must be the one handling the
associated HID application. Haptic Touchpad and Stylus usually fall into
this category as long as they follow the examples in [2][3].

When HID_QUIRK_MULTI_INPUT is set, the quirky collection hierarchy makes
no sense anyway, so the first input device is chosen instead.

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
Changes in v6:
- Print dev_name(&hi->input->dev) instead of hi->input->name. The former
  is its kobject name and is unique, while the latter is not unique
- Update the Kconfig help string to reflect the fact that hid-haptic
  becomes generic
---
 drivers/hid/Kconfig      | 11 +++++-----
 drivers/hid/hid-haptic.c | 54 ++++++++++++++++++++++++++++++++++++++++++------
 2 files changed, 54 insertions(+), 11 deletions(-)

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
index 40bb641fc1f5..aae4ff1f0cca 100644
--- a/drivers/hid/hid-haptic.c
+++ b/drivers/hid/hid-haptic.c
@@ -9,6 +9,7 @@
 #define dev_fmt pr_fmt
 
 #include <linux/bitmap.h>
+#include <linux/device.h>
 #include <linux/err.h>
 #include <linux/input/mt.h>
 #include <linux/module.h>
@@ -566,19 +567,55 @@ static int hid_haptic_init(struct hid_device *hdev, struct hid_haptic_device *ha
 static int hid_haptic_check_prerequisites(struct hid_device *hdev,
 					  struct hid_haptic_device *haptic, struct hid_input *hi)
 {
+	struct hid_report *report;
+
 	if (!haptic->waveform_list_report || !haptic->duration_list_report ||
 	    !haptic->manual_trigger_report)
 		return -ENOENT;
 
-	if (IS_ERR_OR_NULL(haptic->input_dev))
-		return PTR_ERR(haptic->input_dev) ?: -EXDEV;
-
 	/* Check the prerequisites only. */
 	if (!hi)
 		return 1;
 
-	if (haptic->input_dev == hi->input)
-		return 0;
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
+	 * A Simple Haptic Controller may be either a Collection Application
+	 * (CA) or a Collection Logical (CL):
+	 *
+	 * A CA is a dedicated HID application, i.e., not associated with other
+	 * HID applications. Choose the first HID input device to attach the FF
+	 * device, as other FF drivers do. Haptic Mouse usually falls into this
+	 * category.
+	 *
+	 * A CL is contained within another HID application. The HID input
+	 * device handling the manual trigger report must be the one handling
+	 * the associated HID application. Haptic Touchpad and Stylus usually
+	 * fall into this category.
+	 *
+	 * When HID_QUIRK_MULTI_INPUT is set, the quirky collection hierarchy
+	 * makes no sense anyway, so the first input device is chosen instead.
+	 */
+	if (haptic->manual_trigger_report->application == HID_HP_SIMPLECONTROLLER ||
+	    hdev->quirks & HID_QUIRK_MULTI_INPUT) {
+		if (list_is_first(&hi->list, &hdev->inputs))
+			return 0;
+	} else {
+		list_for_each_entry(report, &hi->reports, hidinput_list) {
+			if (report == haptic->manual_trigger_report)
+				return 0;
+		}
+	}
 
 	return 1; /* Waiting for the relevant input device. */
 }
@@ -586,17 +623,22 @@ static int hid_haptic_check_prerequisites(struct hid_device *hdev,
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

