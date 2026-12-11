Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957989;
	b=e3nsBuS8URdvGlksdB1ZaYlk1BUWaboSDNSJilqEVMMvEnxt3bFiRnP3R4WvPml9smc1
	 jRe06/osceJ0SRDe2vWVq47E3R9uvfcpHFBrp1wZa+XLN6jLAxq1zPfSk7VnLz2zUWKm4
	 MKjws+K7Z6Q4nbU79uiA/DW0t4AbYR9WX8J1opc+TosYpem+8n8/Y1Nq8d6PcGsEhRkj/
	 T4CAxGz4axKPjJcyjYhvNceRD9Zmk4x8BTtkJrvHGIGrRDgnKn4GOJ4Q5UiE7x9Bk53Gb
	 JaNOI15Cdt7oMa0POXxyOHGa/tRVuw/t1J8xFKKUEXJHK++zyrM2p8Hmq4sQAobZUHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ilGP0wBpIadaAVTCx2vzsuXWGjFM7PWIIozuZeXOw00=;
	b=SyrC/JoYlWbUiL+RkwAw62PBYs70fwvvti1PNWrE7ebEgmak4Yb6Vjq/Ba9b7pwJOKLg
	 doySUcIq5fitdn/ytKU+LCAzrlxIgF+bqKQeofbckAzOfq2/5Y3WAwEPMmmizRYNZWvS4
	 sk4wtqCZa/h+Aq7rMOabFisbcQrIZDJ0zOCbdCWNk4BISkCba151y8hGHToUxPsADZz0Q
	 ffANhX1dWXHwkJx/YDhJycxadbLmH4lNTnRU1FyAqMSL6Li5kkfqefQYH3Zczknyvx3Du
	 ffx29H2OFS5XWl1V4qQ5wtzpzzerRMIi/nKhrOoarwWV+FjqJynaAMJ8H9dV9iPDVIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R10Xe971;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C494606A69A
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 02:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C494606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R10Xe971
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c52b17b9a08so4907666b.3
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:59:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957987; x=1797562787; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ilGP0wBpIadaAVTCx2vzsuXWGjFM7PWIIozuZeXOw00=;
        b=R10Xe9718tb41XUFIm28mTjHClarceUQavaxYzZR5Bs19oHBP1i0acKgXv08+74yTr
         1UmhxvbjoqUornbRw7Ak5Fzi1zbp44zMgzEbOcws0Sin6/uMfSMqBA0KvKoLzUBDKflc
         BWhf4vyhuvxSDQqs4sWaxR9eAhqtTf3DCrdntS/yF9aUNFN3YxvPzN26Ns/JTxtDqEN/
         DS3jHrGcIrs0LVam2b9Frkn2dkyKl1SPaVnbat7hfwlv0kQH398TW8gJeODsiNPxvpRT
         nLWUNN/Tk03f+feOAKqqYwTHBMaRQBHcFbl9Wg1OQkrr/Aw3AtzW1dbPNDa7tDtK36ef
         uNrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957987; x=1797562787;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ilGP0wBpIadaAVTCx2vzsuXWGjFM7PWIIozuZeXOw00=;
        b=yeldF5lsok/eu5dv0d/inmf54maB5F4YcBlRu3rN6xa+V4584+5dbAlUfLRxFzmiRG
         4TZHPR5PJHN62lZ/vEvM954Yfb0tWM0CVPw+czMRheh/xylD5/yNy5xX5O8YC2bCyjTO
         wl622l+b0LGEdzHZsztiuJ9pKeRv6EatcIyAjNuW+0csrwOeEVxK65luiXv0g927zHUG
         tkgVzZUsCyje5VzG8vwtIrgGOV1u3HaFYra44yDFz9o/7MJ1OoCd5mvLkmUO3PtZBp3u
         IEmHZ99tOcLthn7/gGC4ZTUuwvazsnwlEkLb4WihksnqwG8F6eR1236IESQYJQ3tT3cI
         b8pw==
X-Forwarded-Encrypted: i=1; AL+hErGzlWFQaYP7BdNIScVaOra+BydBv9QqS+E/xf0o/AW+Vz2Tg4gegD+2yfYnvOyZMhwGTtq2HI1T6NWnSw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9e4KnjwH7hzUr3eDnt1StvONveCTgiuUddAtYvQi3mFt09tOds
	zO0dao+wrwJItbAl7Wh1BqCmzfb3eE9OrE4cd/tXBFevHnWlYlS2Z+lu
