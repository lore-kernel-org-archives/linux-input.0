Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798828523;
	b=UWGWcn1BdCEbiL4K659Pg9C/Ojp/3aBS1Pz3DlzGikHxfXWQx4pdCM8cBdUaPcGOaXFs
	 dv899DoGfZegoTZYWcg5FHqGzunndLxfNCMHtrpEljk98u2xG74/r7XAHAWaJ1eiWJBFb
	 CqCYXZxVvqDE08/FgBdBALVxZawdu+EkSKLgQkLx7NWpR+Cqe/kwdh+RjDB5+zmWGMslE
	 9GJQ0s6xqGl4Dq0zdYgC5gbAcTqHA7dtCY9FfoZckABLrHDZ8MWHvNJAYiznqxjHjaiXH
	 ieSYTLxITNHTWoaSF9SbZZY2BioVepNDZUalRmjG8JlQu025Q5OPWGLMq/LE9PgmMQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798828523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dVhIJOwnrc35ORrgq3+EwVnm0B9l5PNx5Dv2CC7rrt0=;
	b=j3xwgDCjpHXn5lT6r2YFyuvDr6k6HkF3Q000wJphIly/pLITKs2i5NwOhFobeg3IATRz
	 cPJFiDCJlg6Fd4bRX0uJk/tdmGf7YtvdAOJzf7xhlnLsaKnh0tM9ZdxQqnr10TUxJmK/9
	 Wk/fL6YqramxMdN0FWgwYLrKlKqK4KP2DrMBQB+yBTURGU6UL89PtFKJbrPnp/Uo846A2
	 IkI9RUOI26YY7MZWRLIpQLE0q73c9TUs2Rq9w7C6bgJ2hO34evZlQtBn8PlgGYYVD3cu2
	 kOmFYK5ZePE3acnWcg+STnuRQaND284+B6ws0NuK2O4+n/0CPUa+dGd8+AUxifTsAgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GZ3+ke6L;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30288606A685
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 18:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30288606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GZ3+ke6L
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so52282355e9.3
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 10:35:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798828521; x=1799433321; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dVhIJOwnrc35ORrgq3+EwVnm0B9l5PNx5Dv2CC7rrt0=;
        b=GZ3+ke6LUBVB3sXFe++x/9G3n2k0W9XbkukuweK9rHJREvfwfOoNUuq1J752uQBySV
         5j1XSKs9rGgZkVA5D+z4KwnqT9GfsuI3D0BTDgqGuOAKracjDgm/11x700m5eBWaTvX6
         J3k8HhziW6+zcSuJp6/nJqeShtcG7unwcgz8U1w55v7OE/wIouUb/0sGxdv0q3HXAl3H
         EMBK5gJGGtI5uyDLbNw7ODpQAW1KgdZL4Az3Q6lPNMmNYHYxz8c6rVjiMURWd+fpkwCP
         2gq7RtQsdbY0u+noLM9HRQKmkFMEXkPo7R0HOVYw+S/idH9q9RrdDB3RZKL7u7lQDwBi
         wnlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798828521; x=1799433321;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dVhIJOwnrc35ORrgq3+EwVnm0B9l5PNx5Dv2CC7rrt0=;
        b=uH637geB6I1OktPIEfjAmdhit7FazFvuAKxoUejvF3yWVhmcELz8qaJG5QQ99MxFEe
         yf884bbMXqmKEHq+mb0cC62FLp9nXz0QrJRb863xU/zlk+JLjIe1MmU3ouoMjujiUGuS
         D3X8m2pknYXS2X1iu+SROP8Hkza3CjmLIinNMf/Mvw9AU+Wq2bb1bIXreXZIKDnc1QA1
         BdeT+T869YtnfKY/JaAlSNZUhOg1tqc/vGW2rLazNyZnzjDnauGQis39TAMj95Dvf+kd
         gjQC1h7Ywpkk5uW+yPNKEEqmoJF+0kh5KIcNpks9zRyx7SyukffI1224tXVuLKIR8Iwp
         qFkA==
X-Forwarded-Encrypted: i=1; AL+hErESQrfwlBIAxkzkjqKN+bq3dhuTG7NCp/uBpgJwf7eUUtvvNUO852w6h5soE59lXodPudg1e6/rzj/C0A==@vger.kernel.org
X-Gm-Message-State: AB4q+uGxZfxnvH2Wi3jTiO7Ra1PiI25gSitu0I/YhQnl8wG9kFa3SnWG
	URHxfNEVtZTW23hBbNWkQWoZEeOcWDnSNWUp0zU+nzTKXx30nYdOecrc
