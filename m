Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932509;
	b=LzIEdfCqZ5yNgont42kF9FymFTaggFHqix2sZ28mucdtr03OUJNieRBikM7c79wUd8Va
	 Z1ezh3PM1zI9b31V+C1S88/2xOkqu+ybR6dKH2oTv+2dYSn6j7zH4MSxgeA3jM346+ECV
	 PSqGLC2YIg8w7VCER/77HaSaHKeU2QiBJq8cj9IFMJ0Gk8Ejz5hNnJCRFtH9/QUpRspP7
	 atVmN0peuVlltYQnUY6tI5V/qd3fAxnlA967o3AE4g4aQZCt8a2GCVZTeeJE92qNUVEFm
	 6z5hm8BbW0lngRLebcmwxVGdNPcSIY8xWjcghZfEaKWu5AwoeVRS2gvyY64hcXJvm9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LfxhtyulVoSdJcFVeI1l4azH3nRNd91wokuxisg42vw=;
	b=lw7k0w9NydCOsKjnp2Pf4KHaaQFhFD71uIPsWMreFOstjkFd+zGfibm1NHU8CBhSpr7h
	 ximQt5t1UdM4r07rGBmnHPfFhobDhADU1Wog3yV79ZQwvzAMAurnbyyeLtdA39179GXa+
	 9edXnyfWKrCQnWflOGiK7oVgufsfETtxuSJNmKPQsx8Vhq29sqPJhpLOoKPV/eC6+0R5O
	 lfD/CUG/IJialJ75W3jM2bULmXjyjMXQmLuLq9CugoY6nQTfiYkQDYIJRnpgOFAe9yo/J
	 nBZrnSFmkwZKRrd++WPH0ceH9dtV9mgCPVanFlez+OW48kDQVJZrS/lnCVfCq+nd78A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AUTKZJno;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43658606A334
	for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 09:41:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43658606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AUTKZJno
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so5617395e9.2
        for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 01:41:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797932507; x=1798537307; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LfxhtyulVoSdJcFVeI1l4azH3nRNd91wokuxisg42vw=;
        b=AUTKZJno2vuvfELfK49FzNdWWEYk/vuSneRhNmUAICKphKE+0dI6CicUxpayxmbw78
         f48fpFt/aPy8VWIaoW4+16/1ce9RJ52Dnt4aMxPl4/khWLyqc7osYX3CcbFiOH4D3vp5
         icgqEy012zsQqMtE2FfOaYivVKyztvfkBsp4Coyk+vPjUnQVPJE2/LLbUYfrNQB3kwsa
         cmwX4B94+XK7ZBw+LNRYdPYXx0tzkCCYnKk9pGxnbaxU6WSiF13gEOQEE1zisju54jGK
         GiBBhXhbekJ6/fF5T5TgwR+gEUW+kOGZQ+1V+zq0t9Mp01IRjVRX/0dJlXj/o+juVCC+
         lGIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797932507; x=1798537307;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LfxhtyulVoSdJcFVeI1l4azH3nRNd91wokuxisg42vw=;
        b=onJyfP6pA1A0QSjASPqjEcDBgAUl8JCsqfugZHc8eWHefStuy60so/FN+hsAkSDsUe
         BDQrROx9CiUbK4kwymYFHYsSHff37XFvI4xIUt5+g7uURleFMsoOKJvsEsuGbbMiWyQ7
         2mBEYRjakCxE/yDgm45Q574lrFAcpGr+x37+hucZp43V8HbZfbolTlAlz+iIsDHRT9/s
         n0czOoiPwGI4grlmXonasKLQUJ9IRUlmW5sMIgIRI0lv7AQS5LuQYkVP2lE/jnjo/z1A
         j/vynIM1Pc5ioVSWasKruMgogkOq7xTqbgGT9gpUrH/RWgIaG64Ryhwp5ne4HxAsjVSD
         M0dQ==
X-Forwarded-Encrypted: i=1; AL+hErFLFbMwYJfB4qsNq1YHueLOlLWCihPAP8qU0IYL26swO5FiAFtl9xqpvg3b897oSETeS+qH5JNgpiOyww==@vger.kernel.org
X-Gm-Message-State: AB4q+uGk3/jTe3rxDtfIgMCBY9H66sxWsWPKVB8SBh82xMXc6vgI9TE1
	IZEe84gm49QghF1NmamRsJP06i5HymnyNwCN5EvfdgqeL4KvYtSPbqVY
