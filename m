Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796926057;
	b=Kgk72RPOPO0B8S4iKm4DN/opEQXARQ5r+IXhEXZCt1uuVVmiy+CRzYiSQ4ez8p2VcDy4
	 Taq6cTb4sgYCWz7m2KDx2wiOGQLXxHdL7scIGdiy6bj2g0VY2YETAFIXHn0FiDUwvzyrK
	 OHF/sWJxpQ+JwEqDqp6XbnKs133NkwXoSqzU4ykJbAqaqpMuneHtSf0jtJnKN9ccAplbb
	 cEU4M3wCqylbunFFnXsMAQ9dW1421A2N0niWC5dslfgDkmMVs86LUiFpaH2BXFyXZX0be
	 toIeIJ563EMHc4ijS5rgiA9GK3K6pImcVCs2XBgaSpjYzKGPT6ZQ0qHcFvhmpT4vBaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926057;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=j2ZbYtnh6+2isDSA4zeSKqiBQb4z6P6zH5Lak9RhxGI=;
	b=oALkAoTnk2RQ9tGuHnbQOnk/wbnkbZ9+QVM6DJ5S+rp0FWFssuMN8sFwZAsWIq1hpsfl
	 8/LelOQt/bdwtKJ6a3pW3W0kbUUi1zhtu+41pjOx7p5vn3MVGisyD/zv2Zen+RQpDuwoJ
	 ktA1/Jq2zmDVvemssgwnznmAXVs8cPNbUSPhFmeHht6HvGm5cjSL3hVNwuGqqH/+i3z5B
	 UFrmIgFLVIcl+I7E1TMCgCkuBrgRBEJsEAwQt0cUVWMCQyDgqRAZ4deb49FZqs9VwGkdg
	 9/bHHOvtfqAjSYMozmPndoLmP8oY5HQX+bCByLIidxx5M4YhCj6OIZSzbZIfzAMGeQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b="f/59CgJw";
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
Received: from sender6-op-o14.zoho.com (sender6-op-o14.zoho.com [165.173.180.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A0B3606A6A2;
	Thu, 10 Dec 2026 18:07:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A0B3606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=f/59CgJw
ARC-Seal: i=1; a=rsa-sha256; t=1796925896; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=P5QOUBh1GbX2xMejKOfJj4rqdm/v/M1CLf5bNoAKyVfwFkA0nv64T5giu/wEeop0uCcNp4E0Z7ajP51V0v9Os7jUr6NgaOmzYdQWA2HCCelkIWTj6cR8Qz2u3sPXxJJ9evTDZmd4RsnlaiPoFZsiUMrFrqKQrPuBZKFUXWMtX+U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796925896; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=j2ZbYtnh6+2isDSA4zeSKqiBQb4z6P6zH5Lak9RhxGI=; 
	b=lBeR0D3RXwEQZtN+AeceDChxLqnViF+K72GVsZFTkW6oIWbqLk+kcVzV3X0KpK8uIJp7uyMAyugMUuxGNV9PzSERyfmAFv8xFEYt4desOyi2xGOks5lAUlqQgr8iNiNUSQlD1+CrPxQnMfAIlskXLei1IlkAW2Hg0CzycSUBRPo=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=f/59CgJwtNsruBelm7D+6mn/mvZq7O10MF7wsmz744Jq1IKQUoPOfUi9jjtWpKIl25G2fT252oc+x+zP01IFNkYUhCDv/nZSRngHTJ9sYh92NK6y3K6Upwy3zbISeZ1kNQcTKvS3BFogtyxncCmo8lcVpbe6BVQAO6xQj2Go/2p5lnA8l6s9IdHJmQN077rLxtC7uwgwil3hm+5ZQzWdKtrSlfPWAyBClE07l3SP2MSRjTjxm0SERm5+z3dVIONVcRV3QyN7yZ2jo88A4F5MVATqKW7BnIVOt0jX9UhtzAxnUxR9/l2roBbklFfeAE9Khq87aGpIjtZ5u5dYUjER4A==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=j2ZbYtnh6+2isDSA4zeSKqiBQb4z6P6zH5Lak9RhxGI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796925865756533.261754492001;
	Thu, 10 Dec 2026 10:04:25 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Fri, 11 Dec 2026 02:01:25 +0800
Subject: [PATCH v8 15/15] HID: haptic: Add quirk flag for Logitech MX
 Master 4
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
Message-Id: <20261211-hid-haptic-kmod-v8-15-5cdd4ade6c42@rong.moe>
References: <20261211-hid-haptic-kmod-v8-0-5cdd4ade6c42@rong.moe>
In-Reply-To: <20261211-hid-haptic-kmod-v8-0-5cdd4ade6c42@rong.moe>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Angela Czubak <aczubak@google.com>, Henrik Rydberg <rydberg@bitmath.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Aaron Erhardt <aer@tuxedocomputers.com>, linux-input@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Rong Zhang <i@rong.moe>
X-Mailer: b4 0.17-dev-ce4c1
X-ZohoMailClient: External

The Logitech MX Master 4 is a mouse with haptic feedback. Its report
descriptor mimics the example in [1], and thus declares Repeat Count and
Retrigger Period usages.

However, its retriggering functionality is completely broken. When
filling Repeat Count with a non-zero value, it simply ignores the report
and plays nothing.

Add HID_HAPTIC_QUIRK_NO_RETRIGGER for Logitech MX Master 4 to prevent
the said field from breaking the FF device.

Note that the Logitech Bolt receiver is also matched, as no other
Logitech device supports HID haptic.

Link: https://learn.microsoft.com/en-us/windows-hardware/design/component-guidelines/input-haptics-implementation-guide [1]
Signed-off-by: Rong Zhang <i@rong.moe>
---
 drivers/hid/hid-haptic.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
index 5ced0d9d8398..de97984cc02d 100644
--- a/drivers/hid/hid-haptic.c
+++ b/drivers/hid/hid-haptic.c
@@ -15,6 +15,7 @@
 #include <linux/module.h>
 
 #include "hid-haptic.h"
+#include "hid-ids.h"
 
 static bool hid_haptic_report_seen(struct hid_haptic_device *haptic, struct hid_report *report)
 {
@@ -40,6 +41,15 @@ static void hid_haptic_get_report(struct hid_device *hdev, struct hid_haptic_dev
 }
 
 static const struct hid_device_id hid_haptic_quirks[] = {
+	/*
+	 * Logitech Bolt receiver. No device other than Logitech MX Master 4
+	 * supports HID haptic, so we can safely match the receiver.
+	 */
+	{ HID_USB_DEVICE(USB_VENDOR_ID_LOGITECH, USB_DEVICE_ID_LOGITECH_BOLT_RECEIVER),
+		.driver_data = HID_HAPTIC_QUIRK_NO_RETRIGGER },
+	/* Logitech MX Master 4 over Bluetooth */
+	{ HID_BLUETOOTH_DEVICE(USB_VENDOR_ID_LOGITECH, 0xb042),
+		.driver_data = HID_HAPTIC_QUIRK_NO_RETRIGGER },
 	{ }
 };
 

-- 
2.55.0

