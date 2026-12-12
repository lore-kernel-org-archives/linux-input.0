Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034010;
	b=Iml9mJFa1yjHV5sCEu3l7wyazCn87QOSMPXdgBQcscHkHbKf9NiWQJMFGJ9zgEAMeHNU
	 N4zQqXHXdHAUOZMDzretLBdk7i7G/zALrAf6ZKtt3joUiYpkntgHBluesmE+bOelWNHXG
	 cnZB3gqG74q0ssyVRJZfQLIKtgjKQGy95zoKWGo2OmEMc7+m9x5NsqGHxtTgpugyuQtov
	 dw8vf2nPAh2x1KdW78DK1lcBj/ilxcy0sifbwyO6rGwFMdQTkUvnCgZDIHV4J5VELUt10
	 fHCrhdthGT0NVQcljClYJ/SmVOKg+Eu2C8pYn1uy63+64zUgQl0rGg3ETyJheLOOqcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=1RqseKIqXC5c55gX5nCpMagTjYUptqREs8umubRXzxQ=;
	b=J2y6CUDhL9RvtW5g79gYsGw6eHWwTKh7T3MjtMOcfVRU7KakqHJ9CnlGmFEHQqDltaYX
	 FQBomKv+KW+uRykghW0xEXb3Re2XzyzF3fOSY6ywFXb/Dthb4O752NvdECSWt9Df3zb9z
	 RMs429ItQHQRE6/Y3O+zAT472nLEgBL7UmIkkD2mDk9iZ4mNJ1asCc0tTbsBl7F/AR9Lb
	 ozJYLewQzqIioad2P9og776i/qik7fjNUKA26m5Aj/gmz4f0H/rwi1sxhyLGxCaTOWd3r
	 k4Kzfc4OoOqSQjLmCFUHohsgZm2TZlbU5WjQ2gcdtTEG+VzqPKYZhi9RVWryZwyqwyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IE+D6KP8;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F70606A31A
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 00:06:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34F70606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IE+D6KP8
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a357b1c649so704587f8f.3
        for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 16:06:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797034009; x=1797638809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1RqseKIqXC5c55gX5nCpMagTjYUptqREs8umubRXzxQ=;
        b=IE+D6KP8JLxlF0oo79NHEKqOeRazdNNBtGbrS3FWNJtr5kk/X9/VnlrHFe9wx4CzG1
         EslkFhbB6f8e5TDUJ5VZT8XfOgiCQLhpwlFVzC6abJwiZhRYjhn01eCBuw4sxqTc9ZGx
         aVVX0VibJEMQVmLOa5H5qBdBCJRTuFfjVqIR6q3r5T6Ni0fKYINussIN8bviDYmRWkgf
         0K1rIYwFEPhV3bFSq8bMWAu2M++TTRsH6Gpaw9SV9cYP74wFK5jhvreO1JNSAXikFz3s
         vygrvgTkXtC9cfdb/l/xirFvywOcxdj/ISGxxcFJNu0t8JXrHshHhu32inMQ9qsONruo
         Y/Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797034009; x=1797638809;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1RqseKIqXC5c55gX5nCpMagTjYUptqREs8umubRXzxQ=;
        b=KGWLhen03CLyOd2dKOCMK7ZetRBEDcPrVvEmvpI2+fQR4tF2hoiLScsXutte+XZNcs
         xqCqJ0ZkBDViLFhI/JOQAaNscjjXJZ7C2jUcqzigYvl4ucfUVA4CjspZQhO+HQJX0S9Z
         wBi17nD6lBlDztIbIJNdg1UlhjAAtCyxpVCjPWHwKdPswRpy4ilF64gOdFn3XkILizr7
         fgBs3HbRVgg2LTRc1O47pHtnccx968r2Vu0luHwvxyTyelXFD/H3jqki04hh6g/xcn+q
         7CD1V30kugJ54Hnnt9o32cx2qFT7N5YptugJm8RnlxH8yl+NEg2+/QGxubm1gS0tRAOI
         ypzA==
