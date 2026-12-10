Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796926033;
	b=fJuj4g1BNHS+NsbomXem6YEDzpmmn1LDDnFeRgz++KbDgHneZYyF11GcM43aCNhloDX5
	 FA9naTizGzKBRqY1IYkpnwmZ15SbgZ7qqsmXxHP7us1tRq4W3vByG7XVedbRTqX5PG9Ei
	 uw60nO7cejwXO3H8KO0+UpBmFaCtp5HsQa8hUmjXMCcyXbryiV/HmAgtuL+jZv6NmpSzY
	 TWDZsC+HKQAa6/psifaKUMsL2RvVWSGMIQbYei2AYELFKx30hvVGDFUIFzxLDmoGTT0rT
	 BeG/DAZeMALRb4BxDqAStKJmJUExUh2C4/VpBQWw6Q4R95c1fdyGAAP/AKg9DdGNWxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926033;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=BzlN/5mSjMR9SGgQlcZr8XFiiJJymwg9r+HLEfBnphI=;
	b=PX35OMhiY0eWH5RVVPYCANGvGJlIIw6JNbAjay8FX4CZqyIGErCqWWTdpGNkcMKx6wZ0
	 ehrwecpcFiUy45LvOC+P2DsC0wCmcGaKVpy9AaOXYnwnbMn4tx+PZFhF4hwdzEyPWysGW
	 A/o1r26tAu2qHJbhWhyUl7kOG7duqe2Q59mH7K/uls1wZ7H0/5pLxYBbHH+lQpCjvKiyO
	 6mocBXO5f15TQkZBoPdkW2XIBJUGmPrKiTwWc8ZYxZkNTF+q3H6TO15C/B3SlUpG0DQ99
	 p7GcJSX+Nh1OLo9ORGMxw4jDcAOw6iIk+OQ3U0PPXjDsZJ3ZNxBVm43GjkO/9AtsQuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=qAvaPT8B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 173BE606A68B;
	Thu, 10 Dec 2026 18:07:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 173BE606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=qAvaPT8B
ARC-Seal: i=1; a=rsa-sha256; t=1796925891; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=l2ZZyAUVVRt8U8Bg8RZTuEj6AN6I1v6PG7ca5g1AKXRgjcl/oIm5WOM7RCu9cxzgBw+JsAZnMojvmJDF7BPE2MCjQcPFjHB1RieeXgEeCPnE5LOMoaclLc5SSBMV9Bg6wkGlPP/PZ8LkjXjr2mupHd9GSQ9SsELn0xbvaggihB4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796925891; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=BzlN/5mSjMR9SGgQlcZr8XFiiJJymwg9r+HLEfBnphI=; 
	b=LfTfNh61JZ9rGGY4duKRrxbOy2e7hebh7VPYnevCMcnsaJI24PSFCwsJsO81wMQgthqUxxhkNhYZE09+0YfwSfq2ncaYx0MGIu0JilrffIeNWvvvdWiPxniYk1x4Z1krYuT4/RTcotOZZ2mvOyfMzwxLy4kHKCKzAlyupPn884I=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=qAvaPT8BBCLOhw0ze/uGJiX3JfyWfLXSK2v0fyM0VhjQUjMpfiXafLIhCHXU97TChYxW16BgEwIdxEgJlchhEmmIYg7xmld9w6Gw2m0/IXI43bZ76cM1vqRSncwkt6jsCPFYam10wsCMDDqJog3fA8kCntLdr7Gd2ZhVXua6WqOzSsTXi0dWxXVKzJwMMBgszErArAtHNn8vkLbBABrgBQVMO0wM3ftCcf6RVoXBgkuijwGhol21PO5qLggDaZHIYjIqQHmPAIvLR1GlDkpzfwRGTFpyOl6zKwYTAknl49+CubhYph3WewU/wcn9/iHh6vh0u30MbM1uGYEJuo+XMQ==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=BzlN/5mSjMR9SGgQlcZr8XFiiJJymwg9r+HLEfBnphI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796925862928677.5759924473065;
	Thu, 10 Dec 2026 10:04:22 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Fri, 11 Dec 2026 02:01:24 +0800
Subject: [PATCH v8 14/15] HID: haptic: Add HID_HAPTIC_QUIRK_NO_RETRIGGER to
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
Message-Id: <20261211-hid-haptic-kmod-v8-14-5cdd4ade6c42@rong.moe>
References: <20261211-hid-haptic-kmod-v8-0-5cdd4ade6c42@rong.moe>
In-Reply-To: <20261211-hid-haptic-kmod-v8-0-5cdd4ade6c42@rong.moe>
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
index b88bc3d33f1e..5ced0d9d8398 100644
--- a/drivers/hid/hid-haptic.c
+++ b/drivers/hid/hid-haptic.c
@@ -50,6 +50,9 @@ static u32 hid_haptic_match_quirks(struct hid_device *hdev)
 
 	quirks = id ? id->driver_data : 0;
 
+	if (quirks & HID_HAPTIC_QUIRK_NO_RETRIGGER)
+		hid_notice(hdev, "Device does not support retriggering\n");
+
 	return quirks;
 }
 
@@ -298,6 +301,11 @@ static int hid_haptic_upload_effect(struct input_dev *dev, struct ff_effect *eff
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
index 1a5aeffe7f37..739b6f43fa7a 100644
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

