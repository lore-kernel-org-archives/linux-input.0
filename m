Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932522;
	b=K3Sxl3iXYwnuQKb2RQEy7aal4QkEBcNPWGkEtA991Z02YaV/bVQR1YoZeEOUM5oHgSYe
	 C6neMFXl2m0TgEKvN3+p0/2Az0xOLnmIaVj0xOk2epsuPyfi/cWDayRl6JpsICVp0FoBY
	 AKTvtt7O35QF89Djbg+BsB130199/tibbJ0ZS/xO5hhPosDAQMQ0AgX4XWgq4y9uKnomP
	 SHI/LqNdIztEMGgRUBacqGPxnWbYboED7k6dOCsQdxBi93hkbMBvxMg6lxw7xXu9+bS/X
	 EUez5JXAwtxTTER2LUawvgG0KE2T/JA2h7GXoWhHxQbx92vUCjIBH8VQlEXDAFvoNFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=XfVfINuLPTgN+g6UI3Vx8vwM4pjZ0HxVZCazNlfTqng=;
	b=KjVQBw0oxi386/GGz8YAiWo5sGz+cdskebhFX9C10eFfszPD796OYqdIlfd4T2WsNW1z
	 mJ90Ty5HWvfxJ6+erHLPgGDemsKQspWuB5brKuKtHrWHSsv2rkl4r0OSMCPMdefmmDB3H
	 siMm0gna0kMUKWcWWh/ylkoi9Ke8qjwZ8Ob6eefSX5itvQUDa0qS9eauwAEymfokVzOjs
	 g+AkNIPMOhy/H6rh8G6UP6wfRe3OBRvuYCf5L9YDgPKT73JDB4ffNpQeD7hj+mAdyenQq
	 /6z2vhB+Yz9jFCUfiJwk0d1UuzQ+cT9QuBVDNvkYRq6TTIJcA2zZ5PWiAO/2jJVi/eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gcFqQGml;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 294A5606A336
	for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 09:42:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 294A5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gcFqQGml
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so5163995e9.3
        for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 01:42:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797932519; x=1798537319; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XfVfINuLPTgN+g6UI3Vx8vwM4pjZ0HxVZCazNlfTqng=;
        b=gcFqQGmlqN6SMUjj5CUV4tCzbYL/hqklkBo1gSdCBAaZoBc0/bPrGDqCW+XK2xKsrG
         bZRkvtfpmhFFD57IaLA5iF+U6/zgqSU18FCbvkL2eNhF7dVTnqybN2Dez8abc5lYoykN
         lgW3YdHwe7NYD2jcUQaCy3NZLwA3dohLoKLmaXtnm1xn8Monbg/lTdUOLmFFVcWqrrvM
         wT2pVWrj79OSF62VUfTnl9wLf/o9Z5EnnUEZvtQVBqVgl6v6Lbl3Gi61O4FIx50P3LqY
         I3NZTQPCGxySOrmqk7Sq6k3MLvNrGrx7//ZXJ9bpgD/8QNSG715GYXHMwASeiDSSJ0qs
         J9QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797932519; x=1798537319;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XfVfINuLPTgN+g6UI3Vx8vwM4pjZ0HxVZCazNlfTqng=;
        b=arbb0B5XUeLxr//N7jhwMOvucX+LduiVU5jLq1TwCw4hqxgTK1s3PgkPLCbv26ZVYk
         6e4pKqiRkFUYN5CwthgWqMQxvXsv+JpczABeNKPIOwxmIvgrcrPNJRAafQwZykqV7mg3
         tfkliQERzariBl0MvnsPUnIW+iL4Njeap4uIi1tOEh2LLMnySb1wt87XkAHaZytfAAQV
         aFcK6O8fmXzgkiUy4tzBeOumfIYC8MtH9TB5lBoGrEg+wlzYt1umpMhTZvs2pE32foWl
         JZYDEZn6sn4+U4GLVNT5uGTgsFjLQThKKAHRGhMOK2zgWjJwVdqdCrLRKGm3beg90dYY
         peqg==
X-Forwarded-Encrypted: i=1; AL+hErEXRVQvBveG6ejDzNe8zivN56a68eDkbtMiAJok3uW4IhcuLhqmFweyE6P5CSdySVTWjHf0PtxqOK3Iig==@vger.kernel.org
X-Gm-Message-State: AB4q+uFaDMuyK0DU2aEtOzayhF+kA7LjXrgSHJxVO78FfMABbCd5ekQ2
	OUeXFDIURWjpzh8BSHO6V/GzBeypPz1gFn7ePggzGRAHfGToWYqg+AIG
