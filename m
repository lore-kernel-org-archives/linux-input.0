Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332748;
	b=ohop74zlhdL8jfto3DVJH3wHNUp2Wuhwzo58Zfz4xxiGGn5Gfbm/3MgrWbig+9Uj2dqD
	 iBf9WnMaZGBT1xEx2IRu7wxDtsfDkY2Bv1X0aai4GqrrCl2//RJ8QTyeYfI8WQawm4leE
	 5aOrK5SFUiv+sy+mjvkiSlY6IzcnG36Jfh3lORELziyn1CdOkq+e72PTG29bpelO5qlqS
	 2k5drCdSGjLRTDV6iMXSrFGMQK8So85ZWquso5oiPhnAhcuOiHvohrWmelmmk/EhQiju8
	 k9m9glyWbqY/y1oU2M5XTJ1gYutmLvg9dNRdvE1MC+uER6b+2u/+De15YQuUB/zCQwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=GyrOYK+dJwqP0Gi4VDMW8yLhjK7XKXqKEwpeUI0ke3U=;
	b=NQP27epuo96erM6Eaaqd6uWCNTN6ZEIS92Qb3roJCuGKJV4fZHUeRojAo0tNcgfwaExM
	 3K6NbKHn9/HXQPaBv51MPDqK/NceLw/5d5dLSl1j+fCK8JygYeztGSKG4ANgAtH2ncVlk
	 aSOeds9NP3Vb8wFue9D95ibZ9bQcvlZ/zuf3+CyD3E4Bq3R+KHPQpDGyZHoYMNx2Dhi5X
	 7fUYrb2bbasCWingoXNpQTpnsAFCSyS85sQQMwEw6+EpVFOstbaaEz/cl/jTaTLnj3/qN
	 NNPUhTv6BZfXmGQZL6yTBUV2eiIPbvMhBavVJqwVd6OWF76dZHZHoV1o8y2Dte1XVUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=h4SgPEql;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FEDE606A326
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 11:05:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FEDE606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=h4SgPEql
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so401084f8f.3
        for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 03:05:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797332745; x=1797937545; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GyrOYK+dJwqP0Gi4VDMW8yLhjK7XKXqKEwpeUI0ke3U=;
        b=h4SgPEqlVgBF4ha07k1PtogXUcV+Iqs/fWTUQS/ezvsLNXr13GZl5L/79wryIpbkSP
         NCmW+9cdBxhPD5ScsyN2VC4ALyynqUpN0blV/DFmdXByQIldtCxrJKaJHk2b49GNkUNH
         c4Sslvf2Xq3xjGOkmGDe5TCQRhQusw10njbSGfC6ggpbpgPEgVwFs1zmePWiRH0k3sUy
         K6wTpVwHCBOyh0cwpUTsRuOHZm0DE6cYdr5UJ5jXM6ZbyHO8ePNxLyWBXSAanW9pLb41
         +KhYQifNfFUOVHYUy+XD7t8Xj3RiyGLaY1LKr3U8S8gow62EHHridkThFXYnGWtmYOlQ
         MefA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332745; x=1797937545;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GyrOYK+dJwqP0Gi4VDMW8yLhjK7XKXqKEwpeUI0ke3U=;
        b=zQKhahAjHey4Mgf5wTQKhHSrfTRsSWrR9gqj5OqHRdIooXErQdThLwYNyvCV0LfSpD
         PuLjbMjtDVBi7Wwy9cQqqolhziuolB+v9iEE+PTM5HB6J1BbqRPjpNQDPZma+pgasQYn
         VRthJq/+ZoJGt4WdIvaM0aa62TH+qD2K1ZyCSTsDGGpy4+K/HWWBvCKxuBICYx0qkRDB
         S8LlfjihGZvwzmQS4cIAzUQDuI+6cIB0jDktr/bU0ZhHEBtMZ0BVRaS8l+VwnwFrzqEd
         2LoMH+etrsrp9Q3lEBBDy7/GuXT3tcaMukxn+LMY1CSu5tzUPDZkJcy0WHbhb6623nZU
         Q8nw==
X-Gm-Message-State: AB4q+uGqYNE4b7YWy9eDQcaFg9JQ3AC9aeDQj3YVczMK3qYFB9xb/1oa
	SCSVSSv8q5semskYHNqRanum67fbdTBcWNMUuXdEobrKy8F+SKkAetLUq7/SI/QBT7o=
