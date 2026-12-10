Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925983;
	b=5LAwpmoC2WyWtEKrF3FI/eTX3g/UVphDnrKLK2qVRQJQgDGWgLsKYyG0bqeyaD3x7juY
	 ORRyasMG4+PpwD0dqdiL2XGwPxAiCf8AbhTwxAABEIgAjcCONu4AsttbJYfh+Z5q2Vuja
	 OzYh/Rd/JY3uUuD6Xi/Yb2ZhHV1wzu/57Li31O8QxdSFstzXfsjhbZPa6P6y439letN0B
	 VjNn8Sq4/yw+CEQNdGW8xXOmXUCUNInnZ0P2lTinsTBTNEAxD2+/FiDKLpLHbxaJIn8hJ
	 T8+TIPLijQcUWF09gq1aKdE4t2vUEQxEqEX5BB3pUA4Qw0mz0wFqaCZVXMPdLc3lZkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925983;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=9wRaoQ0sWEVl0ss10vjFEQEDwhrlJe9aFUW31L4uB98=;
	b=rBO9wV1vovuGJSaLcb1iH2E99FZJTeHciiJOzXCmA1Wln+NS1qKZzsB+bHj8TLl4mxr8
	 2hbo79NsLqT3vgVJoqDryh3TqX5bwC1U/cVnM3NrXGe/Lq6l8yFljVeN7lTo3hVXfWfNy
	 IiPCS3w6Hg/syGpVslIP/thJZvv6pesqsNUGkF2vqh/2EyK5IsloWuPYQP7/GO07l0eGN
	 9soEbLiutjDGttv4PMgLt6/9Zn0JqEVcWmZTESpX68AbhDXa/DZmSE2/UpBXPW5MkW3yu
	 LFYLczDeIOCtpb8X5JuvM176HIQafCL75jcExK5rY8HE12yFbm7qGEQE/AotvBexmSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=ohoIDaXn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
