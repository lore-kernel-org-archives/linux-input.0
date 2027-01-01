Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798762682;
	b=TGw80TV+nUAwFAZW5IyAPydEsiOFOFLmZwYG4JUhdr4k06Io+dfHeAwXaoi8G5uHaJwS
	 Eo4Y81QCiO6eQIXmLgIZ0f9qLs44ytXvSyAjuBg/+OlkoniM4eg6U+hne73XZw0jNtMA9
	 aZkD3Ix0H7yRVWjRfLoq9z/bzM2Z5ulypl1WFsP3v1nspH2ZvDBOUJk30iBWVWTpvWodq
	 XErDcorhucPhFiWzePtsGusjAu8QDWPA9dK1SG6mF2lQPeZU46L98wr6wSdOMxQlwJBSx
	 AYhT9irgcflmNrmUQuiCSkziThWVABK5D7bpgGWVMzxpd9t7IxBycmLPNjqkBjy1/7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762682;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8MI3YzIGyiY+uoB0BocTItcWzMuL7d1FdG90HS1Clag=;
	b=NAXBpM2+9U3qing0ZFxbf/9Ga5PolX/n2+3YRqV4fr8CV5uvUkGWHRkC3rYiQXDRroiT
	 WOr27N4YdWZHMSgoRU9SeLXo+FrTjqbjdLCiPjPWGNkSE6h+rs/fxLmEwkLk01dweLuQx
	 BWa/z1OJrtxrBQJ4THkoCl+AwvPq6O3ptAW+alkPFf7de0381VUV2QVqWhrpy7VGfH/7v
	 7U9hFR/Q4e35Y3z4WzrQgwXVsW3jTEIMNzOMd5XtrBU1cU8a0w68ADRLRv9cJIgygjiyB
	 BgSsRcDtPr3gWyA22TCPaRkVS3/UyXtM3KJ/Qm9mx4PWgrJhymnp8NQqKU0Bc6WBvVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OpYsXZM5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29221606A68C;
	Fri,  1 Jan 2027 00:18:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OpYsXZM5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798762682;
	b=uKcVA2okJT5DL7n22E7byPS9NiabYuezcJfhaRYciFOLHNi4yZhE6zMSrNSMd+JU9WCE
	 tttOBMM56xnCbZpdT8cbJ41RJC7TIR4NM0vO96aYgn6tUmM+23FB+8Xdf22Toopi40qCB
	 GaahPm+SSzd5RF3IrrkOXQVQH+BRz7Kv+Jv+WNLNXJB/8nAGdTpZmo4S6bodboX0EYPPB
	 wIWsO1gUJ2/FBJTrgy47PFxrc8wJ4BszIohEzrJyj/aVEk6Nx7fsij1i9bkmJ2RGvlaBm
	 fRPUDOeN0Ago41Tea3i+fc0fTdPSkSFXr5bmiLXl18r9gvohUlIDjZiFWzvjNFuWptw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798762682;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8MI3YzIGyiY+uoB0BocTItcWzMuL7d1FdG90HS1Clag=;
	b=0Z3ok9i0st4kaZuABSMK+sCYrC2bLQhpUa2dKAGJSAntUTz1DYD1B2naD+xSGArt38iU
	 u5T53MavbSmJ0qX5TUS/8VF0+Y10hu9Cppbn7g/oOO5U9RC1s8ULNaC+nw/+TuQAm8XBl
	 UG+DCSM3LD69o6jx4I98bm/5198XVgrUc6HvbGwIDEA4Y5o1IeZZEJ8OuRW3o/SaMYRsa
	 Op4wT8a1IM3JPRiS74Yk3UJQlKzLUt1a/xcSmESxTyI2JN2pl1CgEedxdaTSJHIuPDQQR
	 x1JmkRbfYTHV8e1dWd1gb70N7wKSyE1yir+dfB6tM2mTZH0N8RiW1ypLEiVJG0/k3uQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7D18E1F000C4;
	Fri,  1 Jan 2027 00:18:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798762682;
	bh=8MI3YzIGyiY+uoB0BocTItcWzMuL7d1FdG90HS1Clag=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OpYsXZM5U/RJf9XZQUyx3HTMDLhJpow2hs0MJQbMAqDCCCIaLomMOrHUPrNVjWgRz
	 RKPV0HtXHLu4EEEJMPFNweoLW1Mr45Qmt5ulhhsg66up6Mvg4LXrzeVVodrUjB4dD2
	 3w9CzN1JsbH0uZLfT7EC5HSGqXzlHyIxbQvW2uabmQFPZe3fdT2DDwO4jv/olC6kzw
	 QrZU33LUFkOeKXfILj5+cap3FIda2atCgZBRWNaDSNWfW5E4SS96W/lrnItepiw482
	 jW+/T7pu34+AAKTtnen65EyRo1kITTDi2l3rsZ3O7+9OoGphL47Tuj9KuSnn2o0kZp
	 W77eQTyw8bWFw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 05CA054F4C;
	Fri,  1 Jan 2027 00:18:01 +0000 (UTC)
