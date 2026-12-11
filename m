Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003042;
	b=DXj8wNWRgRHaxEjXAqliaXHFsdShhBVeCysH9zH69WveBvT8vHOxtAhzI+zoidGC0ydi
	 16BgD+DCm3K3nO+ZAda2AdLR/9kp8HtBrM72/iLEwDMDRzGHS0BNqR5ZMFKuvvruqdrI1
	 Xh7TSgy1+beP053zIJSDgKzJC4nBWNu45w+mjhYRVa7MS7H40wNBf++gqpJpn8njwM2OB
	 cpp0u3nsp6YhI5RB2Caz2J60mjS2M8J3rD+Qf8IC4fe+OLrRURr27npiLDZNVqVG5UcnO
	 XRxorSNPDJZ13V1Q45C2BhWUFWww0q2Be0TaHDv4IkKs22S+EsGdG6dySHqydWK+iKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003042;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RVfg49Kj9kFU6ECPq5AzuHIi9TFnZdcq2zB1lxBbDL0=;
	b=QYqiuZeBtFor1hnh6O8X2AQLuneCbIUaDx9Rh8ZXzbJFDZw3RT2JbXjOsWMNgK/P0KBs
	 /uVawm0Vk4CMA2Wcbh7jXkvPLavYNMezhDzBrJRM6zlbccn+4Uc/d/NKYFc5PSwZ1xjwU
	 5aswhEyzFZt/Lkj8HBlasFnOaZJlT/GVB61337jwpxahzXOOGX2S5Tr6xIHWHa87HLXv6
	 B96sKtWZ+aThw50pF1n/Fr5cstQfMWot3MYaK8msQmA3Rs6Fp6hRCshEceTSiIQXtuEGz
	 gxVKJQjHTXdc+OmI3s4vA4mnuyJBC6wv65vr8y0TFnGqJqnGjc6dTJFdMOsUMYSw6Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="G0kO8/6o";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B84B606A31A;
	Fri, 11 Dec 2026 15:30:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G0kO8/6o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E996C1F01564;
	Fri, 11 Dec 2026 15:30:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003042;
	bh=RVfg49Kj9kFU6ECPq5AzuHIi9TFnZdcq2zB1lxBbDL0=;
	h=From:To:Cc:Subject:Date;
	b=G0kO8/6oD1KFj6YOFJqr3yozJ0MYCiZiOdARW8QDTtnkehdNTrGYM6FWBj99UsEDH
	 pGT8yjmcCeUXoAJnij4Z2HsQD373ietvethiMvkmBRT9gasFnoQ7X/WqMQ8f3PnQqt
	 j+q1oU5CV6RczifM4Y7h3aZExh4sGsvONpOzXTQDNnQYhqTAsRfy9MRyHc0QakLl2d
	 02JEFSMpAUS8m0vDN80fPIyiiaThyzBLAchqCXYQ8XVB+z+m1L65EyHDFy2C1wNkyl
	 EEDkxrVN3ragEkZxYTuZ9lBvCFjD+IkzCq273G1PsCBfM3zh8n4zxnODJbKn8Fej9e
	 SVMM1jfg+3Euw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	Adrian Fluturel <fluturel.adrian@gmail.com>,
	Andy Shevchenko <andy@kernel.org>,
	Anshul Dalal <anshulusr@gmail.com>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	Archana Patni <archana.patni@intel.com>,
	Carlos Song <carlos.song@nxp.com>,
	Cosmin Tanislav <cosmin.tanislav@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Frank Li <Frank.Li@nxp.com>,
	Jiri Kosina <jikos@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Jyoti Bhayana <jbhayana@google.com>,
	Kent Gustavsson <kent@minoris.se>,
	Linus Walleij <linusw@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux@analog.com,
	Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Marcus Folkesson <marcus.folkesson@gmail.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Nikhil Gautam <nikhilgtr@gmail.com>,
	Sanjay Chitroda <sanjayembeddedse@gmail.com>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Yasin Lee <yasin.lee.x@gmail.com>
