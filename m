Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636568;
	b=4PBp3ntSwnDLUzFckLu78hDUk9npb++s10gupPPVkP4Epksbi5vIhlC9szEKzekM141k
	 B4fXs0RiydiLHk2Ym0FCBnZU8tQC5M8eSP0hX2p/9vVsxJA24Qq9PR5n6F8u0v479dfYI
	 kingdkFyc5LLe1VsnjrurUDVlG5FKISMkhjbjMTkUjNo4aOGBkV/24Hpt/JCJsgTcu4Yw
	 qOI4p9wYGXMmCjJDjvIH8I+RtJmVCrFm2UnXJCW14IJmxzSt+pn33whKUZgxZJN8HFD1t
	 xmNdA6MZaZ+F5lSOTSs6DR1m/CLCGCOugxERaozb4+xm0GlKyi3CQv0gkx9G8DUTZKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9Hy0hfosuqdDddgohvA29T0fl28yq27YuEodhHce0vk=;
	b=mEYeUPHJwW88OYmksf/bpP5K9DRi96mKwaShQqsl+YMrIstIqhYifIQiNuLZCkbvtO+U
	 8aad2dIdPo8mz/gxX5jOHj/kQ69XlVfdjb3cwpTXSTxRJ4kMNMmj6RHIAcHPu99MIY00F
	 w0knhNOnPrqeUwn4R6T2pm7nGR3NSKIAEW7bVtYj8p4eh7cZNKe4SRfW6BQDdijv1Vmwa
	 cMZ01U+qihcX1MiHY1HlZLs5wQfm5Mmw4dGF09pBLDzrnppNsgWQ2nKCa3/CcPU+vYUyF
	 nk4emrR31dTzipA/wLkonwVrTaZ9B0KJqydN1i83lbu1pBnB1BPm0D5vdpxxk8QR9LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHCmKTNw;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA51D606A335
	for <linux-input@vger.kernel.org>; Wed, 30 Dec 2026 13:16:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA51D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHCmKTNw
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f7726a6457so33837845ad.2
        for <linux-input@vger.kernel.org>; Wed, 30 Dec 2026 05:16:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798636567; x=1799241367; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9Hy0hfosuqdDddgohvA29T0fl28yq27YuEodhHce0vk=;
        b=GHCmKTNwEk0aWKxZ3sbLhRCGuciWkkxBS4LjxqCUu39A1/WXOGxOqMvfKegzr0KE14
         kn4AMP51x0fG1sTXpRpU4J7nPI3GKl9fU6YicaVHEy0WGxH0BvDWpMkd8YIi0HAUgcL6
         irtUSuDrLa2NUda6ZME9CuG5jdLS8VhTQHR/nABtekilnFUPdv+xJm+98bsCCxlsVSUu
         Ex8gkzzBNpFLGCatqeJRmbnFiluO3lD3nS2cgzdEkBHz9Hj/dmv/1nBoHAhLqxyolPf6
         9PkHhOoH0QzzlOFS94+A7XTH06lNnm+GPDOGqO+PAUuTfnuJe89C6nPOQu41tIP2FGIg
         JArA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636567; x=1799241367;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Hy0hfosuqdDddgohvA29T0fl28yq27YuEodhHce0vk=;
        b=qqZhW0U4tYKtrxNGOx1h564PoTT8Ylc5k+OXH6UGoqTSwq1fWdkMyrVLOM8OiR7MXN
         VcbXXDuS1LazIIzC73CV3Q1zdTzlLJah+2MX8XZ0ngW5e5H+xh91JrXStiNHAXhdLmbd
         WMtVIpDhY++AgRIP3bSV1XbnXnnjSASfyRibNfwR0gG8cUPSF92AKMgOLxHlpEzqheZn
         fG4IYJSHrMB3M3WSpVWyhpkOy8nhMqugkCx/Qak1MsqU0S75iuh7CT8elwFkGyvgOM30
         zEY0fWeVJ2AwssAHO1CGw36DqZfas0Ybgd7aY/mPgMpcAP00BhOQdm5M4wx674z/BxHf
         Q86g==
