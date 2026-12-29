Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798572719;
	b=eHXVBlrGuJ8TsnYls2brX7d+/On67Ns1dyBtsvl6cWVInc5oyhyZcgLbJrs55vjBOaff
	 XfXli/9/mYZ3ERk57DW97WH+zlUtd4Z2elIIwlgPjL19kUEA4FjDAXDHY6zHXfbsg6Axg
	 esPH9lWWc3HIwFUTJ9BP16/bA8tUh102wkx8YWM0MJR7GT6YxOswUiJSHKEtfKRTJluhY
	 3M1h4eSbpgcB+QesOaYYS1c4XCo5LK5lBH9XKusLZ3FF3FNk8H/csbSeDVskVhRUO6gUu
	 wlDXZpJI5QJ/rSTc+tbP5VwqesbGsAcvHaxfcBIhSkugADSvNmnvMxRuqkQtmd287qQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572719;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Srk/mO1WHm1LyyVWQAvsElTfr6k0pOYr5mCd4va8xls=;
	b=T1Q9FJCIPgGo3/Ag3lGljBGEC1nZrF/dvmBTA6T+QLmxqAA9Y2YQwpjv1OOc6pMNsvqD
	 wFPTHVAVO6bt1AjdWwXhnHupGbauVWYyF4/pXkvJWv+UFggio4zhX7huUJZrnNhCoTVTD
	 X+Z7uoYZ80P7Zrz7o/rKKPvMMLCH9bWrsj9PMj1PhZVVXqlNTTCyVfDsBMVRskf06XGNd
	 oXUkGS2rBBKR57WLkheTCfFFzdZ0vx1Q4qDmVBzYG8CKQsxnhPoCflwatTPBZl0Xjgpul
	 ihSkBP1qOkWrjUl7gOEQHwe9E8jstIRwx7wGpJ5ESHktrGbGMXLY77cu3IEilhTh/7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lIBccSCT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A68606A31F;
	Tue, 29 Dec 2026 19:31:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lIBccSCT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798572718;
	b=BkD4swwLzRoTWc3uG7CaQSL/jnnUGgnigx/3C0n9ESpiWmqP9pQtZEhe7u+JcKaSfLCV
	 D8Ms73KTC3QdsuHVvy8xXxo8npeovxpdPR5NqS8HFNjyvEsgxJYr3TKuksY1kgS4UfC14
	 Lajh+RNZT0GOf9AokHxbhTjWiClOFXL2GDwkDEA/0DuSB7wmK8jnWlH1eIWUseVhbyoLC
	 kClDgX5618hWMY/pqSJn2CzStXUxU7l6c2zm/I3K2XAxiiyCc3/BDUmN9+Xvd5kGxpQ9G
	 +uRamzMrPps0M0tVkGTcTgjPrx7gs1Ee2EzuXz/tg0eHRpjilfyKh0cylwx0yWYk/Dg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798572718;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Srk/mO1WHm1LyyVWQAvsElTfr6k0pOYr5mCd4va8xls=;
	b=h3oXed6IWsTUJsZyEmXi339kMthvG0dmhK9mvEq6f8wbRMksVmW4mmUdaEMfxFGzAY2c
	 QFVwCRNCFtBnyvBAgX4bbVscXXFFfq/qhUji9wMl8EsTNA4S2V00y032nOsEwWzWgRHry
	 DiAxEuNiFgmBhyfH9ODPeQOuB+coGa3nT8TEDLujMsRlu0qdrUsXVn++xjwvMLh6asagu
	 NIDBw/4VSDfbxawjwOc2zurwKxUXh6iUsmSNFRg4OEqm7n+3pMZLflf0V1dIzbEwz6ZmE
	 te4aAYoxrj78ZXVyaDumV1Ah7ajinCkUbhapVvy7jobU9paoeWvqARAKRRU/x5EPeRg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D383A1F000DA;
	Tue, 29 Dec 2026 19:31:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798572718;
	bh=Srk/mO1WHm1LyyVWQAvsElTfr6k0pOYr5mCd4va8xls=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=lIBccSCTfZPNK/h0+gy4CFB3+cYkzzdHlQdosRA2/yxcXFI5S8GJo3AndGnyuh1gL
	 xWnldaAWRCDfYEBr5clGAydOLBNfjS/qLI1XrjeX+YFfLGkvgq8VrvMhyCZOzevcW7
	 d/8bDTdrpthLeJhbST9srZucnUdraGK+JVOTV5gqX+3qOoCQMNXAzUD3SbgEV3dauv
	 1j5FsCE7wm33YP1l/VimiWbF1B1HLmMFm+5q2q+VDV0yZwOGwH6q0G6bgdw4r3NKi1
	 whfMJ9UcgGenrd1TLbReW5ymfoGnmcOl5hKBdV6yt3WLYa+U9Au68nJkuZNVeXBkeF
	 YhJp3ccGWitLg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3228A5887C;
	Tue, 29 Dec 2026 19:31:57 +0000 (UTC)
