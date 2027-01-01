Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798822926;
	b=f/WTDfcVeAucq077ksL3Hurpq6AGSOhGsWngfOQZ2fdMfCZKoKCMSsxfggNqDtJ/p3+5
	 Ik7WMEtD82fZCmNNTE6qqyD5RelomgT6XQHwxlVYA3xNV2zxs8qiehMyYu7mfBQK6a+tA
	 PnwIi8g+JbO9lVm+NgYQw7Tr2th+RqAWc8ZMOAmJfvCgIsCjquh5HgtKKSj1k5/hhKAiX
	 +Ty8OXbp/JQIZsDVSwagYHgosiED93yGVc/YA36RE6RnxJIn42VUlD9ptgnJ7vL1YdCcY
	 mwrGBACVPQmcW/0MqobUcGnbOEWnL6khpzCFr1aozIxn2n9MEAfOtvdbyj+HLA01Umg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798822926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=64d/Nwfe+a0oO4VuC3+v7lCJsERM/XaYHnQ66nuJaC0=;
	b=ejIQKtKH8aWPyTlBYD5pQD/yceFbgWuyYLix+kMzByXgnHgaWhbsfgUuLhIxmJL+GzIV
	 D57tWZ9sCo64XPHkxTfAHyudy/gZKlHEh9Wf+AQRdxhyclRTCMIHXXtIzHed3ytdQg6CX
	 /5uHwF+m4EgecaI3M3XoMM45EqPNYmdt27oszwqTNAQCVt4lJap5pM0V/rtmEY1bcGPL2
	 5DrBK0mK61E6ojlrwLHT1p2o2D1kEs9Ygi4eSQzHNMnClrlzK/BKvPUIwAaniY26V0H66
	 hFvA8tbgLSD/Xb7vHGX4IauFBflxeF1zgw+z6/jTLfGqhWTjx1K4ZNkt5xf62w3BSiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UBfkFbbr;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EC02606A31F
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 17:02:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EC02606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UBfkFbbr
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso63215275e9.3
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 09:02:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798822924; x=1799427724; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=64d/Nwfe+a0oO4VuC3+v7lCJsERM/XaYHnQ66nuJaC0=;
        b=UBfkFbbrHWqZpEDbVdNBIOZOJF8w37uL6uqK6h5nOiVLYAJgHRbbpkSE/n9WCjkh/S
         WUKwDlA/JIBHtdyl8HwOUhwa9sx6bmLyCs4tjHf8clLrbdwRiMKLKYtkccm60vOKvpeJ
         1TkDxgWMDFV5G1nDIc3HVOfoPWqGr9diHC2fIVVU8eb4bIM5TZbrvrE917Kv8Dijrfb3
         i9Bld6Rlo3NyBoTh5cJ21W6UJDuMJ72pMTuAN8L4k5nDuqhGoa7sK83Gxz3Q08PDOv6g
         JRQqa/Lcfidqxt0zMsZMkJ2Y/13FYqejJT1tosPNVGzNg7F2ijgz6Erw7IoBmZzrBoeD
         qnYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798822924; x=1799427724;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=64d/Nwfe+a0oO4VuC3+v7lCJsERM/XaYHnQ66nuJaC0=;
        b=cLH/Fwr+RlQfLF8dAuWwjKP9WPevZpHtpfuAZCQFUPccp/xM2mGhSEpHW/eH41rzRz
         xYa6GUUeMjA1gc/7M5/0Yg4wO8fT31Lh8IRVvftpddIBqnblWmcg21ieiXJKn6Y5Lt+F
         07pb/czgBMlN1PCpYw4adqKU2dMSJIJB1ddC1Vg+7Ls4enbIckOpHy8DVpg71jHS5OQH
         dve5aZVg5XD/f1uxYSAT94c78iz9aewbq3p4mJkDToGrcyWR1XX+DnWtvoweFimkiziD
         43faTyp0FclImUMkZgDWiFpBTi18T6NzCkDoRVcuG8r6ZQ/rrLgHC3YBTlpSbQOq8ari
         VNNA==
