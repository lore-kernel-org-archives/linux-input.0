Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332761;
	b=RJ9MbdT8xa9AYSN7gLbrrzug0ChcX6RfyAgA6tWx/WHCvnxqTuvy+hBffShunOHK9O4T
	 yM+XVTOh/eDMJr2hEzesqkRTaeZkDxvJw/gNnDTh49Wz7YskplUvwfTRNwotgW50NQdjx
	 HqhtZ+RbLy+T2izmXB9GCOYiE0praWdfMirDdi01Bk8s4NzWUXscIXLXt1RHSzVgLJaAq
	 YDZFjsl29bE1WEEEAb/i91zSA5gpruackmPLJMWn8frhfFnb0c1WLdfqrmRyyHRl91hOY
	 FBlEU2tupO2zYwehpTtKlBOMVnGg6zhGgG6ZXvgFHhmDBNvL2SJNmB4sQX0R2UhTk/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=bvuRWLl1NPQVoyEHLREJGt8XVa0bhAMbmaJv+zkkYz8=;
	b=NjoUr7MK6lKRg7GCXc33Pg3e+P0/wWhX+kQ+vS20Zmt99ZerRciq7lh4h2PFhK1mQ4AR
	 +9dg0rEDIz8jhEOBMCEh9L/y1+2uSFNm067xu17O9kDE7zVu9cJEXqUbZJpavob8VyrUV
	 GzxJdC4woHMfv0ecMpDovcP9JCKkgOJBSTYlzLYjiHhWiMeEL9r0M15JYsyY05W+reCCk
	 sNzqPMcKZ+Hq1L77VnT/sBPqMIUXIHy1BR80tJ1qzy2XSJ/cITEPdb9Qd4/HHitKV169s
	 z3E4Nrhlw9pfxzZhlLEozeDl0jw6R7BTIebu6ygentkXXctuKyPoREWkfv2fDUMLswQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Hk7rqOqE;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C361606A6A1
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 11:05:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C361606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Hk7rqOqE
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso5738525e9.2
        for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 03:05:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797332758; x=1797937558; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bvuRWLl1NPQVoyEHLREJGt8XVa0bhAMbmaJv+zkkYz8=;
        b=Hk7rqOqE/TXRF3ghErB9ZIY07mrp5C8wjcvjSFyBn6x30+YazNAKapxSB4D/4uKNVf
         A5szLHD3mUDkTyhxFWNnOvo9SlqUR4QLG1SjsaZXu8+k1FLyohJYufuBKhysgNl8KETQ
         AYXcLMQ/Z25P5U6rXciklp8WESU8N/GoqUF2vI0WoWfO3v+BtRD6P7OOBUmM72+YIlRf
         Vfy7gfJJfqPdL5PwG2Q+yhxPUvvsH9ZWeqZd2G5oiiiTQNwWaCtfJUOMlCJTt9lQTdfo
         iZSzIx3G4p22fO7ARSYp0bfH62hcligCtF7WT4Xfvx4MiD5WP2Sw3kt8jiwFjLTWv6nt
         z+NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332758; x=1797937558;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bvuRWLl1NPQVoyEHLREJGt8XVa0bhAMbmaJv+zkkYz8=;
        b=JSc3UA9BeAr+lYLv59NrAOjV/q372ymVeVPXxfUFnCHu+s0n/qFLEtB3hCWaqbdjLb
         jCwDKY1F98GeRpK7BRiVA6otXFeKn03QleD5aRvEnbSE2a29f9Lwrlcs8Fa4Wma65/1Q
         Eh2tXC0BYjoxk9O1BkepJyNgyGn6uHtQ0D4ACeGOM7T3/SphAzoqG9K5+WdgSC0b8kBo
         8XwMfzrw8VBNzTqRW4Qey1qEa5eYiq7DvHU4Asx5PR22xFZF0n4KWpugYDh9ByIES1iQ
         3/c4Hn2393MsVhXYyr+2zg/cLC4QlnVEloFmQSPvDN5M7GhT6Ae52Bg2lc9HyhQgNYrM
         PJLw==
X-Forwarded-Encrypted: i=1; AL+hErFtLZFyw1QFYKQtXfp+QyOEJjcej60WxOUU00Pkk0S9KxlKFO/pXlsd6jQ2O0F++hL/rr33M8ZmSYWhig==@vger.kernel.org
X-Gm-Message-State: AB4q+uHS8tkmPL0rOtGESnL6+6EdZA+cqdeT6B7iLiuKf3aGm1ZFN2tx
	aWaXVwSjtOJhITGvP2RndTgtMhJb3sWH4z3UdCKNn9iHFyxYZmio51ZvlwCM6LgUuPs=
