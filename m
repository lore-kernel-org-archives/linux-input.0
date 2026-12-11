Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958010;
	b=PP/JosiKK21wZu3aIbmftkTNjlF9XkWvzluZkzC6cyj+yVgxCd/ZRVt8wcIaRhEk23ep
	 dRKTVW4lNMH+2xEKmryGJjTHnprOKhgxxbwz4Vyqw1lbNgD5UvxxdCcL+gQi4lThowWZ0
	 EfmThUaMEA5Sc4iRSq9u4QVLaol/hZD8pOHYrCUj+2Dmgm+eDq2p32BQX1jmfHqQVnX+N
	 usp55bL3SmiT/bbr7zzWTVwWLwvd75TTTtRlgxH2M75J2zM2ZcDfOATNIrncrybo/ckpu
	 OtZ+rHpDDt5PWQqJ9Q5yP6Th4+OQ3VFbO3CgHLHmC5qNpnXN/NF226Aqv9wIny7jydw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vg0VKoyaC4aRi5wceddn0scopwSaKD0yfWGp9A1Vr04=;
	b=2E3dA4OSEmfFDUFvlNZhkM4Xt634j0LUCLw3MvC4785HP8MknxCkzOXqu6FCY8W0jl0C
	 wJVTV54EH5SftuTHzwXFS7mMhHwDaLH/EgQONs9VOtcjA29qitVA2OFsEdeurqnv34MnF
	 bjcZ36bhRNidj5k13Jc32MqOOnJaRERGp8pkgm4x7UB9G8i/QKDM8++ePxypjLV9uFJ16
	 ZYIfqWI3ALrUwuXbMvRHuY1MiRUq9z3hjB7PvHgNyS1wJu/9QadElh305eQxMx/Ey45Fh
	 OoKuMRPJ+WN8dAdVoF4YZk9MKW46RhC6qPaGaGxo+P3mZWQOEFE/LeEqSywG7bJiKig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0OSZHc4c;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A281060A6F78
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:00:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A281060A6F78
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0OSZHc4c
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5563bb6eabso3818266b.0
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 19:00:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958008; x=1797562808; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vg0VKoyaC4aRi5wceddn0scopwSaKD0yfWGp9A1Vr04=;
        b=0OSZHc4cREFlCK/1KmfU6HnlJwQvfgSvGnSPgWLADkxtDooG+FLyHG+mJRrjJX0KOV
         KQEvnr2iDiEtB9MS1bdPd5kYFdELgz3OoaMuM1D1Tm66I3VlDZVJ1tA47DclDCQo0967
         sM6utpXe+pg6lrJ9/8L9xACAGoYzWckyLMjMH8LGENSIYhNObj+9klC7yQq6QAIIzvJ9
         v4l7217cYCATT2xUbWgkQEvmGlISkig/x+fzCHrO7mhQeWhx1Mgoh52ZnSPq1z6lW2vZ
         lvxHW+NjszMzMQSaz3SgfmhvyQ/uS1i9Dq25mr5ZMgJBOp6q+MyXHaD7jBMraXdw1V51
         IJ4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958008; x=1797562808;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vg0VKoyaC4aRi5wceddn0scopwSaKD0yfWGp9A1Vr04=;
        b=fKCPJV1iLZIJyWfoo+wLpJu0JvVQzsDLTtvR7kle4zgJ0VfrPR87L7//PqdsIj6hyy
         Z5KWcY67MZXnDB1LNLhLLeLDPkQqBzLK+dPU5ZHetRMqxjJeQZX2naFYDLsIT4GwXUTX
         JMt7f1Urgf0BYlhH9Me1BVezIyrLE6iVwVHCgFgA6d2olooA5dQEwsLrRMPRwkY+jY1L
         CMBQvoqYr9awqjz7BvuYOpJ8QvcjsS8suux5tFe1rumLmEIOLqHu3qG3nKjhC3v+mM1z
         tvcWAfNc2uLrZkrerSNflpo0ro0iMALWtrsF5H1QrgbL7kj/ieiFeAGz3kP5DR7BBg6w
         O4Cw==
X-Forwarded-Encrypted: i=1; AL+hErHGcI8tlgzV/Kis/GQFfY06fwkkt1pG2dNLURXsap6l9zlZw6siYOAKwE9+L01cDAQtRpPf1aDS/pTBpA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEscLq6bOvkI7tBbl5JohyYMzpZkBLQARbOXrKdHXeZiqzaag1n
	EtWR4pW4+0qmw6EZUXK3yu8XBlqNlwCUuGU2xIDiEnO6bwOcJjkqTAtZ
