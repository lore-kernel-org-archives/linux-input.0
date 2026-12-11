Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003113;
	b=zCoJ0/4C711JhQIWSdKttqVYKjpi6nO4oNpSY+is1pni2tUcJT9NW0WM4poPWc2jsYiG
	 VYANLPgefiTghI6gI4K4YIaYjuvDkfhkfOnqPeMyn4zkXyi99uPDbjs4vTH0nFZ5H0K55
	 gHFpe2dXc2JgZLWyErjqcfH+h8oag1Y9PILcZlDjDqpw5/ASI3M6vNCvlSIPhSgBjt0X0
	 Zc5+vTcot/gz9KDjyIL1RPdgNZncGRYbHC7slP+ZAXN0j3BcqMFLHToY/sQHEnxItqj/W
	 C2Qp09fSMs7KoC5Xr3oXfNRzVoIu9PClPd0kj093AGeJcLbCQzsaGtAeEslIRQM3KAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003113;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mfH/Kmb/Y0n6HRhs/Auinun6IRlh5wDqagUZvLxd6M0=;
	b=Oev18wtE+dKfqm9QeFO56H01qSbS9fSA6+NqJrKFkY8fr+6SjVrWSfu8LkZYzxRXa9VK
	 nOktIplHvkGmdzr/AMtrXp3Icexa4sa7dBiTPoxyGzUPb4UirbEeUgsQFWH91h+D9Nov7
	 daM4S62GbgO+OjGwSf7ygNYoU3xVwJSj/G8aJ/Feq3TW979Bzfy4HU7OZh/0y2uH6jJO+
	 yPDSmAMAw6yas6xj9defGU4xn8IythEqMA3jHQEPQghfWw5ZreraPn4fcGsE4pHdSxO7I
	 uOQvenZ1W3bZydoj+rxsOvpSYAyiay/1rGj8h3EsaFdp2Mz8vryYfpRexfZjArpYXSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BPlZwIxX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FBE2606A325;
	Fri, 11 Dec 2026 15:31:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BPlZwIxX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 117271F01564;
	Fri, 11 Dec 2026 15:31:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003112;
	bh=mfH/Kmb/Y0n6HRhs/Auinun6IRlh5wDqagUZvLxd6M0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BPlZwIxXI22qdK/zgDojG8EzW3szs9Rvz79F67u/42qVPQPFk3+RQUAdSUVR4BVzB
	 KleXnkbFmp4mzpSUqG/59S7G+ODm/bAjJAJ0wLwAXmMJa2FPgS6Eun8JkesJaMpWuM
	 ATdABMLsAKZHS0zvuEa43ohd2cf91YrFCgRk0k1uc5VvaUhKp4CzxYNAk2t/L9nk+d
	 EhDYh9lHAVngzmSEvLbHoteobPJAfXDyakWsi8T87LpDjB56OKHsl5FTHwtFx1Qbmy
	 iW3bHrU/zEGtvOhYJZbv/lx2xKJtJ0ph7VJvx7RBqddpW2A2Y+6u5lvmV4C8bDRxsR
	 eWzs4pBuy1w6w==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jiri Kosina <jikos@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 09/12] iio: orientation: hid-sensor-rotation: Validate raw_len before reading samples
Date: Fri, 11 Dec 2026 15:29:23 +0000
Message-ID: <20261211153035.4095032-10-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211153035.4095032-1-lee@kernel.org>
References: <20261211153035.4095032-1-lee@kernel.org>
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

dev_rot_capture_sample() copies sizeof(rot_state->scan.sampled_vals)
bytes (16 bytes) whenever raw_len / 4 != sizeof(s16) and reads an s64
timestamp without checking raw_len.  Short HID reports cause
out-of-bounds reads from raw_data.

Require raw_len == 4 * sizeof(s16) for 16-bit quaternions,
raw_len >= sizeof(rot_state->scan.sampled_vals) for 32-bit quaternions,
and raw_len >= sizeof(s64) for timestamps.

Fixes: fc18dddc0625 ("iio: hid-sensors: Added device rotation support")
Closes: https://sashiko.dev/#/bug/linux-1a533bfe-fff9-45fc-9eb0-d59ed7931c9e
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/iio/orientation/hid-sensor-rotation.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/orientation/hid-sensor-rotation.c b/drivers/iio/orientation/hid-sensor-rotation.c
index 269ae2e6c095..594fcd7d6770 100644
--- a/drivers/iio/orientation/hid-sensor-rotation.c
+++ b/drivers/iio/orientation/hid-sensor-rotation.c
@@ -248,19 +248,23 @@ static int dev_rot_capture_sample(struct hid_sensor_hub_device *hsdev,
 	struct dev_rot_state *rot_state = iio_priv(indio_dev);
 
 	if (usage_id == HID_USAGE_SENSOR_ORIENT_QUATERNION) {
-		if (raw_len / 4 == sizeof(s16)) {
+		if (raw_len == 4 * sizeof(s16)) {
 			rot_state->scan.sampled_vals[0] = ((s16 *)raw_data)[0];
 			rot_state->scan.sampled_vals[1] = ((s16 *)raw_data)[1];
 			rot_state->scan.sampled_vals[2] = ((s16 *)raw_data)[2];
 			rot_state->scan.sampled_vals[3] = ((s16 *)raw_data)[3];
-		} else {
+		} else if (raw_len >= sizeof(rot_state->scan.sampled_vals)) {
 			memcpy(&rot_state->scan.sampled_vals, raw_data,
 			       sizeof(rot_state->scan.sampled_vals));
+		} else {
+			return -EINVAL;
 		}
 
 		dev_dbg(&indio_dev->dev, "Recd Quat len:%zu::%zu\n", raw_len,
 			sizeof(rot_state->scan.sampled_vals));
 	} else if (usage_id == HID_USAGE_SENSOR_TIME_TIMESTAMP) {
+		if (raw_len < sizeof(s64))
+			return -EINVAL;
 		rot_state->timestamp = hid_sensor_convert_timestamp(&rot_state->common_attributes,
 								    *(s64 *)raw_data);
 	}
-- 
2.56.1.987.g2ec0ab4260-goog

