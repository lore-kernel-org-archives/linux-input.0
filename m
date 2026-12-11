Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957987;
	b=O972/GXf1KHRqb5ReEPlsxqycLi6FWRaqLRevERyluVyuiVnqYEK8CrMkyRZ4Z+pNn35
	 EINC14smS1jr8KRSe9pvzw0X1suH7mF3RABadJigX8xRV2kMpbQzXgRJzK2Fb0Un7LJsN
	 N016mcWxqnIj4tiGDWocMhU666pAazyPSRjfIHHDFKHj69dsM6UBq0K5FLylTLV4JDYzo
	 dZFXZTVW0mH3luCxGZkz0uKOmRa/quzdJwG+GMvFbYm/l/3WkXfxUacwPXsW4XUWQRmm3
	 kxRBVbzV/fkoWwWpspAZp/PUHrTQfj3LVM9fYR7Wq1baLtFxpON/U29DIydEBhFpGiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FdBIVUbf2n1yIPNb1cyftisQ5t6DVQXqf3wakPWFrXY=;
	b=hl+fIRBnQ9hbFiAlQBoDp8O3+PiEJg5D2c945a6uxTRW+tuLzUs1JOeO4Ix6/KiLlPgg
	 EBm5R3vt1WlhGY58b1m7cGliZj3TsfNyJo2uvSo3icTReWWvQb7MoHKUX01DFWmqo49MG
	 kL4e4QwU3qj5hGDuVRWo9n8BaRySoslsSMeftlhWhKanJmwriPgjEyPsK6ORqc6Oe97/x
	 Lf8Fhm5E4KjF7UfQVjhpGsdeg8hWlalBLL3Istx+rU1NfDQc6zjlrLc9H084H+2Fnc5Aj
	 AAxZIPG6bPmZO7UFAHoZjv0hPLhumlTTel8DtDjMI9AWKPYViI3lZhvSwrMMK2AVG5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xlIKAORr;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD564606A339
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 02:59:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD564606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xlIKAORr
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c52759d62feso7058966b.0
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:59:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957985; x=1797562785; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FdBIVUbf2n1yIPNb1cyftisQ5t6DVQXqf3wakPWFrXY=;
        b=xlIKAORrDi08bXCq5oN7QWoRJaOmiEtomYsac7eRY/3Ew/lSjNs+RYUCbU0ryf7ZcS
         ne6lCaXBnGSBH5vfdlgAzSH+fDMopyWSA/v1IsgRZLZVJm0HKqKZGf9CNLyi6gBTR84j
         K9VvJY2IHzwQmilI38Yn7LBe26OBx9pCLkQmGV/B7p906PX/D84Eiom/oYo8fpTAUz9Y
         igAzVA9GwMsvUq2gioElDVpCa64ZRoNhHSef1K1o4FzL/pL/DNlFnMPAC/tQOCdcgkCz
         F/t1NsO8Vi7Fq9aB58/Kakju8pmAoMU7SD02WW5tSS75KE2nkDqog5+8HxGPdkoSDdk7
         3tRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957985; x=1797562785;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FdBIVUbf2n1yIPNb1cyftisQ5t6DVQXqf3wakPWFrXY=;
        b=Dt3TNRmKMmKBg9qxg/+FzlkPZzubLT73xvmf6MMtwoduTMFxjZd5tbll1tqqOFJgHb
         +zJXIYmzI1d5l2qtMDYek16Cdwc2dm1gW7F6e5wWs78xDRPwjCpURtSkMJe+6lWROVxE
         G8Y7chIUq89SF6Zzz9TPCS/o2xUyr4UgvBAsf/RKD8rBQdmtdKAVoCOXc2pXTb02AJfG
         1aNcPLj7q7KlLMmaso/QZkCyxdbB2Ud/9AB6VcUGdprmRcMOtZzl5bFFiJvzFJ/hTQny
         fWtr9v8me2IVnVKhQluzk9O8Clin9IoXYsy1Ov1WhjQ4XUXVSr3y5JGV4hCU+dHAHDEA
         e5mQ==
