Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795946667;
	b=LrK8juQmkcI+4SzhHWF1YH4+wteTLG/a8cALLxAF7BpZ/HVjEWGkNw8RdWBPRFbv47/z
	 GEyiJ2KSdlVN/3RoGlA+5AdRSouir8o++oucjG4VKpgNAoiHFVBqciCMiTmyVmBl6z9S+
	 rxZHpQRppgA8nGAy/oeIg3AVqVf8VZbJe7XA4dmBG2c40tmpijm5opudYcAG7fHiujaQg
	 lnXwJAHqmP+2g/0TqsUt5/AiZX4Ky4gYgGfmBzIxfySLv6fnGyE0dny1KBmUJlrQa3A0h
	 uMkZYLsU+qZvMjkIExr+3E0SZFxIe1zxHz6a0IuCf8GdkOTMKA9vrLaU6vqpIP3Eo2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795946667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yUEQsLaDCSO9NGEzFn4iLpOZ9sR7YDdVDmL/qt+AJkY=;
	b=FIQTyXKsYx3UI3HjjcJixVejFEKeQny/n5+hf4c17nebg4HwZZ94Tg5xZU0ws4NgRw+s
	 1EwVcbVUNGyCnqQx7+Auyu/TbcCmwq1cNm/aR8lu7rqlDH5VkaeeX+EbAQ5rZOCuKQkjo
	 vTfBsFKovm7X/ZKKQeO44bOzKJCzzs7R3C2eoCNPPTCvEwjm/ZsnI4CqzelN0QDiuCJW+
	 +iicOkWnc+hmFGTSR3CNasPCZM33ezIL45T3c9anT1Q8yZQQauSMZKRb5qczOpiLEWtmu
	 2diF1Iiufown+hFeJXfQAyJKMG8s7XpHLjELcXXqLMLm2qy8T9lG0xCWCdjxlk8LEBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EGyzbc1x;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D2D4606A32C
	for <linux-input@vger.kernel.org>; Sun, 29 Nov 2026 10:04:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D2D4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EGyzbc1x
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c344258d79so753451e87.0
        for <linux-input@vger.kernel.org>; Sun, 29 Nov 2026 02:04:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795946665; x=1796551465; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yUEQsLaDCSO9NGEzFn4iLpOZ9sR7YDdVDmL/qt+AJkY=;
        b=EGyzbc1xEkYPEukzttpi8/rmDYTjwXO3ZnmpmHs6fuNeCe1vAdZ4OP/XIfLixEyZI6
         /87H1ocsjsMrByN132sta2GuvNYjuShFd4JbvBM8/YitmoJoH3xAN0rhc+ptJ6YCm+CU
         XunwDYHvYaSqXOs51wtd8Sfiqe5D2yvWXe784Mqr9xjZSNqLLzbOCSC6DtDXUkEJNQBw
         dmFxZfFv1OvVyit4ECS7OxzxtARHdnCJvCjAceyYd1RlEZmMetXbrmoA5bFfeKl6eE/N
         2uaVfp8s05uYwpYzZSXsMWbH59ZMHfSGtIErZey29tGJSpM01TmCHkuXvI3OSbo4d1C5
         xsMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795946665; x=1796551465;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yUEQsLaDCSO9NGEzFn4iLpOZ9sR7YDdVDmL/qt+AJkY=;
        b=B1H2ZzULFTai12JkMgDMQPh3z3j3oTnwPJd+abjwwhwjzId6KtUIFjOyXXMI/ZyKhq
         HyNFAdQCYE9hu8D7m0ntJNaBt6WVv7M9R41jILTvUugwPAaQp3uLTBXvBRfL1j+mtadK
         3eHDicGrZBR6HTUNM/IClg82WglRb5PjZQJckdaQxxIYVT0cBM6aohCBii/G/pS2MBx8
         5+Dg9KQg8LGalzf/Qwk2ky540DWWLDSxSE7BS/M8dshypqBcPX81MxVu53qWPHG3Rqj7
         ZpSBOiRZsukcDlqQvDEKbNGwLW9U5zYKtlbm/eRrviXuWCr7RObKv+nW3ISpRViM3VgY
         cTzA==
X-Forwarded-Encrypted: i=1; AL+hErFLKfB8hpTc8pPLj+1Zr+sw1Lcee85InelGrc5cei7JKPM+b1LyElCYD9Ihks6Jn8z+FutBwkvnTLq6Yg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+wzJ3X8r/JwnIY5JfQ096CVdNEhloenyCuPR9f27nUKeUf05RD
	nU2p2zbVUU1bu7PJAkqf2bOYXREZuv+9AM/L6N6yHQkgEnaAEDBsV7sD
