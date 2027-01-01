Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798831373;
	b=zoC+EEf9XM2lcY+3tsaAW2SnroBRruDeLxKVvvsgLmROej/T+Bmzl22OdhM1Wv0j/TAE
	 8T1FeEh2RY/3rsdtaiHUsVmLmyj8VizI+mrRu/3mfLM04udDSGehkWMLquq9KSIxhK/ZP
	 mHCEWpKO2urrZABDVkX7Wd7od2JtXlVDcYGoM8bxlGavXsYQTUhgA3wIDXxhzrbXwzZYz
	 io1/IN1RDQd3nlAc5rMHAOJ7COaNSJib4zdJzOCtmFbHacETgQVBTFxZICif5GLLiVZKv
	 DGGJs2tKRwMTv0/5WIJjrOKF8Ygf6vSBzFx0272D69NYNcfVTIZ4rqYrDuGbIJipHyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798831373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6wS3BtDL83epZohuOBrrISiIli0hp4K+OdnkdfJJxYs=;
	b=D+7U81lAxONXxLeMc8YvHE3x8niMQpwjvsrTR8NKL+fSvyu6kE6ZbT2n3ira6KdN2h96
	 UoGufbulAJaRTIy2WyM1qhfE89/rSCpvYUQxyorqN0kXAPdYJqcFj0WtxVnuHiypgQZoj
	 /22N4hhNZ4wvqrdF0Ad/bxjrS8utfRcdNLykbC6vMXCXZ3vvoy3bK39D0mfFgi9YZ7+Ea
	 huMDUV7W1L721gJgPv00U+g1tiJnjvtsSEy4C8hk9QYB4wai2L8fpFTzNVWRq5SUidsfX
	 VC+jnHhgYAwc9ORBVAlwsDDd6fYb9ufDKV0nopAsw2JoXhzr+QZBMqmwPsFJTg37xrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ybm+zFrI;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D130606A31F
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 19:22:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D130606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ybm+zFrI
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso4806858f8f.3
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 11:22:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798831371; x=1799436171; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6wS3BtDL83epZohuOBrrISiIli0hp4K+OdnkdfJJxYs=;
        b=Ybm+zFrI/jr1Sc6AoiBIYYTPqHA50V/zgmBOObQPn6PDH1Y5KztkqoUKvAwONVP9AJ
         9ANCDA3OSNX7md5s8LzBXA8Kh5s2TJHAFWXulpgbG7vz2Isz4nmWU8IBcZaDLZrYLUNX
         wQWELhtwcov00XpwNC+8clNU3AhFGvuL1AB49LCty2ar4fzeNXGmQcGjXyBC0Jxf+bH2
         m1c8NxqH1+MTaV1Axbguxy0S+Mz0e/qqwF+q4V6ysjZ3T7pQB7dMUUcHn2a8XaOm3/fT
         5tZG6xf6jo1L4a57by20TQHWOS4U/dHH2Ug/GOpAQ7wfEzvQO749JKaWNOt3NsFer7i7
         5yiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798831371; x=1799436171;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6wS3BtDL83epZohuOBrrISiIli0hp4K+OdnkdfJJxYs=;
        b=zVrQ5wq6dxqV0zD2SANPoBzLEv49/T2lmEQtb/SP8fqJHtwaBfe2jKLKdPLT5aDkFp
         HWZ7a1WHkTzZX/L++ZxEUp8WLITVwm/vRnqpLj6LDrHTQ1E+6USXBvGR0fbzNTEwEnkO
         jjdm5+l9m2Gp2P2T+Er+Y/u64NHHDv9EhwAym0FQLSI4CTTwKu5D5e+VIFmaLqkvT/Wx
         xYjIC0RBR8hParmHNMzJOvPpnFp2fqaatCy68olg1lU4ByTDXl+8PZNjZbGEQjC/yJys
         Kd1w5IK0PGeUATH0N5zUL/Fn6jVyxej+CT14hTBz/XmMK38RHwpHK0w+vThjLvL44K1M
         VKHA==
X-Forwarded-Encrypted: i=1; AL+hErEbTDQ0OhbCQRu/TFg5gg3K51Yk/7Hk7WioQjka57QooQpdrADW7tl6a1sZo/mFyuAsqv7YQnBVpqyBrA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFH6vOt2dTeTReaxjm/bYv94wyoJUI4NXpPy0rcz2p5R5lBuE4v
	kTux4wrGcpI65D5+3o2nV7IpHEjdeG0rnZrB3XrK1mkZoYPfHsHPrub6aDsTiPX10R4=
