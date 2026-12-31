Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798744953;
	b=Ul6NLnNsQTm3vMLKgoTxXxKm6YGBVdOkZKyCrntMATz/3O8Wic1ypOE1oZKG/JKZQ/JA
	 uRyX2RGPjv/OynWkl+BYnutylJB7Ii3RxianitDnW46TNvtpPux8y65rE7/ICHBjYV83M
	 7lo7qvEVTEv7Z21MK3U4OywplzVfTYdm7boXk73Y7rdmU4ShKbbu8NUTj8fIWg2dIsazK
	 qt6qnXituYVZ1n95mW9O6M++CG+SVNVIMl8Zy7axKtsQj0D94Y5vN03Qk21Ax9Z5FcEKR
	 jqsJHg5FXLI6KPZ/sB9uG3wmhKh97ukfyh02AT8k4G8gEQJjBL/UUWsxA4vrCYU0NIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798744953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ELXP9wzdWTETff/MD6yuZhrhoUMGgOPYvSqn87cDVFs=;
	b=vNcq7abKNacz2m1p+3m6qjcj0ZIDNp0Kur26pqKjTsZnlTGZEVAYgjjatM2rzW8evKDA
	 V0HgMk5nfsriJrxgsNDzjC60jGIFqXmgPFHSgqAniKNYphvGAS+lwMqUi+y/g38HKYmxP
	 /aCNlb+ozG77Z3JTyHWzaP+Qq6Bgda7H0kGNwjlpdPwyuo6x0G7kh4eDehBeZK8dpUAkZ
	 +EuLxKGQ/e7BukgBBf8G4YaqmECaDxQUP2mKzZxVnMSisL4Ra5P8NfvErPugdq/rTmu0Y
	 3gBl6EVZJvtPefFSvLZtgfGYFwvFqs8DZkAHELpLjlmtN/JIuqncUE16ycm9LtH9NEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uzWto7nC;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F7D606A31F
	for <linux-input@vger.kernel.org>; Thu, 31 Dec 2026 19:22:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26F7D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uzWto7nC
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bf3f0d44e6so16803105e9.1
        for <linux-input@vger.kernel.org>; Thu, 31 Dec 2026 11:22:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798744952; x=1799349752; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ELXP9wzdWTETff/MD6yuZhrhoUMGgOPYvSqn87cDVFs=;
        b=uzWto7nCfDSA4oeb8BEtQQ4Wt6LG9NO8InnINCPhwzVlNGn/Q1fUESrrQRRI1gF3AX
         hJ2R1+5mtCrClItYvhqd0mYNJN4KjBEKKfiHQ1jb3ZrWigx7MD/9rRfDJaMwd7HnIxRj
         rjYa00bhC5WyVK8zXu3EW4L9vKD8ifJjZzMOd5PZM6NSRTJLJd7mZLKTH6rT0SjdLUYD
         lA9xsW16PxB/T0Qojlb65rERJUbeS/IcifvLFbCuox4+O4RARnYWr/L4/9uKsKWsIyBN
         DMPMeloZJbqQf0b7ucqqsd/xXHZ3+d8mHVkfyxd+mJh6ptf+qnR0/DRHVBJzPeMRDqza
         N3ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798744952; x=1799349752;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ELXP9wzdWTETff/MD6yuZhrhoUMGgOPYvSqn87cDVFs=;
        b=agrLtJy7tgtDOf0ceqjHoGh2pCFcFpVUT52eFVVfyIseTqS/SjR2hgzaY7npfJ8ioC
         LxzF6fON0SMofbAxPu6BABTxUoLu3lQN+JdiXnPB7R8HCVJKMc9+R8bPOL/f4JdvmJfF
         ZDpZaLPg45uf5n6R8bpqA0P/xlAbJY55k7HyvWK8IL349t0YKKez8QfdiWPomU+kN0Nx
         z9R7N00J77DaqllF08Y8wjbC+OggQQjoACk5ANMeXNrNYDSwMBsCbxv/qzH0FBLbmBTC
         lCp3CJGYBhsb5Z8jbZSVRZoj6/UcMrtpPJLmbBdOCOYuk9cROW6zgV+HyheLK1ZDO0rT
         LgqQ==
