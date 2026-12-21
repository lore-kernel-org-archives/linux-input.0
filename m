Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865467;
	b=RYwZpE74HHoAfrYYmAds5PYD17EVvgbbp3MPq3KUUJaQ6Z4Ji39zAvF9rMwnzMCBifPE
	 2PuvhdaKd97yPUv9WM9+pkGCnLo+ndqNEV3RbaMTCKkNDU2XDJ3NAczeeQtBihsTARtM7
	 r3SP8qOGtycIbVB8oScsy6JMMKctO+HaWDRKl01f2s+nMTN+wyq7SuqOIcBeNBsGHW+8S
	 OsC0bGUMvxlje8cJTsYoWdGuSuo0O8Ce6dX2PDVM5hmKoIDzSy0NcUWK8viOchB/9FT+z
	 jIVXDBX7/T1/YMTIwVev4Q9zaZxZycoCO7aqGUuaFsxljI4tT9OrSdRFzLAnXZeSUIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Pox5IiaKaVMKHZw1lh1ekpyMjynDpru9bW0hoT1hywE=;
	b=nK/80ozi/CMuT6sMTbAOAgsgKec7dsT9pKOgW5ugyJXKvdGu8OiSA0sHml0OO38c1yAB
	 HoXIAc2Rtiu8hnoA/Ppjex8qXTTzzrT52NvW2i/Qwg2WtDQnOtzF4iox4ci1jJMQcnF8X
	 bP/zPp1V5cLrMLGtS1W67zNLvn4XEPdr2X8zJNFPgyPWoZ7JPU94c5aCQK92d+mlzWZcG
	 5aKaDxEPT4mAmkC1cdC7T3ByqjZwLJOGUFUjXkiSwWj7gnE/kjC+9TpJVIOU8l3eh7JlN
	 00oTZIDAUkoXO31m3ffXa8+kjjIr4h45Lj3qHWhRrvrKD9kCS2ehywLpMP8K8N6MqJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=DOi2kJCA;
	arc=none smtp.remote-ip=209.85.222.45
