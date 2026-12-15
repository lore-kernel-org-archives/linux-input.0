Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358377;
	b=dp15MdyYe+dBlnf/3u5D1wgKdtaTqXk3Hn1LY44r0mOsVxV/ZAb02URTIsC8PTs3dJG3
	 WeMGb4wU937iF6Ztvv008tr/Toz7hjT3v/51lIRcHMe9+6YJ1CNB0UbAUjkqJqUE16cHl
	 3JydhEDfVZdpvtBbPWn8DpU6HDiAodH4fADkJo4U/G+IY3sU4YebuKeWSMILs4KBR33dE
	 MJwrcnM6BMZfHIA4754ly7QlOuOm9dff3TMnbUI2m9meiEmKCtpK4LEQC88tGPfHJ2GwM
	 ymtGdoer6Jr8sfLhXpuIWkDP343roUmjiS5TCSBjOHIJk89v0X30lLG1B68c9r4dxsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KMZiJeCp4tKMd6ZfaAh+CLkj7Wbl7NCbOQTOdu1c69A=;
	b=vmgcp0dZt4wN+bmK4oktASF14yvjimM/aHt4YvOzanF2GrXAcMy+RavN32enKIS1DNIr
	 NuEqrdY8HO0pWZZM69qGGqsjPfEKJw/rCIMSw5RC4nFQ2tRXR/SUs5c5YgNl9a/LMFFwt
	 zzdt1iyMeSX6Tl3VDgYNGCvjb+dP4wBREWi4APYkk3rlAszQfNhaw8J+nM4zjHjavz+Be
	 68kUwI8Qdb4TIUEbJaEdUWIuuks4dn0Z4gOq+p8E0aSTSpVuSkxXq1we1DQm6KXYJ2Pab
	 rYzDSWYAWnEAkTyxhsxlGfUAVlTEYD+8HtyunQdz0sfNtKxa+/CPCYVBxPeBvQl05kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i1skzM6U;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81831606A332
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 18:12:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81831606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i1skzM6U
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f9938cso1127504c88.1
        for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 10:12:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358376; x=1797963176; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KMZiJeCp4tKMd6ZfaAh+CLkj7Wbl7NCbOQTOdu1c69A=;
        b=i1skzM6UkNawMJXzL3vEUTFMK2UxB1vPoIMC4XhHhb75Ij/sejTuX+XzZdq73W6KZc
         jVZ9lgJzrKp0N1FJzuVi7+MYCI2Ia4rxtloNvlgJy2eu9KE0D0sZW0BJ+ARUO/7Pc3i/
         pH8XQHP63euJ3iK2ekBqaOl+xWUlh90g7FPkRm8LaJf0TeAqSIYVamj8A9GmaA37W8VV
         9UzzhJg2bP0ZHi3P+z9ou6EtqvF2Xnzy4kS85OoVKv6T+OL4FDNUdrI66AYLVKV23GAm
         dYqDmWKFkMDdBLY6H1L7W5WUQuLMPpi0fnUQrfcdbhukOccbjVWiHaMdLStR5FaJQ3hu
         eCpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358376; x=1797963176;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KMZiJeCp4tKMd6ZfaAh+CLkj7Wbl7NCbOQTOdu1c69A=;
        b=IOMKIq+X0sEV9HToJWsU6lN6u0pdMzBDR4Abg3lNF5puB0l5XeBfeDVnfE8p4+iesu
         RR56vEmNqh17HvagKUmFwOqWSXF4ZlpHm5KQEYfhY5gSbLIZYc7f770oG6p37fIz8aQD
         b45JVtov7FF7NYUTDOLXJiIV0CaVDbyH3R1FNJqalTLWBuCKhvuOQHHWP+NulgHfyvB0
         M4rEM00DW8SMnNEYlMsM7IV+g+ViVNj5yJ+EDbpjwwf9ARjuEDBft1aQz2NTVrJzVzkv
         9DXQHPqyGZ130CRq/RfdaXquIiU2D+T45GAeO+AelLu1ERNZxFy82t7w4JCQVFFQPZrU
         kSYQ==
