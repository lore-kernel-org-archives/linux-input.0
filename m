Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932525;
	b=ryB5CX2i1Qz2OXoeMqkRW1/FuqqRq8M+V1tWPJCbaaGSwQcFhUlmwYGov9iIhktuMXcw
	 UBghns2F2ptnyUrUm/mWSiyQ3X9U4K6QymheLHtMxohjwcJDeuQY254lDL4AIkZm99xD/
	 8mpYMxP64neJu6WT/vn4YeMRnjj9Wt2qlJ6WTgh5pY+JtYQScSEnEtcHUdo7iloi6vHkj
	 p8s5MEzXR8dHLe9HvJ49i2zuIrUwX6uFbfbZIGG+A4eaAd1UxXSJqkB9vxOv5ZHmkVT2z
	 E1A5vdW2QnNUoUnoEXkCLwsprveyp4PZu0wHBqjdgDzpynEGVljJyKHXLz/juSqEMYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3ZHyGsNu40Y/on/HwP/G7jjrn2a0N/nzbCNVgyEWAn8=;
	b=wKhI7QcsVIViHSBBS2LoLN6fhmjFx5I7eG8ntZ5ysgYfNsIMcZ+/WOce5LakBWFZAKTH
	 Tbc/Uvhla+MlrxuDVoKx8rAw+3kO3i9k6ZtjihlFKmF1YhiogFfw9lWHCl30B4scGpU+6
	 j+CET/a2Wwn7r+5xugutqEEA/fN9sV+OLScJfYCbrQIUk6aDm//T8j55Ppj9QNgE7ZSO+
	 1zQwR1sPpsNCVBVgNUtfG6U0FTPm2pMeB+xr5HcXkm6qS8bYHOBNMysSVuJoLseLmZvEM
	 +uLJHr0M5lDzSTrgHdcVzz3ynZOaK9oo2jjxr0hN6sTlcs09ui8WSRNk3tybEJVUcdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ioE7F6/k";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D79606A334
	for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 09:42:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4D79606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ioE7F6/k
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso5321135e9.0
        for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 01:42:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797932523; x=1798537323; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3ZHyGsNu40Y/on/HwP/G7jjrn2a0N/nzbCNVgyEWAn8=;
        b=ioE7F6/k+NwMpVvGOaka51Mv2DdXMkMAtYmJhIwQuIqzB77w6RjU/frQZok0ZpXjJc
         BtoN6+WXrjLqdiLVKLZlWmQTIqIkSBujlbWtUfcLJ9sJOwlULkNkZ1UGULsdaNDAhNtC
         z3+q9nbzMftQjHeo93iyrXt9NG4Var6AjgJGGWBaU+lmD3XEKjR9PNoSMr7K3QSMiX+g
         RFeY7wewD0HXwIaeZr7a917F8MC0gRDQQn3clWY1H0eWplgjiwpu/QwlLs/NT5Nx/I+k
         8zbX7eeYMvz5UHKApMlacW6T/f1z9WOvV1n9IzKdY7cn9d1uAfrUeAWcmMCeM/H10S+n
         f5ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797932523; x=1798537323;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ZHyGsNu40Y/on/HwP/G7jjrn2a0N/nzbCNVgyEWAn8=;
        b=Jtjn4v17guG1pwXgry15NLgj59ySjeoQlE3h/e4wHKM2wa0VoViJhXpcBKXIJMS2js
         mblUB79GFSsPXt2IQrXesQpwSgS6cdJva5b1kTHu7rmyntV5reoM3ddwGOLaCmX8OQb7
         ZfMDMASZW4vazEIktugTbCyX9ZvMt2TdbM1/2HDQSjIT89FVU9pkLDYiTWqVAb8dZAbT
         PdYv9ItxUlVefPtQih74gKmAoqT2+0qWHlTkhzxzxYjrZW0cMw15jhpRUNIyuiDGO7uU
         5qCaqC9NAq17dVfhoQxWLHtzvtSIEvmaK8LDwSumiyKKbw/Q7o4Yc4l3mDtIvZChzizk
         NGlA==
X-Forwarded-Encrypted: i=1; AL+hErExflRZVwhLGd9VQZ9I4s39tkpcdXvSNoYrxeGFbXqv1Bwm5aXOlFnK9Oxfuc/14eCXbo+Rim5x5JfhEw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEzl31aw7VACUo1IindXYrhhto8L5MZRRejOimZh1j1aIrTpyyx
	G36Dy3IosoiTakVDu5Iy42uT1uDp0fWh014qn0HvfBBT6Fw8rRrhfO73
