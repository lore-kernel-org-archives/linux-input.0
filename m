Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332754;
	b=dPOGz2AP2l0y//zrnqWiRgVWCFMud3biaTnEZ93SGt3mc44HKSE3jpHi5E7J9ihzlU/1
	 HPCDSmFjaKrQmi4A85rBoGoz/sDPbLrOpyb3TH+0feoT9HwSwkakAhLA+W4sw5WLPK8+f
	 62dYialKLeXtIj/iD7HdMwl/TwekNLSFBd5nF+2YkQR+Iv23Azj2Pz+tXl+hU2Ui4blzc
	 YXNkjQtmTfIMer2CxJLsI8SqPxxkm9/qYw57uOudB8aWfum5OvbuqcbC9KF2tHiAwCpm0
	 f/RrFC/NwJ2q4YDU1RLgNol6Z7CubhBDRS2yzhbdD7CW2YH3OGBx5agyioFvwmAeO0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=jHpjRIM075B31ce49//uFgeu0EIfqQUau6HzR/X3V88=;
	b=wZG5BTBnRyD6+W0NiYM5tjfNHJ9DVUb2yeLaPCpq+JvfMRKAUN9tL7uJTWTHat91q84O
	 MVNqAogI50mv3iujM3SRMbF9qaf2YsXWVOHjskdI4WNU3fOo/Dzum7TYwnODvy+Saarem
	 FjWOjViBQCrs1AAf5Ig95X+pp4i1DWc+ojvK7UAZbASawOLAUyLnBwpaDQ59id6DOSRlq
	 lGkhKfIcUI47D1B29RoDPPdq1SQrhyxqilKM8FMB5PcYh7POkUC+iGpxr52w41jXy1VZL
	 N54uzNW3tKhJAnU9k+GrdYMHZWNfVuzafL05C9oxxREv9DsG7BgoAuk81kHrSy0/ivQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ooFKduTB;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39555606A32C
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 11:05:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39555606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ooFKduTB
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so3068275e9.1
        for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 03:05:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797332751; x=1797937551; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jHpjRIM075B31ce49//uFgeu0EIfqQUau6HzR/X3V88=;
        b=ooFKduTBnc78FnbcnkPjTiLCPMwKaJ9SXCImPhb+5/Q0tUIAMGSvBUHG1VoXgvx21z
         HM8sfjcqwH3uQJoOErN7wmqDD1jieCMi0VN3E+HtI5f3RcPoBH3J/YmRNweTD6bG0H32
         L4ExgToRzmePy29mMMOitD8SFV1+bBoPctEdm/a3yUKdY64RgHXL3A67LE9JC6vSNnjZ
         zjQdLybc5ha9f/r9Csrk/l3U8Hw+oF6R+nPZUul8TZ8ymX+iIdjJCYcOJ9MRUVQcn2qr
         nGGcjlz6Crduw57Thi2R+x/j913cD1aaITPQALHZ1KhlIB+vrTT3bNrf1HsLfpafvDFZ
         kDiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332751; x=1797937551;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jHpjRIM075B31ce49//uFgeu0EIfqQUau6HzR/X3V88=;
        b=jduCBbr01pwm/z3TWj0YUqoY47WVlC39VBRwpjzU5QJpR+yGV/OKQuO17OX/Ft81QI
         hycT/x36EU1yNrk1sRJjUEz3BXTjq+jOQfbdBIu99iF+ZBTNCFAJUzV+qBPMIgXG22/m
         m2h1nEBC9b7MqybwnhL4p1vCYcn50s8BeqZnujU+Q/aBZ7Jdfm+joeNuVKss/rzvjK8R
         m1j5B2wvdZ+vr6McQWSL/+FX+W5Ir+sWl/c6kiXsyQg6ffUrqjrXrrSBA3OSnyHojBL+
         Eej0f6g9k0E6g/BOntKgHLMBPbNwNdpoFQn4MI1Ra3CVgfTqQNjoglrQf0Z68JE12+gx
         VjrQ==
X-Gm-Message-State: AB4q+uEsb7gYXg5cSpIOoYoHRAdZgfVZK4RXS5Smx20YhzrTrXRzZwa/
	cirsveVJ1mH6jGVRE/fNu1pQB5SiX0yo6ioX6XA47xFjvGtGwKG36C3dkq7n8Sal5CA=