X-Gm-Gg: AZFdTZdMvxtETcCWC/fjIK7qWoqJzqKYnM4CjMr8HLyevETY98tq1UYFmdRsaUD/ZpU
	jWY6ghhDIMbNyIgzsmEoU4MkC4jbeSd/Zkvb+6URlFqZoiyHLdeiuvBs8C3FEqfOvg439WEDZNc
	IX3HHJnHiMXCNu1DxYSuXl5dQBioZDSOctUj2FElyV1LbxJPmf+8E2aHnefdFpmtLzuL978Tkt7
	Ht2OcoXYncnileKKL2PlhvYTtDmKmGFeD9hhSsnVoRRmDglJvZPSQ71PRY4Bwr4uOQvaPP8B8Hp
	tLqYvnQ/ocOCuE+UEGwVBUNxisFMKIcY0d9CwuTHMXq/G7OJc8J+yPPUnMHLE8zuGjvSZVeUtjf
	AO4adm4PkN3hUP6jV0jOW4VzEXaph/JsGMzS6o/px1LgVFTTyrl5Rf02ANN9YCuSzF7bvtbKzXB
	UGi6T8UeQkUbYpKVTIJ0mhWDdT/ogHFxDgzrNApYQK3ni+KFWyUEgqXoXj3a1u3i0c+NJlzZyqG
	pdPypSc6D3JEnzkKAsojNY3dOJcEq+S2UaBPLQ/lu5HZLhCsySXWKcOilRMQ+j0rP4zt1PmdMDM
	AC98DLoKTPZQqUwXrRvWsVjRdF7voNe3aVUt7TQ5Fryj5sc061qM6PPzBV1AtGfgZJboiWA3+97
	r4gUWrD7nHmNDmix6L3yaBiqeO4I=
X-Received: by 2002:a05:600c:4e88:b0:4bd:bb06:c60b with SMTP id 5b1f17b1804b1-4bdcf8bea84mr550775285e9.8.1798828521387;
        Fri, 01 Jan 2027 10:35:21 -0800 (PST)
Received: from dmig-l13.lan ([2a02:2455:ffd8:3900::c9b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm1280600905e9.2.2027.01.01.10.35.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:35:21 -0800 (PST)
From: Dmitriy Geels <dmitriy.geels@gmail.com>
To: jikos@kernel.org
Cc: bentiss@kernel.org,
	hadess@hadess.net,
	lains@riseup.net,
	rydberg@bitmath.org,
	linux-input@vger.kernel.org,
	dmitriy.geels@gmail.com
Subject: [PATCH v8 2/5] HID: logitech-hidpp: skip touch reports without an available MT slot
Date: Fri,  1 Jan 2027 19:35:14 +0100
Message-ID: <20270101183517.177324-3-dmitriy.geels@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101183517.177324-1-dmitriy.geels@gmail.com>
References: <20270101183517.177324-1-dmitriy.geels@gmail.com>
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

If a new contact ID arrives while all slots are occupied, the slot
lookup returns -1. Selecting an invalid slot leaves the previous slot
selected, so further events could update an unrelated contact.

Skip this contact and let frame synchronization retire unused slots.

This is an AI-assisted patch.

Fixes: 2f31c5252910 ("HID: Introduce hidpp, a module to handle Logitech hid++ devices")
Signed-off-by: Dmitriy Geels <dmitriy.geels@gmail.com>
---
 drivers/hid/hid-logitech-hidpp.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/hid/hid-logitech-hidpp.c b/drivers/hid/hid-logitech-hidpp.c
index 545faf334bb3..d911f431b514 100644
--- a/drivers/hid/hid-logitech-hidpp.c
+++ b/drivers/hid/hid-logitech-hidpp.c
@@ -2998,6 +2998,8 @@ static void wtp_touch_event(struct hidpp_device *hidpp,
 		return;
 
 	slot = input_mt_get_slot_by_key(hidpp->input, touch_report->finger_id);
+	if (slot < 0)
+		return;
 
 	input_mt_slot(hidpp->input, slot);
 	input_mt_report_slot_state(hidpp->input, MT_TOOL_FINGER,
-- 
2.98.0

