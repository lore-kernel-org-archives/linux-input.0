Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796496267;
	b=LUXKhGFzjpTccLzHvGeKgRs03Bn5FP8pZw6EVal/UE291XPTeXlZ366pQcyFJAS3EX+H
	 wD8sPYs4Wcu0ffNuI4LPi97IXf3YplaxkX+V0kmWdZnB/ej+nNN5afgSrJJxekZCVP001
	 UDKJcIM54cfra0mMw4pLxLCB4YdVcbzLdqXS+m2MOeDZ7+727EzuEamUVJxfqmgXul1SZ
	 asi8q2U7skELLo/W1TmhciHiAgiFaIQTnqRnzBdXMzMgbsGXCwCh5ttU8CXKoV8iGchEo
	 10VmI+dREhz7FyUEOQ1q1xFF3NSfKqc/PJA6w19EH0v7EyNreN2nyLnNjtHyG9YaStA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796496267;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=ME9yApvLlgGUnnfN9CZbj91nI9m36Y/1KrVgj1n/TrQ=;
	b=GIvLeWkDKuUiRDzHN3Q1UROyiafC5W36+6liS6XAAGJHup2RClMh1Pi3rFZ3evINk6BR
	 UCA2Zna3yqGSUW1qfhf1TzYcCcYLeYQ+Yde5kzVowlZhQa0j6rPn7xbUqbGSi9CnQxQO9
	 g142I6Pecre9QTG0zuO6OhhMsjy/3tPex2dFkP4ROxATeCaWgvpStFVmaxso5yyBUxXbt
	 2bdHGp15QR4pxIyX5UgdIEOInx06wTnvz3LZcBFhBa+xZ9z4xtF585JIo3h2rXTiT5S5b
	 oVZWQGgVzV0zfowqaQgFlshuWNb0in3DTaRHD8oMXDgL4Hcx/VzgfGoM9s2xzwEGQ5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=CBYXhN4u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
