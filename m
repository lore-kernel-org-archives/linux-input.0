Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436443;
	b=hY8YUDL4dNfkhf8+g7eQIjgO5vxLOOuJvCe1bi67tCvC/kJ5ta94ge1eMPtO6yXqgF3S
	 MdD5FWApE2A+WgwKGpUvSQ4L6D2Dhy8I8WUoIieAEM1hlVlUI5tcpjlQyiiIkhrzAHVeK
	 he+wTzr+svPGOk+WsAigQCTLsEL7IwnF1knPEIi9mw6ZBa97fdSrSmo1AlFSxWmQL70cT
	 nOGPrAMH/+u2XgXpWNvnLxHEaSu59rtSJibZ5M5PZgoqV3fyA5gPjiyh4SL5w7SPBnIBY
	 mWUcU7ejWYg2VZPNYk3fSb8SveQwuRwQCc5h/Py8AKHhYH0M6gUAcIs5xfDpRRTTjOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cb6rV3h8e7BDogxCep4d0f5e+rL7fG1HUCWPQcqFwU4=;
	b=bjwIJMPo6cbc3b75G7w04uZxtgF3jbmtsgHQEgTodw9XGRMA3N2xLMX1t1QJLs9sO9jf
	 Cd6NNHd0xs3+zueVHyRfdvfjN7URflnhMMbGIP593WW8O4qb0eHrv945+A39tr9H/uQi4
	 bZ+5Vcf8ZmYCcXcuxnv//0l0NRlfjr+OptCKhkwcRB//iv3nCSioAizh5vra9L0CuZNo2
	 E1SnJcKaF0w0rbSbSuc+Q/6Qc+gNWJaXCYamfY/xNqMbfSk7lG4KMFoXnR9W7cEduh3fW
	 MCTuscIewhlfKOmiXA4/BUhHK9csiruCY7qTAWm1VaIuOJgjpEY8VXEYPrGrG8dlsTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i6iM1GrN;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC3C606A32E
	for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 15:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBC3C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i6iM1GrN
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b83df6b9baso1081467a91.3
        for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 07:54:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436442; x=1798041242; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cb6rV3h8e7BDogxCep4d0f5e+rL7fG1HUCWPQcqFwU4=;
        b=i6iM1GrNumIh4eZ1s+ZDf5/LIlYDDW7Ps3ngohaYzLM3zWbLnI8q9NfH6JocwkNzti
         /OQjNrjSHyiIjdLCCktfEskIOANKYlL3DIx8emeZtdd27pdTF+7m04HcV64r2En4ksb+
         GUjTye0mI4WMFcpXftuzGh1uVdSrqaOh5JyO5cA0yYoUvKI/7kblqtJDZpX6PhkR7i0B
         inBV2I04aAWN/iIN34tmRRfzS2+CtGg/uezrDgNAl0GGJbvFmREJDuKd9YWWIT9QFGV6
         R32EF2gV9YsF/8AusOLDVZumMvbvkSFLoeAJhWpJMy4aGe5a/lIbJgLYwC8T2n7fuppS
         pxtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436442; x=1798041242;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cb6rV3h8e7BDogxCep4d0f5e+rL7fG1HUCWPQcqFwU4=;
        b=NSHCCI5SP229fu7bLurHEvGdgB7nzlQYSQ0IHkToO+wCUttYXPLSw2zUXYb/hgjHjP
         Eqom2u7xKeiwBqCjGIk3wRYIdSaWwBFeBFMEdVekIErTBIEjmmSwU//2UskrLK+3YnDF
         VrxWfWWGNB7li1BCY2odSkZPe2a6rsigpiKq0+0LDBliEDtDx0T/570kLX4tLTeSY86v
         8sXWfqYow3FOeoZmERzq0ajJKqxQFIF6sIAs2Hjpig7/8kgAHUAM8lgCj6j9S0mei3KN
         E9EJTwYmOU3/zwQRLDcdhwBjll0E0aqcDiDfllht/7PzIE4z8nyhqQY+cR6irMxG4e8m
         rujQ==
