Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549219;
	b=vrrncTFU7/HfSgSGRPRbyFqxcDGjw81tUE8D58EznMEPNArN01hBDPKAV1Q/mOzzopEs
	 b/jpZ1hXvTt+mRF8dlysU+OBktv2MovpKL3+9Y3Rz7i7cGdabhTCxZG5DwL3+foMxA9TE
	 Q83Pu6DgAffXE6cIDgUUi49O4eW+epNBwiYM9fSbU0J3Hi5hWKzsEF6A+2ORich++IYs6
	 me1iqXbe6kkRNlEp5O/8B57IDuFTIc9ukIiIY5515qyjAPwGwog7jYrsFhUhJ5TTrvQ8Z
	 qzC9E4+r8cwf2urdCoA7Vcp4t4qOXpCJEdI8D663eg3P+JyU7isZBMQbWELFuNg5Kog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4t1Neu9Vp4VnUJaR4ypG2tcB7DmzveVVKGgcD023iHM=;
	b=bGsO3PTPLycJKJXbahXvgCG2B8FtTDCMXqymvDkDbAynk7orE+GC+khpoPFZmXIWCIoc
	 9IaIcWkHmAMKrsIpSZlixamHdFtRBe7euoZyCEyNDz3NedC7mUdE6oAGOJsTrasWTtEYm
	 iETSMdQlkQV9xxnODBWPtfBfRfpQCo5aNixxu3Qd0rasyq+vuWyk7sihckoYAPLQ3nxMY
	 +/eGvCnfA6RXajSmSggXJtdWrvWdtZ0qVE3HJ7CAhRKYsAYQJ6hh3fTo9bfGdfs25Cx0v
	 pU84wP38WF7nOVig53E3G5BQCv6t0oQ+OOGhoOEh28vG5ZUvqqq6ZgrAL+cVTI6WsYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LlK+mEaZ;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19C3F606A330
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 13:00:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19C3F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LlK+mEaZ
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so56763005e9.2
        for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 05:00:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798549217; x=1799154017; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4t1Neu9Vp4VnUJaR4ypG2tcB7DmzveVVKGgcD023iHM=;
        b=LlK+mEaZyHLMguCBtlBMXCq/9x8sPBV3AA22G7Mn5XbuymDRnTSNAuDKwWgD30nvIR
         5PX3Ha2MVFHrBTXz3y+OxugAZRnwDCORIxZYYwCb3JW7bQoHZLsc/YHCBmDcRW+MCk9x
         Pjl5LblFJ+fpBYITVegSseQOoJUXJnRMaNfthZYVAmJyOMdF0LSVIY9IKUPN1A+W4I5a
         O+QK3BBKHQpQ2GFOGNhjbtrMWsXv4m/5LdB2tJNc11UoIrPw8850Bym8l3cPlWoO9pw+
         0eqmm1Lg95vj8jbNqc5h7/Osmojxsb8ebij2xo1iKXu2RKzFjN1qZMOsNpYEPJQ3ZZux
         wFkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798549217; x=1799154017;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4t1Neu9Vp4VnUJaR4ypG2tcB7DmzveVVKGgcD023iHM=;
        b=J7oDKbRWEpOEjA4O6ON0BL/hPETrGblOb9/5jF12rznstASFSff7X/fZ3Wi9az1si/
         WAKPwE0wt98vWH71FfGIJkvZKln8GmafT56YX9PwOeJiLMZXQT2dpbf/WPSbTw2Q17Dq
         OJK9NP8OqoebN0ksOc85dA2qUc+fBH6yMhxawRKMThtek1cKIydueOOJ5eRp9Uzq+W6C
         aNVzUTp2by6OU3/i3HrNTtCnl5BHRix3MO4AuaR7awx/USsrxLSQrGYsvD1YXFNFF1g0
         wmclxaCjoOZpF4yPeozzjUrG1da4BklPiQeXrDe8oV6EyAUC5w2WMZNVteLqq8IXW2zQ
         Lfnw==
X-Forwarded-Encrypted: i=1; AL+hErGITVp1MpqcSlBSKpSm8htB+ZX+8y99XvUifYbLBsrQFGEg4Gk4W8oaQLsMngStRD884sH5sE5AWykRug==@vger.kernel.org
X-Gm-Message-State: AB4q+uFOrFXz16PlTQvhRWrqT4HWUaKqueiAiF5IGk0PINNa9tps97ES
	7E5bmRaq5ZlKriwSTrTvawuknpFYw4lUGhsPxGLtEUYtO5eezIhj7WqDVrxNBQ==