X-Gm-Message-State: AB4q+uGMpoz9VkjkUK1kaLlR/lvPNGKn0UMKoLqN9XVw6NjssDVI36pa
	czA6Xu1fKbqsFTjuphjSmLftQmjW3S51Sr4kV5G4POvDwkO2GaXBWQZP
X-Gm-Gg: AZFdTZd6FkXK5bhE7Ff1yArin6Uuq65UkFjlOrJsUOAK5wbmgYqXNK1K0Gdb9pcoTah
	yPP17vdvF8LiRPlDVt1J9eGm+6m7wzwG2Ic1sZkcAO99KccSB6jJJ3zGQqL+XJ1hQ5/RlxhBnUT
	55KgZr2vKdMnMU5RhJy3LDmS6G4t9cQcbuE5fE3tInZhCufhL5zcmXvOu69K/+RwCV3lygq+/xv
	n7eLodN+3b4MENHzIVbTy1Za3iBOBp4ddUcNqFYc2R+3RX+QXp7mfMy7F+qORE9UbyKW2ls8igC
	brzJAHtR9YjLIn2MwPpilUlNmLAkaQqR7x+Sn7JJUZCaZvJ51xvVrImOt6bmtatPhX44Buckg4i
	l6Ry82OZOjXKttE2yLBjl4I46pjRztyi3Gw0wl+0LydIcxrltS/Lx1e5J1pQqC2R0c3VDXNJRRx
	CAq9jBecUofyqOuodEAoyu3qaBH1ciCTmk0XNvpiYhWeDo0+nE7SEUEfa+5kY1BrmR0DLhfBrYW
	n+P5BBJIWskjtYLpMJy3dBDLv2duEaZwMizBL6qi7AkUH5JQJDCtyx0GkjSgYCWKZtX42pEZfWy
	XpmafWX1tUpt4QcDZsGgtMjMK+UVdTNRdrrSBbdCkjAV0xN+h4nxQI/bLempfEdnoEfQVG4Ui03
	/iXg5d9NVC2m07uKctBD9vpK2R+15TK0h34A=
X-Received: by 2002:a05:600c:348c:b0:4bc:1be9:99bc with SMTP id 5b1f17b1804b1-4bdcf8aaeb5mr521679565e9.12.1798744951399;
        Thu, 31 Dec 2026 11:22:31 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8010:6548:7892:f3a9:e643:1ce0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm960291475e9.5.2026.12.31.11.22.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:22:30 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: dmitry.torokhov@gmail.com
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	jekhor@gmail.com,
	luca@z3ntu.xyz,
	hansg@kernel.org
Subject: [PATCH v1] Input: drv260x - time isolated rumble effects in DRV2604L RAM
Date: Thu, 31 Dec 2026 20:22:25 +0100
Message-ID: <20261231192224.2858751-2-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The memless mixer schedules the end of a rumble effect before the
worker has written the initial amplitude over I2C. On a Yoga Book
YB1-X91L, the interval between nonzero and zero RTP writes for a
12 ms request can fall below 4 ms.

Allow calibrated DRV2604L LRAs to play one voltage/time pair from
waveform RAM. The chip then times the pulse from the GO command.
Make this opt-in with ram_playback and leave other devices on RTP.

Keep the memless mixer responsible for gain and effect scheduling.
Use its synchronous output for an immediate, single rumble of up to
255 ms when no other slot is allocated. Explicit stops and updates
can interrupt the pulse. Restore the calibrated settings on first
use after suspend before programming volatile RAM again.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---

The module parameter defaults to off. This relies on synchronous
mixing in ff-memless. Even an idle second slot prevents offload
because the driver cannot tell when a delayed effect may start.

Tested both DRV2604L actuators on a Lenovo Yoga Book YB1-X91L.
The stock minimum RTP interval was 4.150 ms in this run and below
4 ms in an earlier run. For 16 requested 12 ms effects with RAM
enabled, the polled GO interval was 11.489 to 13.310 ms. Onset
ranged from 1.994 to 17.089 ms. The bus can still delay onset.
These are register observations, not measurements of motor travel.

The driver retained 16 slots, gain and periodic effects. Each motor
recorded 24 burst starts and 40 starts in a stop/replay test. Seven
timed wakes and five further module reloads completed. Inhibiting
the input device after expiry and closing the file left EN low.
I2C faults and calibration loss were simulated. Other chips were
not tested on hardware.