X-Forwarded-Encrypted: i=1; AL+hErFws6HNfLF8rktn5/QRvJxvq9m+rJ2lDekpm5vdRdPaIdAjYfDXX4elaJ/uHWnZp+70MdhuBPcxkgg2MQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEL3sahNOcPfTjm/JOERv7xWGHf9+6rVeQ72j2rxj/j+J667OVd
	btbAgKv2uyPmGh2FfneSKy7zGCjb780S/Fhw4B92kKydfOq0CVasFM4/
X-Gm-Gg: AZFdTZdEAEZd4eDLrj66joKMvPOcJebhK8+OiBTuVC+4ejfcwdhSqlK/Z9Dcl9UcfjO
	/U+x+oVQ2vkAzzkp1FOU6oD+O+oGMRl4Bbgahzj8y9NMcrkkT7U/qO7GgmfMygyz2wf9qlEeyxz
	swJ+4LaSWRf8JlBKPJfGlrRgDP1V6XeMpXz8DfEuYY/fCN3Vlq0YsryxAy5ioe/dWY5NqlPDtCo
	1k2AAm4+gOdTdzxkM7vR9oNJlbmdkuXxqs2EqsTgq0lmAIMZSYAtZdUYkPtcg2cI4hjUdGH+LY6
	2onWtu0niOpdOdtm2FJLnLrES2x2w58IhjmJBOOyO/MMsv9AnzHwzfOeg0LxfcAAPSfNR9hv6A3
	ukSBKkHksqsh2dOWtjCEnCc5o92KuqAY/bqyyTB8Hgef/85VPIfkuVsc1P0RbOgzM4afAk44iDu
	uAXb4vD2fNn3CC4Ovph9wZ1FgKspzMViggu6aj35EYFRPvlUJpvt5pHmRRUvVombEL3rGYR/skD
	Crkpe6QywxN+aKdVCSs1ZIPDklUFgMg3aRhJ3LUNxwYvXVwjPDYEWrKwM2W7vaHvnsYiHTww8Cx
	1l0kSFHyvwt86pqkaatCcTfc+ehAJKNrYz2lLMkS6M13mbOkJ8ARz/LFpfVN+oix8T/T
X-Received: by 2002:a17:902:f651:b0:2f5:a149:efed with SMTP id d9443c01a7336-2f772300d4bmr198234415ad.55.1798636566886;
        Wed, 30 Dec 2026 05:16:06 -0800 (PST)
