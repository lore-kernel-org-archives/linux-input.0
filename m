Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925907;
	b=GaHBTRoRjVqkVdOgw7DWr6xtDqz3ufafAmByJ7WMTVqE4oKCQ/oplmKdFTKlHWI9dvGP
	 8/rMSKyIKAKdqBVK1h8HiGYv0937DoNNp38LT3kvi2gTUqK5KfsTNvcVNPzI3bh0dvm1/
	 kd60gQB2gY81v/98YWHn8cK1WLFVBr0elWxE3OuiywhO5iEMA4ywPNpfJP/p0Wh0dHh1x
	 C7vdCFTWNn9bTA1kcVanjvU8H+ZSIGFhNBagq7EKpRz+lMLe1uXqBgXvaeOviMIVcTxtc
	 IjSQu8UqbMNcuXAw4R/+lolLH6Hl8UcVdJCS++gqPEWZQKpEPjAuXpdRnlIrDy90/aw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925907;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=n6LhNkCIyZtep9ozHbkLvrHi7YyXHMVwcAktUqtBAzY=;
	b=C9E5z848RJHK3zJoCr6Xegnwr8rsbYMoXDiZM7pwilcfCEuncbb7lnd++Oo/VJZ98Tmm
	 H6h6m5kg49Kr34GCOAjoFlzCP3RB0gMSIjUcI5Bz23FIvhCz0r2FMxJfucU4Kv68Ej4ye
	 9oo/PKtL4TcKOGsSfZw37hmLmzdgjYQElDU/n8H9tYHZBpOAtfc9oSfhlNOnUIva6XtrB
	 TM5G6joTmpDwbxSRJQRJF4WpEvrLxQ9RQm6gnIxLwxrtMhilOHAFeooZE2/Cy9iW6GkFA
	 sMI4onxCjhFlzhMh/ZVLvxAcGYBB45CzyS47jdvFtzTet7qLTURQtya4ui1D1SdkItQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=p6uPlpAH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