OpenAI Codex assisted with the timing investigation, driver code,
test harnesses, review and changelog.

 drivers/input/misc/drv260x.c | 300 ++++++++++++++++++++++++++++++++---
 1 file changed, 281 insertions(+), 19 deletions(-)

diff --git a/drivers/input/misc/drv260x.c b/drivers/input/misc/drv260x.c
index 49dc84245e955..175dd79004126 100644
--- a/drivers/input/misc/drv260x.c
+++ b/drivers/input/misc/drv260x.c
@@ -56,6 +56,16 @@
 #define DRV260X_VBAT_MON		0x21
 #define DRV260X_LRA_RES_PERIOD	0x22
 #define DRV260X_MAX_REG			0x23
+#define DRV2604L_RAM_HI		0xfd
+#define DRV2604L_RAM_LO		0xfe
+#define DRV2604L_RAM_DATA	0xff
+#define DRV2604L_INTERVAL_1MS	BIT(4)
+#define DRV2604L_DEVICE_ID	6
+#define DRV2604L_DIAG_FAILED	BIT(3)
+
+static bool ram_playback;
+module_param(ram_playback, bool, 0444);
+MODULE_PARM_DESC(ram_playback, "Use DRV2604L waveform RAM for isolated LRA rumble");
 
 #define DRV260X_GO_BIT				0x01
 
@@ -181,7 +191,17 @@
  * @work: Work item used to off load the enable/disable of the vibration
  * @enable_gpio: Pointer to the gpio used for enable/disabling
  * @regulator: Pointer to the regulator for the IC
- * @magnitude: Magnitude of the vibration event
+ * @ram: use the native one-shot waveform engine
+ * @calibration: voltage, feedback and control registers after LRA calibration
+ * @suspended: regulator disabled and playback work blocked
+ * @restore: supply was disabled since the last successful configuration
+ * @upload: original memless upload callback
+ * @timed_id: slot owning the hardware pulse
+ * @playback: original memless playback callback
+ * @set_gain: original memless gain callback
+ * @duration: eligible one-shot length during synchronous mixing
+ * @command: mixed RTP magnitude in the high byte, optional duration in ms
+ * @loaded: waveform cached by the worker
  * @mode: The operating mode of the IC (LRA_NO_CAL, ERM or LRA)
  * @library: The vibration library to be used
  * @rated_voltage: The rated_voltage of the actuator
@@ -194,7 +214,17 @@ struct drv260x_data {
 	struct work_struct work;
 	struct gpio_desc *enable_gpio;
 	struct regulator *regulator;
-	u8 magnitude;
+	bool ram;
+	u8 calibration[DRV260X_CTRL3 - DRV260X_RATED_VOLT + 1];
+	bool suspended;
+	bool restore;
+	int (*upload)(struct input_dev *input, struct ff_effect *effect, struct ff_effect *old);
+	int timed_id;
+	int (*playback)(struct input_dev *input, int id, int value);
+	void (*set_gain)(struct input_dev *input, u16 gain);
+	u8 duration;
+	u16 command;
+	u16 loaded;
 	u32 mode;
 	u32 library;
 	int rated_voltage;
@@ -215,6 +245,102 @@ static int drv260x_calculate_voltage(unsigned int voltage)
 	return (voltage * 255 / 5600);
 }
 
