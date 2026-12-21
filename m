Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865465;
	b=ylm1hIETXNNkzhbTSGB4s8fY99+/+pA8RTu/IcjVM04WrlC9e5tOgtRLSLAx7IKh5CFq
	 TKxRwIJQesmsmRhkWrtmfq/USKELyhJ24mdFSGlIra5+2bOZw30tKNqHw4QKECuEad7IJ
	 yGC6k7fjokuPT6SAIQ5ffgNifyW91nwjL8Dz+FUmPcCOZNPUX+fwj0ONI+bRHfKU2wpFL
	 Ww2Y0grS6fZfpkDEFljAjDay4ogmGhNPeWOFHTkwlBMulxDSnUgLNwizxxDUP6gNc0yBo
	 pe04oihdZRMmHfgYFQ8RmjNjuIj+iI9Ot9MepWnHKwPCd5NN6GYE8Q+1jYGHj/rQDqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kfrUvrjxXaD0u/mnASbq4TVMFHJsBWUFzp7qhI8OS/c=;
	b=fRQouhnhxU7Kc1PBrXvPJDh6aGhNKvz60JlsPOYEOmrwHCRtxjCuOMrWJXpIAuSbuHJT
	 mLtek7EN/8Eps0jQy0V4lZ49Jjaod2f96Oc7N/6iH5qwaAu2+V5Vtf39GpseprtAw3RUS
	 jKMopuPJNey7ubLHv0h1lehaYp7zicfvdINMLcirQhtj6hT2yxQ2EMIr0M7xVDOPTUC9L
	 +uJDSs/yNxK0nWj97BVjv+6aqi0u1y2s4gwgQq0m+S0RHjzlcsAqI2IW966ht9qFeAFDU
	 hmItjDV98BEIAI/6jER9EF+dLO/P4DEhR/UQHS6R7ZgC3OjnuM+8UPcaSLli9rpx2lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=aFu86pIl;
	arc=none smtp.remote-ip=209.85.217.52
