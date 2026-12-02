Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796236763;
	b=2w2nQfRXTL9NxjU5MRuUSRXPYbidRVOcia7hCCIo+tVc+MKtgyuFhbuUJxLqkRA7W97k
	 1Mgg9BAK7shrczEznFD2qUklvyN9i5SjoSXpwflO7Qx/6ZhYGnHqNZ92QdCV9Ma8glmAH
	 v+3GkgWBOzTg8J80L16OT2viAA5cxmvJVtvdWAfXbxuPhNsGAdv6JT6EySfBUxmqOBqBV
	 rSDnFDSRhoX9gf2k2DqWj9pHHvnH4ajYSbv/c1lZ1zbvfvSOjBBmCxQ4O6JKraD9maieR
	 HjzTV7m2mrwUyVZF/Rq7RDUoNdKnvvLu6rDaonXblbFRsIHkn3IxekWmdCYJK8rpi+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236763;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=4P4IUHYo3UYNoOyKFe2MD9yztezk415GEhV/vrnqIgQ=;
	b=TWTZ6Lp5PYt9db0a88g8xhP/jZwsDsjuacl7PtUmTGbTjY+ooshyNC3UmdHAIX521OV9
	 Mg5BS0J7mDZ8zcUeRn0Bo4oV0aYZDzhSSOerscP2QiQ+k+1Adi30I8GXDFrLem2dW4cJp
	 ZUnzFYtcqzelFR0/QBWai3pTUb7SpygSsR7IpBKEoeFeTwktmzKgOw+jxH0HrO/F4BIVD
	 Jj+Qul2DAZDouTGxH+Te8mI+gECNEl6I8qwNMpZ7mw/BrIDa9mL5EfwQqmW1fwBbqiQu9
	 AXSsL4ZJXjDUWeRtNHibpvH+NCVMczhytCEQqisjXqwZBFWKupM/iDYEaABctJgMCAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=IlLyGzDE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
Received: from sender6-pp-f112.zoho.com (sender6-pp-f112.zoho.com [165.173.180.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FAF1606A6AE;
	Wed,  2 Dec 2026 18:39:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FAF1606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=IlLyGzDE
ARC-Seal: i=1; a=rsa-sha256; t=1796236457; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=NG9lPahS0mMQ8Yu4A7d7zBo4GnxORsVxCyCCxezUT+txqgJpUBEzhj+362Q1ENy+LB4pS4VyeUnkX0H5IqXhh6ReKZs9hoVfGAHqf+APPqanqs+o1EB2btG5KqacYxFiSaWKt9FuL2+tF7130l3zTltIwNNXSnx8xVuci/9QxSA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796236457; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=4P4IUHYo3UYNoOyKFe2MD9yztezk415GEhV/vrnqIgQ=; 
	b=CCBTTiHmzjEu6vum4dySapuZmi1LxMKVEWcjahFZtY3VgAexIpxs8uSVyOa+nHHEnTV5xPt/6GHx0dxAPM/1aVOR1HuwxdvMmCulBHitM+ka8oDpB8XGYt5CmC1gRnCABj+JY5v53RTP+yEgIgl9Fs/1LO+h2EFiMIVzSXgZbcs=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=IlLyGzDE/0a8mv9rL4dSosla7PRtJQU7S18bCxH5yIpAljR1fwK6leHTfxnbTGVw41ts1bFmLq+vAM+5YlMx3ZFEXCQwy1DrgYZnNoedshb2hTR1eE2hPnoDVAdi7WEDeJ3xkWhMPk2OIniKlC7QIDKrpD+Gd6xCWApDl7xK0vFNhDiHkwEJphsYUqnH8LI4fiJ/v2lMSwhcKv0ouz+nAedOLqbHfMMOcutV2+AQFzf+zUQv19gFpoZrOqte87EYH+EcMoSG2mD7EeylcLeyiWi0N++mxYds/QY/xE79YtV3tKMWPgFJbgO4AQ/dqgNKfIgGgeWCuzSIIW/+ceAjgw==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=4P4IUHYo3UYNoOyKFe2MD9yztezk415GEhV/vrnqIgQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 17962364552260.3056743871343315;
	Wed, 2 Dec 2026 10:34:15 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Thu, 03 Dec 2026 02:33:28 +0800
Subject: [PATCH v6 12/13] HID: haptic: Add HID_HAPTIC_QUIRK_NO_RETRIGGER to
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
Message-Id: <20261203-hid-haptic-kmod-v6-12-95a1273b9e40@rong.moe>
References: <20261203-hid-haptic-kmod-v6-0-95a1273b9e40@rong.moe>
In-Reply-To: <20261203-hid-haptic-kmod-v6-0-95a1273b9e40@rong.moe>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Angela Czubak <aczubak@google.com>, Henrik Rydberg <rydberg@bitmath.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Aaron Erhardt <aer@tuxedocomputers.com>, linux-input@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Rong Zhang <i@rong.moe>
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
index f3118876d1b2..0b75dff9fcc7 100644
--- a/drivers/hid/hid-haptic.c
+++ b/drivers/hid/hid-haptic.c
@@ -28,6 +28,9 @@ static u32 hid_haptic_match_quirks(struct hid_device *hdev)
 
 	quirks = id ? id->driver_data : 0;
 
+	if (quirks & HID_HAPTIC_QUIRK_NO_RETRIGGER)
+		hid_notice(hdev, "Device does not support retriggering\n");
+
 	return quirks;
 }
 
@@ -287,6 +290,11 @@ static int hid_haptic_upload_effect(struct input_dev *dev, struct ff_effect *eff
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
index 3464766def08..044f91851357 100644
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

