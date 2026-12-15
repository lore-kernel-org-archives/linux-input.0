Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332767;
	b=2ivZoKd6LdMaC7ZDd80MHlLrx7uAU1WTNDvrO/XyqgkVdS58ylkt3jrLpvQweq9r97PB
	 wKRs/IRaiJeoEF9R3WCKj3J+LhTUTeYhPL0IEVk8W8H5fTNDuSroWABEnF/DzsYyxvTtL
	 55v7kj/Bx+ePnY3MKhafY9/2Moq6ocO491lz3dbqhcXD8r9k55drQD0QNMazG29mf9JiG
	 ckDamBc70uJ1GPq1qG7QlYnGPgHyY0OVfQ+UWquMHm8cIKq2lGVqWFhl1PtBVtbJpUUOY
	 RFwkfphVU2soSfNzCAPSuZ9fI8UM/nrQ84QPuORJwTgq0TaLKuL5RivQYMk8Vk1PZ2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=HuyER6zzRDHto3lVtB9XwIByBAouJSgNs1PhNy04mv0=;
	b=DOebO8fLBz3N4cejo5czJVK0/NmUgKGe+hqxM5n28ZmDA/Liu0pFk3TNhsmhrxCHubto
	 e0/2q/4MPW1xX8sr7cVBK83FDQ5k9GHlMEWwfNbJeJ/Ki8GqhsJRNKrcurj4pP+IDzTAI
	 rUtv1aJeKYThKufaisVpIYmXP6e7m+Wgf+gog88WZyshdR0CuJbDt7b/qyQD6hFjI1e8Z
	 k9YQ6cvUbku664Bs6tOMH3zIBFgPfIimCbGpxDAyWK0FALY5jv1eOIeFg5yE0hfKgF+oj
	 AAXExlHTQE6SK5UfWTb/Mlp6UUUd9HZxxOK9Zz5fgV+Ez1jj8q8ZzCsnS/kGRh2Jj9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=a49Nqxwn;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A53606A693
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 11:06:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8A53606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=a49Nqxwn
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6c413d329b5so746157a12.0
        for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 03:06:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797332763; x=1797937563; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HuyER6zzRDHto3lVtB9XwIByBAouJSgNs1PhNy04mv0=;
        b=a49NqxwnK1QTnv/ghzQ/X7fBfWum4rXby0q/nwkwH8ipXH8RCmFt0mo0DF2YG+ktIJ
         kOfPKlPtbk4THGrXiniE38D6jPjJFhSTE917oblBmmAXQt3JARnusuoX9dk23+Rdm0ZC
         xkMWG5pLGjG5v6/k/t18DNDaZO95A7y3BOAZ/e3mQMGF0VAHhK3h3rZYdAhirng22dGs
         cNjsAGuA+NCnEBt5zLQJtiYUix6dywDG1gSEWGSkLpujmftTJD1AsUfkU11H1uoOtN6M
         Ffc+aJ88Dv+hHBTUcLLbYocS44DJOAUYQuUoGAct8xPZTiLRSIoj7xYjBx2n7e8HK2NO
         Vivw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332763; x=1797937563;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HuyER6zzRDHto3lVtB9XwIByBAouJSgNs1PhNy04mv0=;
        b=1i6/AAUJhVuk//RCHCBGTUD/j5f9HDpXMsUJ80xRRYmQ7y5RnaxOMYsKh/zA6wetkO
         vgji4dgb0/BEq341bQpH2ptb4jDPiTXqoDLV0DP+BmBDlgCU0DPv5IciBG/CJiG5PgmX
         vMzZZ+SEpYqNMhiBMCjFwGUQBCFkloiETVV+OP3lr5KCWbj5pSCl7r3oaXvlmQxl5i3r
         PtRKUlFeyuakZo0icjSkbLTBPGco8PRrhuhPMHpTI8qKtBxLFu3Db4K3fTA2Q8u+TGJ0
         OrkRdp+kZJOS3dHqE4DHqiKXsX4Nv+PABnF5FZZ6ZzAhpwGdz1rWMvS90Vv4/SX7qmSG
         Bj+w==
X-Gm-Message-State: AB4q+uHueu8MmSvRjV/EX7uwzDGoVUtuFvaJxQv3CnzPRRRnXuXlUM7p
	BURLf2H7LYmScERao0sgrs5viOiNCkpcxUjG558X3LQm1vRSdiQ1o7bAjw8EbkceYME=
X-Gm-Gg: AZFdTZclGAHjaOaVLT7JdV1GYQcPHiDCs4JLodFvJofBlF+o8aulC9bem48UPZ80qLZ
	o782EGzXb3LguxObiJ0A0dJqyQAD4B63TIoMQA8bRhhQ60EFc+cnFhPjv5fzG0RDQOjYm8qaq1k
	Bte/xgrC2+yVulBtuyoFh47cXOEkSugmietEoH0qcViUXiZhm9Fq0P2tqtn7U8/cXcHN6Mi2z9h
	j4R12v+/qK8s0HGor+BZY60kzjHtfj4xbIPAGlCgOevs7IWEGbCGSWYWNyF+ILWc4z/aWe3/Nkp
	erAk8O2BXfHK0rV2gNaVuZ3QoyF4JK0m/HBo6YJoban57v+WroooTYQ6JxR6rxyqW3zTo+2KKlK
	zRgbb0dX9CBAfFR/FOS0WoD4PrAmQmCE2hofGJE4Hr8IWKnUQpBdxMIbzXiEoHBGWZXv4/OjPi+
	nJShmmll9+Gx0zBfR0RzQC5OlZdk3t5ogWVPwVP+8HOznWbNej6Ljn0894CkNZQoNEWAtu6/zkH
	LCZj0fud50nlCY7Kybs0N00EFCPZnaSMPIar+5ogyL11cmH4s+awK96jeNP4kgjzXIPBoFwibfH
	qHdpXuLD2brGcXhJrnFav0MUP5A4gv0C03qXTqSoTbbP6MF3m7T0Bz2aaxAs9TCMbPMSfNJnEYh
	b0r+JUZttYPTnYN5NGpQqTS8jmbkiRExTJfIDukc=
