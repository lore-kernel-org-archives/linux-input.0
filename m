Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798801012;
	b=JbrtziHweJ2tSByo0JdxTi4icPsVMNgMBGWkFsgO51f8nHjicdUGa6otboWFjTYI9Z5g
	 GlWciRSoDyi3pyKNb/SZ5hckBsuKOxuGUZFXuL4NB9fylqYcOw3BTTdkWopJgjKxHLN6j
	 QnY261riihFYzqAQTJ/TgABU5R3h9zIKZlzFSlWR8G50GH5dUPHw7ZOJu/chJtnsBhkpO
	 K77ZCBMVe8g1TzGzJ8x2zZbgrNitoFF0BlKN366K3jRKXABWA1KcqOIreSKTDeeaHe675
	 1kvF0fDOdy024gyuznXt027rzerxGjtQYaxOlSOwJkfSKrvZ7Xz+v+0nrOBAAS0tr6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798801012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ALMqs3X+4Iq8WffREEsajVo6QA3248fTiq0IcJiXzf4=;
	b=Cg+cRWRtLuBat5DmRi1/SoCVS+KvYE1imQHtdkztzfaPB83ReU/qJ+tV1twCEGMC4PyM
	 eilnp25fyIAOKzdik96BlXvrKkg1GwhOwUYUrbGf1fp3Y/3bV1DJBjgcPYSraJqjZbVhR
	 OSWGugOM1d9eBz6NklwCUSuSTXBPFh1gQ5MMumfocqLsAWM1hib5zkttasz2GiCZUcW7K
	 TDWL3uenckaoQ5CfaPN2hHkVnMfG1BT4qH6hzRPI8JKPmDfUL4h20Blpja2VelNQ7ogx9
	 SxUSyMOgURURUT92QeVITr4J5K/Szuz1BOFAt55J656sx11j+CFQAy38Qbnt2276ImA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYJ5HSK7;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26743606A684
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 10:56:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26743606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYJ5HSK7
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so77428075e9.0
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 02:56:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798801010; x=1799405810; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ALMqs3X+4Iq8WffREEsajVo6QA3248fTiq0IcJiXzf4=;
        b=RYJ5HSK7brH6+dQhqUk8o1Rhdlp4uAUXAxVI/uJ6XKRY3PrZkLzBgVudZjqgjU6t9J
         vfKBe/Sd3HUndTIjzalbeEw0I0EWwBJgW+VEH9XA5XTA8Dq1OjeG9wKtQuqzgs4VYOFI
         hACgHywJEqfJ8p5t9VleV2xoRqaiNTF4dywwBVuuVQm0Z7DExG6fjusBgn5tutyefIgK
         isOU2NColm6eYbH67i9T/Dq8EfOWe0INsdF8myMUfliZZZLbZHdQeE5EyoNy900Lo76b
         jYvZi8rDjq+LAEdXn8+NtH1kAlZv8ol5vfBtkSchEpgfenhhAJrPBI+lrxd4LZtvM0hK
         ckWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798801010; x=1799405810;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ALMqs3X+4Iq8WffREEsajVo6QA3248fTiq0IcJiXzf4=;
        b=aCJtuDobiqSuSBUiSb3Ebl9PSKt/w+moOLvfLcWwCq8CmWqd4Vv8pUr1y7iqo0cvFf
         uUEmS7OCDyuMb++oAjvr+aDdacH1JPcRoN96kKfXfGSeGbEZskTp2alK5Towp3iQHfyM
         Qlg/xsEC8Q+MVMkXXU/HQMraomJn/6MTMTcY37TAPyzkiMS2YK2aFg7SgTIzPV5XP7CP
         gQj8c6TsFubZ3wdnm4cB1xyaVyMU8NZ513p3r32ipac5PUDZ6Tw7L5gPfFyrqEyQkxHz
         5AgME2oRU7tzoeM/Mk/uEnaE9pdYQ0nQdnE4wWb1UlYdeEVauHEAPCrXdApGdIivIjfA
         RZKQ==
X-Forwarded-Encrypted: i=1; AL+hErGam3p6J/N6OT4H0rPEB9m4vKIdROMalvziItLZiAqdnBWGafsQ+Wx+7GOGAG2Rh3paH/BpajzzIeMfWw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGh8E7ctCYfdQTn6Do5ZJM0XVTbF+7XdhrOoiy6QJRCNgxhxAMf
	5LmoqRvfOsULeVZTz6OqOmH3V23u6GnbZ4B7RbmAAEaYZNHYGbx4Re2z
