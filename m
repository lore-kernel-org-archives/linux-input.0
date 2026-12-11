Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957996;
	b=wXUhw8PZ15w3BM1aIlTWMbQE9Ik+Yo553VXYexiiPirOd+7Mo20fHtvOwiyhNMnCeq14
	 MXLlVhCkjGT2wjmKh3V5tRRu4l0wAxwV/vRsLBrqam4GxoYunM1dEKMgD5NdSO/bLl1jM
	 LCvys1JvWvqUKysk5JRoBJNB3V300Eg0acDYN33U/EfsqFLpcnHQnWshmIVPlfGhWinPo
	 /ACWfyehSb43KTi5mTPrGPLuJD+rp/FQCldN3j0CFWViIgyaVlrBrFd8GFIIiKGFJAhR8
	 DVEwawPTSTv/QeW6Ce7QaP6DJl+fKFTzCVXSKIqmRvVAjDx0HV7zpIMNBlK5uYEQ8/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ZdBB011v9SVd8yPq62L5GM9TX3mK1GnC9F1ewYefwn4=;
	b=bYIVHnWyrdILV4U2DhaHp6gqTuNVqnfRykhV7buyYz34u/keJ4CsJ1GLEeAEkqe/8mXa
	 0/vYKuB6tG9T/8rj0tmWLIreOxl9uoOtlQpfE+BOI8wbukTu94UHTyJVSGWGS5RVcXvu6
	 0cj7/vCI6MbkQQJ6nwkPylO8/qdUYqYrymBsWqWi79BOA585CjMcEQsU1s4gkHyNtOzuL
	 f4apc9RKk9JHiZvLP3tQzxS+dYI6flwRqWGoq6GwDyibTzy5EibKGsBNi0m7yRP/KnZ6x
	 SWQMlww44FpSY8uc2N/P252Qwl3Asqn7KnvUHBz+MfTAsrKpoSsjdNaMuVVUDjmphAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yqXDiWx8;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03FF360A260F
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 02:59:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03FF360A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yqXDiWx8
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b86bbbe954so50899a12.0
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:59:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957994; x=1797562794; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZdBB011v9SVd8yPq62L5GM9TX3mK1GnC9F1ewYefwn4=;
        b=yqXDiWx83pjSIQXG8JgJUsBq7tjW629gGl0nCgYNSSyj7WipylXH1skOsDWyNiaH8y
         dTJc2/wbAUVO2tTztK3wJoHlC7zaY2x2dtDrmaEx41EXJERmDkX8a/L03jcUgD18TluQ
         Wmr5aluSIuZAcuzpxjZLotm6Zl2U3W8nKxAy26kWlrmXhKfwudkTVqPBC/pa8J+QxCsL
         IwY4QcuQ/QWqEETfX+HnaEFjVAxC+bN4YgjAYf51FtzBzjYMXwg7GPKQ4ucjm/+CY1nP
         R5ehZSWWpcdsZD53smaR7aXg9KfBYEDmd0gf+Rt8h2CkVtBYh4PSd+euMPk16cRmGyO5
         ZRKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957994; x=1797562794;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZdBB011v9SVd8yPq62L5GM9TX3mK1GnC9F1ewYefwn4=;
        b=twEBjx6PAxTi+XSWzgAlE1ykGSRjCEtuzizLmr9cezRLKNLmBxQH5QSUqtyyPkv+Sm
         3Q4YNhhFo35IB28onoViT6cwUfJmIkZG0VF8MQVyUqj+1h1BFWFGyIEZthnChUgOuWeq
         DHqF/g149ajMZMBQ8zdmTAm4xG4LXADMG+Db+AkM8iXiVIHcB85oDwKjPPcX8M+LDPqr
         GnK9adLUfJiPcxA+NwI+1FErTga7kRj35jKbj69tA1b0ft0E+jvSU/CAqVzvb/z38AUm
         MDATmDxOCli3FSybBlQc5KPQziQyWwGkFc/2qOTWO/vO2cLUOvYAGKg0BIIGVfQUx52i
         VtsQ==
