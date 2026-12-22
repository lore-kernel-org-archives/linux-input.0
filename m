Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941239;
	b=3ZOmTb5N4ZvU/4NmjtZunmzHVf5Di3d5sxDKEtk7YZNvMuHJ0A4XDtA0D9mI0sZhRH8d
	 QTr3O2ndKXN9DQsjuozA9ovObzelgkfRYk/AP1Tps8LUnOOij6UtVrqeIjZzu3b83PP4J
	 F9Hu/y4ASue6DnomrXKtVxRSUJxOuSNDu+HOIKfIcdYSoMMNOBJEq+sWqo9ibGuU5f8ga
	 eSsCRzdlyQ9Go5G7QdazcfxGnW2pjx9Iv8AreRws2ikI50FTyXVPpkLLkDerkDXM2W666
	 KvlnBH4vAThBtSl1ZmILFPYGelX1e4gycI+3m3meRoD+YdcoZqQxuBZdXp0ka42LKgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=HbCWZTias/9Nk25IKxgJhAKCRtlPxbvOhMYOeocJ3xw=;
	b=LEVK2rRblCdUg6QClRx1jrejZ+RbFSexcAwIQVYzhRhLuBT4QrL8W3+9c76CXcviYVgd
	 60D/72NMIl7T5paW3xSlScrHxjx3Isks8iv497JwKaNdUGTdxWgJJaf5qiiBZJPuL24nN
	 /Wlwtu7L+DJ7a2kW1W9rdDgVSfFG1mWmnQLOQOM9YMO0jJ200CUEJ2TY/zeEj4lwch1Qh
	 AurYQfn4JIdFDtwSI+jMPsM/rS5VpJ14mbk3qGZ+gPaZAe/kQAO8oga1/Ti3SJavjww1V
	 DJPKgg7Elgoi8h+Luqx1DLunFvjvmbmZFg1gJZo3Bw+Ihl1fXoU/7wxBC3Sf1CU2xTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VdcWaZRI;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15F6E606A31A
	for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 12:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15F6E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VdcWaZRI
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efb90d8790so432083f8f.0
        for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 04:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797941237; x=1798546037; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HbCWZTias/9Nk25IKxgJhAKCRtlPxbvOhMYOeocJ3xw=;
        b=VdcWaZRIBI9bGpK0RkWeGfeNDAdA3+3u43f40Olwi55ThUxlNjrwmfgfkTKg8D9KZ4
         QlQ5FhkTurjfYB2XgAoWtM7CIb6N9jQkUnU1FEvWelxiJFxQDp86DkbZklzwVCxfkgrx
         OWVQaNqUD8CeLk2AvqdaToLMVB7Qv7Fv/FPgjVaUndhJMwMw/AEmCZoGzK6l66zH069j
         8gF80DD9LuJBaQn7Cbt8KGNucQX4BjSvEulhjpyCAY8JOLaUahvOH2mH1cAur1mwbB7R
         J/oiuuWr/6spHdYGWJaEdYnugXOMes02vlSm/wKeS8LPPxHBejvy43GAZ/lW2iZP9DMx
         26OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941237; x=1798546037;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HbCWZTias/9Nk25IKxgJhAKCRtlPxbvOhMYOeocJ3xw=;
        b=SEQPTb/BgauEILEUGTq7PJUPIIQCOBZ7aZNwNe1U5F42kEiqUiMrhTA86R1aVS1pNZ
         hLqCq/wn3eCNdaxy8tTfxmmkkKmEZtv0/+1PfjBWwUKUJleu/rIDeW0wpSxYKLdCT6pQ
         dJnbM9w/cqx2xAlFhsEdSdHybClpBaT9uyKHYV9tEwZSWUa5yVgIMofmjWKumSnXDuYE
         SSZDtx+tcaT38IJpuEI1nykqpabS4EUhOsDcWHz26cHwHBaaWrYxr9IlivP9FQWbFhxn
         KWn+kJeWhdtypCEZWCcGGqVQyRiiXJHPzrIViphP4ifwjre+MXyglrKirErDleiL5zH3
         G67g==
X-Forwarded-Encrypted: i=1; AL+hErGfCRWCg1nduQCK5Iy6Nnb6Ecaz4lZ6tJ4MjNj62hBMDcJMTLtS42gFXyNkT3d4zFz7E5TTfdInOOnG4Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHzsj0aqM/B2a+n09NZ/eby7notHlEubAjz4kLeHSSQwMr7DuSu
	v83oOXM4NUo9BmsQKZ9NEA+EjNNuxahJ+6IFPWHbVtvQ611BhKJWjPMN
