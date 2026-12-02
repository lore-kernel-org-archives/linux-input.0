Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796236605;
	b=lAZHgvz7LPQI9Rcc02QWW3nuOhx5iqGrAGqWN792UNUpTCSsciXTetBjc/F68kKXc2CG
	 bcLNUIzSzidbBbe5WXO1yBjARZUTf5eXrdXgcWIUEVJjdVl4D65W9FXGSRuzpvmszzs0w
	 EpdZ6ExVE/nbso3YKmWNt8DSwGQNFnkTfl9FibQffwcn+nEiLM5Cc7J5VE8JyMcZobeCl
	 ceH2OuVWtDolfrAdi9QbVsBWGBuXYOsBLI9efTzy0RxPbgBHJLOssn54n5oRC5QJEskEU
	 uE3JVyJ3pHqlsjARtfsT7v3w2B/JDeKuCWUmsBpOeuNEa/FtZVVM9p/9KnSX/iVG2WQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236605;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=Is8dA9dZN1NkODKjT2DkBDMTEuF5TZTJUHrL+zcWwV4=;
	b=CzrzMeI5aQQOlToTeopMrutC/SSRrAp1wHaRuuvBrHghxpQ0e95/AcNaIb9I1z5x1a1P
	 JtjqdFMM7mHktqX8DEJK+9ft1uHon40ek0ngwUBjo0jBH7bPJ1RuysuD9Wo8LfvovjeE4
	 EBKYQIsdRMtaKm0gjhl8xyY3VpemtdpLUKyPN+MEnPr6dkUDPXuo5EVQObp0jgkUa/1uz
	 wEYJlqOdHqt6yaL8ySTGsyHKulN4l36zziLYCT3pQilG1zRCw6r0nDUzINb0YTK62HZTd
	 8F2s1zV+2HV9kvz6JK4q4AICHb+PsoMrTa8tJKjVESJ2CfJvV/CM6jM0l8XKwzKnDAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=XoDWiiQM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
