Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861856;
	b=SBNEMAjihnzpBAnXFzrKZyyY9SCCfTW3Lt5gVZyUyPM8IiDmazSK6Fqr4fNhGQG/bqfq
	 ZY6ukMkSy6YLFwJUCFynFBdKh15iDvVXXGjpxKbOHbuW24bkOmIJVKAu290XIVCF/j6Nd
	 qc8wYsBvr+l9SZZbDPsVEVWgudxK7kJnn+p5RyUJapxMUAO8shOF/XsXCRhRnY1fCKyuD
	 tnM7DJKigVbVs3z+QN/R/nR6tIE4E7ahD4R7DgF/RX+t9HZeuQLZ1kBSgUM0JZiB1CBuQ
	 Q2X+wbQunFCtgyb/4SZVXvMXV77SqZ/dLW23XuPYAictOB09D4f8D8+Fs6zYuD+8g7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KpYZ2FUUXIvl62wKID/s+B5O5I7Wnc7wVxrj8h8MvPw=;
	b=101jO6AtLDsnw7oDDj8lwAuPIN5n8PmTPe+AIAGYzQYGNNG56FPSRslwLu0hNWTLwMNF
	 S2rhh1MYcmkbNs3g5h01xjZnm6tRghtI1KpX6iC5kQv6k2PuT4y5MO+GpfQIQC1yJfFNB
	 p2lHjAiYkEhidEVpDCz2+dGbfhaZKGTB03gOG/MXJTlrjddkFwUcp7/912/RKc+KelRmQ
	 Q/ISfRFtm2Lf0TumAdzRmAebbjOFGXNWaDstOUoKZ9+v/V1SdjBQRjoYpQYx37mOKN8Eo
	 k8pvv6oVLPWDS92JazVpfP9tlRH+G1+4NGDJEabIRJtH83c+lEqdK7Zh/kL0lNFlV4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V1+HxSzg;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ACA6606A327
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 00:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ACA6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V1+HxSzg
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3874cf7625cso79710eec.0
        for <linux-input@vger.kernel.org>; Wed, 09 Dec 2026 16:17:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861854; x=1797466654; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KpYZ2FUUXIvl62wKID/s+B5O5I7Wnc7wVxrj8h8MvPw=;
        b=V1+HxSzg8QZN7zhI/AjsWhCHZPqsUb8TCBizxdp4W3GCQ2UTWoPIfr1zHZ36IpnTgx
         HNSTHn5pjEOUTKNCd9T4GZT8o4GjRztUO6tiugZhGbwwR2/pmb0YHBFDgKxtRq21ha/o
         WJDSjbX/yVnpC/OFIoum/Mi1AF1RwzGuMCvEpAWWm5lyD7kwyZbePDMZULPHKavIlcSd
         3F1uwKEZhndcgcTseU+C7piCWMvmPPJiPBm9byXCnxu+U/GYGaxIxEh1LTtsUdeY5qUL
         sjokEy+4vH3Z1IIr9csFg52jruMl0O1L86E9eoHtEA/oQoQBmpEdXs8xGNHsO6tAScll
         +H/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861854; x=1797466654;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KpYZ2FUUXIvl62wKID/s+B5O5I7Wnc7wVxrj8h8MvPw=;
        b=2EX5uU8VdUzBzdg6krvmVbwtBEPxnOxqAk97E75VNnG/Eyau3M2PHbUO7lAqodA4+z
         hJOmcQV0ITG6vKfqY9LkiUHosZ2Wb4fr/RY3TmMycGFVvLFZa2r/Iigb8iRbbN8c1bSW
         MbxnhBmD57LWeYducZckIUJJCL3LNvif0HfxaZTsAZyraa4UXSyZADoc7ygPl7S3jAjy
         gWO+pVwnUGHtd0Vpes2f6WVXj1OcddIImSrTQ6vx7T4NQZSaVFxBlBd3eruRkXW8f0KL
         BVejvTVlJupFzeuOUPB2r2Tt50WSmPQRQ9kMyJguuxvKOYjP/Zc3iIAYjYPu8lwkCWaM
         HWhQ==
X-Gm-Message-State: AB4q+uHwi1X9rm1J1RAvaW7XY2j0v1rNjzSbx/VWMBxeuHUnxNL6tryn
	6qZmkJpNRWb/8oruuB+BkKjoxgSZTa4xcVwii5mVAhZYtBIC0AGRyHVV
X-Gm-Gg: AZFdTZcL956qilxO2fDwsZFRdddDteYnAuTUhfgwFlfDBbEA9A2XWqmfMcBsnUCLfPF
	eB6KhfvArgKnOnT+Zec5fo3iGUnLWkfozKmZGzBoCLfgNEnX0KvSgnH6t+xOC6YFveFp4zsU/+Q
	i13/8SGdwMKV3HDPL4OJINLxAIDp61B7KO+5o+qTEYYlEuk/QNoc5T8liofDffK8jsjoEB6xMNW
	pO7fnlGgHgqpdTiZPhKr/NNDgtQUVJ4vZG6IDEUaYkxLl5tA9FOAnkra7xRsYsnrT/b6J1lEhrw
	EmpACbJBRjdyJtOj5HyFV550We/KMxQTF3Ox1puU0lcHcpyyHDC1tiFJI4YeM9lgF1IR1hs9g4E
	jaLpUt7MvakbBv7G066xm41PIekG8R1E/Ul/ePStsH1y3HNSriy4uzOigrsbUja7gPZULNw3dvO
	PVQY//K5gnxQIjX7+EmZrllHAspfzC37WW71CrSXr4t3H2lq/vLh9u6eTQ4Ifa1hyQr2nay2ZtR
	+5Bsg6GALKNBAXTTxxU/r/rkctg4plZO1UkGRO9Y2w7tUnP/8QNfOoVfY6ec2uAFwLUH2t+NTL7
	Vt3/NH7upvX4bMEDakJ5x+02zzTJOC66ZXX1omiOsLLFYWJfaTmNbLILPLOpZB1a5U9SfRccIWt
	fEtFB7VVhT4PAPHlxrtGJ9KaPgraoUw==
