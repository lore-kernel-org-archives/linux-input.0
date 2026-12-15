Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332771;
	b=nRLfgAhnIBHADVeisRNbbiZT0lT9bHA9qmyPLx2+NRFhCUum1ByXEhtz++u+zQcG7SRA
	 58e2UJ9gItdTDly8Eh1Q7Tq0UJ0fsnDb6XroOGUHe//Jm/yG6I8atoiHqwokL5osgl5C6
	 M3UW4bzGvXZOHmfjqSso9kJRwOMBCeFzxGgoI3enVR26Q1hjYUTTjuum16qqqmmw/7ig8
	 xGrVBKAfRM3e8MuaFyg5HpWhN86klI6ZpcCjTAWhyFmxqYDoxmJQP++oXHpm0gWp466K9
	 c9MDEmHZi6JJyw1POTbOO/Yzuog+vv4marCjBAFbJFSfpyQNky78nJbz0Q0ALFfos7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=+1zH7b7kuTCRAdGFzoJ44R1cOJY9Q3MnR3fGHj80fi8=;
	b=aiP/kJ4BM5cf9PX1oedHyqvVcEemuEzcgc0SYFlsKT9z7vfjgodUuON+BTFE+NH2X4BQ
	 Yjn8fvIvEvon++JAgfrPxxNxY61NVtUZgGeWhTs+yiDQVVrLtvBBHNJJ2rSqdeoI3FVNe
	 DvYsJkNCoRKGhg/MbjGGdWYa7aHtleXpAm7FFUeXKuaI6419Q8RIhjfGK9vmB+VhPCe2z
	 2DyUgoCVwOqE/XbK+PKIEtLPdK6pHVnN/H5ETWHsd6d5wbqTw1KGTZPmnuxFdDX2L0wKN
	 J6nPglQ8zAEmL5X9dJUEjw1lJ/IyktCOzeivRM0vcUu2OUm3rspxzyHp9hAp1PYpviw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ibptRcub;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFD87606A336
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 11:06:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFD87606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ibptRcub
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so5231015e9.0
        for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 03:06:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797332769; x=1797937569; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+1zH7b7kuTCRAdGFzoJ44R1cOJY9Q3MnR3fGHj80fi8=;
        b=ibptRcubm+KHe0gLb4K+44L3SaPYHe9sK1gTvxueYzL6gFfg8m6rYdP1Li0TO8bZyb
         ePkc6mL2MJIr/SIJ2ERkZufcZt2d2fCmf0p+a5FZKs1PJnNCFHzOGgQ9CWXRo9iOP/bC
         ybQKsUtfEe+9PBGXzGd1pQxpDL7MtBFHrTIWym/dGojwICBXHagJkiYSrH4EfNsnAYvL
         zsb+Q9TUODoCf7eGna3PKjLN7ZOi5UuK7c4uGm2OxqvaaFh4rqfaxzR9rchZACHA/Dq6
         krV/K+3aqXgGw99qw/O+nVM0e8v2CMIhggGhwnCpX+Ikf3UMN6hqkRSTV+TtuqrjNenU
         8ilQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332769; x=1797937569;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+1zH7b7kuTCRAdGFzoJ44R1cOJY9Q3MnR3fGHj80fi8=;
        b=o1+nHVUWnA2ZQUWbTjESBE0MvRzy3xdm9gNANbVnpX/WTnTda3wJsqJUHDEDcFV03s
         d+aNjG42sy+W+EIprXcnwA3qdoM4QfklBGjj/3zz4INd2FEuw4fZQohb21N56v80gQcz
         YQ43FFsrA0qEWQvaZdv+tHKKlyJ0vvKR1Mww5x1lpTv4Yug8cLEuXy1QEJsVzx8Bo2FE
         Ur8ovGWJdhpJ6MXXPwubmiUl/bUp+NZheoqtPD84872oNZD8l4o5MxVoOgaMRP7oqwfc
         oNiokxx1pbW4W7N0Uy7xrdBzvnMhAM0hiucL96bLBjoghWFUck5VkzYL+DAhWqgo2ZQm
         Ohwg==
X-Gm-Message-State: APuU4Z9D6Hqf0Rk5PCVRCO0creL221JAN2oti45Drr2//JJxSGH+9BkO
	ln+mdtIIUCVZ/3ujCl9uaUSoDK/Zi6eGLLTEhuhacX3QGfprHbqz+KhhYiDWzckERAI=
X-Gm-Gg: AZFdTZcFjLzQGadMoUXvTX19SGTH4AO2vM74VkjTz4+KFog5deHLyS6/KJKs7HCCK0h
	1E8y8LfWP3WIbjK8gxOf6NU1O+BPf5bEAFY6/Q1AtXea7Dny4yKdTUkhhKrPMaNY9oQ3h6AG6QH
	W1THbTIQU4Sqz3PSnoseIY9JuLq26kE++fDdw96DQbmW+cDbrj3AUwokkL6otuWzISzn5Mqqvh+
	FZLkbUaT2VaspFZv35VEKPHj07KjKkxernjY8FW2MXMKdoG56WN6wWOhm0tcXGxPsGq2hs1QuD+
	PbMEgkHywNsfb5b8XSQbLqO1nXCo/dUCqapfNkVzC+1cJ71G/nrZcBO/YnzbEqfxHak/XI5uUf9
	T6Nu7iOa5b1pdZ5XfUnS3x1K2Us9cg/0Fs0IC8s29cKd97XsrYGAbP9oCN5U8w3plIDHf0H82pq
	4Ubmo0pS8tt09TJ/qS+lDFM3QcUmAvsR/o00TvP4Xc9QDsy/xV63cM1qjeAdI9sZQEVLi0qiEp/
	ufXnHyJF/3cCHLwc8SfNvkGCPqv5QWQCdKW1QznALkc+0LRQ1P87yzqAQ1s4aw0wwkQqbcecTiC
	fFEOiujAKsip2ytLSQ0SyKuCaWzSX7P48UhvqBGBkkBFHoKTFLZwbw01scxaKZdrbP2rhvIlz9p
	C24FJTP8Rderg3QhBjivm+yVRs2fXYnWt9j7NeQ==