Received: from mail-vs1-f52.google.com (mail-vs1-f52.google.com [209.85.217.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4530C606A688
	for <linux-input@vger.kernel.org>; Mon, 21 Dec 2026 15:04:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4530C606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=aFu86pIl
Received: by mail-vs1-f52.google.com with SMTP id ada2fe7eead31-7db2037c561so2188089137.0
        for <linux-input@vger.kernel.org>; Mon, 21 Dec 2026 07:04:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797865463; x=1798470263; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kfrUvrjxXaD0u/mnASbq4TVMFHJsBWUFzp7qhI8OS/c=;
        b=aFu86pIlzOoN39KvFZMkOQln4ATOLgnA4ch+qs3pS8mBs45UC7Ml++P1HU0Gbm0UaL
         kjt7smms9o4IPHXy+LnJYtvmE3XhasoT05O+eNO581zPF6y6E4J+X+5A7ux4W0uZogxP
         eMGyQMKR1JAZUng6ayhSZDchV94wpcArphq8U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865463; x=1798470263;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kfrUvrjxXaD0u/mnASbq4TVMFHJsBWUFzp7qhI8OS/c=;
        b=N03w0jR9uSD+KbLv6nDy3LVLstmuAHXPG2Gas7b0H7ZjF6TUoCnEe+Jy0J6I/sP/nH
         67RWmKDDDnuUMq4DBmLDOIMVmIFH/KmWQCpNetOVHUaT/+u0Yeuco02Sh3Lse8ycoXgG
         rCRVAsobHAqrXuLJnP8TTe88sePkXOenffpYKQtkt/d3u1i5SE3K1nu3nps0AEF8zNlb
         jbMzQ1otzF4owjGfbLkflugcFjGTXdvS3SJIIGE/Nho5poQN/UDeE2s3Jt4MOtPnbrRR
         2mhATgK1ZKzEATacdgb1zz6c/FUBnq9pfSdo2cicX/xA+I67PG0KwFjzhjMQVOkBWXWG
         IJKA==
X-Forwarded-Encrypted: i=1; AL+hErG/pTGzeZPFiJmZT5A+9WOLo7WqX9jh2LsqWWvcoZ74FYloqOhmB9k9h2pUVxwVncXsksJqjfpGSxTVyg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHKZUG0FVAFOAYryDY1GKjpKtBKL88lkf2FOkAZsPMrMN62ALbg
	bstcMV2VNJL4o4jdso9zZ4P6bRfNdLFOROwjQN0fyJw260aaxGBNMDPFWzlEKWXQPg==
X-Gm-Gg: AZFdTZew/R8vrBvgyhSr1pWk0qPgDn2b33v6yYfdhrYRnbKW5XY89Zc3FoA+7V4p7rz
	y5CCucDvqI54sD6+NIHQwRGxFE7QqjqS9+B/GWUyQfs2nHTdllDjq3X7EECPjNdKVNXPfZatS//
	vxju7uV5LO5PcIo5n+OLIe0nqjNVbOtoczT/FsGuPBGWS3kcc4RR+8LkPSGRfgMh72DQCAW4eEr
	d/z519Uhnxztut8/rdZUactGL6ZVM4glB9oZLkAPf6sDck+RzbAUJAh8n28Y1fyZqj5rXnL6LuS
	DA6G5rbSHZBWvyNXz5iOZmY/zASWzHV8AvX1qFejRBRxELGojvALGPK1QVm24u0QJHSXGc7Z1Fd
	17OGJ1XmcaFWH3HpI1DuFiRqzYoOrssZlndVaGLjiuibpFEMSexEZRgwahnh6xY+xAG1vv/hEZM
	8BGiWgjfJrFeLWPl1htrWAk9PCAAdYGpxMLkbs5w/x4x81EK/zByz+4Rtd1+0hDN4qLsb9Rwoia
	BibdFhcHGauLxEtx5rr2FRlD1RSGwiYwBoLZYZTEPLp0S+QCSl1ZNZkAbZsl9B6tqWFalVRSRU2
	sO5A33patK8BBKs+uDeGE17z3LLmO3CW0sONHHtTPGmjTWcxH99FJqsJdXIAeFFt+HLqxRP+Mtn
	hUEQ7b6HMLIzzwU+RFoozupgEAJJBX653a+L1mQ==
X-Received: by 2002:a05:6102:cca:b0:7db:1611:4871 with SMTP id ada2fe7eead31-7dd9091d04cmr2485862137.31.1797865463161;
        Mon, 21 Dec 2026 07:04:23 -0800 (PST)
Received: from seobrien.c.googlers.com.com (217.179.85.34.bc.googleusercontent.com. [34.85.179.217])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd908f8bd3sm2324730137.9.2026.12.21.07.04.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:04:22 -0800 (PST)
From: "Sean O'Brien" <seobrien@chromium.org>
X-Google-Original-From: Sean O'Brien <seobrien@google.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Angela Czubak <aczubak@google.com>,
	Jonathan Denose <jdenose@google.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sean O'Brien <seobrien@google.com>
Subject: [PATCH v2 1/2] HID: haptic: fix switching back to autonomous mode on effect erase
Date: Mon, 21 Dec 2026 15:04:03 +0000
Message-ID: <20261221150404.2791769-2-seobrien@google.com>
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

hid_haptic_erase() calls effect_set_default(), which sets
effect.u.haptic.hid_usage to WAVEFORM_NONE, and then compares that same
local variable against WAVEFORM_RELEASE and WAVEFORM_PRESS. Both
branches are dead code, and even inside them switch_mode() was gated on
!ordinal, which is false whenever press/release waveforms exist. As a
result, erasing or flushing FF_HAPTIC effects never switches the
touchpad back from HID_HAPTIC_MODE_HOST to HID_HAPTIC_MODE_DEVICE.

Reset the erased effect's report buffer to WAVEFORM_NONE and check
whether any other active effect still uses WAVEFORM_PRESS or
WAVEFORM_RELEASE before switching back to HID_HAPTIC_MODE_DEVICE. Also
handle updating an existing press/release effect in-place to another
waveform in hid_haptic_upload_effect(), and wait for SET_REPORT
completion under auto_trigger_mutex in switch_mode() so back-to-back
mode transitions cannot race on the shared report field values.

Fixes: ff66b8eebbab ("HID: haptic: add hid_haptic_switch_mode")
Signed-off-by: Sean O'Brien <seobrien@google.com>
---
 drivers/hid/hid-haptic.c | 78 +++++++++++++++++++++-------------------
 1 file changed, 42 insertions(+), 36 deletions(-)

diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
index 9e50276c2dc56..9497ecc8361af 100644
--- a/drivers/hid/hid-haptic.c
+++ b/drivers/hid/hid-haptic.c
@@ -234,8 +234,30 @@ static void switch_mode(struct hid_device *hdev, struct hid_haptic_device *hapti
 
 	/* send the report */
 	hid_hw_request(hdev, rep, HID_REQ_SET_REPORT);
-	mutex_unlock(&haptic->auto_trigger_mutex);
+	hid_hw_wait(hdev);
 	haptic->mode = mode;
+	mutex_unlock(&haptic->auto_trigger_mutex);
+}
+
+static bool is_host_mode_usage(u16 hid_usage)
+{
+	return hid_usage == (HID_HP_WAVEFORMPRESS & HID_USAGE) ||
+	       hid_usage == (HID_HP_WAVEFORMRELEASE & HID_USAGE);
+}
+
+static bool has_host_mode_effect(struct ff_device *ff, int skip_id)
+{
+	int i;
+
+	for (i = 0; i < ff->max_effects; i++) {
+		if (i == skip_id || !ff->effect_owners[i])
+			continue;
+		if (ff->effects[i].type == FF_HAPTIC &&
+		    is_host_mode_usage(ff->effects[i].u.haptic.hid_usage))
+			return true;
+	}
+
+	return false;
 }
 
 static int hid_haptic_upload_effect(struct input_dev *dev, struct ff_effect *effect,
@@ -245,7 +267,6 @@ static int hid_haptic_upload_effect(struct input_dev *dev, struct ff_effect *eff
 	struct ff_device *ff = dev->ff;
 	struct hid_haptic_device *haptic = ff->private;
 	int i, ordinal = 0;
-	bool switch_modes = false;
 
 	/* If vendor range, check vendor id and page */
 	if (effect->u.haptic.hid_usage >= (HID_HP_VENDORWAVEFORMMIN & HID_USAGE) &&
@@ -268,15 +289,19 @@ static int hid_haptic_upload_effect(struct input_dev *dev, struct ff_effect *eff
 	fill_effect_buf(haptic, &effect->u.haptic, &haptic->effect[effect->id],
 			ordinal);
 
-	if (effect->u.haptic.hid_usage == (HID_HP_WAVEFORMPRESS & HID_USAGE) ||
-			effect->u.haptic.hid_usage == (HID_HP_WAVEFORMRELEASE & HID_USAGE))
-		switch_modes = true;
-
-	/* If device is in autonomous mode, and the uploaded effect signals userspace
-	 * wants control of the device, change modes
+	/*
+	 * Switch to host-controlled mode when userspace uploads a press or
+	 * release waveform, and switch back to autonomous mode if updating an
+	 * effect removes the last press or release waveform.
 	 */
-	if (switch_modes && haptic->mode == HID_HAPTIC_MODE_DEVICE)
-		switch_mode(hdev, haptic, HID_HAPTIC_MODE_HOST);
+	if (is_host_mode_usage(effect->u.haptic.hid_usage)) {
+		if (haptic->mode == HID_HAPTIC_MODE_DEVICE)
+			switch_mode(hdev, haptic, HID_HAPTIC_MODE_HOST);
+	} else if (old && is_host_mode_usage(old->u.haptic.hid_usage) &&
+		   haptic->mode == HID_HAPTIC_MODE_HOST &&
+		   !has_host_mode_effect(ff, effect->id)) {
+		switch_mode(hdev, haptic, HID_HAPTIC_MODE_DEVICE);
+	}
 
 	return 0;
 }
@@ -342,37 +367,18 @@ static void effect_set_default(struct ff_effect *effect)
 
 static int hid_haptic_erase(struct input_dev *dev, int effect_id)
 {
-	struct hid_haptic_device *haptic = dev->ff->private;
+	struct ff_device *ff = dev->ff;
+	struct hid_haptic_device *haptic = ff->private;
 	struct hid_device *hdev = input_get_drvdata(dev);
 	struct ff_effect effect;
-	int ordinal;
 
 	effect_set_default(&effect);
+	fill_effect_buf(haptic, &effect.u.haptic, &haptic->effect[effect_id],
+			HID_HAPTIC_ORDINAL_WAVEFORMNONE);
 
-	if (effect.u.haptic.hid_usage == (HID_HP_WAVEFORMRELEASE & HID_USAGE)) {
-		ordinal = haptic->release_ordinal;
-		if (!ordinal) {
-			ordinal = HID_HAPTIC_ORDINAL_WAVEFORMNONE;
-			if (haptic->mode == HID_HAPTIC_MODE_HOST)
-				switch_mode(hdev, haptic, HID_HAPTIC_MODE_DEVICE);
-		} else
-			effect.u.haptic.hid_usage = HID_HP_WAVEFORMRELEASE & HID_USAGE;
-
-		fill_effect_buf(haptic, &effect.u.haptic, &haptic->effect[effect_id],
-				ordinal);
-	} else if (effect.u.haptic.hid_usage == (HID_HP_WAVEFORMPRESS & HID_USAGE)) {
-		ordinal = haptic->press_ordinal;
-		if (!ordinal) {
-			ordinal = HID_HAPTIC_ORDINAL_WAVEFORMNONE;
-			if (haptic->mode == HID_HAPTIC_MODE_HOST)
-				switch_mode(hdev, haptic, HID_HAPTIC_MODE_DEVICE);
-		}
-		else
-			effect.u.haptic.hid_usage = HID_HP_WAVEFORMPRESS & HID_USAGE;
-
-		fill_effect_buf(haptic, &effect.u.haptic, &haptic->effect[effect_id],
-				ordinal);
-	}
+	if (haptic->mode == HID_HAPTIC_MODE_HOST &&
+	    !has_host_mode_effect(ff, effect_id))
+		switch_mode(hdev, haptic, HID_HAPTIC_MODE_DEVICE);
 
 	return 0;
 }
-- 
2.98.0.rc2.307.g244b56dba8-goog