Received: from sender6-op-o14.zoho.com (sender6-op-o14.zoho.com [165.173.180.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE0B606A31A;
	Thu, 10 Dec 2026 18:06:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBE0B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=ohoIDaXn
ARC-Seal: i=1; a=rsa-sha256; t=1796925873; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=WSnFBZX1yz2VCs4wmRu7fQPTAL7T/oXA4/0YOcQyK1GJzFbYO75c/j3kz8Hx0oeRERF7/nA52hjMg+NbfWl63iaOdPfr5fbcVIjs51Qv+n2O5d73wZpMe+H9moCFFDgLg7TXP2zUOsAkIuCNwL1gaRvkkMSeKKPUib8MAJ7M6gc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796925873; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=9wRaoQ0sWEVl0ss10vjFEQEDwhrlJe9aFUW31L4uB98=; 
	b=BkcrObNLHg0oASUdcPG2W3Mdv632oLyy5AuN/aXr4okFfSKsBlpcndpLS1X/afM/cCePoyVX/V62L5j2Dx1ppegnx0phwhfEhBPsOtFQJ2AyxcTqY6Y6FahpVGwO30zr1dzRijflLSVLAyBMV/ZNHBPbAEgiMaLyEZL5fxQbpuM=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=ohoIDaXnFOpdfW/amP8hKrjK/ABA/jfLXnN3hy3s6n7CN6NeUkkzqS1fSuc8N8f6y4y0dgbrXMK89aThISjGmJw44pKBVPiY3wuxy38/JFiBvY4c4QEFkbI2SVKllJ7htd8xv7nzPkYLGD43zExxz75ioKwFH3So6MpI+sGJUCytsvFfePYkvaD9iWkUkU7d5wMXEnZ5fkcX5F0JalNCYgFLz2DgBbXbDh2BSSXb45J0N3PCur0Kl2v9eZrNykHMJTX5xzFpnrW26ZYqaBapWdZ77D40xRb4CTilmIWCICl4L1MDAgoJzYXvyVgKRNo/QbqsHk0P1cEGM3gzXwk7fQ==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=9wRaoQ0sWEVl0ss10vjFEQEDwhrlJe9aFUW31L4uB98=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796925850639277.2631819733143;
	Thu, 10 Dec 2026 10:04:10 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Fri, 11 Dec 2026 02:01:20 +0800
Subject: [PATCH v8 10/15] HID: haptic: Handle list reports separately and
 make auto trigger optional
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
Message-Id: <20261211-hid-haptic-kmod-v8-10-5cdd4ade6c42@rong.moe>
References: <20261211-hid-haptic-kmod-v8-0-5cdd4ade6c42@rong.moe>
In-Reply-To: <20261211-hid-haptic-kmod-v8-0-5cdd4ade6c42@rong.moe>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Angela Czubak <aczubak@google.com>, Henrik Rydberg <rydberg@bitmath.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Aaron Erhardt <aer@tuxedocomputers.com>, linux-input@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Rong Zhang <i@rong.moe>
X-Mailer: b4 0.17-dev-ce4c1
X-ZohoMailClient: External

The Waveform List and Duration List collections are read-only and
inherently different from the Auto Trigger freture, which is read-write.
The latter may use a dedicated report or even missing on some device due
to the difference.

Handle list reports separately to decouple them from the auto trigger
report, so that the latter becomes optional. Waveform Vendor Page and ID
are now parsed in the feature mapping callback to simplify the code.

Also adopt the newly introduced HID_OD_RANGE macro to get rid of mixed
if-else and switch statements.

Link: https://learn.microsoft.com/en-us/windows-hardware/design/component-guidelines/input-haptics-implementation-guide
Link: https://usb.org/sites/default/files/hutrr63b_-_haptics_page_redline_0.pdf
Signed-off-by: Rong Zhang <i@rong.moe>
---
Changes in v8:
- Fetch each unique report once when it is first collected in the
  feature mapping callback, instead of in hid_haptic_init(). This keeps
  the GET_REPORT where it has always been and avoids the race between
  hid_device_io_start() and a previously registered and opened input
  device (thanks Sashiko)
- Parse Waveform Vendor Page and ID in the feature mapping callback to
  simplify the code
---
 drivers/hid/hid-haptic.c | 127 ++++++++++++++++++++++++++++++-----------------
 drivers/hid/hid-haptic.h |   2 +
 2 files changed, 84 insertions(+), 45 deletions(-)

diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
index 885c4e690baa..45034a38a6c5 100644
--- a/drivers/hid/hid-haptic.c
+++ b/drivers/hid/hid-haptic.c
@@ -15,38 +15,72 @@
 
 #include "hid-haptic.h"
 
+static bool hid_haptic_report_seen(struct hid_haptic_device *haptic, struct hid_report *report)
+{
+	/*
+	 * The collections/usages may share a report, so fetch each unique
+	 * report only once.
+	 */
+	return report == haptic->waveform_list_report ||
+	       report == haptic->duration_list_report ||
+	       report == haptic->auto_trigger_report;
+}
+
+static void hid_haptic_get_report(struct hid_device *hdev, struct hid_haptic_device *haptic,
+				  struct hid_report *report)
+{
+	if (hid_haptic_report_seen(haptic, report))
+		return;
+
+	hid_device_io_start(hdev);
+	hid_hw_request(hdev, report, HID_REQ_GET_REPORT);
+	hid_hw_wait(hdev);
+	hid_device_io_stop(hdev);
+}
+
 static void __hid_haptic_feature_mapping(struct hid_device *hdev, struct hid_haptic_device *haptic,
 					 struct hid_field *field, struct hid_usage *usage)
 {
 	u16 usage_hid;
 
-	if (usage->hid == HID_HP_AUTOTRIGGER) {
+	switch (usage->hid) {
+	case HID_HP_AUTOTRIGGER:
 		if (usage->usage_index >= field->report_count) {
 			hid_err(hdev, "HID_HP_AUTOTRIGGER out of range\n");
 			return;
 		}
 
-		hid_device_io_start(hdev);
-		hid_hw_request(hdev, field->report, HID_REQ_GET_REPORT);
-		hid_hw_wait(hdev);
-		hid_device_io_stop(hdev);
-		haptic->default_auto_trigger =
-			field->value[usage->usage_index];
+		hid_haptic_get_report(hdev, haptic, field->report);
 		haptic->auto_trigger_report = field->report;
-	} else if ((usage->hid & HID_USAGE_PAGE) == HID_UP_ORDINAL) {
+		haptic->default_auto_trigger = field->value[usage->usage_index];
+		break;
+	case HID_HP_WAVEFORMVENDORID:
+		haptic->vendor_id = field->value[usage->usage_index];
+		break;
+	case HID_HP_WAVEFORMVENDORPAGE:
+		haptic->vendor_page = field->value[usage->usage_index];
+		break;
+	case HID_OD_RANGE:
 		usage_hid = usage->hid & HID_USAGE;
 		switch (field->logical) {
 		case HID_HP_WAVEFORMLIST:
+			hid_haptic_get_report(hdev, haptic, field->report);
+			haptic->waveform_list_report = field->report;
 			if (usage_hid > haptic->max_waveform_id)
 				haptic->max_waveform_id = usage_hid;
 			break;
 		case HID_HP_DURATIONLIST:
+			hid_haptic_get_report(hdev, haptic, field->report);
+			haptic->duration_list_report = field->report;
 			if (usage_hid > haptic->max_duration_id)
 				haptic->max_duration_id = usage_hid;
 			break;
 		default:
 			break;
 		}
+		break;
+	default:
+		break;
 	}
 }
 
@@ -88,50 +122,47 @@ static bool __hid_haptic_check_pressure_unit(struct hid_haptic_device *haptic,
 	return false;
 }
 
-static void parse_auto_trigger_field(struct hid_haptic_device *haptic,
-				     struct hid_field *field)
+static void parse_waveform_list(struct hid_haptic_device *haptic, struct hid_field *field)
 {
 	int count = field->report_count;
 	int n;
 	u16 usage_hid;
 
+	if (field->logical != HID_HP_WAVEFORMLIST)
+		return;
+
 	for (n = 0; n < count; n++) {
-		switch (field->usage[n].hid & HID_USAGE_PAGE) {
-		case HID_UP_ORDINAL:
+		switch (field->usage[n].hid) {
+		case HID_OD_RANGE:
 			usage_hid = field->usage[n].hid & HID_USAGE;
-			switch (field->logical) {
-			case HID_HP_WAVEFORMLIST:
-				haptic->hid_usage_map[usage_hid] = field->value[n];
-				if (field->value[n] ==
-				    (HID_HP_WAVEFORMPRESS & HID_USAGE)) {
-					haptic->press_ordinal = usage_hid;
-				} else if (field->value[n] ==
-					   (HID_HP_WAVEFORMRELEASE & HID_USAGE)) {
-					haptic->release_ordinal = usage_hid;
-				}
-				break;
-			case HID_HP_DURATIONLIST:
-				haptic->duration_map[usage_hid] =
-					field->value[n];
-				break;
-			default:
-				break;
-			}
+			haptic->hid_usage_map[usage_hid] = field->value[n];
+			if (field->value[n] == (HID_HP_WAVEFORMPRESS & HID_USAGE))
+				haptic->press_ordinal = usage_hid;
+			else if (field->value[n] == (HID_HP_WAVEFORMRELEASE & HID_USAGE))
+				haptic->release_ordinal = usage_hid;
 			break;
-		case HID_UP_HAPTIC:
-			switch (field->usage[n].hid) {
-			case HID_HP_WAVEFORMVENDORID:
-				haptic->vendor_id = field->value[n];
-				break;
-			case HID_HP_WAVEFORMVENDORPAGE:
-				haptic->vendor_page = field->value[n];
-				break;
-			default:
-				break;
-			}
+		default:
+			break;
+		}
+	}
+}
+
+static void parse_duration_list(struct hid_haptic_device *haptic, struct hid_field *field)
+{
+	int count = field->report_count;
+	int n;
+	u16 usage_hid;
+
+	if (field->logical != HID_HP_DURATIONLIST)
+		return;
+
+	for (n = 0; n < count; n++) {
+		switch (field->usage[n].hid) {
+		case HID_OD_RANGE:
+			usage_hid = field->usage[n].hid & HID_USAGE;
+			haptic->duration_map[usage_hid] = field->value[n];
 			break;
 		default:
-			/* Should not really happen */
 			break;
 		}
 	}
@@ -199,6 +230,9 @@ static void switch_mode(struct hid_device *hdev, struct hid_haptic_device *hapti
 	s32 value;
 	int i, j;
 
+	if (!rep)
+		return;
+
 	if (mode == HID_HAPTIC_MODE_HOST)
 		value = HID_HAPTIC_ORDINAL_WAVEFORMSTOP;
 	else
@@ -425,8 +459,10 @@ static int hid_haptic_init(struct hid_device *hdev, struct hid_haptic_device *ha
 		HID_HP_WAVEFORMSTOP & HID_USAGE;
 
 	mutex_init(&haptic->auto_trigger_mutex);
-	for (r = 0; r < haptic->auto_trigger_report->maxfield; r++)
-		parse_auto_trigger_field(haptic, haptic->auto_trigger_report->field[r]);
+	for (r = 0; r < haptic->waveform_list_report->maxfield; r++)
+		parse_waveform_list(haptic, haptic->waveform_list_report->field[r]);
+	for (r = 0; r < haptic->duration_list_report->maxfield; r++)
+		parse_duration_list(haptic, haptic->duration_list_report->field[r]);
 
 	haptic->input_dev = dev;
 	haptic->manual_trigger_report_len =
@@ -511,7 +547,8 @@ static int hid_haptic_init(struct hid_device *hdev, struct hid_haptic_device *ha
 static int hid_haptic_check_prerequisites(struct hid_device *hdev,
 					  struct hid_haptic_device *haptic, struct hid_input *hi)
 {
-	if (!haptic->auto_trigger_report || !haptic->manual_trigger_report)
+	if (!haptic->waveform_list_report || !haptic->duration_list_report ||
+	    !haptic->manual_trigger_report)
 		return -ENOENT;
 
 	if (IS_ERR_OR_NULL(haptic->input_dev))
diff --git a/drivers/hid/hid-haptic.h b/drivers/hid/hid-haptic.h
index 0bdb2b1ffc81..e6b0b1fbfbf5 100644
--- a/drivers/hid/hid-haptic.h
+++ b/drivers/hid/hid-haptic.h
@@ -34,6 +34,8 @@ struct hid_haptic_effect_node {
 struct hid_haptic_device {
 	struct input_dev *input_dev;
 	struct hid_device *hdev;
+	struct hid_report *waveform_list_report;
+	struct hid_report *duration_list_report;
 	struct hid_report *auto_trigger_report;
 	struct mutex auto_trigger_mutex;
 	struct workqueue_struct *wq;

-- 
2.55.0