X-Forwarded-Encrypted: i=1; AL+hErHPqpGUwfBDeRfSOTIem5ihJxDInf+s2qjH9Eh5+ilB2vEDHICYgWqQfkQgAdHzOo3eqFv8xvgRxIKgDQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHd8LtjihkdCuV8pGMx7y0rNnVQ1IM4QkAT0fSEZOOfTcfzzbBU
	F9Ae9vek882sfQ6XjBSVmskHguld9TBWotqBWXao0nGhAiLtT28ZsbmT
X-Gm-Gg: AZFdTZeD8lxayP/BJSeOzpvo1+kbkgtOJkILygKeF3vqwCVwTOXZcVvXsMta67TMwIB
	W3OVux+rg3KzB1GQ5SLuPgtAZQ6or9fXJhvop9r/0IQkcjyTlG08mU9ylyeaJbiZDuY5Yxc3QFo
	uy1Ak4OhK5Ytnoos8lfZU2idWIzH/JbM2FExWu/IayZ38tLuzM/BtNTLqaecYdZOXJCmos++YMv
	uzvS218FOT8iQIVqDhqacjUSzziSkg+z9mqyMNsm9220xmbrO5k6W6otXzUKbV5yIcVaG69KMfm
	aLGDjiAzJVhV47bI+HL/0v+/I2N5RlZIFkHbd/sHUkTGqW1P1CTlZAdUrvtoYQs7dMTdBHNP9ub
	+6XLfF2giW8QSSr+Et4mHQqCIpqrn3RPv9t9kFkJzKhdoeOT7W+557o5/b8KUVoEZShYK5pTbeY
	SVk77Ejd985PmJSmJyEKXWiJDGIqp9x0mKfnOJUvLuXaKda2psBQk+63nFzModTUFYpbVW67NI5
	GCooqgTxO0lHROZSbRD0kEotm7qiSBBjw44S9cVqA0gpuRbbKrxMxSWcHJF82JCE8NEXyaOVfpW
	pSLn6AmnaohNgfg0LURhw5W8A2E8XOW268Apk2UKZscSUoaMMuv8wNTF/ty1IFQK8wZLLILuHQc
	LCqPSd2BUy0xyEUD++X2VKw6B/G8=
X-Received: by 2002:a05:600c:1d22:b0:4bd:ccd3:7281 with SMTP id 5b1f17b1804b1-4bdcf8d9ddfmr518432855e9.28.1798822924008;
        Fri, 01 Jan 2027 09:02:04 -0800 (PST)
