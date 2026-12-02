Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796236538;
	b=x8kS2+15kV3/MRymnjiOL1rI2eK51Ld3Wu6YpPYmtF6fzvw/N4iQlw3OY/4xg4zdAh/3
	 2LBdcAzZz/lcQmiUsc5xilOs+ek/AI6MeSQxwAFqitaqsA5fko62oAb/0itvthkpJ/CND
	 /a14quOwFL/ulctvCzQ/IOqLdQgsksOAdrhDtAUVEiL/bs/bEAyTgxM2KnpdyVyMaBAyl
	 cpK+s34HepE31m2dJyiYNIeYcjGB7SEWf1Q3glojt3Nr9emctsXYuEMXT5oSDp/q5BGqc
	 pDVxJctK04a/DYM8Nsbzc6bo4nuGqOXHb4i25KaZqvorb2r8OpqVuHOiorZwtIhDxCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236538;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=JUTxjlK7uF3+SVOljN39CpGULuNXkDhMaEVWhErunzQ=;
	b=IpFWCVE33FyXHrXxylMc0Vsx2aI+29dCMmds3JcIRv1TKLByv9cqRl7fU5BoWtJqwHtz
	 TsVHYJ1fPFKU42lzEacyYPQhHYO9ASWL51VlLJ6O/gqRGJ4lX1RILfrOoMKvWBqk47aPX
	 rDVTBZnqG/tsLIYvvbutcqwgjmv525nNXltAs6fs2bs95b1l2PJSQ9hccHV8qkN07N3XW
	 UFd40LKbjivTvaEWJMI8puqICV2DByXnxbtoQ9h+VN5ZpOqzV+jLcp2h12/BOaaFWmYqS
	 c7jaqp7iK9E+GRLgyaTH9mmTCA5jaKNeLd4MPNSxHngLSlbrmztE9SIZpwZm98Dbfvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b="OrjQS6/H";
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
Received: from sender5-pp-f112.zoho.com (sender5-pp-f112.zoho.com [165.173.182.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D672A606A6AE;
	Wed,  2 Dec 2026 18:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D672A606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=OrjQS6/H
ARC-Seal: i=1; a=rsa-sha256; t=1796236437; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=fSkgq1x9JpwZs2fiQV+8dWLYvpMHNnYYPWAH9mIod0IFKlam26pHLgtA9gSiO/iqm1XnwfGmpKmAxXJgb9RIM+nV6cNS27PxBr4PgGZEoQOk4+SDFzwNSkX+0IkWyJbAw1+Kjp4OvcBO+kCgRNO+j+PgbCe32mNjNv9Sd3JdO8g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796236437; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=JUTxjlK7uF3+SVOljN39CpGULuNXkDhMaEVWhErunzQ=; 
	b=WjqxKxRLv2cep1Th1Ou8PsyAToOh4un0+kZS5VYUu0A5MDgCTFnMQBl2lNGX2GKTrM8s2ND/Tz49i9ltH88vcYQW7/iJIJoGADz/8tLrRdHn85aTFex3swQzJ/I7auhlrphn0MCMqr442BsZ6C4kRptxKWCbSxNG6ggZ+rY4Lc0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=OrjQS6/HhCyBilxTUWfLuj11yo7Y3bT91/qoZ0zZ+DpYII4QuzuVSFS06Wj8rVqyQyrzfFPe6ry1jJ0KErDPQo3lENAP1Wlmg6pFN+WQBnt3ypf00FTAZkM5GXOCcwx3j9zDqWoxfxMYC22KOlzWhJfWX/gONlGF0alfpjPV9v0C4zA4gxjq5Z0AiZ6v/1+3vK6oVUSER+P0hGxy1IQdi0C9s641mUdzXKMGkd2lMlbGNAx9qSS/QElePo+j8x4e7DBqMyRrN0oXvbnMrBeqDdVgCUc7oJL48DP1hJNQE2+tMUIkYryqVoJd7lgr0MSRiZTuiSaQ10/vuJ993nE3Xg==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=JUTxjlK7uF3+SVOljN39CpGULuNXkDhMaEVWhErunzQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796236435654145.49952579953413;
	Wed, 2 Dec 2026 10:33:55 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Thu, 03 Dec 2026 02:33:20 +0800
Subject: [PATCH v6 04/13] HID: haptic: Postpone GET_REPORT to init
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
Message-Id: <20261203-hid-haptic-kmod-v6-4-95a1273b9e40@rong.moe>
References: <20261203-hid-haptic-kmod-v6-0-95a1273b9e40@rong.moe>
In-Reply-To: <20261203-hid-haptic-kmod-v6-0-95a1273b9e40@rong.moe>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Angela Czubak <aczubak@google.com>, Henrik Rydberg <rydberg@bitmath.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Aaron Erhardt <aer@tuxedocomputers.com>, linux-input@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Rong Zhang <i@rong.moe>
X-Mailer: b4 0.17-dev-ce4c1
X-ZohoMailClient: External

Currently, the driver calls GET_REPORT within the feature_mapping
callback. This is not optimal, as the driver works only if manual
trigger is also available and the if the device is a touchpad. It makes
no sense to initiate device IO if the device is not supported by the
driver.

Hence, postpone GET_REPORT to hid_haptic_init(), and parse default
trigger in parse_auto_trigger_field() where many fields are already
parsed there.

Signed-off-by: Rong Zhang <i@rong.moe>
---
Changes in v5:
- Factor out a helper function
---
 drivers/hid/hid-haptic.c | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
index c396a817ec6e..43e9aa60fca9 100644
--- a/drivers/hid/hid-haptic.c
+++ b/drivers/hid/hid-haptic.c
@@ -22,13 +22,6 @@ void hid_haptic_feature_mapping(struct hid_device *hdev,
 				"HID_HP_AUTOTRIGGER out of range\n");
 			return;
 		}
-
-		hid_device_io_start(hdev);
-		hid_hw_request(hdev, field->report, HID_REQ_GET_REPORT);
-		hid_hw_wait(hdev);
-		hid_device_io_stop(hdev);
-		haptic->default_auto_trigger =
-			field->value[usage->usage_index];
 		haptic->auto_trigger_report = field->report;
 	} else if ((usage->hid & HID_USAGE_PAGE) == HID_UP_ORDINAL) {
 		usage_hid = usage->hid & HID_USAGE;
@@ -135,6 +128,9 @@ static void parse_auto_trigger_field(struct hid_haptic_device *haptic,
 			break;
 		case HID_UP_HAPTIC:
 			switch (field->usage[n].hid) {
+			case HID_HP_AUTOTRIGGER:
+				haptic->default_auto_trigger = field->value[n];
+				break;
 			case HID_HP_WAVEFORMVENDORID:
 				haptic->vendor_id = field->value[n];
 				break;
@@ -402,6 +398,16 @@ static void hid_haptic_destroy(struct ff_device *ff)
 	haptic->hid_usage_map = NULL;
 }
 
+static void hid_haptic_get_reports(struct hid_device *hdev, struct hid_haptic_device *haptic)
+{
+	hid_device_io_start(hdev);
+
+	hid_hw_request(hdev, haptic->auto_trigger_report, HID_REQ_GET_REPORT);
+
+	hid_hw_wait(hdev);
+	hid_device_io_stop(hdev);
+}
+
 int hid_haptic_init(struct hid_device *hdev,
 		    struct hid_haptic_device *haptic,
 		    struct input_dev *dev)
@@ -438,6 +444,9 @@ int hid_haptic_init(struct hid_device *hdev,
 		HID_HP_WAVEFORMSTOP & HID_USAGE;
 
 	mutex_init(&haptic->auto_trigger_mutex);
+
+	hid_haptic_get_reports(hdev, haptic);
+
 	for (r = 0; r < haptic->auto_trigger_report->maxfield; r++)
 		parse_auto_trigger_field(haptic, haptic->auto_trigger_report->field[r]);
 

-- 
2.55.0

