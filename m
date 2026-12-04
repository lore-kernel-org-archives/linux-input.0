Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351168;
	b=IYxohVIYWBRyqCPhCxwH+Gzunb2fwkXsosP0Si2DK742MbiDqjyQzbkLqNYP+xqe7RjY
	 OqTunkBE5UjFZkjq+zGONQovu+hVbED3fgHanNFjl2wu0ZyHkXM/k/OTj65H4ojFCl9c4
	 C6GMv5xguXSHVXAbXtzLux0TfN1Bq/Y1+J6K+fvDcszZ1EC8UZZroAtwGRJUMHN/Ff4JP
	 kOKcu/CS5LQ6ueiVD+ZNPKBkt/Zu8kt4SPsFTH8cxDbIXB3Q6BxmkYgeUz0P5Php2lkla
	 Px3Q7rPN9iiAcZURxLAiuV97j2Gp5mr5/pg4MfBK6KLJn1j8k8PJHrMh4WXQnZ+UPgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351168;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=cL/wNSGK6r1U/AidPrqmamWm6HW/kLujjAZ8wSzZjjo=;
	b=1Q8a25CD+njs3Lf/VfbrvMcjtxjL56yIAc4J7g5T3hIs63GuOn/k6zUkpnWYCkddPxv9
	 Erytd1IwCVCcF+HgY0Qg6Ju8f81UlPkKteR2pXrrkmLA4UCtlvbNWFXtGvjKsVha5mulg
	 qUQ38zREJNQ0TyFOxfraxzu4xHwFjeGD7J5ITxwo8in0nffczhOcLtRdjkoPQCWl4rhe+
	 35gAW+50V/NbmgN4bZOL00QmLHRnwvF4V1zGoncRJDYiW73LX+I+k++zXzr3vH4FEz1oU
	 w4twBfBD4JpPLtArBf1x92H0CnB7tYVIT6mn9Gp11YF9Ch1WVlFTp4gI6RyGPfe3AZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=In66NO0D;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C89B606A322
	for <linux-input@vger.kernel.org>; Fri,  4 Dec 2026 02:26:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C89B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=In66NO0D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=cL
	/wNSGK6r1U/AidPrqmamWm6HW/kLujjAZ8wSzZjjo=; b=In66NO0DqrUSZLeCl0
	cFO/G9GqbdK+v3vyd3KO+2N1a+KSiwYfgCWRT5YSCQwKFSL88pEdEVBTWNCaoQGA
	d7dd/ZtEtvfW8SV5eb8JQCU3XhXupRPzBOxb1xClOGlzApgE32FEm8fXbTIv3vMR
	FXMWPms/1OFkZ8oyqTp3kpRsE=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3_7S2JBJr+urWLw--.32748S2;
	Fri, 04 Dec 2026 10:25:59 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>
Subject: [PATCH] HID: lg4ff: use IS_REACHABLE(CONFIG_LEDS_CLASS) for wheel LEDs
Date: Fri,  4 Dec 2026 10:25:56 +0800
Message-ID: <179635115621.74470.12359277234264394358@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:_____wD3_7S2JBJr+urWLw--.32748S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uFykur4kJw1rWFW3ZFWUurg_yoW8Kw1UpF
	WxWayUKw4kWr4kGr4DA3Z5CF98ur1kXa40gFy8W34FqF1Yv3W3JF1qyFyjyry5WFWDGw42
	ganYgw47AFW0vw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRZZ2xUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7ReVXmsSJLeBMQAA3r

The Logitech wheel driver omits the RPM LED class integration when both
it and the LED class are modules. This affects the supported wheel
models even when their LED hardware is present.

Use IS_REACHABLE for the state, callbacks, registration and teardown;
leave the model selection unchanged.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 22bcefdc8838 ("HID: hid-lg4ff: Add support for G27 LEDs")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Built hid-lg4ff.o on x86-64 with GCC 11.4 and W=1
(CONFIG_HID_LOGITECH=m, CONFIG_LOGIWHEELS_FF=y, CONFIG_LEDS_CLASS=m). No
runtime or hardware test was performed.

 drivers/hid/hid-lg4ff.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/hid/hid-lg4ff.c b/drivers/hid/hid-lg4ff.c
index 62f99a93210c9d28b91b64236874dfd7d3127f75..d4411a696cc48eca1c30e9571ce97f047f5349e1 100644
--- a/drivers/hid/hid-lg4ff.c
+++ b/drivers/hid/hid-lg4ff.c
@@ -67,7 +67,7 @@ struct lg4ff_wheel_data {
 	u16 range;
 	const u16 min_range;
 	const u16 max_range;
-#ifdef CONFIG_LEDS_CLASS
+#if IS_REACHABLE(CONFIG_LEDS_CLASS)
 	u8  led_state;
 	struct led_classdev *led[5];
 #endif
@@ -1092,7 +1092,7 @@ static ssize_t lg4ff_real_id_store(struct device *dev, struct device_attribute *
 }
 static DEVICE_ATTR(real_id, S_IRUGO, lg4ff_real_id_show, lg4ff_real_id_store);
 
-#ifdef CONFIG_LEDS_CLASS
+#if IS_REACHABLE(CONFIG_LEDS_CLASS)
 static void lg4ff_set_leds(struct hid_device *hid, u8 leds)
 {
 	struct lg_drv_data *drv_data;
@@ -1399,7 +1399,7 @@ int lg4ff_init(struct hid_device *hid)
 	if (entry->wdata.set_range)
 		entry->wdata.set_range(hid, entry->wdata.range);
 
-#ifdef CONFIG_LEDS_CLASS
+#if IS_REACHABLE(CONFIG_LEDS_CLASS)
 	/* register led subsystem - G27/G29 only */
 	entry->wdata.led_state = 0;
 	for (j = 0; j < 5; j++)
@@ -1482,7 +1482,7 @@ int lg4ff_deinit(struct hid_device *hid)
 
 	device_remove_file(&hid->dev, &dev_attr_combine_pedals);
 	device_remove_file(&hid->dev, &dev_attr_range);
-#ifdef CONFIG_LEDS_CLASS
+#if IS_REACHABLE(CONFIG_LEDS_CLASS)
 	{
 		int j;
 		struct led_classdev *led;

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