X-Gm-Gg: AZFdTZcL9r/Vtl47mSKJ/vS4doDvKZ281TC+eHyIRI4rJ1ESLTyXbYUFydEq4FvGqlq
	W8X+XsV9MOxs/X4Lmy9ebtryoBHSEM/lg/TU5JxjWSFs7uIL7UFUDXzejlnUaecAVtUaqorT7gE
	Xgb4gEDmW/XzgSEb0/PLrL+ANygygy0vkJG1epUfDDa38Z8D87pTBHMpWu+a3eC8vwIsG0J+Ru1
	WHOOfSanOllU3eGEnwOJoVuyJdItCxgvFhZL/P1eyOa4FCi1PTVkUDhhhXMmTkcI1HUTVjL5ZLe
	LLq92h9NgbIXKBvMRG2HAudu1B/S4CzAknTDoCYvq4QrLFLVPaIJ01Uba0TNe5ZPZWprC4oAxNb
	KghyexdALytT95ybQVHm9Bh7Icfd4nn/rpkBnamWZ6GSFqfJ4btintljpbpS8/RUDtVAElRWLZS
	Hduh7C3WGmNtNhQhRyxdTzMFuZo2yDnF7O2gTqFoeyN0sJzYyCPTcsU9gcnHamZVwf3MhsUaPKg
	0N4MLkfF96S+Q9TPGyhN1mhOicXfllx7odtz00DwJ3zaOX4tcNE7+p0nw1SPNOzSFP4aj/va2j6
	5PQfSLei9MFlJycmbAko2zAPknELVC2R+rvSM5QPRBoKDE7X7BXvy+R4NHk6KFU=
X-Received: by 2002:a05:600c:a46:b0:4bd:d23e:5ada with SMTP id 5b1f17b1804b1-4bdd2aab0c8mr17946615e9.22.1797932519486;
        Tue, 22 Dec 2026 01:41:59 -0800 (PST)
Received: from mbp16 ([79.112.76.191])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm256601495e9.14.2026.12.22.01.41.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:41:59 -0800 (PST)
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
Subject: [PATCH 2/3] iio: hid-sensors: Apply the unit exponent to the report interval
Date: Tue, 22 Dec 2026 10:41:22 +0100
Message-ID: <20261222094123.30757-3-igallaecus@gmail.com>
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

HID sensors can declare the report interval in seconds with a Unit
Exponent. HUTRR39b describes milliseconds that way, as seconds with an
exponent of -3. The code that handles seconds ignores the exponent, so it
would take an interval of 200 ms as 200 seconds.

This doesn't happen today because HID_USAGE_SENSOR_UNITS_SECOND has the
wrong value and never matches such a descriptor. Reading the sampling
frequency fails instead, and writing it sets the interval to 0. Handle the
exponent before fixing the constant.

The interval and the frequency are the inverse of each other, so use the
same calculation to read and write the sampling frequency. This replaces
simple_div(), which only kept one digit of the fraction. For example, an
interval of 300 ms is now 3.333333 Hz instead of 3.3 Hz.

When limiting the interval on power on, set it through the sampling
frequency, so that the exponent is taken into account there too.

An interval of 0 selects the default of the sensor. Until now it was also
written when the unit was not supported, or when the frequency was too
high to be expressed as an interval. Return an error in those cases. A
frequency of 0 still selects the default.

Link: https://usb.org/sites/default/files/hutrr39b_0.pdf#page=67
Signed-off-by: Ignacio Gallegos Sánchez <igallaecus@gmail.com>
---
 .../hid-sensors/hid-sensor-attributes.c       | 109 ++++++++++--------
 .../common/hid-sensors/hid-sensor-trigger.c   |  15 +--
 2 files changed, 68 insertions(+), 56 deletions(-)

diff --git a/drivers/iio/common/hid-sensors/hid-sensor-attributes.c b/drivers/iio/common/hid-sensors/hid-sensor-attributes.c
index cb77136..dea05ed 100644
--- a/drivers/iio/common/hid-sensors/hid-sensor-attributes.c
+++ b/drivers/iio/common/hid-sensors/hid-sensor-attributes.c
@@ -5,7 +5,7 @@
  */
 #include <linux/module.h>
 #include <linux/kernel.h>