X-Gm-Message-State: AB4q+uFvRN5H7YT9e19pO3LYd14yLCYDvdAkNpNHV5tq1rrUEa8/ys+Y
	iDviUjTDhK420T2rYWFmHtl04EGPgh8GLsWLYIpa2WWLVePgnVg2z/K5
X-Gm-Gg: AZFdTZfUbJK0jadRF712xaqYe8fWHaakJAQG3VRsYWGoQfLQUXpUep7yc5MzqCygQUc
	El2qH51fPal7WsAAEccUpmM6x9o6/5TxaInhgpTGH0Z1D7Lj5u0NkRwisak/Fbr8RjKc+Z0/LAO
	wthytXRyFZEzk36Jx/EUgS9oYFtiFgsxZIgsIkJVs3HHX8O2v9k0Qg9hldAikOqmy6k1NTYU+m0
	uOfMhKtqPHIPLnsLAd26sgeboXYtMVckZ0etBuAVz2yiCgiqW8BiVZLYMAQp169T7N11oNC1af1
	mD9k/HBEYaQgWj+14/FfgP7Empj360I8ZIfSuHGGv48ps1ZacTLCQXRgyQn7FoZkNNdUZrUYPSb
	GAKxFdT64EgQwE3dZLV/THxsDbtRwpLLVct2+M/W3H5gUpUHRGCB9r1H7NOQcJ/fZ3IQTZeiuuv
	kxduq3GqywWBgMcpDqojulfypMG8LNiid7JvVWFIhgvEg5yfNyiwOTb1FsEn1qnazS81N4ZadjL
	9NXPmHEcTDNHnj+1rKLV/OQ+RBGE+ZSEaOETvd8L5FDsdYsg+iPzVkuJwDayt14LcynjKNBJg3S
	h3IZswPLceEu2+Uz18re1grBdM+sTjsfJinBO5pUPu6qEeBEqW/8FJe3omhvR7olDzFVd7TgVJr
	ag7ol4vkiDELxvjKkHq1Sl7K1rtr0SQ==
X-Received: by 2002:a05:701a:cc10:20b0:1b6:1bbf:9474 with SMTP id a92af1059eb24-1b85b0156b2mr231873c88.25.1797358375641;
        Tue, 15 Dec 2026 10:12:55 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm5156393c88.3.2026.12.15.10.12.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:12:55 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com
Subject: [PATCH v4 3/9] HID: hid-msi: Keep RGB state in driver memory
Date: Tue, 15 Dec 2026 10:12:45 -0800
Message-ID: <20261215181251.742256-4-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215181251.742256-1-derekjohn.clark@gmail.com>
References: <20261215181251.742256-1-derekjohn.clark@gmail.com>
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

The RGB brightness handler ignores the value it is given. The frame
composer reads led_cdev->brightness 50 ms later in the work item. That
field belongs to the LED core, and led-core writes it without a lock the
driver holds: led_set_brightness_nosleep() updates it from a timer when
software blink is running. The frame sent to the MCU can carry a blink
value instead of the value that was requested. The LED core can also
hand over an unclamped value while stopping a software blink, so store
the minimum of the request and max_brightness.

Color has the same problem from the other side. claw_apply_monocolor()
and claw_apply_breathe() read subled_info[] with no lock at all, while
multi_intensity_store() writes those fields under led_cdev->led_access.

Keep a copy of both values in the driver. claw_led_brightness_set() now
stores the brightness it receives and queues the update whether or not
the interface is registered. The worker checks registration itself and
drops its write, so a value set before registration still reaches the
MCU once setup completes. claw_rgb_snapshot_color() copies
subled_info[] under led_access in the worker before a frame is composed.
claw_profile_event() records what the MCU reported in driver state
instead of writing core fields. claw_rgb_seed_led_state() publishes the
config read at probe to the LED class before the LED device is
registered, so brightness_show() and multi_intensity_show() still report
the device state.

claw_remove() drains the work item before the LED device is
unregistered. The worker now reads LED class state, so a work item still
running after the unregister would read a device that no longer exists
and keep writing to the MCU. Disable the work item while draining it:
an LED core callback can pass the registration check just before
teardown clears it, and a plain cancel would let that caller re-arm the
timer after the drain, leaving a pending work item in freed memory.

