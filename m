Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798864450;
	b=IJ0Vcm+eXep+zN09Z0WrcDfesPxbrUaMzeGbX6MOmff/n6xfIbNA0nrU1VUh/pYPDd+m
	 D4ty/y5BO30VnXqFZ0A/6K/+L+B1XcTaC5JtZIgMe/ameaXdERQrBayarq8dl29PgKa8U
	 /o8liut7RPfb/3IYLUV3eMMnerSTwQKo22X1McTDcyHdFDCIKz3nyOrTX4yJ6nxa+33Jr
	 WHSITv3q55h3TVUTbqYGG83G55q+E9BQy3VNxsWUqbnE6VxJcqOblroJnDZxDMtqt/wbj
	 Of2LDM8ehPDhW5onWiuHb3pSp+WQIIj7OlbRJAeBh05Fy+0ztH9jpb24D2TQyc6/BLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798864450;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nRDLHSk9vhIKCmj5hpaBr3oZki0C5cA4TkJC+CFD8sQ=;
	b=knrETIKlIn8id+Vc4jAUMZyhfImwhdc8MW4yxfS4omwlPGlMpXowuIaG3GbwGR92B9KJ
	 gKZIivjHIJJQ0KJmYhK1E5l94zuVEPbeXNsTILa/7cTUX3Bhac6mODoW5tfJBb+1fuUh8
	 j3cXdDu18TweGf11Ng/K5JITL2N8Fs+UUEy3F0qizUfhldI+TuTY8cSLfnMpyCMMZhdLM
	 MMFUpQ8A7MvIzVAjtIHY3b8TJZa0rIkOur6pN3NGozcS4SUiJ5pkqDw341/aKzpTPqA1f
	 G0r0Sad9LsU9wsw8hA2b+ELrRHMcC0+oa8rMKdsAeutrNPLW2xce/9G/5XH38A0rLkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g0Arp2Pu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B72E6606A683;
	Sat,  2 Jan 2027 04:34:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g0Arp2Pu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798864450;
	b=wzKj4W1OQmnEp19znWrt1NFiPUUtZ3n3WI9JCetc+WE9h4cKXECd/a/f2vJxlyBugM8G
	 yXMxRhZspC+v4/r3O6IbDRdTY5D3QW1gaV1bTNuedMXYKRgEi08J0k6swlh7gKGenuvRE
	 it3ndN5D8MEE5sQcaIJ6hTowhAu7g6EqE4W86/JC2GIknX/sgvuMF86XqTdtxy6pmY5VS
	 gHrxPIiBMXGYriO6fQAV97wAdQxLQTMr5SZuPjfwD50E6xzabxN8tzz2L/dxCe7Lf/zes
	 TQC8oHtXwgpS2xR1DkRT/k4Db9UUwgFaKV7qJpDFkkeIOWgK4taZ/g0LyVKdH1ajyyg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798864450;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nRDLHSk9vhIKCmj5hpaBr3oZki0C5cA4TkJC+CFD8sQ=;
	b=FTccPiafY4j7YLsVwKOVSn6ZkcW3yTA53781j4O7yWufzmw2AIrKNoGWFB5X7/HRvMtd
	 DufB1874u45QJtTZxK0WYMRVLFfpjiKD5Ze7TgrxURe10phKShvS0vRH9fbYwQB7LFT8v
	 eWQ3vtugO9+7am/jDBkV3FNnemN2jRbSfDjtwHBnSCwzV4tCq3htr+QH2o7K5YIqacAR1
	 9UUdVmo/4Lik3ZS/tObATlALgEMsHHIc+FGhGF3edy7qjrxJypC6RVNVEZvBT70r+vcBK
	 cFaAPnP0fp66dHkyf74tVn57+vCZZlLttaZMDPsxwtXqvRdMvwJbX48vO8A6DEKwbvA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 16F721F000D0;
	Sat,  2 Jan 2027 04:34:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798864450;
	bh=nRDLHSk9vhIKCmj5hpaBr3oZki0C5cA4TkJC+CFD8sQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=g0Arp2Pu8vlzrAq7OZOuslifR2vzKDYLvWZtbvKvnnXSlzlOPAYDN68JEZB36Ji/4
	 HNUsWezIad9j2hZVVaR88GUVbnGo0/7x+wuEILaXS7CZKnvH5FxsxaVD5Fsc0d1hei
	 PA31j3YysDYy/Kuyq7Lv4h3H0mZ+CvJk4qKk6YDUFNFRhfKtDSi1MC1sWy0yMnwEst
	 W8fWpTG65Buxr2Q1XwZuJWCbHub0n7QefzPkQJzJySu0d3VZUHT/Ig9+PGdnFQzjMh
	 JXuKVAMeYBAlVJ/KnwamSXMJk6kCqIu2RCZFO/QuUPOrYFp3LBZd1jb19lYG7LsAOE
	 mW31F3MFU0ZVw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9490A59444;
	Sat,  2 Jan 2027 04:34:09 +0000 (UTC)
From: Mikhail Nezhinsky via B4 Relay <devnull+mikhail.nezhinsky.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 05:34:08 +0100
Subject: [PATCH v2 1/2] fixp-arith: Fix overflow in
 fixp_linear_interpolate()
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
Message-Id: <20270102-ntc-wm474-v2-1-cafc57b2c2c5@gmail.com>
References: <20270102-ntc-wm474-v2-0-cafc57b2c2c5@gmail.com>
In-Reply-To: <20270102-ntc-wm474-v2-0-cafc57b2c2c5@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798864448; l=2385;
 i=mikhail.nezhinsky@gmail.com; s=20261230; h=from:subject:message-id;
 bh=HCnZoJnogddiJO2o0JwpekvrPLFNDZG5rJTma1RNsE4=;
 b=WV15x/kD2Koi2/A/Y25LA0Eu9AX6GSGUwM/npFwLuZcCFiqr7n0Z9vQRxccI1hGWth3BHc+Td
 36GbUB6dLPlBKaFzhY/vJnrmo7OI+wCPqoyJr3S9MuGXjIGHH1R44HP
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

Fixes: 8d502ef682fd ("fixp-arith: add a linear interpolation function")
Fixes: c8aee3f41cb8 ("power: supply: Static data for Samsung batteries")
Cc: stable@vger.kernel.org
Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Mikhail Nezhinsky <mikhail.nezhinsky@gmail.com>
---
AI agents found the problem and prepared the change and this text.
I have read both changes and take responsibility for them.
The old and the new function were run outside the kernel with the tables
of both drivers. ntc_thermistor and power_supply_core were compiled for
x86_64 and 32-bit arm. Not tested on hardware.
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