X-Gm-Gg: AZFdTZeVE/FFSQMLFIVobLzaqvMuu2fnklfW677Oo2dbhoYJObOu4imvOhRtl0O0DGZ
	oy0plHoZvnryJXF5McpUS+9uwrkJdjax7SSM+iLdTIJ+mVNIxwtMDJVr/miTrVBQAaIBt+cpdWg
	7A6LY+sSuYpEPmkEoXy3uGz3TkDLMA+FEpEXzbCSfHYPeTLdFhOOBZi4KqLxPuH9rrHRSVEykGI
	nbTFzO3TR9m0zcofhkLp/Gc10KsLHilqsT/yPjT3dPMaI3b7J/wBuk7bdiTVlUx8+3Z7wQKxFRs
	XMlsHO09u/1s0rg/MO9CHyOHeTV1ROJX61Wi8YbFvIGr4WJMAqRLg1XMhbKrqazEKqB4slCl/YC
	TzAKCxzbsicwTbtiRl1XgiCkIVCjr9Ih+nAA0dwcFbYB2E0PnqIeny+kgFXz0iqG+i5fULXVoy5
	3lYBVQY7GvDSLRj2b8OsZ4AZkl4V12be1/BuYriRO+uDNHrqlJtQ0Am4Hv4N/h13CJ/a+yJkkcm
	6ttpzutJj5fY7I0DLbE1YHyk4ulEXrVPx4QmvBo5xmI85Tf1CZMejNRfHAq+OyFTLcQOwBKXQtA
	gZfLRs0HHVtPbW12aLA70ZDEUZGKR8lDYMdq0x00Vhfs3wWlC/47Slza/1yY+MhouZK3WpSH6mM
	pzsg9fg2gKugDXcZgJAtHAAO1l0qPaNHp9haCV4mLs6RrpiaM
X-Received: by 2002:a05:600d:82f1:b0:4bf:3937:a9e with SMTP id 5b1f17b1804b1-4bf39370c50mr230009535e9.3.1798831371452;
        Fri, 01 Jan 2027 11:22:51 -0800 (PST)
Received: from dmig-l13.lan ([2a02:2455:ffd8:3900::c9b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm1062620485e9.5.2027.01.01.11.22.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:22:51 -0800 (PST)
From: Dmitriy Geels <dmitriy.geels@gmail.com>
To: jikos@kernel.org
Cc: bentiss@kernel.org,
	hadess@hadess.net,
	lains@riseup.net,
	rydberg@bitmath.org,
	linux-input@vger.kernel.org,
	dmitriy.geels@gmail.com
Subject: [PATCH v9 4/5] HID: logitech-hidpp: propagate touchpad slot initialization errors
Date: Fri,  1 Jan 2027 20:22:41 +0100
Message-ID: <20270101192242.191405-5-dmitriy.geels@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101192242.191405-1-dmitriy.geels@gmail.com>
References: <20270101192242.191405-1-dmitriy.geels@gmail.com>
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
index 857c27497129..4f6d4bb84fb4 100644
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
@@ -4073,13 +4073,18 @@ static int hidpp_input_mapped(struct hid_device *hdev, struct hid_input *hi,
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
@@ -4089,6 +4094,8 @@ static void hidpp_populate_input(struct hidpp_device *hidpp,
 
 	if (hidpp->quirks & HIDPP_QUIRK_HIDPP_REPROG_CONTROLS_BTNS)
 		hidpp20_reprog_controls_populate_input(hidpp, input);
+
+	return 0;
 }
 
 static int hidpp_input_configured(struct hid_device *hdev, struct hid_input *hidinput)
@@ -4129,7 +4136,10 @@ static int hidpp_input_configured(struct hid_device *hdev, struct hid_input *hid
 		}
 	}
 
-	hidpp_populate_input(hidpp, input);
+	ret = hidpp_populate_input(hidpp, input);
+	if (ret)
+		return ret;
+
 	hidpp->input = input;
 
 	return 0;
@@ -4599,9 +4609,9 @@ static void hidpp_connect_event(struct work_struct *work)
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

