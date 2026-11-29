Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795975138;
	b=cgdMyA2+VAB5Chw0n4wK/yKDpLVQ+4ZapyS1WTQuYiatJR1V66txcO9qoxXMFR01jF32
	 nmvJn+N69K9FIjrkfOhfhQ4X7xUeqLGNihThiYwLnvSRgbCktmIC0IFAv/7lEpeO5QM12
	 CCLpKMmBFi20Rfwd/E+60Ixl1QUe1I1qxZi/djhZ1dKz18deDwybHEjwg+hGFPJEMBihR
	 SILuCYuzbbbCYUa78902oMK3LDFAWI10FI0dUNLYjfsFkf6fNHrJqIWJ47OhcVSHFajQp
	 TN2unupxBBryLKjYAb+pdwx83o5Fsa3I3TWS3Ob5yYJfkkD6eVVlylpFyOJAE8rVlug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975138;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=K+fp0OnNHTJfuZ4KN9sDkhq0wpmUN24HK/Vei6UBwf0=;
	b=bPe+TUA/0j2OBMCAwktvNd6rCu/AoL/tHFUwb25/VrML/zK9kJhXIGtX+mJWhnbijK8e
	 QS2drCDiXST8L/BxoI7CfIcdx/upK75mFcaSwVZeM9AvJN4LN/gxeZw1OF7gnkP5xRnYn
	 rUPEeagLyLbIpyeIN1+wUxIBymKybbgoiy3MV36wPpWibcK2JuRAa7iA/666w2d/ISVI3
	 DSx5Wlmc0f6bUr51crYae9RCaScmUKfG33CPD9G5ffLnuTzFi8a5i5HPblEonE7cRZbu1
	 TqkSoGRzU6UNE9CWa5FW2SPZB+v5o/tZ1uF4c1I42x9bOAdF7Y8hz/xdlgxje5dQBEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=IprIDqqn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
Received: from sender6-pp-f112.zoho.com (sender6-pp-f112.zoho.com [165.173.180.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA147606A6A5;
	Sun, 29 Nov 2026 17:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA147606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=IprIDqqn
ARC-Seal: i=1; a=rsa-sha256; t=1795974898; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=WlkcFf+j2r9n+YrMKYKroNWF8+Ov1utFnJrVD/stOBDKmqJPwgaTu9CSgu5EBDSCQqP/wqr+afyKX0VeHsoums0BMD27pij7dkiYv3P/oU1l3wyWmFQAr+Tjgy+85RLDbckdkKTHrcUCjJfJT4S4I4at1087iqlYTjBMH/bFSMs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1795974898; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=K+fp0OnNHTJfuZ4KN9sDkhq0wpmUN24HK/Vei6UBwf0=; 
	b=cKmGm3n9zsMTK3LvGtpX/eXFqTYHDjuY/P96WUffeZcwepWF/MB4BipKYYPthDZcF5FVv8HWnV41NQaSiHyc34s12FwV9SA8CCGpgU1X2a27DM7Cco70SNnaZDdRzulmLQCSfUUrVucAly7Hkpc8fLIYvJTlsGKSwVH/3aEvyqQ=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=IprIDqqn7gjy2nJEiVyQ0Ffj3GoL7Mm9CL+hVvgdeWgcxhawdlW6WBVhlMcdFy45Fh0Rg+w1CF7aMPnjQdXOIyffngUSse44YR4JBuBZxsf4zYNH+BAE0lrUYc6FB3yuhz8bE67ncQfEbQHxud3+y4AA1MzrS92NlkRLM2ldXGKAC3Fr8w86KYkRVfRiM6EjAqhuUjsCC221WGbALaahUcdAv6xqedpzKkr6TDrN6ejfuU5OvEjjf858Am8MDLs0jY9Q3oC73+YhhFEBROQ4Vs+iJZOGWfRQkQTleHUlTeKYIsLWhUpPpURMDx+9+Xg4lQVvQVEpf5iQTDaIqDFXWw==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=K+fp0OnNHTJfuZ4KN9sDkhq0wpmUN24HK/Vei6UBwf0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1795974897096147.93627008311523;
	Sun, 29 Nov 2026 09:54:57 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Mon, 30 Nov 2026 01:52:36 +0800
Subject: [PATCH v5 12/13] HID: haptic: Add HID_HAPTIC_QUIRK_NO_RETRIGGER to
 disable retriggering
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
Message-Id: <20261130-hid-haptic-kmod-v5-12-4903f73d8cac@rong.moe>
References: <20261130-hid-haptic-kmod-v5-0-4903f73d8cac@rong.moe>
In-Reply-To: <20261130-hid-haptic-kmod-v5-0-4903f73d8cac@rong.moe>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Angela Czubak <aczubak@google.com>, Henrik Rydberg <rydberg@bitmath.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Rong Zhang <i@rong.moe>
X-Mailer: b4 0.17-dev-ce4c1
X-ZohoMailClient: External

Some devices do not support retriggering. If the relevant fields are
set, they do not trigger at all, as if no FF effect is played.

Add a new quirk flag HID_HAPTIC_QUIRK_NO_RETRIGGER to zero the relevant
fields before filling the effect buf, so that faulty devices is always
triggered normally.

Signed-off-by: Rong Zhang <i@rong.moe>
---
 drivers/hid/hid-haptic.c | 8 ++++++++
 drivers/hid/hid-haptic.h | 2 ++
 2 files changed, 10 insertions(+)

diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
index 1c314c273316..a8762799249c 100644
--- a/drivers/hid/hid-haptic.c
+++ b/drivers/hid/hid-haptic.c
@@ -27,6 +27,9 @@ static u32 hid_haptic_match_quirks(struct hid_device *hdev)
 
 	quirks = id ? id->driver_data : 0;
 
+	if (quirks & HID_HAPTIC_QUIRK_NO_RETRIGGER)
+		hid_notice(hdev, "Device does not support retriggering\n");
+
 	return quirks;
 }
 
@@ -286,6 +289,11 @@ static int hid_haptic_upload_effect(struct input_dev *dev, struct ff_effect *eff
 	if (ordinal < 1)
 		return -EINVAL;
 
+	if (haptic->quirks & HID_HAPTIC_QUIRK_NO_RETRIGGER) {
+		effect->u.haptic.repeat_count = 0;
+		effect->u.haptic.retrigger_period = 0;
+	}
+
 	/* Fill the buffer for the effect id */
 	fill_effect_buf(haptic, &effect->u.haptic, &haptic->effect[effect->id],
 			ordinal);
diff --git a/drivers/hid/hid-haptic.h b/drivers/hid/hid-haptic.h
index 350948ae6866..cc6d8e2e5e71 100644
--- a/drivers/hid/hid-haptic.h
+++ b/drivers/hid/hid-haptic.h
@@ -19,6 +19,8 @@
 #define HID_HAPTIC_MODE_DEVICE 0
 #define HID_HAPTIC_MODE_HOST 1
 
+#define HID_HAPTIC_QUIRK_NO_RETRIGGER	BIT(0)
+
 struct hid_haptic_effect {
 	u8 *report_buf;
 	struct input_dev *input_dev;

-- 
2.55.0