From: =?utf-8?q?Umut_=C3=87a=C4=9Fan_DEM=C4=B0RER_via_B4_Relay?= <devnull+umutcagand.protonmail.com@kernel.org>
Date: Tue, 29 Dec 2026 22:31:42 +0300
Subject: [PATCH] HID: msi: Add battery level of the FORGE GK600 TKL
 WIRELESS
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
Message-Id: <20261229-hid-msi-gk600-battery-v1-1-1216f231c368@protonmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yWMQQrCMBAAvxL23IU01Ur6Felhk67tKo2SjaKU/
 l2ixxmG2UA5CysMZoPML1G5JxhM2xiIC6WZUSYYDDjr+tY5j4tMuKrgfOutxUClcP7gMXZ88J5
 OHbXQGHhkvsj79z2Pf9ZnuHIsdVaLQMoYMqW4VLWSFs6w71/Ck+mgkgAAAA==
X-Change-ID: 20261229-hid-msi-gk600-battery-5c3e499a73a1
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Umut_=C3=87a=C4=9Fan_DEM=C4=B0RER?= <umutcagand@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798572703; l=13282;
 i=umutcagand@protonmail.com; s=lkml; h=from:subject:message-id;
 bh=WirUIn0cRc+JQKifCT5AwLUbjPjDHp3Y5n2+k2V1K2c=;
 b=R1vpg94vQTgi6DFm0GGeI/3+7bFisbDOuSrddhyHSfOEPvErCZV2hzfMC8tlGuwjsTlZda6yk
 hKaUAhqB/f4CNk3+LxfrgK4KC2CyUp4yHzHNhoufkw9O3bSkFXy/mND
X-Developer-Key: i=umutcagand@protonmail.com; a=ed25519;
 pk=0UKI+lKVbovo4Wc1+LUkvF7w0O3KnnDuLGOdwM9gLbI=
X-Endpoint-Received: by B4 Relay for umutcagand@protonmail.com/lkml with
 auth_id=2047
X-Original-From: =?utf-8?q?Umut_=C3=87a=C4=9Fan_DEM=C4=B0RER?= <umutcagand@protonmail.com>
Reply-To: umutcagand@protonmail.com
Content-Transfer-Encoding: 8bit

From: Umut Çağan DEMİRER <umutcagand@protonmail.com>

The 2.4 GHz receiver (0db0:8a8f) of the MSI FORGE GK600 TKL WIRELESS
keyboard only tells the battery level when asked: the output report
"20 01 00 .. <checksum>" on the interface with usage page 0xff60 is
answered by an input report with the same first three bytes, followed by
the level in percent, or 0 while the keyboard is offline. It does not
tell whether the keyboard is charging, so the battery is always reported
as discharging, the default of hid-input.