-#include <linux/time.h>
+#include <linux/math64.h>
 #include <linux/units.h>
 
 #include <linux/hid-sensor-hub.h>
@@ -74,27 +74,6 @@ static const struct {
 	{HID_USAGE_SENSOR_HUMAN_ATTENTION, 0, 1, 0},
 };
 
-static void simple_div(int dividend, int divisor, int *whole, int *micro_frac)
-{
-	int rem;
-	int exp = 0;
-
-	*micro_frac = 0;
-	if (divisor == 0) {
-		*whole = 0;
-		return;
-	}
-	*whole = dividend/divisor;
-	rem = dividend % divisor;
-	if (rem) {
-		while (rem <= divisor) {
-			rem *= 10;
-			exp++;
-		}
-		*micro_frac = (rem / divisor) * int_pow(10, 6 - exp);
-	}
-}
-
 static void split_micro_fraction(unsigned int no, int exp, int *val1, int *val2)
 {
 	int divisor = int_pow(10, exp);
@@ -164,23 +143,58 @@ static u32 convert_to_vtf_format(int size, int exp, int val1, int val2)
 	return value;
 }
 
+/* Get the power of ten that converts the report interval to seconds. */
+static int hid_sensor_poll_exponent(struct hid_sensor_common *st, int *exp)
+{
+	if (st->poll.units == HID_USAGE_SENSOR_UNITS_MILLISECOND)
+		*exp = -3;
+	else if (st->poll.units == HID_USAGE_SENSOR_UNITS_SECOND)
+		*exp = st->poll.unit_expo;
+	else
+		return -EINVAL;
+
+	/* Range of the 4-bit Unit Exponent */
+	if (*exp < -8 || *exp > 7)
+		return -EINVAL;
+
+	return 0;
+}
+
+/*
+ * Convert a report interval to a frequency in uHz. As one is the inverse of
+ * the other, this also converts a frequency in uHz to a report interval.
+ */
+static u64 hid_sensor_invert_interval(u64 value, int exp)
+{
+	if (!value || exp > 6)
+		return 0;
+
+	return div64_u64(int_pow(10, 6 - exp), value);
+}
+
 s32 hid_sensor_read_poll_value(struct hid_sensor_common *st)
 {
 	s32 value = 0;
+	u64 msecs;
+	int exp;
 	int ret;
 
 	ret = sensor_hub_get_feature(st->hsdev,
 				     st->poll.report_id,
 				     st->poll.index, sizeof(value), &value);
 
-	if (ret < 0 || value < 0) {
+	if (ret < 0 || value < 0)
 		return -EINVAL;
-	} else {
-		if (st->poll.units == HID_USAGE_SENSOR_UNITS_SECOND)
-			value = value * 1000;
-	}
 
-	return value;
+	if (hid_sensor_poll_exponent(st, &exp))
+		return value;
+
+	if (exp >= -3)
+		msecs = value * int_pow(10, exp + 3);
+	else
+		msecs = DIV_ROUND_UP_ULL(value, int_pow(10, -3 - exp));
+
+	return min_t(u64, msecs, S32_MAX);
 }
 EXPORT_SYMBOL_NS(hid_sensor_read_poll_value, "IIO_HID_ATTRIBUTES");
 
