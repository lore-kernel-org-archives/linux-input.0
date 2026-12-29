Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509718;
	b=GdEbvtA8VC6X9ygv/aVs/5e54e9b6L9t3jcyN19jyPobLUTtFH9bIF6fmtxDjUYWU7NZ
	 IgBAu+dIJrjbwk+UgBsKacCgFjZcAzy9xzfRpNieyDUNHl7D+BdbJ+7ef6zky/nEOWEJ4
	 GE8W6eiDiE20e9qCVKQajPRWkYu9T89bA1W0cmD9fYfMNpCWDtd300KBfZpbVRLDD0PuX
	 nj9v/mQtkA9fjcKzDZ8LDEesMbaJPnPm3MSFhM6rM5uIYVMxaSOgecQ2NkbsjOPE9jseR
	 1JnoPz8gx1kEwnogm5egxw8Qg7g5esraVfwDviEJDOHx8Oda+EypZ/pUo2SQ48GSgYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-ID;
	bh=OgduyeitMaGty+ftr2rwNT0Ulw2fq3xIl8cw0uyV+0s=;
	b=aNLzBueYZDw66F3tyk1Z8QRyo0ks4w6ARP1TAM0BOBZNpT2vQettDzf03ItXfrEgtyY7
	 99LI7n913z4wW1XjySMek2iA9yZxgCxxNYb7hp1koqUBYpbUDKYv7WVIfWQ+/6+czNU+O
	 aANKMyXGN2xHkCS7+tjr6m8gxG359brKvrow/cmobtV/ROeYr7TqcVz/p+zrA3UFi0Iyn
	 U5Gw4l7GkfeRPYdIZoLjW7Hjbjq/y+2tKS0IEdBnZUMZCmXCx9ZWBzHgoO3YrXSECKew5
	 M9U65+kN39g1MfIg2jFNWfNt8trgfgG5DkheO9oPoaAbQ1/od5Gid8+Nsj8Kx9XvF1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IAHhnYBs;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F5EF606A335
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 02:01:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F5EF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IAHhnYBs
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce1ded16011so3030079a12.1
        for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 18:01:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798509717; x=1799114517; darn=vger.kernel.org;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OgduyeitMaGty+ftr2rwNT0Ulw2fq3xIl8cw0uyV+0s=;
        b=IAHhnYBsBZ2KOUY8+Ly2NpSZ2ctrQL1iwuRl1Ltb2iDWr/CpGRzz58rEPwq48Zhil0
         Af0R9M3h4ooD/4kpdZrWVV80PbljbksRAludvjqZyfj/ucm6za44rvJiiUpv7iFLvAuA
         EsNNrxDdTSKr6Ea5zkzFQb8NueN2W/NJweQdu7uZXvL9CNkMkLSi0PxyV3gQ4iuRFnBG
         d5pS5ACDoZYGRzK8g+FJpuL/K02U/dEUqpMmgkFXhp1Tqw3s6i+8/HYJ7qzmABtMQxES
         oM3Cil8cWtv+XMRs8Zw2C5YzRjJzJDsWIjUGTVkZWmIabwyBdPaREnLGxUmOcNvbaMoP
         Hzaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798509717; x=1799114517;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OgduyeitMaGty+ftr2rwNT0Ulw2fq3xIl8cw0uyV+0s=;
        b=QgZ9+rCQHhHxf1k0h5EIBTgPUG9v+zmen2d6G3z5NbPcHN7bIh+7FkJ2jUk3PuvdHg
         Wmk4o/sVRheUNn2q/65G4rWT+PYhH2sy3iIX7Rmoby86uCKtEkE5fYX/ECS/TiIlg06y
         FoJ1h1voq/wEZ7xJKNVEunhyxRI+QFCE1rCEJJkKU56dtyL/ImhE0qrfqBJ4PT2x+Huw
         govHxIgXZwYLSYCg507sBi536V73XX0Uymg6j0UH9gAU329lGdb6fBLQ5Rhx1HDb+2pQ
         lvLokT7W/xwWnjSS+sDE4Zv5NpIX830KeAIiPDyoKAdCxP+Cbgr5BmY/qHUvd/4uhBP+
         jbsA==
X-Gm-Message-State: AB4q+uGmA4JcU71bmowTHOieQ1xO6/Wd6z7Dhey5hONevqBL+/cbAfvR
	AMgloDy1BThrPMY7oC09KCew3rHR4aS8rYwKOO0lSO2ksX7bfQ4JPoO2