Received: from dmig-l13.lan ([2a02:2455:ffd8:3900::c9b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcec99e9asm701586285e9.10.2027.01.01.09.02.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:02:03 -0800 (PST)
From: Dmitriy Geels <dmitriy.geels@gmail.com>
To: jikos@kernel.org
Cc: bentiss@kernel.org,
	hadess@hadess.net,
	lains@riseup.net,
	rydberg@bitmath.org,
	linux-input@vger.kernel.org,
	dmitriy.geels@gmail.com
Subject: [PATCH v7 4/5] HID: logitech-hidpp: propagate touchpad slot initialization errors
Date: Fri,  1 Jan 2027 18:01:57 +0100
Message-ID: <20270101170158.143198-5-dmitriy.geels@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101170158.143198-1-dmitriy.geels@gmail.com>
References: <20270101170158.143198-1-dmitriy.geels@gmail.com>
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

If input_mt_init_slots() fails, the driver still registers a touchpad
that cannot track contacts. Propagate the error through input setup
and free the unregistered device so a later connection can retry.

This is an AI-assisted patch.

Fixes: 2f31c5252910 ("HID: Introduce hidpp, a module to handle Logitech hid++ devices")
Signed-off-by: Dmitriy Geels <dmitriy.geels@gmail.com>
---
 drivers/hid/hid-logitech-hidpp.c | 36 ++++++++++++++++++++------------
 1 file changed, 23 insertions(+), 13 deletions(-)

diff --git a/drivers/hid/hid-logitech-hidpp.c b/drivers/hid/hid-logitech-hidpp.c
index 719a53e8d8bd..0fc8ca4618fe 100644
--- a/drivers/hid/hid-logitech-hidpp.c
+++ b/drivers/hid/hid-logitech-hidpp.c
@@ -2958,8 +2958,8 @@ static int wtp_input_mapping(struct hid_device *hdev, struct hid_input *hi,
 	return -1;
 }
 
-static void wtp_populate_input(struct hidpp_device *hidpp,
-			       struct input_dev *input_dev)
+static int wtp_populate_input(struct hidpp_device *hidpp,
+			      struct input_dev *input_dev)
 {
 	struct wtp_data *wd = hidpp->private_data;
 
@@ -2983,8 +2983,8 @@ static void wtp_populate_input(struct hidpp_device *hidpp,
 	else
 		__set_bit(INPUT_PROP_BUTTONPAD, input_dev->propbit);
 
-	input_mt_init_slots(input_dev, wd->maxcontacts, INPUT_MT_POINTER |
-		INPUT_MT_DROP_UNUSED);
+	return input_mt_init_slots(input_dev, wd->maxcontacts, INPUT_MT_POINTER |
+				   INPUT_MT_DROP_UNUSED);
 }
 
 static void wtp_touch_event(struct hidpp_device *hidpp,
@@ -4075,13 +4075,18 @@ static int hidpp_input_mapped(struct hid_device *hdev, struct hid_input *hi,
 }
 
 
-static void hidpp_populate_input(struct hidpp_device *hidpp,
-				 struct input_dev *input)
+static int hidpp_populate_input(struct hidpp_device *hidpp,
+				struct input_dev *input)
 {
-	if (hidpp->quirks & HIDPP_QUIRK_CLASS_WTP)
-		wtp_populate_input(hidpp, input);
-	else if (hidpp->quirks & HIDPP_QUIRK_CLASS_M560)
+	int ret;
+
+	if (hidpp->quirks & HIDPP_QUIRK_CLASS_WTP) {
+		ret = wtp_populate_input(hidpp, input);
+		if (ret)
+			return ret;
+	} else if (hidpp->quirks & HIDPP_QUIRK_CLASS_M560) {
 		m560_populate_input(hidpp, input);
+	}
 
 	if (hidpp->quirks & HIDPP_QUIRK_HIDPP_WHEELS)
 		hidpp10_wheel_populate_input(hidpp, input);
@@ -4091,6 +4096,8 @@ static void hidpp_populate_input(struct hidpp_device *hidpp,
 
 	if (hidpp->quirks & HIDPP_QUIRK_HIDPP_REPROG_CONTROLS_BTNS)
 		hidpp20_reprog_controls_populate_input(hidpp, input);
+
+	return 0;
 }
 
 static int hidpp_input_configured(struct hid_device *hdev, struct hid_input *hidinput)
@@ -4131,7 +4138,10 @@ static int hidpp_input_configured(struct hid_device *hdev, struct hid_input *hid
 		}
 	}
 
-	hidpp_populate_input(hidpp, input);
+	ret = hidpp_populate_input(hidpp, input);
+	if (ret)
+		return ret;
+
 	hidpp->input = input;
 
 	return 0;
@@ -4601,9 +4611,9 @@ static void hidpp_connect_event(struct work_struct *work)
 		return;
 	}
 
-	hidpp_populate_input(hidpp, input);
-
-	ret = input_register_device(input);
+	ret = hidpp_populate_input(hidpp, input);
+	if (!ret)
+		ret = input_register_device(input);
 	if (ret) {
 		input_free_device(input);
 		return;
-- 
2.98.0