Map that byte to a battery usage, so that hid-input creates the power
supply, and send the request once a minute. Keep the last level for half
an hour while the keyboard is offline, as it goes to sleep after a few
minutes, then report the battery as not present.

Keep hid-input from querying the level with GET_REPORT, and report the
battery as not present until the first reply. Otherwise UPower, which
reads the level as soon as the battery appears, ignored the battery.

Programs that have the hidraw node of this interface open also see the
replies to the driver's requests.

Two of the receiver's interfaces have the endpoint addresses by which
the driver recognizes the Claw, so keep the Claw code away from them.

The request was documented by the BatteryHub and HaloBattery projects.

The code and this changelog were written by an AI coding assistant,
Claude Opus 5.6. The submitter asked it for battery reporting in the
kernel that builds on what similar drivers do, and to address findings
of AI reviews.

Link: https://github.com/HeyOkay/HaloBattery/pull/790
Signed-off-by: Umut Çağan DEMİRER <umutcagand@protonmail.com>
---
Tested with a FORGE GK600 TKL WIRELESS (keyboard firmware 1.22, receiver
bcdDevice 1.38) on 7.5-rc0, with earlier revisions of hid-msi built as
an external module: the level shows up in UPower and KDE and is updated,
the keyboard works, also after replugging the receiver and after s2idle,
and polling works with USB autosuspend enabled.

Tested this revision in a VM with KASAN, lockdep and debug objects. With
the real receiver passed through: nothing is reported before the first
reply, then the level. With one emulated by dummy_hcd and f_hid: first
read before any reply, level updates, other and out of range replies,
going offline and coming back, device suspend (pm_test), autosuspend,
replugging and unbind/bind. The offline and suspend cases ran with
shorter poll and expiry times. hid-msi.o also builds with
CONFIG_HID_BATTERY_STRENGTH disabled.

Not tested on MSI Claw devices, which I do not have.
---
 drivers/hid/Kconfig     |   6 +-
 drivers/hid/hid-ids.h   |   1 +
 drivers/hid/hid-input.c |   2 +
 drivers/hid/hid-msi.c   | 181 +++++++++++++++++++++++++++++++++++++++++++++++-
 4 files changed, 186 insertions(+), 4 deletions(-)

diff --git a/drivers/hid/Kconfig b/drivers/hid/Kconfig
index 7c4c47afb..777983f5e 100644
--- a/drivers/hid/Kconfig
+++ b/drivers/hid/Kconfig
@@ -499,13 +499,15 @@ config HID_GT683R
 	  - MSI GT683R
 
 config HID_MSI
-	tristate "MSI Claw Gamepad Support"
+	tristate "MSI Claw gamepad and wireless keyboard support"
 	depends on USB_HID
 	select NEW_LEDS
 	select LEDS_CLASS
 	select LEDS_CLASS_MULTICOLOR
 	help
-	Support for the MSI Claw RGB and controller configuration
+	Support for the MSI Claw RGB and controller configuration, and for the
+	battery level of the MSI FORGE GK600 TKL WIRELESS keyboard. The latter
+	needs HID_BATTERY_STRENGTH.
 
 	Say Y here to include configuration interface support for the MSI Claw Line
 	of Handheld Console Controllers. Say M here to compile this driver as a
diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 2131f8922..f72be309e 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -1124,6 +1124,7 @@
 #define USB_DEVICE_ID_MSI_CLAW_DINPUT	0x1902
 #define USB_DEVICE_ID_MSI_CLAW_DESKTOP	0x1903
 #define USB_DEVICE_ID_MSI_CLAW_BIOS	0x1904
+#define USB_DEVICE_ID_MSI_GK600_RECEIVER	0x8a8f
 
 #define USB_VENDOR_ID_NATIONAL_SEMICONDUCTOR 0x0400
 #define USB_DEVICE_ID_N_S_HARMONY	0xc359
