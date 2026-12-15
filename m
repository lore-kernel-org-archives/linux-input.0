Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332770;
	b=bqbMAVX4mbHAd7h3hYFm/3UZDb6ZHzSyVv/wOuNnMKAp9puusU0DFfKFThljA9db6cPX
	 uBz+rFDWxizkbqewvNdwqhB+ICq5z4y596Ulufz51RbBhs3ADwqsKruyly27FYyNseYLe
	 dTlrB9YUiXOiWrpqhYzW1Bwij/f9wI833OJg+pkHlBdwtKli7ViKBC6drOhHAohRhgQiS
	 l5aV7FtJNNldMxlTOLnNKxxM1wjVLsIqb3/KlGLAXMfZniKY+a+mTi421x4ngeao8r1au
	 u7R3Ttne5cjjWNE8OqvlmK7bLLNoKLbLVBzJRYcTW+axWBh5L7pAQ7oBz780RzFFZ5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=Bkycv+4i0OyaFL/Oq5GbPauUcNFL9L+bBMOgfWV5GhI=;
	b=MMjM79ZulRgd6lXfCTIc98i/DrGN70NoaqlFieRS2cm8wUyNKrMJhEPNDhTkUBYddjoA
	 2yu04QJp7CM1xkZ1pTzKVv+9beUDK2fl/f9RiddfNDT3ajeLNaB1o/P9N4/80Sv598Am8
	 v6zUz3aK0fYvpxqzfQIyGEwyfqPc/lMWKUfQWFc+FUUk8ubrykGkMtdLo2eQMU/YMSWW5
	 OKnorK9huIzaDwROdgM0HJbIJiq9rd80FK0zSqXVsYWQ8iYCTPuHh7s9pcyAs3tbdewAw
	 RUFvlTW2in7srZFTI+mQJ7dY3F27LoV2ry/zvWvV433MdctcYi0k7gg7anWCR2UMC5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=SuG3Ewir;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1741606A69B
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 11:06:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1741606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=SuG3Ewir
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so6524595e9.1
        for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 03:06:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797332767; x=1797937567; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Bkycv+4i0OyaFL/Oq5GbPauUcNFL9L+bBMOgfWV5GhI=;
        b=SuG3EwirLZIRbEVi51mSmVXRWrvNQwrBN286nmuFLriHVOauauau9a32HZmLNI7cuW
         QQBzWiz0CH6m2EEL6tgiGpgL3pRr9aEmD/DmJ7EHQfHRWeQyBraB8F1uIo6ODiOOZK+X
         ueVgjoGx+HOIMrLwjN8ug5OJcbW2YOSsKjjXWKg/wZh0rz6Xibzzf4nq9tejxfy9sz2A
         +s6J2rygt/qDjwj6Cn+/Ix7n4yUDOljSq8YI9jUfA0LGO1AWvZMH9rIG9BU7oBa4N1rc
         6bgLYIhqsfdL6zLXL2RpueC3w0cSuipbqks1p0PgxkuD2dKB/8HNKp/zNLPoMBkJEDGZ
         aWRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332767; x=1797937567;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bkycv+4i0OyaFL/Oq5GbPauUcNFL9L+bBMOgfWV5GhI=;
        b=149z7V8MlWmXCKvoHNgAOS9SPYkxPg5StnYrqkC0QsWB1mfr5quXUk2dX+dX+yxx+Y
         1+nm9PJuUDJFXhlHmM9CsiLHsbOsK8Eum2J0TdWDEslB7t1QQ+r2pT98cKv2ZP/wDIeP
         3yvrqFNEFw9HJBZF2NRLEccadnkkicT85JXzHRRE44M/80aABY/LsqFBvZ1UJ/gatzvj
         SsX0OGhBENP5KsIaah6NkbgeKzA9pWiMjEcXYcrr3kS38PnVT7+0lkfe8NdDXKEQtXy7
         r733NCDnne6A+MDFfcxqsiQHF8fe59eE7GPlObAom6M8lLuYhkc2ABbJW3ncrTUvRWsR
         Hc8g==
