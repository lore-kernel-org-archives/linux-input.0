Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796496317;
	b=SyjxaAzkO0nV3eGI1nkmY6H0zRLYO4jDDWbR7Ii9VBGfdtPpsolXKD0e6yAp0FA99FDP
	 XndHowXQKTuthOz5rCUUyRdxtlAdpn+ooVIZWxl68ND1e7EAkHh9AyTc5Ni14pgGWiVMp
	 CMOYVp0jACIBBXIvwBxonGnhmBoMHj7rAVhUBU4Ok1jii9QZF8o5oK5tdYwdQmXHbS4qE
	 E1YwOyAco8Tw5BgJY5L4SHIS/grvfsbMl2S/HQTdGxu68cS/t9HY4L8/GgQ9snfJrbZaS
	 +eDcQOml3/ok+5dBJ+teHhvrZa/LOV49NmVVsEYUJ+f2xUNZpbnbmS7zdLbF6Bgu72A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796496317;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=XyQOZCulqGLKMkHHCpLmpaZ2NmJxhdOod2/BbLFcbXM=;
	b=rVt5F79Y237XQfkrZXPorqJrIK5vEmnuLcCuCQoDm+948RwdmpCMct+OhyfOcyyvKfHQ
	 Myaph+Ags327hFbhmMcw+cRcIt+zyezvn3ODOLALV783ca2NMPniW21IJi8WpYU26VmCN
	 3inkLMZSv/yBTL2AI4TsIYxPmSTseCxxcleJ1y0eT5qcB7Ar+cGykyMWVpsi33mqiNrIt
	 idcxSugqcCDdkr2O8RSHBhiLr8CLGHaP7PsmZFSh7XKUew50L2mSHE+ApRE26F0ARldY+
	 dZWJ4zQkeDHj70uWhmx8zJyuAaHyFiE5nd2/QwkL8nawLFxaPWft3seOd4/pEeZBSqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=fF32giiM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
Received: from sender6-pp-f112.zoho.com (sender6-pp-f112.zoho.com [165.173.180.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD5BA60A2604;
	Sat,  5 Dec 2026 18:45:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD5BA60A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=fF32giiM
ARC-Seal: i=1; a=rsa-sha256; t=1796496158; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=I4i4rHtHUfroYuoLs0I29BZ9ADBdtSniv6MNgkzM9COMAY4mV/e9IbeIMKVlxWL8eEzCQHweO+XbIO5MVo2Wz9RJdX5FOCUFgbH8rD5hiAPbv+4otXN+rexNrAREtxyUUYFKpKcnRzgIXCWDPfIgRmKQLyJsWDgn159uzJ1dONk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796496158; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=XyQOZCulqGLKMkHHCpLmpaZ2NmJxhdOod2/BbLFcbXM=; 
	b=JAScNf5gl0zA4TZ9U2UhhMv4RHJff6FDGLD4dbf5SngGh6puI2zs7n2QV+pfYnucupLDyGd8tldPQaV34me4AL5Zbxju/8bN0scaDEwlz7DKvYYHqSymfADEEtOpXozQzf8Si+Vw546IGwKDxj4CAmbasWZjesnI+I1Ao9410hk=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=fF32giiMSZoTQE6dsi/Zdwn7zSteEz2ZbzIwGo7oLOT8vdmKJtgRUAcQyTc0vIfDimPT5EApyDJebK2I05XSZjWKnRAhuQEIgNZ11AdYsdI3/zx+eXO9Z5hEyQNSd1/BcWvPkSCFtI31W4BZf0uaAidgGPXQ/tmK8JPM1Eyt6/hCxIOpfm8et7qt/IGAzTb7UmErABaIjjWb5PiWn5s902ScFOb3cz72XccJV5FZc/BPPg2Xedck5F+lVS/SLDRsJ3cAb7kRir64vkMK02znqMOcRhkKlBuMI0KtN3a4/ubBdvDVNond7CMOrYM4sX72d3IyI+YVLHkre6xdiaCy8g==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=XyQOZCulqGLKMkHHCpLmpaZ2NmJxhdOod2/BbLFcbXM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796496156705683.7453096658186;
	Sat, 5 Dec 2026 10:42:36 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Sun, 06 Dec 2026 02:42:02 +0800
Subject: [PATCH v7 13/13] HID: haptic: Add quirk flag for Logitech MX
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
Message-Id: <20261206-hid-haptic-kmod-v7-13-3eea47035836@rong.moe>
References: <20261206-hid-haptic-kmod-v7-0-3eea47035836@rong.moe>
In-Reply-To: <20261206-hid-haptic-kmod-v7-0-3eea47035836@rong.moe>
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
 drivers/hid/hid-haptic.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
index 0b75dff9fcc7..5b276215f72b 100644
--- a/drivers/hid/hid-haptic.c
+++ b/drivers/hid/hid-haptic.c
@@ -16,8 +16,15 @@
 #include <linux/types.h>
 
 #include "hid-haptic.h"
+#include "hid-ids.h"
 
 static const struct hid_device_id hid_haptic_quirks[] = {
+	/* Logitech MX Master 4 over Logitech Bolt receiver */
+	{ HID_USB_DEVICE(USB_VENDOR_ID_LOGITECH, USB_DEVICE_ID_LOGITECH_BOLT_RECEIVER),
+		.driver_data = HID_HAPTIC_QUIRK_NO_RETRIGGER },
+	/* Logitech MX Master 4 over Bluetooth */
+	{ HID_BLUETOOTH_DEVICE(USB_VENDOR_ID_LOGITECH, 0xb042),
+		.driver_data = HID_HAPTIC_QUIRK_NO_RETRIGGER },
 	{ }
 };
 

-- 
2.55.0

