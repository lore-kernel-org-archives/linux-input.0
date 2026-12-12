Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112962;
	b=bkWlcYr9+gAld9Ovw7KsMxEfju7i9MXg/08tLYuQV3Rb2ndQ1TCC9yDavz3efJJ4GzDU
	 Hylgy+T0YXlzplJze6k5Ihk1vzeVQ5BijQ+E+iiZiUOF+FkLfU1wSktE/QYfyFPpiRlr+
	 e622ExZAkrFznsb08Vru6NQbMfTInjqKl0r+npl6vosAHbKBwD2vG+S05r6YcAnDng6ky
	 hP+WBjDUn+i8RT1rbv0N/nySwxJ9dDuLBat93AjryccqmkCIOBjGQ/WaMxJt1yAoh9YFM
	 b3XYx4StXrPl4RcuiYRhAYmRqYcrZ6/qvaQQaljMijG/cB2d/XTLncF7NlUDgFWaV5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FOq1Luyw+XgCtnfYo4XlhayR3UhvchfX6hsbJodk7oE=;
	b=zsQxpY4B9BrDuIw95b4QrbIJ8Xa9JTm7xcokk1QB4owxsr+SxwYKqp3heZ2QZc2JHq2C
	 QOqR/rhZCAFJ9qHrtlXEjOqpS1P3PIKAq8lm1yAJIIZK+Hns4Ve+iad00tk8BTtEzSjBp
	 kEsl0sP42nmQYAPzkZNEUfRIL3MVjqQTarEDRGDn3aYSxPwfHvybvZy5220piIYGl2OLc
	 g++F3R1aHo3UHhibxzOPrbrT8CLyg8NuPFuiFqVUeniSebLh4bGBoNGmVjas5OxrXlLo6
	 pIStUWhv16Gp5/87SWim8VuRZRbpQ0ZgfSkqhCoP5Q8PsYnEQOb0RD8W4B+h7tETTKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UgVaUI/p";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54BCC606A699
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 22:02:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54BCC606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UgVaUI/p
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so20447985e9.2
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 14:02:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112961; x=1797717761; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FOq1Luyw+XgCtnfYo4XlhayR3UhvchfX6hsbJodk7oE=;
        b=UgVaUI/p+kOJiTl3xUNFLWszrvaYp8PwXYkEVECazroG3mvBAc8+7bgF7qS1wdRkD5
         3+mSocauMVu5c/cT+eT0A/23q4pKOv1UIo42K5crDto1UipD0wmhouJrxbOjE1Z9ZqjR
         YfOj0tY6yQ6yQuF+j2xOmbQv3wJgxexIYfURkuU81JNWB016e8ASOWDCWlarOWypTMv5
         1/vD4Wqa1Sp67er6ZN/SednqYPkEbPzNEzRjM+ly0AZylhP+lI04tY4NkYUG+bD/mVgb
         EiKKL4yly70QDeiLdjF8Skuttv7Lk6CFCrql/usnM93a/kPLONKIKm1XGqzGtngKl1YH
         Ngzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112961; x=1797717761;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FOq1Luyw+XgCtnfYo4XlhayR3UhvchfX6hsbJodk7oE=;
        b=Ie9psG7aejDCg9d0ZqUeQ7BhWZ+42jj7OhQkHiANG4Se/vGbtDz42+QVgqRbF2Uk3E
         a4v5cu0UuDjA+ptx9MLE9H1U04LcdvN15zgJ/etj/daSLVn+XtIliuNPUiXRskOT39az
         G7ibeGTvyqdyUCDcDrtUwbF4n6idxiQ8gPOq0/7e7yndNPGQoANcMMLF5dS6HsYIyK6l
         E4dt86ob4bG/PJDoN/LzIj9R1OZ2SledxG1wnNTfJG4HvoqQ0t5mlnNtQZQBtsnA0DkU
         cpca1Ztzkqnu0BzEv0iUW89kmhrMBajrKhNMZwJeQmKEkXRfmQPsqAIratwjbJGVgDCK
         yfwA==
X-Forwarded-Encrypted: i=1; AL+hErFJ40AOIX3hqsNY2ZrjXDrDv2V733C3EC98z9U2x1xmBmxwDs8s+YFRd1xnnZw4hSrNwJ7r1pfND6enRA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/bzg9rG6eykfk0PVLX6HtCVi1LGFmsytWJPKYPkr25hlR7QlY9
	dPuvFSXmnwqlmYQrRymfr9uNXAZQF9377z5mDMPkIk+bUJm70UnUBfmx
X-Gm-Gg: AZFdTZeENPtHC9qiaUJ0vtyI255RIRNKIhk348t/sIXGIhlHbC+NQC9gDAgcs3mOii6
	1QjrETS2zllApdA7/zBpQbfxO/TLLim4kd9YUIRN/W3kzthn7xj3uF6XXa4ZaDTPtsT4cdgnumf
	NtiJr5X7HpaisrHDXzVv81aJt3VzUPXXvl7CXjP/xTmwFYZ+O2vQe/UJMt88z3yhNgmhtGCpejx
	6EdB8Jmq/JG/jvaVh/EQPfR0FJZsFuUi3ZTb5eq+WlD1SerODl/2T1qGXYAdrTDIqs/U894SuNS
	R5QMAJjNr73lUHg5Yg4lU4+6LsBoM7AAuVKfTi45yQN3XILII5S2PXHZ9Sx2S/fDgqb9p/HLXxE
	0Xcz9ptwQckN3QvZr/rQfDaOyvmHUWlASJRjfXzB49LDlA/gg9XRM/NRAtVXdSaDKvGaPSwPaQ/
	xkh/uVLuwO7nnz+yINxzekRWmohBD2KkLBP3cwauCDlEWPFS7+2GLrMneH7wJ/pSqXOns/6I+v/
	CI1t7awdqkqP9xiIyd4ZM0d/n5R/VF/ZietLB7X3q2R6Xx5l/xWJ74G/isxVJIeKasYt5+7EeiS
	E5hr0XsJwwIoHfIwHVJU8NPf5cQe91Q5Kp/ZGcsg1yXDyNcgig==
