Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440762;
	b=SrKfNJ5DMBuc+KYZIcqzqz9Rdl4V99Edm/FyvqU7OW7+hjYoVK/HbfrGUpv6op/ezUEO
	 BnWpoISg4RIfr5cX+YHFvWH/RNNDQpa+GjmMOsImZpHUD+BVQ4WU3QPEvm22k2V4YOyK9
	 /sp2L3Vo9kUb6bmryTdaOpQz6othoDpXsFaMFIBsGNtrDy9W/YGb1+HNyZ4i2IruDbk4P
	 AcGQ3+8KhKNGCH7+vo0WhVrY7CotKe5XohH9MB0bv0xgzONqPhlxQio+oX6XpgwbI7jlT
	 Y2r5HtNcB9j57Aoyud/n9NHvqVk+VbDqO3hXRqzJPvMzwedr7WNlJXzpo16quCxw6Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440762;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=PUBzQEblvYhBXAqy2ZmFpuKHuUd6GV8gt+kO9Pbop2M=;
	b=sI+i8/bvu7C0/FC9Fts+2Bj5Ih4mUurXWRB4J5YRfkWK1podOwDacDLt4wL22Qae+wNK
	 m2CoEQey7J6Lhz76IZlPsx/WyFUXIQJcblGMcItKXxdNXqaxSeIIeLrng4iE6teqWzXqQ
	 O8KXFnm9tHhySg/J6smnniWtXzTUCQ7ZmU93ToziE/06/qLQwbh71xHDA9IkSVb1kuzZn
	 qdH4vzC1TxVEYtRwAkTjJ2SgbAPJhwDGv965AQycj6r9I3WtH3ZGexWU1jNI8GmSmwP46
	 JALk8A+bg0VMuwcDYbeor6+Bk+/cNsB+b2OyaLy+8Ui6s7ZxoAABDSZiT0SlqaPFnwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9oeF7u3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB060606A32E;
	Wed, 16 Dec 2026 17:06:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9oeF7u3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 798181F01562;
	Wed, 16 Dec 2026 17:05:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440762;
	bh=PUBzQEblvYhBXAqy2ZmFpuKHuUd6GV8gt+kO9Pbop2M=;
	h=From:To:Cc:Subject:Date;
	b=X9oeF7u3cDrhWjSHJv6LwyVr6Lqzqqyf7IYU6msrzx61CBAQbXj4JuTleXjqPdYoI
	 vCj26kphVbRim539+n9E2KURHPO2Kpkj1tHy6K7nagsNZ0ttlHPCqBPxjGHM4Ial5/
	 vw2o4O+REtn1XEgrK1O1WzmcsHqdjBEGpqGRlyAkq/UFc1H3Qqp7Lyyvugn8iqNQDs
	 v7MN9j9mh3SoDJLp4dCb3e2udrNIAVWxs0sRzvzGieISRCBhc/ihzka3VqclwvzNz2
	 nkW3WIiB/Kr/u20NEmhCImu/nVdiSppgUWnHNtBU704J5USMPSJZtSa6/nW0Zv78l6
	 mFR+FzyWZtn8Q==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Adrian Fluturel <fluturel.adrian@gmail.com>,
	Andy Shevchenko <andy@kernel.org>,
	Archana Patni <archana.patni@intel.com>,
	Carlos Song <carlos.song@nxp.com>,
	David Lechner <dlechner@baylibre.com>,
	Frank Li <Frank.Li@nxp.com>,
	Jiri Kosina <jikos@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-input@vger.kernel.org,
	Sanjay Chitroda <sanjayembeddedse@gmail.com>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Ye Xiang <xiang.ye@intel.com>
Subject: [PATCH v3 0/3] iio: Fix I3C DMA buffer alignment and HID sensor sample length checks
Date: Wed, 16 Dec 2026 17:05:33 +0000
Message-ID: <20261216170556.2647145-1-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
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

These issues were reported by Sashiko.

This v3 updates the three remaining patches from IIO batch 2 following
review feedback from Andy Shevchenko and Acked-by tags from Srinivas
Pandruvada.

v2 => v3:
 - Rebase onto latest linux-next
 - mmc5633 (patch 1): use guard(mutex) scoped to case IIO_CHAN_INFO_RAW
   per Andy Shevchenko
 - hid-sensor-gyro-3d (patch 2): fold Acked-by from Srinivas Pandruvada
 - hid-sensor-press (patch 3): add missing Fixes tag for the timestamp
   channel commit and fold Acked-by from Srinivas Pandruvada

v1 => v2:
 - Rebase onto latest linux-next
 - Drop already-applied patches (hx9023s, ad74413r, mcp4821, mcp3911),
   confirmed false positive (kxcjk-1013), and patches awaiting driver
   owners (scmi, hid-sensor-rotation, hid-sensor-accel-3d)
 - mmc5633: place __aligned(IIO_DMA_MINALIGN) only on the first DMA
   buffer at the end of struct mmc5633_data per Nuno Sa
 - hid-sensor-gyro-3d, hid-sensor-press: handle 4-byte samples via an
   explicit case 4: with default: return -EINVAL, and require
   raw_len == sizeof(s64) for timestamps per Jonathan Cameron
 - hid-sensor-gyro-3d: add Fixes tag for the timestamp channel commit

Cc: "Nuno Sá" <nuno.sa@analog.com>
Cc: Adrian Fluturel <fluturel.adrian@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>
Cc: Archana Patni <archana.patni@intel.com>
Cc: Carlos Song <carlos.song@nxp.com>
Cc: David Lechner <dlechner@baylibre.com>
Cc: Frank Li <Frank.Li@nxp.com>
Cc: Jiri Kosina <jikos@kernel.org>
Cc: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org
Cc: linux-input@vger.kernel.org
Cc: Sanjay Chitroda <sanjayembeddedse@gmail.com>
Cc: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: Ye Xiang <xiang.ye@intel.com>

Lee Jones (3):
  iio: magnetometer: mmc5633: Use DMA-safe buffers for I3C transfers
  iio: gyro: hid-sensor-gyro-3d: Validate raw_len before reading samples
  iio: pressure: hid-sensor-press: Validate raw_len before reading
    samples

 drivers/iio/gyro/hid-sensor-gyro-3d.c   | 29 ++++++++++++++---
 drivers/iio/magnetometer/mmc5633.c      | 42 ++++++++++++++-----------
 drivers/iio/pressure/hid-sensor-press.c | 20 ++++++++++--
 3 files changed, 66 insertions(+), 25 deletions(-)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

