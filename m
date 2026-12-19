Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797676033;
	b=0PpH5mvkmBNzUrsD9lLRBcM4LRQXzLz9k8lKGtfHb/46LxvUQpzbGQlIJcUc5pwGJNxd
	 sDMxfuGosUfsy7gOhM9CK/0wweW2hjhf/6NulmHP2yvAQCuKpLllMVFOoXWdbOm0hQQGl
	 HRK42QiohDN6ulVhnReG94XpLgyUVr5ifVL3JDsmjZEjosPTdSgSDnkvsz/WYDUCS0qTw
	 PiUmIuAC8xquh3EbKu7ErMncr9LVguTmAF61rU0NlmPJTgd66/FFd8/YXSRLaDUTDNtQ2
	 zainKxigQxwRmsRSxZOUvMPhYvOBpZJHLbyLfy9SrQMVIDK0blb+U1RhKzBg5Mye00w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676033;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VswPUvomCVO6XfDZA/L8zd1bo5tS7koM7bwgBO44o7Q=;
	b=diX3QiYcfu6VNN5sd2DORu+exTOvllBwjohbxIP4qn07bLqyaSOHsPBnHfJteI3acNom
	 e9h0cIgpTFQNGQ8om2Bs3TQfsQIKUnzNUgeDrpYMH91pHOWLzsoOUm7ZdApNXrvduRBda
	 Ay252f06cANMe6bKKlhZjPogil6ysBMH5jWGpBWAH8evA8DDuhcUJ5PLKWnQtzpMMXLEc
	 FWuMGuzMcnSNcuLLKxNhB94y4TAB4oR042x5CoALzMCz98ApXF8XKvCORYFW3VsgOkU7U
	 U1jUzsigELymlk3qk9ZH9mbK3L1w+4405d1Rp7cvJhi/K4QOJCWjKZhQSxMrT6ryBxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9jr1nqp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF889606A334;
	Sat, 19 Dec 2026 10:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9jr1nqp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797676033;
	b=mrqkidNpG6vXFzWYuFgPwGkCUpQJpOsvHmy5jfIIUFHXqo5ValWrXW6pDo2tPwKycnpJ
	 IkIx/IFqKuhlWQEupsIqlehzunTnYBOUae5RqVpQ+/WhMR/8dxzeaqV47/Fx/ScC7LKrz
	 fdC7EhJnYvbyrRMzwEwPq0BjGnIEKoB5R5KQ99I5Tg/MNAqYHidvJYJ04/oXdvvBDvWaN
	 MNf9cGAcWNlKFcuQpiGIWJcBIYvZnuyai6JfOvZD4GwKp/0u9wfmPIAIbSHO/STSMwL+k
	 TsTKsdoTP6KjUxl8phrM2PZaZI+O2G147G7+aRxF1mTsDTREzqKjlN9tcVejC7Ub7Tw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797676033;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VswPUvomCVO6XfDZA/L8zd1bo5tS7koM7bwgBO44o7Q=;
	b=OaxWyzR7SY9Qfxw9F+eXZDbzggq9TK+kLpjd6ocOVxwaFs5x9OymHjB2IYSVcrU4NN3P
	 JGGopK90IFeIALU8aH90ZYpeVflERro6zCUr1pa4CRqMysGWkqq81cSibJCIyjTh3kBKT
	 PbGdKb4TbcLRXOOtmXvVoY4B8o3xkOdNUa5rJ66ALfd0RXQ4bo0Dpeshuoe6on/9nhAvB
	 YjPBJXhXFu30G25W8tp5KOmmfCFwUADRTun5snyS8xCiSSArYj+lCMdOkCUxt/0ZG7+zt
	 tmY9KKT4BcadFabvbIWuMhFQkHT/y9k0O4AK9goxOHAVLKNN9gGTpwxxRUCiFckiubA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C49111F000D9;
	Sat, 19 Dec 2026 10:27:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797676033;
	bh=VswPUvomCVO6XfDZA/L8zd1bo5tS7koM7bwgBO44o7Q=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=c9jr1nqpPSEUrmbjUtLHB3DhRRl6XjAVBCgH3slJ+fs7wL2HRmahJvlWz4KWAfQMD
	 bKwCjIKPx/mMiXHuJUVlh7Cg6B9ESC2rtM82Z5Ie2n9VVRtmDnXJtpS1AO9LbrMjMs
	 xG+rvHYmAt//saAFs+X5/iXNQpaKMsagcQsZGayrr72khDxJ1Xz1ysQfBaDjx9FJDf
	 pHjbJt2Ur1aGHBkcFltmpIXkwLJ8E+Uja9fjB3DPbsBQt9XKCKVRLru8YnWDYZj3EN
	 12wPE8+WgDeGUVeuVh7A5Jq4zG/KofrPw6RCDgSgWrx8nYet3K0GM4PKNx9TrcpWyJ
	 sig3ti4SKMAog==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 22301557B7;
	Sat, 19 Dec 2026 10:27:12 +0000 (UTC)
