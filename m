Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798822923;
	b=NcZ94NwRWjqZyURteIYWB7NjOT1meLeS1RXZUv/w7I7BSA6vFqITfhWg8fnYP76ZQWX7
	 R9QeLXBRCE3qZhnpbeqkzwVJg979j/B/WZx3d/3KmMQQLeNVS907aCMZXERabMp1hmczY
	 xvm3sYOpmyDh2CJQnGTFMkWED7eEFwoNA/ufgzhB1+2QByFsMbRosOckkvE+yDZTcWsoz
	 4yN/X1FeJuTdyqkYP2ou7ZblIv22F5DdBTkbtrOq+vLSj7cZMsBKhtZGoSS/j2WV1hkQg
	 J76LQeB8gpGfswnDYaqgCRk6HvwJduMEwijAtAFv9bqkVhkPPL4ghs7uu6kD8m320Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798822923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NCISMyZCDBK+6NgOJ6WFXCaRPJOtM2SEBrWjXKO0hws=;
	b=pv3BLr3sGGN8kEECkwAAJFEylx0EC55n47S8iQbfQPmAocfOH6QiN7k31Y4TKddCD8Ca
	 o7rHl5hUNow82ZIBy7zoBrZMUiqcj2AKLxFaHs7QsGudMRbbLo/LtezpFCK/mpvqhQtlD
	 HmKaXsOfo8Pl04Fm9Tq+0sj0D5Q44FJjlcs8augSxeC89hZsKRe5HvTzPj1qYqjpqJ8n9
	 Y3oxDaEOBL9DzF98z6+vkS2SGtCBpZ/CMB9THBfvaYsOcqSPff4k31ZEEfUx6Z/GB04hz
	 pFRhCnXZm81ZJq0Zvfbkr1OVUX+Qk0KnfASkdnjSdbSMejSBst6EYw3KebnpOpibing==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I9vHp8Tx;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 290F1606A31F
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 17:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 290F1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I9vHp8Tx
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so61143155e9.0
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 09:02:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798822921; x=1799427721; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NCISMyZCDBK+6NgOJ6WFXCaRPJOtM2SEBrWjXKO0hws=;
        b=I9vHp8TxYfoYLdjfwLh8RA0TnRFU2LJ4riBIu8Yf9i1tCrgyHqq+/x7EAI3nuaL+aH
         qa+MYQJMMEzNYfwpx52zCdLcTovOWPGRscMFLXemh5vUk7T6in6W2DX1wIo6kcMPWORP
         8vwPQiAsaNkilzx69zXhctW/62HgLUwJbmbQJIBHyKzqLoVePaEwRyO9Fq20BZ8ZhIfa
         79q3nPYU4nNp6SRteRmVC3tn50qIArT3YWSClDFyy7WUbbx2if+KcOjY+VNOgT83wxwE
         HSO2zEo+T8LKhUZ0Un7RjMJCOVzLcp5PgmfceQGPpaduci/X1sWevFPP1lshCSc9DgWn
         k8/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798822921; x=1799427721;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NCISMyZCDBK+6NgOJ6WFXCaRPJOtM2SEBrWjXKO0hws=;
        b=HpSKDlQuXS3CszZmfznZ9eKHnaJao+qAakMRmzfNalo6aLmvg3Ibqlx9X7+PrKQmpz
         BuT59NDDixhRt6dol1WrUa+AB6IWUWiP/MSpV+kSi2+E5UabxfqPtl9FfuojnA9Pq2U1
         ALNbxB/uU5e8qJDNvFlRphtDuMAhylxbypSSsRfcPxnYL20wy0d1jG0SF79dV5OjKr5P
         dazWa+3coouZCPfYg9ZBLyH/pT/mMvNo1rE9rcUk3NOYrMBgNX9+FFrJMrQJH8IDH8QO
         twaZ2wyDdQIS4uCln53C7o4lzLXK/INnXaUYjGqi1QHn24d6ZsviivfUKVAaDEXwjkdx
         NYYQ==
X-Forwarded-Encrypted: i=1; AL+hErHy/AhPPh6SmGrIUT6RoFP9vzLRy/DnvDpPtH9Z7RY/9QNcv9Rts3wefFCqxpKSxUx0FuM8AcInmROZHA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHx0OX59/YHD84q/FMzxxF9oWshpwE/4XmgL3QWsYvjSTowu3Dj
	bc/MDR7D+ZB5c+LKLX0SnQ+9DsdXqzrqfTJzeYUfaVUN/i3hlREaDXoX