frame_lock may be taken under led_access, never the other way around.

Fixes: f27e2e3c80ed ("HID: hid-msi: Add RGB control interface")
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 81 +++++++++++++++++++++++++++++++------------
 1 file changed, 59 insertions(+), 22 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index e9fe843398a3..6fc0dd0bea79 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -364,6 +364,8 @@ struct claw_drvdata {
 	/* RGB Variables */
 	struct rgb_frame rgb_frames[CLAW_RGB_MAX_FRAMES];
 	enum claw_rgb_effect_index rgb_effect;
+	struct rgb_zone rgb_color;
+	u8 rgb_brightness;
 	struct led_classdev_mc led_mc;
 	struct delayed_work rgb_queue;
 	spinlock_t frame_lock; /* Lock for RGB state read/write */
@@ -453,10 +455,10 @@ static int claw_profile_event(struct claw_drvdata *drvdata, struct claw_command_
 				break;
 
 			drvdata->rgb_speed = frame->speed;
-			drvdata->led_mc.led_cdev.brightness = frame->brightness;
-			drvdata->led_mc.subled_info[0].intensity = frame->zone_data.zone[0].red;
-			drvdata->led_mc.subled_info[1].intensity = frame->zone_data.zone[0].green;
-			drvdata->led_mc.subled_info[2].intensity = frame->zone_data.zone[0].blue;
+			drvdata->rgb_brightness = frame->brightness;
+			drvdata->rgb_color.red = frame->zone_data.zone[0].red;
+			drvdata->rgb_color.green = frame->zone_data.zone[0].green;
+			drvdata->rgb_color.blue = frame->zone_data.zone[0].blue;
 		}
 
 		break;
@@ -1274,7 +1276,7 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata)
 
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
 		report.speed = drvdata->rgb_speed;
-		report.brightness = drvdata->led_mc.led_cdev.brightness;
+		report.brightness = drvdata->rgb_brightness;
 	}
 
 	guard(mutex)(&drvdata->rom_mutex);
@@ -1331,11 +1333,9 @@ static int claw_apply_disabled(struct claw_drvdata *drvdata)
 /* Apply solid effect (1 frame, all zones same color) */
 static int claw_apply_monocolor(struct claw_drvdata *drvdata)
 {
-	struct mc_subled *subleds = drvdata->led_mc.subled_info;
-	struct rgb_zone zone = { subleds[0].intensity, subleds[1].intensity,
-				 subleds[2].intensity };
-
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+		struct rgb_zone zone = drvdata->rgb_color;
+
 		drvdata->rgb_frame_count = 1;
 		claw_frame_fill_solid(&drvdata->rgb_frames[0], zone);
 	}
@@ -1346,12 +1346,11 @@ static int claw_apply_monocolor(struct claw_drvdata *drvdata)
 /* Apply breathe effect (2 frames: color -> off) */
 static int claw_apply_breathe(struct claw_drvdata *drvdata)
 {
-	struct mc_subled *subleds = drvdata->led_mc.subled_info;
-	struct rgb_zone zone = { subleds[0].intensity, subleds[1].intensity,
-				 subleds[2].intensity };
 	static const struct rgb_zone off = { 0, 0, 0 };
 
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+		struct rgb_zone zone = drvdata->rgb_color;
+
 		drvdata->rgb_frame_count = 2;
 		claw_frame_fill_solid(&drvdata->rgb_frames[0], zone);
 		claw_frame_fill_solid(&drvdata->rgb_frames[1], off);
@@ -1443,12 +1442,30 @@ static int claw_apply_frostfire(struct claw_drvdata *drvdata)
 	return claw_write_rgb_state(drvdata);
 }
 
