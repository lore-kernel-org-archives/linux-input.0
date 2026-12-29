Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519279;
	b=Dlb0tGAsPFAmeT74y23aDnCeC7WpUZlLsvQYxMtwl0L6Z13+A0UI+PujFpDW7SsrJTk7
	 6cIhOlm0R2dCweXRf7EOQDduI3A/tsCRWbFI4BwupbA/aKS0B278BmO2HMR1qegTSZt/N
	 sEkw+swh7cpF9R5ash63MLi7ROHTNEDW5U5mJqoPOuahu/ZJ8RkIXxfHrwy5paP6ycCxD
	 dpZWD/7Jl42KvUMemwowpUoA+y5WlAESdFKbjfGzeBcz7VcGWowbnoMh4YCtQT5WdTkGO
	 uy3QfznNRDACfQlhBJxFSrJdCDC9asGzWcN19cnKLCdvi6sM4jMeC/gaPTukxZkd5XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AVeIQlww7cyxEYBVZj5lxpFye9RNnWXI6KhdRQ3J+YA=;
	b=VFZwZIKQwW/K3PJnbFfF2gnXZ0M4LGybf5KQkCvIpUkmmBdsHqkNupU1M+Ft+7AJaAme
	 YRYDwu82ij6dyil5HG8CF9dUpmVwVdzwxyb9BJwd0Dncu4rKCou3a1clB03GcdOGPv6wC
	 qZFjn+kNX429ksucA5NTLU0kBmEOuvKkcz7vi3HSdSvor8d7nq9OsCPdwKdtXYna58hy9
	 fj3Z4GnepB6/a8TCHfXMJsVUM9zJCgZ0ZTsRXUkA7EZidTQOSkiaraSEWkpYk5FPTq0sa
	 9vawgjOjd7ANfdlEOynRolVKDccsWSwSWNZ4QHLCtgkopgVMWzvtqs283mzrE/+D4tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pi4PknxV;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA7B6606A693
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 04:41:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA7B6606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pi4PknxV
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38ab58f2d41so14063052eec.0
        for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 20:41:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519278; x=1799124078; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AVeIQlww7cyxEYBVZj5lxpFye9RNnWXI6KhdRQ3J+YA=;
        b=Pi4PknxV5xaXAqPvjZzsJT9+D1XFhPryPnsCAhSKQrC1c9lsvMsq695l/HbloGCUOh
         E7BbQOMLwoslqgVFtvbN90wgTJ+8hhOxe6viGN1Hb4Dg2X+joiOKamIvNYdtXH136UaD
         jGEkUHZEyE0qWGJYq3KD2stw73PbqR246SO9qtqPA5f/vOhy3OD4pWjYNe8HubwjLbxF
         L11BHkN3BPvayMnONAG9MMoACucf5XntH+TQCc2LPpRd5w7e8Ekb/QzgZgoNe5ZWB3Oi
         iRCzVxDYPefCf/ovO0zqSyrSXw+uJwh/R7ezoeFKA5kLcCQh+/DPVhjRZrOxV9IWoXTC
         MWiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519278; x=1799124078;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AVeIQlww7cyxEYBVZj5lxpFye9RNnWXI6KhdRQ3J+YA=;
        b=Q1O5Xlt6adyozqs+s4jc1HM7KGPGQp6cIcjJCcJE/DlsY4pSvmfXjkFQXnW6j/ZRG3
         A1U229ATpiRjtaDH0q/xAaUWlWq99hFyFkIu0fNepWsWrRNPFHT800nNI3wukQ7lrlRp
         eFuW7Q4/9ECVwyvWFsAnqwGsHZBuLiwU1QJBRiI8my++ghr58ZYM4s+4iQ+7hmLQ1DMt
         RxKjH/+ZH+uE4O3cCGyJGVN/vwfydZZiHj8eQ0on8LFpwFapKXYhVA1FjHNO+Nyo49sD
         b23GtKn0khcngEQJeS1uL4Vw5wtSCNYxuOV+ay9BR9eKajlTGSswStFtRMiJfuaS8cLb
         GXjw==