X-Gm-Gg: AZFdTZd7VXkuNNOhaBinNrMPQz+ZB85tXIvmp6Kzh0tAAVQoRz1S7cB3AlQhDJNDRye
	R5UVUJrehH2D9fxy1nrOUcRimJAofpVm75idza7cdruqCbFC6Kx5ho19rp7kiZHvKHQb+unsxT3
	4gslvsz/UX5hv0hZSQ1LniFrFGBsAlS+BpbwbnwqpIqj7UDaGKCJw8HxmXfeF2WLCJI5UrRpX4L
	mtbsBuuiuQua/xW5XUGrrEfCVlAKlmbs7FeJYgYvoeJkvHyyfL0XMwDwS2SDYDxrgqvCKbyQ2Xe
	5ztCRrSjhSsdwPMMNrH0RpodDAYfJC156q8snaayFTBtmMdU/kgF/RmbIV+lFODfEjpXkS3ijal
	/ioz5uv3a8wACzWte5US/DDS4vA/0kGMYeWRIxUiUQHJg/ak2oHVdIN2oJ37cATwLC+2xw5BwJQ
	BYXD1jQ179I4KuHokc7pUkFiqWU6PudBiZDfvSCuApxMRBpbxP0KwbioNB+Yh5h0ni5wCDHcdWX
	GZYAR00os6CLhLxcfF5LHBY+il7PBm+E9E6tlqSYBbGFw2W9DNOikwJz6zrReZ+g+AwYw3L84bs
	8uNzSLJ+Ck1ucI2RTu4FZe0f0oTDEtv0C/Wmjsx5UZoYTdswsRbc2SW6OQfXhHNZTbMKfrU+RZ+
	zr3A/4PE=
X-Received: by 2002:a17:906:5946:b0:c55:8aca:1aff with SMTP id a640c23a62f3a-c55d1deb1a7mr57560266b.0.1796957987473;
        Thu, 10 Dec 2026 18:59:47 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:47 -0800 (PST)
From: =?UTF-8?q?Tomasz=20Paku=C5=82a?= <tomasz.pakula.oficjalny@gmail.com>
To: jikos@kernel.org
Cc: oleg@makarenk.ooo,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tomasz.pakula.oficjalny@gmail.com,
	yfzhang23@stu.pku.edu.cn,
	me@cherr.cc,
	info@w-valzelli.dev,
	alessandroturnaturi@libero.it,
	lemon.xah@gmail.com
Subject: [PATCH 19/44] HID: pidff: Add effect count helpers
Date: Fri, 11 Dec 2026 03:58:52 +0100
Message-ID: <20261211025917.2662277-20-tomasz.pakula.oficjalny@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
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

Centralize effect_count operations and logging. Easier to detect
device quirks/anomalies and no need to log in every random place in
the driver.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 41 ++++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 1e27ec0dae53..2dec09df51df 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -256,6 +256,47 @@ struct pidff_device {
 /* Check if HID_PIDFF_QUIRK_@quirk is set */
 #define PIDFF_QUIRK(quirk) (pidff->quirks & HID_PIDFF_QUIRK_ ## quirk)
 
+/* Effect helpers */
+
+static uint pidff_get_effect_cnt(struct pidff_device *pidff)
+{
+	return pidff->effect_count;
+}
+
+static bool pidff_change_effect_cnt(struct pidff_device *pidff, bool increase)
+{
+	if (increase && pidff_get_effect_cnt(pidff) < pidff->max_effects)
+		pidff->effect_count++;
+
+	else if (pidff_get_effect_cnt(pidff))
+		pidff->effect_count--;
+
+	else {
+		hid_dbg(pidff->hid, "can't adjust effect_count!\n");
+		return false;
+	}
+
+	hid_dbg(pidff->hid, "current effect count: %u/%u\n",
+		pidff_get_effect_cnt(pidff), pidff->max_effects);
+	return true;
+}
+
+static bool pidff_inc_effect_cnt(struct pidff_device *pidff)
+{
+	return pidff_change_effect_cnt(pidff, true);
+}
+
+static bool pidff_dec_effect_cnt(struct pidff_device *pidff)
+{
+	return pidff_change_effect_cnt(pidff, false);
+}
+
+static void pidff_reset_effect_cnt(struct pidff_device *pidff)
+{
+	pidff->effect_count = 0;
+	hid_dbg(pidff->hid, "effect count reset back to 0\n");
+}
+
 /* HID helpers */
 
 static void pidff_hw_request(struct pidff_device *pidff, u8 report, bool wait,
-- 
2.56.1