X-Gm-Message-State: AB4q+uH7zmObUA2krp5AWqQDLZpK0/xpPsAhds2GNppWe4tROYR3uX8E
	0azR2RyaS2SRgeaLWGbRGfrMDHmUYjd3UREaqzIWqtvLqn9q5NnTDI9Cwgq0+t/PYmk=
X-Gm-Gg: AZFdTZfcoKsRoVmLnhJjTawjlWwa5wcqtgIQhqdFNOBCUcu2qFDbggihpezKxgPSTzQ
	9DBuWz1i8UOz79a8aKrVBJflqE8GW7/NUeFRsNlulcfWJvySDyWBvPWfp93dQ/r5uozaNLXwWRB
	hz4/nCzRh1OaABKD8FM3yn6bdCBDoL5qprMxjg258HMwWWPRdp9mGzljrXBTmpozJ6DRyQ4rXca
	buS8qZlB1AXTpKAvC2TiMRfnHqU0u2A5M7ihopjrOOi5dxH4SwVsQwjSS2VqvEJghtTJqSQVU+c
	5HYDWSefIfbGQlQ/ueJPARKmK9MsQ0DEbztkCUBzOg6aqy+3vfx+NBExNJTMdPmhgveFLhOrmM4
	+blNsqOnU3lNSa3PSWMvXfJIGLXtf+5vhSw9PQe7LkhuAc/68judR50azugyXG6XHyvVcquG54l
	ncSz/Wt18ijrSHs02YuNVmIZmlD4xoB/qHLWkce+wVT6VY1p/uB1fpQm4wYfrRJnV9HEpG8bwCK
	OPMKlG6YHwTvY7HfRtzXY1H3UMY1vbBoSzZi63oaYEPMwG4FAZhzf0sX4CgJxRw//dYyVmT5NeV
	5pBNMjU45ahhO5aqudc5t82+mi7hTkv9MlePGVbSRO5XXKB1mnmktxw3NjOaawrD3UTxnQ2ASk5
	3S3ApTXR+WBaZUlryGv9Mw8zaavwG1CLpYLInn9s030JEWur3ahYLKapLowZO
X-Received: by 2002:a5d:4fd0:0:b0:4a6:c3f:9d22 with SMTP id ffacd0b85a97d-4e4e809eb5emr309627f8f.39.1797034008668;
        Fri, 11 Dec 2026 16:06:48 -0800 (PST)
Received: from cheshire.cable.virginm.net (know-16-b2-v4wan-165878-cust1069.vm29.cable.virginm.net. [82.33.36.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34253313bsm7737443f8f.40.2026.12.11.16.06.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:06:46 -0800 (PST)
From: Andy Taylor <a.taylor.4086@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	Andy Taylor <a.taylor.4086@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] Input: atkbd: add deactivate on IdeaPad Slim 3 (14IWC11)
Date: Sat, 12 Dec 2026 00:06:36 +0000
Message-ID: <20261212000636.4321-1-a.taylor.4086@gmail.com>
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
Content-Transfer-Encoding: 8bit

Without doing this the keyboard on the Slim 3 14IWC11 (83RQ) is
completely non-functional. The hardware is the same as the 15IWC11 that
was already in this file.

Also first patch, so I hope I've done everything correctly.

Cc: stable@vger.kernel.org
Signed-off-by: Andy Taylor <a.taylor.4086@gmail.com>
---
 drivers/input/keyboard/atkbd.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/input/keyboard/atkbd.c b/drivers/input/keyboard/atkbd.c
index 019cfa855..c764496b0 100644
--- a/drivers/input/keyboard/atkbd.c
+++ b/drivers/input/keyboard/atkbd.c
@@ -1943,6 +1943,14 @@ static const struct dmi_system_id atkbd_dmi_quirk_table[] __initconst = {
 		},
 		.callback = atkbd_deactivate_fixup,
 	},
+	{
+		/* Lenovo IdeaPad Slim 3 14IWC11 (83RQ) */
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "83RQ"),
+		},
+		.callback = atkbd_deactivate_fixup,
+	},
 	{
 		/* Xiaomi Book Pro 14 (TM2424) */
 		.matches = {
-- 
2.56.1

