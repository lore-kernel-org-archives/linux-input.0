Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474866;
	b=tboK7eOCmozPPdGk8SgKKCTo10uR+OTweUxwgFK4uw5T2bt1LrEDjW/VMKel/44YArjj
	 EcZ+E87HxkbJevmYD+PU6U91DtGZl03Yp1UyzOdowPJlRb+uPoj2iE4vkSvEl1fdPENUR
	 DCka9jlZMWMtm6qPNT+eL59NOHgWu2F+P/ilhl39A5UtjkqnAINZpDDKUhs0DNTKDTSCd
	 UI+Fo9XJ1A144w4gifO21zKa0QvzEBZ8vwZlh7xjC7wjV/TBUdC/bzEZhloKe1cN2KbBG
	 R2j+N0dkzLpGvkU0pYUwfKoZFyOlqoQdW/IdYX3oLR+63v1LHoLtM3Uwd55RbPteo4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474866;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=VRxazbjUj0DKb2zD6b7ytrCLTQxLBslR1rcQfMwYbvw=;
	b=4sG2O/fYejtZ2VU40UKK0MapA1jrnypbO5cspqDBY6JrO+BRdSbU45t91dMiDeFw7oXm
	 8N37QhgN0kZFX+iDLjUW3l1KoTUf2IVFOfWToZ3DtE6Dj41Ax31hPuejOzDyG98VLIpgT
	 3MkdEPFZhQVCf/fTZ55NHgZ9+ZgRr5VDSw8JAhRrrXY+zG1k+ItJeZ2W0PmLPdXpSVAv7
	 lx9BH+Nnq9Hlq4QHpUw9GVi6TCd4tprZLw54lkheFBX8WL4XHQ+kukA8vbeo2NXyLQX6M
	 LtH+Q4e/mSEYbEA42snNS+qEw0ObKGo3FWaHIxuKd9b69a0zGZYuM7/LYDhltJ/ZPmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=joint-cloud.com;
	spf=none smtp.mailfrom=joint-cloud.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=nLwr2jHL;
	arc=none smtp.remote-ip=162.62.57.64
Received: from out162-62-57-64.mail.qq.com (out162-62-57-64.mail.qq.com [162.62.57.64])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63B9B606A31F
	for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 16:21:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63B9B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=joint-cloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=joint-cloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=nLwr2jHL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798474859; bh=VRxazbjUj0DKb2zD6b7ytrCLTQxLBslR1rcQfMwYbvw=;
	h=From:To:Cc:Subject:Date;
	b=nLwr2jHLR2buGm82H351LiJuvZsSf0ga46pdGG9utnY4Gx/cDIvLixvXoYl4KWnq7
	 Kt8YxzHbXihm4uQJgZVhjZ4wWc9WpymKvwRjJdo+gbzhUkXcVR4ReVUf4dI3Cyl4O8
	 1Vno8H2w7t/EiLOww4qE1QiIkSgZd4TzNhlc59sU=