Received: from sender6-pp-f112.zoho.com (sender6-pp-f112.zoho.com [165.173.180.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6569B606A6AF;
	Wed,  2 Dec 2026 18:36:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6569B606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=XoDWiiQM
ARC-Seal: i=1; a=rsa-sha256; t=1796236443; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=HHFL22/9qwx9o0BCVIVEp1GhTk5nFKvnliP0/zDGbuo1emeLsLBv10pxio2ySrrnqTUFLOQdc/SVDpAVj2kLMZ1NyJOejjBynbuT24E81i4h/+4MZHes7BnXc1EaYpCD6+i57sa7rY/XM5n0+/NtN9pSXEsV8JGqmwiQ+WBMdK0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796236443; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Is8dA9dZN1NkODKjT2DkBDMTEuF5TZTJUHrL+zcWwV4=; 
	b=SN9Qw5dxPKPWdZHLL4K/VJEQ6jef2wvjkel9Z1Mxb+Qi+Zyvgv4nRdPtD42LSdo9BlMvIovdldNN40thFfpUfG3sFE+oazY6uA+rfn81w78/eXeq7ylCJG3gfoo1TJA5nI1Y9qra2Ag6nuADTRpJ17DlWC8JYrSx4GqSJuxlQLg=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=XoDWiiQMJ9nRL970swamoJ6G17Eo7yu+iKo3kuYp+Fjuk25F7ihHWgI/kZQa8t3h5vrWM/K6gBgXm/TOocKTfMNmF4+hMIlzIVgL3b6/aAHhimmpjbFuC/S4qyx4D0xdfsLsmsPxgb48yyg8wXpmW9y19yVDlXH5A/Cv5mqMNz/Hv3ffIw2PpSfxym8Oqqc6Dn1iSLqIfs+LEx1YUQz/q3/epk4v2dPhh9x2/WkIPc9sj9jqteAW0UNLNJgCGufeL1oinR14b613S9ucah3qbORXe8kytFRd5ygwUmfMawRXchad7gcwrf8nv/SxGg8SDk92uFcWsh7Ul/xgVW+quw==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=Is8dA9dZN1NkODKjT2DkBDMTEuF5TZTJUHrL+zcWwV4=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179623644084194.35042340835582;
	Wed, 2 Dec 2026 10:34:00 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Thu, 03 Dec 2026 02:33:22 +0800
Subject: [PATCH v6 06/13] HID: haptic: Convert to a loadable plugin module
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
Message-Id: <20261203-hid-haptic-kmod-v6-6-95a1273b9e40@rong.moe>
References: <20261203-hid-haptic-kmod-v6-0-95a1273b9e40@rong.moe>
In-Reply-To: <20261203-hid-haptic-kmod-v6-0-95a1273b9e40@rong.moe>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Angela Czubak <aczubak@google.com>, Henrik Rydberg <rydberg@bitmath.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Aaron Erhardt <aer@tuxedocomputers.com>, linux-input@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Rong Zhang <i@rong.moe>
X-Mailer: b4 0.17-dev-ce4c1
X-ZohoMailClient: External

Commit 083a4f3f3cc7 ("HID: Kconfig: Fix build error from
CONFIG_HID_HAPTIC") built hid-haptic into vmlinux or hid.ko. This is not
optimal for generic kernel images, as a platform with no multitouch
device doesn't need it anyway. It's also a bit harsh for enabling it in
distribution kernels.

With the new hid-plugin framework, convert hid-haptic into a loadable
plugin module, which is only requested on demand.

The plugin provides complicated methods as callbacks, which can be
called by using the associated static inline wrappers. Simple methods
are moved to the header file as static inline ones, too.

The plugin now connects to hid-input instead of hid-multitouch, only
leaving several hooks in the latter. Despite that, it still only works
on hid-multitouch devices. The limitation will be lifted in the future.

If the HID driver provides EV_FF itself or ask the HID core not to
register FF devices, no haptic FF device is registered. Ditto if the
device supports PIDFF, or if the input device is unpopulated.

When hid-haptic is disabled, the hid-plugin framework's helper functions
will ensure that all calls to its methods are subject to dead code
elimination during compilation.

The redaundent `default n' statement in Kconfig is also removed for
tidiness since we are anyway touching its context.

Suggested-by: Benjamin Tissoires <bentiss@kernel.org>
Link: https://lore.kernel.org/linux-input/auypydfkhx2eg7vp764way4batdilzc35inqda3exwzs3tk3ff@oagat6g46zto/
Signed-off-by: Rong Zhang <i@rong.moe>
---
Changes in v6:
- Do not attach haptic FF to unpopulated input (thanks Sashiko)
- Prefer PIDFF over hid-haptic
- Drop hid_haptic_disconnect() from hidinput_connect() in favor of
  hid_plugin_prune()
  - hid_haptic_input_configured() still calls it to disconnect the
    plugin on error

Changes in v5:
- Adopt the new hid-plugin design
- Connect to hid-input
- Alloc hid_haptic_device in hid_haptic_feature_mapping()
- Don't move complicated methods to the header file
---
 MAINTAINERS                  |   1 +
 drivers/hid/Kconfig          |   8 +-
 drivers/hid/Makefile         |   2 +-
 drivers/hid/hid-haptic.c     |  97 ++++++++++++++----------
 drivers/hid/hid-haptic.h     | 172 ++++++++++++++++++++++++++-----------------
 drivers/hid/hid-input.c      |  40 +++++++++-
 drivers/hid/hid-multitouch.c |  35 ++-------
 drivers/hid/hid-plugin.c     |   3 +
 include/linux/hid.h          |   8 +-
 9 files changed, 227 insertions(+), 139 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index cf24f0499ee2..a405151c7a12 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11912,6 +11912,7 @@ HID PLUGINS
 M:	Rong Zhang <i@rong.moe>
 L:	linux-input@vger.kernel.org
 S:	Maintained
+F:	drivers/hid/hid-haptic.*
 F:	drivers/hid/hid-plugin.*
 
 HID PULSAR DRIVER
diff --git a/drivers/hid/Kconfig b/drivers/hid/Kconfig
index b500b1e392c8..04ab152b3d54 100644
--- a/drivers/hid/Kconfig
+++ b/drivers/hid/Kconfig
@@ -106,12 +106,14 @@ menuconfig HID_PLUGIN
 
 	If unsure, say Y.
 
+if HID_PLUGIN
+
 config HID_PLUGIN_CORE
 	bool
 
 config HID_HAPTIC
-	bool "Haptic touchpad support"
-	default n
+	tristate "Haptic touchpad support"
+	select HID_PLUGIN_CORE
 	help
 	Support for touchpads with force sensors and haptic actuators instead of a
 	traditional button.
@@ -120,6 +122,8 @@ config HID_HAPTIC
 
 	If unsure, say N.
 
+endif # HID_PLUGIN
+
 menu "Special HID drivers"
 
 config HID_A4TECH
diff --git a/drivers/hid/Makefile b/drivers/hid/Makefile
index 315e337b9ec7..0c7e2fb9fe8f 100644
--- a/drivers/hid/Makefile
+++ b/drivers/hid/Makefile
@@ -6,7 +6,7 @@ hid-y			:= hid-core.o hid-input.o hid-quirks.o
 hid-$(CONFIG_DEBUG_FS)		+= hid-debug.o
 hid-$(CONFIG_HID_PLUGIN_CORE)	+= hid-plugin.o
 
-hid-$(CONFIG_HID_HAPTIC)	+= hid-haptic.o
+obj-$(CONFIG_HID_HAPTIC)	+= hid-haptic.o
 
 obj-$(CONFIG_HID_BPF)		+= bpf/
 
diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
index 43e9aa60fca9..ab2366a58de4 100644
--- a/drivers/hid/hid-haptic.c
+++ b/drivers/hid/hid-haptic.c
@@ -5,14 +5,14 @@
  *  Copyright (c) 2021 Angela Czubak <acz@semihalf.com>
  */
 
+#include <linux/err.h>
 #include <linux/input/mt.h>
 #include <linux/module.h>
 
 #include "hid-haptic.h"
 
-void hid_haptic_feature_mapping(struct hid_device *hdev,
-				struct hid_haptic_device *haptic,
-				struct hid_field *field, struct hid_usage *usage)
+static void __hid_haptic_feature_mapping(struct hid_device *hdev, struct hid_haptic_device *haptic,
+					 struct hid_field *field, struct hid_usage *usage)
 {
 	u16 usage_hid;
 
@@ -39,10 +39,9 @@ void hid_haptic_feature_mapping(struct hid_device *hdev,
 		}
 	}
 }
-EXPORT_SYMBOL_GPL(hid_haptic_feature_mapping);
 
-bool hid_haptic_check_pressure_unit(struct hid_haptic_device *haptic,
-				    struct hid_input *hi, struct hid_field *field)
+static bool __hid_haptic_check_pressure_unit(struct hid_haptic_device *haptic,
+					     struct hid_input *hi, struct hid_field *field)
 {
 	if (IS_ERR(haptic->input_dev))
 		return false;
@@ -78,23 +77,6 @@ bool hid_haptic_check_pressure_unit(struct hid_haptic_device *haptic,
 	haptic->input_dev = ERR_PTR(-EPROTO);
 	return false;
 }
-EXPORT_SYMBOL_GPL(hid_haptic_check_pressure_unit);
-
-int hid_haptic_input_mapping(struct hid_device *hdev,
-			     struct hid_haptic_device *haptic,
-			     struct hid_input *hi,
-			     struct hid_field *field, struct hid_usage *usage,
-			     unsigned long **bit, int *max)
-{
-	if (usage->hid == HID_HP_MANUALTRIGGER) {
-		haptic->manual_trigger_report = field->report;
-		/* we don't really want to map these fields */
-		return -1;
-	}
-
-	return 0;
-}
-EXPORT_SYMBOL_GPL(hid_haptic_input_mapping);
 
 static void parse_auto_trigger_field(struct hid_haptic_device *haptic,
 				     struct hid_field *field)
@@ -396,6 +378,9 @@ static void hid_haptic_destroy(struct ff_device *ff)
 
 	kfree(haptic->hid_usage_map);
 	haptic->hid_usage_map = NULL;
+
+	/* Our private data is managed by hid-plugin. */
+	ff->private = NULL;
 }
 
 static void hid_haptic_get_reports(struct hid_device *hdev, struct hid_haptic_device *haptic)
@@ -408,9 +393,8 @@ static void hid_haptic_get_reports(struct hid_device *hdev, struct hid_haptic_de
 	hid_device_io_stop(hdev);
 }
 
-int hid_haptic_init(struct hid_device *hdev,
-		    struct hid_haptic_device *haptic,
-		    struct input_dev *dev)
+static int hid_haptic_init(struct hid_device *hdev, struct hid_haptic_device *haptic,
+			   struct input_dev *dev)
 {
 	struct ff_device *ff;
 	int ret = 0, r;
@@ -531,7 +515,6 @@ int hid_haptic_init(struct hid_device *hdev,
 	hid_warn(hdev, "Cannot allocate haptic for %s: %d\n", hdev->name, ret);
 	return ret;
 }
-EXPORT_SYMBOL_GPL(hid_haptic_init);
 
 static int hid_haptic_check_prerequisites(struct hid_device *hdev,
 					  struct hid_haptic_device *haptic, struct hid_input *hi)
@@ -542,14 +525,18 @@ static int hid_haptic_check_prerequisites(struct hid_device *hdev,
 	if (IS_ERR_OR_NULL(haptic->input_dev))
 		return PTR_ERR(haptic->input_dev) ?: -EXDEV;
 
+	/* Check the prerequisites only. */
+	if (!hi)
+		return 1;
+
 	if (haptic->input_dev == hi->input)
 		return 0;
 
 	return 1; /* Waiting for the relevant input device. */
 }
 
-int hid_haptic_input_configured(struct hid_device *hdev,
-				struct hid_haptic_device *haptic, struct hid_input *hi)
+static int __hid_haptic_input_configured(struct hid_device *hdev,
+					 struct hid_haptic_device *haptic, struct hid_input *hi)
 {
 	int ret;
 
@@ -566,17 +553,53 @@ int hid_haptic_input_configured(struct hid_device *hdev,
 
 	return 0;
 }
-EXPORT_SYMBOL_GPL(hid_haptic_input_configured);
 
-void hid_haptic_pressure_reset(struct hid_haptic_device *haptic)
+static const struct hid_plugin_haptic hid_plugin_haptic;
+
+static void *hid_haptic_plugin_connect(struct hid_device *hdev)
 {
-	haptic->pressure_sum = 0;
+	struct hid_haptic_device *haptic = kzalloc_obj(*haptic);
+
+	if (!haptic)
+		return ERR_PTR(-ENOMEM);
+
+	haptic->hdev = hdev;
+	haptic->plugin = &hid_plugin_haptic;
+	return haptic;
 }
-EXPORT_SYMBOL_GPL(hid_haptic_pressure_reset);
 
-void hid_haptic_pressure_increase(struct hid_haptic_device *haptic,
-				 __s32 pressure)
+static bool hid_haptic_plugin_bound(struct hid_device *hdev, void *data)
 {
-	haptic->pressure_sum += pressure;
+	struct hid_haptic_device *haptic = data;
+
+	return !!haptic->wq;
 }
-EXPORT_SYMBOL_GPL(hid_haptic_pressure_increase);
+
+static void hid_haptic_plugin_disconnect(struct hid_device *hdev, void *data)
+{
+	/*
+	 * The FF device must have been destroyed when we reach here, but if
+	 * something goes wrong, leak our private data and pray...
+	 */
+	if (!WARN_ON(hid_haptic_plugin_bound(hdev, data)))
+		kfree(data);
+}
+
+static const struct hid_plugin_haptic hid_plugin_haptic = {
+	.hp = {
+		.owner = THIS_MODULE,
+		.connect = hid_haptic_plugin_connect,
+		.disconnect = hid_haptic_plugin_disconnect,
+		.bound = hid_haptic_plugin_bound,
+	},
+	.feature_mapping = __hid_haptic_feature_mapping,
+	.check_pressure_unit = __hid_haptic_check_pressure_unit,
+	.input_configured = __hid_haptic_input_configured,
+};
+module_hid_plugin(haptic, HID_PLUGIN_HAPTIC, &hid_plugin_haptic.hp);
+
+MODULE_LICENSE("GPL");
+MODULE_AUTHOR("Angela Czubak <aczubak@google.com>");
+MODULE_AUTHOR("Jonathan Denose <jdenose@google.com>");
+MODULE_AUTHOR("Rong Zhang <i@rong.moe>");
+MODULE_DESCRIPTION("HID helpers for Haptics Page");
diff --git a/drivers/hid/hid-haptic.h b/drivers/hid/hid-haptic.h
index e39104f75229..18cf4505f719 100644
--- a/drivers/hid/hid-haptic.h
+++ b/drivers/hid/hid-haptic.h
@@ -5,8 +5,13 @@
  *  Copyright (c) 2021 Angela Czubak <acz@semihalf.com>
  */
 
+#include <linux/compiler.h>
+#include <linux/container_of.h>
+#include <linux/err.h>
 #include <linux/hid.h>
 
+#include "hid-plugin.h"
+
 #define HID_HAPTIC_ORDINAL_WAVEFORMNONE 1
 #define HID_HAPTIC_ORDINAL_WAVEFORMSTOP 2
 
@@ -51,90 +56,123 @@ struct hid_haptic_device {
 	u16 release_ordinal;
 	struct hid_haptic_effect *effect;
 	struct hid_haptic_effect stop_effect;
+
+	const struct hid_plugin_haptic *plugin;
+};
+
+struct hid_plugin_haptic {
+	struct hid_plugin hp;
+	void (*feature_mapping)(struct hid_device *hdev, struct hid_haptic_device *haptic,
+				struct hid_field *field, struct hid_usage *usage);
+	bool (*check_pressure_unit)(struct hid_haptic_device *haptic,
+				    struct hid_input *hi, struct hid_field *field);
+	int (*input_configured)(struct hid_device *hdev, struct hid_haptic_device *haptic,
+				struct hid_input *hi);
 };
 
-#if IS_ENABLED(CONFIG_HID_HAPTIC)
-static inline bool hid_haptic_connected_to_input(struct hid_haptic_device *haptic,
-						 struct input_dev *input)
+static inline struct hid_haptic_device *hid_plugin_to_haptic(struct hid_device *hdev)
 {
+	return hid_plugin_to_priv(hdev, HID_PLUGIN_HAPTIC);
+}
+
+static inline bool hid_haptic_connected_to_input(struct hid_device *hdev, struct input_dev *input)
+{
+	struct hid_haptic_device *haptic = hid_plugin_to_haptic(hdev);
+
+	if (IS_ERR_OR_NULL(haptic))
+		return false;
+
 	return haptic->input_dev == input;
 }
 
-void hid_haptic_feature_mapping(struct hid_device *hdev,
-				struct hid_haptic_device *haptic,
-				struct hid_field *field, struct hid_usage
-				*usage);
-bool hid_haptic_check_pressure_unit(struct hid_haptic_device *haptic,
-				    struct hid_input *hi, struct hid_field *field);
-int hid_haptic_input_mapping(struct hid_device *hdev,
-			     struct hid_haptic_device *haptic,
-			     struct hid_input *hi,
-			     struct hid_field *field, struct hid_usage *usage,
-			     unsigned long **bit, int *max);
-int hid_haptic_input_configured(struct hid_device *hdev,
-				struct hid_haptic_device *haptic,
-				struct hid_input *hi);
-int hid_haptic_init(struct hid_device *hdev, struct hid_haptic_device *haptic,
-		    struct input_dev *dev);
-void hid_haptic_handle_press_release(struct hid_haptic_device *haptic);
-void hid_haptic_pressure_reset(struct hid_haptic_device *haptic);
-void hid_haptic_pressure_increase(struct hid_haptic_device *haptic,
-				  __s32 pressure);
-#else
-static inline bool hid_haptic_connected_to_input(struct hid_haptic_device *haptic,
-						 struct input_dev *input)
+static inline struct hid_haptic_device *hid_haptic_connect(struct hid_device *hdev)
 {
-	return false;
+	return hid_plugin_connect(hdev, HID_PLUGIN_HAPTIC);
 }
 
-static inline
-void hid_haptic_feature_mapping(struct hid_device *hdev,
-				struct hid_haptic_device *haptic,
-				struct hid_field *field, struct hid_usage
-				*usage)
-{}
-static inline
-bool hid_haptic_check_pressure_unit(struct hid_haptic_device *haptic,
-				    struct hid_input *hi, struct hid_field *field)
+static inline void hid_haptic_disconnect(struct hid_device *hdev)
 {
-	return false;
+	hid_plugin_disconnect(hdev, HID_PLUGIN_HAPTIC);
 }
-static inline
-int hid_haptic_input_mapping(struct hid_device *hdev,
-			     struct hid_haptic_device *haptic,
-			     struct hid_input *hi,
-			     struct hid_field *field, struct hid_usage *usage,
-			     unsigned long **bit, int *max)
+
+static inline void hid_haptic_feature_mapping(struct hid_device *hdev, struct hid_field *field,
+					      struct hid_usage *usage)
 {
-	return 0;
+	struct hid_haptic_device *haptic;
+
+	if ((field->logical & HID_USAGE_PAGE) != HID_UP_HAPTIC &&
+	    (usage->hid & HID_USAGE_PAGE) != HID_UP_HAPTIC)
+		return;
+
+	haptic = hid_plugin_to_haptic(hdev);
+	if (unlikely(!haptic))
+		haptic = hid_haptic_connect(hdev);
+	if (IS_ERR(haptic))
+		return;
+
+	haptic->plugin->feature_mapping(hdev, haptic, field, usage);
 }
-static inline
-int hid_haptic_input_configured(struct hid_device *hdev,
-				struct hid_haptic_device *haptic,
-				struct hid_input *hi)
+
+static inline bool hid_haptic_check_pressure_unit(struct hid_device *hdev, struct hid_input *hi,
+						  struct hid_field *field)
 {
-	return -EOPNOTSUPP;
+	struct hid_haptic_device *haptic = hid_plugin_to_haptic(hdev);
+
+	if (IS_ERR_OR_NULL(haptic))
+		return false;
+
+	return haptic->plugin->check_pressure_unit(haptic, hi, field);
 }
-static inline
-void hid_haptic_reset(struct hid_device *hdev, struct hid_haptic_device *haptic)
-{}
-static inline
-int hid_haptic_init(struct hid_device *hdev, struct hid_haptic_device *haptic,
-		    struct input_dev *dev)
+
+static inline int hid_haptic_input_mapping(struct hid_device *hdev, struct hid_input *hi,
+					   struct hid_field *field, struct hid_usage *usage,
+					   unsigned long **bit, int *max)
 {
+	struct hid_haptic_device *haptic = hid_plugin_to_haptic(hdev);
+
+	if (IS_ERR_OR_NULL(haptic))
+		return 0;
+
+	if (usage->hid == HID_HP_MANUALTRIGGER) {
+		haptic->manual_trigger_report = field->report;
+		/* we don't really want to map these fields */
+		return -1;
+	}
+
 	return 0;
 }
-static inline
-void hid_haptic_handle_press_release(struct hid_haptic_device *haptic) {}
-static inline
-bool hid_haptic_handle_input(struct hid_haptic_device *haptic)
+
+static inline int hid_haptic_input_configured(struct hid_device *hdev, struct hid_input *hi)
 {
-	return false;
+	struct hid_haptic_device *haptic = hid_plugin_to_haptic(hdev);
+	int ret;
+
+	if (IS_ERR_OR_NULL(haptic))
+		return -EOPNOTSUPP;
+
+	ret = haptic->plugin->input_configured(hdev, haptic, hi);
+	if (ret < 0)
+		hid_haptic_disconnect(hdev);
+
+	return ret;
+}
+
+static inline void hid_haptic_pressure_reset(struct hid_device *hdev)
+{
+	struct hid_haptic_device *haptic = hid_plugin_to_haptic(hdev);
+
+	if (IS_ERR_OR_NULL(haptic))
+		return;
+
+	haptic->pressure_sum = 0;
+}
+
+static inline void hid_haptic_pressure_increase(struct hid_device *hdev, __s32 pressure)
+{
+	struct hid_haptic_device *haptic = hid_plugin_to_haptic(hdev);
+
+	if (IS_ERR_OR_NULL(haptic))
+		return;
+
+	haptic->pressure_sum += pressure;
 }
-static inline
-void hid_haptic_pressure_reset(struct hid_haptic_device *haptic) {}
-static inline
-void hid_haptic_pressure_increase(struct hid_haptic_device *haptic,
-				  __s32 pressure)
-{}
-#endif
diff --git a/drivers/hid/hid-input.c b/drivers/hid/hid-input.c
index 80cdd2f2beff..847621d53a61 100644
--- a/drivers/hid/hid-input.c
+++ b/drivers/hid/hid-input.c
@@ -21,6 +21,7 @@
 #include <linux/hid-debug.h>
 
 #include "hid-core.h"
+#include "hid-haptic.h"
 #include "hid-ids.h"
 
 #define unk	KEY_UNKNOWN
@@ -1354,6 +1355,17 @@ static void hidinput_configure_usage(struct hid_input *hidinput, struct hid_fiel
 		}
 		break;
 
+	case HID_UP_HAPTIC: {
+		int ret = hid_haptic_input_mapping(device, hidinput, field, usage, &bit, &max);
+
+		if (ret > 0)
+			goto mapped;
+		if (ret < 0)
+			goto ignore;
+
+		break;
+	}
+
 	case HID_UP_HPVENDOR:	/* Reported on a Dutch layout HP5308 */
 		set_bit(EV_REP, input->evbit);
 		switch (usage->hid & HID_USAGE) {
@@ -2054,6 +2066,8 @@ static void report_features(struct hid_device *hid)
 					hidinput_setup_battery(hid, HID_FEATURE_REPORT,
 							       rep->field[i], false);
 
+				hid_haptic_feature_mapping(hid, rep->field[i], usage);
+
 				if (drv->feature_mapping)
 					drv->feature_mapping(hid, rep->field[i], usage);
 			}
@@ -2346,6 +2360,7 @@ int hidinput_connect(struct hid_device *hid, unsigned int connect_mask)
 	struct hid_driver *drv = hid->driver;
 	struct hid_report *report;
 	struct hid_input *next, *hidinput = NULL;
+	bool haptic_ff, driver_ff = false;
 	unsigned int application;
 	int i, k;
 
@@ -2409,21 +2424,38 @@ int hidinput_connect(struct hid_device *hid, unsigned int connect_mask)
 
 	hidinput_change_resolution_multipliers(hid);
 
+	haptic_ff = hid_haptic_input_configured(hid, NULL) >= 0;
+
 	list_for_each_entry_safe(hidinput, next, &hid->inputs, list) {
+		bool first = list_is_first(&hidinput->list, &hid->inputs);
+
 		if (drv->input_configured &&
 		    drv->input_configured(hid, hidinput))
 			goto out_unwind;
 
+		if (first) {
+			driver_ff = hid_has_ff_input(hid) || !(connect_mask & HID_CONNECT_FF);
+			if (haptic_ff && driver_ff) {
+				hid_info(hid, "prefer driver's FF over haptic\n");
+				haptic_ff = false;
+			}
+		}
+
 		if (!hidinput_has_been_populated(hidinput)) {
 			/* no need to register an input device not populated */
 			hidinput_cleanup_hidinput(hid, hidinput);
 			continue;
 		}
 
-		if (list_is_first(&hidinput->list, &hid->inputs) &&
-		    (connect_mask & HID_CONNECT_FF) && hid->ff_init &&
-		    !hid_has_ff_input(hid))
-			hid->ff_init(hid);
+		if (first && !driver_ff && hid->ff_init)
+			driver_ff = !hid->ff_init(hid);
+
+		if (haptic_ff && driver_ff) {
+			hid_info(hid, "prefer PIDFF over haptic\n");
+			haptic_ff = false;
+		} else if (haptic_ff) {
+			haptic_ff = hid_haptic_input_configured(hid, hidinput) >= 0;
+		}
 
 		if (input_register_device(hidinput->input))
 			goto out_unwind;
diff --git a/drivers/hid/hid-multitouch.c b/drivers/hid/hid-multitouch.c
index eaa0b36a9dce..b8299a1a2bb9 100644
--- a/drivers/hid/hid-multitouch.c
+++ b/drivers/hid/hid-multitouch.c
@@ -173,7 +173,6 @@ struct mt_report_data {
 struct mt_device {
 	struct mt_class mtclass;	/* our mt device class */
 	struct timer_list release_timer;	/* to release sticky fingers */
-	struct hid_haptic_device *haptic;	/* haptic related configuration */
 	struct hid_device *hdev;	/* hid_device we're attached to */
 	unsigned long mt_io_flags;	/* mt flags (MT_IO_FLAGS_RUNNING) */
 	unsigned long *active_slots;	/* bitmap of slots with an active
@@ -604,8 +603,6 @@ static void mt_feature_mapping(struct hid_device *hdev,
 			mt_get_feature(hdev, field->report);
 		break;
 	}
-
-	hid_haptic_feature_mapping(hdev, td->haptic, field, usage);
 }
 
 static void set_abs(struct input_dev *input, unsigned int code,
@@ -961,9 +958,7 @@ static int mt_touch_input_mapping(struct hid_device *hdev, struct hid_input *hi,
 		case HID_DG_TIPPRESSURE:
 			set_abs(hi->input, ABS_MT_PRESSURE, field,
 				cls->sn_pressure);
-			td->is_haptic_touchpad =
-				hid_haptic_check_pressure_unit(td->haptic,
-							       hi, field);
+			td->is_haptic_touchpad = hid_haptic_check_pressure_unit(hdev, hi, field);
 			MT_STORE_FIELD(p);
 			return 1;
 		case HID_DG_SCANTIME:
@@ -1074,6 +1069,8 @@ static void mt_release_pending_palms(struct mt_device *td,
 static void mt_sync_frame(struct mt_device *td, struct mt_application *app,
 			  struct input_dev *input)
 {
+	struct hid_device *hdev = td->hdev;
+
 	if (app->quirks & MT_QUIRK_WIN8_PTP_BUTTONS)
 		input_event(input, EV_KEY, BTN_LEFT, app->left_button_state);
 
@@ -1085,8 +1082,8 @@ static void mt_sync_frame(struct mt_device *td, struct mt_application *app,
 
 	app->num_received = 0;
 	app->left_button_state = 0;
-	if (td->is_haptic_touchpad && hid_haptic_connected_to_input(td->haptic, input))
-		hid_haptic_pressure_reset(td->haptic);
+	if (td->is_haptic_touchpad && hid_haptic_connected_to_input(hdev, input))
+		hid_haptic_pressure_reset(hdev);
 }
 
 static int mt_compute_timestamp(struct mt_application *app, __s32 value)
@@ -1238,8 +1235,8 @@ static int mt_process_slot(struct mt_device *td, struct input_dev *input,
 			minor = minor >> 1;
 		}
 
-		if (td->is_haptic_touchpad && hid_haptic_connected_to_input(td->haptic, input))
-			hid_haptic_pressure_increase(td->haptic, *slot->p);
+		if (td->is_haptic_touchpad && hid_haptic_connected_to_input(hdev, input))
+			hid_haptic_pressure_increase(hdev, *slot->p);
 
 		x = hdev->quirks & HID_QUIRK_X_INVERT ?
 			input_abs_get_max(input, ABS_MT_POSITION_X) - *slot->x :
@@ -1441,7 +1438,7 @@ static int mt_touch_input_configured(struct hid_device *hdev,
 	if (cls->is_indirect)
 		app->mt_flags |= INPUT_MT_POINTER;
 
-	if (td->is_haptic_touchpad && hid_haptic_connected_to_input(td->haptic, input))
+	if (td->is_haptic_touchpad && hid_haptic_connected_to_input(hdev, input))
 		app->mt_flags |= INPUT_MT_TOTAL_FORCE;
 
 	if (app->quirks & MT_QUIRK_NOT_SEEN_MEANS_UP)
@@ -1490,7 +1487,6 @@ static int mt_input_mapping(struct hid_device *hdev, struct hid_input *hi,
 	struct mt_device *td = hid_get_drvdata(hdev);
 	struct mt_application *application;
 	struct mt_report_data *rdata;
-	int ret;
 
 	rdata = mt_find_report_data(td, field->report);
 	if (!rdata) {
@@ -1553,11 +1549,6 @@ static int mt_input_mapping(struct hid_device *hdev, struct hid_input *hi,
 	if (field->physical == HID_DG_STYLUS)
 		hi->application = HID_DG_STYLUS;
 
-	ret = hid_haptic_input_mapping(hdev, td->haptic, hi, field, usage, bit,
-				       max);
-	if (ret != 0)
-		return ret;
-
 	/* let hid-core decide for the others */
 	return 0;
 }
@@ -1954,9 +1945,6 @@ static int mt_input_configured(struct hid_device *hdev, struct hid_input *hi)
 	struct hid_report *report;
 	int ret;
 
-	if (td->is_haptic_touchpad && hid_haptic_connected_to_input(td->haptic, hi->input))
-		td->is_haptic_touchpad = !hid_haptic_input_configured(hdev, td->haptic, hi);
-
 	list_for_each_entry(report, &hi->reports, hidinput_list) {
 		rdata = mt_find_report_data(td, report);
 		if (!rdata) {
@@ -2125,11 +2113,7 @@ static int mt_probe(struct hid_device *hdev, const struct hid_device_id *id)
 		dev_err(&hdev->dev, "cannot allocate multitouch data\n");
 		return -ENOMEM;
 	}
-	td->haptic = devm_kzalloc_obj(&hdev->dev, *(td->haptic));
-	if (!td->haptic)
-		return -ENOMEM;
 
-	td->haptic->hdev = hdev;
 	td->hdev = hdev;
 	td->mtclass = *mtclass;
 	td->inputmode_value = MT_INPUTMODE_TOUCHSCREEN;
@@ -2198,9 +2182,6 @@ static int mt_probe(struct hid_device *hdev, const struct hid_device_id *id)
 
 	mt_set_modes(hdev, HID_LATENCY_NORMAL, TOUCHPAD_REPORT_ALL);
 
-	if (!td->is_haptic_touchpad)
-		devm_kfree(&hdev->dev, td->haptic);
-
 	return 0;
 }
 
diff --git a/drivers/hid/hid-plugin.c b/drivers/hid/hid-plugin.c
index 63e4afca4f3a..b2a382a03083 100644
--- a/drivers/hid/hid-plugin.c
+++ b/drivers/hid/hid-plugin.c
@@ -26,6 +26,9 @@
 #include "hid-plugin.h"
 
 static const char * const hid_plugin_mod_names[NR_HID_PLUGINS] = {
+#if IS_MODULE(CONFIG_HID_HAPTIC)
+	[HID_PLUGIN_HAPTIC] = "hid-haptic",
+#endif
 };
 
 static const struct hid_plugin __rcu *hid_plugins[NR_HID_PLUGINS];
diff --git a/include/linux/hid.h b/include/linux/hid.h
index f881f5631cfe..4ea9cb4b49f9 100644
--- a/include/linux/hid.h
+++ b/include/linux/hid.h
@@ -676,6 +676,12 @@ struct hid_ll_driver;
 enum hid_plugin_id {
 	HID_PLUGIN_DISABLED	= -1,
 
+#if IS_ENABLED(CONFIG_HID_HAPTIC)
+	HID_PLUGIN_HAPTIC,
+#else
+#define HID_PLUGIN_HAPTIC	HID_PLUGIN_DISABLED
+#endif
+
 	NR_HID_PLUGINS,
 };
 
@@ -765,7 +771,7 @@ struct hid_device {
 	struct hid_bpf bpf;						/* hid-bpf data */
 #endif /* CONFIG_HID_BPF */
 
-	struct hid_plugin_private *plugins[NR_HID_PLUGINS];
+	void *plugins[NR_HID_PLUGINS];
 };
 
 void hiddev_free(struct kref *ref);

-- 
2.55.0