From: Mikhail Nezhinsky via B4 Relay <devnull+mikhail.nezhinsky.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 01:18:00 +0100
Subject: [PATCH 1/2] fixp-arith: Fix overflow in fixp_linear_interpolate()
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
Message-Id: <20270101-ntc-wm474-v1-1-fee10c8b1ae1@gmail.com>
References: <20270101-ntc-wm474-v1-0-fee10c8b1ae1@gmail.com>
In-Reply-To: <20270101-ntc-wm474-v1-0-fee10c8b1ae1@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Sebastian Reichel <sre@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, 
 Emil Dahl Juhl <juhl.emildahl@gmail.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, linux-hwmon@vger.kernel.org, 
 linux-pm@vger.kernel.org, linux-input@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Mikhail Nezhinsky <mikhail.nezhinsky@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762680; l=2334;
 i=mikhail.nezhinsky@gmail.com; s=20261230; h=from:subject:message-id;
 bh=aVpZ2VBMjCFkDWQVlF+USPwc+Sho86IwBT3ie8GaUII=;
 b=D8tPDYryDojBCMADcfZMjFqUQUQOMQa3yxnk8xX5CZQ/KkdFX/xjn2S7SXSiqM4mos/ehiBMD
 C9sESqrNcuQBaMFEgJ9/GbvfolVJyj/j6+A7tXWch9+II0qfI34aBdW
X-Developer-Key: i=mikhail.nezhinsky@gmail.com; a=ed25519;
 pk=GPXxywd0/I6QsnzylsA6w4lYLXfW18h5IFahcmpO55w=
X-Endpoint-Received: by B4 Relay for mikhail.nezhinsky@gmail.com/20261230
 with auth_id=2051
X-Original-From: Mikhail Nezhinsky <mikhail.nezhinsky@gmail.com>
Reply-To: mikhail.nezhinsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Mikhail Nezhinsky <mikhail.nezhinsky@gmail.com>

fixp_linear_interpolate() multiplies the two differences in 32 bits.
Two callers have tables with larger products, so they get a wrong value
between some neighbouring entries:

- ntc_thermistor multiplies millidegrees by ohms. With entries 5 degrees
  apart this overflows when they differ by more than 429 kOhm. That
  happens with ncpXXwb473, ncpXXwl333, ncpXXwf104 and ncpXXwm474 in
  parts of the range below -4 degrees C, depending on the sensor. The
  temperature is then wrong by up to 10 degrees. For example, an
  NCP03WF104 at -29 degrees C is reported as -21.9.

- power_supply_vbat2ri() multiplies microvolts by microohms. All
  voltage-to-resistance tables in samsung-sdi-battery.c overflow in a
  part of their voltage range. For example, eb585157lu at 3.43 V while
  discharging gives 388 mOhm instead of 203. ab8500_fg uses this
  resistance to estimate the charge.

Do the multiplication in 64 bits. Values that did not overflow stay the
same.

In ntc_thermistor the same product was open-coded before it moved to
this helper in commit bd56c1e9603a ("hwmon: (ntc_thermistor) Use
library interpolation").

AI agents found the problem and prepared the change and this text.
I have read both changes and take responsibility for them.
The old and the new function were run outside the kernel with the tables
of both drivers. ntc_thermistor and power_supply_core were compiled for
x86_64 and 32-bit arm. Not tested on hardware.

Fixes: 8d502ef682fd ("fixp-arith: add a linear interpolation function")
Fixes: c8aee3f41cb8 ("power: supply: Static data for Samsung batteries")
Cc: stable@vger.kernel.org
Signed-off-by: Mikhail Nezhinsky <mikhail.nezhinsky@gmail.com>
---
 include/linux/fixp-arith.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/include/linux/fixp-arith.h b/include/linux/fixp-arith.h
index b9fb53f..b652a00 100644
--- a/include/linux/fixp-arith.h
+++ b/include/linux/fixp-arith.h
@@ -162,7 +162,8 @@ static inline int fixp_linear_interpolate(int x0, int y0, int x1, int y1, int x)
 	if (x1 == x0 || x == x1)
 		return y1;
 
-	return y0 + ((y1 - y0) * (x - x0) / (x1 - x0));
+	/* The product of the two differences may not fit in 32 bits */
+	return y0 + (int)div_s64((s64)(y1 - y0) * (x - x0), x1 - x0);
 }
 
 #endif

-- 
2.56.0


