Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797629065;
	b=0NbtAYbjX7dbnC5S939B6lnE4lMm5d0+GCOT7bRkGGrjYh/iWVROkBQI2bSjrQTAqN8r
	 PIFloezWXupv1VLFVD05b/yhbMs0cdFt/JENnXbj5/cqhuPe7Tzlx8Bxp+QGrI+/aspdC
	 FqxA0OurVdgddbAS90tjK32ztenT80Xw9IvUIZ+qKJm7d+5po9T0QIAxhdh5lJAFvu3aO
	 bVArlhgKkgavQvjz9KZhL8/COzICbOPaKOU6ilSbEdb+Vb0TOrI/kCp7yAyOkgtExsKoq
	 bQZQ3QOWVHSS343VpEy4JOslppvgocNJEOa0QOE/JdyrW06Urfp7x3Bv9C3D5wv+UeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=kfrUvrjxXaD0u/mnASbq4TVMFHJsBWUFzp7qhI8OS/c=;
	b=RbG6SHaEdE9S39gSES+jEpxXwVAp4yxhNKgGen1BZp205LzX/97GqJVPS5elRe/W4ygx
	 24KbHUh16IsVoSm/nsSbHr6dqAR1t64qhRkmahFi7WV/WanNsfvovOmLB4JXqazk1ioHg
	 ulPcrxNNhRoHqO4Lk2C9+m0bNqyghZBzBTkqxbLp7vgzLzNM9wTslYxCIvBrO3cKYjLjW
	 rhy/r6KtDW95/iyfcN+ZdW9fuVontQXd4kgFUsmbvkWb0De3dNM4hey1n69Jk+BUwiJYw
	 HR9NTroTzHIh0N5CbB0eEBOpju8p+Ue7d+8vSjGAdyrOhizwBW2hFw82VYTkW4aDvkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seobrien.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GP8ANa4+;
	arc=none smtp.remote-ip=209.85.160.199
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1373B606A32F
	for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 21:24:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1373B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seobrien.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GP8ANa4+
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e8d663d7aso53965771cf.0
        for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 13:24:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797629063; x=1798233863; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kfrUvrjxXaD0u/mnASbq4TVMFHJsBWUFzp7qhI8OS/c=;
        b=GP8ANa4+Dx37vrieDu3pntqkuqMCRYanoqXfjKJFOq0yy0elTJkUhe7AY+2/6qWOoa
         1Sm5ZsT1qsvjUX6Up91xeLbY3/FM0c0lL62xppfSGCGoRvNoalysIrBAw1OL6wmJGOAe
         FzpFfsKOWpQL9sf6Bz6UfTIpQBKPMdwqJBbbokYpMiLKH9jIqBDrNaNG7J67wh70lC+O
         uaWUmaPZODEkdpGlZdaPSxuy3EGY/ooLZ0ML+/gFCxwQJB/IdctIYzQZH+/4xYiLE2+A
         Fdr4PWQUGQ3mCvrTkVQYThcRuh3GBEe4m+BS6v0jxzG9Qrp5RyFKX3eiV7eJxadyGwmb
         6f2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797629063; x=1798233863;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kfrUvrjxXaD0u/mnASbq4TVMFHJsBWUFzp7qhI8OS/c=;
        b=C+cVxUE14BJVc4UnXXbCepi7dLFs0zvWYqfj9JAiOY4URz9jVIVFy02BLhqgwk5aPY
         Ww1qFWQKST+orydEs1qp1iP+r3l9LoceFvmZ2pPu73YZe8ffqScL0htWbx1OdbkM3zh2
         8QS12rme1t9lfDqvYSCfrsBgU8uDwbhgt29j/yUBTCWK/u2tAHJzT8sV+HMW/bAYFeiZ
         Tf0QHlRGKpEQyy9ydF/enxFrev/ApGOsf0+ulzGZ0riMRXkc/JsoQ67ZlxlzSNkGd+y6
         OZfgXnSoNgOovldb8y2jFFLaQjK1YkpRG1VX/GKUfsGtA+B+GOnfYf1Jl7UwhADzT9ee
         4rOQ==
X-Forwarded-Encrypted: i=1; AL+hErGPhsUxa5UqfdYeuxoA8SMbknXbcMNy1B0eduoHcBxd3+GkR6gVzL4ne1ERNvzHuygbnATVxWqPMfK9Pg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHkzpXLuNdkUT1uFXsV/ckD7HHM7qOalfBN/EPJLP6wDBfGI3UK
	flRDJ/5N295b5+T4/A3ShRKYg3XEG/ckZrjjVjjeznKylMQLXbQcd9Ia2nhKYVPjRIe/pBEaw/w
	ekahvGFQnJKBBAQ==
X-Received: from qtvf16.prod.google.com ([2002:ac8:6ed0:0:b0:55f:3788:df88])
 (user=seobrien job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622a:178a:b0:560:33bb:8b49 with SMTP id d75a77b69052e-56050b0f2a5mr123122721cf.58.1797629062760;
 Fri, 18 Dec 2026 13:24:22 -0800 (PST)
Date: Fri, 18 Dec 2026 21:24:10 +0000
In-Reply-To: <20261218212411.2729790-1-seobrien@google.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218212411.2729790-1-seobrien@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261218212411.2729790-2-seobrien@google.com>
Subject: [PATCH 1/2] HID: haptic: fix switching back to autonomous mode on
 effect erase
From: "Sean O'Brien" <seobrien@google.com>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: Angela Czubak <aczubak@google.com>, Jonathan Denose <jdenose@google.com>, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, "Sean O'Brien" <seobrien@google.com>
Content-Type: text/plain; charset="UTF-8"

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