X-Gm-Gg: AZFdTZeugufbvHTQiPoHe+R6iig7JyzDs263a3EhfZ3YR9FLZZ4D1YVd7n+92AA+q96
	b2xr/HUmdSOvV/1x8fNq1B53vVi6W6Q71IIdj4EsSUCLE9PEiVGQAOOw2uuLxT4kDffjj1+ChsV
	o1KbGqa3CbcFEjBTjxnIqf1nogiWfsMjiFZNaxVimfgRtFGoh4+2Ff4Q0Z4+IofIGmuMG4EFiO8
	j4S/6rhFKfGwzTjFeJHvF24Fu8UE3ei4MV/hI1m5ZLxzCjcWSlOizUnWmIhWmundOGrhDX7o9ds
	EQ0LQrtABu71DfXBjcGHEpIlGBE5bRUMZ6TFilIMvOnZZ5Es+HrmRGPhmP8+yT5volorenw/wKw
	O45+bB6zo8OCGVtmVuRbM/CN8rCoc5fxOQ17UQ32vfrAiqwEt88EKkhb/ifLTsY5K6LCscS9S1t
	SCyt5KJZl5TaeBNFeDpOzzRwFRJL4yLYqQQLHz6Lo51lHcVMtzADSmClsVwoUlbqYA4PkCfFmBe
	QNZ/eQr0/iISbwnkLVg5MS52XtP4tzABC9pAEK/hSQB64dhys72oZlfjVL19RgP9zioRlBe0/mv
	0MAXtrrMsEJQSVr++8lPgS9CHuNbLMMHnuxSLEoCaK300iMq6rWlehsZtNnPiQZT1V7VyICC6N5
	fBwoJDEJ/Uv+tuHazyA==
X-Received: by 2002:a05:6a20:244c:b0:42b:ed72:42ea with SMTP id adf61e73a8af0-430dd225adfmr18264778637.38.1798509717427;
        Mon, 28 Dec 2026 18:01:57 -0800 (PST)
Received: from [172.26.70.161] ([220.203.38.41])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d363218sm20800197a12.29.2026.12.28.18.01.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 18:01:56 -0800 (PST)
From: Zhenao Chen <huocaijiasuo@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3] Input: hideep - fix sysfs attribute permissions
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Date: Tue, 29 Dec 2026 10:01:20 +0800
Message-ID: <179850968086.13704.16776901090071404455@gmail.com>

The version and product_id sysfs attributes only provide a show
callback, but they are declared with mode 0664, so they appear
writable even though there is no store callback behind them.
Declare them with mode 0444 to match their read-only nature.

The update_fw attribute only provides a store callback, but it is
also declared with mode 0664. Declare it with mode 0200 so that it
is write-only for the owner and not group-writable.

Signed-off-by: Zhenao Chen <huocaijiasuo@gmail.com>
---
Changes in v3:
- Resend in plain text via a proper plain-text route; v2 was
  line-wrapped in transit, so the patch could not be applied
  as sent.
- Code unchanged from v2 (version/product_id 0444, update_fw
  0200, the latter as suggested by Dmitry).

 drivers/input/touchscreen/hideep.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/input/touchscreen/hideep.c b/drivers/input/touchscreen/hideep.c
index 9384657..7a7f64e 100644
--- a/drivers/input/touchscreen/hideep.c
+++ b/drivers/input/touchscreen/hideep.c
@@ -934,9 +934,9 @@ static ssize_t hideep_product_id_show(struct device *dev,
 	return sysfs_emit(buf, "%04x\n", be16_to_cpu(ts->dwz_info.product_id));
 }
 
-static DEVICE_ATTR(version, 0664, hideep_fw_version_show, NULL);
-static DEVICE_ATTR(product_id, 0664, hideep_product_id_show, NULL);
-static DEVICE_ATTR(update_fw, 0664, NULL, hideep_update_fw);
+static DEVICE_ATTR(version, 0444, hideep_fw_version_show, NULL);
+static DEVICE_ATTR(product_id, 0444, hideep_product_id_show, NULL);
+static DEVICE_ATTR(update_fw, 0200, NULL, hideep_update_fw);
 
 static struct attribute *hideep_ts_attrs[] = {
 	&dev_attr_version.attr,
-- 
2.43.0