X-Gm-Gg: AZFdTZf0OaEA5mIktNZtmtC57emuYiB6imbXq11uOZRt4YZVH1+3B9U+PeUVkz6o/cy
	SDrM9eXq2ZbM9U+/zi4RNGdbbWj2Az4hDb/yF/uVvdPoEwsbAltaYEKwLeF6cgPLvDcVj6QM2ZB
	sOF9w8xtkomBtte7U8GlJkTYnuFLRRyssxmWurSNvoi2tievs+EiiRvPdx3F7dnpgyfRQRHoFsK
	FzVbsz0wG513BKT8yuXn2Mf9tW5R0/MOeyzl0wtgiOuhPaROdoIqPw+N6kT2YdbHmTghBvJLbES
	OPChipn3IJsldo9mDegliV51YCr8X5oxHk8AkSqdF1HJPNnl6kLea/l6k6AgkpQIR6XY8zZa9KP
	VcNttYOu4m2/aht9Z81VgVP/uTfvIS4q856E4hdnRJ3xJLDW1jXT8GQWEXhZf3wDMjoB8/1mmyt
	x2UwmNNsi5BaEdzHSsZB/Rge05dCE+hzt1AdN4o1fLAte6gIr7PDVCHT4IoaE6lpp3Of2JRicYY
	kW4Z1cdn/u57DH69MkQ4vnDAbGFcFBNFfKUTtGBOJELGbBLo1zgDNpUSxg6AZo4VAbgc5pAj36P
	3/kuRyPMUxKjR9X/mbvYNrtolttamIs0L7d0p2UzWVptAP+kaFfJwdFTsejqoULcFZQ58n3bUpR
	QaBHv0Vb5YwcBAMogW/Svbd9YbhlRKETZoDP6G6w=
X-Received: by 2002:a05:600c:a44:b0:4bc:2bfe:978c with SMTP id 5b1f17b1804b1-4bd8c4ec555mr31577415e9.26.1797332757667;
        Tue, 15 Dec 2026 03:05:57 -0800 (PST)
Received: from localhost (p200300f65f125a087f80a665a2553fee.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:7f80:a665:a255:3fee])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88439372sm57191735e9.1.2026.12.15.03.05.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:05:57 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-input@vger.kernel.org,
	Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>,
	Danilo Krummrich <dakr@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	"Christian A. Ehrhardt" <lk@c--e.de>
Subject: [PATCH v2 5/9] HID: core: Make driver_data in hid_device_id a union
Date: Tue, 15 Dec 2026 12:05:06 +0100
Message-ID:  <f95cd99543e1f4826736a764d82420eb995efe50.1797330265.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797330265.git.u.kleine-koenig@baylibre.com>
References: <cover.1797330265.git.u.kleine-koenig@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1062; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=zqMxFbrYW423xOvuUSFV0ywUi2MGAYTYoBwpFpe8o9s=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrIR7scbkw5NyLHREpGjwXXfdvZw3PlQbAJL8gl PX/ogL/c4KJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCayEe7AAKCRCPgPtYfRL+ Ts9iCACgP6FlOTmn/dgE/QWDRgHRcA2oOpzoRZNs/WOTQo+f5aPore+Db7j3Yym8E3xrnyjG7ix IK/TyYoftlvaruXS5Gds5//dVUsPU1Hf9/Vj/KW6eqtb/PtlTF2OAuMqbb1GkBg0GuPk3SjHax8 +Xwj6sGJIZZO3eN85RIPwMZBDD4Qrgr035hdxerdFIdz4NQ8Mm5KYBoXva1lZAQ2UFNgkbkuwe9 4w8jo+FUp9Py+NAPW3NOjcPnbXzILohk8NQHF4C+13MP/LWylvibnKsHqaubZSzPxULrGDauTGv bA77ZIB5ECpsJsKCsc05+4H0Wwn/aI17i3sNfXX1p4dAFBMP
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

With that anonymous union usage of struct hid_device_id is nearly
identical; only initialisation using a list initializer doesn't work
(and there are none of these in the tree).

The upside is that drivers storing a pointer in driver_data can do so
with more type-safety. So usually a missing const is catched by the
compiler. Also less explicit casting is needed.

Reviewed-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 include/linux/device-id/hid.h | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/include/linux/device-id/hid.h b/include/linux/device-id/hid.h
index e865fc64bf94..e05a8974de4b 100644
--- a/include/linux/device-id/hid.h
+++ b/include/linux/device-id/hid.h
@@ -16,7 +16,10 @@ struct hid_device_id {
 	__u16 group;
 	__u32 vendor;
 	__u32 product;
-	kernel_ulong_t driver_data;
+	union {
+		kernel_ulong_t driver_data;
+		const void *driver_data_ptr;
+	};
 };
 
 #endif /* ifndef LINUX_DEVICE_ID_HID_H */
-- 
2.53.0