X-Gm-Message-State: AB4q+uHSE0gdQXJ5VOsgAKrtJ3jasxImgLwDoapn2qO+b3uxpBRtb7bA
	j4aY8JvKzCLu0I+PIz4nJTAt4fdu8Ciz4I6KC7ExaIzHwPg3kzWaAza8
X-Gm-Gg: AZFdTZddPDUV7w9/cBtjDHaUmiCHAVHL1UzmKzIPZ0Irs1MKcpe3xQIqrPmHzzDklpH
	GJdPislsGRpMOMY+/BfXps/ph94/Pt1fPygBW23wHmzAxAHWsfT624gN23x1rZpZireAmUiKmsc
	ASGJwRrnxOAmjBZa4hnBKaY09miOcqKm1fi4E6pm82HeanIs05Q4Tc1z3JFhcgjQ6Pv+ILVnWwC
	pn0tYEpjpnO3BY8yEs1OHEDPv5Ld6eztC3ucENbTYDtbqoVeV7+IXFblh0Nn0u18TVlCXjAGvfJ
	vCRwcmGvO3b8YTGwfPPS6njpGVIfHxF6qZ7J7oDL+Si9DNCBAMqOS8xIdM+X0/Gbka/KxwcDPkv
	6j5GZfT03ZPsv2GTTkQiuFY7dCOKK8m4krGpdgKgmnGRwB7uhIb+CccqxgJuwH4gLwFzZhV1rb9
	kgjMugAgduOsuPOOxHrTUEPoIOaQG4fJ3mXhRwCX8i4fwnlgO4kGTfmHjaFj91l9hX0W11E2jYU
	TTnw5jAXT2ZQFDxRnyT6Jv3+ln5iR/1kgw/U8sRinNjiWkm6hHl8Zfz39gVGmPMJ47083nyeFFn
	XlPE/RzzRodJ/EvrtkEArNygYjp6CF294E4zoJNN6cfFC/CrsAkOfy00Fs+v6s22zI/wa4+uEN5
	tS/g6rvrq0rPcK7jpjtbxJYC6viVxUOtzJ8WGEV3biEp1cDVH8DHxoA==
X-Received: by 2002:a05:693c:88d7:10b0:38d:387b:3453 with SMTP id 5a478bee46e88-38d387b372bmr10002770eec.30.1798519277709;
        Mon, 28 Dec 2026 20:41:17 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm33102586eec.6.2026.12.28.20.41.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:41:17 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	kenhou@kenhou.net,
	green.koala2979@fastmail.com,
	stable@vger.kernel.org
Subject: [PATCH v6 3/9] HID: hid-msi: Keep RGB state in driver memory
Date: Mon, 28 Dec 2026 20:40:50 -0800
Message-ID: <20261229044056.600035-4-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229044056.600035-1-derekjohn.clark@gmail.com>
References: <20261229044056.600035-1-derekjohn.clark@gmail.com>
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

The brightness handler ignores the value it is given and the frame
composer reads led_cdev->brightness 50 ms later, a field the LED core
writes without a lock the driver holds, so a blink value can reach the
MCU. Color has the mirror problem: the composers read subled_info[]
with no lock while multi_intensity_store() writes it under led_access.

Keep driver copies of both: the brightness store clamps and queues even
when unregistered, the worker snapshots the color under led_access
before composing, MCU reports land in driver state, and the probe
config is published to the LED class so the show paths keep working.
claw_remove() disables and drains the work item before the LED
unregister, since a plain cancel lets a racing store re-arm it into
freed memory. frame_lock may be taken under led_access, never the other
way around.