+/* multi_intensity_store() writes subled_info under led_access */
+static void claw_rgb_snapshot_color(struct claw_drvdata *drvdata)
+{
+	struct led_classdev *led_cdev = &drvdata->led_mc.led_cdev;
+	struct mc_subled *subleds = drvdata->led_mc.subled_info;
+	struct rgb_zone color;
+
+	guard(mutex)(&led_cdev->led_access);
+	color.red = subleds[0].intensity;
+	color.green = subleds[1].intensity;
+	color.blue = subleds[2].intensity;
+
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+		drvdata->rgb_color = color;
+}
+
 /* Apply current state to device */
 static int claw_apply_rgb_state(struct claw_drvdata *drvdata)
 {
 	enum claw_rgb_effect_index effect;
 	bool enabled;
 
+	claw_rgb_snapshot_color(drvdata);
+
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
 		enabled = drvdata->rgb_enabled;
 		effect = drvdata->rgb_effect;
@@ -1679,17 +1696,20 @@ static ssize_t speed_range_show(struct device *dev,
 static DEVICE_ATTR_RO(speed_range);
 
 static void claw_led_brightness_set(struct led_classdev *led_cdev,
-				    enum led_brightness _brightness)
+				    enum led_brightness brightness)
 {
 	struct led_classdev_mc *led_mc = container_of(led_cdev, struct led_classdev_mc, led_cdev);
 	struct claw_drvdata *drvdata = container_of(led_mc, struct claw_drvdata, led_mc);
 
-	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
-		if (!smp_load_acquire(&drvdata->rgb_registered))
-			return;
-	}
+	/* LED core blink teardown hands over an unclamped value */
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+		drvdata->rgb_brightness = min_t(unsigned int, brightness,
+						led_cdev->max_brightness);
 
+	/* Queue whether or not the interface is registered. The worker
+	 * drops its own write before registration, but a value set while
+	 * unregistered must still reach the MCU once setup registers it.
+	 */
 	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
 }
 
@@ -1722,6 +1742,19 @@ static struct mc_subled claw_rgb_subled_info[] = {
 	},
 };
 
+/* So brightness and multi_intensity report the MCU state at registration */
+static void claw_rgb_seed_led_state(struct claw_drvdata *drvdata)
+{
+	struct mc_subled *subleds = drvdata->led_mc.subled_info;
+
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+		drvdata->led_mc.led_cdev.brightness = drvdata->rgb_brightness;
+		subleds[0].intensity = drvdata->rgb_color.red;
+		subleds[1].intensity = drvdata->rgb_color.green;
+		subleds[2].intensity = drvdata->rgb_color.blue;
+	}
+}
+
 static void cfg_setup_fn(struct work_struct *work)
 {
 	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
@@ -1775,6 +1808,8 @@ static void cfg_setup_fn(struct work_struct *work)
 		rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
 
 	if (!rgb_registered && rgb_ready) {
+		claw_rgb_seed_led_state(drvdata);
+
 		ret = led_classdev_multicolor_register(&drvdata->hdev->dev,
 						       &drvdata->led_mc);
 		if (ret) {
@@ -1870,7 +1905,7 @@ static int claw_probe(struct hid_device *hdev, u8 ep)
 
 	/* Device is hardwired and name is guaranteed to be unique */
 	drvdata->led_mc.led_cdev.name = "msi_claw:rgb:joystick_rings";
-	drvdata->led_mc.led_cdev.brightness = 0x50;
+	drvdata->rgb_brightness = 0x50;
 	drvdata->led_mc.led_cdev.max_brightness = 0x64;
 	drvdata->led_mc.led_cdev.color = LED_COLOR_ID_RGB;
 	drvdata->led_mc.led_cdev.brightness_set = claw_led_brightness_set;
@@ -1972,11 +2007,13 @@ static void claw_remove(struct hid_device *hdev)
 	if (gp_registered)
 		device_remove_group(&hdev->dev, &claw_gamepad_attr_group);
 
-	if (rgb_registered) {
+	if (rgb_registered)
 		device_remove_group(drvdata->led_mc.led_cdev.dev, &claw_rgb_attr_group);
+
+	disable_delayed_work_sync(&drvdata->rgb_queue);
+
+	if (rgb_registered)
 		led_classdev_multicolor_unregister(&drvdata->led_mc);
-	}
-	cancel_delayed_work_sync(&drvdata->rgb_queue);
 
 	hid_hw_close(hdev);
 }
-- 
2.56.1

