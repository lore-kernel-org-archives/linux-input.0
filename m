Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958003;
	b=x8gHp1yBT+fhVCVvFN60yJ2ent8+7JktzaCpTrOV4+7JHorqB4ORIm/Sg59ENeydpS4Y
	 N1svbnfsv3TKsErbPhmcqYBD9w6OCaRWkLwjh1b+6rdF0Dl/LH3g+FVOJDhvifD/yN5Ai
	 ee98W2Nk1KCHTeqAlf8+mxw7JwP8LUSaP/ThVN/dlKUs+UlLnKjKf22ELDVigiD1dRuwn
	 Wm6TPbDGNFHPi/bmKCOOaYGM4aJvg3GUQYikBDNl7BSQK3UDoiEDA6v9gNsw5dzmuw7N8
	 L9DT/RGqJwSRmv7BXZmlwI1JSdoj+Lql5SaksR4c9FMtdIATUKJPqxredq96QqYpxMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4V4kVglizkCK8CEc0l5tatYdGRKemmkj+4+5Re3HoxQ=;
	b=BMf5rri2a9s1LOr6GzoCEu7dBTz68lPGQaKwLoh/jsXPSc1hPXQNVmPFJld9RG1bBl+2
	 UVxwRALBzFwKwzK+tS4UgJYmdpbfCYKyJp6FM/GnVbkGC3ni43LUkhelRFnU4k3TS5H6l
	 uDHVqB/icKon4Ds35xJ/BZUxb9+w8jy3gFHwT8/5r2D5c96QgSz35TBAf/KzB6yqzR8+w
	 ZK620k4Rt6h6HL4VNcr99/EQ80hkI8Io46vQFXPIWT2hGrejSK6hnsDYdIL8lmaI44jpW
	 EvUvduBeSjd82WxgfCaEwAlxdhssr6fBRUYN5fHHp7INg0IznSpeYXqvgM37wFl45AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MB9w60NW;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E0160A5BC6
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:00:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05E0160A5BC6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MB9w60NW
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c52759d62feso7064366b.0
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 19:00:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958001; x=1797562801; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4V4kVglizkCK8CEc0l5tatYdGRKemmkj+4+5Re3HoxQ=;
        b=MB9w60NWcp1sLN15m5/58SZZYOsDbo8/gQClEF3QJgWzQxDCSezaj3kItj3ZjmeYHf
         bhRL1IanqAIhHZ/1HC3fZ1lSKlKC67GOzJr+445IVq3ZaHqAiT5AH8Gor6WWVtGNPiEE
         H0PkAxQKQGmfrVDHFJu5e8+AHQ4p2rjl71rZwxTkJz43TgRW53u8gYJaaO6pP74agA2P
         srwo8PeYclxnxZrcLrkQBq0/DLF5P/uB9nks6e1sBFx/6U4k/l1FGlho+SCZabGLJQ9T
         Yaq1OaG+2GqhszFKqHv9XMdpdQv4KTtciexjLc5FRsOK8bCX64/3aoQLE41/RV0v1lGW
         GydA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958001; x=1797562801;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4V4kVglizkCK8CEc0l5tatYdGRKemmkj+4+5Re3HoxQ=;
        b=ghIoG1mFR4Low3Kcdt4nstLWrA3BtT2/GlDPgNpIzwaKXba4JMUoNfiL3Y0C1+Fy94
         zS7itrZg8z8QpvHdA3WhPAFfK3oR7DWYa5vYUjtp4V2mimqyBH46Cqaxq6XxyjvGh6k+
         a/JqnC5s8/7sKYNH3+E1HMvtbw4vxgs0cjoJKLO43YrL+8FGWXZfH6Ve/o5FhWs10gur
         Zeqqi09W7RLg7z+0ypZX2UCW/7Uv69MnOVtt5JY4thgn66M3uRz673/Azi4fkfRHJTcx
         o4pC/w4TwokV+wU3XiUCOQS7fbric+rkM3vc6CeWRaTALbjaOICgeE1EnS0GOmHu0Xvh
         PGqg==