Received: from mail-ua1-f45.google.com (mail-ua1-f45.google.com [209.85.222.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF21606A689
	for <linux-input@vger.kernel.org>; Mon, 21 Dec 2026 15:04:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFF21606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=DOi2kJCA
Received: by mail-ua1-f45.google.com with SMTP id a1e0cc1a2514c-9a35fe7a00dso287893241.2
        for <linux-input@vger.kernel.org>; Mon, 21 Dec 2026 07:04:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797865466; x=1798470266; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pox5IiaKaVMKHZw1lh1ekpyMjynDpru9bW0hoT1hywE=;
        b=DOi2kJCA/q9tYYfwXnM6NKmuasEbRE9FGlSI12iEAK+ROhpnB8C2yyHHGlUtd4MTz0
         vwdFeF7nEvj8kDMM354hYB3yTJS5sKhT8YCcV9URvNfA2j0JCadX5TuJ6z5seyZkYEgA
         ghuJjwfNERYtW+IsolYtSI0VEhfm9OTS3jVSc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865466; x=1798470266;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pox5IiaKaVMKHZw1lh1ekpyMjynDpru9bW0hoT1hywE=;
        b=Dy9qCc67+bRNso1+FW4V6XBdgyn/dm7jRmCtFzcOLpEk2N1bbQiLbyDFMI9kmTe1ml
         o4IQB/GIF3aOfY0+675DFuzH94g+vKzk/w3fyOYW9K8UmwBE5BWXvLASAM8BsmrlEWu+
         4vhNwRNtyd87KgPL6o1MbBHhlkqFw24h5TQLbDBaha053UOJpgOUC9oHVWvZD6h+0FZz
         Y/S94557Sq1Fjqo/5k5j0yvmvappOTyI3GcunqHTMzKytHr0r4hVFdVuG7CUJFyLr/qc
         lFXWXaoVj+/eq+f0OgREC4VrdtxWuMJzgHhsfQSZS1i0F4owAPqfIYPOJDYB+WlriY7e
         HhEw==
X-Forwarded-Encrypted: i=1; AL+hErHNucwyYR3vThc8bCuErAEdZUOw173xc/dPmuAxa6HwJekrui/Tr4Gei+oQ7K4KUWyKLWAsG6wxrZwOeA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGPkoTHYw/E0AaeoaUl5N9SKXbJmYPxFKik/5Xw3eHgYBbXio8+
	2ogNMsoPk3QALSIGieL28Gu42Q+poVYV0lDNdb6UsKkuv7+GYggdBnKd30G/aMxoxw==
X-Gm-Gg: AZFdTZcUK1e5CrVQw+OuWOzS2ViU/mmOXdn1AgK4+glyv8KKrd78OlFaOc4UEZgNdgX
	vsUefqXXrYQzdkgA1hSEK/DjUg3fA4o/XT/1E83YgNgGIh+zzx8+D2Qb9xpmcYsOf4h4MGG9Mdl
	Ual2vn7DRpsZCF25+w/wOse6cXkpNOBweZEgQURr/aBucieVyMQIKCPqQ5r4oEuC9cwidy8Fx61
	JYntMS6UXr7UVtvknSl70D0+bQlKtQtgM17iO4G3RGISWY1Vfc8S6gRbEp64iqo39JAZsh8Ggj+
	z8OLYVPcFEVODOSNGAjPf2enePmBUAsCxGxDcVbURZSmk2jXz++HxZ0se4+iskg6g6DRfgHpMap
	N+3QxC3OxokWtKT+Be6FX8TGGAeQcbz+VIBp3a4oJA4iu6MObIL2T+TaiuwdyWahi/96Gth1ez9
	AXRbFtiDrhmYXMGm3ptSsyOQNg7wKfp9p8Fyw64lHx660yRtvwUNah8TtZ2jwKJgAJMraB/Y7tA
	KaY9psRSrIJ9Hn2OMtk7DUrgzfiOTwPe6vqx8kzJD9t37LOz6hxGYXA0ihffPM/4Ksv1nlPfH2A
	bZqxVdizKeDTR0fsnIY+3SxdzvvVIj31eeDvX7eG0xv10cJN+DSu2b6eaFTrYdfwUB/A4OLyYgw
	46eaf+fRvuxNIBCu7UaTigEQWQJkveiE3xlus
X-Received: by 2002:a05:6102:161f:b0:7db:58dd:b9cc with SMTP id ada2fe7eead31-7dd908c4c18mr2142396137.31.1797865465941;
        Mon, 21 Dec 2026 07:04:25 -0800 (PST)
Received: from seobrien.c.googlers.com.com (217.179.85.34.bc.googleusercontent.com. [34.85.179.217])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd908f8bd3sm2324730137.9.2026.12.21.07.04.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:04:25 -0800 (PST)
From: "Sean O'Brien" <seobrien@chromium.org>
X-Google-Original-From: Sean O'Brien <seobrien@google.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Angela Czubak <aczubak@google.com>,
	Jonathan Denose <jdenose@google.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sean O'Brien <seobrien@google.com>
Subject: [PATCH v2 2/2] HID: haptic: restore autonomous mode on init
Date: Mon, 21 Dec 2026 15:04:04 +0000
Message-ID: <20261221150404.2791769-3-seobrien@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261221150404.2791769-1-seobrien@google.com>
References: <20261221150404.2791769-1-seobrien@google.com>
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

Some haptic touchpads persist host-controlled mode across reboots. If
such a device was previously put into host-controlled mode (Auto Trigger
set to WAVEFORM_STOP), hid_haptic_feature_mapping() caches
HID_HAPTIC_ORDINAL_WAVEFORMSTOP as default_auto_trigger at probe time,
preventing switch_mode(..., HID_HAPTIC_MODE_DEVICE) from restoring
autonomous click haptics. Even without a userspace FF_HAPTIC session,
the touchpad remains stuck in host-controlled mode until Auto Trigger is
explicitly written back.

When default_auto_trigger is initialized to WAVEFORM_STOP and the device
advertises a WAVEFORM_PRESS ordinal in its Waveform List, fall back to
press_ordinal and call switch_mode(..., HID_HAPTIC_MODE_DEVICE) in
hid_haptic_init() so the hardware starts in autonomous mode matching the
driver's initial mode. Keep switch_mode() inside the fallback branch so
we do not overwrite the Auto Trigger feature report if the initial
HID_REQ_GET_REPORT failed or was skipped (e.g. HID_QUIRK_NOGET).

Fixes: ff66b8eebbab ("HID: haptic: add hid_haptic_switch_mode")
Signed-off-by: Sean O'Brien <seobrien@google.com>
---
Changes in v2:
- Move switch_mode() inside the WAVEFORM_STOP fallback branch so a
  failed or skipped initial HID_REQ_GET_REPORT (e.g. HID_QUIRK_NOGET)
  cannot overwrite the Auto Trigger feature report with zeros (reported
  by Sashiko AI review).

 drivers/hid/hid-haptic.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
index 9497ecc8361af..fd6bafe93e039 100644
--- a/drivers/hid/hid-haptic.c
+++ b/drivers/hid/hid-haptic.c
@@ -456,6 +456,15 @@ int hid_haptic_init(struct hid_device *hdev,
 	for (r = 0; r < haptic->auto_trigger_report->maxfield; r++)
 		parse_auto_trigger_field(haptic, haptic->auto_trigger_report->field[r]);
 
+	if (haptic->default_auto_trigger == HID_HAPTIC_ORDINAL_WAVEFORMSTOP &&
+	    haptic->press_ordinal) {
+		dev_warn(&hdev->dev,
+			 "Auto trigger initialized to WAVEFORM_STOP, falling back to WAVEFORM_PRESS (%u)\n",
+			 haptic->press_ordinal);
+		haptic->default_auto_trigger = haptic->press_ordinal;
+		switch_mode(hdev, haptic, HID_HAPTIC_MODE_DEVICE);
+	}
+
 	haptic->input_dev = dev;
 	haptic->manual_trigger_report_len =
 		hid_report_len(haptic->manual_trigger_report);
-- 
2.98.0.rc2.307.g244b56dba8-goog