X-Received: by 2002:a05:600c:474f:b0:4bb:d46d:a400 with SMTP id 5b1f17b1804b1-4bc368b5f11mr40086195e9.25.1797112960613;
        Sat, 12 Dec 2026 14:02:40 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e64c6d92a3sm32466f8f.21.2026.12.12.14.02.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:02:40 -0800 (PST)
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
Subject: [PATCH v5 04/16] HID: ft260: i2c: reduce driver module loading time
Date: Sun, 13 Dec 2026 00:02:10 +0200
Message-ID: <20261212220222.26874-5-michael.zaidman@gmail.com>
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

The HWMON class I2C client drivers register the address range to scan
during the I2C master module probing. For example, the lm75 module
registers eight bus addresses scanned during the ft260 module loading.

In the case of ft260, the bus is scanned by ft260_i2c_read, but due to
an excessive read completion timeout, it took about 40 seconds for the
ft260 driver to scan the lm75 address range before exiting the probe
function.

Adjust the i2c_read timeout so it depends on the amount of data to
read, reducing the lm75 address range scan time to about 200ms.

The 25 ms per-report budget was checked on a UMFT260EV1A with a 24LC512
EEPROM by shrinking the timeout until reads began to fail: a 60-byte
read still completes at 9 ms and times out at 7 ms, against 5.4 ms of
wire time at 100 kHz, so the fixed USB, HID and scheduling overhead
costs a few milliseconds. At the chip's slowest 60 kHz clock that chunk
needs about 9 ms on the wire and a 180-byte chunk about 27 ms. Scale
the wait by 25 ms per 60-byte HID payload so a last chunk of 61..180
bytes gets 50..75 ms, not the single-report 25 ms budget.

Signed-off-by: Michael Zaidman <michael.zaidman@gmail.com>

---
v2:
Fix for the issue reported by Sashiko: the timeout of the last I2C
read chunk is computed from rd_len, so a chunk of 61..180 bytes gets
50..75 ms, not 25 ms.
---
 drivers/hid/hid-ft260.c | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
index 0ee56a9605d9..b12ddf4f82bd 100644
--- a/drivers/hid/hid-ft260.c
+++ b/drivers/hid/hid-ft260.c
@@ -19,6 +19,7 @@
 #include <linux/i2c.h>
 #include <linux/jiffies.h>
 #include <linux/kfifo.h>
+#include <linux/math.h>
 #include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
@@ -65,14 +66,20 @@ MODULE_PARM_DESC(debug, "Toggle FT260 debugging messages");
  * The ft260 input report format defines 62 bytes for the data payload, but
  * when requested 62 bytes, the controller returns 60 and 2 in separate input
  * reports. To achieve better performance with the multi-report read data
- * transfers, we set the maximum read payload length to a multiple of 60.
+ * transfers, we set the maximum read payload length to a multiple of
+ * FT260_RD_ONE_REPORT_MAX.
  * With a 100 kHz I2C clock, one 240 bytes read takes about 1/27 second,
  * which is excessive; On the other hand, some higher layer drivers like at24
  * or optoe limit the i2c reads to 128 bytes. To not block other drivers out
  * of I2C for potentially troublesome amounts of time, we select the maximum
  * read payload length to be 180 bytes.
  */
+#define FT260_RD_ONE_REPORT_MAX 60
 #define FT260_RD_DATA_MAX 180
+
+/* Time in ms to wait for a single HID input report at ONE_REPORT_MAX */
+#define FT260_RD_ONE_REPORT_TO 25
+
 #define FT260_WR_I2C_DATA_MAX 60
 #define FT260_WR_UART_DATA_MAX 60
 #define FT260_GPIO_0_5_COUNT 6
@@ -704,8 +711,8 @@ static int ft260_i2c_read(struct ft260_device *dev, u8 addr, u8 *data,
 			  u16 len, u8 flag)
 {
 	u16 rd_len;
-	u16 rd_data_max = 60;
-	int timeout, ret = 0;
+	u16 rd_data_max = FT260_RD_ONE_REPORT_MAX;
+	int timeout, timeout_jiffies, ret = 0;
 	struct ft260_i2c_read_request_report rep;
 	struct hid_device *hdev = dev->hdev;
 	unsigned long irqflags;
@@ -730,6 +737,8 @@ static int ft260_i2c_read(struct ft260_device *dev, u8 addr, u8 *data,
 		} else {
 			rd_len = rd_data_max;
 		}
+		timeout = FT260_RD_ONE_REPORT_TO *
+			  DIV_ROUND_UP(rd_len, FT260_RD_ONE_REPORT_MAX);
 		rd_data_max = FT260_RD_DATA_MAX;
 
 		rep.report = FT260_I2C_READ_REQ;
@@ -754,8 +763,8 @@ static int ft260_i2c_read(struct ft260_device *dev, u8 addr, u8 *data,
 			goto ft260_i2c_read_exit;
 		}
 
-		timeout = msecs_to_jiffies(5000);
-		if (!wait_for_completion_timeout(&dev->wait, timeout)) {
+		timeout_jiffies = msecs_to_jiffies(timeout);
+		if (!wait_for_completion_timeout(&dev->wait, timeout_jiffies)) {
 			ret = -ETIMEDOUT;
 			ft260_i2c_reset(hdev);
 			goto ft260_i2c_read_exit;
-- 
2.43.0