X-Gm-Gg: AZFdTZdUT1NY15J7hZf4OUqSZzJg8yvZfHUTm8bWLV0nyOsb1/StRduV8Ou4yDC0pZr
	eoHfAnPypn7nUPM9u+8QEUk9xtlf2bTdXi+Y0e3CW9LtBmx0K3ACxdlmyol5kqbu1mcVVhhDY9g
	xkQAh26iFUTg6Sng4xj2aSUl3W9AoblvWNhwWaPlSUrKygVkTrfN2kMZRpBlMrp9ceHaV7jeiKb
	hVLQst8AlgNhlEUU/OIlRSk1JJLLTnnssXB//3asyuFD8TSQ5vMwDHrDwrkYo7UTzUHiSvlaQQ9
	bCBDZHH9xxpz3O9smX3zKIiKpAxoW/1YbWuMwIpVlcN1xPL1t2KC5tYh8U3uqQaeTlhilI+j9+j
	mfKGYrdYjhM89dRcAh3QqS3AhXNNyXC0JViGfI1STNqUJM/czkKYzAuiILt5TTqeSFcfIaabHfe
	GvUAFpM6rLXn45sHF++iyo1sUw91LCftk/bTCz9F7TJxpm9/ud2CJf0GOrKWhLFE8aOkp1llWne
	Z9/ZORQ12EuzyV09O/yooy/GkMKk56JrqduKU5zgmqdhHzznizBLXXPfGLxJSwvZDMXDv6Xhtnl
	l+PDn1I3a7GI10EJkzr3CdGoWDE+U2tuPFU/S2WPFdewDFQAFPVr33LpYfHP1bNCmZxtEiC4ab4
	vVTczOPxszatHayCp5MP14At/L39FSFcz57utTA==
X-Received: by 2002:a05:6000:29c8:b0:4a7:35af:c83c with SMTP id ffacd0b85a97d-4e55a9c4f36mr11411034f8f.43.1797332745518;
        Tue, 15 Dec 2026 03:05:45 -0800 (PST)
Received: from localhost (p200300f65f125a087f80a665a2553fee.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:7f80:a665:a255:3fee])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f66ccf0sm2807859f8f.59.2026.12.15.03.05.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:05:44 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>,
	"Christian A. Ehrhardt" <lk@c--e.de>
Subject: [PATCH v2 1/9] HID: asus: Use designated initializer for hid_device_id
Date: Tue, 15 Dec 2026 12:05:02 +0100
Message-ID:  <ce9cb0381369ba8292613cbe2b91cd81b0fc57fb.1797330265.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797330265.git.u.kleine-koenig@baylibre.com>
References: <cover.1797330265.git.u.kleine-koenig@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=11034; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=b0HcKQJU2RAn8q3C/P5hBfkh7BLYef5aQLaPpFhoBnI=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrIR7hW0QwL1M5MvmD4Ye1hSCYNjgSey/LDK6gV 0vHu9UKT+SJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCayEe4QAKCRCPgPtYfRL+ Tvc+B/9GtRouyjct/z3Fyp6QppZkgANbGiU109GObVemwR6w4BeXmHed3HD8rnD4FTGkkJsz7xN rJ3KAym0pHYTjWm5XRTUI8GlwwmGxLy1vfkNtDLSq3C5spDpKRtbMi2XjefhhMZHI3EacCEc2U0 gDQWHtOmx7FhKOU4PPFci6RrKcS3nuG8D+s4KzPsV3m9/t1rfTNcGisDLqHuUXOderVLsy2FMFz 8vG7kHifLSO2Ugy5QXgQurKy3F0qNbYMgfm2/d31vJ7t/gOq3B1bvDWTNS9tltAFl3wl1j+iWP6 HBp1lO/llO4Qt99t4MhZaQhpFJQotb3YCw5e03IR+/mZHFgj
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

Named initializers are better readable and more robust to changes of the
struct definition. This robustness is relevant for a planned change to
struct hid_device_id replacing .driver_data by an anonymous union.

Reviewed-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/hid/hid-asus.c | 206 ++++++++++++++++++++++++-----------------
 1 file changed, 123 insertions(+), 83 deletions(-)

diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
index e41874df5400..faba13729f14 100644
--- a/drivers/hid/hid-asus.c
+++ b/drivers/hid/hid-asus.c
@@ -1902,100 +1902,140 @@ static const __u8 *asus_report_fixup(struct hid_device *hdev, __u8 *rdesc,
 }
 
 static const struct hid_device_id asus_devices[] = {
-	{ HID_I2C_DEVICE(USB_VENDOR_ID_ASUSTEK,
-		USB_DEVICE_ID_ASUSTEK_I2C_KEYBOARD), I2C_KEYBOARD_QUIRKS},
-	{ HID_I2C_DEVICE(USB_VENDOR_ID_ASUSTEK,
-		USB_DEVICE_ID_ASUSTEK_I2C_ZENBOOK_KEYBOARD),
-	  I2C_KEYBOARD_QUIRKS | QUIRK_FILTER_CAMERA_COMPANION },
-	{ HID_I2C_DEVICE(USB_VENDOR_ID_ASUSTEK,
-		USB_DEVICE_ID_ASUSTEK_I2C_TOUCHPAD), I2C_TOUCHPAD_QUIRKS },
-	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
-		USB_DEVICE_ID_ASUSTEK_ROG_KEYBOARD1), QUIRK_USE_KBD_BACKLIGHT },
-	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
-		USB_DEVICE_ID_ASUSTEK_ROG_KEYBOARD2), QUIRK_USE_KBD_BACKLIGHT },
-	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
-		USB_DEVICE_ID_ASUSTEK_ROG_KEYBOARD3), QUIRK_G752_KEYBOARD },
-	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
-		USB_DEVICE_ID_ASUSTEK_FX503VD_KEYBOARD),
-	  QUIRK_USE_KBD_BACKLIGHT },
-	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
-		USB_DEVICE_ID_ASUSTEK_GL553VW_KEYBOARD),
-	  QUIRK_USE_KBD_BACKLIGHT | QUIRK_ROG_NKEY_KEYBOARD },
-	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
-	    USB_DEVICE_ID_ASUSTEK_ROG_NKEY_KEYBOARD),
-	  QUIRK_USE_KBD_BACKLIGHT | QUIRK_ROG_NKEY_KEYBOARD },
-	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
-	    USB_DEVICE_ID_ASUSTEK_ROG_NKEY_KEYBOARD2),
-	  QUIRK_USE_KBD_BACKLIGHT | QUIRK_ROG_NKEY_KEYBOARD | QUIRK_HID_FN_LOCK },
-	{ HID_I2C_DEVICE(USB_VENDOR_ID_ASUSTEK,
-	    USB_DEVICE_ID_ASUSTEK_ROG_NKEY_KEYBOARD2),
-	  QUIRK_USE_KBD_BACKLIGHT | QUIRK_ROG_NKEY_KEYBOARD | QUIRK_HID_FN_LOCK },
-	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
-	    USB_DEVICE_ID_ASUSTEK_ROG_Z13_LIGHTBAR),
-	  QUIRK_USE_KBD_BACKLIGHT | QUIRK_ROG_NKEY_KEYBOARD },
-	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
-	    USB_DEVICE_ID_ASUSTEK_ROG_NKEY_ALLY),
-	  QUIRK_USE_KBD_BACKLIGHT | QUIRK_ROG_NKEY_KEYBOARD | QUIRK_ROG_ALLY_XPAD},
-	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
-	    USB_DEVICE_ID_ASUSTEK_ROG_NKEY_ALLY_X),
-	  QUIRK_USE_KBD_BACKLIGHT | QUIRK_ROG_NKEY_KEYBOARD | QUIRK_ROG_ALLY_XPAD },
-	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
-	    USB_DEVICE_ID_ASUSTEK_XGM_2022),
+	{
+		HID_I2C_DEVICE(USB_VENDOR_ID_ASUSTEK,
+			       USB_DEVICE_ID_ASUSTEK_I2C_KEYBOARD),
+		.driver_data = I2C_KEYBOARD_QUIRKS,
+	}, {
+		HID_I2C_DEVICE(USB_VENDOR_ID_ASUSTEK,
+			       USB_DEVICE_ID_ASUSTEK_I2C_ZENBOOK_KEYBOARD),
+		.driver_data = I2C_KEYBOARD_QUIRKS | QUIRK_FILTER_CAMERA_COMPANION,
+	}, {
+		HID_I2C_DEVICE(USB_VENDOR_ID_ASUSTEK,
+			       USB_DEVICE_ID_ASUSTEK_I2C_TOUCHPAD),
+		.driver_data = I2C_TOUCHPAD_QUIRKS,
+	}, {
+		HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
+			       USB_DEVICE_ID_ASUSTEK_ROG_KEYBOARD1),
+		.driver_data = QUIRK_USE_KBD_BACKLIGHT,
+	}, {
+		HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
+			       USB_DEVICE_ID_ASUSTEK_ROG_KEYBOARD2),
+		.driver_data = QUIRK_USE_KBD_BACKLIGHT,
+	}, {
+		HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
+			       USB_DEVICE_ID_ASUSTEK_ROG_KEYBOARD3),
+		.driver_data = QUIRK_G752_KEYBOARD,
+	}, {
+		HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
+			       USB_DEVICE_ID_ASUSTEK_FX503VD_KEYBOARD),
+		.driver_data = QUIRK_USE_KBD_BACKLIGHT,
+	}, {
+		HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
+			       USB_DEVICE_ID_ASUSTEK_GL553VW_KEYBOARD),
+		.driver_data = QUIRK_USE_KBD_BACKLIGHT | QUIRK_ROG_NKEY_KEYBOARD,
+	}, {
+		HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
+			       USB_DEVICE_ID_ASUSTEK_ROG_NKEY_KEYBOARD),
+		.driver_data = QUIRK_USE_KBD_BACKLIGHT | QUIRK_ROG_NKEY_KEYBOARD,
+	}, {
+		HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
+			       USB_DEVICE_ID_ASUSTEK_ROG_NKEY_KEYBOARD2),
+		.driver_data = QUIRK_USE_KBD_BACKLIGHT | QUIRK_ROG_NKEY_KEYBOARD | QUIRK_HID_FN_LOCK,
+	}, {
+		HID_I2C_DEVICE(USB_VENDOR_ID_ASUSTEK,
+			       USB_DEVICE_ID_ASUSTEK_ROG_NKEY_KEYBOARD2),
+		.driver_data = QUIRK_USE_KBD_BACKLIGHT | QUIRK_ROG_NKEY_KEYBOARD | QUIRK_HID_FN_LOCK,
+	}, {
+		HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
+			       USB_DEVICE_ID_ASUSTEK_ROG_Z13_LIGHTBAR),
+		.driver_data = QUIRK_USE_KBD_BACKLIGHT | QUIRK_ROG_NKEY_KEYBOARD,
+	}, {
+		HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
+			       USB_DEVICE_ID_ASUSTEK_ROG_NKEY_ALLY),
+		.driver_data = QUIRK_USE_KBD_BACKLIGHT | QUIRK_ROG_NKEY_KEYBOARD | QUIRK_ROG_ALLY_XPAD,
+	}, {
+		HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
+			       USB_DEVICE_ID_ASUSTEK_ROG_NKEY_ALLY_X),
+		.driver_data = QUIRK_USE_KBD_BACKLIGHT | QUIRK_ROG_NKEY_KEYBOARD | QUIRK_ROG_ALLY_XPAD,
+	}, {
+		HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
+			       USB_DEVICE_ID_ASUSTEK_XGM_2022),
+	}, {
+		HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
+			       USB_DEVICE_ID_ASUSTEK_XGM_2023),
+	}, {
+		HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
+			       USB_DEVICE_ID_ASUSTEK_ROG_CLAYMORE_II_KEYBOARD),
+		.driver_data = QUIRK_ROG_CLAYMORE_II_KEYBOARD,
+	}, {
+		HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
+			       USB_DEVICE_ID_ASUSTEK_T100TA_KEYBOARD),
+		.driver_data = QUIRK_T100_KEYBOARD | QUIRK_NO_CONSUMER_USAGES,
+	}, {
+		HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
+			       USB_DEVICE_ID_ASUSTEK_T100TAF_KEYBOARD),
+		.driver_data = QUIRK_T100_KEYBOARD | QUIRK_NO_CONSUMER_USAGES,
+	}, {
+		HID_USB_DEVICE(USB_VENDOR_ID_CHICONY, USB_DEVICE_ID_ASUS_AK1D),
+	}, {
+		HID_USB_DEVICE(USB_VENDOR_ID_TURBOX, USB_DEVICE_ID_ASUS_MD_5110),
+	}, {
+		HID_USB_DEVICE(USB_VENDOR_ID_JESS, USB_DEVICE_ID_ASUS_MD_5112),
+	}, {
+		HID_BLUETOOTH_DEVICE(USB_VENDOR_ID_ASUSTEK,
+				     USB_DEVICE_ID_ASUSTEK_T100CHI_KEYBOARD),
+		.driver_data = QUIRK_T100CHI,
+	}, {
+		HID_USB_DEVICE(USB_VENDOR_ID_ITE, USB_DEVICE_ID_ITE_MEDION_E1239T),
+		.driver_data = QUIRK_MEDION_E1239T,
 	},