+/*
+ * Waveform 1 starts at RAM address 4. Its two data bytes specify a
+ * six-bit amplitude and a duration in units of one millisecond.
+ */
+static int drv2604l_load(struct drv260x_data *h, u16 pulse)
+{
+	u8 image[] = { 0, 0, 4, 2, pulse >> 8, pulse & 0xff };
+	static const struct reg_sequence setup[] = {
+		{ DRV260X_MODE, DRV260X_INTERNAL_TRIGGER },
+		{ DRV260X_WV_SEQ_1, 1 },
+		{ DRV260X_WV_SEQ_2, 0 },
+	};
+	int error;
+
+	h->loaded = 0;
+	error = regmap_multi_reg_write(h->regmap, setup, ARRAY_SIZE(setup));
+	if (error)
+		return error;
+
+	error = regmap_update_bits(h->regmap, DRV260X_CTRL5,
+				   DRV2604L_INTERVAL_1MS, DRV2604L_INTERVAL_1MS);
+	if (error)
+		return error;
+
+	error = i2c_smbus_write_byte_data(h->client, DRV2604L_RAM_HI, 0);
+	if (error)
+		return error;
+
+	error = i2c_smbus_write_byte_data(h->client, DRV2604L_RAM_LO, 0);
+	if (error)
+		return error;
+
+	error = i2c_smbus_write_i2c_block_data(h->client, DRV2604L_RAM_DATA,
+					       sizeof(image), image);
+	if (!error)
+		h->loaded = pulse;
+
+	return error;
+}
+
+static int drv2604l_output(struct drv260x_data *h, u16 command)
+{
+	u8 duration = command;
+	u8 level = DIV_ROUND_UP((command >> 8) * 63U, U8_MAX);
+	u16 pulse = level << 8 | duration;
+	int error;
+
+	if (h->restore) {
+		error = regmap_write(h->regmap, DRV260X_MODE, DRV260X_INTERNAL_TRIGGER);
+		if (error)
+			return error;
+
+		error = regmap_bulk_write(h->regmap, DRV260X_RATED_VOLT,
+					  h->calibration, sizeof(h->calibration));
+		if (error)
+			return error;
+
+		h->restore = false;
+	}
+
+	if (h->loaded) {
+		error = regmap_write(h->regmap, DRV260X_GO, 0);
+		if (error || !command)
+			return error;
+	}
+
+	if (!duration) {
+		h->loaded = 0;
+		error = regmap_write(h->regmap, DRV260X_RT_PB_IN, command >> 8);
+		if (error)
+			return error;
+
+		return regmap_write(h->regmap, DRV260X_MODE, DRV260X_RT_PLAYBACK);
+	}
+
+	if (pulse != h->loaded) {
+		error = drv2604l_load(h, pulse);
+		if (error)
+			return error;
+	}
+
+	/* A replacement queued during setup can have the same value. */
+	scoped_guard(spinlock_irq, &h->input_dev->event_lock) {
+		if (command != h->command || work_pending(&h->work))
+			return 0;
+	}
+
+	return regmap_write(h->regmap, DRV260X_GO, DRV260X_GO_BIT);
+}
+
+static void drv260x_queue(struct drv260x_data *h, u16 command)
+{
+	WRITE_ONCE(h->command, command);
+	schedule_work(&h->work);
+}
+
 static void drv260x_worker(struct work_struct *work)
 {
 	struct drv260x_data *haptics = container_of(work, struct drv260x_data, work);
@@ -224,6 +350,25 @@ static void drv260x_worker(struct work_struct *work)
 	/* Data sheet says to wait 250us before trying to communicate */
 	fsleep(250);
 
+	if (haptics->ram) {
+		error = drv2604l_output(haptics, READ_ONCE(haptics->command));
+		if (error) {
+			/* Stop the active mode, including a failed GO clear. */
+			unsigned int stop = haptics->loaded ? DRV260X_GO : DRV260X_RT_PB_IN;
+
+			if (regmap_write(haptics->regmap, stop, 0)) {
+				guard(spinlock_irq)(&haptics->input_dev->event_lock);
+
+				/* One stop if the mixer deadline already passed. */
+				if (haptics->command && !work_pending(work))
+					drv260x_queue(haptics, 0);
+			}
+			dev_err_ratelimited(&haptics->client->dev,
+					    "Playback failed: %d\n", error);
+		}
+		return;
+	}
+
 	error = regmap_write(haptics->regmap,
 			     DRV260X_MODE, DRV260X_RT_PLAYBACK);
 	if (error) {
@@ -231,7 +376,8 @@ static void drv260x_worker(struct work_struct *work)
 			"Failed to write set mode: %d\n", error);
 	} else {
 		error = regmap_write(haptics->regmap,
-				     DRV260X_RT_PB_IN, haptics->magnitude);
+				     DRV260X_RT_PB_IN,
+				     READ_ONCE(haptics->command) >> 8);
 		if (error)
 			dev_err(&haptics->client->dev,
 				"Failed to set magnitude: %d\n", error);
