Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958006;
	b=SpEptjzZhoHJuZR/O9cR+v7G32yUGAAxpOa8NALab3ogaEwkzOrtX0FkBqjBuAcjDatQ
	 wG7TMk2n3mF2gDD218iLgQdqhAV0fqMH7XKDsx2jHNMLih3LkkT6k/ykiUacmcLiWuR3v
	 GOpE8g7eateBS5k0wkB9vQIQMgiRw+X6CH9Clu/Mj5djxByuEJ9cEzZhfvd5tvf0iQg80
	 4G7zNZh22fzJTYG4NKuka0u+dM87QM4mbCChKoarMOK2E6Mx03XNjypzFuXFd6XRydTKj
	 iipGZEeNOuVAJa8L+Z/7qlyaUGZEv1tZZs/i1mUoKVFrqzg9iqsf7w6F+Z62x9Vvbjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eNMwEOwS6i6iUdPgDkR+UfSes1GHOvWjToCv6Y3Iaww=;
	b=sYBGnqn2gKyXlrFaQkJPVK+zjkbjfBIarGwiZ6fTS2gADHgD+q4sdqIo1Uq8hcxJL0ci
	 eA7faqPLqneuges9ykqG3ObcFN22Z2i1qCiQ7Wl4DsxotbGiKzHiwUryXR+y+S8ZpymlX
	 w8ke85WDk7KF79ysLl4gkBPcODIm5y1DUpjrP5pNxM86/Z5Q43kNcxRqAsr50QBE1fAZI
	 Nl8DMwc/Xa0wLKrjRRq96xZrYykVvZYp/HLepYVMGJpSig31hsbRtJvbjtmuUF1Fer79z
	 3/9bDDJPpNtKnQM6KbPElPvj1YqzrVXGxZF2wfg5MrUAG34QtjM2B5Pzlo+WZcmxBFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zujM6egC;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB4960A2602
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFB4960A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zujM6egC
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6bc48670258so64248a12.2
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 19:00:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958004; x=1797562804; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eNMwEOwS6i6iUdPgDkR+UfSes1GHOvWjToCv6Y3Iaww=;
        b=zujM6egCwGLr+UyyWn5h7kjeD9XmwtHMNuaZ+2lK75MlbOFL3SDTHKaJIjEQw7Tlpw
         M/jYoWg53weucPznT88QqXWO+HZUOxRLuRLeCx/NA30kOi1x2TKWAfut/oJLGUhMr7UE
         nGAysa03+RqOBrxrzOaL/vXiuLXIgEF/iNOkqMxz98krKVVLGHRxjc5Jzd1u/owI2sw+
         +HQS26ULA0AC+0TI3XO2ffVMCi/crjJPFsf8IAjul4iFc4Y7SjEf+jHIdVIElLvwiLXZ
         PoZ/gMmqslsfUklgGGMPCBoFRNqkQUePjYFbE7+HPnCNdX+/+l7v1ykHtzaU5rYCcpxR
         sVbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958004; x=1797562804;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eNMwEOwS6i6iUdPgDkR+UfSes1GHOvWjToCv6Y3Iaww=;
        b=d2k6jSVpyFpttmr+Q8legagYZGULxxEmWDsaBUQwMvQosdYGh3cYuGia/CW8GAsY8D
         ATXT1xsyqZPK+g4/KxTcot8VAxHkNhDmT1pkNz6oPGE4g5JEb+QeYjcOku98IYeiXXoC
         GceqBuMDahcswHBuHTyxAW14o5U/CKRawETUypvysp1u49D1UHd7aKMKUvwpDGX3QFkz
         TAvwO3pV6sa5Ref/VTXm2Xv8QwdPI35ui/aCHI34tGwLqq0gR8TOO+KMLVrdd8/CxxpK
         678LBJC96xdiSaoI2xrKUWOyBkzuvT1+qU8PmopDtRQxTv30M6ivFn45xkuPYTT/Llpm
         mXLw==
X-Forwarded-Encrypted: i=1; AL+hErGQqkYJU72Vxv8iW5PlhNUc+Fe12lgeIbgfbuuRtYt6QF0jSiqcSVewznv6ui/W3QInRpF9amq/C4WJgg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGJubyXdxbC56US+/95Xt/TXeiq7ae3YZUADX3l8nVCFUrpa2Bw
	W/g8DP1l35xuj1k0+tvh8xVBb9rAGOovK9duPVqudAlySkLhlGndZtJB