-	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
-	    USB_DEVICE_ID_ASUSTEK_XGM_2023),
-	},
-	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
-	    USB_DEVICE_ID_ASUSTEK_ROG_CLAYMORE_II_KEYBOARD),
-	  QUIRK_ROG_CLAYMORE_II_KEYBOARD },
-	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
-		USB_DEVICE_ID_ASUSTEK_T100TA_KEYBOARD),
-	  QUIRK_T100_KEYBOARD | QUIRK_NO_CONSUMER_USAGES },
-	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
-		USB_DEVICE_ID_ASUSTEK_T100TAF_KEYBOARD),
-	  QUIRK_T100_KEYBOARD | QUIRK_NO_CONSUMER_USAGES },
-	{ HID_USB_DEVICE(USB_VENDOR_ID_CHICONY, USB_DEVICE_ID_ASUS_AK1D) },
-	{ HID_USB_DEVICE(USB_VENDOR_ID_TURBOX, USB_DEVICE_ID_ASUS_MD_5110) },
-	{ HID_USB_DEVICE(USB_VENDOR_ID_JESS, USB_DEVICE_ID_ASUS_MD_5112) },
-	{ HID_BLUETOOTH_DEVICE(USB_VENDOR_ID_ASUSTEK,
-		USB_DEVICE_ID_ASUSTEK_T100CHI_KEYBOARD), QUIRK_T100CHI },
-	{ HID_USB_DEVICE(USB_VENDOR_ID_ITE, USB_DEVICE_ID_ITE_MEDION_E1239T),
-		QUIRK_MEDION_E1239T },
 	/*
 	 * Zenbook Duo detachable keyboards. The touchpad shows up as a
 	 * separate HID device with the same IDs, over USB and Bluetooth:
 	 * bind to the HID_GROUP_GENERIC group only, like the ROG Z13 Folio
 	 * below, so that hid-multitouch keeps handling it.
 	 */