X-Forwarded-Encrypted: i=1; AL+hErFQ6YgOUO9u1azAoqW9qk4KqbHW4Q58jvdmGg/V4QyTR9nNOa6aqpvoWVQgyZsYv8fdt3y0wNODMeo79Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z/JMrpU9b3/SZEKIozZK6kpv2DfaO+xVi+i5sb5LKc6wDfcJsl0
	exRm9GdUXq875KqZuv/AdfvK17o0Eu151zxvfe/1mn4WQQyrJMNgvInI
X-Gm-Gg: AZFdTZdL4m2XSjFiHxV0npPR4bckoPhaU5DpIXRCkI9ZCo5cCkI6gCyOZ41lE9LEQi/
	hekr4NCk1VIKJiRJhIj+LsdaKf/W8BNsLConRKKU0eExQnQPm05l9P3PYZIGdpUTkEE2/ldTpoL
	A3MqhWYaqEP925Xubt9VOMB4sHtX1k3F4Cjs1uvoV9zL0M74MCkKBta/OrQ5ni4KQNV7gzfO2C0
	1tNjIdIvF18UMQQ35t54NTPhudby+8jIdxxu+7W49h15eX11Zx+oBvksEAoZG++OAZCI+gR/E3A
	ZMZwEz6XU9M8scUpnxi6YTOR2cpDOTIZgU7tdR5JHFe/386GnPnyl1szkS27OMz22zru0Ybaqr/
	k4VEhoEYmlqXOTsNNvpjylTW6/SXlR26vwOkeGRABYClKO8pt9oWtCJagZMC3vjs8dq1EO2ntzL
	EtjtykpxZhe7rO1/rwrswS7VtKRiwgWZj+ranmHL5Ccgczyrj0t1cV3vtsvM0VhLan59VOju6dP
	Ho++/hKBizWkrWpHuuRgpDpN+aljyybsfby9ZcDOMRLhdPy62ok9ROSdaWeCeuvj9F5Nn74PiA0
	fASWvW8KuLLJiVCEwf3Dp/9UVHszOD4SQ74XWhiRP5uM8S06DHimKlHtLi4QVcBnGDFVl00fYDG
	Vl7tIC6nW
X-Received: by 2002:a17:907:a812:b0:c55:8557:5a7d with SMTP id a640c23a62f3a-c55d0da652cmr79525866b.1.1796957994330;
        Thu, 10 Dec 2026 18:59:54 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:54 -0800 (PST)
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
Subject: [PATCH 25/44] HID: pidff: Refactor set_constant_report
Date: Fri, 11 Dec 2026 03:58:58 +0100
Message-ID: <20261211025917.2662277-26-tomasz.pakula.oficjalny@gmail.com>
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

Small function yet big gains in readability.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 002731fb443e..ac87d71e0a65 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -700,13 +700,11 @@ static bool pidff_needs_set_envelope(struct ff_envelope *envelope,
 static void pidff_set_constant_report(struct pidff_device *pidff,
 				      struct ff_effect *effect)
 {
-	pidff->set_constant[PID_EFFECT_BLOCK_INDEX].value[0] =
-		pidff->block_load[PID_EFFECT_BLOCK_INDEX].value[0];
-	pidff_set_signed(&pidff->set_constant[PID_MAGNITUDE],
-			 effect->u.constant.level);
+	struct pidff_usage *sc = pidff->set_constant;
 
-	hid_hw_request(pidff->hid, pidff->reports[PID_SET_CONSTANT],
-		       HID_REQ_SET_REPORT);
+	pidff_copy_effect_block_index(pidff, sc);
+	pidff_set_signed(&sc[PID_MAGNITUDE], effect->u.constant.level);
+	pidff_hw_set(pidff, PID_SET_CONSTANT, false);
 }
 
 /*
-- 
2.56.1