Fixes: f27e2e3c80ed ("HID: hid-msi: Add RGB control interface")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 87 +++++++++++++++++++++++++++++++------------
 1 file changed, 64 insertions(+), 23 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index e9fe843398a37..307ed2b5f0328 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -366,9 +366,11 @@ struct claw_drvdata {
 	enum claw_rgb_effect_index rgb_effect;
 	struct led_classdev_mc led_mc;
 	struct delayed_work rgb_queue;
+	struct rgb_zone rgb_color;
 	spinlock_t frame_lock; /* Lock for RGB state read/write */
 	bool rgb_registered;
 	u8 rgb_frame_count;
+	u8 rgb_brightness;
 	bool rgb_enabled;
 	u8 rgb_speed;
 	u16 rgb_addr;
@@ -452,11 +454,13 @@ static int claw_profile_event(struct claw_drvdata *drvdata, struct claw_command_
 			if (f_idx != 0)
 				break;
 
-			drvdata->rgb_speed = frame->speed;
-			drvdata->led_mc.led_cdev.brightness = frame->brightness;
-			drvdata->led_mc.subled_info[0].intensity = frame->zone_data.zone[0].red;
-			drvdata->led_mc.subled_info[1].intensity = frame->zone_data.zone[0].green;
-			drvdata->led_mc.subled_info[2].intensity = frame->zone_data.zone[0].blue;
+			/* The vendor tool can leave out-of-range bytes */
+			drvdata->rgb_speed = min_t(u8, frame->speed, 20);
+			drvdata->rgb_brightness = min_t(u8, frame->brightness,
+							0x64);
+			drvdata->rgb_color.red = frame->zone_data.zone[0].red;
+			drvdata->rgb_color.green = frame->zone_data.zone[0].green;
+			drvdata->rgb_color.blue = frame->zone_data.zone[0].blue;
 		}
 
 		break;
@@ -1274,7 +1278,7 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata)
 
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
 		report.speed = drvdata->rgb_speed;
-		report.brightness = drvdata->led_mc.led_cdev.brightness;
+		report.brightness = drvdata->rgb_brightness;
 	}
 
 	guard(mutex)(&drvdata->rom_mutex);
@@ -1331,11 +1335,9 @@ static int claw_apply_disabled(struct claw_drvdata *drvdata)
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
@@ -1346,12 +1348,11 @@ static int claw_apply_monocolor(struct claw_drvdata *drvdata)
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
@@ -1443,12 +1444,30 @@ static int claw_apply_frostfire(struct claw_drvdata *drvdata)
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
@@ -1679,16 +1698,15 @@ static ssize_t speed_range_show(struct device *dev,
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
 
 	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
 }
@@ -1722,6 +1740,25 @@ static struct mc_subled claw_rgb_subled_info[] = {
 	},
 };
 
+/* Caller holds frame_lock */
+static void claw_rgb_publish_locked(struct claw_drvdata *drvdata)
+{
+	struct mc_subled *subleds = drvdata->led_mc.subled_info;
+
+	lockdep_assert_held(&drvdata->frame_lock);
+	drvdata->led_mc.led_cdev.brightness = drvdata->rgb_brightness;
+	subleds[0].intensity = drvdata->rgb_color.red;
+	subleds[1].intensity = drvdata->rgb_color.green;
+	subleds[2].intensity = drvdata->rgb_color.blue;
+}
+
+/* Publish the driver RGB copy to the LED class */
+static void claw_rgb_publish(struct claw_drvdata *drvdata)
+{
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+		claw_rgb_publish_locked(drvdata);
+}
+
 static void cfg_setup_fn(struct work_struct *work)
 {
 	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
@@ -1775,6 +1812,8 @@ static void cfg_setup_fn(struct work_struct *work)
 		rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
 
 	if (!rgb_registered && rgb_ready) {
+		claw_rgb_publish(drvdata);
+
 		ret = led_classdev_multicolor_register(&drvdata->hdev->dev,
 						       &drvdata->led_mc);
 		if (ret) {
@@ -1870,7 +1909,7 @@ static int claw_probe(struct hid_device *hdev, u8 ep)
 
 	/* Device is hardwired and name is guaranteed to be unique */
 	drvdata->led_mc.led_cdev.name = "msi_claw:rgb:joystick_rings";
-	drvdata->led_mc.led_cdev.brightness = 0x50;
+	drvdata->rgb_brightness = 0x50;
 	drvdata->led_mc.led_cdev.max_brightness = 0x64;
 	drvdata->led_mc.led_cdev.color = LED_COLOR_ID_RGB;
 	drvdata->led_mc.led_cdev.brightness_set = claw_led_brightness_set;
@@ -1972,11 +2011,13 @@ static void claw_remove(struct hid_device *hdev)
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

