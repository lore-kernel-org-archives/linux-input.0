Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549217;
	b=vz69t4UkMqnu6xX2WZJYewOYJC6FDdNmvvUg37q0aIXdl5bG+28CA9SBlyuLz/9MIXp7
	 9PHP+1Rd+m8l0LUamnvmr4BsiLZro+shm4mx4JSJc+jyyC0+F/0fiZdqLY9pA5ZVCpbqu
	 ndjvZWEWvVQAElYgNufL6RCw/NM+19wfZ/cu5ZiAAOkHXMTG5eJadR6KXFediuVu9PR0U
	 xg+bkTsBHwwwJC0l0Y8ZsycudJWn06vvwNx55hr7vyTbtbggLFgcXFztCOnnpyQhas2vE
	 npBIYltNvTTLI1VjWjuGGKrbNA9vKMu420C3I23K+j48dMKoYGAEU+SbEu6N+6i9HjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=r1yneOdDc4rNtagz9OHeEOcUB1Z8J6nHvwZH7AHNZ+Q=;
	b=YMzUCWBCCFu1kA7Y07DpBowg4ilIC/cEHtiFQy2PTI8JnyyG8UDPpzQWZES7/B5kdCTs
	 mE+kP/L9ijfG6p3cf8VnQ2/cZ159D4oSS37nvBKoXha+VMtfR7RoamTGd/QzBUN4oyyRG
	 mVkAAKjt4cpbKIGgirdPeBif6rGq4prvB/U3tewJMne9PkAXybpPmVGSNd0cVH7uS+eQf
	 +HuB2EXUaYp6xR8Jnb34hVowy3LAkfXYm6XrbcQ5v8toRD6wC5kLrlISHjmSpI6E57juH
	 YvQ7tkheascfRPfALiusnnNKWLUvo9y2RXl6zVwGmRLhlrgDzxBPJn6/8lN+ElUywkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ElF1kI6u;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7D0D606A330
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 13:00:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7D0D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ElF1kI6u
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so38378665e9.2
        for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 05:00:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798549215; x=1799154015; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r1yneOdDc4rNtagz9OHeEOcUB1Z8J6nHvwZH7AHNZ+Q=;
        b=ElF1kI6u+4u7e0Rwi4hdSto00uGXakUwbldcU8aMemQ5n5Ch4XP8K1Vlb2Niui26f9
         1Dy1JVABM1ZFBS/ZY8qX1X8cKtsj9EnPUn9qFYaAWQzciPqfaEjtqyJODX4A75yAmoCE
         zKAbVFwgPop9pdqF0AVB7Aon0zxu2qKntyIRezQS9InNnDTnPEddMpab0HxWel71sQlp
         2MnTAoTQF+ZKnfwrecgZRVsQd/Bl0AJBYAA9UPBbmks7FoxhYL/hR8v8N26uJ8Pfbk8I
         hvRPwIfMVxm/kwB7vk/6CxTt/BnWA4UomXXSupAHXwRwiE5IRStD7IK0/uQPDR2rRxdJ
         RQNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798549215; x=1799154015;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r1yneOdDc4rNtagz9OHeEOcUB1Z8J6nHvwZH7AHNZ+Q=;
        b=XsNzAHtEycQPGCDeN/IMNPPyaGFVHAnfpB+5qxaREGCZvuvhk6muHB4rpf0W/RLI+8
         FTfNWVRJ0LEpZEpWspa7NEIRe2SkSfx/iVJe1vYYsoH/k3gzZW3fDmrlU3VB2r33E4sP
         e64fjYpPRZX2N+ZWM6EIEFu8smHTODLcNTpK4gq8D+1+YPe+xNZFAstRJMjKurg+ARdR
         Zyxsi732R+ZfGOF1ifQ6wH8sd/K3fqIcHcYZRF0N6V3Lk3TRVQXdPUcItnW/k1kZQsap
         Of2rfE2j1sQnQ8+b6sliA8biagamAWnMstk/foaDwXuYFGMiZVKYM5nfbfX1hnKppqrb
         jKJQ==
X-Forwarded-Encrypted: i=1; AL+hErH/ESDJz9AHi5yDqAYvA7Opt0DqgY/3pVN5TkM2h5Um/UDORQb+jgAs3/B43uyEMLP/YQoRanVybnua7Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHbOc4E6Tda6ii2HtgiKKmc+z8wQD7mvzaUbRsqOmVF44JItb7n
	2fuL/E71PF3d+ED3N/Pm6gDxrMtWiFYimCTQK4ydt2lItfvWPj0LcRGttvQiKw==
X-Gm-Gg: AZFdTZdSMkQyZRxJAGrXCBbTBYz3r/DtXYy93WhWpy4z8coi2kAe2Cu6gI1tfreLUPJ
	y4sTkLXI8LINROiyD+A++3QOMm6TWJ8T/5iKwRttLC3ELnEr1HjUm7+6nVYvydXHTipHFgGz5su
	JwP/p4XKAytgSbR3skRUHlKa3cZAKnMH1RrL+UrtDYkR+j8pcYKtJZUKBMA4DhugIab8eoAwlZa
	HsghYGaDODOPdh2WTtpfG5y1ewUa86jdhpLPWIGsJ8beChDiVT1LHyhsAUwK+d6/e3/fep5Hd5E
	N/ZcxT+9fDvwa8OA7ktcy5S7hsKB3O3HwICPy8xMVEcyEbcMefaeOIzJr9LnBEp1qmcYSfHNWgt
	6Gc22QEt0YHuX4FTpj5kHzXGQMjGPBHOMwhWHTNwlCc4fLb3o9qaBxdC31XVw9qq7y9tjjGGjhf
	jZESKhIE/pvL+dL4xxUBeXGkqBbaEKDjTvqXX2Q6F4ah/cj1Cqyy7RfpJ/Zqe5GAvNQVGlSL3fI
	VRVbm2iXm17LnU4wGoMwEHanqUPjmb7DnvICpwcn3bJhhyRS/m/y61hD6h9JcGZpkL1Tnqws2we
	HXBF4+h7IJuCCRgmDkwH/wWwNna23412TdJaqS6IVXUXhKpbnKCkDAESt4DE5tcDBR2MkD4yYGJ
	d4YEOkW5OyrzE2/xAvcWH/KUI1ikVl2RQAXDEyrsy