X-Gm-Gg: AZFdTZdwMRmxy+kOEHAhilrgUW344/y3q3fILDSAFoRnSdlCGawoUu6TLbzaPBCroqK
	xdZAj2SM/bpcsL7JNsWsgTtjYe6/gXJuw2Sd78vnsx1m637R28bvxE9Qa/NKVU2uXaQP4Es4gjk
	2AsvHkerG2o5N7C47lFUqaQNfeKKk/MpjxnIaVrIRq6gkOEDkIv2XBdUTBbw5naaGQdju1Whwso
	Hd6BMhG4yTLZ6xNnR9HyB7F/Dbj5bF2Ufy6bGKwjFEPlCKRjn/GVXhcB7QPZ0PhbFyeZLVfVLnQ
	tlxHteVgtq1zSkRqK2ikxTW1cYiaC220/N0Cej/xWDwIbnjNKfFzK/IhYn+GCTG9/32YP220chZ
	q/j1hu07UPCsliz2kDDbuKoTDTV+joGWH3aXQhJSjRr/LaCIBwA2RqwuXbn+Ufl4UFiOjchqJv2
	g8AXvMMyAZjyDz/XEg/+mGf7mUX/qWERFMjUv1MqEqu6qWGnYU/x/w2/h/Pa6Na4rLdf1+fGO5H
	mUs/h4UUuJf6PFGu4Q/1ZL+l8wSqQAMRhzF7T+tBbOej42xMoTQrEF894eeOndxdTmdCY1kSEOG
	AGX9HrxqA3FCmEBrzani1ubx+DhZE1SZtbYpMHmPk0pJKs1hU0OMk9SNrTXVurVXHGH+N/peUJX
	3zRH7FQSfexxi0xGJSuU2qvdTG11B0rw18feJnbX2NwYPWb8=
X-Received: by 2002:a05:6512:3f03:b0:5c1:4b7a:958a with SMTP id 2adb3069b0e04-5c1bc838c7emr7434371e87.7.1795946665469;
        Sun, 29 Nov 2026 02:04:25 -0800 (PST)
Received: from ubuntu-mnaranjo-hetzner.taild673f0.ts.net (static.121.93.109.65.clients.your-server.de. [65.109.93.121])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0419c2sm7186887e87.52.2026.11.29.02.04.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 02:04:23 -0800 (PST)
From: Manuel Naranjo <naranjo.manuel@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-usb@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	linux-mips@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Manuel Naranjo <naranjo.manuel@gmail.com>
Subject: [PATCH 2/2] HID: quirks: remove AIRcable ignore entry
Date: Sun, 29 Nov 2026 11:03:53 +0100
Message-ID: <20261129100353.3055950-3-naranjo.manuel@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129100353.3055950-1-naranjo.manuel@gmail.com>
References: <20261129100353.3055950-1-naranjo.manuel@gmail.com>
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

With the aircable USB serial driver removed, the corresponding AIRcable
USB Bluetooth dongle entry in hid_ignore_list and its USB IDs in hid-ids.h
are no longer needed. Remove them.

Signed-off-by: Manuel Naranjo <naranjo.manuel@gmail.com>
---
 drivers/hid/hid-ids.h    | 3 ---
 drivers/hid/hid-quirks.c | 1 -
 2 files changed, 4 deletions(-)

diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 91319aa65..3892dbd3b 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -63,9 +63,6 @@
 #define USB_DEVICE_ID_AIPTEK_23		0x0023
 #define USB_DEVICE_ID_AIPTEK_24		0x0024
 
-#define USB_VENDOR_ID_AIRCABLE		0x16CA
-#define USB_DEVICE_ID_AIRCABLE1		0x1502
-
 #define USB_VENDOR_ID_AIREN		0x1a2c
 #define USB_DEVICE_ID_AIREN_SLIMPLUS	0x0002
 
diff --git a/drivers/hid/hid-quirks.c b/drivers/hid/hid-quirks.c
index 793db001a..723bbdb37 100644
--- a/drivers/hid/hid-quirks.c
+++ b/drivers/hid/hid-quirks.c
@@ -832,7 +832,6 @@ static const struct hid_device_id hid_ignore_list[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_AIPTEK, USB_DEVICE_ID_AIPTEK_22) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_AIPTEK, USB_DEVICE_ID_AIPTEK_23) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_AIPTEK, USB_DEVICE_ID_AIPTEK_24) },
-	{ HID_USB_DEVICE(USB_VENDOR_ID_AIRCABLE, USB_DEVICE_ID_AIRCABLE1) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ALCOR, USB_DEVICE_ID_ALCOR_USBRS232) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK, USB_DEVICE_ID_ASUSTEK_LCM)},
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK, USB_DEVICE_ID_ASUSTEK_LCM2)},
-- 
2.53.0