X-Forwarded-Encrypted: i=1; AL+hErHYouJsZzx3ejC2a81Q6qldjaDpTx8PlbdQGm31YpYs7563aCtR64ZJVqVUdWFgtL+ZryQw5HpSoDKvCA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF3dROrhbtRVqTLDabs0tVHEcZ75Ko52p3V7A8JWp+7UcNR3j5G
	dqWWmfv95kN+d/CU/VkDpXzf7VyvCuU1e9rWMq4/03cmgkE1o8bLAOM2iINJl17usTg=
X-Gm-Gg: AZFdTZej7fhFVU1ZqM0RVXwcqOimJkBIIW9E/qRm1+A+zSFYkZ22MIJn2G2vK+HvNue
	/Dxcigl7OG5HUP1wMzBN6l0E2p/jsSrXlwoDQ7hJvEPA7toVA+8KmDOiW+qfDoQ37BhWgpaHPHI
	APkTRJfTcM8LZq0wla9fLF22wSVESGs1+ROK10VGZexf+UZvDTSICY5HPMWInly/w2ALJEghdUm
	57UH1Wr45kDLT+chQpeI+sp6cOnTwJLlO/SRFsCOhIVR0IaqBdtkBYQVuwe2pYXkdFASp68Klgq
	o6VrQBDxY8LSQ0lsMyMHAfpxvzQRdBMJ8urD9wg7gKVBUZNoCa36903vXrplK75zDw16gNFTbRn
	9GsX9d6o8873vwa1iwKzJcK+u5C1++LKNFeQ+AcMKhf+u0xfskls2ylBsD2wD2ZdsRHua65yI75
	upvR9LHKabKEPYwjsKHvDE6i1v3Rum0hkXOAS4ngB+SqkmZPO6E5/K81CZVcKxN/MSyC9WD9BZm
	FVJHP0y/ZrcgebfiXwL2QkQpc8diYOHMakxCqvOfn/8yQwff+eteOxpZZVMHVQHvWjghh0wzRq5
	Hzz2S4xyvVKQn3v9PfV0o58IqO6ztQYRiAeefKjs6losyX8RHlD4Lb+5xN6GOmLnOT7Las/ncp9
	k2yM/aHHT53j+FIGJ7nwUUVpmsx8CT+myl1tq0w==
X-Received: by 2002:a05:600c:b8d:b0:4bb:aa4f:c01d with SMTP id 5b1f17b1804b1-4bc36816e4amr180310455e9.1.1797332766949;
        Tue, 15 Dec 2026 03:06:06 -0800 (PST)
Received: from localhost (p200300f65f125a087f80a665a2553fee.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:7f80:a665:a255:3fee])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfe1070sm52606075e9.15.2026.12.15.03.06.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:06:06 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Ping Cheng <ping.cheng@wacom.com>,
	Jason Gerecke <jason.gerecke@wacom.com>,
	linux-input@vger.kernel.org,
	Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>,
	"Christian A. Ehrhardt" <lk@c--e.de>
Subject: [PATCH v2 8/9] HID: wacom: Benefit from pointer typed driver_data in hid_device_id
Date: Tue, 15 Dec 2026 12:05:09 +0100
Message-ID:  <64528167c6e290b8e641438f1b5085f0bd4ed16e.1797330265.git.u.kleine-koenig@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3424; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=s6xPz8W5dT9KfWAurNjNc2//YBa9Wsx68XJIHc42DGs=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrIR74u6geMl0mSBCaMGKjefMSDXoAfXGM70vdQ NeEChm7mgiJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCayEe+AAKCRCPgPtYfRL+ Tk0RCACn5a3G97lPPe/m8sSQDgWTGzG/S0s+0vjC83YRDK+NTaGmCr+dG4wAaEk4SjdE5Xz9yrh whZIOeilz+Y4D4EcnFVpyzJQUY+reQG7W7wZpXB/q6NFbAPetT7jNMeIA/Dm15yn//V1z+UHzrl i5Pd4nXpRm8gygSsKiW9KL5HPJMr6O0zLOWPJg6dIX3GSISzpUkYVYGu2q7I430kNKNmJ4bNyll eT1PBabWvPEcRbQFaQGnbIBo5+tVnNyzRFPYE/vkZfVwzMIUM/rVpf2Y6dN/TYdYbdjMH2b2+UE V/We/TybiE0Y/8MIel7AYxAtj8beYII72u7oFgdSNKrFk4LV
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

With using .driver_data_ptr instead of .driver_data several explicit
casts can be dropped. Do that. Also add a few const to make the casts
back to struct wacom_features not temporarily drop constness.