X-Received: by 2002:a05:7301:180b:b0:385:1e1c:9ab5 with SMTP id 5a478bee46e88-389bc57f26bmr3918203eec.20.1796861854153;
        Wed, 09 Dec 2026 16:17:34 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befeb416sm15328572eec.29.2026.12.09.16.17.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:17:33 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com
Subject: [PATCH v2 4/9] HID: hid-msi: Keep RGB state in driver memory
Date: Wed,  9 Dec 2026 16:17:23 -0800
Message-ID: <12a868a547c05c9c946be0b37b10fbdb19ceeb85.1796595081.git.derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796595081.git.derekjohn.clark@gmail.com>
References: <cover.1796595081.git.derekjohn.clark@gmail.com>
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
value instead of the value that was requested.

Color has the same problem from the other side. claw_apply_monocolor()
and claw_apply_breathe() read subled_info[] under frame_lock, while
multi_intensity_store() writes those fields under led_cdev->led_access.

Keep a copy of both values in the driver. claw_led_brightness_set() now
stores the brightness it receives. claw_rgb_snapshot_color() copies
subled_info[] under led_access in the worker before a frame is composed.
claw_profile_event() records what the MCU reported in driver state
instead of writing core fields. claw_rgb_seed_led_state() publishes the
config read at probe to the LED class before the LED device is
registered, so brightness_show() and multi_intensity_show() still report
the device state.

claw_remove() stops the work item before the LED device is unregistered.
The worker now reads LED class state, so a work item still running after
the unregister would read a device that no longer exists and keep
writing to the MCU.

frame_lock may be taken under led_access, never the other way around.

Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 71 ++++++++++++++++++++++++++++++++-----------
 1 file changed, 54 insertions(+), 17 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index 4836d4e6490c..ad558d14416d 100644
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
@@ -1285,7 +1287,7 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata)
 
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
 		report.speed = drvdata->rgb_speed;
-		report.brightness = drvdata->led_mc.led_cdev.brightness;
+		report.brightness = drvdata->rgb_brightness;
 	}
 
 	guard(mutex)(&drvdata->rom_mutex);
@@ -1335,11 +1337,9 @@ static int claw_apply_disabled(struct claw_drvdata *drvdata)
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
@@ -1350,12 +1350,11 @@ static int claw_apply_monocolor(struct claw_drvdata *drvdata)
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
@@ -1447,12 +1446,30 @@ static int claw_apply_frostfire(struct claw_drvdata *drvdata)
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
@@ -1683,7 +1700,7 @@ static ssize_t speed_range_show(struct device *dev,
 static DEVICE_ATTR_RO(speed_range);
 
 static void claw_led_brightness_set(struct led_classdev *led_cdev,
-				    enum led_brightness _brightness)
+				    enum led_brightness brightness)
 {
 	struct led_classdev_mc *led_mc = container_of(led_cdev, struct led_classdev_mc, led_cdev);
 	struct claw_drvdata *drvdata = container_of(led_mc, struct claw_drvdata, led_mc);
@@ -1694,6 +1711,9 @@ static void claw_led_brightness_set(struct led_classdev *led_cdev,
 			return;
 	}
 
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+		drvdata->rgb_brightness = brightness;
+
 	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
 }
 
@@ -1726,6 +1746,19 @@ static struct mc_subled claw_rgb_subled_info[] = {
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
@@ -1779,6 +1812,8 @@ static void cfg_setup_fn(struct work_struct *work)
 		rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
 
 	if (!rgb_registered && rgb_ready) {
+		claw_rgb_seed_led_state(drvdata);
+
 		ret = led_classdev_multicolor_register(&drvdata->hdev->dev,
 						       &drvdata->led_mc);
 		if (ret) {
@@ -1874,7 +1909,7 @@ static int claw_probe(struct hid_device *hdev, u8 ep)
 
 	/* Device is hardwired and name is guaranteed to be unique */
 	drvdata->led_mc.led_cdev.name = "msi_claw:rgb:joystick_rings";
-	drvdata->led_mc.led_cdev.brightness = 0x50;
+	drvdata->rgb_brightness = 0x50;
 	drvdata->led_mc.led_cdev.max_brightness = 0x64;
 	drvdata->led_mc.led_cdev.color = LED_COLOR_ID_RGB;
 	drvdata->led_mc.led_cdev.brightness_set = claw_led_brightness_set;
@@ -1976,12 +2011,14 @@ static void claw_remove(struct hid_device *hdev)
 	if (gp_registered)
 		device_remove_group(&hdev->dev, &claw_gamepad_attr_group);
 
-	if (rgb_registered) {
+	if (rgb_registered)
 		device_remove_group(drvdata->led_mc.led_cdev.dev, &claw_rgb_attr_group);
-		led_classdev_multicolor_unregister(&drvdata->led_mc);
-	}
+
 	cancel_delayed_work_sync(&drvdata->rgb_queue);
 
+	if (rgb_registered)
+		led_classdev_multicolor_unregister(&drvdata->led_mc);
+
 	hid_hw_close(hdev);
 }
 
-- 
2.56.1