X-Gm-Gg: AZFdTZdw3bPjVHJoZzJwX6WJxRM8+dUTho7yllBzzmaR6qgvHKYkWuESKmLoFm/1OhY
	CEfk4MLw9S3cl1wso52cnjhpZOHpIGLzK1GscfH/pfxzoNdsFijDpIldbfU0XAeeQYbav9++a+E
	KlwbszGrw4HLtx4vtDvX+UgA3XaaCGvXvPixijPZ87ZdaUXfKxMxW2DagSElen1e8a5akgQSkU2
	NsTd57YiO7EsbDew7+jOI+j9kEJfNbRwhTCIOCT6QJoHLbLQP9KwMirZ/tkJiddtUgtbfOOx7pH
	k6FNUCn6rE42Xm56f8Q36wtYA/HowQlPo8MfC+NFyXV2/Jn4X0l/f2/7nSmqaNNskSBHpPobt61
	3AO97/VdQ5GfvQrg3z5gMbLQ35IfK6Twi0JRxG8K3sR8dZ2/nJJwdh3V3ZoZZtXF4nbeVtLVViq
	lS3bkJpFL7x4wsjABTjEyDNKO4WCNkqy5kCQoQ3UFbaUdbWm2QVCnOH/JU24Fd/ojtfYYcwnra7
	VVGkpN2kXoBfB67Q/zc8BzMvwYCI8w1+k9rsqEEpaiGNKCYRmDYgyv5zifQjuI3Hsqu/GX4psEA
	sd7pqCTPWtwOeOfpXPDw6uh7oMGnle4G0rPLBH9cR2UoXvnJFTivMUIMfR6PX+mbDlsI0a/SP7I
	NZj/afddxeKpQC7goJynvHsHAmjtPfsen3zRrcEZnOhtqIS96zJ9A69DA71s=
X-Received: by 2002:a05:600c:e557:10b0:4bb:e7e2:ad1b with SMTP id 5b1f17b1804b1-4bd8c1d5b88mr22574295e9.6.1797332751580;
        Tue, 15 Dec 2026 03:05:51 -0800 (PST)
Received: from localhost (p200300f65f125a087f80a665a2553fee.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:7f80:a665:a255:3fee])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27beed39sm385405375e9.1.2026.12.15.03.05.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:05:51 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>,
	"Christian A. Ehrhardt" <lk@c--e.de>
Subject: [PATCH v2 3/9] HID: input: Use designated initializer for hid_device_id
Date: Tue, 15 Dec 2026 12:05:04 +0100
Message-ID:  <31b5e357153be2491f54dc808db9b5b216efdc1b.1797330265.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797330265.git.u.kleine-koenig@baylibre.com>
References: <cover.1797330265.git.u.kleine-koenig@baylibre.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=6101; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=S8kQUSl2IvSBR2TDke7VGPoWFVmq+LdgmwIkZQ7K4qw=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrIR7n16CQA4hfw3Ds1JQrfxf6MfTMAPjMXyq+H 85zJ7zK9JmJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCayEe5wAKCRCPgPtYfRL+ TjINB/9Bq8O/emrLuBQhRRxRcK3B3mmxb8bA4q6znIijeOZ/lWDkuw1ACgZldA4t1Qtvmp12XW3 MAVToQ2DdeH5SlyklsENOOdRrnnLk4QxJ2q+JLKnoQAgp0HS+18lsub0KdCWpNeWuYzjiARTbsw QyIAwuZPeawXBsSgHzL4CQLUSH8ejMCt3VG0RTjQUN4Mt0B9ovKoUvMwy5h4QIFSCz41leQBQeN k/0CGX0W2zZvbZ6ncahsMfnGtV5ZTeceg9cMYdMduJso160LJJ4S8hHw8rc21W8FiHqbtd81lSj MAE5E+o8MwFKjviVOuCcO6qzmfBpsd3o4IMIvqwDLU81X3qx
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

Named initializers are better readable and more robust to changes of the
struct definition. This robustness is relevant for a planned change to
struct hid_device_id replacing .driver_data by an anonymous union.

Reviewed-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/hid/hid-input.c | 114 ++++++++++++++++++++++++----------------
 1 file changed, 68 insertions(+), 46 deletions(-)