@@ -188,25 +202,22 @@ int hid_sensor_read_samp_freq_value(struct hid_sensor_common *st,
 				    int *val1, int *val2)
 {
 	s32 value;
+	u32 rem;
+	int exp;
 	int ret;
 
 	ret = sensor_hub_get_feature(st->hsdev,
 				     st->poll.report_id,
 				     st->poll.index, sizeof(value), &value);
-	if (ret < 0 || value < 0) {
+	if (ret < 0 || value < 0 || hid_sensor_poll_exponent(st, &exp)) {
 		*val1 = *val2 = 0;
 		return -EINVAL;
-	} else {
-		if (st->poll.units == HID_USAGE_SENSOR_UNITS_MILLISECOND)
-			simple_div(1000, value, val1, val2);
-		else if (st->poll.units == HID_USAGE_SENSOR_UNITS_SECOND)
-			simple_div(1, value, val1, val2);
-		else {
-			*val1 = *val2 = 0;
-			return -EINVAL;
-		}
 	}
 
+	*val1 = div_u64_rem(hid_sensor_invert_interval(value, exp),
+			    HZ_PER_MHZ, &rem);
+	*val2 = rem;
+
 	return IIO_VAL_INT_PLUS_MICRO;
 }
 EXPORT_SYMBOL_NS(hid_sensor_read_samp_freq_value, "IIO_HID");
@@ -214,21 +225,25 @@ EXPORT_SYMBOL_NS(hid_sensor_read_samp_freq_value, "IIO_HID");
 int hid_sensor_write_samp_freq_value(struct hid_sensor_common *st,
 				     int val1, int val2)
 {
+	u64 freq, interval;
 	s32 value;
+	int exp;
 	int ret;
 
 	if (val1 < 0 || val2 < 0)
 		return -EINVAL;
 
-	value = val1 * HZ_PER_MHZ + val2;
-	if (value) {
-		if (st->poll.units == HID_USAGE_SENSOR_UNITS_MILLISECOND)
-			value = NSEC_PER_SEC / value;
-		else if (st->poll.units == HID_USAGE_SENSOR_UNITS_SECOND)
-			value = USEC_PER_SEC / value;
-		else
-			value = 0;
-	}
+	ret = hid_sensor_poll_exponent(st, &exp);
+	if (ret)
+		return ret;
+
+	freq = (u64)val1 * HZ_PER_MHZ + val2;
+	interval = hid_sensor_invert_interval(freq, exp);
+	/* An interval of 0 selects the default of the sensor */
+	if ((freq && !interval) || interval > S32_MAX)
+		return -EINVAL;
+
+	value = interval;
 	ret = sensor_hub_set_feature(st->hsdev, st->poll.report_id,
 				     st->poll.index, sizeof(value), &value);
 	if (ret < 0 || value < 0)
diff --git a/drivers/iio/common/hid-sensors/hid-sensor-trigger.c b/drivers/iio/common/hid-sensors/hid-sensor-trigger.c
index 33d38ea..75cdafe 100644
--- a/drivers/iio/common/hid-sensors/hid-sensor-trigger.c
+++ b/drivers/iio/common/hid-sensors/hid-sensor-trigger.c
@@ -7,6 +7,7 @@
 #include <linux/platform_device.h>
 #include <linux/module.h>
 #include <linux/delay.h>
+#include <linux/units.h>
 #include <linux/hid-sensor-hub.h>
 #include <linux/workqueue.h>
 #include <linux/iio/iio.h>
@@ -91,7 +92,7 @@ static const struct iio_dev_attr *hid_sensor_fifo_attributes[] = {
 
 static s32 hid_sensor_limit_poll_value(struct hid_sensor_common *st)
 {
-	s32 poll_value, value;
+	s32 poll_value;
 
 	poll_value = hid_sensor_read_poll_value(st);
 	if (poll_value < 0)
@@ -100,14 +101,9 @@ static s32 hid_sensor_limit_poll_value(struct hid_sensor_common *st)
 	if (poll_value <= HID_SENSOR_MAX_POLL_INTERVAL_MS)
 		return poll_value;
 
-	if (st->poll.units == HID_USAGE_SENSOR_UNITS_SECOND)
-		value = HID_SENSOR_MAX_POLL_INTERVAL_MS / MSEC_PER_SEC;
-	else
-		value = HID_SENSOR_MAX_POLL_INTERVAL_MS;
-
-	if (!sensor_hub_set_feature(st->hsdev, st->poll.report_id,
-				    st->poll.index, sizeof(value), &value))
-		st->poll_interval = value;
+	/* The maximum is over a second, so the frequency is below 1 Hz */
+	hid_sensor_write_samp_freq_value(st, 0, MSEC_PER_SEC * HZ_PER_MHZ /
+					 HID_SENSOR_MAX_POLL_INTERVAL_MS);
 
 	return HID_SENSOR_MAX_POLL_INTERVAL_MS;
 }
@@ -368,4 +364,5 @@ EXPORT_SYMBOL_NS(hid_sensor_pm_ops, "IIO_HID");
 MODULE_AUTHOR("Srinivas Pandruvada <srinivas.pandruvada@intel.com>");
 MODULE_DESCRIPTION("HID Sensor trigger processing");
 MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("IIO_HID");
 MODULE_IMPORT_NS("IIO_HID_ATTRIBUTES");
-- 
2.56.1