Received: from asus-fa608fm.lan ([113.74.250.179])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id 52538EC9; Tue, 29 Dec 2026 00:20:37 +0800
X-QQ-mid: xmsmtpt1798474837tsurmyn1i
Message-ID: <tencent_73FF05681E205E4E2A79CB3AEDA3F0E71309@qq.com>
X-QQ-XMAILINFO: M2SvzgchpLqfNb6zhD6Tecvk4rmQnR2ISHLy0JAxSaR8mDR/HDJf4Fq5GhSLBZ
	 pKiMtNMAlqb3Nyrm6PzZLZIjuGhLNlkn7NYoK8pkDiNmMdIJWV0Ftc+9rdufGHSPR40cUjVQKeps
	 bZh7gYm03Vh3lCKDYVUxsDcnXx+yBZ3dtoWTL0PwmPpx/ykY0QMMhIuBvz5GQ7J+KNSuVF+fL7N7
	 riCeLQCg7EU+Svmo0XcYMMvI248XW9N+7HWFwH7MoNobiKfd9dRSVS2BHcmIz48K+lduqYODU3+E
	 91v15knWP6UBe5NsEatuX1X+P0wMERXpZS1JvHeTVJj7c4kmtmsBAu+U1LJhm/ShE7Ky3Sd58vey
	 Js+gg7sjQ7mvwNjpbWfFYRBvZsL8ciIVraV3HD4rZasHpfO1SNEpCu/qnNPDjBN4MqJ3/KuTxkeF
	 iDLLf9RMcGNnf4qbPZNlxBk1Dx6HBW9uEkPpDFQU75WCv1tn5MLiK2Q00lKVjRkpaeMuVcMvNoZs
	 vCqUIJEl4h8ssYO/3FHKfL6j1o2NoQgvqKwDJnOiVzh1v8qCGrTN0h/Vz6tRr/KyP2O0dPF72rNp
	 CyXnmRsjayFcG5XK922l1V94IgLhZAdZwbW7/P2XqohjR5S66JUnFxCx/cCRZd0hoTLDOzFSYwEe
	 9Nr8Em0dlY1iyFAYnCxqEDL7jBTwDtzM2XEJkHOAxUXoiE+QShP+DMwdkzpibDfeqsvhlgJFDIiQ
	 1t5yIMih7dgJzFcn/PS80RLTYQlJGgRklW+wRm7hvr9ivw3ykPhtuKkPcA30fJrmsbxfdS3ntMzq
	 7X4GHfx2pWrPlImM2bg2woCs478fmoSOwGa12YgGac/wCkPTIosQIfWP+YrHxLFvj1S+0Ndml011
	 6y6xzgnYhymfbJxndsEq6rnTOZSW7O1qSu+5T14XJspwq/zOy6Hqs+ltnFHlEoB5RWbYWW2MkCC6
	 IOWaRE7Kt+KxJG9wd+7nrWgFDkoOj/MJmQ+LgiERvj4l3pM/wdbjRngtfCXiSUntCOxhW9QEm04E
	 S8qAxezQcDIGIFbcctHu15J9ZDsvkvEZLoa1JyoqLlx8rWd5L66kTQo/43WJBbTOfPXml3Uw==
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Steven Feng <steven@joint-cloud.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	denis.benato@linux.dev
Subject: [RFC PATCH v2] HID: asus: Skip conflicting vendor reports on I2C LampArray keyboards
Date: Tue, 29 Dec 2026 00:20:27 +0800
X-OQ-MSGID: <20261228162027.16210-1-steven@joint-cloud.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The I2C 0b05:19b6 entry enables Fn lock on the ASUS FA608FM, but
its ITE51368 descriptor has no report 0x5a. The input_configured
callback can therefore queue a SET_REPORT for an absent feature
during probe. Checking the report number alone would still accept
a matching input, output or LampArray feature report.

On I2C N-Key keyboards with a LampArray, check the feature report
table for vendor requests and exclude the LampArray application.
Disable Fn lock before hid_hw_start() if its feature is unavailable.
Keep the existing lookup on other devices.

Leave lighting ownership with firmware or userspace. On the FA608FM
the same WMI request for red left the lamp blue under host control
and turned it red after autonomous mode was restored.

Fixes: 9dc6fdaaa730 ("HID: asus: add i2c entry for FA808UM and other TUFs")
---
Changes in v2:
- Drop the LampArray brightness listener and all LampArray transfers.
  Taking over on probe or resume can override existing WMI colors.
- Limit the change to guarding vendor feature requests, including
  the initial Fn lock action. Keep legacy and USB behavior intact.
- This replaces v1 and no longer claims to fix the initial dark
  backlight. The cause of that symptom is still under investigation.

On the FA608FM, a userspace tool switched LampArray control for the
blue/red comparison on Fedora 7.3.11. I also compared v1 and v2 by
reloading hid-asus on a locally built Linux 7.4.0 kernel. After
restoring autonomous mode and setting red via WMI, I lowered the
brightness from level 3 to 2. With v1 the backlight turned white.
With v2 it visibly dimmed and stayed red.