diff --git a/drivers/hid/hid-input.c b/drivers/hid/hid-input.c
index 20d4cd8a6..95e7e6aec 100644
--- a/drivers/hid/hid-input.c
+++ b/drivers/hid/hid-input.c
@@ -392,6 +392,8 @@ static const struct hid_device_id hid_battery_quirks[] = {
 	{ HID_BLUETOOTH_DEVICE(USB_VENDOR_ID_LOGITECH,
 		USB_DEVICE_ID_LOGITECH_DINOVO_EDGE_KBD),
 	  HID_BATTERY_QUIRK_IGNORE },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_MSI_2, USB_DEVICE_ID_MSI_GK600_RECEIVER),
+	  HID_BATTERY_QUIRK_AVOID_QUERY | HID_BATTERY_QUIRK_DYNAMIC },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_UGEE, USB_DEVICE_ID_UGEE_XPPEN_TABLET_DECO_L),
 	  HID_BATTERY_QUIRK_AVOID_QUERY },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_UGEE, USB_DEVICE_ID_UGEE_XPPEN_TABLET_DECO_PRO_MW),
diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index 23d731f70..a6f6ce4a5 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-or-later
 /*
- *  HID driver for MSI Claw Handheld PC gamepads.
+ *  HID driver for MSI Claw Handheld PC gamepads and MSI keyboards.
  *
  *  Provides configuration support for the MSI Claw series of handheld PC
  *  gamepads. Multiple iterations of the device firmware has led to some
@@ -21,12 +21,14 @@
 #include <linux/delay.h>
 #include <linux/device.h>
 #include <linux/hid.h>
+#include <linux/jiffies.h>
 #include <linux/kobject.h>
 #include <linux/led-class-multicolor.h>
 #include <linux/leds.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/pm.h>
+#include <linux/power_supply.h>
 #include <linux/spinlock.h>
 #include <linux/sysfs.h>
 #include <linux/types.h>
@@ -374,6 +376,12 @@ struct claw_drvdata {
 	u16 rgb_addr;
 };
 
+/* The endpoint addresses of the receiver overlap with those of the Claw. */
+static bool is_gk600(struct hid_device *hdev)
+{
+	return hdev->product == USB_DEVICE_ID_MSI_GK600_RECEIVER;
+}
+
 static int get_endpoint_address(struct hid_device *hdev)
 {
 	struct usb_host_endpoint *ep;
@@ -550,11 +558,160 @@ static int claw_raw_event(struct claw_drvdata *drvdata, struct hid_report *repor
 	return ret;
 }
 
+/* MSI FORGE GK600 TKL WIRELESS: battery level through the 2.4 GHz receiver */
+
+#define GK600_VENDOR_USAGE		0xff600061
+#define GK600_BATTERY_INTERVAL		(60 * HZ)
+#define GK600_BATTERY_EXPIRY		(30 * 60 * HZ)
+
+/* Report ID 0, command, padding and checksum. The reply is 20 01 00 <percent>. */
+static const u8 gk600_battery_request[] = { 0x00, 0x20, 0x01, 0x00, [32] = 0x21 };
+
+struct gk600_drvdata {
+	struct hid_device *hdev;
+	struct delayed_work battery_work;
+	unsigned long last_level; /* jiffies */
+	u8 *request;
+};
+
+static struct hid_battery *gk600_get_battery(struct hid_device *hdev)
+{
+#ifdef CONFIG_HID_BATTERY_STRENGTH
+	return hid_get_battery(hdev);
+#else
+	return NULL;
+#endif
+}
+
+static void gk600_battery_work_fn(struct work_struct *work)
+{
+	struct gk600_drvdata *drvdata = container_of(work, struct gk600_drvdata,
+						     battery_work.work);
+	struct hid_device *hdev = drvdata->hdev;
+	int ret;
+
+	/* The receiver may be runtime suspended. */
+	ret = hid_hw_power(hdev, PM_HINT_FULLON);
+	if (!ret) {
+		ret = hid_hw_output_report(hdev, drvdata->request,
+					   sizeof(gk600_battery_request));
+		hid_hw_power(hdev, PM_HINT_NORMAL);
+	}
+	if (ret < 0)
+		hid_dbg(hdev, "Failed to request the battery level: %d\n", ret);
+
+	queue_delayed_work(system_freezable_power_efficient_wq, &drvdata->battery_work,
+			   GK600_BATTERY_INTERVAL);
+}
+
+/*
+ * The vendor interface has no input device, so hid-input creates the battery but
+ * never processes its reports. Update the battery here.
+ */
+static int gk600_raw_event(struct hid_device *hdev, u8 *data, int size)
+{
+	struct gk600_drvdata *drvdata = hid_get_drvdata(hdev);
+	struct hid_battery *bat = gk600_get_battery(hdev);
+
+	if (!bat || size < 4 || memcmp(data, &gk600_battery_request[1], 3) ||
+	    data[3] > 100)
+		return 0;
+
+	/* The keyboard is offline. It may just be asleep, so keep the level for a while. */
+	if (!data[3]) {
+		if (bat->present &&
+		    time_after(jiffies, drvdata->last_level + GK600_BATTERY_EXPIRY)) {
+			bat->present = false;
+			power_supply_changed(bat->ps);
+		}
+		return 0;
+	}
+
+	drvdata->last_level = jiffies;
+	bat->present = true;
+	bat->capacity = data[3];
+	bat->status = HID_BATTERY_REPORTED;
+	power_supply_changed(bat->ps);
+
+	return 0;
+}
+
+static int gk600_probe(struct hid_device *hdev)
+{
+	unsigned int connect_mask = HID_CONNECT_DEFAULT;
+	struct gk600_drvdata *drvdata;
+	int ret;
+
+	drvdata = devm_kzalloc_obj(&hdev->dev, *drvdata);
+	if (!drvdata)
+		return -ENOMEM;
+
+	drvdata->request = devm_kmemdup(&hdev->dev, gk600_battery_request,
+					sizeof(gk600_battery_request), GFP_KERNEL);
+	if (!drvdata->request)
+		return -ENOMEM;
+
+	drvdata->hdev = hdev;
+	INIT_DELAYED_WORK(&drvdata->battery_work, gk600_battery_work_fn);
+	hid_set_drvdata(hdev, drvdata);
+
+	ret = hid_parse(hdev);
+	if (ret)
+		return ret;
+
+	/* Let hid-input look at the vendor collection, see msi_input_mapping() */
+	if (hdev->collection[0].usage == GK600_VENDOR_USAGE)
+		connect_mask |= HID_CONNECT_HIDINPUT_FORCE;
+
+	hdev->quirks |= HID_QUIRK_INPUT_PER_APP;
+	ret = hid_hw_start(hdev, connect_mask);
+	if (ret || !gk600_get_battery(hdev))
+		return ret;
+
+	ret = hid_hw_open(hdev);
+	if (ret) {
+		hid_hw_stop(hdev);
+		return ret;
+	}
+
+	queue_delayed_work(system_freezable_power_efficient_wq, &drvdata->battery_work, HZ);
+	return 0;
+}
+
+static void gk600_remove(struct hid_device *hdev)
+{
+	struct gk600_drvdata *drvdata = hid_get_drvdata(hdev);
+
+	if (gk600_get_battery(hdev)) {
+		cancel_delayed_work_sync(&drvdata->battery_work);
+		hid_hw_close(hdev);
+	}
+	hid_hw_stop(hdev);
+}
+
+static int msi_input_mapping(struct hid_device *hdev, struct hid_input *hi,
+			     struct hid_field *field, struct hid_usage *usage,
+			     unsigned long **bit, int *max)
+{
+	if (!is_gk600(hdev) || field->application != GK600_VENDOR_USAGE)
+		return 0;
+
+	/* hid-input creates the battery from this usage. */
+	if (field->report_type != HID_INPUT_REPORT || usage->usage_index != 3)
+		return -1;
+
+	usage->hid = HID_BAT_ABSOLUTESTATEOFCHARGE;
+	return 0;
+}
+
 static int msi_raw_event(struct hid_device *hdev, struct hid_report *report,
 			 u8 *data, int size)
 {
 	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
 
+	if (is_gk600(hdev))
+		return gk600_raw_event(hdev, data, size);
+
 	if (!drvdata || (drvdata->ep != CLAW_XINPUT_CFG_INTF_IN &&
 			 drvdata->ep != CLAW_DINPUT_CFG_INTF_IN))
 		return 0;
@@ -1893,6 +2050,13 @@ static int msi_probe(struct hid_device *hdev, const struct hid_device_id *id)
 		goto err_probe;
 	}
 
+	if (is_gk600(hdev)) {
+		ret = gk600_probe(hdev);
+		if (ret)
+			goto err_probe;
+		return 0;
+	}
+
 	ret = hid_parse(hdev);
 	if (ret)
 		goto err_probe;
@@ -1963,6 +2127,11 @@ static void msi_remove(struct hid_device *hdev)
 	int ret;
 	u8 ep;
 
+	if (is_gk600(hdev)) {
+		gk600_remove(hdev);
+		return;
+	}
+
 	/* Safe assumption. SET_INTERFACE ioctl can't be used while driver is bound */
 	ret = get_endpoint_address(hdev);
 	if (ret <= 0)
@@ -1993,6 +2162,9 @@ static int msi_resume(struct hid_device *hdev)
 	int ret;
 	u8 ep;
 
+	if (is_gk600(hdev))
+		return 0;
+
 	/* Safe assumption. SET_INTERFACE ioctl can't be used while driver is bound */
 	ret = get_endpoint_address(hdev);
 	if (ret <= 0)
@@ -2024,6 +2196,9 @@ static int msi_suspend(struct hid_device *hdev, pm_message_t msg)
 	int ret;
 	u8 ep;
 
+	if (is_gk600(hdev))
+		return 0;
+
 	/* Safe assumption. SET_INTERFACE ioctl can't be used while driver is bound */
 	ret = get_endpoint_address(hdev);
 	if (ret <= 0)
@@ -2041,6 +2216,7 @@ static const struct hid_device_id msi_devices[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_MSI_2, USB_DEVICE_ID_MSI_CLAW_DINPUT) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_MSI_2, USB_DEVICE_ID_MSI_CLAW_DESKTOP) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_MSI_2, USB_DEVICE_ID_MSI_CLAW_BIOS) },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_MSI_2, USB_DEVICE_ID_MSI_GK600_RECEIVER) },
 	{ }
 };
 MODULE_DEVICE_TABLE(hid, msi_devices);
@@ -2048,6 +2224,7 @@ MODULE_DEVICE_TABLE(hid, msi_devices);
 static struct hid_driver msi_driver = {
 	.name		= "hid-msi",
 	.id_table	= msi_devices,
+	.input_mapping	= msi_input_mapping,
 	.raw_event	= msi_raw_event,
 	.probe		= msi_probe,
 	.remove		= msi_remove,
@@ -2060,4 +2237,4 @@ MODULE_LICENSE("GPL");
 MODULE_AUTHOR("Denis Benato <denis.benato@linux.dev>");
 MODULE_AUTHOR("Zhouwang Huang <honjow311@gmail.com>");
 MODULE_AUTHOR("Derek J. Clark <derekjohn.clark@gmail.com>");
-MODULE_DESCRIPTION("HID driver for MSI Claw Handheld PC gamepads");
+MODULE_DESCRIPTION("HID driver for MSI Claw Handheld PC gamepads and MSI keyboards");

---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
change-id: 20261229-hid-msi-gk600-battery-5c3e499a73a1

Best regards,
--  
Umut Çağan DEMİRER <umutcagand@protonmail.com>


