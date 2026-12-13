Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177426;
	b=2buCSwqx2MjWQmbv5+eDwCtWaycgBioXpYv9nGucnjn71avGNYaO2Wg1APHrvCug5sEn
	 rk+PmC2A98ZRdHeiiS4ChuPbqIjdCeuDmLa1IQqxiMtMuZAEQ9DRm0+3roBstxkE57BdG
	 yFbFxNTvLChPjla9nsfrP6a3AUUCDd9Jnvn2BwL3F6CfPYH390ZRWEkWO/sxkKgNCQLud
	 fZ2jFo9x7JGqA520LYkTMKO6AyG5sRIPifcepL/orPaTmBdPAOfem7s75djkBYujRIFwt
	 dhLfIgINfZuSfeI8RUJhsaIEv2DDusk5s6uBf/gfgc7RsSWzfVJ7LHOsTa2wnQl9mCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177426;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=X8Pbv7l/pd6jqyVm6aqGOlzz1ja3J71TGPSn771Ih44=;
	b=xDkKh342/Co79cwROgVzl+m2DfipcQKqFjfi2mtU93bDrv92BM0+IoVNBE7DxZ27bx60
	 KoSqheebjAq6p1yM53gVg+jxklmR3c3dTUYS7NEB0oHWtw5WR0r9+h+0Q9EfMyU6OCsOX
	 DhXRaCPuc99ffpHLXTdTkG6WIOS80vU4/mg4EKMWbfe0cyCfHrqIn8PSPkUvCPDksN9Oz
	 paCGInVmTj4Ewq8Bg5/r/yZCi02Zwnz1Dox+5jiR+dmVDQh5n5yHtBu+Kg0Y4CBIVKM+i
	 ZTBBfPQ6qcDcVmW3IUD3UF1WUcXc6KkChQXCnaEsvtwKxQNtNHouqV4hblxeTVu4d2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F54Dst6o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16D8F606A31D;
	Sun, 13 Dec 2026 15:57:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F54Dst6o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24B6F1F00936;
	Sun, 13 Dec 2026 15:57:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797177425;
	bh=X8Pbv7l/pd6jqyVm6aqGOlzz1ja3J71TGPSn771Ih44=;
	h=From:To:Cc:Subject:Date;
	b=F54Dst6obt99ion+XnN/6EAfzMyXc50YobJSRv99bDWskQ+jC/ZDz22Hxf9B3Yovj
	 RURcMxLprduMQjzXAjmluu8wz2Hj4G9Uq9MXhPAbyOJvMBcTiCz4DsNrOM/UvvLyeb
	 PkRTo9eYkklVKIKk28gVmvC3OjhBvm1mjI5zqY++bXpyee1qHDKS2B/+ffY+nI85jp
	 9zVBHYQ2S0MS219RyA6Wkp74Rb4vOL3YN+Aub38dhbRXZgB+d/Ifrb+CR8EaH0U7fV
	 xUDq00LXTfUJxRYt/0pbZr87/pLUJqXyV6/5lMmHKknzu4iqrLmkxsTZEGcM3TW1CX
	 8OkbYBd2GDH1A==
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
Subject: [PATCH v2 0/3] iio: Fix I3C DMA buffer alignment and HID sensor sample length checks
Date: Sun, 13 Dec 2026 15:56:32 +0000
Message-ID: <20261213155700.3055130-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

This follow-up v2 series covers the three remaining patches from the
earlier 12-patch IIO batch (batch 2) that required changes after review:
DMA-safe I3C transfer buffers in mmc5633, and HID sensor raw_len
validation in hid-sensor-gyro-3d and hid-sensor-press.  Patches 1, 2, 4,
7, and 8 have already been applied, patch 5 (kxcjk-1013) has been
dropped as a confirmed false positive, and patches 3, 9, and 10 await
driver-owner feedback.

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

 drivers/iio/gyro/hid-sensor-gyro-3d.c   | 29 +++++++++++++++----
 drivers/iio/magnetometer/mmc5633.c      | 38 ++++++++++++++-----------
 drivers/iio/pressure/hid-sensor-press.c | 20 +++++++++++--
 3 files changed, 64 insertions(+), 23 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