Received: from sender6-pp-f112.zoho.com (sender6-pp-f112.zoho.com [165.173.180.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0574C606A697;
	Sat,  5 Dec 2026 18:44:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0574C606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=CBYXhN4u
ARC-Seal: i=1; a=rsa-sha256; t=1796496148; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=hc78VT/fpQITwkSWu4LLm0IDwVeG8ehcv3O5ffx3TCdEh6sbQHM3uREG22jYa1hCQNPrLDc/oRCs8IHEtl/Ade2cO5/kg9CtYHYNf5kxowGv2HgUuvoXJWi0Q10u8pu+VkkX27v9t4DrMfJ9rHDshwp1UlVMke3DBiHuE6fvpWY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796496148; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=ME9yApvLlgGUnnfN9CZbj91nI9m36Y/1KrVgj1n/TrQ=; 
	b=jTFMDbsmsE3cVm/vSRAnEu1n2amRVZWiNAFSCUceVn/bpvuxj3bJMZn86/7HH+8OiZ/I2PH83X8HU4hLG/SexrpbE8xBhgAWP+hF5p59FSGp2yTvjwJcb5Dzcz43lK6eS0Hl5mYr67UaAhBZgFpM5atU5QBKiYi+kNwBau59j1o=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=CBYXhN4uqedT1JDg6/KUhCX6f4GVZZgPttEzj2joxTMdvwiS83bOBLBsGTsPTXtxv6UDWaHghTt+WD18/4yeiho5q9GPDRG6R3VcBdAeGrSKpJP3ZxprVrqjJ2q1b06Z0RNAY74OrrsPBoKJKSxuWLTQey00N2pBhWE+++Lsla1JFatJzrXmnE/fA0oG+etvPNrLXTqO6slxUVRoLP135Dym5Q+nG1oZA2PcZT+D2iTiAhf3R8y8vtKGvMhbih/ngHzVQpRDl3HSTxDYTbSbIUw6GM518cIqSBqFoZKn9G847g0KAA2G/13XP3DvBqEn5z9nYnicu0ZIJViGiZ+HvA==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=ME9yApvLlgGUnnfN9CZbj91nI9m36Y/1KrVgj1n/TrQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796496146053544.8998462689096;
	Sat, 5 Dec 2026 10:42:26 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Sun, 06 Dec 2026 02:41:58 +0800
Subject: [PATCH v7 09/13] HID: haptic: Handle list reports separately and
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
Message-Id: <20261206-hid-haptic-kmod-v7-9-3eea47035836@rong.moe>
References: <20261206-hid-haptic-kmod-v7-0-3eea47035836@rong.moe>
In-Reply-To: <20261206-hid-haptic-kmod-v7-0-3eea47035836@rong.moe>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Angela Czubak <aczubak@google.com>, Henrik Rydberg <rydberg@bitmath.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Aaron Erhardt <aer@tuxedocomputers.com>, linux-input@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Rong Zhang <i@rong.moe>
X-Mailer: b4 0.17-dev-ce4c1
X-ZohoMailClient: External

The Waveform List and Duration List collections are read-only and
inherently different from the Auto Trigger freture, which is read-write.
The latter may use a dedicated report or even missing [1] on some device
due to the difference.

Handle list reports separately to decouple them from the auto trigger
report, so that the latter becomes optional.

According to [1][2], Waveform Vendor Page and ID shall be declared
within the Waveform List. The requirement is now enforced to
intentionally ignore malformed Vendor Page and ID and further simplify
the code to make it more readable.

Also adopt the newly introduced HID_OD_RANGE macro to get rid of mixed
if-else and switch statements.

Link: https://learn.microsoft.com/en-us/windows-hardware/design/component-guidelines/input-haptics-implementation-guide [1]
Link: https://usb.org/sites/default/files/hutrr63b_-_haptics_page_redline_0.pdf [2]
Signed-off-by: Rong Zhang <i@rong.moe>
---
 drivers/hid/hid-haptic.c | 134 ++++++++++++++++++++++++++++++++---------------
 drivers/hid/hid-haptic.h |   2 +
 2 files changed, 93 insertions(+), 43 deletions(-)

diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
index bd2f72e94b12..40bb641fc1f5 100644
--- a/drivers/hid/hid-haptic.c
+++ b/drivers/hid/hid-haptic.c
@@ -8,9 +8,11 @@
 #define pr_fmt(fmt) "hid-haptic: " fmt
 #define dev_fmt pr_fmt
 
+#include <linux/bitmap.h>
 #include <linux/err.h>
 #include <linux/input/mt.h>
 #include <linux/module.h>
+#include <linux/types.h>
 
 #include "hid-haptic.h"
 
@@ -19,26 +21,33 @@ static void __hid_haptic_feature_mapping(struct hid_device *hdev, struct hid_hap
 {
 	u16 usage_hid;
 
-	if (usage->hid == HID_HP_AUTOTRIGGER) {
+	switch (usage->hid) {
+	case HID_HP_AUTOTRIGGER:
 		if (usage->usage_index >= field->report_count) {
 			hid_err(hdev, "HID_HP_AUTOTRIGGER out of range\n");
 			return;
 		}
 		haptic->auto_trigger_report = field->report;
-	} else if ((usage->hid & HID_USAGE_PAGE) == HID_UP_ORDINAL) {
+		break;
+	case HID_OD_RANGE:
 		usage_hid = usage->hid & HID_USAGE;
 		switch (field->logical) {
 		case HID_HP_WAVEFORMLIST:
+			haptic->waveform_list_report = field->report;
 			if (usage_hid > haptic->max_waveform_id)
 				haptic->max_waveform_id = usage_hid;
 			break;
 		case HID_HP_DURATIONLIST:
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
 
@@ -80,53 +89,69 @@ static bool __hid_haptic_check_pressure_unit(struct hid_haptic_device *haptic,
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
-			case HID_HP_AUTOTRIGGER:
-				haptic->default_auto_trigger = field->value[n];
-				break;
-			case HID_HP_WAVEFORMVENDORID:
-				haptic->vendor_id = field->value[n];
-				break;
-			case HID_HP_WAVEFORMVENDORPAGE:
-				haptic->vendor_page = field->value[n];
-				break;
-			default:
-				break;
-			}
+		case HID_HP_WAVEFORMVENDORID:
+			haptic->vendor_id = field->value[n];
+			break;
+		case HID_HP_WAVEFORMVENDORPAGE:
+			haptic->vendor_page = field->value[n];
+			break;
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
+			break;
+		default:
+			break;
+		}
+	}
+}
+
+static void parse_auto_trigger_field(struct hid_haptic_device *haptic, struct hid_field *field)
+{
+	int count = field->report_count;
+	int n;
+
+	for (n = 0; n < count; n++) {
+		switch (field->usage[n].hid) {
+		case HID_HP_AUTOTRIGGER:
+			haptic->default_auto_trigger = field->value[n];
 			break;
 		default:
-			/* Should not really happen */
 			break;
 		}
 	}
@@ -194,6 +219,9 @@ static void switch_mode(struct hid_device *hdev, struct hid_haptic_device *hapti
 	s32 value;
 	int i, j;
 
+	if (!rep)
+		return;
+
 	if (mode == HID_HAPTIC_MODE_HOST)
 		value = HID_HAPTIC_ORDINAL_WAVEFORMSTOP;
 	else
@@ -387,11 +415,26 @@ static void hid_haptic_destroy(struct ff_device *ff)
 
 static void hid_haptic_get_reports(struct hid_device *hdev, struct hid_haptic_device *haptic)
 {
+	DECLARE_BITMAP(usage_map, HID_MAX_IDS) = {};
+	int i;
+
+	__set_bit(haptic->waveform_list_report->id, usage_map);
+	__set_bit(haptic->duration_list_report->id, usage_map);
+	if (haptic->auto_trigger_report)
+		__set_bit(haptic->auto_trigger_report->id, usage_map);
+
 	hid_device_io_start(hdev);
 
-	hid_hw_request(hdev, haptic->auto_trigger_report, HID_REQ_GET_REPORT);
+	/*
+	 * The three collections/usages may share the same report, or use
+	 * dedicated ones. Skip duplicate GET_REPORT requests.
+	 */
+	for_each_set_bit(i, usage_map, HID_MAX_IDS) {
+		hid_hw_request(hdev, hdev->report_enum[HID_FEATURE_REPORT].report_id_hash[i],
+			       HID_REQ_GET_REPORT);
+		hid_hw_wait(hdev);
+	}
 
-	hid_hw_wait(hdev);
 	hid_device_io_stop(hdev);
 }
 
@@ -433,7 +476,11 @@ static int hid_haptic_init(struct hid_device *hdev, struct hid_haptic_device *ha
 
 	hid_haptic_get_reports(hdev, haptic);
 
-	for (r = 0; r < haptic->auto_trigger_report->maxfield; r++)
+	for (r = 0; r < haptic->waveform_list_report->maxfield; r++)
+		parse_waveform_list(haptic, haptic->waveform_list_report->field[r]);
+	for (r = 0; r < haptic->duration_list_report->maxfield; r++)
+		parse_duration_list(haptic, haptic->duration_list_report->field[r]);
+	for (r = 0; haptic->auto_trigger_report && r < haptic->auto_trigger_report->maxfield; r++)
 		parse_auto_trigger_field(haptic, haptic->auto_trigger_report->field[r]);
 
 	haptic->input_dev = dev;
@@ -519,7 +566,8 @@ static int hid_haptic_init(struct hid_device *hdev, struct hid_haptic_device *ha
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