@@ -241,21 +387,71 @@ static void drv260x_worker(struct work_struct *work)
 static int drv260x_haptics_play(struct input_dev *input, void *data,
 				struct ff_effect *effect)
 {
-	struct drv260x_data *haptics = input_get_drvdata(input);
+	struct drv260x_data *h = input_get_drvdata(input);
+	const struct ff_rumble_effect *rumble = &effect->u.rumble;
+	u8 magnitude = (rumble->strong_magnitude ?: rumble->weak_magnitude) >> 8;
+
+	/* Leave an autonomous pulse alone on expiry or an unchanged remix. */
+	if (!h->duration && (h->command & 0xff) &&
+	    (!magnitude || magnitude == h->command >> 8))
+		return 0;
+
+	drv260x_queue(h, magnitude ? magnitude << 8 | h->duration : 0);
+	return 0;
+}
 
-	haptics->mode = DRV260X_LRA_NO_CAL_MODE;
+static int drv2604l_upload(struct input_dev *input, struct ff_effect *effect,
+			   struct ff_effect *old)
+{
+	struct drv260x_data *h = input_get_drvdata(input);
 
-	/* Scale u16 magnitude into u8 register value */
-	if (effect->u.rumble.strong_magnitude > 0)
-		haptics->magnitude = effect->u.rumble.strong_magnitude >> 8;
-	else if (effect->u.rumble.weak_magnitude > 0)
-		haptics->magnitude = effect->u.rumble.weak_magnitude >> 8;
-	else
-		haptics->magnitude = 0;
+	if (old) {
+		guard(spinlock_irq)(&input->event_lock);
 
-	schedule_work(&haptics->work);
+		if (h->timed_id == effect->id && (h->command & 0xff))
+			drv260x_queue(h, 0);
+	}
 
-	return 0;
+	return h->upload(input, effect, old);
+}
+
+/* Memless mixes immediate effects synchronously under input->event_lock. */
+static int drv2604l_play(struct input_dev *input, int id, int value)
+{
+	struct drv260x_data *h = input_get_drvdata(input);
+	struct ff_device *ff = input->ff;
+	const struct ff_effect *effect = &ff->effects[id];
+	unsigned int i;
+	int error;
+
+	if (value == 1 && effect->type == FF_RUMBLE && !effect->replay.delay &&
+	    effect->replay.length <= U8_MAX) {
+		/* Even a delayed second effect can change the mix. */
+		for (i = 0; i < ff->max_effects; i++)
+			if (i != id && ff->effect_owners[i])
+				break;
+
+		if (i == ff->max_effects)
+			h->duration = effect->replay.length;
+	}
+
+	if (h->duration)
+		h->timed_id = id;
+	else if ((value || id == h->timed_id) && (h->command & 0xff))
+		drv260x_queue(h, 0);
+
+	error = h->playback(input, id, value);
+	h->duration = 0;
+	return error;
+}
+
+static void drv2604l_set_gain(struct input_dev *input, u16 gain)
+{
+	struct drv260x_data *h = input_get_drvdata(input);
+
+	if (h->command & 0xff)
+		drv260x_queue(h, 0);
+	h->set_gain(input, gain);
 }
 
 static void drv260x_close(struct input_dev *input)
@@ -263,7 +459,17 @@ static void drv260x_close(struct input_dev *input)
 	struct drv260x_data *haptics = input_get_drvdata(input);
 	int error;
 
+	if (haptics->ram) {
+		guard(spinlock_irq)(&input->event_lock);
+
+		WRITE_ONCE(haptics->command, 0);
+	}
+
+	if (haptics->suspended)
+		return;
+
 	cancel_work_sync(&haptics->work);
+	haptics->loaded = 0;
 
 	error = regmap_write(haptics->regmap, DRV260X_MODE, DRV260X_STANDBY);
 	if (error)
@@ -438,7 +644,8 @@ static void drv260x_power_off(void *data)
 {
 	struct drv260x_data *haptics = data;
 
-	regulator_disable(haptics->regulator);
+	if (!haptics->suspended)
+		regulator_disable(haptics->regulator);
 }
 
 static int drv260x_probe(struct i2c_client *client)
@@ -557,6 +764,30 @@ static int drv260x_probe(struct i2c_client *client)
 		return error;
 	}
 