On the same machine, the i2c_write tracepoint showed one Fn lock
SET_REPORT (0x5a, 0xd0, 0x4e) when reloading v1 and none when
loading v2. The trace showed no such writes during the hotkey
test with either version.

Report selection was tested with mock reports based on the device
descriptor. Cold boot and suspend/resume with v2 remain untested.

Sashiko flagged the control conflict and the Fn lock path in v1.

v1: https://lore.kernel.org/r/tencent_1C65EFF654F87089E102620F0A2F15952C08@qq.com

 drivers/hid/hid-asus.c | 36 +++++++++++++++++++++++++++++++++++-
 1 file changed, 35 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
index e41874df540038b3c3daed04c9c605c1be9dc74e..b0e288148ef234b11aa1d3a2d583a39887d0afa3 100644
--- a/drivers/hid/hid-asus.c
+++ b/drivers/hid/hid-asus.c
@@ -51,6 +51,7 @@ MODULE_DESCRIPTION("Asus HID Keyboard and TouchPad");
 #define FEATURE_KBD_REPORT_SIZE 64
 #define FEATURE_KBD_LED_REPORT_ID1 0x5d
 #define FEATURE_KBD_LED_REPORT_ID2 0x5e
+#define ASUS_LAMP_ARRAY_USAGE 0x00590001
 
 #define ROG_XGM_REPORT_SIZE 300
 
@@ -180,6 +181,7 @@ struct asus_drvdata {
 	unsigned long battery_next_query;
 	struct asus_hid_listener listener;
 	bool fn_lock;
+	bool has_lamp_array;
 	struct asus_xgm_led *xgm_led;
 };
 
@@ -1032,11 +1034,35 @@ static void validate_mcu_fw_version(struct hid_device *hdev, int idProduct)
 	}
 }
 
-static bool asus_has_report_id(struct hid_device *hdev, u16 report_id)
+static bool asus_has_lamp_array(struct hid_device *hdev)
 {
+	struct hid_report_enum *features = &hdev->report_enum[HID_FEATURE_REPORT];
+	struct hid_report *report;
+
+	list_for_each_entry(report, &features->report_list, list) {
+		if (report->application == ASUS_LAMP_ARRAY_USAGE)
+			return true;
+	}
+
+	return false;
+}
+
+static bool asus_has_report_id(struct hid_device *hdev, u8 report_id)
+{
+	struct asus_drvdata *drvdata = hid_get_drvdata(hdev);
 	struct hid_report *report;
 	int t;
 
+	/*
+	 * I2C N-Key keyboards may expose a LampArray instead of the ASUS
+	 * keyboard protocol. An input or output ID alone is not enough
+	 * to send a vendor SET_REPORT, nor is a LampArray feature.
+	 */
+	if (drvdata->has_lamp_array) {
+		report = hdev->report_enum[HID_FEATURE_REPORT].report_id_hash[report_id];
+		return report && report->application != ASUS_LAMP_ARRAY_USAGE;
+	}
+
 	for (t = HID_INPUT_REPORT; t <= HID_FEATURE_REPORT; t++) {
 		list_for_each_entry(report, &hdev->report_enum[t].report_list, list) {
 			if (report->id == report_id)
@@ -1674,6 +1700,14 @@ static int asus_probe(struct hid_device *hdev, const struct hid_device_id *id)
 		return ret;
 	}
 
+	if (hdev->bus == BUS_I2C && (drvdata->quirks & QUIRK_ROG_NKEY_KEYBOARD)) {
+		drvdata->has_lamp_array = asus_has_lamp_array(hdev);
+
+		/* input_configured() may queue Fn lock during hid_hw_start(). */
+		if (drvdata->has_lamp_array && !asus_has_report_id(hdev, FEATURE_KBD_REPORT_ID))
+			drvdata->quirks &= ~QUIRK_HID_FN_LOCK;
+	}
+
 	/* Check for vendor for RGB init and handle generic devices properly. */
 	rep_enum = &hdev->report_enum[HID_INPUT_REPORT];
 	list_for_each_entry(rep, &rep_enum->report_list, list) {

base-commit: 2bab49aaaa1c97aa7bb5a8ba8cbf80d2019981f1

