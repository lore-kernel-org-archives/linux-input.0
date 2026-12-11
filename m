Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958007;
	b=YD9SEnmJqY5u4icO/ndeYQpqb/AGNPHDFog1xZ9GbGzCSCd3Cf7qHETESy5LPcY0SCh1
	 K4aM1uzK20qXbVKrBknij2Nj1aVe9du2rD8Dgpzl0ZH5eJnQdQn0i1D9OYZby7WFwJhTk
	 IuBOhA0nHorp6lmmhirm0o0nnxaituM3AnBkqrOkyBVp9iHYXMcsiZ9z8pMPLBoWabMp8
	 fVWTgG7HcR3PdRAYoaVVIzrErmZapgLi6Bcr+pRvlK1cXsI3fYK+vhGa2EqftL4p+5NwD
	 yjSr5ITiBSyeyK1tBctRx/ZLtJoKM70LMbaYZem3HoQLcvW714+T3TzUCTVpp4Wc6+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WXJ4z5cY46fiQqcsEt0gmjFPcNPr6VD0W8HHMe3bt2g=;
	b=g6q8XLPe+nkCGVC8/LWXDqEynzyotcTM0RRPIeTnj7I4eqnqtMtPxyQcNpzL8zLPD7ih
	 WvrV7loXFPGH/+wavPLPGQvN4woTIU/eoye6dNdYC8y4BrKIHVmUwoUiRcJwhchtBuILF
	 3oRYMjZjC2LmrnepFkxNXhOcffrxChxGjlsE/y7UKS+wrRVqSwiW00UFQXbvxjnCueFV+
	 U4mWl6qQj3SqoTX9P0GH1Sofkh+b2bhO2rsHpgq0Le5+ElczE05Y0a72GL9+0W2YMyeb0
	 4WAtpJNKahQAB5YWyt6uxatWNAebm7FfKfUNKkEpYWrdyJAgnrsFcl07/FsjcF2ABvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PTkDYZFr;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52AE460A6F71
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:00:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52AE460A6F71
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PTkDYZFr
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c558d76a3fcso4259866b.2
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 19:00:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958006; x=1797562806; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WXJ4z5cY46fiQqcsEt0gmjFPcNPr6VD0W8HHMe3bt2g=;
        b=PTkDYZFraPzO4bx4uQ/zbduPLrrPfvAX6Zn0VSRh9prMqp2Bmx5ceHH1fev2MlfyN2
         IQKFrl5r5OMHnMUve/PaSMAlxUxJ4jkjet92oETn8cLVwjEPj1FvjIdIDMwaCQ/UxcWF
         uHe8n8Fq/KOaITBi+XGpUlXs4ZxyBR3fcBKS4gF+lGJviKPVn9vAaRnZq3TMNEsWT1na
         9DyHt+9srm9GYSJjowIKO3FcbPz6q+1P0VrALTO4Y4I9tTB8R3w9P6iUpLWwfkCwXexv
         iX5MoT5yEG9cwJMyPy1R0iS2aF2QVI3AZevhgCz9Rj5QsyZwDAXcUdOfIcsiMgrHW6CV
         qfSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958006; x=1797562806;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WXJ4z5cY46fiQqcsEt0gmjFPcNPr6VD0W8HHMe3bt2g=;
        b=lgq0qEzzorYTWL0VR9dq1X5dMIu1OoG0gEvsh3zJH7j8EC6+U4P8hl3DSSMJwWpukR
         17henkkZo62v2vuhgBwfynFQ7hHX4+M8+ad3X8ozv7kESvTWOe66jrrqAoA4O9KrDn9c
         SrAnC4vzy+5YGAkIFU3dDcO93pDSCs9IN63/dYbXJcrYRyh5VCnYcLSMVM9g4FI7/PB3
         eKm+PnibP/kkrezuiQCTGs1HLmPrQPjY2ly7bjPxXxtsHb2TrlEQmtQbvL16lvXOwxUe
         xUWhoIsGKEKCYVBULyTZHh8EzGZwsRfTq/bNXOLgRq0mCE/PrVRFsK6fRz8dILY2kvIP
         XS9A==
X-Forwarded-Encrypted: i=1; AL+hErELMo3nLewBPSKO12Zym6dFnnWeleWDAhNFeM2/mH/lgNnq0VB5uNlW2Xif2mhBQ4T/ktmee/Kyvbzjow==@vger.kernel.org
X-Gm-Message-State: AB4q+uEq6RZSaSIu+cdunUko7vxc8KtlBevi2Vi53pFAaKRaIQJQFGyd
	tMisDD05gfa8G5DKRvh4E2rc068NkVetkBkePFtPMgLP8a4DhhJ6Lkrl