X-Gm-Gg: AZFdTZd182VPefWcblBAUUdHzWjCfWAiN3ys5TTNaDp36W9XdWrNk4pbNsRnQuj9Bad
	4xhF+F51vEy7MaGeRQrJLOU4aNQSg1Jf3iM8To4NA4IIYRhfmglXb7WNZwtw2mhjUnONJGMz0Uw
	uGHhLijt9evKiIItQZlaBWVRzIwzvgHwKMSWy4sr4DFMwQv/Ro4xwOGnf8NHLYNpwfyvN4je1mH
	Clnqg1LSwxBDj1w0BC9MQZBhh4wCnOeMeWQbgQ4oHQ5Ijd0xwiJes4X5kicylZmKDU68fq26vFL
	z5enIUwZ26MWrezGa9+TftgEcyyrd2+hkS0Gx0HtRge7eNn36lNps9xGQQIiVDH0FuZFKVMuCoH
	Yg0VkJX4nLU2KXQ8sRGejWEtEp/rcf/5q0WgByT1+VtGYNrgCZYiYEDJExRZjp9OHCkWZwUzKpO
	H03rODNIZGJhctxKx/RS2VNUFIrRt9c0eV0jJGD+C1LUBvabuPH7mazO8HjK7uDEJ/Gv15hE/Bk
	ocUEMMcUgMexjTsGsfHURTHouhXy+snJwfeSm0XFxAtTNtbzVcTTraHF8dwBZ9IHijgF6sjVudr
	KFXheTk/84Z1/plHKJdVb48VCxKEcPFTBxrh3rq3Gw==
X-Received: by 2002:a05:600c:37c7:b0:4bd:9fe0:fa2f with SMTP id 5b1f17b1804b1-4bdcf8dc9b0mr28439935e9.30.1797932523103;
        Tue, 22 Dec 2026 01:42:03 -0800 (PST)
Received: from mbp16 ([79.112.76.191])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm256601495e9.14.2026.12.22.01.42.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:42:02 -0800 (PST)
From: =?UTF-8?q?Ignacio=20Gallegos=20S=C3=A1nchez?= <igallaecus@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Jiri Kosina <jikos@kernel.org>
Cc: Benjamin Tissoires <bentiss@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] HID: hid-sensor-hub: Fix the values of the unit constants
Date: Tue, 22 Dec 2026 10:41:23 +0100
Message-ID: <20261222094123.30757-4-igallaecus@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222094123.30757-1-igallaecus@gmail.com>
References: <20261222094123.30757-1-igallaecus@gmail.com>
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

The HID_USAGE_SENSOR_UNITS_* constants are compared with the Unit item of
the report descriptor, which hid-core reads as little endian. All 18
multi-byte constants where byte order matters are backwards. It looks
like the bytes were copied from table 16 of HUTRR39b in the order they
appear in the descriptor. For example, Pascal is listed as 66 f1 e1, so
the value is 0xe1f1 and not 0xf1e1.

Lux and degrees/s are also wrong, but swapping the bytes doesn't explain
those two. They are defined as 0x01 and 0x15, while HUTRR39b gives
0x010000e1 and 0xf014. The old values may come from the list of unit
usages, where lux is 0x0941 and degrees/s is 0x0955.

A sensor that declares one of these units as described in HUTRR39b
doesn't match any entry in unit_conversion[], so
hid_sensor_format_scale() falls back to a scale of 1 without converting
the unit or applying the Unit Exponent. This includes the ambient light,
gyrometer and compass examples in HUTRR39b, which use lux, degrees/s and
Gauss. Sensors that leave out the unit are not affected.

Use the values from HUTRR39b.

I ran into this on a MacBookPro16,1 with a T2 chip. Its ambient light
sensor (USB 05ac:8262) declares lux with an exponent of -3. A raw reading
of 43741 was exposed with a scale of 1, which gives 43741 lux indoors.
With this patch the scale is 0.001 and the same reading gives 43.741 lux.

Fixes: 401ca24fb34a ("HID: sensors: introduce sensor framework")
Link: https://usb.org/sites/default/files/hutrr39b_0.pdf#page=67
Signed-off-by: Ignacio Gallegos Sánchez <igallaecus@gmail.com>
---
 include/linux/hid-sensor-ids.h | 40 +++++++++++++++++-----------------
 1 file changed, 20 insertions(+), 20 deletions(-)

diff --git a/include/linux/hid-sensor-ids.h b/include/linux/hid-sensor-ids.h
index 8a03d96..26fbed8 100644
--- a/include/linux/hid-sensor-ids.h
+++ b/include/linux/hid-sensor-ids.h
@@ -105,33 +105,33 @@
 
 /* Units */
 #define HID_USAGE_SENSOR_UNITS_NOT_SPECIFIED			0x00