X-Forwarded-Encrypted: i=1; AL+hErEtPSfHxygf4feijSJSXNYPYOZUtpfUg/rf90sA/dYJMzQrGxl+TapUHnbMa3Kz1fzfM1LR4whE1kMKow==@vger.kernel.org
X-Gm-Message-State: AB4q+uHo/0XfR8F0chSrJR/DPDowIa01AcNZgTdCo4e+orok3IeFACn6
	WqZTuujTcKtUIal0jx0CGhovaJ/i6Ad1MQ7BNBNs/b4I7NWdIj8yTb/o
X-Gm-Gg: AZFdTZcJN82n87lWgYGSPcEvpG6t8lXj2ZRsFRQ58l7r7CIkjtzvS3mWViRqaDNzFy3
	FwkVcRFA2gc5T54NyF3y3GhqfamdWRsyOZGOYDKeU/jk9SAZO6B993Br/+e4zkv1JHGsQL/mv/v
	UGS0yzltxXxQB24YcrP64CO3hQSfZFeaL1oFUPPzxjH1aVOPWFZsYvhdscqzn6mBmphogD2qqIK
	vvCjr1n/g1o11e2u+irW+qtM7zd/j8i8yWED2A4frFL0ykfoV9M9LMtF6BAT3mh9UUbNzrk4QO5
	EujyKRzN/hY0EJKu3Hv2Sc0Kvtg0zzpU+wpWMjHTJL/RdXLgvlHAEBK3oRuYDhrqrx4tR6HnP0O
	nBOj+5wwBQkRLFw42Li9wI1FOZOH3P5ADfbkVbCil36zvUSnul1xyK6fXxJJkYYnUWjXY7ijqnq
	Lgi8Uk/gzy+b6GSFv2QVe84bVVLoucCGtDniR+OQyv6++FRMKyFLnZjbg6hP0cPazHRTJUC2nxC
	OQDu5WHnEPi6VLg17eDxom8c6DLzRRwK77OE2IXrZskLKh0JVS58aiermU6D81o1gmIbvIReSLA
	xR9XEErALOaWXpEOq3Jt3ExZsqF0jTqmfHBorLciJU9nAJtWaZ8doL18v7rKW/2yTnL73rsrdJM
	0EfYNjwzrvB98zqYgO9sBkG47xof7
X-Received: by 2002:a17:907:cb87:b0:c55:8120:fe58 with SMTP id a640c23a62f3a-c55d0cd1094mr80743566b.1.1796958001438;
        Thu, 10 Dec 2026 19:00:01 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.19.00.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:00:01 -0800 (PST)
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
Subject: [PATCH 31/44] HID: pidff: Refactor fetch_pool
Date: Fri, 11 Dec 2026 03:59:04 +0100
Message-ID: <20261211025917.2662277-32-tomasz.pakula.oficjalny@gmail.com>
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

There was never any reason to check if the value field of the
pool[PID_SIMULTANEOUS_MAX] (pointer) usage was assigned. If it isn't
available after all the assignments, it's not going to magically show up
or remove itself from existence.

I remember when this was even scarier to touch.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index ec6cb5cb7db0..c089e69ace12 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -930,21 +930,19 @@ static void pidff_reset(struct pidff_device *pidff)
  */
 static void pidff_fetch_pool(struct pidff_device *pidff)
 {
-	int i;
-	struct hid_device *hid = pidff->hid;
+	struct pidff_usage *psm = &pidff->pool[PID_SIMULTANEOUS_MAX];
+
+	if (!pidff_check(psm))
+		return;
 
 	/* Repeat if PID_SIMULTANEOUS_MAX < 2 to make sure it's correct */
-	for (i = 0; i < 20; i++) {
-		hid_hw_request(hid, pidff->reports[PID_POOL], HID_REQ_GET_REPORT);
-		hid_hw_wait(hid);
-
-		if (!pidff->pool[PID_SIMULTANEOUS_MAX].value)
-			return;
-		if (pidff->pool[PID_SIMULTANEOUS_MAX].value[0] >= 2)
+	for (int i = 0; i < PIDFF_FETCH_POOL_RETRIES; i++) {
+		pidff_hw_get(pidff, PID_POOL, true);
+		if (pidff_get_safe(psm, 0) >= 2)
 			return;
 	}
-	hid_warn(hid, "device reports %d simultaneous effects\n",
-		 pidff->pool[PID_SIMULTANEOUS_MAX].value[0]);
+	hid_warn(pidff->hid, "device reports %d simultaneous effects\n",
+		 pidff_get_safe(psm, 0));
 }
 
 /*
-- 
2.56.1