X-Gm-Gg: AZFdTZfQKaV8vjFa+3bYZnQcz9BHE/N5yBrYweQ52SmB5ruC+kvJHSMvtzaODncz/ZV
	ldHyK9LrQMfKuuvryXHujh+m9HHUvdz/UK3LMUJO4kMM6uTlJ8ohRvQ2JhdefJ0cbbyGdX8H3wV
	N+c5qd901dcENZNY6znu0c4S41gHpYLYThkexapcePR1Maol0ri6yqYeEnbT7Mx10A5Sglf4+Uz
	2aKBWjuM5xsVzt9wvHniR0YZsSivwlFKKuj3n450kzYZV0Ev0EkVHw4+scUwsXL1BA/6nc9xqPo
	fXS7Iae1mtZfaKC2tKD1me93og9X+0DXvUGo+wX2vaHKg86htbuqIpV8/sy3PZtKjLoVmmVJZem
	hlh+nyFVv9hzONISuIXC7tfUF+aKpWUIYM1xa8Ok1OuhZmL09uooWJDc5m9+mT5VsT/n8KU10FC
	02VWoArcY34XNgtQjs2F1IdB2R37kf//lEedISjVEG4emBbrnNvIu3tlzMyqK+bDcfQ/vE13Axq
	A4gfw3PZouBET6mOxtHZ4Fg5Rj12Sl/ePCqvGAKk6tazk+DlIr84ksR0v7+sP+2C8wxATudcXNK
	CbTE1vg+9gfcXZusUZKuUbvv3rKEWX3HK7a6ZBn7IBEXSfwkV4PLh5jJ4pFEHOQ6fsDwTRjqfPk
	upA+bNUQ=
X-Received: by 2002:a17:907:2915:b0:c51:3b84:6fb8 with SMTP id a640c23a62f3a-c55d10ad275mr67586166b.4.1796958005593;
        Thu, 10 Dec 2026 19:00:05 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.19.00.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:00:05 -0800 (PST)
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
Subject: [PATCH 35/44] HID: pidff: Support Effect Start Solo operation
Date: Fri, 11 Dec 2026 03:59:08 +0100
Message-ID: <20261211025917.2662277-36-tomasz.pakula.oficjalny@gmail.com>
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

From PID protocol specification:
5.9 Effect operations:

Op Effect Start Solo - Start the effect identified by the Effect
Handle (id) and stop all other effects.

Currently, Linux' FF api doesn't support this, but the driver is
more complete with this.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 24 ++++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 608c0e770acd..2a47001b9f59 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -154,8 +154,9 @@ static const u8 pidff_effect_pid_to_ff[] = {
 static const u8 pidff_block_load_status[] = { 0x8c, 0x8d, 0x8e };
 
 #define PID_EFFECT_START	0
-#define PID_EFFECT_STOP		1
-static const u8 pidff_effect_operation_status[] = { 0x79, 0x7b };
+#define PID_EFFECT_START_SOLO	1
+#define PID_EFFECT_STOP		2
+static const u8 pidff_effect_operation_status[] = { 0x79, 0x7a, 0x7b };
 
 #define PID_DIRECTION_NORTH	0x0000
 #define PID_DIRECTION_EAST	0x4000
@@ -1024,10 +1025,17 @@ static bool pidff_needs_playback(struct pidff_device *pidff, int effect_id, int
 
 /*
  * Play the effect with @pid_id @n times
+ * TODO: support infinite value for loops
  */
-static void pidff_playback_pid(struct pidff_device *pidff, int pid_id, int n)
+static void pidff_playback_pid(struct pidff_device *pidff, int pid_id, int n,
+			       bool solo)
 {
-	const u8 op = n ? PID_EFFECT_START : PID_EFFECT_STOP;
+	u8 op = PID_EFFECT_STOP;
+
+	if (n && solo)
+		op = PID_EFFECT_START_SOLO;
+	else if (n)
+		op = PID_EFFECT_START;
 
 	pidff_set(&pidff->effect_operation[PID_EFFECT_BLOCK_INDEX], pid_id);
 	pidff_set(&pidff->effect_operation_status, pidff->operation_id[op]);
@@ -1052,7 +1060,7 @@ static int pidff_playback(struct input_dev *dev, int effect_id, int value)
 		value == 0 ? "stop" : "playback", effect_id);
 
 	effect->loop_count = value;
-	pidff_playback_pid(pidff, effect->pid_id, value);
+	pidff_playback_pid(pidff, effect->pid_id, value, false);
 	return 0;
 }
 
@@ -1082,7 +1090,7 @@ static int pidff_erase_effect(struct input_dev *dev, int effect_id)
 	 * a full fifo to prevent the effect removal.
 	 */
 	hid_hw_wait(pidff->hid);
-	pidff_playback_pid(pidff, pid_id, 0);
+	pidff_playback_pid(pidff, pid_id, 0, false);
 	pidff_erase_pid(pidff, pid_id);
 
 	if (pidff->effect_count > 0)
@@ -1179,11 +1187,11 @@ static void pidff_autocenter(struct pidff_device *pidff, u16 magnitude)
 		pidff->block_load[PID_EFFECT_BLOCK_INDEX].field;
 
 	if (!magnitude) {
-		pidff_playback_pid(pidff, field->logical_minimum, 0);
+		pidff_playback_pid(pidff, field->logical_minimum, 0, false);
 		return;
 	}
 
-	pidff_playback_pid(pidff, field->logical_minimum, 1);
+	pidff_playback_pid(pidff, field->logical_minimum, 1, false);
 
 	pidff->set_effect[PID_EFFECT_BLOCK_INDEX].value[0] =
 		pidff->block_load[PID_EFFECT_BLOCK_INDEX].field->logical_minimum;
-- 
2.56.1