Subject: [PATCH 00/12] iio: Fix firmware, DMA, and HID sensor bounds issues (batch 2)
Date: Fri, 11 Dec 2026 15:29:14 +0000
Message-ID: <20261211153035.4095032-1-lee@kernel.org>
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

This second IIO batch fixes twelve firmware-parsing, DMA-buffer,
HID sensor bounds, and driver lifecycle bugs across IIO drivers.

Cc: "Nuno Sá" <nuno.sa@analog.com>
Cc: "Uwe Kleine-König (The Capable Hub)" <u.kleine-koenig@baylibre.com>
Cc: Adrian Fluturel <fluturel.adrian@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>
Cc: Anshul Dalal <anshulusr@gmail.com>
Cc: Antoniu Miclaus <antoniu.miclaus@analog.com>
Cc: Archana Patni <archana.patni@intel.com>
Cc: Carlos Song <carlos.song@nxp.com>
Cc: Cosmin Tanislav <cosmin.tanislav@analog.com>
Cc: David Lechner <dlechner@baylibre.com>
Cc: Frank Li <Frank.Li@nxp.com>
Cc: Jiri Kosina <jikos@kernel.org>
Cc: Jonathan Cameron <jic23@kernel.org>
Cc: Jyoti Bhayana <jbhayana@google.com>
Cc: Kent Gustavsson <kent@minoris.se>
Cc: Linus Walleij <linusw@kernel.org>
Cc: linux-iio@vger.kernel.org
Cc: linux-input@vger.kernel.org
Cc: linux@analog.com
Cc: Marcelo Schmitt <marcelo.schmitt@analog.com>
Cc: Marcus Folkesson <marcus.folkesson@gmail.com>
Cc: Michael Hennerich <Michael.Hennerich@analog.com>
Cc: Nikhil Gautam <nikhilgtr@gmail.com>
Cc: Sanjay Chitroda <sanjayembeddedse@gmail.com>
Cc: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: Yasin Lee <yasin.lee.x@gmail.com>

Lee Jones (12):
  iio: proximity: hx9023s: Validate firmware size and register count
    bounds
  iio: proximity: hx9023s: Wait for async firmware callback on probe
    failure or remove
  iio: scmi: Prevent division by zero in ODR frequency conversions
  iio: addac: ad74413r: Reject sub-ohm shunt resistor values that
    truncate to zero
  iio: accel: kxcjk-1013: Request IRQ after trigger setup and free
    before teardown
  iio: magnetometer: mmc5633: Use DMA-safe buffers for I3C transfers
  iio: dac: mcp4821: Use spi_write_then_read() for DMA-safe SPI writes
  iio: adc: mcp3911: Use spi_write_then_read() for DMA-safe SPI writes
  iio: orientation: hid-sensor-rotation: Validate raw_len before reading
    samples
  iio: accel: hid-sensor-accel-3d: Validate raw_len before reading
    samples
  iio: gyro: hid-sensor-gyro-3d: Validate raw_len before reading samples
  iio: pressure: hid-sensor-press: Validate raw_len before reading
    samples

 drivers/iio/accel/hid-sensor-accel-3d.c       | 29 ++++++++++++---
 drivers/iio/accel/kxcjk-1013.c                | 26 ++++++++-----
 drivers/iio/adc/mcp3911.c                     |  2 +-
 drivers/iio/addac/ad74413r.c                  |  3 ++
 drivers/iio/common/scmi_sensors/scmi_iio.c    | 13 ++++++-
 drivers/iio/dac/mcp4821.c                     |  3 +-
 drivers/iio/gyro/hid-sensor-gyro-3d.c         | 29 ++++++++++++---
 drivers/iio/magnetometer/mmc5633.c            | 37 +++++++++++--------
 drivers/iio/orientation/hid-sensor-rotation.c |  8 +++-
 drivers/iio/pressure/hid-sensor-press.c       | 20 +++++++++-
 drivers/iio/proximity/hx9023s.c               | 29 +++++++++++++--
 11 files changed, 153 insertions(+), 46 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