X-Gm-Gg: AZFdTZczyaLIQSPUw+j/wOsKXPuioPddfhbrxc9Uo2fvLA18i/pyLheXRhHXuSYGHGU
	AMtUkU4Dk7JvrctM5g9t4BPi/FDD1sVWlowrgwNitr1jBMwEc30Yo0iTjGTrWMC+GrD7H4lIf44
	T9HTY7aknKBphno0AWK4Fr7AL+zSuIxOqiqTI4AnaqkF0gAw77C+e1pQIjDaSCnOxMGspQTUrJp
	lXUJ5CW20JQt/aXsc8Ha9Wbbs9g9bzOlVdkmbZI2vl9JiSKGoSqX0ZZZgEO9uf30UAgQ6NffFt5
	V6gXLHDHfr6PmIEs+Sbm/bFKxGluPew5NVJdRq+UW5Mf6sKlyaTTqo6jx01qWBadmMWGT4/4WQN
	cUCCEIRfejwOUIf1EShnAQ83hXcf/FhvGfEf1s+lw3J0RnhAjD/Y1+rQaqk2JO7XASxlg5OmSOV
	DJKs5iHLVyjYVGAPitD53OjF3ggQ2zWWijAJOlOXY6Gy86YB5phe1AfA4SDft5H9R8grBFPqfo0
	l9dFSuVZ2Rl51SZLLH5u8tB0DU6nG8qvmgP2CCarqb+1w4lpBql/z3o9Em27MkRQR9T5OYCz7Wx
	eAa4+EF63FXIKH374LDbM5OW2JyG/N+eqWSqNPg55DooHvpLkNWon8eWE+PhNzU=
X-Received: by 2002:a05:600c:c106:b0:4bd:bb06:c60a with SMTP id 5b1f17b1804b1-4bdcf8b93bemr20054125e9.7.1797932507377;
        Tue, 22 Dec 2026 01:41:47 -0800 (PST)
Received: from mbp16 ([79.112.76.191])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm256601495e9.14.2026.12.22.01.41.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:41:46 -0800 (PST)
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
Subject: [PATCH 0/3] iio: hid-sensors: Fix the unit constants and the report interval
Date: Tue, 22 Dec 2026 10:41:20 +0100
Message-ID: <20261222094123.30757-1-igallaecus@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Most of the unit constants in hid-sensor-ids.h don't match the values in
HUTRR39b, so sensors that declare those units get a scale of 1 and their
Unit Exponent is ignored. Patch 3 fixes the constants.

Patch 2 has to go before it. Once the constant for seconds is right,
sensors that declare the report interval in milliseconds, as seconds with
an exponent of -3, would get an interval 1000 times too long. Please don't
backport patch 3 without it.

Patch 1 fixes an older problem in hid-sensor-hub that is easier to hit
with patch 2. A 16-bit interval in microseconds can't hold 10 Hz, and the
value was truncated without returning an error.

The series is based on the fixes-togreg branch of iio.git, because patch 2
touches the code added by "iio: hid-sensors: Limit the poll interval when
powering on".

I tested it on 7.3.6 with the light sensor of a MacBookPro16,1, and with
virtual sensors created through uhid. Those cover lux, degrees/s, rad/s,
Gauss, m/s^2 and Pascal, and report intervals with exponents from -8 to 1,
reading and writing the sampling frequency, including values that can't be
expressed as an interval or don't fit in the field. The virtual sensors
only show that the kernel handles the descriptors as HUTRR39b describes.
The light sensor is the only real one I have.

Two things I'd like your opinion on:

- A sensor that declares lux as 0x01 or degrees/s as 0x15, the old values,
  works today and would get a scale of 1 with patch 3. They are not valid
  HID units and I haven't confirmed that any real sensor declares them, so
  I didn't keep them.

- In the base HID specification 0xe011 is cm/s^2, and table 16 of HUTRR39b
  lists m/s^2 with an exponent of 2. If a sensor declares m/s^2 that way,
  its scale goes from 1 to 100 with patch 3. I don't think that column is
  meant to be declared, because it also has 2 for lux and 5 for Pascal,
  while the lux examples use -1 for tenths of a lux and the text gives
  millibars as Pascal with an exponent of 2. There is no example for
  m/s^2, though, so I can leave that constant out if you prefer.

Commit c72dcaeaabd6 ("iio: hid-sensor: Fix scale for magnetic north
heading") fixed the same symptom for a usage that was missing from the
table.

Ignacio Gallegos Sánchez (3):
  HID: hid-sensor-hub: Reject feature values that don't fit in the field
  iio: hid-sensors: Apply the unit exponent to the report interval
  HID: hid-sensor-hub: Fix the values of the unit constants

 drivers/hid/hid-sensor-hub.c                  |  19 ++-
 .../hid-sensors/hid-sensor-attributes.c       | 109 ++++++++++--------
 .../common/hid-sensors/hid-sensor-trigger.c   |  15 +--
 include/linux/hid-sensor-ids.h                |  40 +++----
 4 files changed, 103 insertions(+), 80 deletions(-)

-- 
2.56.1