-	{ HID_DEVICE(BUS_USB, HID_GROUP_GENERIC, USB_VENDOR_ID_ASUSTEK,
-	    USB_DEVICE_ID_ASUSTEK_ZENBOOK_DUO_UX8406MA_KEYBOARD),
-	  QUIRK_USE_KBD_BACKLIGHT | QUIRK_ZENBOOK_DUO_KEYBOARD },
-	{ HID_DEVICE(BUS_BLUETOOTH, HID_GROUP_GENERIC, USB_VENDOR_ID_ASUSTEK,
-	    BT_DEVICE_ID_ASUSTEK_ZENBOOK_DUO_UX8406MA_KEYBOARD),
-	  QUIRK_USE_KBD_BACKLIGHT | QUIRK_ZENBOOK_DUO_KEYBOARD },
-	{ HID_DEVICE(BUS_USB, HID_GROUP_GENERIC, USB_VENDOR_ID_ASUSTEK,
-	    USB_DEVICE_ID_ASUSTEK_ZENBOOK_DUO_UX8406CA_KEYBOARD),
-	  QUIRK_USE_KBD_BACKLIGHT | QUIRK_ZENBOOK_DUO_KEYBOARD },
-	{ HID_DEVICE(BUS_BLUETOOTH, HID_GROUP_GENERIC, USB_VENDOR_ID_ASUSTEK,
-	    BT_DEVICE_ID_ASUSTEK_ZENBOOK_DUO_UX8406CA_KEYBOARD),
-	  QUIRK_USE_KBD_BACKLIGHT | QUIRK_ZENBOOK_DUO_KEYBOARD },
-	{ HID_DEVICE(BUS_USB, HID_GROUP_GENERIC, USB_VENDOR_ID_ASUSTEK,
-	    USB_DEVICE_ID_ASUSTEK_ZENBOOK_DUO_UX8407AA_KEYBOARD),
-	  QUIRK_USE_KBD_BACKLIGHT | QUIRK_ZENBOOK_DUO_KEYBOARD },
-	{ HID_DEVICE(BUS_BLUETOOTH, HID_GROUP_GENERIC, USB_VENDOR_ID_ASUSTEK,
-	    BT_DEVICE_ID_ASUSTEK_ZENBOOK_DUO_UX8407AA_KEYBOARD),
-	  QUIRK_USE_KBD_BACKLIGHT | QUIRK_ZENBOOK_DUO_KEYBOARD },
+	{
+		HID_DEVICE(BUS_USB, HID_GROUP_GENERIC, USB_VENDOR_ID_ASUSTEK,
+			   USB_DEVICE_ID_ASUSTEK_ZENBOOK_DUO_UX8406MA_KEYBOARD),
+		.driver_data = QUIRK_USE_KBD_BACKLIGHT | QUIRK_ZENBOOK_DUO_KEYBOARD,
+	}, {
+		HID_DEVICE(BUS_BLUETOOTH, HID_GROUP_GENERIC, USB_VENDOR_ID_ASUSTEK,
+			   BT_DEVICE_ID_ASUSTEK_ZENBOOK_DUO_UX8406MA_KEYBOARD),
+		.driver_data = QUIRK_USE_KBD_BACKLIGHT | QUIRK_ZENBOOK_DUO_KEYBOARD,
+	}, {
+		HID_DEVICE(BUS_USB, HID_GROUP_GENERIC, USB_VENDOR_ID_ASUSTEK,
+			   USB_DEVICE_ID_ASUSTEK_ZENBOOK_DUO_UX8406CA_KEYBOARD),
+		.driver_data = QUIRK_USE_KBD_BACKLIGHT | QUIRK_ZENBOOK_DUO_KEYBOARD,
+	}, {
+		HID_DEVICE(BUS_BLUETOOTH, HID_GROUP_GENERIC, USB_VENDOR_ID_ASUSTEK,
+			   BT_DEVICE_ID_ASUSTEK_ZENBOOK_DUO_UX8406CA_KEYBOARD),
+		.driver_data = QUIRK_USE_KBD_BACKLIGHT | QUIRK_ZENBOOK_DUO_KEYBOARD,
+	}, {
+		HID_DEVICE(BUS_USB, HID_GROUP_GENERIC, USB_VENDOR_ID_ASUSTEK,
+			   USB_DEVICE_ID_ASUSTEK_ZENBOOK_DUO_UX8407AA_KEYBOARD),
+		.driver_data = QUIRK_USE_KBD_BACKLIGHT | QUIRK_ZENBOOK_DUO_KEYBOARD,
+	}, {
+		HID_DEVICE(BUS_BLUETOOTH, HID_GROUP_GENERIC, USB_VENDOR_ID_ASUSTEK,
+			   BT_DEVICE_ID_ASUSTEK_ZENBOOK_DUO_UX8407AA_KEYBOARD),
+		.driver_data = QUIRK_USE_KBD_BACKLIGHT | QUIRK_ZENBOOK_DUO_KEYBOARD,
+	},
 	/*
 	 * Note bind to the HID_GROUP_GENERIC group, so that we only bind to the keyboard
 	 * part, while letting hid-multitouch.c handle the touchpad.
 	 */