From: =?utf-8?q?Kutluk_Ka=C4=9Fan_T=C3=BCrkay_via_B4_Relay?= <devnull+qaghan.proton.me@kernel.org>
Date: Sat, 19 Dec 2026 13:26:37 +0300
Subject: [PATCH] HID: ite: Add support for Acer Predator PHN16-73 keyboard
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
Message-Id: <20261219-phn16-73-hid-ite-v1-1-0937b89e834a@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQqFIBBA0V+JWTeQGobvVx4tysacFhZaEUT/n
 tXyLO49IVFkSvArToi0c+I5ZIiyAOu7MBLykA2yklpIYXDxQWhsFHoekFdCR7VWvTWuMQpytkR
 yfLzLf/s5bf1Edn0+cF032XwGZXQAAAA=
X-Change-ID: 20261219-phn16-73-hid-ite-fe463bc9f793
To: Benjamin Tissoires <bentiss@kernel.org>, Jiri Kosina <jikos@kernel.org>
Cc: linux-kernel@vger.kernel.org, Hans de Goede <hansg@kernel.org>, 
 linux-input@vger.kernel.org, 
 =?utf-8?q?Kutluk_Ka=C4=9Fan_T=C3=BCrkay?= <qaghan@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4872; i=qaghan@proton.me;
 h=from:subject:message-id;
 bh=3F5qknLtaBRZwTGw5HluZFNG/jnMZWdbDMFmGc5LhOo=;
 b=owGbwMvMwCWm+1L2RKR8znbG02pJDNlq0f/LJ1r/yHjBmyV5LufAN6foPWV826Q/ThTIunybY
 dbTDWJ3OkpZGMS4GGTFFFmscz6f6kma9a2bZZ8HzBxWJpAhDFycAjCREzqMDL0rcg8XcG1LsC/I
 eBxYe2TqxttRerYbu5i/h9Z3t9s43GBkOL7nwf4Hp3tnhJrcUtd/e3y2ErvOjTWlntrJz25cZIr
 YxA8A
X-Developer-Key: i=qaghan@proton.me; a=openpgp;
 fpr=3B6CF3CA8C629AF68B04BE482DE91DC8591F6CB7
X-Endpoint-Received: by B4 Relay for qaghan@proton.me/default with
 auth_id=1900
X-Original-From: =?utf-8?q?Kutluk_Ka=C4=9Fan_T=C3=BCrkay?= <qaghan@proton.me>
Reply-To: qaghan@proton.me
Content-Transfer-Encoding: 8bit

From: Kutluk Kağan Türkay <qaghan@proton.me>

Add the Acer Predator PHN16-73 I2C-HID keyboard controller (1025:174b)
to hid-ite so its airplane mode key works via the existing rfkill quirk,
and cycle the platform profile when the performance mode button is pressed.

Signed-off-by: Kutluk Kağan Türkay <qaghan@proton.me>
---
 drivers/hid/hid-ids.h |  3 +++
 drivers/hid/hid-ite.c | 63 ++++++++++++++++++++++++++++++++++++++++++++++-----
 2 files changed, 60 insertions(+), 6 deletions(-)

diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 9134e3ef7..cef99eb79 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -39,6 +39,9 @@
 #define USB_DEVICE_ID_ACECAD_FLAIR	0x0004
 #define USB_DEVICE_ID_ACECAD_302	0x0008
 
+#define I2C_VENDOR_ID_ACER		0x1025
+#define I2C_DEVICE_ID_ACER_174B		0x174b
+
 #define USB_VENDOR_ID_ACRUX		0x1a34
 
 #define USB_VENDOR_ID_ACTIONSTAR	0x2101
diff --git a/drivers/hid/hid-ite.c b/drivers/hid/hid-ite.c
index 63908f24b..d76a66369 100644
--- a/drivers/hid/hid-ite.c
+++ b/drivers/hid/hid-ite.c
@@ -8,16 +8,24 @@
 #include <linux/input.h>
 #include <linux/hid.h>
 #include <linux/module.h>
+#include <linux/platform_profile.h>
+#include <linux/workqueue.h>
 
 #include "hid-ids.h"
 
 #define QUIRK_TOUCHPAD_ON_OFF_REPORT		BIT(0)