+	if (ram_playback && haptics->mode == DRV260X_LRA_MODE &&
+	    i2c_check_functionality(client->adapter, I2C_FUNC_SMBUS_WRITE_BYTE_DATA |
+						     I2C_FUNC_SMBUS_WRITE_I2C_BLOCK)) {
+		unsigned int status;
+
+		if (!regmap_read(haptics->regmap, DRV260X_STATUS, &status) &&
+		    (status >> 5) == DRV2604L_DEVICE_ID && !(status & DRV2604L_DIAG_FAILED) &&
+		    !regmap_bulk_read(haptics->regmap, DRV260X_RATED_VOLT,
+				      haptics->calibration, sizeof(haptics->calibration)))
+			haptics->ram = haptics->calibration[DRV260X_CTRL2 - DRV260X_RATED_VOLT] &
+				       DRV260X_BIDIR_IN;
+	}
+
+	if (haptics->ram) {
+		struct ff_device *ff = haptics->input_dev->ff;
+
+		haptics->upload = ff->upload;
+		ff->upload = drv2604l_upload;
+		haptics->playback = ff->playback;
+		haptics->set_gain = ff->set_gain;
+		ff->playback = drv2604l_play;
+		ff->set_gain = drv2604l_set_gain;
+	}
+
 	error = input_register_device(haptics->input_dev);
 	if (error) {
 		dev_err(dev, "couldn't register input device: %d\n", error);
@@ -573,29 +804,48 @@ static int drv260x_suspend(struct device *dev)
 
 	guard(mutex)(&haptics->input_dev->mutex);
 
-	if (input_device_enabled(haptics->input_dev)) {
+	if (input_device_enabled(haptics->input_dev) && !haptics->suspended) {
+		if (haptics->ram)
+			disable_work_sync(&haptics->work);
+
 		error = regmap_update_bits(haptics->regmap,
 					   DRV260X_MODE,
 					   DRV260X_STANDBY_MASK,
 					   DRV260X_STANDBY);
 		if (error) {
 			dev_err(dev, "Failed to set standby mode\n");
-			return error;
+			goto restart;
 		}
 
+		haptics->loaded = 0;
 		gpiod_set_value(haptics->enable_gpio, 0);
 
 		error = regulator_disable(haptics->regulator);
 		if (error) {
+			if (haptics->ram) {
+				gpiod_set_value(haptics->enable_gpio, 1);
+				fsleep(250);
+			}
 			dev_err(dev, "Failed to disable regulator\n");
 			regmap_update_bits(haptics->regmap,
 					   DRV260X_MODE,
 					   DRV260X_STANDBY_MASK, 0);
-			return error;
+			goto restart;
 		}
+		haptics->suspended = haptics->ram;
 	}
 
 	return 0;
+
+restart:
+	if (haptics->ram) {
+		/* Standby may have failed with an old RTP level still active. */
+		guard(spinlock_irq)(&haptics->input_dev->event_lock);
+
+		enable_work(&haptics->work);
+		drv260x_queue(haptics, 0);
+	}
+	return error;
 }
 
 static int drv260x_resume(struct device *dev)
@@ -605,13 +855,25 @@ static int drv260x_resume(struct device *dev)
 
 	guard(mutex)(&haptics->input_dev->mutex);
 
-	if (input_device_enabled(haptics->input_dev)) {
+	if (haptics->suspended || input_device_enabled(haptics->input_dev)) {
 		error = regulator_enable(haptics->regulator);
 		if (error) {
 			dev_err(dev, "Failed to enable regulator\n");
 			return error;
 		}
 
+		if (haptics->ram) {
+			haptics->suspended = false;
+			haptics->restore = true;
+			/* Standby may be requested again before the next effect. */
+			if (input_device_enabled(haptics->input_dev)) {
+				gpiod_set_value(haptics->enable_gpio, 1);
+				fsleep(250);
+			}
+			enable_work(&haptics->work);
+			return 0;
+		}
+
 		error = regmap_update_bits(haptics->regmap,
 					   DRV260X_MODE,
 					   DRV260X_STANDBY_MASK, 0);

base-commit: 295899b6fd1b6aac9399e15c3b5d8265c9282389