X-Forwarded-Encrypted: i=1; AL+hErERwqzffk/NYPcEJODhVaMYvSXuYKCfnwpwg0PczOYS95cYchvX7Jh+Mn3XZl7pJgnCvCth6UOeuuFDYA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEn2SUteC9WGjrL+hh1T9fuF2mN56dc6emOpp4Ci+slxqTlfetM
	zK7E4AWLrbiUimjBQtSyU7W8mo0gJjkIyjgzIqqWRqWU+oj0wuarwsM/
X-Gm-Gg: AZFdTZdkYi36TrnzjgYwexxTx99rQzGi+hSHy/LiuNh6kVPsau7hS7vgtcxiA3UdUy6
	n+imVdJ9xaYrUgWf3bB9UjCC6iIDcPU8FqISNAhCSNuEA8dmL/Fu/k6sxbG/WUvVyb/eFBKmOtt
	1CQxEel5tXBR0ZG5Vygv8xLIsl9luX5c9Q1htzrJAqSQWA9ZS+9rUPh3Qu3bufnKDykToOYrRwb
	MJHSkvjOLh0y0ZAKaUyiSb5TuuoPhO1gu1RhShoR9nsLi2jZkDDaWDaQvh+AbjGrTMs7bVIIbKI
	JL6b+2CtD+JQMGXnRd4Cp0uRxitz74CONHFANBfoNccHOhcOngz/2C1WZFGtJTJt8pbmsJtnFCT
	LdDxoZGKJu222rL737yAqfOh1ZT7EjxTs5UsNjZy93S6tgOu7M41k/34ZQSKGcyUuryMGtfAXXr
	cjzuJyTS8UgFpMAP2qC4WmHb1McA3CO2yEeboGCTxWlqkGntk09A14Y+A3j+PjounZ69GX8gOrc
	P42Ss5yES/PnsP66eB1n+2Fqc5Lj+2cUgr/3xRp7rge+k+5WAuoTYsGHuCbwObeGpT+G7woY/9i
	TWUj+92hytdT7zRUqSmM6fxerbQ5br6/02LkoX6M4vjrrC5pAEWk9yd7eFP22gAISznLWHusvko
	=
X-Received: by 2002:a17:90b:390c:b0:3ab:e588:c275 with SMTP id 98e67ed59e1d1-3b94c8e5f07mr2151944a91.20.1797436441918;
        Wed, 16 Dec 2026 07:54:01 -0800 (PST)
