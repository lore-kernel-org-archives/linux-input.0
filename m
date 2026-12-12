Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112980;
	b=4lXzHjIcJw5EPAUMYxpBMiZ0yE7Gg9qZLzByv8iEEdCaNAJKarYTPJOwqPCEQ5rovvuv
	 FqjPScUc29n/T6oLLPQGjH/GULSe0O5LTZpXoDRFUxgpGIUH9pwpFPn5N+83gbb7pDl0/
	 VuZ2aD/E6dYqzUF+/5yJQFUPsFSKHmIbOO9wZK1iyctYyhJl4dR3+RjkfnnbtXKJiTvgs
	 jQI6DcW+eEFKokGzze3snunLQ3KKs99kU9XI8Tv7d1MYxPmRDV7SBTWasPWmX+j2ISZUA
	 88n/SDdEMZKzrRIFGgouJJTW7WbDU6RQOX8Ht0oo+n2hcKLZF+hzGpvzQ5v2Ex4Yp+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Piw0p/ilb3PzocBnInxDYYD7ofSvxwoRzpq/apjK8ZM=;
	b=aSI/XGzc2Y/svapIwtCU11wJz7HvT/bDYEdCJop5BeqxAT9XOhIE2v9z4A45T9lXQgZD
	 SZya/JuYh3ZmYx8byp2fVWPVV1uNW6P4NrQLdtQBVcSAYl/HrXsUWa05XPdWADQqFlRyK
	 6NllMDGpWaNFKXuXuQJVRBhorNgubruXSx9CnzKpW5S76tS4vg/MHoPd0wlgM21JjTJI1
	 5lS9glSdd+rJqlPx+0DQl9b2G8BUh6jvf9jPyscViekFCAIkHeS1IFGW5TfJdZ1pIW5sl
	 aS72Bg1slm6y7o2KQ8pWBaftbsUZlRGlSG24poyULebNoDj3HVMrCTDH0LtWSgdvoCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vVrhs51z;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C5F2606A68A
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 22:03:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C5F2606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vVrhs51z
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1322553f8f.0
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 14:03:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112979; x=1797717779; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Piw0p/ilb3PzocBnInxDYYD7ofSvxwoRzpq/apjK8ZM=;
        b=vVrhs51z9XYPMO+KClJN++gll3Mrr/K/o1ZXFAACEypPUBECzynKCescBOn12IGvbb
         cMcap+mSQ3CqmVw2D9S1o+L4QGd471g4qsEmsDUOq7XZMvBOf4Ew6jQXFyEOzd3nHH+Q
         ruvTk+uUpR1+CC9FeltTz9zIs1uypaLeaj7FBfD8RdmeJgYlpk7U4bvnQZ1iAIltjzR6
         2m7ErBb6tXfk4DfLMNOZeewdSMPADFNt2Dw82v1feMZzIUPagJF/iO2dLzINDLuyxIqz
         9tY5sFm9EbRd/LcZuQcmdazTRaE3TQRFIDi8XXypl40Uh2eZ3Bv/CxWmXzvpew5d9I3y
         p0VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112979; x=1797717779;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Piw0p/ilb3PzocBnInxDYYD7ofSvxwoRzpq/apjK8ZM=;
        b=yoTEF/s2dzkc0mApHISQcVGDuWoDOrYaZuN1CvVWuvYe42A+TKnzZCCbfLb+J+Y1H1
         jbPgF/pp5R6lI6F/jjdXAPrxcBfAF+4iTegcEBJdYbYKyol28fiAxPYIYVD3DfuA/rV3
         L8AI8oswUDT73yb8uA0asQ0MO+maz+t8zSrnG9c+z4C7WlFVS2Mv/05zX8Jjx7Uv+H6N
         NLwGFGhyBGLv8FlNTMmRFjQHySSK3lANypy5Qrj9RGjrj/JSXh6IVhpkq4Mh/JQhAAYr
         fVe4vkqstaOKIWgFYv+mGruP8kn/rDQYXVzSD5TuTenh9kZyhWA8+Xa0lJmfar62s8Ff
         5gsg==