X-Received: by 2002:a05:6402:1ed0:b0:6c2:4473:e249 with SMTP id 4fb4d7f45d1cf-6c7f9adacb6mr1242287a12.14.1797332763284;
        Tue, 15 Dec 2026 03:06:03 -0800 (PST)
Received: from localhost (p200300f65f125a087f80a665a2553fee.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:7f80:a665:a255:3fee])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95ae5fbabsm2980835f8f.1.2026.12.15.03.06.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:06:02 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>,
	"Christian A. Ehrhardt" <lk@c--e.de>
Subject: [PATCH v2 7/9] HID: tmff: Benefit from pointer typed driver_data in hid_device_id
Date: Tue, 15 Dec 2026 12:05:08 +0100
Message-ID:  <7ab3d4fa8c6c714510c42852c602614489d8ed0e.1797330265.git.u.kleine-koenig@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2972; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=z/spmRgbs32f2eh0I+CMbVS9ko+1M4K9FOjAxRGq1M0=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrIR701r1zmHwFsfJo3v8RpfLKP1zwQacXBBcLc umGQySTmNiJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCayEe9AAKCRCPgPtYfRL+ Tlk0CACKLGANi9dFA4otH+uB745AN737aNCA98cq103/ppTtyWfE65fpD4h+JzeEfP2fDpIoiSY HzVDRk7MEiqzkRaRugkA28VJ5Uey/G40SjYzjiKbW1q4kwv9PR0TrMBaDF3JyYTQJOK9/ef+0TS GJ+TA70JvenaoEtBwbW9AouaRABcr2i94dvN+IJ3wGVfMX4Ak4mcVqWP92GbCshwicQlXxqXQIZ VlXrI5MjrSeMhEK39F1+g7U3uJ8TiDvklqEArzIj+ZKiXyZf9kPvgXjvftkNIiSP/ff0o2F8Djr qJl/kv3v/nRMJ3z43iIwgiWRi3QAlCCSliQbQWA40c8ZXhGP
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

With using .driver_data_ptr instead of .driver_data several explicit
casts can be dropped. Do that. Note that with

	ff_bits = id->driver_data_ptr;

instead of

	ff_bits = (void *)id->driver_data;

the constness of .driver_data_ptr is kept and if ff_bits were not a
pointer to const data, this would result in a compiler warning.

Reviewed-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/hid/hid-tmff.c | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/drivers/hid/hid-tmff.c b/drivers/hid/hid-tmff.c
index 303769b07628..795d23cd6290 100644
--- a/drivers/hid/hid-tmff.c
+++ b/drivers/hid/hid-tmff.c
@@ -134,7 +134,7 @@ static int tm_input_configured(struct hid_device *hid, struct hid_input *hidinpu
 	if (!id)
 		return -ENODEV;
 
-	ff_bits = (void *)id->driver_data;
+	ff_bits = id->driver_data_ptr;
 
 	tmff = kzalloc_obj(struct tmff_device);
 	if (!tmff)
@@ -217,25 +217,25 @@ static inline int tm_input_configured(struct hid_device *hid,
 
 static const struct hid_device_id tm_devices[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_THRUSTMASTER, 0xb300),
-		.driver_data = (unsigned long)ff_rumble },
+		.driver_data_ptr = ff_rumble },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_THRUSTMASTER, 0xb304),   /* FireStorm Dual Power 2 (and 3) */
-		.driver_data = (unsigned long)ff_rumble },
+		.driver_data_ptr = ff_rumble },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_THRUSTMASTER, THRUSTMASTER_DEVICE_ID_2_IN_1_DT),   /* Dual Trigger 2-in-1 */
-		.driver_data = (unsigned long)ff_rumble },
+		.driver_data_ptr = ff_rumble },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_THRUSTMASTER, 0xb323),   /* Dual Trigger 3-in-1 (PC Mode) */
-		.driver_data = (unsigned long)ff_rumble },
+		.driver_data_ptr = ff_rumble },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_THRUSTMASTER, 0xb324),   /* Dual Trigger 3-in-1 (PS3 Mode) */
-		.driver_data = (unsigned long)ff_rumble },
+		.driver_data_ptr = ff_rumble },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_THRUSTMASTER, 0xb605),   /* NASCAR PRO FF2 Wheel */
-		.driver_data = (unsigned long)ff_joystick },
+		.driver_data_ptr = ff_joystick },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_THRUSTMASTER, 0xb651),	/* FGT Rumble Force Wheel */
-		.driver_data = (unsigned long)ff_rumble },
+		.driver_data_ptr = ff_rumble },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_THRUSTMASTER, 0xb653),	/* RGT Force Feedback CLUTCH Raging Wheel */
-		.driver_data = (unsigned long)ff_joystick },
+		.driver_data_ptr = ff_joystick },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_THRUSTMASTER, 0xb654),	/* FGT Force Feedback Wheel */
-		.driver_data = (unsigned long)ff_joystick },
+		.driver_data_ptr = ff_joystick },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_THRUSTMASTER, 0xb65a),	/* F430 Force Feedback Wheel */
-		.driver_data = (unsigned long)ff_joystick },
+		.driver_data_ptr = ff_joystick },
 	{ }
 };
 MODULE_DEVICE_TABLE(hid, tm_devices);
-- 
2.53.0