diff --git a/drivers/hid/hid-input.c b/drivers/hid/hid-input.c
index 80cdd2f2beff..f588195ae39b 100644
--- a/drivers/hid/hid-input.c
+++ b/drivers/hid/hid-input.c
@@ -358,56 +358,78 @@ static enum power_supply_property hidinput_battery_props[] = {
 #define HID_BATTERY_QUIRK_DYNAMIC	(1 << 4) /* report present only after life signs */
 
 static const struct hid_device_id hid_battery_quirks[] = {
-	{ HID_BLUETOOTH_DEVICE(USB_VENDOR_ID_APPLE,
-		USB_DEVICE_ID_APPLE_ALU_WIRELESS_2009_ISO),
-	  HID_BATTERY_QUIRK_PERCENT | HID_BATTERY_QUIRK_FEATURE },
-	{ HID_BLUETOOTH_DEVICE(USB_VENDOR_ID_APPLE,
-		USB_DEVICE_ID_APPLE_ALU_WIRELESS_2009_ANSI),
-	  HID_BATTERY_QUIRK_PERCENT | HID_BATTERY_QUIRK_FEATURE },
-	{ HID_BLUETOOTH_DEVICE(USB_VENDOR_ID_APPLE,
-		USB_DEVICE_ID_APPLE_ALU_WIRELESS_2011_ANSI),
-	  HID_BATTERY_QUIRK_PERCENT | HID_BATTERY_QUIRK_FEATURE },
-	{ HID_BLUETOOTH_DEVICE(USB_VENDOR_ID_APPLE,
-			       USB_DEVICE_ID_APPLE_ALU_WIRELESS_2011_ISO),
-	  HID_BATTERY_QUIRK_PERCENT | HID_BATTERY_QUIRK_FEATURE },
-	{ HID_BLUETOOTH_DEVICE(USB_VENDOR_ID_APPLE,
-		USB_DEVICE_ID_APPLE_ALU_WIRELESS_ANSI),
-	  HID_BATTERY_QUIRK_PERCENT | HID_BATTERY_QUIRK_FEATURE },
-	{ HID_BLUETOOTH_DEVICE(USB_VENDOR_ID_APPLE,
-		USB_DEVICE_ID_APPLE_MAGICTRACKPAD),
-	  HID_BATTERY_QUIRK_IGNORE },
-	{ HID_BLUETOOTH_DEVICE(BT_VENDOR_ID_APPLE,
-		USB_DEVICE_ID_APPLE_MAGICTRACKPAD2_USBC),
-	  HID_BATTERY_QUIRK_AVOID_QUERY },
-	{ HID_BLUETOOTH_DEVICE(USB_VENDOR_ID_ELECOM,
-		USB_DEVICE_ID_ELECOM_BM084),
-	  HID_BATTERY_QUIRK_IGNORE },
-	{ HID_USB_DEVICE(USB_VENDOR_ID_SYMBOL,
-		USB_DEVICE_ID_SYMBOL_SCANNER_3),
-	  HID_BATTERY_QUIRK_IGNORE },
-	{ HID_BLUETOOTH_DEVICE(USB_VENDOR_ID_ASUSTEK,
-		USB_DEVICE_ID_ASUSTEK_T100CHI_KEYBOARD),
-	  HID_BATTERY_QUIRK_IGNORE },
-	{ HID_BLUETOOTH_DEVICE(USB_VENDOR_ID_LOGITECH,
-		USB_DEVICE_ID_LOGITECH_DINOVO_EDGE_KBD),
-	  HID_BATTERY_QUIRK_IGNORE },
-	{ HID_USB_DEVICE(USB_VENDOR_ID_UGEE, USB_DEVICE_ID_UGEE_XPPEN_TABLET_DECO_L),
-	  HID_BATTERY_QUIRK_AVOID_QUERY },
-	{ HID_USB_DEVICE(USB_VENDOR_ID_UGEE, USB_DEVICE_ID_UGEE_XPPEN_TABLET_DECO_PRO_MW),
-	  HID_BATTERY_QUIRK_AVOID_QUERY },
-	{ HID_USB_DEVICE(USB_VENDOR_ID_UGEE, USB_DEVICE_ID_UGEE_XPPEN_TABLET_DECO_PRO_SW),
-	  HID_BATTERY_QUIRK_AVOID_QUERY },
-	{ HID_I2C_DEVICE(USB_VENDOR_ID_ELAN, I2C_DEVICE_ID_CHROMEBOOK_TROGDOR_POMPOM),
-	  HID_BATTERY_QUIRK_AVOID_QUERY },
-	{ HID_I2C_DEVICE(USB_VENDOR_ID_ELAN, I2C_DEVICE_ID_SURFACE_PRO_12IN),
-	  HID_BATTERY_QUIRK_IGNORE },
+	{
+		HID_BLUETOOTH_DEVICE(USB_VENDOR_ID_APPLE,
+				     USB_DEVICE_ID_APPLE_ALU_WIRELESS_2009_ISO),
+		.driver_data = HID_BATTERY_QUIRK_PERCENT | HID_BATTERY_QUIRK_FEATURE,
+	}, {
+		HID_BLUETOOTH_DEVICE(USB_VENDOR_ID_APPLE,
+				     USB_DEVICE_ID_APPLE_ALU_WIRELESS_2009_ANSI),
+		.driver_data = HID_BATTERY_QUIRK_PERCENT | HID_BATTERY_QUIRK_FEATURE
+	}, {
+		HID_BLUETOOTH_DEVICE(USB_VENDOR_ID_APPLE,
+				     USB_DEVICE_ID_APPLE_ALU_WIRELESS_2011_ANSI),
+		.driver_data = HID_BATTERY_QUIRK_PERCENT | HID_BATTERY_QUIRK_FEATURE
+	}, {
+		HID_BLUETOOTH_DEVICE(USB_VENDOR_ID_APPLE,
+				     USB_DEVICE_ID_APPLE_ALU_WIRELESS_2011_ISO),
+		.driver_data = HID_BATTERY_QUIRK_PERCENT | HID_BATTERY_QUIRK_FEATURE
+	}, {
+		HID_BLUETOOTH_DEVICE(USB_VENDOR_ID_APPLE,
+				     USB_DEVICE_ID_APPLE_ALU_WIRELESS_ANSI),
+		.driver_data = HID_BATTERY_QUIRK_PERCENT | HID_BATTERY_QUIRK_FEATURE
+	}, {
+		HID_BLUETOOTH_DEVICE(USB_VENDOR_ID_APPLE,
+				     USB_DEVICE_ID_APPLE_MAGICTRACKPAD),
+		.driver_data = HID_BATTERY_QUIRK_IGNORE
+	}, {
+		HID_BLUETOOTH_DEVICE(BT_VENDOR_ID_APPLE,
+				     USB_DEVICE_ID_APPLE_MAGICTRACKPAD2_USBC),
+		.driver_data = HID_BATTERY_QUIRK_AVOID_QUERY
+	}, {
+		HID_BLUETOOTH_DEVICE(USB_VENDOR_ID_ELECOM,
+				     USB_DEVICE_ID_ELECOM_BM084),
+		.driver_data = HID_BATTERY_QUIRK_IGNORE
+	}, {
+		HID_USB_DEVICE(USB_VENDOR_ID_SYMBOL,
+			       USB_DEVICE_ID_SYMBOL_SCANNER_3),
+		.driver_data = HID_BATTERY_QUIRK_IGNORE
+	}, {
+		HID_BLUETOOTH_DEVICE(USB_VENDOR_ID_ASUSTEK,
+				     USB_DEVICE_ID_ASUSTEK_T100CHI_KEYBOARD),
+		.driver_data = HID_BATTERY_QUIRK_IGNORE
+	}, {
+		HID_BLUETOOTH_DEVICE(USB_VENDOR_ID_LOGITECH,
+				     USB_DEVICE_ID_LOGITECH_DINOVO_EDGE_KBD),
+		.driver_data = HID_BATTERY_QUIRK_IGNORE
+	}, {
+		HID_USB_DEVICE(USB_VENDOR_ID_UGEE, USB_DEVICE_ID_UGEE_XPPEN_TABLET_DECO_L),
+		.driver_data = HID_BATTERY_QUIRK_AVOID_QUERY
+	}, {
+		HID_USB_DEVICE(USB_VENDOR_ID_UGEE, USB_DEVICE_ID_UGEE_XPPEN_TABLET_DECO_PRO_MW),
+		.driver_data = HID_BATTERY_QUIRK_AVOID_QUERY
+	}, {
+		HID_USB_DEVICE(USB_VENDOR_ID_UGEE, USB_DEVICE_ID_UGEE_XPPEN_TABLET_DECO_PRO_SW),
+		.driver_data = HID_BATTERY_QUIRK_AVOID_QUERY
+	}, {
+		HID_I2C_DEVICE(USB_VENDOR_ID_ELAN, I2C_DEVICE_ID_CHROMEBOOK_TROGDOR_POMPOM),
+		.driver_data = HID_BATTERY_QUIRK_AVOID_QUERY
+	}, {
+		HID_I2C_DEVICE(USB_VENDOR_ID_ELAN, I2C_DEVICE_ID_SURFACE_PRO_12IN),
+		.driver_data = HID_BATTERY_QUIRK_IGNORE
+	},
 	/*
 	 * Elan HID touchscreens seem to all report a non present battery,
 	 * set HID_BATTERY_QUIRK_IGNORE for all Elan I2C and USB HID devices.
 	 */
-	{ HID_I2C_DEVICE(USB_VENDOR_ID_ELAN, HID_ANY_ID), HID_BATTERY_QUIRK_DYNAMIC },
-	{ HID_USB_DEVICE(USB_VENDOR_ID_ELAN, HID_ANY_ID), HID_BATTERY_QUIRK_DYNAMIC },
-	{}
+	{
+		HID_I2C_DEVICE(USB_VENDOR_ID_ELAN, HID_ANY_ID),
+		.driver_data = HID_BATTERY_QUIRK_DYNAMIC
+	}, {
+		HID_USB_DEVICE(USB_VENDOR_ID_ELAN, HID_ANY_ID),
+		.driver_data = HID_BATTERY_QUIRK_DYNAMIC
+	},
+	{ }
 };
 
 static unsigned find_battery_quirk(struct hid_device *hdev)
-- 
2.53.0