X-Forwarded-Encrypted: i=1; AL+hErHkKV2X8fgGjs1Le9eIVOypBWKZFwiUfyxGo1z2R2UmK9cmoxrXvrz8a2OSEMGaxfNMJxk+P7jSIqn6rg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF4oosOw3z4UAV2G++fGaE2wvZklSQTi3mtEpDwIRz1SeKg0j2P
	S6NAxlMLd39OiCnyp77KMckH4XgyiZyj2+LTpgK/Per9mED+u+MZryLo
X-Gm-Gg: AZFdTZcYbkzM7ZwcxkRhMlgDSUmvuZVKQikpRwJtYFtaqM6K4joWTALwZdJEACTiRFx
	1sC209YIQOexyTSOxQR5L1LDf0n/rkjSHBWhEFosMPTRG0LSo6SC79My4ZhKXzRsp+SvFmfi3+/
	geGMte6vuZOHmsWI/lE70/cDUErTs1n5C5kifMewVfvOCx64enQ1c4YBU4tQO9uYpwL8Q9Fb1aD
	e5UbTV36uPId9IUA5GeUJcbLRL+GgiQDQUSad23P9EQTKGSAIMST/L73bQhphMzNcRIUbRxp4It
	SzXTGHeuZzpiVOZu4xSV51OQWKJ3CDM+PIvrVU8X01DVYu6MxnwAKXJ24ruy15BM3CvMUYzQ4bF
	TpOck1W2A3jIAkgLKvvFTPBNU0k9M2BqgOLYSjH+tq1ARvaYastlTcBexduRBb/gByHjyECg4ZB
	3GQWeiTCo15eG9GIpKScAkFMZGVKTHz+/CmpDkpTWxR1MiKtDnH8m0OBP8zRjjjrq1AMFl60Ze3
	F95i2vfQceCZZCyy3hWwD6hsTUYRSL+3kAd6lof825noI6k3KcMxtcsVkhlfdlfV9ND5RZ9k0km
	CgV9+ksixMLbHggt5NgXI6L/mBla7xYTVed/Z3kYwy/K8gAjmw+ssOdNTCOIcZiHQk+c0wc=
X-Received: by 2002:a05:6000:1acb:b0:4b7:6dcb:e92f with SMTP id ffacd0b85a97d-4e55ad99808mr3187622f8f.21.1797112978571;
        Sat, 12 Dec 2026 14:02:58 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e64c6d92a3sm32466f8f.21.2026.12.12.14.02.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:02:58 -0800 (PST)
From: Michael Zaidman <michael.zaidman@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Raman Varabets <kernel-linux-20260610-80b7ab08@raman.v1.sg>,
	Germain Hebert <germain.hebert@ca.abb.com>,
	Christina Quast <contact@christina-quast.de>,
	Rio Liu <rio@r26.me>,
	Bruno Giacomazzi <brunoceg1@gmail.com>,
	linux-input@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Michael Zaidman <michael.zaidman@gmail.com>
Subject: [PATCH v5 13/16] HID: ft260: i2c: reject an I2C clock outside the supported range
Date: Sun, 13 Dec 2026 00:02:19 +0200
Message-ID: <20261212220222.26874-14-michael.zaidman@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212220222.26874-1-michael.zaidman@gmail.com>
References: <20261212220222.26874-1-michael.zaidman@gmail.com>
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

The clock sysfs attribute passes any 16-bit value to the chip. The chip
accepts it, reports it back in the I2C status report that clock_show
reads, and runs the bus at the 100 kHz default. A read of 2048 bytes
takes the same 0.298 s after writing 50, 3500 or 65535 as it does after
writing 100, while 60 and 3400 give 0.387 s and 0.058 s. Userspace has
no way to see that the value was not applied.

