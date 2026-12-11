Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957995;
	b=VJGvmUdnPzsZux4aeZxLfB0QlIbraH9XBIjyNl1k/tak7oOjYX4xWio/ymuBGuyajBh3
	 4C/SVzXK2wE34iVC3a+4eNhNrrAhyY2uUJnsqhENrH1HyZ9cAURyf7woWbeySvZrX127s
	 BO8H7aGip5RlRhYKwSu5cZdGiKtG2jYiKeOwzCfYcN7Pm3hWG+MhsD93vXOiMDm4Rz9mu
	 ENGuFbCWZjBduZ7taT4EqS0V4i5SeBXAgK17eaCFgE86iVuGARE5hr3Ep+SLFdU/6sB/m
	 ruElpZiMNZ9HDLdzoaQ26R3yfYB0i/8mHj6bH8aXN567n4i3RHtW2VNelJtR7uctNwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bZeKy+Mr/dvZVvrbDDvHJqcQIYgKOukejjZ851YYA1M=;
	b=NzWjNVKteZyISwCEnjMkF+lz0p2FBCdraqq6V40q5899pkLT3rXR/fixEM83JIYvRPTg
	 7S1lMkLyDJy7MPw6U7BBEu28VYXgRiWJdsmLGwHMqXBVtM0jYaIDu5Jnzw+CwEEPpbJeT
	 u2qu+ft9bqDunaT9BBz3A0ABIRXC3Gu3t8GouTA9ZJa66rpXesataFqbPNojiV0dIGfJH
	 8sTrddNOeefBs3VbOiTslHHCbLI5AayJbaf3QJjh43pbXqTcNtJjpyKStbnyp77NXiNCQ
	 mg3hqMyot4kVPcLnVuhvQlHHLqqD6k6lPBvRtX/pz29WteAkndrBhRNuetTRtoMYTsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s7LF1PkC;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDEB160A2621
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 02:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDEB160A2621
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s7LF1PkC
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5572e41ef7so5846366b.0
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:59:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957993; x=1797562793; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bZeKy+Mr/dvZVvrbDDvHJqcQIYgKOukejjZ851YYA1M=;
        b=s7LF1PkC0tG9YQQ3hXLbYmWcydian7YQ+Km5a/80oKXZRbVjpaH3Z5UOYvbHZBhcdj
         e24z0W85BHahcw9+JMWzWxRcAyOQ7kQvejvYIIBw0YTc/2XszmgkC1k1DJYCl1s9Tkl3
         Q7sgK9cb8YSb586af0iO0a6hNKImnKye0h+NL7jOICqDwb/FCYiaVJD9utYnPr6+BmgX
         Hd+wG9fozxkM77mjieCrb0JooFNeSGQo8IdVyqHYOmGGMrHA+rHf6DnM+7bchwG+3Zsc
         49buU9EWk+rIHfw/XL03fCu5x+DDWK3jxD24wmD/AF+8T5Jxk1/72+N5F48DI/1r/0CP
         bjUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957993; x=1797562793;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bZeKy+Mr/dvZVvrbDDvHJqcQIYgKOukejjZ851YYA1M=;
        b=sGx/THqtQYb3TH6AmImEYrJPugGKmHDFXQG3B3bnGH6peEQV/c8cdDMmYlFPUuA0Zl
         H6WGB6xSZBIxe5p8VEjeMdDMKX53BAxb9+1TsEGGRX+dv+8BV14GvPXER4zc1aoeUfCv
         d60mTmBuGiXE55kygTGhTgMUBe2q6DSRTfXdCKqVDgUzTuqcfakIYArnAgfM4/6hGIQn
         olQ81kWB49uxOW5lD8UYUYtQNkV2SH54jAc/9YL32YgBwj5jaPaKplYMMe0beOzDC5oT
         8mpdTxxvNfEE3i0zT8A+Rwn7V9xIj5hxn1zVzpkWB5IasVbJzln2RnVN6+BJoMOC7mfa
         7LZA==
X-Forwarded-Encrypted: i=1; AL+hErHVPijELtN2z4pqTvEQPBqIB+SSrNgp+ucqoDUGy3D6x8iPpKJXcWY37m+QCM4QgOBp30TYMxFtMQD2FA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEr12TxoEjjXDfUVcU2JnhK/8zrpre/o8Hy7oONcwt5ABSwbXL9
	M1YmRTIp3N7IFiU95Mzes/rUn0VfkEG4sw0zxKqDh2+Ki8ADn9wAEROF