-	{ HID_DEVICE(BUS_USB, HID_GROUP_GENERIC,
-		USB_VENDOR_ID_ASUSTEK, USB_DEVICE_ID_ASUSTEK_ROG_Z13_FOLIO),
-	  QUIRK_USE_KBD_BACKLIGHT | QUIRK_ROG_NKEY_KEYBOARD },
-	{ HID_DEVICE(BUS_USB, HID_GROUP_GENERIC,
-		USB_VENDOR_ID_ASUSTEK, USB_DEVICE_ID_ASUSTEK_T101HA_KEYBOARD) },
-	{ HID_DEVICE(BUS_USB, HID_GROUP_GENERIC,
-		USB_VENDOR_ID_ASUSTEK, USB_DEVICE_ID_ASUSTEK_T302CHI_KEYBOARD) },
+	{
+		HID_DEVICE(BUS_USB, HID_GROUP_GENERIC,
+			   USB_VENDOR_ID_ASUSTEK, USB_DEVICE_ID_ASUSTEK_ROG_Z13_FOLIO),
+		.driver_data = QUIRK_USE_KBD_BACKLIGHT | QUIRK_ROG_NKEY_KEYBOARD,
+	}, {
+		HID_DEVICE(BUS_USB, HID_GROUP_GENERIC,
+			   USB_VENDOR_ID_ASUSTEK, USB_DEVICE_ID_ASUSTEK_T101HA_KEYBOARD)
+	}, {
+		HID_DEVICE(BUS_USB, HID_GROUP_GENERIC,
+			   USB_VENDOR_ID_ASUSTEK, USB_DEVICE_ID_ASUSTEK_T302CHI_KEYBOARD)
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(hid, asus_devices);
-- 
2.53.0