Refuse a value outside the 60-3400 kHz range named in the datasheet
section 4.4.16. ft260_uart_change_speed() checks the baud rate against
FT260_UART_CFG_BAUD_MIN and FT260_UART_CFG_BAUD_MAX, but termios has no
error return, so it falls back to 9600. A sysfs store can return an
error, so the clock store refuses the value.

FT260_WORD_ATTR_STORE() takes the parse function as a parameter now, so
a word attribute with no range of its own keeps passing kstrtou16.

Signed-off-by: Michael Zaidman <michael.zaidman@gmail.com>
---
 drivers/hid/hid-ft260.c | 31 ++++++++++++++++++++++++++++---
 1 file changed, 28 insertions(+), 3 deletions(-)

diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
index 597ab6fe21a5..ab6cf2539ee5 100644
--- a/drivers/hid/hid-ft260.c
+++ b/drivers/hid/hid-ft260.c
@@ -85,6 +85,11 @@ MODULE_PARM_DESC(debug, "Toggle FT260 debugging messages");
 
 #define FT260_WR_I2C_DATA_MAX 60
 #define FT260_WR_UART_DATA_MAX 60
+
+/* I2C bus clock range in kHz, see the FT260 datasheet section 4.4.16 */
+#define FT260_I2C_CLOCK_MIN 60
+#define FT260_I2C_CLOCK_MAX 3400
+
 #define FT260_GPIO_0_5_COUNT 6
 #define FT260_GPIO_A_H_COUNT 8
 #define FT260_GPIO_TOTAL (FT260_GPIO_0_5_COUNT + FT260_GPIO_A_H_COUNT)
@@ -1546,6 +1551,25 @@ static void ft260_attr_dummy_func(struct hid_device *hdev, u8 req, u16 value)
 {
 }
 
+/*
+ * The chip takes any 16-bit value and reports it back in the I2C status
+ * report, but runs the bus at the 100 kHz default when the value is
+ * outside the documented range. The report gives no way to tell the two
+ * cases apart, so refuse the value here.
+ */
+static int ft260_i2c_clock_parse(const char *buf, unsigned int base, u16 *clock)
+{
+	int ret = kstrtou16(buf, base, clock);
+
+	if (ret)
+		return ret;
+
+	if (*clock < FT260_I2C_CLOCK_MIN || *clock > FT260_I2C_CLOCK_MAX)
+		return -EINVAL;
+
+	return 0;
+}
+
 #define FT260_ATTR_SHOW(name, reptype, id, type, func)			       \
 	static ssize_t name##_show(struct device *kdev,			       \
 				   struct device_attribute *attr, char *buf)   \
@@ -1603,9 +1627,9 @@ static void ft260_attr_dummy_func(struct hid_device *hdev, u8 req, u16 value)
 		FT260_ATTR_STORE(name, reptype, FT260_SYSTEM_SETTINGS, req,    \
 				 u8, kstrtou8, func, FT260_STORE_NATIVE)
 
-#define FT260_WORD_ATTR_STORE(name, reptype, req, func)			       \
+#define FT260_WORD_ATTR_STORE(name, reptype, req, strtou, func)		       \
 		FT260_ATTR_STORE(name, reptype, FT260_SYSTEM_SETTINGS, req,    \
-				 u16, kstrtou16, func, cpu_to_le16)
+				 u16, strtou, func, cpu_to_le16)
 
 FT260_SSTAT_ATTR_SHOW(chip_mode);
 static DEVICE_ATTR_RO(chip_mode);
@@ -1639,7 +1663,8 @@ static DEVICE_ATTR_RW(clock_ctl);
 
 FT260_I2CST_ATTR_SHOW(clock);
 FT260_WORD_ATTR_STORE(clock, ft260_set_i2c_speed_report,
-		      FT260_SET_I2C_CLOCK_SPEED, ft260_attr_dummy_func);
+		      FT260_SET_I2C_CLOCK_SPEED, ft260_i2c_clock_parse,
+		      ft260_attr_dummy_func);
 static DEVICE_ATTR_RW(clock);
 
 static ssize_t i2c_reset_store(struct device *kdev,
-- 
2.43.0