X-Gm-Gg: AZFdTZfkjfNTTbUE7tX0j9+H+zdfFECP4BbgRDWktPpirKRtQasHhe6mQo/DOpgMx+2
	ImgzCsDjHgo4lWnbUcGWbZU42CSTlaFlpv4PUEvdEmkRdzvIjh0D39llwEGIyc/sXNfz1HpN9nG
	DjW7jW/Aq7ijME53xgDzvF/+zafcmMCTOFk3dxYPSUc6V7pXOvy3rNBTdZrlLBUbdDINAhENqOX
	pp0hbSSQHhVwq1bbGq0XSWbexPfX6NNyDoYHd0N7Yx7fjlaJM73fPh05HA3Yf4AfxNryITmaFrG
	cEOUmkEFZiP2iwuRT5m009Pj+hXh1mp3O6w04rs59umLhFGogSb05VuUh/dTRlBIqmue3CWjQV3
	Td/ARhYeRy2WsWhU2W/l9yAe28ya2zba/CzcpaN6olTnh9bmxUYnK02oABPIo1Uc/wA7jnvZgfx
	CTG84PItx66YJyAeYZ+Q4aKGDUjo5vnByGNAf2hpjQTWPSUiBjSWljJAOf6f1ECjPm5p96yM4N0
	Fo3S3Mtx7nI5Tks4hiI8Snex5chdQW2FPeskXTe/+omZV9Mb1CG2z093IIQTZwerM+BHa//GgmZ
	DIwtkKs6UugpV0UU8qQ728NyzDidcskach8caX2zozv8q8MsMDrohWdFxrFVuaSke6S21vlXM/5
	HwBRU9dw=
X-Received: by 2002:a05:6000:220c:b0:4ef:88e1:ceb6 with SMTP id ffacd0b85a97d-4f00ddf4944mr3816938f8f.32.1797941237421;
        Tue, 22 Dec 2026 04:07:17 -0800 (PST)
Received: from mantas-hp.netbird.selfhosted ([78.57.10.112])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm2613617f8f.55.2026.12.22.04.07.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:07:16 -0800 (PST)
From: =?UTF-8?q?Mantas=20Misi=C5=ABnas?= <mantas.misiunas1212@gmail.com>
To: basavaraj.natikar@amd.com
Cc: jikos@kernel.org,
	bentiss@kernel.org,
	linux-input@vger.kernel.org,
	mantas.misiunas1212@gmail.com
Subject: [PATCH 2/2] HID: amd_sfh: Add interrupt quirk for HP ENVY x360 13-ay0xxx
Date: Tue, 22 Dec 2026 14:07:12 +0200
Message-ID: <20261222120712.39442-3-mantas.misiunas1212@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222120712.39442-1-mantas.misiunas1212@gmail.com>
References: <20261222120712.39442-1-mantas.misiunas1212@gmail.com>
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

On the HP ENVY x360 Convertible 13-ay0xxx (Ryzen 7 4700U) no sensor is
usable, because the driver gives up during probe:

  pcie_mp2_amd 0000:04:00.7: Failed to discover, sensors not enabled is 0

As on the other machines in dmi_sfh_table, the hub does not report the
sensors as enabled while the interrupt disable bit is set in the command.
Add the machine to the table.

With this and the sensor mask override for the same machine, the
accelerometer reports live data and the screen rotates in all four
orientations.

The change was written with the help of an AI coding assistant (Claude
Code, Claude Opus 5.6), and tested on the affected hardware by the
submitter.

Signed-off-by: Mantas Misiūnas <mantas.misiunas1212@gmail.com>
---
 drivers/hid/amd-sfh-hid/amd_sfh_pcie.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
index f49d2a69c..f3c9dc112 100644
--- a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
+++ b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
@@ -327,6 +327,13 @@ static const struct dmi_system_id dmi_sfh_table[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "HP ProBook x360 435 G7"),
 		},
 	},
+	{
+		.callback = mp2_disable_intr,
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "HP"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "HP ENVY x360 Convertible 13-ay0xxx"),
+		},
+	},
 	{
 		.callback = mp2_disable_intr,
 		.matches = {
-- 
2.55.0

