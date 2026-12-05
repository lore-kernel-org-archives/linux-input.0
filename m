Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796496186;
	b=2aK8ZV46W+J2TnbBD+LVW9RV3kzQl3ogAGxcnIUX4KxYD+ut+VVw/OavNCvx5jj7ZQl8
	 SFJ3n3sZC8lyduXqPWjNLe+aapK7CU0eY76+iZ5LZ/8ePpAFCScrggp3mKxBZJU6eq2mk
	 2bgar3GDByOXDhFLoGK8EvRqMyXCUb2k6ngsFutGf4GIC7liztlbxIK5+aBWTaK+wu4iW
	 Tt+9Dv7w7eNdWIgUo4XXalryLc4nyJJOFgHrf/z+zCLfk2Ik00RGNKsgm9tgDON8fEUu7
	 W0xAUFXfaFv4ogEzHsPWhObdROn1HKJcA+24gPLIdU/lgJR4Y+s4bMCwG9quLk5RhGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796496186;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=JUTxjlK7uF3+SVOljN39CpGULuNXkDhMaEVWhErunzQ=;
	b=GHM82P/t1IUB5rTYnVz3mUQ+GmtKMyQskBm+AT6F0zoZnFxDExk65YqBaScLqKBzENjK
	 3uyihDcwxF1LEHLmLjA0JFW0TQZvkamP3eC5nasvfy9ovh4LVTr5/T7/UTzQkH5nRf1Tq
	 Ngf2TrvjAsVRwKgSl6mIkRZvHlcV4JkX7SZ1wI8/rNbmeAEDJAmI6LbdJhDd0KkX+8npm
	 sbq37cdKAKqJosJVA6fHGIZoQKFuEK9hWOqVfRdtrvpyV1dP0B/UAn7uk8rrRkqbGZBfY
	 BsupEL4/47QuCiLKhTnUREpIEXg5NKHSWdjbWv+eHEXMzVSr0oJzHSSHKOpDQZKeNmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=mlBJjb0W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
Received: from sender5-pp-f112.zoho.com (sender5-pp-f112.zoho.com [165.173.182.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 658C0606A683;
	Sat,  5 Dec 2026 18:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 658C0606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=mlBJjb0W
ARC-Seal: i=1; a=rsa-sha256; t=1796496132; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=cUho6JWtHeSBCXIog+KtWP/vjixJaeDm1POCK93Z0AP1joiDcV+yMy8T7L+jATNoWgYJYWT/wYezkDKcbglbKvvWtTRqDX6dM7/CHZ+rgpumXO5exTKYaGN/WCYSttNaFsF+ZCEQI0peQVuedEr3nZbiBCsJV9hhRc6+HPL52v0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796496132; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=JUTxjlK7uF3+SVOljN39CpGULuNXkDhMaEVWhErunzQ=; 
	b=eN41XqqJP+mvpTwErcY0U0Ln0HoTciEwBvqR3xREbLwJzJ0rvqV7yqnUeSBMreCgVnFhzo5ROOeUjvfE4LFr8ZX/BLgRNS2u0O5zpNuFKB/tFH066PsFcYxnyL89lu8iBx8/E05jS1PHgBHPQut+dgS/E5UCgTyuQAwDs10uBkU=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=mlBJjb0WMw7Um93X2KdOaWCG+WbJUeY8PL24WmmY9vtSo2YgDUOlm8gSwiHyIoocDCzD5AYSk7mNTyvIjZJtOBllRGSwprCoTFSkv6P/4t1LY2CX4fXGYoChQKQrfSFFT+Jq0BTvCg6l5aiia4S1Q4buoTfEGVJBzmO+0DN7gWqoMimCwtjckWmwZT3713i1jL5k7n5vb+RW7rN03b8TiwUTYtTjartfCTWLgTZSCdz63oaqDzXTYMWvwwWpelCk5Fq7RyzJRQUh538OHXSPbmB44G8pSvG2TQ7r/LD2H1F1wAbN1o94slmdn7fz+sGzyr5PjKQ5JraFjOwBXmOf6g==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=JUTxjlK7uF3+SVOljN39CpGULuNXkDhMaEVWhErunzQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796496130851226.42426078401445;
	Sat, 5 Dec 2026 10:42:10 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Sun, 06 Dec 2026 02:41:53 +0800
Subject: [PATCH v7 04/13] HID: haptic: Postpone GET_REPORT to init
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
Message-Id: <20261206-hid-haptic-kmod-v7-4-3eea47035836@rong.moe>
References: <20261206-hid-haptic-kmod-v7-0-3eea47035836@rong.moe>
In-Reply-To: <20261206-hid-haptic-kmod-v7-0-3eea47035836@rong.moe>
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