X-Gm-Gg: AZFdTZd3Rlr8KF2Jel9Iup/qTFxFcjUjrSzaURO9ByN6rvJB4vF/+VRpwoI+x5C32e4
	15sBX6ddWL/NgWJG0r0n5eYYNpHA1RqZi1OTerkGMmb50Tpsc2QbIO6JLC/+ohD0educwLj5Q7M
	oYh1zBLXWp5WzTesOEJfYhydtQ8bkaGcK4q9yueZIHYPTk4og9NgilwBJgCVbD9EBFhJQSwKH9o
	sk1KjFMjf5nVitpT2TccQdwyWKT3K3ub4C2xqCf90FtZ9FH9+6IDHPykAFmlzyzNWBvnHGVlnct
	cQW7MddnVItkKjxrTc1DnV0bEEUZqpidE4NW3WHRnaOPUYqQ5LQWGgASvBZ7AuXwTnLNmxiTx5o
	kBOqmCykjEdtvF+zZROegUbfvkbgI3NZ/kf83bZ7fEbN/PYiIfU17TgKU9gqVaofHh2py/Xst7t
	2iR5v10JwJ8T/JR9cT0mjgdDciPjPuoxNxz12Xzom2L7pMomUZHa6r3KlwI1TjLPsIMmgLLkcfI
	+mk1owWFDWwXjBFod2AVgBxk9qpJVczZADJRRvIKoV/CsNfxEJQi5Oa9sA3e4JcNH/Ci1+2jme3
	QO5WI6RFBfBljM/iDaBi4Qrxb56jtPtBJp964RjwIABGW5CTq3cuVnwpyjKXWmnjRFlLekNT29a
	3zwYuoIm4yEC79RpEV6TtP5ZvwPYJiNv8oJ5RtZpeBg==
X-Received: by 2002:a05:600c:83c4:b0:4bd:cf7e:566e with SMTP id 5b1f17b1804b1-4bdcf8c03e3mr346395415e9.15.1798549215790;
        Tue, 29 Dec 2026 05:00:15 -0800 (PST)
Received: from meven-thinkpad.home (2a01cb088745e00090de407b41070a01.ipv6.abo.wanadoo.fr. [2a01:cb08:8745:e000:90de:407b:4107:a01])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm798282375e9.6.2026.12.29.05.00.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:00:15 -0800 (PST)
From: "=?UTF-8?q?M=C3=A9ven=20Car?=" <meven29@gmail.com>
X-Google-Original-From: =?UTF-8?q?M=C3=A9ven=20Car?= <meven@kde.org>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: lains@riseup.net,
	michael@neys.be,
	contact@nomoworx.com,
	linux-input@vger.kernel.org
Subject: [PATCH 2/2] HID: logitech-headset: expose the wireless status
Date: Tue, 29 Dec 2026 13:59:55 +0100
Message-ID: <20261229125955.1682591-2-meven@kde.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229125955.1682591-1-meven@kde.org>
References: <20261229125955.1682591-1-meven@kde.org>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Méven Car <meven@kde.org>

UPower hides a battery when the USB interface reports its wireless_status
as disconnected. Without it, desktops list the headset while it is
switched off.

Set the status along with the presence of the headset, as
hid-logitech-hidpp and hid-corsair-void do. It is disconnected until the
headset answers the first request.

Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Méven Car <meven@kde.org>
---
 drivers/hid/hid-logitech-headset.c | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/hid-logitech-headset.c b/drivers/hid/hid-logitech-headset.c
index 750d52c..869a38c 100644
--- a/drivers/hid/hid-logitech-headset.c
+++ b/drivers/hid/hid-logitech-headset.c
@@ -11,6 +11,7 @@
 #include <linux/power_supply.h>
 #include <linux/slab.h>
 #include <linux/spinlock.h>
+#include <linux/usb.h>
 #include <linux/workqueue.h>
 
 #include "hid-ids.h"
@@ -144,6 +145,17 @@ static int logi_headset_get_property(struct power_supply *psy,
 	return ret;
 }
 
+/* UPower hides the battery while the receiver has no headset. */
+static void logi_headset_set_connected(struct hid_device *hdev, bool connected)
+{
+	if (!hid_is_usb(hdev))
+		return;
+
+	usb_set_wireless_status(to_usb_interface(hdev->dev.parent),
+				connected ? USB_WIRELESS_STATUS_CONNECTED :
+					    USB_WIRELESS_STATUS_DISCONNECTED);
+}
+
 static int logi_headset_ask(struct logi_headset *headset)
 {
 	u8 *frame;
@@ -202,6 +214,7 @@ static int logi_headset_raw_event(struct hid_device *hdev,
 	struct logi_headset *headset = hid_get_drvdata(hdev);
 	unsigned long flags;
 	bool changed = false;
+	bool present;
 
 	if (size <= LOGI_HEADSET_BATTERY_STATE ||
 	    data[0] != LOGI_HEADSET_REPORT_ID)
@@ -241,10 +254,13 @@ static int logi_headset_raw_event(struct hid_device *hdev,
 	default:
 		break;
 	}
+	present = headset->present;
 	spin_unlock_irqrestore(&headset->lock, flags);
 
-	if (changed)
+	if (changed) {
+		logi_headset_set_connected(hdev, present);
 		power_supply_changed(headset->battery);
+	}
 
 	/* Let the frame reach hidraw as well, userspace tools read it too. */
 	return 0;
@@ -286,6 +302,9 @@ static int logi_headset_probe(struct hid_device *hdev,
 	headset->desc.get_property = logi_headset_get_property;
 	cfg.drv_data = headset;
 
+	/* Until the headset answers the first request. */
+	logi_headset_set_connected(hdev, false);
+
 	headset->battery = devm_power_supply_register(&hdev->dev, &headset->desc,
 						      &cfg);
 	if (IS_ERR(headset->battery))
-- 
2.56.1