X-Received: by 2002:a05:600d:82e4:b0:4bd:a1a5:ec5e with SMTP id 5b1f17b1804b1-4bdcf8de21cmr365098035e9.29.1798549213452;
        Tue, 29 Dec 2026 05:00:13 -0800 (PST)
Received: from meven-thinkpad.home (2a01cb088745e00090de407b41070a01.ipv6.abo.wanadoo.fr. [2a01:cb08:8745:e000:90de:407b:4107:a01])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm798282375e9.6.2026.12.29.05.00.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:00:13 -0800 (PST)
From: "=?UTF-8?q?M=C3=A9ven=20Car?=" <meven29@gmail.com>
X-Google-Original-From: =?UTF-8?q?M=C3=A9ven=20Car?= <meven@kde.org>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: lains@riseup.net,
	michael@neys.be,
	contact@nomoworx.com,
	linux-input@vger.kernel.org
Subject: [PATCH 1/2] HID: logitech-headset: handle the error reply of the receiver
Date: Tue, 29 Dec 2026 13:59:54 +0100
Message-ID: <20261229125955.1682591-1-meven@kde.org>
X-Mailer: git-send-email 2.56.1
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

With the headset off, the receiver answers the battery request with an
error:

  51 05 00 ff 03 1a 0b

The frame has the length of a power frame, so the driver read it as a
power-on event and queued a new request one second later. That request
failed the same way, and the driver polled every second instead of every
two minutes for as long as the headset was off.

A power frame carries 0x03 where the error carries 0xff:

  51 05 00 03 00 00 01	headset on
  51 05 00 03 00 00 00	headset off

Mark the headset absent on this error, and do not queue a request on any
error reply.

Fixes: eaefbfc33fc5 ("HID: logitech-headset: add a battery driver for the PRO X 2")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Méven Car <meven@kde.org>
---
Tested on a PRO X 2 with the out-of-tree build of the driver, which also
has the PRO X3 patch. With the headset off, the request every second is
gone, and UPower drops the battery until the headset is back.

The PRO X3 v2 and G325 patches touch the same code and need a rebase on
top of these.

 drivers/hid/hid-logitech-headset.c | 29 +++++++++++++++++++++++++++--
 1 file changed, 27 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-logitech-headset.c b/drivers/hid/hid-logitech-headset.c
index 0726168..750d52c 100644
--- a/drivers/hid/hid-logitech-headset.c
+++ b/drivers/hid/hid-logitech-headset.c
@@ -41,6 +41,19 @@
  */
 #define LOGI_HEADSET_POWER_STATE	6
 
+/*
+ * An error reply has the length of a power frame. It carries 0xff, then the two
+ * bytes of the request that failed, then the error code.
+ */
+#define LOGI_HEADSET_ERROR		3
+#define LOGI_HEADSET_ERROR_REQUEST	4
+#define LOGI_HEADSET_ERROR_CODE		6
+#define LOGI_HEADSET_ERROR_VALUE	0xff
+#define LOGI_HEADSET_ERROR_UNREACHABLE	0x0b	/* seen with the headset off */
+
+/* The two bytes of a request that an error reply repeats. */
+#define LOGI_HEADSET_REQUEST_FUNCTION	3
+
 #define LOGI_HEADSET_POLL_INTERVAL	(120 * HZ)
 
 /* Wait between a power-on event and the request, so the radio link settles. */
@@ -172,6 +185,17 @@ static void logi_headset_poll(struct work_struct *work)
 	queue_delayed_work(system_dfl_wq, &headset->poll, LOGI_HEADSET_POLL_INTERVAL);
 }
 
+/* Whether the frame reports that the headset is off or out of range. */
+static bool logi_headset_is_gone(const u8 *data)
+{
+	if (data[LOGI_HEADSET_ERROR] != LOGI_HEADSET_ERROR_VALUE)
+		return data[LOGI_HEADSET_POWER_STATE] == 0x00;
+
+	return data[LOGI_HEADSET_ERROR_CODE] == LOGI_HEADSET_ERROR_UNREACHABLE &&
+	       !memcmp(&data[LOGI_HEADSET_ERROR_REQUEST],
+		       &logi_headset_battery_request[LOGI_HEADSET_REQUEST_FUNCTION], 2);
+}
+
 static int logi_headset_raw_event(struct hid_device *hdev,
 				  struct hid_report *report, u8 *data, int size)
 {
@@ -196,12 +220,13 @@ static int logi_headset_raw_event(struct hid_device *hdev,
 		}
 		break;
 	case LOGI_HEADSET_KIND_POWER:
-		if (data[LOGI_HEADSET_POWER_STATE] == 0x00) {
+		if (logi_headset_is_gone(data)) {
 			if (headset->present) {
 				headset->present = false;
 				changed = true;
 			}
-		} else if (!headset->wake_queued && !headset->removing) {
+		} else if (data[LOGI_HEADSET_ERROR] != LOGI_HEADSET_ERROR_VALUE &&
+			   !headset->wake_queued && !headset->removing) {
 			/*
 			 * The headset came on. Only the first such event moves the
 			 * request forward, so a burst of them cannot keep pushing it

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.56.1