X-Gm-Gg: AZFdTZdGhiLewKOdO98CgwVbxkaQvB81P+T76P/CyC90sCD8bQZvvLmt2WQybXNEM/+
	cKB/MSA/xTKAHUYTOjirHTYZWlgARcItRsidEBJYzKuyLIwDLCAi722ODrwxa6nxwWvU8ySGYeP
	1qzgY6/6uadM2xPHcm/HF6ijY61mu0luYMyYjCJEk6fpLSpd1kiXdKpnle8S+rYjhIYj90b6dLS
	bojcckB8jlPH+3EF1LLWMJKfJf/a4VKeK8iegDaXi6pQNdtLOAI3xs3+bZEwOvTZB+izSDe0W8z
	weIAu2pWkOb5Cn/BJT/o4vJUHzbj4ReEPbrG24c2WSWF3DudD5EylFss/zpIlCG5EkV9lqSOz9J
	m1ryU31f4o0qeCw+Fv1SSdpmHgAIZa82T241bjgdtyEvqx0YZMHA/cy3779jK/5TB4+VAJSxamD
	sDmswE4pC3QgKKOX3hY7/R+YH/WzJ5vIG1OuJki1vSO6GzVbVac73Xg+Rlk6y0x8Jg9nuh6qF7J
	fccmMt//IToXB+YDQHHbDNBTh/EVrgNVxRrUi1EOJ2KVLl+1p87JKKaAqiNzGTrZLsp2QoMWXr6
	PghRFO+CiwjnWbYMUBTENFvarA8mwwS27x8iPyCosa5RlF4q62ZnfXCHU4ppLpbzVypErpGlveg
	ZzfQgaZBUwQih651EEGYFA9Ji2bM=
X-Received: by 2002:a05:600c:c107:b0:4bd:ceae:96c1 with SMTP id 5b1f17b1804b1-4bdcf85bcfamr404545185e9.3.1798822921064;
        Fri, 01 Jan 2027 09:02:01 -0800 (PST)
Received: from dmig-l13.lan ([2a02:2455:ffd8:3900::c9b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcec99e9asm701586285e9.10.2027.01.01.09.02.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:02:00 -0800 (PST)
From: Dmitriy Geels <dmitriy.geels@gmail.com>
To: jikos@kernel.org
Cc: bentiss@kernel.org,
	hadess@hadess.net,
	lains@riseup.net,
	rydberg@bitmath.org,
	linux-input@vger.kernel.org,
	dmitriy.geels@gmail.com
Subject: [PATCH v7 1/5] HID: logitech-hidpp: round touchpad resolution to the nearest unit/mm
Date: Fri,  1 Jan 2027 18:01:54 +0100
Message-ID: <20270101170158.143198-2-dmitriy.geels@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101170158.143198-1-dmitriy.geels@gmail.com>
References: <20270101170158.143198-1-dmitriy.geels@gmail.com>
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

Use 25.4 mm per inch and round the result instead of truncating an
approximation. For a touchpad reporting 252 dpi, this gives 10 units
per mm instead of 9 and avoids overstating its physical dimensions.

This is an AI-assisted patch.

Signed-off-by: Dmitriy Geels <dmitriy.geels@gmail.com>
---
 drivers/hid/hid-logitech-hidpp.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-logitech-hidpp.c b/drivers/hid/hid-logitech-hidpp.c
index 573ba7055a0c..545faf334bb3 100644
--- a/drivers/hid/hid-logitech-hidpp.c
+++ b/drivers/hid/hid-logitech-hidpp.c
@@ -2311,8 +2311,8 @@ static int hidpp_touchpad_get_raw_info(struct hidpp_device *hidpp,
 	raw_info->area_range = params[5];
 	raw_info->maxcontacts = params[7];
 	raw_info->origin = params[8];
-	/* res is given in unit per inch */
-	raw_info->res = get_unaligned_be16(&params[13]) * 2 / 51;
+	/* Convert dots per inch to the nearest integer units per mm. */
+	raw_info->res = DIV_ROUND_CLOSEST(get_unaligned_be16(&params[13]) * 10, 254);
 
 	return ret;
 }
-- 
2.98.0

