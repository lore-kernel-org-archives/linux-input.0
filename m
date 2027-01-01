Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798812556;
	b=eGa3H6IKoKdSCGfurZYluQeUyFJ5+Lunua2mIphGdvLAK8tJ9vBYWbAfPFGdrc/nlmAJ
	 nbPeYncr0Hg6C1UJizz+15Z+le1oQTC5mah2qV2iO/PYXkBSBD09jyPwqJgZMh5cqQd/y
	 2o3uYI9eyq544B8x8qreZpsh81XS+YrNNHFbmv2nFNktVFRNtMGQuE19U7g3GAF1ReAEm
	 h4A+9d/6TwnQVWHtbR+tyy+if9vys+/toGSok+yZO9bwV3srx5ntXhd3GAudwXq1aWfX1
	 DTEWPtk7oVg7a4FoGylYTKucYov0nZf65pDt2uST0CSY6vhuvk2gksgb/CKIY4kW6mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NCISMyZCDBK+6NgOJ6WFXCaRPJOtM2SEBrWjXKO0hws=;
	b=Q+jZFE3rN8k5qV5mo3/3PlYRH+Z60bLlWRZAK0RijyzUnkaWOu2m3IURTqBpUVVaZ3hq
	 PXHl25vzERI9LWsTrxUwD98fP4Ff8niod7QYTRpt9QJDQO7mMzwVoGG0shs7iUCTI4KwW
	 xurSa3VXTUrf1E7RJRq4XBT/hF1snki75uVFOML69qHnDPZ//TanpLqyENVJEtlC8PhsG
	 oX4TGuNaZGG6bK5K4NRA6M7+CJEJXuLZ8qBi5FDkqp690k2GUhP0UBQkyxup+A/gQbhbw
	 8hrjpB3GnQ5cOfUXVPp59B2+awAlhgSgLlQBangANAMKXXA3SWYYLmMQkOvJJVTxsxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=khDogrh+;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04010606A685
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 14:09:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04010606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=khDogrh+
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bf4c07bef1so4057275e9.3
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 06:09:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798812554; x=1799417354; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NCISMyZCDBK+6NgOJ6WFXCaRPJOtM2SEBrWjXKO0hws=;
        b=khDogrh+DrrbG9un72NBOslno8q67PLICbtMVmpnlv9qtVIq46H+AUEj/98XORDnw4
         vvSq1agdYEFF++19ejXTyDWMBI8W2Qg6+6seefuAuxcNupBU56aIGJWqsPft9a0V7607
         qIgdjFEeL1+9FCjQnMy/aTY7EFCVjAamrUITYrHD8yw+4p+VZzvM8wIJ2A7VEiZ0iFup
         REk8cFbdRh1Xx1UnONC2F06PVXrKSlAodSbhbFt0dSYMNZPEVGSpYvEwerewkP6KZxhv
         m7U09cqTL22gJqNjyQiqn3ymOmWClGAaf2AObqRr09zbVqpSycWvZFH10eyuUbDd5GDx
         E0BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798812554; x=1799417354;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NCISMyZCDBK+6NgOJ6WFXCaRPJOtM2SEBrWjXKO0hws=;
        b=EoFhjKgCOXBGvOfgLBNCuJSc6pVjO3ANhpHLvZGc3j9RNEcu6SJNH6cgDr2ByT8u/a
         uy08bNETk9YvjzMSsVo2d4BPOZOZ/l1gBdU1f/bJ7GlC9y4/tlqi3TmZMshJ/kdNgJse
         TDb/9fseOy+NV3Kd9RwsPNtXTNw1NCM0DV025k90Yno8yC+Z1YHJX0nLw5l+WUkQHuKm
         CMD5gU5kjuR94C9mWGGTonScGdU0wvqsREyTyVvqk80UB1yWaiZbXTd9mX3eBskL7cdw
         +bEe8v/w7buAGe+b3aHRprYwtFLWllg5Hr2g65dHiJ1hbXWAh/1TgRj6RDrQRTmqIACL
         x0Dw==
X-Forwarded-Encrypted: i=1; AL+hErFsuPv8PBMEO69wSOwzv1FyKd7TqRf/sXglDrBhVibgpTPU2lJd/IsIOpYSGi6e46cVX58p8BujcnlC8Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHD9vd/nM67LNUl6SmPens6fP+wmeogL0hxb/iRg36M1/FtoFOi
	3s6CN/BGljikyWGZSLuQCmzs8oRHu1wtEOHNqGjB/nKQkfJpZfoyvbQw
X-Gm-Gg: AZFdTZccEmrbV1JG9dM12SHQ7t1VSlgMpqh5GPnjTRFcjyhA/YtJ9OlWvFdw9VmVSKt
	89lb+/Psu0oQo8TP3gc+bEauLcp2edHiMcLE7j+0diYmxPNMfpc4XTHhe9l4D9nJRqP8oZ0eni8
	eeB5avJ4vUzKfcUquYDyBz93m6Vu2xahcCUn46+TsURMnpsEE9u1YMYGxJwHGsz0O/XOWBSYm8v
	Mygmkt0zy94oE+exLa9T9NF+iJh2iTw+WFHsygxMx7a/56tMEKoEccxLHFwIhMOb/SOO6dvGkFZ
	x6PSjKbxmeWO7lnwY8fsSFDBC66tYQAaaAxDpdJ2emASuUN5Sd4EU6eCPAQjlP7o3Rum2HEFpyQ
	cu8Em/yhxthpOnov9RojZuRXoRO2C3Mzx6ZN4y+THjpjRb3BH/DAc4RD15hTvdT11E/sx6noBXU
	CO4Srfs9D6iFP0oAMcagdUqFFceCeyQNKj6iBn+L3jiq9iYGvJxRW+pAeCabttonKxj5Jgx2SkV
	/rhIzZCEZDSOXUm2dF2lh6pOuI/G3ExZpf1dy4RBElU8kNwhoutFP4z8ReKCH49YUd/r/N2LifX
	Iq1oy6SWvIJpPExqxATTiQrMWm0wlOr0nSiIsiI3bZXL4x8E33u5pLR02l82jW0Yij6DtVaAHwy
	Cw5Mh0CDTIMzvQgUMy3vYdAez0AE=
X-Received: by 2002:a05:600d:82c5:b0:4bd:b7be:f2d7 with SMTP id 5b1f17b1804b1-4bdcf8dc9a2mr478415015e9.32.1798812554369;
        Fri, 01 Jan 2027 06:09:14 -0800 (PST)
Received: from dmig-l13.lan ([2a02:2455:ffd8:3900::c9b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcec99e9asm692539475e9.10.2027.01.01.06.09.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:09:13 -0800 (PST)
From: Dmitriy Geels <dmitriy.geels@gmail.com>
To: jikos@kernel.org
Cc: bentiss@kernel.org,
	hadess@hadess.net,
	lains@riseup.net,
	rydberg@bitmath.org,
	linux-input@vger.kernel.org,
	Dmitriy Geels <dmitriy.geels@gmail.com>
Subject: [PATCH v5 1/3] HID: logitech-hidpp: round touchpad resolution to the nearest unit/mm
Date: Fri,  1 Jan 2027 15:09:09 +0100
Message-ID: <20270101140911.72570-2-dmitriy.geels@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101140911.72570-1-dmitriy.geels@gmail.com>
References: <20270101140911.72570-1-dmitriy.geels@gmail.com>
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