Received: from localhost ([101.76.242.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7c6e22920sm111284975ad.22.2026.12.30.05.15.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:16:06 -0800 (PST)
From: Guangshuo Li <lgs201920130244@gmail.com>
To: dmitry.torokhov@gmail.com
Cc: sanjay.govind9@gmail.com,
	vi@endrift.com,
	kees@kernel.org,
	lkml@antheas.dev,
	contact@zharov.dev,
	q.tanaka@gmx.com,
	elliotctester@gmail.com,
	ted@mielczarek.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: [PATCH v2] Input: xpad - ignore short Xbox One packets
Date: Wed, 30 Dec 2026 21:15:50 +0800
Message-ID: <20261230131550.1745039-1-lgs201920130244@gmail.com>
X-Mailer: git-send-email 2.43.0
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

xpadone_process_packet() reads Xbox One report fields at fixed offsets
from the interrupt URB buffer. Because the transfer buffer is reused
across URBs, a malformed device completing an interrupt transfer with a
short actual_length can cause the parser to read stale bytes left by an
earlier transfer and report bogus button, axis, or paddle state.

Require at least the 4-byte GIP header in xpadone_process_packet(),
dispatch commands with a switch statement, and split the per-command and
paddle parsing into dedicated helpers that validate their required
packet length at entry and call input_sync() directly. This also avoids
acking truncated GIP_CMD_VIRTUAL_KEY packets and drops the duplicate
input_sync() on mode button reports.

Fixes: 1a48ff81b391 ("Input: xpad - add support for Xbox One controllers")
Signed-off-by: Guangshuo Li <lgs201920130244@gmail.com>
---
Changes in v2:
  - Check len < 4 once at the top of xpadone_process_packet() for the
    4-byte GIP header instead of checking !len (Dmitry Torokhov).
  - Check len < 5 before xpadone_ack_mode_report() on
    GIP_CMD_VIRTUAL_KEY so malformed 4-byte packets are not acked
    (Dmitry Torokhov).
  - Convert xpadone_process_packet() to switch on data[0] and split
    per-command and paddle handling into helpers that validate lengths
    at entry and call input_sync() directly, dropping do_sync and the
    goto (Dmitry Torokhov).
  - Rebase onto linux-next.
  - Link to v1: https://lore.kernel.org/r/20260708135939.774433-1-lgs201920130244@gmail.com

 drivers/input/joystick/xpad.c | 376 ++++++++++++++++++++--------------
 1 file changed, 221 insertions(+), 155 deletions(-)

diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
index 4e4374ed8d29..e27bb4c5fb86 100644
--- a/drivers/input/joystick/xpad.c
+++ b/drivers/input/joystick/xpad.c
@@ -1062,176 +1062,242 @@ static void xpad360w_process_packet(struct usb_xpad *xpad, u16 cmd, unsigned cha
  *	The report format was gleaned from
  *	https://github.com/kylelemons/xbox/blob/master/xbox.go
  */
-static void xpadone_process_packet(struct usb_xpad *xpad, u16 cmd, unsigned char *data, u32 len)
+static void xpadone_process_virtual_key(struct usb_xpad *xpad,
+					unsigned char *data, u32 len)
+{
+	struct input_dev *dev = xpad->dev;
+
+	if (len < 5)
+		return;
+
+	/*
+	 * The Xbox One S controller requires these reports to be
+	 * acked otherwise it continues sending them forever and
+	 * won't report further mode button events.
+	 */
+	if (data[1] == (GIP_OPT_ACK | GIP_OPT_INTERNAL))
+		xpadone_ack_mode_report(xpad, data[2]);
+
+	input_report_key(dev, BTN_MODE, data[4] & GENMASK(1, 0));
+	input_sync(dev);
+}
+
+static void xpadone_process_firmware(struct usb_xpad *xpad,
+				     unsigned char *data, u32 len)
+{
+	struct input_dev *dev = xpad->dev;
+
+	/* Some packet formats force us to use this separate to poll paddle inputs */
+	if (xpad->packet_type != PKT_XBE2_FW_5_11)
+		return;
+
+	if (len < 20)
+		return;
+
+	/*
+	 * Mute paddles if controller is in a custom profile slot.
+	 * Checked by looking at the active profile slot to
+	 * verify it's the default slot.
+	 */
+	if (data[19] != 0)
+		data[18] = 0;
+
+	/* Elite Series 2 split packet paddle bits */
+	input_report_key(dev, BTN_GRIPR, data[18] & BIT(0));
+	input_report_key(dev, BTN_GRIPR2, data[18] & BIT(1));
+	input_report_key(dev, BTN_GRIPL, data[18] & BIT(2));
+	input_report_key(dev, BTN_GRIPL2, data[18] & BIT(3));
+	input_sync(dev);
+}
+
+static void xpadone_process_announce(struct usb_xpad *xpad)
+{
+	int error;
+
+	if ((xpad->flags & FLAG_DELAY_INIT) && !xpad->delayed_init_done) {
+		xpad->delayed_init_done = true;
+		error = xpad_start_input(xpad);
+		if (error)
+			dev_warn(&xpad->dev->dev,
+				 "unable to start delayed input: %d\n",
+				 error);
+	}
+}
+
+/* Paddle handling based on SDL's SDL_hidapi_xboxone.c */
+static void xpadone_process_paddles(struct usb_xpad *xpad,
+				    unsigned char *data, u32 len)
 {
 	struct input_dev *dev = xpad->dev;
-	bool do_sync = false;
 
-	/* the xbox button has its own special report */
-	if (data[0] == GIP_CMD_VIRTUAL_KEY) {
+	switch (xpad->packet_type) {
+	case PKT_XBE1:
+		if (len < 33)
+			return;
+
 		/*
-		 * The Xbox One S controller requires these reports to be
-		 * acked otherwise it continues sending them forever and
-		 * won't report further mode button events.
+		 * Mute paddles if controller has a custom mapping applied.
+		 * Checked by comparing the current mapping
+		 * config against the factory mapping config.
 		 */
-		if (data[1] == (GIP_OPT_ACK | GIP_OPT_INTERNAL))
-			xpadone_ack_mode_report(xpad, data[2]);
-
-		input_report_key(dev, BTN_MODE, data[4] & GENMASK(1, 0));
-		input_sync(dev);
-
-		do_sync = true;
-	} else if (data[0] == GIP_CMD_FIRMWARE) {
-		/* Some packet formats force us to use this separate to poll paddle inputs */
-		if (xpad->packet_type == PKT_XBE2_FW_5_11) {
-			/* Mute paddles if controller is in a custom profile slot
-			 * Checked by looking at the active profile slot to
-			 * verify it's the default slot
-			 */
-			if (data[19] != 0)
-				data[18] = 0;
+		if (memcmp(&data[4], &data[18], 2) != 0)
+			data[32] = 0;
+
+		/* OG Elite Series Controller paddle bits */
+		input_report_key(dev, BTN_GRIPR, data[32] & BIT(1));
+		input_report_key(dev, BTN_GRIPR2, data[32] & BIT(3));
+		input_report_key(dev, BTN_GRIPL, data[32] & BIT(0));
+		input_report_key(dev, BTN_GRIPL2, data[32] & BIT(2));
+		break;
 
-			/* Elite Series 2 split packet paddle bits */
-			input_report_key(dev, BTN_GRIPR, data[18] & BIT(0));
-			input_report_key(dev, BTN_GRIPR2, data[18] & BIT(1));
-			input_report_key(dev, BTN_GRIPL, data[18] & BIT(2));
-			input_report_key(dev, BTN_GRIPL2, data[18] & BIT(3));
+	case PKT_XBE2_FW_OLD:
+		if (len < 20)
+			return;
 
-			do_sync = true;
-		}
-	} else if (data[0] == GIP_CMD_ANNOUNCE) {
-		int error;
-
-		if ((xpad->flags & FLAG_DELAY_INIT) && !xpad->delayed_init_done) {
-			xpad->delayed_init_done = true;
-			error = xpad_start_input(xpad);
-			if (error)
-				dev_warn(&xpad->dev->dev,
-					 "unable to start delayed input: %d\n",
-					 error);
-		}
-	} else if (data[0] == GIP_CMD_INPUT) { /* The main valid packet type for inputs */
-		/* menu/view buttons */
-		input_report_key(dev, BTN_START,  data[4] & BIT(2));
-		input_report_key(dev, BTN_SELECT, data[4] & BIT(3));
-		if (xpad->mapping & MAP_SHARE_BUTTON) {
-			u32 offset = (xpad->mapping & MAP_SHARE_OFFSET) ? 26 : 18;
-
-			if (len >= offset)
-				input_report_key(dev, KEY_RECORD, data[len - offset] & BIT(0));
-		}
+		/*
+		 * Mute paddles if controller has a custom mapping applied.
+		 * Checked by comparing the current mapping
+		 * config against the factory mapping config.
+		 */
+		if (data[19] != 0)
+			data[18] = 0;
+
+		/* Elite Series 2 4.x firmware paddle bits */
+		input_report_key(dev, BTN_GRIPR, data[18] & BIT(0));
+		input_report_key(dev, BTN_GRIPR2, data[18] & BIT(1));
+		input_report_key(dev, BTN_GRIPL, data[18] & BIT(2));
+		input_report_key(dev, BTN_GRIPL2, data[18] & BIT(3));
+		break;
 
-		/* buttons A,B,X,Y */
-		input_report_key(dev, BTN_A,	data[4] & BIT(4));
-		input_report_key(dev, BTN_B,	data[4] & BIT(5));
-		input_report_key(dev, BTN_X,	data[4] & BIT(6));
-		input_report_key(dev, BTN_Y,	data[4] & BIT(7));
-
-		/* digital pad */
-		if (xpad->mapping & MAP_DPAD_TO_BUTTONS) {
-			/* dpad as buttons (left, right, up, down) */
-			input_report_key(dev, BTN_DPAD_LEFT, data[5] & BIT(2));
-			input_report_key(dev, BTN_DPAD_RIGHT, data[5] & BIT(3));
-			input_report_key(dev, BTN_DPAD_UP, data[5] & BIT(0));
-			input_report_key(dev, BTN_DPAD_DOWN, data[5] & BIT(1));
-		} else {
-			input_report_abs(dev, ABS_HAT0X,
-					!!(data[5] & 0x08) - !!(data[5] & 0x04));
-			input_report_abs(dev, ABS_HAT0Y,
-					!!(data[5] & 0x02) - !!(data[5] & 0x01));
-		}
+	case PKT_XBE2_FW_5_EARLY:
+		if (len < 24)
+			return;
 
-		/* TL/TR */
-		input_report_key(dev, BTN_TL,	data[5] & BIT(4));
-		input_report_key(dev, BTN_TR,	data[5] & BIT(5));
-
-		/* stick press left/right */
-		input_report_key(dev, BTN_THUMBL, data[5] & BIT(6));
-		input_report_key(dev, BTN_THUMBR, data[5] & BIT(7));
-
-		if (!(xpad->mapping & MAP_STICKS_TO_NULL)) {
-			/* left stick */
-			input_report_abs(dev, ABS_X,
-					(__s16) le16_to_cpup((__le16 *)(data + 10)));
-			input_report_abs(dev, ABS_Y,
-					~(__s16) le16_to_cpup((__le16 *)(data + 12)));
-
-			/* right stick */
-			input_report_abs(dev, ABS_RX,
-					(__s16) le16_to_cpup((__le16 *)(data + 14)));
-			input_report_abs(dev, ABS_RY,
-					~(__s16) le16_to_cpup((__le16 *)(data + 16)));
-		}
+		/*
+		 * Mute paddles if controller has a custom mapping applied.
+		 * Checked by comparing the current mapping
+		 * config against the factory mapping config.
+		 */
+		if (data[23] != 0)
+			data[22] = 0;
 
-		/* triggers left/right */
-		if (xpad->mapping & MAP_TRIGGERS_TO_BUTTONS) {
-			input_report_key(dev, BTN_TL2,
-					(__u16) le16_to_cpup((__le16 *)(data + 6)));
-			input_report_key(dev, BTN_TR2,
-					(__u16) le16_to_cpup((__le16 *)(data + 8)));
-		} else {
-			input_report_abs(dev, ABS_Z,
-					(__u16) le16_to_cpup((__le16 *)(data + 6)));
-			input_report_abs(dev, ABS_RZ,
-					(__u16) le16_to_cpup((__le16 *)(data + 8)));
-		}
+		/*
+		 * Elite Series 2 5.x firmware paddle bits
+		 * (before the packet was split)
+		 */
+		input_report_key(dev, BTN_GRIPR, data[22] & BIT(0));
+		input_report_key(dev, BTN_GRIPR2, data[22] & BIT(1));
+		input_report_key(dev, BTN_GRIPL, data[22] & BIT(2));
+		input_report_key(dev, BTN_GRIPL2, data[22] & BIT(3));
+		break;
+	}
+}
 
-		/* Profile button has a value of 0-3, so it is reported as an axis */
-		if (xpad->mapping & MAP_PROFILE_BUTTON)
-			input_report_abs(dev, ABS_PROFILE, data[34]);
-
-		/* paddle handling */
-		/* based on SDL's SDL_hidapi_xboxone.c */
-		if (xpad->mapping & MAP_PADDLES) {
-			if (xpad->packet_type == PKT_XBE1) {
-				/* Mute paddles if controller has a custom mapping applied.
-				 * Checked by comparing the current mapping
-				 * config against the factory mapping config
-				 */
-				if (memcmp(&data[4], &data[18], 2) != 0)
-					data[32] = 0;
-
-				/* OG Elite Series Controller paddle bits */
-				input_report_key(dev, BTN_GRIPR, data[32] & BIT(1));
-				input_report_key(dev, BTN_GRIPR2, data[32] & BIT(3));
-				input_report_key(dev, BTN_GRIPL, data[32] & BIT(0));
-				input_report_key(dev, BTN_GRIPL2, data[32] & BIT(2));
-			} else if (xpad->packet_type == PKT_XBE2_FW_OLD) {
-				/* Mute paddles if controller has a custom mapping applied.
-				 * Checked by comparing the current mapping
-				 * config against the factory mapping config
-				 */
-				if (data[19] != 0)
-					data[18] = 0;
-
-				/* Elite Series 2 4.x firmware paddle bits */
-				input_report_key(dev, BTN_GRIPR, data[18] & BIT(0));
-				input_report_key(dev, BTN_GRIPR2, data[18] & BIT(1));
-				input_report_key(dev, BTN_GRIPL, data[18] & BIT(2));
-				input_report_key(dev, BTN_GRIPL2, data[18] & BIT(3));
-			} else if (xpad->packet_type == PKT_XBE2_FW_5_EARLY) {
-				/* Mute paddles if controller has a custom mapping applied.
-				 * Checked by comparing the current mapping
-				 * config against the factory mapping config
-				 */
-				if (data[23] != 0)
-					data[22] = 0;
+static void xpadone_process_input(struct usb_xpad *xpad,
+				  unsigned char *data, u32 len)
+{
+	struct input_dev *dev = xpad->dev;
 
-				/* Elite Series 2 5.x firmware paddle bits
-				 * (before the packet was split)
-				 */
-				input_report_key(dev, BTN_GRIPR, data[22] & BIT(0));
-				input_report_key(dev, BTN_GRIPR2, data[22] & BIT(1));
-				input_report_key(dev, BTN_GRIPL, data[22] & BIT(2));
-				input_report_key(dev, BTN_GRIPL2, data[22] & BIT(3));
-			}
-		}
+	if (len < 18)
+		return;
+
+	/* menu/view buttons */
+	input_report_key(dev, BTN_START,  data[4] & BIT(2));
+	input_report_key(dev, BTN_SELECT, data[4] & BIT(3));
+	if (xpad->mapping & MAP_SHARE_BUTTON) {
+		u32 offset = (xpad->mapping & MAP_SHARE_OFFSET) ? 26 : 18;
+
+		if (len >= offset)
+			input_report_key(dev, KEY_RECORD, data[len - offset] & BIT(0));
+	}
+
+	/* buttons A,B,X,Y */
+	input_report_key(dev, BTN_A,	data[4] & BIT(4));
+	input_report_key(dev, BTN_B,	data[4] & BIT(5));
+	input_report_key(dev, BTN_X,	data[4] & BIT(6));
+	input_report_key(dev, BTN_Y,	data[4] & BIT(7));
+
+	/* digital pad */
+	if (xpad->mapping & MAP_DPAD_TO_BUTTONS) {
+		/* dpad as buttons (left, right, up, down) */
+		input_report_key(dev, BTN_DPAD_LEFT, data[5] & BIT(2));
+		input_report_key(dev, BTN_DPAD_RIGHT, data[5] & BIT(3));
+		input_report_key(dev, BTN_DPAD_UP, data[5] & BIT(0));
+		input_report_key(dev, BTN_DPAD_DOWN, data[5] & BIT(1));
+	} else {
+		input_report_abs(dev, ABS_HAT0X,
+				 !!(data[5] & 0x08) - !!(data[5] & 0x04));
+		input_report_abs(dev, ABS_HAT0Y,
+				 !!(data[5] & 0x02) - !!(data[5] & 0x01));
+	}
+
+	/* TL/TR */
+	input_report_key(dev, BTN_TL,	data[5] & BIT(4));
+	input_report_key(dev, BTN_TR,	data[5] & BIT(5));
+
+	/* stick press left/right */
+	input_report_key(dev, BTN_THUMBL, data[5] & BIT(6));
+	input_report_key(dev, BTN_THUMBR, data[5] & BIT(7));
+
+	if (!(xpad->mapping & MAP_STICKS_TO_NULL)) {
+		/* left stick */
+		input_report_abs(dev, ABS_X,
+				 (__s16)le16_to_cpup((__le16 *)(data + 10)));
+		input_report_abs(dev, ABS_Y,
+				 ~(__s16)le16_to_cpup((__le16 *)(data + 12)));
+
+		/* right stick */
+		input_report_abs(dev, ABS_RX,
+				 (__s16)le16_to_cpup((__le16 *)(data + 14)));
+		input_report_abs(dev, ABS_RY,
+				 ~(__s16)le16_to_cpup((__le16 *)(data + 16)));
+	}
 
-		do_sync = true;
+	/* triggers left/right */
+	if (xpad->mapping & MAP_TRIGGERS_TO_BUTTONS) {
+		input_report_key(dev, BTN_TL2,
+				 (__u16)le16_to_cpup((__le16 *)(data + 6)));
+		input_report_key(dev, BTN_TR2,
+				 (__u16)le16_to_cpup((__le16 *)(data + 8)));
+	} else {
+		input_report_abs(dev, ABS_Z,
+				 (__u16)le16_to_cpup((__le16 *)(data + 6)));
+		input_report_abs(dev, ABS_RZ,
+				 (__u16)le16_to_cpup((__le16 *)(data + 8)));
 	}
 
-	if (do_sync)
-		input_sync(dev);
+	/* Profile button has a value of 0-3, so it is reported as an axis */
+	if ((xpad->mapping & MAP_PROFILE_BUTTON) && len >= 35)
+		input_report_abs(dev, ABS_PROFILE, data[34]);
+
+	if (xpad->mapping & MAP_PADDLES)
+		xpadone_process_paddles(xpad, data, len);
+
+	input_sync(dev);
+}
+
+static void xpadone_process_packet(struct usb_xpad *xpad, u16 cmd, unsigned char *data, u32 len)
+{
+	if (len < 4)
+		return;
+
+	switch (data[0]) {
+	case GIP_CMD_VIRTUAL_KEY:
+		xpadone_process_virtual_key(xpad, data, len);
+		break;
+
+	case GIP_CMD_FIRMWARE:
+		xpadone_process_firmware(xpad, data, len);
+		break;
+
+	case GIP_CMD_ANNOUNCE:
+		xpadone_process_announce(xpad);
+		break;
+
+	case GIP_CMD_INPUT:
+		xpadone_process_input(xpad, data, len);
+		break;
+	}
 }
 
 /*

base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.43.0