X-Forwarded-Encrypted: i=1; AL+hErG5eFVQSfi1JsEg24j2eo6cZDMJuYmx8nhqTElTUHp0Qnvz+m6jBdLlvFZ/xdfPEmBTEVyFBwO6Znhr4Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHpTIcR7qHRawuqK6/XHP0BxqNcxzLEoea98yOpVuC2YAI8OERZ
	iG464ymtOh7huEYcU3eMD0jtUafPE9IEdemRE0B2EKlGceoR/4G4uW81
X-Gm-Gg: AZFdTZdfRx4t4ycoYUs7TarIuZE62jyqjLq43Bu16aT7OSm5sS+kiuNyRc2N9znALO7
	VK/Tuya7nCC24lJGg4Qe3dlIXpznyuAlxjubRE5e7nqftZTNO4LB5mO10K5VtuIfQN8TA1+JE/7
	MOgPsLtWvMHtyuRmbgO19x0GsFYaCMSjRZylj8ETe04y+dx2kBMAtuWanCVoDcBZigrBB/1gh2x
	2kQVtvkStmT6ZMQ2tkP0TrhbiQPQymdyqXngDOl4eoSuhEt6EKXBz3EfsDzG0TtZE3QwnHYPy7t
	TOzCiTkCzDCIhaXW1nUyWhebFZhVq4Y1qW++DRD7v1JbdmWEiNQw4wHKmQxbxjnh4fvgYzBuDfr
	SKioy2qB0SVoqqsW99egFCzVABF3yaSNBsierIy2YbT5JcUL6gAJMDzQqHzst1vfu4x2oibUoTw
	6tJUD2cqZjHVPlA7y1o27RsX17cZZiNunVZefYK2ZTkeAN2jhjOWWYW8Of+JNbYBSOOcVo1cd0+
	cFavacY+UAMlKB581+mT6xDLKXHy4ZVxj9ijm+HqKx856s5upw5WA2yqmwR57osCOAHcKpqzEkc
	VsMcqOJoyoblVXTp889kNE6mFEGZhY3HtgZ8c7/HhE6VACb+xGiXSR5N6gLDasWYT9DRlvvHTQ6
	P78Suxqg=
X-Received: by 2002:a17:907:601d:b0:c55:8a64:d325 with SMTP id a640c23a62f3a-c55d0995a88mr60593866b.0.1796957985186;
        Thu, 10 Dec 2026 18:59:45 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:45 -0800 (PST)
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
Subject: [PATCH 17/44] HID: pidff: Add hid hw helpers
Date: Fri, 11 Dec 2026 03:58:50 +0100
Message-ID: <20261211025917.2662277-18-tomasz.pakula.oficjalny@gmail.com>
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

Like previously, centralize interactions with the rest of the kernel
to reduce the blast radius of future changes due to changing internal
APIs.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 218162c1e4b0..74a803027801 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -255,6 +255,26 @@ struct pidff_device {
 /* Check if HID_PIDFF_QUIRK_@quirk is set */
 #define PIDFF_QUIRK(quirk) (pidff->quirks & HID_PIDFF_QUIRK_ ## quirk)
 
+/* HID helpers */
+
+static void pidff_hw_request(struct pidff_device *pidff, u8 report, bool wait,
+			     enum hid_class_request request)
+{
+	hid_hw_request(pidff->hid, pidff->reports[report], request);
+	if (wait)
+		hid_hw_wait(pidff->hid);
+}
+
+static void pidff_hw_set(struct pidff_device *pidff, u8 report, bool wait)
+{
+	pidff_hw_request(pidff, report, wait, HID_REQ_SET_REPORT);
+}
+
+static void pidff_hw_get(struct pidff_device *pidff, u8 report, bool wait)
+{
+	pidff_hw_request(pidff, report, wait, HID_REQ_GET_REPORT);
+}
+
 /* PID helpers */
 
 static bool pidff_is_effect_conditional(struct ff_effect *effect)
-- 
2.56.1