Reviewed-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/hid/wacom_sys.c |  8 ++++----
 drivers/hid/wacom_wac.c | 10 +++++-----
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/hid/wacom_sys.c b/drivers/hid/wacom_sys.c
index 2e3ce9b63d7a..af7621c35b36 100644
--- a/drivers/hid/wacom_sys.c
+++ b/drivers/hid/wacom_sys.c
@@ -2657,7 +2657,7 @@ static void wacom_wireless_work(struct work_struct *work)
 
 		/* Stylus interface */
 		wacom_wac1->features =
-			*((struct wacom_features *)id->driver_data);
+			*(const struct wacom_features *)id->driver_data_ptr;
 
 		wacom_wac1->pid = wacom_wac->pid;
 		hid_hw_stop(hdev1);
@@ -2670,7 +2670,7 @@ static void wacom_wireless_work(struct work_struct *work)
 		    (wacom_wac1->features.type >= INTUOSHT &&
 		    wacom_wac1->features.type <= BAMBOO_PT)) {
 			wacom_wac2->features =
-				*((struct wacom_features *)id->driver_data);
+				*(const struct wacom_features *)id->driver_data_ptr;
 			wacom_wac2->pid = wacom_wac->pid;
 			hid_hw_stop(hdev2);
 			error = wacom_parse_and_register(wacom2, true);
@@ -2927,7 +2927,7 @@ static int wacom_probe(struct hid_device *hdev,
 	struct wacom_features *features;
 	int error;
 
-	if (!id->driver_data)
+	if (!id->driver_data_ptr)
 		return -EINVAL;
 
 	hdev->quirks |= HID_QUIRK_NO_INIT_REPORTS;
@@ -2943,7 +2943,7 @@ static int wacom_probe(struct hid_device *hdev,
 	wacom->hdev = hdev;
 
 	wacom_wac = &wacom->wacom_wac;
-	wacom_wac->features = *((struct wacom_features *)id->driver_data);
+	wacom_wac->features = *(const struct wacom_features *)id->driver_data_ptr;
 	features = &wacom_wac->features;
 
 	if (features->check_for_hid_type && features->hid_type != hdev->type)
diff --git a/drivers/hid/wacom_wac.c b/drivers/hid/wacom_wac.c
index ab89a11d6740..2b2dbe5f06fe 100644
--- a/drivers/hid/wacom_wac.c
+++ b/drivers/hid/wacom_wac.c
@@ -5014,23 +5014,23 @@ static const struct wacom_features wacom_features_0x94 =
 
 #define USB_DEVICE_WACOM(prod)						\
 	HID_DEVICE(BUS_USB, HID_GROUP_WACOM, USB_VENDOR_ID_WACOM, prod),\
-	.driver_data = (kernel_ulong_t)&wacom_features_##prod
+	.driver_data_ptr = &wacom_features_##prod
 
 #define BT_DEVICE_WACOM(prod)						\
 	HID_DEVICE(BUS_BLUETOOTH, HID_GROUP_WACOM, USB_VENDOR_ID_WACOM, prod),\
-	.driver_data = (kernel_ulong_t)&wacom_features_##prod
+	.driver_data_ptr = &wacom_features_##prod
 
 #define I2C_DEVICE_WACOM(prod)						\
 	HID_DEVICE(BUS_I2C, HID_GROUP_WACOM, USB_VENDOR_ID_WACOM, prod),\
-	.driver_data = (kernel_ulong_t)&wacom_features_##prod
+	.driver_data_ptr = &wacom_features_##prod
 
 #define PCI_DEVICE_WACOM(prod)						\
 	HID_DEVICE(BUS_PCI, HID_GROUP_WACOM, USB_VENDOR_ID_WACOM, prod),\
-	.driver_data = (kernel_ulong_t)&wacom_features_##prod
+	.driver_data_ptr = &wacom_features_##prod
 
 #define USB_DEVICE_LENOVO(prod)					\
 	HID_USB_DEVICE(USB_VENDOR_ID_LENOVO, prod),			\
-	.driver_data = (kernel_ulong_t)&wacom_features_##prod
+	.driver_data_ptr = &wacom_features_##prod
 
 const struct hid_device_id wacom_ids[] = {
 	{ USB_DEVICE_WACOM(0x00) },
-- 
2.53.0