Received: from surface-pro-9.tail7acbcf.ts.net ([2001:e60:8568:9b67:2548:14fc:875e:a2c4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da589ae3sm3258735a12.0.2026.12.16.07.53.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:54:01 -0800 (PST)
From: Joonhoe Kim <26rote@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Hans de Goede <hansg@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] iio: hid-sensor-trigger: Power active sensors back up after resume
Date: Thu, 17 Dec 2026 00:53:55 +0900
Message-ID: <20261216155355.10149-1-26rote@gmail.com>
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
Content-Transfer-Encoding: 8bit

When the last user of a sensor goes away, runtime PM keeps the sensor on
for the 3 s autosuspend delay. If the system suspends within that time,
hid_sensor_suspend() powers the sensor off, but its runtime PM status
stays active. On resume hid_sensor_set_power_work() does not power it
up, because user_requested_state is 0. The next user finds the device
already active, so the runtime resume callback is not called and the
sensor stays off: raw reads time out and return 0, and an enabled buffer
gets no samples. This lasts until the sensor is left alone for long
enough to autosuspend.

A desktop that releases the accelerometer when it turns the display off
for suspend, and claims it again after resume, loses automatic screen
rotation this way. A program that polls a raw value every two seconds is
affected too: it reads 0 after resume for as long as it keeps polling.

Decide by the runtime PM status instead, and hold a reference so that
the sensor cannot autosuspend while it is being powered up. If it has no
user after resume, autosuspend powers it off again. Sensors that were
never used are still not touched, as their status is suspended.

user_requested_state has no other use, remove it.

Fixes: ad7532cefd11 ("iio: hid-sensor-trigger: Don't touch sensors unless user space requests")
Cc: stable@vger.kernel.org
Signed-off-by: Joonhoe Kim <26rote@gmail.com>
---
Tested on a Surface Pro 9 with next-20261215. Raw reads of the
accelerometer work right after resume when its last user left just before
the suspend, when it was polled across the suspend, and when it was in
use. Without a user after resume it is powered off again, and sensors
that were never used get no power-on request.

Commit 6f92253024d9 ("iio: hid-sensor-trigger: Fix sometimes not powering
up the sensor after resume") fixed the same symptom for a sensor that was
in use, but counted as unused. Here the count is right: there is no user
at the time of the resume, only an active device.

An open report about the accelerometer of the Surface Go and the Surface
Pro 6 and 8 looks like this bug [1]: no automatic rotation after resume,
but on the Surface Go it keeps working if monitor-sensor is left running,
that is, if the sensor always has a user. I have not confirmed it on the
reporter's machine.

[1] https://github.com/linux-surface/linux-surface/issues/1681

Claude Code helped find the problem and write the patch
and the changelog.

 .../iio/common/hid-sensors/hid-sensor-trigger.c    | 14 ++++++++------
 include/linux/hid-sensor-hub.h                     |  1 -
 2 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/iio/common/hid-sensors/hid-sensor-trigger.c b/drivers/iio/common/hid-sensors/hid-sensor-trigger.c
index 4709f74381a7..bfd61c8c53b3 100644
--- a/drivers/iio/common/hid-sensors/hid-sensor-trigger.c
+++ b/drivers/iio/common/hid-sensors/hid-sensor-trigger.c
@@ -187,18 +187,14 @@ int hid_sensor_power_state(struct hid_sensor_common *st, bool state)
 	if (atomic_add_unless(&st->runtime_pm_enable, 1, 1))
 		pm_runtime_enable(&st->pdev->dev);
 
-	if (state) {
-		atomic_inc(&st->user_requested_state);
+	if (state)
 		return pm_runtime_resume_and_get(&st->pdev->dev);
-	}
 
-	atomic_dec(&st->user_requested_state);
 	pm_runtime_use_autosuspend(&st->pdev->dev);
 	pm_runtime_put_autosuspend(&st->pdev->dev);
 
 	return 0;
 #else
-	atomic_set(&st->user_requested_state, state);
 	return _hid_sensor_power_state(st, state);
 #endif
 }
@@ -225,8 +221,14 @@ static void hid_sensor_set_power_work(struct work_struct *work)
 	if (attrb->latency_ms > 0)
 		hid_sensor_set_report_latency(attrb, attrb->latency_ms);
 
-	if (atomic_read(&attrb->user_requested_state))
+	/*
+	 * System suspend powers the sensor off without changing its runtime PM
+	 * status, so a sensor without users can still be active here.
+	 */
+	if (pm_runtime_get_if_active(&attrb->pdev->dev) > 0) {
 		_hid_sensor_power_state(attrb, true);
+		pm_runtime_put_autosuspend(&attrb->pdev->dev);
+	}
 }
 
 static int buffer_postenable(struct iio_dev *indio_dev)
diff --git a/include/linux/hid-sensor-hub.h b/include/linux/hid-sensor-hub.h
index aa4ff9a95d86..0506e20a9e30 100644
--- a/include/linux/hid-sensor-hub.h
+++ b/include/linux/hid-sensor-hub.h
@@ -272,7 +272,6 @@ struct hid_sensor_common {
 	struct platform_device *pdev;
 	unsigned usage_id;
 	atomic_t data_ready;
-	atomic_t user_requested_state;
 	atomic_t runtime_pm_enable;
 	int poll_interval;
 	int raw_hystersis;
-- 
2.56.1