-#define HID_USAGE_SENSOR_UNITS_LUX				0x01
-#define HID_USAGE_SENSOR_UNITS_KELVIN				0x01000100
-#define HID_USAGE_SENSOR_UNITS_FAHRENHEIT			0x03000100
-#define HID_USAGE_SENSOR_UNITS_PASCAL				0xF1E1
-#define HID_USAGE_SENSOR_UNITS_NEWTON				0x11E1
-#define HID_USAGE_SENSOR_UNITS_METERS_PER_SECOND		0x11F0
-#define HID_USAGE_SENSOR_UNITS_METERS_PER_SEC_SQRD		0x11E0
-#define HID_USAGE_SENSOR_UNITS_FARAD				0xE14F2000
-#define HID_USAGE_SENSOR_UNITS_AMPERE				0x01001000
-#define HID_USAGE_SENSOR_UNITS_WATT				0x21d1
-#define HID_USAGE_SENSOR_UNITS_HENRY				0x21E1E000
-#define HID_USAGE_SENSOR_UNITS_OHM				0x21D1E000
-#define HID_USAGE_SENSOR_UNITS_VOLT				0x21D1F000
-#define HID_USAGE_SENSOR_UNITS_HERTZ				0x01F0
-#define HID_USAGE_SENSOR_UNITS_DEGREES_PER_SEC_SQRD		0x14E0
+#define HID_USAGE_SENSOR_UNITS_LUX				0x010000E1
+#define HID_USAGE_SENSOR_UNITS_KELVIN				0x00010001
+#define HID_USAGE_SENSOR_UNITS_FAHRENHEIT			0x00010003
+#define HID_USAGE_SENSOR_UNITS_PASCAL				0xE1F1
+#define HID_USAGE_SENSOR_UNITS_NEWTON				0xE111
+#define HID_USAGE_SENSOR_UNITS_METERS_PER_SECOND		0xF011
+#define HID_USAGE_SENSOR_UNITS_METERS_PER_SEC_SQRD		0xE011
+#define HID_USAGE_SENSOR_UNITS_FARAD				0x00204FE1
+#define HID_USAGE_SENSOR_UNITS_AMPERE				0x00100001
+#define HID_USAGE_SENSOR_UNITS_WATT				0xD121
+#define HID_USAGE_SENSOR_UNITS_HENRY				0x00E0E121
+#define HID_USAGE_SENSOR_UNITS_OHM				0x00E0D121
+#define HID_USAGE_SENSOR_UNITS_VOLT				0x00F0D121
+#define HID_USAGE_SENSOR_UNITS_HERTZ				0xF001
+#define HID_USAGE_SENSOR_UNITS_DEGREES_PER_SEC_SQRD		0xE014
 #define HID_USAGE_SENSOR_UNITS_RADIANS				0x12
-#define HID_USAGE_SENSOR_UNITS_RADIANS_PER_SECOND		0x12F0
-#define HID_USAGE_SENSOR_UNITS_RADIANS_PER_SEC_SQRD		0x12E0
-#define HID_USAGE_SENSOR_UNITS_SECOND				0x0110
-#define HID_USAGE_SENSOR_UNITS_GAUSS				0x01E1F000
+#define HID_USAGE_SENSOR_UNITS_RADIANS_PER_SECOND		0xF012
+#define HID_USAGE_SENSOR_UNITS_RADIANS_PER_SEC_SQRD		0xE012
+#define HID_USAGE_SENSOR_UNITS_SECOND				0x1001
+#define HID_USAGE_SENSOR_UNITS_GAUSS				0x00F0E101
 #define HID_USAGE_SENSOR_UNITS_GRAM				0x0101
 #define HID_USAGE_SENSOR_UNITS_CENTIMETER			0x11
 #define HID_USAGE_SENSOR_UNITS_G				0x1A
 #define HID_USAGE_SENSOR_UNITS_MILLISECOND			0x19
 #define HID_USAGE_SENSOR_UNITS_PERCENT				0x17
 #define HID_USAGE_SENSOR_UNITS_DEGREES				0x14
-#define HID_USAGE_SENSOR_UNITS_DEGREES_PER_SECOND		0x15
+#define HID_USAGE_SENSOR_UNITS_DEGREES_PER_SECOND		0xF014
 
 /* Common selectors */
 #define HID_USAGE_SENSOR_PROP_DESC				0x200300
-- 
2.56.1