+#define QUIRK_ACER_PROFILE_CYCLE		BIT(1)
+
+struct ite_drvdata {
+	unsigned long quirks;
+	struct work_struct profile_cycle_work;
+};
 
 static const __u8 *ite_report_fixup(struct hid_device *hdev, __u8 *rdesc, unsigned int *rsize)
 {
 
-	const struct hid_device_id *id = hid_get_drvdata(hdev);
-	unsigned long quirks = id->driver_data;
+	struct ite_drvdata *drvdata = hid_get_drvdata(hdev);
+	unsigned long quirks = drvdata->quirks;
 
 	if (quirks & QUIRK_TOUCHPAD_ON_OFF_REPORT) {
 		/* For Acer Aspire Switch 10 SW5-012 keyboard-dock */
@@ -46,8 +54,8 @@ static int ite_input_mapping(struct hid_device *hdev,
 		int *max)
 {
 
-	const struct hid_device_id *id = hid_get_drvdata(hdev);
-	unsigned long quirks = id->driver_data;
+	struct ite_drvdata *drvdata = hid_get_drvdata(hdev);
+	unsigned long quirks = drvdata->quirks;
 
 	if ((quirks & QUIRK_TOUCHPAD_ON_OFF_REPORT) &&
 	    (usage->hid & HID_USAGE_PAGE) == 0x00880000) {
@@ -67,6 +75,24 @@ static int ite_input_mapping(struct hid_device *hdev,
 	return 0;
 }
 
+static void ite_profile_cycle_work(struct work_struct *work)
+{
+	if (IS_REACHABLE(CONFIG_ACPI_PLATFORM_PROFILE))
+		platform_profile_cycle();
+}
+
+static int ite_raw_event(struct hid_device *hdev, struct hid_report *report,
+			 u8 *data, int size)
+{
+	struct ite_drvdata *drvdata = hid_get_drvdata(hdev);
+
+	if ((drvdata->quirks & QUIRK_ACER_PROFILE_CYCLE) &&
+	    report->id == 0x04 && size >= 2 && data[1] == 0x85)
+		schedule_work(&drvdata->profile_cycle_work);
+
+	return 0;
+}
+
 static int ite_event(struct hid_device *hdev, struct hid_field *field,
 		     struct hid_usage *usage, __s32 value)
 {
@@ -95,15 +121,36 @@ static int ite_event(struct hid_device *hdev, struct hid_field *field,
 
 static int ite_probe(struct hid_device *hdev, const struct hid_device_id *id)
 {
+	struct ite_drvdata *drvdata;
 	int ret;
 
-	hid_set_drvdata(hdev, (void *)id);
+	drvdata = devm_kzalloc_obj(&hdev->dev, *drvdata);
+	if (!drvdata)
+		return -ENOMEM;
+
+	drvdata->quirks = id->driver_data;
+	INIT_WORK(&drvdata->profile_cycle_work, ite_profile_cycle_work);
+	hid_set_drvdata(hdev, drvdata);
 
 	ret = hid_open_report(hdev);
 	if (ret)
 		return ret;
 
-	return hid_hw_start(hdev, HID_CONNECT_DEFAULT);
+	ret = hid_hw_start(hdev, HID_CONNECT_DEFAULT);
+	if (ret) {
+		cancel_work_sync(&drvdata->profile_cycle_work);
+		return ret;
+	}
+
+	return 0;
+}
+
+static void ite_remove(struct hid_device *hdev)
+{
+	struct ite_drvdata *drvdata = hid_get_drvdata(hdev);
+
+	hid_hw_stop(hdev);
+	cancel_work_sync(&drvdata->profile_cycle_work);
 }
 
 static const struct hid_device_id ite_devices[] = {
@@ -129,6 +176,8 @@ static const struct hid_device_id ite_devices[] = {
 		     USB_VENDOR_ID_SYNAPTICS,
 		     USB_DEVICE_ID_SYNAPTICS_ACER_SWITCH5_017),
 	  .driver_data = QUIRK_TOUCHPAD_ON_OFF_REPORT },
+	{ HID_I2C_DEVICE(I2C_VENDOR_ID_ACER, I2C_DEVICE_ID_ACER_174B),
+	  .driver_data = QUIRK_ACER_PROFILE_CYCLE },
 	{ }
 };
 MODULE_DEVICE_TABLE(hid, ite_devices);
@@ -137,8 +186,10 @@ static struct hid_driver ite_driver = {
 	.name = "itetech",
 	.id_table = ite_devices,
 	.probe = ite_probe,
+	.remove = ite_remove,
 	.report_fixup = ite_report_fixup,
 	.input_mapping = ite_input_mapping,
+	.raw_event = ite_raw_event,
 	.event = ite_event,
 };
 module_hid_driver(ite_driver);

---
base-commit: 05d8c8475bbbe25471dce23ae7198321c11dc6fc
change-id: 20261219-phn16-73-hid-ite-fe463bc9f793

Best regards,
--  
Kutluk Kağan Türkay <qaghan@proton.me>