X-Gm-Gg: AZFdTZe+JEoCtjJIYxjD+BAt/Qtnk0BK0WzMg8+jv0omSikU3fCIMyU0jmBUpz5CNIi
	KmtFzV0jYHmyys1MzaN6HuuYEkKVeAHFuodUvnt4dUZByVbz2FxrPwspQa28kKZenTat9/7cgXF
	CNaNBoxWdjuqTRklxSDIoCYSi0ToovN8bJIJ1BswWhD65KPu3/B2BB8R5nNE3kaVgPIOTKnd6rY
	67oQUGX5ZH7OVMB6iviS2nPgrVst0WspAs2jOl4Ao2ruMM8SIBitoFVqP4fNS/4qYQ4x1Rmo0y8
	yiHtB1yXR52/1k+z6Xl1weVnqYBs82qNQm+QV3D3O30wiY/r1UVCZgurnIs0jvGN+FHtk9Std0P
	Dk53QBWmY/cjYFGCnmU9WQcp0FyRgxL0rZ5M3JRV/K32pLOFIAWKkM27j+wcyc5xrcOFpoXQmKh
	7/LONOXzlNzoTYbNrC9LCKZHwv73rnTN+noO/KfMN9kopvPtrOY8W2uvK7HtlwU+C6xUhEHtXTJ
	qRiVYb3SpjVu05vQvbXtWnTl1Lsq2MTD138sOSQtZUkHcgnXKh4nae1RXyrjiNt7AhEeYeYg8fP
	q/x2UygKKR9v5w/YW6N7H4MTvY1R/s5kDNxoF1Jov67UZPfdWt2KnTTQI7A6btm1PNpyga4VGqG
	iD+c9vRPBKB8cjjIhaExafcJ7ybs/bpryNFOUjehDqaT1MTty6trPYG4Ybwn3wzEC94exlxC1+T
	VL50SvFfVua/czsvy+hnOO6Wo=
X-Received: by 2002:a05:600c:34c9:b0:4bf:4d6e:52ac with SMTP id 5b1f17b1804b1-4bf4d6e5336mr17775445e9.22.1798801010244;
        Fri, 01 Jan 2027 02:56:50 -0800 (PST)
Received: from lentagoniste ([2a01:e0a:d30:80d0:d4d7:dcd6:d4aa:c385])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm985594475e9.11.2027.01.01.02.56.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 02:56:49 -0800 (PST)
From: Julien Barbot <julien.barbot@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dmitry.torokhov@gmail.com,
	linux-input@vger.kernel.org,
	Julien Barbot <julien.barbot@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] USB: core: quirks: Add RESET_RESUME quirk for SCUF Valor
Date: Fri,  1 Jan 2027 11:56:03 +0100
Message-ID: <20270101105603.9975-1-julien.barbot@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The Corsair SCUF Valor Wired Controller (1b1c:3a35) does not respond
after a system resume. A USB reset makes it work again, so add
USB_QUIRK_RESET_RESUME.

Tested on Fedora 44 (7.3.11) with usbcore.quirks=1b1c:3a35:b. Buttons
and rumble work after resume.

An AI assistant (Claude) helped to write this patch. I reviewed it and
tested the quirk on the hardware.

Link: https://lore.kernel.org/r/fc41db3e6f8c500bfb72379fef5e91e0@gmail.com
Cc: stable@vger.kernel.org
Signed-off-by: Julien Barbot <julien.barbot@gmail.com>
---
 drivers/usb/core/quirks.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/usb/core/quirks.c b/drivers/usb/core/quirks.c
index 20669ade1..dd2200a00 100644
--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -594,6 +594,9 @@ static const struct usb_device_id usb_quirk_list[] = {
 	{ USB_DEVICE(0x1b1c, 0x1b38), .driver_info = USB_QUIRK_DELAY_INIT |
 	  USB_QUIRK_DELAY_CTRL_MSG },
 
+	/* Corsair SCUF Valor does not respond after resume without a reset */
+	{ USB_DEVICE(0x1b1c, 0x3a35), .driver_info = USB_QUIRK_RESET_RESUME },
+
 	/* START BP-850k Printer */
 	{ USB_DEVICE(0x1bc3, 0x0003), .driver_info = USB_QUIRK_NO_SET_INTF },
 

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.98.0