Received: from sender5-op-o14.zoho.com (sender5-op-o14.zoho.com [165.173.182.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F861606A339;
	Thu, 10 Dec 2026 18:05:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F861606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=p6uPlpAH
ARC-Seal: i=1; a=rsa-sha256; t=1796925847; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=AQoKrp0TTiEKoGTiExvkFiMP3Svhcx8BZjBq9zoNkdWWTH8CAkL5EbxWaREWfm8A/Zi7CE+CJxC2lSf6JD5F9y9bhiC9fRlN+EGZxK4AzdBM5l/stnItaq2FePs2HwWINvXf5iOLHRdnvPqUEPrry1Kj3E+3B2JHg9yp3sS8u/A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796925847; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=n6LhNkCIyZtep9ozHbkLvrHi7YyXHMVwcAktUqtBAzY=; 
	b=JtRzcJ7b7XHWeKm2FPtYF5gVMRIXAx1huuWR0nU8kPscoNpH6Kl/annAI1oytjijG5uHAErgzF7B4dar+jZIpEHaodBEGZuuZ63I1GBC4xJNcvRTMXh0igxjbb5swjHKON81C8vqvcxczCpm7hTr7Jq8K8ldhS9neBrLPjgPQBo=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=p6uPlpAHobAmV86SzMS6/7kmXxOPyS78VWFyVxVETiT8hKBr9rnjtl5hKBeGU/xyko+/GcBBWMefWyFcIcbceWCUeRW69WXqfoAQUJ+jaf7tmmeThV7c+30nLTO7AmeJZYbMAaqpUQXH25THNHywRJUKO28uGODh8Qzx8giAHnH8obpeqoXSjbrV5fsMbuwopaHwh9Gp+LS7FRJ2B21Rar4AIDnik8HMXlA76XwDx33vqOK9JEnaUhNGCf6ncvNkxeyWZB3UImxO8NJDD6m/siWrjTxM08GGL55wUo+DXanIUNGCq9JIwzmXPF1Wk/fpBgd11xf+uBg2/a5ih1Q1hg==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=n6LhNkCIyZtep9ozHbkLvrHi7YyXHMVwcAktUqtBAzY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796925835434674.3581115815861;
	Thu, 10 Dec 2026 10:03:55 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Fri, 11 Dec 2026 02:01:15 +0800
Subject: [PATCH v8 05/15] HID: haptic, multitouch: Check haptic
 prerequisite properly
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
Message-Id: <20261211-hid-haptic-kmod-v8-5-5cdd4ade6c42@rong.moe>
References: <20261211-hid-haptic-kmod-v8-0-5cdd4ade6c42@rong.moe>
In-Reply-To: <20261211-hid-haptic-kmod-v8-0-5cdd4ade6c42@rong.moe>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Angela Czubak <aczubak@google.com>, Henrik Rydberg <rydberg@bitmath.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Aaron Erhardt <aer@tuxedocomputers.com>, linux-input@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Rong Zhang <i@rong.moe>, 
 stable@vger.kernel.org
X-Mailer: b4 0.17-dev-ce4c1
X-ZohoMailClient: External

The td->is_haptic_touchpad boolean is multiplexed through during the
probe- and run-time procedures of hid-multitouch. However, the way it
flips is fragile on faulty devices.

MT touchpads have multiple HID_DG_TIPPRESSURE usages, but the value of
td->is_haptic_touchpad only depends on the last usage, and doesn't check
if all usages have the same critical annotations. Moreover, if the HID
device happens to have multiple HID_DG_TOUCHPAD applications, the haptic
device may be initialized more than once.

Reject annotation mismatches and duplicated HID_DG_TOUCHPAD input
devices to address the first issue. The annotation mismatch check
compares unit, logical_minimum, and physical_minimum, as well as the
force resolution against input_abs_get_res(ABS_MT_PRESSURE), to adhere
to the previous intent as much as possible.

The relevant HID_DG_TOUCHPAD input device are cached when the check is
passed for the first time. Any check failures override it and gate
further checks, so the last call to hid_haptic_check_pressure_unit() can
precisely return the final result.

Later, hid_haptic_input_configured() continues the initialization only
if the input device matches the previously chosen one.

With these, the td->is_haptic_touchpad flips are no longer fragile: it
turns true when a HID_DG_TIPPRESSURE usage passes the pressure unit
check, and flips back to false when a later usage is rejected in
hid_haptic_check_pressure_unit() or when hid_haptic_input_configured()
returns non-zero in mt_input_configured(). The MT_CLS check is also
removed in favor of the prerequisite checks.

At runtime, relevant haptic methods are called only if the event source
is the same input device as the chosen one.

Fixes: 7939f787f450 ("HID: haptic: move FF initialization into .input_configured()")
Cc: stable@vger.kernel.org
Signed-off-by: Rong Zhang <i@rong.moe>
---
Changes in v8:
- Synchronize the commit message with the v5 changes (thanks Sashiko)

Changes in v6:
- Fix inverted td->is_haptic_touchpad check (thanks Sashiko)

Changes in v5:
- Remove the MT_CLS check
- Prepare for following changes
  - Return error code in hid_haptic_input_configured()
  - Return bool in hid_haptic_check_pressure_unit()
  - Move hid_haptic_input_configured() under hid_haptic_init()
  - Factor out hid_haptic_check_prerequisites()
  - Set INPUT_PROP_PRESSUREPAD only for the HID_DG_TOUCHPAD application

Changes in v2:
- Reject touchpad applications with non-force units (thanks Sashiko)
- Only call runtime methods if the event source is the same input device
  as the stored one (ditto)
---
 drivers/hid/hid-haptic.c     | 97 ++++++++++++++++++++++++++++++--------------
 drivers/hid/hid-haptic.h     | 17 ++++++--
 drivers/hid/hid-multitouch.c | 16 +++-----
 3 files changed, 86 insertions(+), 44 deletions(-)

diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
index 175859e13bf9..3e97af314279 100644
--- a/drivers/hid/hid-haptic.c
+++ b/drivers/hid/hid-haptic.c
@@ -6,6 +6,7 @@
  */
 
 #include <linux/device.h>
+#include <linux/err.h>
 #include <linux/input/mt.h>
 #include <linux/module.h>
 
@@ -52,13 +53,38 @@ EXPORT_SYMBOL_GPL(hid_haptic_feature_mapping);
 bool hid_haptic_check_pressure_unit(struct hid_haptic_device *haptic,
 				    struct hid_input *hi, struct hid_field *field)
 {
-	if (field->unit == HID_UNIT_GRAM || field->unit == HID_UNIT_NEWTON) {
-		haptic->force_logical_minimum = field->logical_minimum;
-		haptic->force_physical_minimum = field->physical_minimum;
-		haptic->force_resolution = input_abs_get_res(hi->input,
-							     ABS_MT_PRESSURE);
+	if (IS_ERR(haptic->input_dev))
+		return false;
+
+	/* Don't care, return the cache result. */
+	if (hi->application != HID_DG_TOUCHPAD)
+		return !!haptic->input_dev;
+
+	if (field->unit != HID_UNIT_GRAM && field->unit != HID_UNIT_NEWTON)
+		goto reject;
+
+	if (!haptic->input_dev) {
+		haptic->input_dev = hi->input;
+		haptic->pressure_field = field;
+		haptic->force_resolution = input_abs_get_res(hi->input, ABS_MT_PRESSURE);
 		return true;
 	}
+
+	if (haptic->input_dev == hi->input &&
+	    haptic->pressure_field->unit == field->unit &&
+	    haptic->pressure_field->logical_minimum == field->logical_minimum &&
+	    haptic->pressure_field->physical_minimum == field->physical_minimum &&
+	    haptic->force_resolution == input_abs_get_res(hi->input, ABS_MT_PRESSURE))
+		return true;
+
+reject:
+	/*
+	 * Reject if:
+	 * - there are multiple input devices with pressure sensors
+	 * - there is any touchpad application with a non-force unit
+	 * - pressure annotations mismatch among HID_DG_TIPPRESSURE usages
+	 */
+	haptic->input_dev = ERR_PTR(-EPROTO);
 	return false;
 }
 EXPORT_SYMBOL_GPL(hid_haptic_check_pressure_unit);
@@ -79,31 +105,6 @@ int hid_haptic_input_mapping(struct hid_device *hdev,
 }
 EXPORT_SYMBOL_GPL(hid_haptic_input_mapping);
 
-int hid_haptic_input_configured(struct hid_device *hdev,
-				struct hid_haptic_device *haptic,
-				struct hid_input *hi)
-{
-	int error;
-
-	if (hi->application != HID_DG_TOUCHPAD)
-		return -1;
-
-	if (!haptic->auto_trigger_report || !haptic->manual_trigger_report)
-		return 0;
-
-	__set_bit(INPUT_PROP_PRESSUREPAD, hi->input->propbit);
-
-	error = hid_haptic_init(hdev, haptic, hi->input);
-	if (error) {
-		dev_warn(&hdev->dev, "Cannot allocate haptic for %s\n",
-			 hdev->name);
-		return 0;
-	}
-
-	return 1;
-}
-EXPORT_SYMBOL_GPL(hid_haptic_input_configured);
-
 static void parse_auto_trigger_field(struct hid_haptic_device *haptic,
 				     struct hid_field *field)
 {
@@ -520,10 +521,46 @@ int hid_haptic_init(struct hid_device *hdev,
 	kfree(haptic->hid_usage_map);
 	haptic->hid_usage_map = NULL;
 exit:
+	hid_warn(hdev, "Cannot allocate haptic for %s: %d\n", hdev->name, ret);
 	return ret;
 }
 EXPORT_SYMBOL_GPL(hid_haptic_init);
 
+static int hid_haptic_check_prerequisites(struct hid_device *hdev,
+					  struct hid_haptic_device *haptic, struct hid_input *hi)
+{
+	if (!haptic->auto_trigger_report || !haptic->manual_trigger_report)
+		return -ENOENT;
+
+	if (IS_ERR_OR_NULL(haptic->input_dev))
+		return PTR_ERR(haptic->input_dev) ?: -EXDEV;
+
+	if (haptic->input_dev == hi->input)
+		return 0;
+
+	return 1; /* Waiting for the relevant input device. */
+}
+
+int hid_haptic_input_configured(struct hid_device *hdev,
+				struct hid_haptic_device *haptic, struct hid_input *hi)
+{
+	int ret;
+
+	ret = hid_haptic_check_prerequisites(hdev, haptic, hi);
+	if (ret)
+		return ret;
+
+	ret = hid_haptic_init(hdev, haptic, hi->input);
+	if (ret)
+		return ret;
+
+	if (hi->application == HID_DG_TOUCHPAD)
+		__set_bit(INPUT_PROP_PRESSUREPAD, hi->input->propbit);
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(hid_haptic_input_configured);
+
 void hid_haptic_pressure_reset(struct hid_haptic_device *haptic)
 {
 	haptic->pressure_sum = 0;
diff --git a/drivers/hid/hid-haptic.h b/drivers/hid/hid-haptic.h
index 6332991a7844..e39104f75229 100644
--- a/drivers/hid/hid-haptic.h
+++ b/drivers/hid/hid-haptic.h
@@ -33,12 +33,11 @@ struct hid_haptic_device {
 	struct mutex auto_trigger_mutex;
 	struct workqueue_struct *wq;
 	struct hid_report *manual_trigger_report;
+	struct hid_field *pressure_field;
 	struct mutex manual_trigger_mutex;
 	size_t manual_trigger_report_len;
 	int pressed_state;
 	s32 pressure_sum;
-	s32 force_logical_minimum;
-	s32 force_physical_minimum;
 	s32 force_resolution;
 	u32 mode;
 	u32 default_auto_trigger;
@@ -55,6 +54,12 @@ struct hid_haptic_device {
 };
 
 #if IS_ENABLED(CONFIG_HID_HAPTIC)
+static inline bool hid_haptic_connected_to_input(struct hid_haptic_device *haptic,
+						 struct input_dev *input)
+{
+	return haptic->input_dev == input;
+}
+
 void hid_haptic_feature_mapping(struct hid_device *hdev,
 				struct hid_haptic_device *haptic,
 				struct hid_field *field, struct hid_usage
@@ -76,6 +81,12 @@ void hid_haptic_pressure_reset(struct hid_haptic_device *haptic);
 void hid_haptic_pressure_increase(struct hid_haptic_device *haptic,
 				  __s32 pressure);
 #else
+static inline bool hid_haptic_connected_to_input(struct hid_haptic_device *haptic,
+						 struct input_dev *input)
+{
+	return false;
+}
+
 static inline
 void hid_haptic_feature_mapping(struct hid_device *hdev,
 				struct hid_haptic_device *haptic,
@@ -102,7 +113,7 @@ int hid_haptic_input_configured(struct hid_device *hdev,
 				struct hid_haptic_device *haptic,
 				struct hid_input *hi)
 {
-	return 0;
+	return -EOPNOTSUPP;
 }
 static inline
 void hid_haptic_reset(struct hid_device *hdev, struct hid_haptic_device *haptic)
diff --git a/drivers/hid/hid-multitouch.c b/drivers/hid/hid-multitouch.c
index f63d6f6550bd..eaa0b36a9dce 100644
--- a/drivers/hid/hid-multitouch.c
+++ b/drivers/hid/hid-multitouch.c
@@ -1085,7 +1085,7 @@ static void mt_sync_frame(struct mt_device *td, struct mt_application *app,
 
 	app->num_received = 0;
 	app->left_button_state = 0;
-	if (td->is_haptic_touchpad)
+	if (td->is_haptic_touchpad && hid_haptic_connected_to_input(td->haptic, input))
 		hid_haptic_pressure_reset(td->haptic);
 }
 
@@ -1238,7 +1238,7 @@ static int mt_process_slot(struct mt_device *td, struct input_dev *input,
 			minor = minor >> 1;
 		}
 
-		if (td->is_haptic_touchpad)
+		if (td->is_haptic_touchpad && hid_haptic_connected_to_input(td->haptic, input))
 			hid_haptic_pressure_increase(td->haptic, *slot->p);
 
 		x = hdev->quirks & HID_QUIRK_X_INVERT ?
@@ -1441,7 +1441,7 @@ static int mt_touch_input_configured(struct hid_device *hdev,
 	if (cls->is_indirect)
 		app->mt_flags |= INPUT_MT_POINTER;
 
-	if (td->is_haptic_touchpad)
+	if (td->is_haptic_touchpad && hid_haptic_connected_to_input(td->haptic, input))
 		app->mt_flags |= INPUT_MT_TOTAL_FORCE;
 
 	if (app->quirks & MT_QUIRK_NOT_SEEN_MEANS_UP)
@@ -1954,14 +1954,8 @@ static int mt_input_configured(struct hid_device *hdev, struct hid_input *hi)
 	struct hid_report *report;
 	int ret;
 
-	if (td->is_haptic_touchpad && (td->mtclass.name == MT_CLS_WIN_8 ||
-	    td->mtclass.name == MT_CLS_WIN_8_FORCE_MULTI_INPUT ||
-	    td->mtclass.name == MT_CLS_WIN_8_KEEP_LATENCY_ON_CLOSE)) {
-		if (hid_haptic_input_configured(hdev, td->haptic, hi) == 0)
-			td->is_haptic_touchpad = false;
-	} else {
-		td->is_haptic_touchpad = false;
-	}
+	if (td->is_haptic_touchpad && hid_haptic_connected_to_input(td->haptic, hi->input))
+		td->is_haptic_touchpad = !hid_haptic_input_configured(hdev, td->haptic, hi);
 
 	list_for_each_entry(report, &hi->reports, hidinput_list) {
 		rdata = mt_find_report_data(td, report);

-- 
2.55.0