X-Received: by 2002:a05:600c:350c:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bc368cb0f6mr168861045e9.34.1797332769014;
        Tue, 15 Dec 2026 03:06:09 -0800 (PST)
Received: from localhost (p200300f65f125a087f80a665a2553fee.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:7f80:a665:a255:3fee])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd87fca15csm49600445e9.4.2026.12.15.03.06.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:06:08 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: linux-input@vger.kernel.org,
	Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>,
	"Christian A. Ehrhardt" <lk@c--e.de>,
	Aleksa Savic <savicaleksa83@gmail.com>,
	linux-hwmon@vger.kernel.org
Subject: [PATCH v2 9/9] hwmon: (asus_rog_ryujin) Benefit from pointer typed driver_data in hid_device_id
Date: Tue, 15 Dec 2026 12:05:10 +0100
Message-ID:  <2a4086d0b70f1e9bf111802ce7d33e082b61b17d.1797330265.git.u.kleine-koenig@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2434; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=O/vXGhKrAtIWikGOW3LHzEw2l339Xm/t521FPx7tWVo=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrIR788kg2pM+/Yt/OALLuKgqrF7rwHjaOcxWUR N/dpQMwA/2JATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCayEe/AAKCRCPgPtYfRL+ ToCeCACk6ely2kYXFQ/M4Y9fclGrI+NvvvRWoN4T2dubEH1An1k5WP1WuviXM/OybRvLdWiBCQt uqjYlhhUTtmiGCR2pYVjX0kjwsElZJyPNDva3d6beXdwYkVPvDEDpRcfRUlK0TzXeU4vHMEFC6c 9e8Yw5slnvKWq3SPnP9zeNY9SmSdCENCFni/OwAPg+iZRytSdlcyf5c5xd4mCB6fpxDv6M0rFZz M2gzkC7zvfkTNW6Fu/xaNeI3aFa+ICJqyypMUyyoI06n7M6zXcZsfJKiatqB3zu2DkYY7O3vxUQ lWplf+l/BapijxqyndiIlEdbPX2pjEamkBZgdeEWEdwoJhPA
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

With using .driver_data_ptr instead of .driver_data several explicit
casts can be dropped. Do that. Note that with

	priv->info = id->driver_data_ptr;

instead of

	priv->info = (const struct rog_ryujin_device_info *)id->driver_data;

the constness of .driver_data_ptr is checked by the compiler without the
explicit cast.

Reviewed-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/hwmon/asus_rog_ryujin.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/hwmon/asus_rog_ryujin.c b/drivers/hwmon/asus_rog_ryujin.c
index e9722c2dec63..ae53e7583001 100644
--- a/drivers/hwmon/asus_rog_ryujin.c
+++ b/drivers/hwmon/asus_rog_ryujin.c
@@ -696,7 +696,7 @@ static int rog_ryujin_probe(struct hid_device *hdev, const struct hid_device_id
 	struct rog_ryujin_data *priv;
 	int ret;
 
-	if (!id->driver_data)
+	if (!id->driver_data_ptr)
 		return -EINVAL;
 
 	priv = devm_kzalloc_obj(&hdev->dev, *priv);
@@ -704,7 +704,7 @@ static int rog_ryujin_probe(struct hid_device *hdev, const struct hid_device_id
 		return -ENOMEM;
 
 	priv->hdev = hdev;
-	priv->info = (const struct rog_ryujin_device_info *)id->driver_data;
+	priv->info = id->driver_data_ptr;
 	hid_set_drvdata(hdev, priv);
 
 	/*
@@ -789,15 +789,15 @@ static void rog_ryujin_remove(struct hid_device *hdev)
 
 static const struct hid_device_id rog_ryujin_table[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUS_ROG, USB_PRODUCT_ID_RYUJIN_AIO),
-	  .driver_data = (kernel_ulong_t)&rog_ryujin_ii_360_info },
+	  .driver_data_ptr = &rog_ryujin_ii_360_info },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUS_ROG, USB_PRODUCT_ID_RYUJIN_III_EXTREME),
-	  .driver_data = (kernel_ulong_t)&rog_ryujin_iii_info },
+	  .driver_data_ptr = &rog_ryujin_iii_info },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUS_ROG, USB_PRODUCT_ID_RYUJIN_III_EVA),
-	  .driver_data = (kernel_ulong_t)&rog_ryujin_iii_info },
+	  .driver_data_ptr = &rog_ryujin_iii_info },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUS_ROG, USB_PRODUCT_ID_RYUJIN_III_WHITE),
-	  .driver_data = (kernel_ulong_t)&rog_ryujin_iii_info },
+	  .driver_data_ptr = &rog_ryujin_iii_info },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUS_ROG, USB_PRODUCT_ID_RYUJIN_III),
-	  .driver_data = (kernel_ulong_t)&rog_ryujin_iii_info },
+	  .driver_data_ptr = &rog_ryujin_iii_info },
 	{ }
 };
 
-- 
2.53.0