X-Gm-Gg: AZFdTZdPX5bmRQJrleK5MrsUgJFYIPPpbjvxV7uc5c4OCdePlTOBeQ00Fx+nqnD+SlR
	BEE5sxTdU3knkDypZRXRz+IvtrDXbk9QnQe/0RFvC0atPAJ3zV1Vi5e9/P3XYmWhTKZkwoOvCBs
	I31UXtq+OUAXRZ1+dZpu8EQU663QnYlS4/Lcid3g2aT8ioNLX/ohArtkK3Z4i/Hg5+LtinIyLuL
	c7FqOHFEGjpR/aer1/xdaPn8uOcXR0uevsLo+O9tqPlhlKKh6LCDE1tX0SYfgZnM7NCYruexLZP
	0igvzI/+fo7XaXLpG1bbjKawGG8djW5Yqjs28vWRtIQj65YYtD0V6cniayS8JoOmSGZRBigCAFC
	u2npe8v4TfKEaayudK76fLa+O9TjwviWCswpben/PzOvy2aNhHpQQigO5yW/jQuw1graq4mB13i
	p7g9Xv6y496+NDom0Ubel6c1WJ0YGJqv0Me3z4bG7r3wuRBYRqvL1BvjL5qubITfqQ1ymZp8ygu
	OV95YfkkQx4DA0SOL0FLv+qZfKqb2V5sUaknSVvemBY2rycshASNn2a+8oIL6RxxyAp+w//QDCK
	8mi7Wb2qkh9crphf7y5r39F4aZ0NWbBd/C/ePBLTay8mDP/9AkYG6/+qJS2ws7sPtXpceRIvo9z
	17oPWjEFZ7mIyeKGLUriw0be8+YtZ
X-Received: by 2002:a17:907:ea3:b0:c55:908a:76ff with SMTP id a640c23a62f3a-c55d10eb809mr81988566b.4.1796958007914;
        Thu, 10 Dec 2026 19:00:07 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.19.00.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:00:07 -0800 (PST)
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
Subject: [PATCH 37/44] HID: pidff: Refactor upload_effect
Date: Fri, 11 Dec 2026 03:59:10 +0100
Message-ID: <20261211025917.2662277-38-tomasz.pakula.oficjalny@gmail.com>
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

Use helpers to clean up the code. No functional changes.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index b611e1be23dd..980b124c8f4b 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -1115,6 +1115,8 @@ static int pidff_upload_effect(struct input_dev *dev, struct ff_effect *new,
 			       struct ff_effect *old)
 {
 	struct pidff_device *pidff = dev->ff->private;
+	struct pidff_effect *effect = &pidff->effect[new->id];
+	struct pidff_usage *bl_ebi = &pidff->block_load[PID_EFFECT_BLOCK_INDEX];
 	const int type_id = pidff_get_effect_type_id(pidff, new);
 
 	if (!type_id) {
@@ -1122,7 +1124,7 @@ static int pidff_upload_effect(struct input_dev *dev, struct ff_effect *new,
 		return -EINVAL;
 	}
 
-	if (!pidff->effect_count)
+	if (!pidff_get_effect_cnt(pidff))
 		pidff_reset(pidff);
 
 	if (!old) {
@@ -1131,18 +1133,13 @@ static int pidff_upload_effect(struct input_dev *dev, struct ff_effect *new,
 		if (error)
 			return error;
 
-		pidff->effect_count++;
-		hid_dbg(pidff->hid, "current effect count: %d", pidff->effect_count);
-		pidff->effect[new->id].loop_count = 0;
-		pidff->effect[new->id].pid_id =
-			pidff->block_load[PID_EFFECT_BLOCK_INDEX].value[0];
+		pidff_inc_effect_cnt(pidff);
+		effect->loop_count = 0;
+		effect->pid_id = pidff_get(bl_ebi);
 	}
 
-	pidff->effect[new->id].is_infinite =
-		pidff_is_duration_infinite(new->replay.length);
-
-	pidff->block_load[PID_EFFECT_BLOCK_INDEX].value[0] =
-		pidff->effect[new->id].pid_id;
+	effect->is_infinite = pidff_is_duration_infinite(new->replay.length);
+	pidff_set(bl_ebi, effect->pid_id);
 
 	PIDFF_SET_REPORT_IF_NEEDED(effect, new, old);
 	switch (new->type) {
-- 
2.56.1