X-Gm-Gg: AZFdTZfP7lGOqmZuUNRSQmkNBvXJ5ASX5cpFniWVXpiw/jX9MQO8woijZiW/W59YKN2
	yFndWcEDxgVGi1wcUC6Leo67UBy4c2GU1uURDXLxKthUW0Dsagw4GAiVNtn91EQa6i2FTAR6HIj
	n9wjwkqvo4TXPHdL+TQwd28df9vBS97PfsHQFpVmWrvfct4HLaVrMAOTWkOmy3UGT5UWFAuPGNX
	qFJhG3KYJx4GGlFA05bzuDp1vRAT2u0yo3yuExZT86ANS3qqWBC+3K22TfOd0Nb++Ed7AoTd3sH
	hQmJyPW8a7Qup3Rwa7YTkMIQzOCsZTRDr6P9+u2Njf/dIGUqdnASUQOCS0RKTV9zxWsdmhc9JNH
	+5n/PJRAqLZU4Byp4eieDZ5BOjZdMfEDc5MFbf9GEk3rvdEsjqinUkoKrMrwBhjuAuXUVV4BYOh
	yatFkJSuwsHZz13GM6WH4jP/riqO9FD6S3B7vffz5UV4wlHOkTb5XFIvgMCA/5Cs/jw5QYEJVth
	iFJ64J/+spMeVMexbmEGzY3f1npQtlo/TN6Z1pcECQfSRTn0xV4eRptWrhPrpedViMckIDUlx5y
	Ytops3vCyocZsMeVFMYnUXHWB/FJVMMnRQiI+BccHzvUdm7PgF/ASaZdQQhVT/W/+afafAoO+s4
	yyatMQS4=
X-Received: by 2002:a17:906:704f:b0:c52:3341:b4f1 with SMTP id a640c23a62f3a-c55d0ccf3d5mr68551966b.1.1796958004254;
        Thu, 10 Dec 2026 19:00:04 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.19.00.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:00:03 -0800 (PST)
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
Subject: [PATCH 34/44] HID: pidff: Refactor effect playback
Date: Fri, 11 Dec 2026 03:59:07 +0100
Message-ID: <20261211025917.2662277-35-tomasz.pakula.oficjalny@gmail.com>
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

Use helpers to clean up the code.
There's no harm in sending loop count = 0 when sending PID_EFFECT_STOP.

It would be nice in, the future, if FF api could separate the loop count
from effect state, as with PID it's possible to set a new loop count
without starting an effect.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 32 ++++++++++++++------------------
 1 file changed, 14 insertions(+), 18 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 1cb21bb3d7ff..608c0e770acd 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -1012,6 +1012,10 @@ static int pidff_request_effect_upload(struct pidff_device *pidff, int efnum)
 	return -EIO;
 }
 
+/*
+ * Effect needs playback if it's not infinite or if loop_count for an infinite
+ * effect has changed (may be going from n -> 0)
+ */
 static bool pidff_needs_playback(struct pidff_device *pidff, int effect_id, int n)
 {
 	return !pidff->effect[effect_id].is_infinite ||
@@ -1019,27 +1023,18 @@ static bool pidff_needs_playback(struct pidff_device *pidff, int effect_id, int
 }
 
 /*
- * Play the effect with PID id n times
+ * Play the effect with @pid_id @n times
  */
 static void pidff_playback_pid(struct pidff_device *pidff, int pid_id, int n)
 {
-	pidff->effect_operation[PID_EFFECT_BLOCK_INDEX].value[0] = pid_id;
+	const u8 op = n ? PID_EFFECT_START : PID_EFFECT_STOP;
 
-	hid_dbg(pidff->hid, "%s PID effect %d", n == 0 ? "stopping" : "playing",
-		pid_id);
+	pidff_set(&pidff->effect_operation[PID_EFFECT_BLOCK_INDEX], pid_id);
+	pidff_set(&pidff->effect_operation_status, pidff->operation_id[op]);
+	pidff_set_clamped(&pidff->effect_operation[PID_LOOP_COUNT], n);
 
-	if (n == 0) {
-		pidff->effect_operation_status.field->value[0] =
-			pidff->operation_id[PID_EFFECT_STOP];
-	} else {
-		pidff->effect_operation_status.field->value[0] =
-			pidff->operation_id[PID_EFFECT_START];
-		pidff->effect_operation[PID_LOOP_COUNT].value[0] =
-			pidff_clamp(n, pidff->effect_operation[PID_LOOP_COUNT].field);
-	}
-
-	hid_hw_request(pidff->hid, pidff->reports[PID_EFFECT_OPERATION],
-		       HID_REQ_SET_REPORT);
+	pidff_hw_set(pidff, PID_EFFECT_OPERATION, false);
+	hid_dbg(pidff->hid, "%s PID effect %d", n ? "play" : "stop", pid_id);
 }
 
 /*
@@ -1048,6 +1043,7 @@ static void pidff_playback_pid(struct pidff_device *pidff, int pid_id, int n)
 static int pidff_playback(struct input_dev *dev, int effect_id, int value)
 {
 	struct pidff_device *pidff = dev->ff->private;
+	struct pidff_effect *effect = &pidff->effect[effect_id];
 
 	if (!pidff_needs_playback(pidff, effect_id, value))
 		return 0;
@@ -1055,8 +1051,8 @@ static int pidff_playback(struct input_dev *dev, int effect_id, int value)
 	hid_dbg(pidff->hid, "requesting %s on FF effect %d",
 		value == 0 ? "stop" : "playback", effect_id);
 
-	pidff->effect[effect_id].loop_count = value;
-	pidff_playback_pid(pidff, pidff->effect[effect_id].pid_id, value);
+	effect->loop_count = value;
+	pidff_playback_pid(pidff, effect->pid_id, value);
 	return 0;
 }
 
-- 
2.56.1