X-Gm-Gg: AZFdTZeOSWKYVwsNxXgBaSqw2vd4/YsMOEIPtUPKWoKjbN0YK0i6MdURyCKd4pw65cV
	BR/b+d9aaOREe4434iSHu2zyEI7pQwnN1H+2V1XfH34X1hGpG7YMuzAY+xSqHR2+io/sDHlhr7R
	/VkCW/XOAdmjv+c/A+RVYq/WrYBD8XzqlOaOZvUYBGQECmMEWNv6wP3CIFbiKVJhboLsiTTHQ75
	vGmLHgwMy2cd7nq/Ik2qQyu1ENqBOXcGGo5IaVHIdxB9LuOibhcHcSftBNFflPaWqNM5bVJRgUB
	uUUMfDB9MaWS3T32Jf3Deeh61zqUtyF1Z8s0Z+kDiemjHrDIrqO11jNtjIw4qkivVmzDNBlhnQp
	5l3CszVdwq0iC4yVyVTgrVGDBzFjcbB0D/T0InaqFROchX8eEtdKhXk0NsUhAaTeVrmFWGKsywn
	PBJztQ+fZRE3C/CTX8wfY3/287ziO6n50uoEeSMElAaG1qz+xFlb0f2t7X5HUL+8zVIQCuscBIM
	R9ZmX36PNU+VxKag18VA9QupCrT58po1cU8wWe7pAYv1NL150y/lNR/uEOprf4Yai7w3f/wPY/9
	cnXNU9tdmjTPo67Oj5e3elaJYyrudIiSptw+pZOwnVr5iB905uAl5BjKovLetcWX0XkEI2Fc+jW
	1HdtLEiY=
X-Received: by 2002:a17:907:7e66:b0:c51:356c:2657 with SMTP id a640c23a62f3a-c55d21e489bmr65032266b.3.1796957993213;
        Thu, 10 Dec 2026 18:59:53 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:53 -0800 (PST)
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
Subject: [PATCH 24/44] HID: pidff: Refactor set_envelope_report
Date: Fri, 11 Dec 2026 03:58:57 +0100
Message-ID: <20261211025917.2662277-25-tomasz.pakula.oficjalny@gmail.com>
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

Use helpers to clean up the code. Use named values for clamping
attack/fade levels. No functional changes.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 25 +++++++++----------------
 1 file changed, 9 insertions(+), 16 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index a3a50668b41a..002731fb443e 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -656,25 +656,18 @@ static void pidff_set_effect_direction(struct pidff_device *pidff,
 static void pidff_set_envelope_report(struct pidff_device *pidff,
 				      struct ff_envelope *envelope)
 {
-	pidff->set_envelope[PID_EFFECT_BLOCK_INDEX].value[0] =
-		pidff->block_load[PID_EFFECT_BLOCK_INDEX].value[0];
+	struct pidff_usage *se = pidff->set_envelope;
+	u16 attack_level = umin(envelope->attack_level, FF_ATTACK_MAX);
+	u16 fade_level = umin(envelope->fade_level, FF_FADE_MAX);
 
-	pidff->set_envelope[PID_ATTACK_LEVEL].value[0] =
-		pidff_rescale(envelope->attack_level >
-			S16_MAX ? S16_MAX : envelope->attack_level, S16_MAX,
-			pidff->set_envelope[PID_ATTACK_LEVEL].field);
-	pidff->set_envelope[PID_FADE_LEVEL].value[0] =
-		pidff_rescale(envelope->fade_level >
-			S16_MAX ? S16_MAX : envelope->fade_level, S16_MAX,
-			pidff->set_envelope[PID_FADE_LEVEL].field);
+	pidff_copy_effect_block_index(pidff, se);
 
-	pidff_set_time(&pidff->set_envelope[PID_ATTACK_TIME],
-		       envelope->attack_length);
-	pidff_set_time(&pidff->set_envelope[PID_FADE_TIME],
-		       envelope->fade_length);
+	pidff_set_scaled_to(&se[PID_ATTACK_LEVEL], attack_level, PID_ATTACK_MAX);
+	pidff_set_scaled_to(&se[PID_FADE_LEVEL], fade_level, PID_FADE_MAX);
+	pidff_set_time(&se[PID_ATTACK_TIME], envelope->attack_length);
+	pidff_set_time(&se[PID_FADE_TIME], envelope->fade_length);
 
-	hid_hw_request(pidff->hid, pidff->reports[PID_SET_ENVELOPE],
-		       HID_REQ_SET_REPORT);
+	pidff_hw_set(pidff, PID_SET_ENVELOPE, false);
 }
 
 /*
-- 
2.56.1

