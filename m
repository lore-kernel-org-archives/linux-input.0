Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112978;
	b=hcbiglTzyEJL6HEdjefNJl/UX1nJrk0wU1NNR50Y57bBgNVVbCTJ1YfCc0ZixcECXUlr
	 4UG0rDlVlZRd7GwcF7raf1mKKAOUd8VL3zdMoTi3Xk4012LD/xt0QM9F0OApJHQXP6CyC
	 dYAH1Qg1jszjp+9nZz9kCLu5gIv/3cblMQSBwtk0sRUN44WeZSFEHYsYhXmbd1d8Vrw8X
	 G4R9qcvV1BwOJJ7WQ6FXxTc3LPz5TgUqQ5gGkdOiXy+7dpWsLICB35r5raPKHS6E5Kn4g
	 iOTQl4goDyiUgSE20YUnYDTueOrb080Sce2wV03pv/1t+goTxSPyrNth+0EpqdvbU1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XmYJs9VaGyUPr63ClYrEYz0Qkrr7995HZIJGA85fBfE=;
	b=DiuziNTDe9A07GkUxGjfDIwTX6wF6vwMzwUx8AV4fF9jBAwrwS7C3i4bNG7aISF6C2lR
	 VDKrCMT8YYZpDRmKyU+ox23gbFvmDkrKbIlrxGas5ublSqNJ0ruSJVSRBhLA5VB4VoyFo
	 /4Z8WqIhtvnwmG27ThrS0XDlXC3yO05nO151q3WGwdxY9POs9x9WEE2ur3t9zp9eleskr
	 axNawKlZ8BbIiT/zh50uX58+swFnM9/ugyYHt55eeQZrHExoS7z8fj9ItcjiX47SD7aJJ
	 tbkEOseyBfT1gvnZDw9CiMjDDh5GaSA0ZOZwf3zTsaAc0/00cmUTR82L/WyXXK+BAJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c0ejEXZa;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15337606A325
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 22:02:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15337606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c0ejEXZa
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a358881793so1241016f8f.0
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 14:02:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112977; x=1797717777; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XmYJs9VaGyUPr63ClYrEYz0Qkrr7995HZIJGA85fBfE=;
        b=c0ejEXZagHVlRA/J2hl4hzwh+hIP0vNqytJKqpQhu32JTjAjMu0ErcrMs4DDs2OdyG
         rhaFiwYxA3zJFzrGyu/F1dVRQnOIuV/n5i66vhWWTx/s1wua3mQbRAFtciRrC3pdJcpL
         ss3/SV08jk9WXVvI4fX7iVnUZHn6fr2+G4RG49sUMeHl+9WIqHCh2uzLhahsqKM3bdA8
         +VbZ5WZH9vQb8ixmx+kiB8lzdcBxrspaLyWlHqcGmun0H02XF7zZfLHt3noYUkgiPNOs
         msfju73aJcdYq5awls4MIntTdOrA63NynQshuEm4wOHmyaSEjaMLo0BvsPfdj/dgQbPo
         YWUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112977; x=1797717777;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XmYJs9VaGyUPr63ClYrEYz0Qkrr7995HZIJGA85fBfE=;
        b=eR2dA4GLkn3dSh90yIC4ZwlGMg1LuZlGFD8YHG6VUK7w6Ld9Z517XmaWbC6Pgy+ETs
         yLEoAGo8CGDmWdybqWBpqt6hNsR4YlM3/lF38MLuhU/W9Uuka8tAT9uECn9hmvNT42YV
         57GrcHezfCZtDgtLDps1yzUKRjMOr7kvw7+I3G8hRqzKAesxhnsgTDO8mL8ghDC2C4Jp
         44jY08fYlebAAj4zAORWsYx+/G9XaNwicyQgpuJ/+cLDIfloGe6hC+kKh2BvQz4KgnBi
         gy81vZErfiKRraKJBznFn/lDpsJsFxAnEZ8jbfR0t05Miup+mWNQb1FTu5to0rqTRG2J
         uHYQ==
X-Forwarded-Encrypted: i=1; AL+hErE+iiZZI6xyV2qL01aj1i/iCMJLdQ14utHQ4f26Y5g2RAfj5fIxbEZd9s3T6QvqiwORUpt4hR9r85oy0A==@vger.kernel.org
X-Gm-Message-State: AB4q+uFoy6tsXUzHKn0hclXZldV4XYFgup+eISqG7y0ZH+wH+yer/Y7/
	3T1K/A8d6DBwgLDKgIwE+KGJNK/WoZjr2d1RV+OeQ7T+xca66xZlu9BC
X-Gm-Gg: AZFdTZdaMbs7iKsJjPKi/yX9kB3cwjMNo9RdSw7Zq2ldtPNVsLW31Ndj/jOUCVnB5aE
	P3vf58bK48feSK0sIA49QlqWob4ZuNYTqrMX5p6AhpXHEy/3BD7N2QxNfb8Io5MvzYaw09NPJcu
	4XFCQd9Q/8yDjIXvDvnDKlBzHFR0n8TmQuNyNxZ1RtR5m1ddD7Tj823nZjLkk3umE0CRdfk9BAr
	fT0AP2qFbzDDAnkktVWS48YqP4KFY+Um9BqGOR+WPd3iPtue95Qx1KEt0GQp5i7QFlj1iEw85oa
	/dDc0U90s3JZoxpCMV0zdy1D0E+Sid2Aahjn4AbpNGHWrk4ZuxAcsAuliRwNT7bNQzvslSFImMQ
	SIMU92X8Mi4GLQX3Va7Tf/FKH7EPiEKnqSsn2VoIIt7a1O1NborchwNiMz/le3iCY4udMiXVbaH
	yfDrvjtsUBZWbuNRhDpjFsZ6T/WdT9aTd9VMftOMEKA7cF0TBMAHSRbE76F6y8Jrpm6NkrV1bTK
	UEHjUSXgeLL8obHe2UMqwiGftInXibCD6NDQrTGSy40eZ++Y8hoPPRtPm7WAS+wf2whg4wdKpbd
	DrAZNkt0TxLxYFOa21LdSgOTgi2QBuzEp0Jgmg6fbKEkA+L+3w==
X-Received: by 2002:a05:6000:2407:b0:4d8:d2c2:eef9 with SMTP id ffacd0b85a97d-4e4e25a8dd2mr6097637f8f.5.1797112976567;
        Sat, 12 Dec 2026 14:02:56 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e64c6d92a3sm32466f8f.21.2026.12.12.14.02.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:02:56 -0800 (PST)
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
Subject: [PATCH v5 12/16] HID: ft260: i2c: abort in-flight transfers with STOP before reset
Date: Sun, 13 Dec 2026 00:02:18 +0200
Message-ID: <20261212220222.26874-13-michael.zaidman@gmail.com>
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

A transfer that ends without STOP leaves the FT260 I2C controller
with BUS_BUSY set. I2C reset (AN_394 section 4.4.15) restarts the
master but, with the driver still bound, status stays 0x60
(CTRL_IDLE | BUS_BUSY) even when SCL and SDA are pulled up. The
next START then fails with 0x72 (arbitration lost + error) and
further resets do not recover; only a USB replug did.

Add ft260_i2c_abort(): a STOP-only write (flag 0x04, zero payload)
then FT260_SET_I2C_RESET. Use it wherever the host tears down an
open transaction:

  - read wait timeout
  - read status check failure after the HID report arrived
  - write status poll failure after the report was sent
  - SMBus block read with an invalid count (count phase has no STOP)

Leave ft260_i2c_reset() alone for HID output failure (the request
may never have reached the controller), sysfs i2c_reset, and probe.

Tested on a UMFT260EV1A with a 24LC512 at 0x51. Five 1 ms read
timeouts each followed by STOP+reset left bus_status 0x20; raising
the timeout to 25 ms on the same loaded module then read 16 bytes
successfully.

This matters more with the 25/75 ms completion timeout from
"HID: ft260: i2c: reduce driver module loading time", which makes
read timeouts more likely than mainline's 5000 ms wait.

Signed-off-by: Michael Zaidman <michael.zaidman@gmail.com>
---
 drivers/hid/hid-ft260.c | 43 ++++++++++++++++++++++++++++++++++-------
 1 file changed, 36 insertions(+), 7 deletions(-)

diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
index 8a623efee649..597ab6fe21a5 100644
--- a/drivers/hid/hid-ft260.c
+++ b/drivers/hid/hid-ft260.c
@@ -593,6 +593,33 @@ static int ft260_i2c_reset(struct hid_device *hdev)
 	return ret;
 }
 
+static int ft260_hid_output_report(struct hid_device *hdev, u8 *data,
+				   size_t len);
+
+/*
+ * STOP with no START and no payload. Used by ft260_i2c_abort() when
+ * tearing down an in-flight transfer: I2C reset alone can leave
+ * BUS_BUSY set even when SCL/SDA are idle, and the next START then
+ * fails with arbitration lost.
+ */
+static int ft260_i2c_stop(struct hid_device *hdev, u8 addr)
+{
+	u8 buf[4] = {
+		FT260_I2C_REPORT_MIN,
+		addr,
+		FT260_FLAG_STOP,
+		0,
+	};
+
+	return ft260_hid_output_report(hdev, buf, sizeof(buf));
+}
+
+static int ft260_i2c_abort(struct hid_device *hdev, u8 addr)
+{
+	ft260_i2c_stop(hdev, addr);
+	return ft260_i2c_reset(hdev);
+}
+
 static int ft260_xfer_status(struct ft260_device *dev, u8 bus_busy)
 {
 	struct hid_device *hdev = dev->hdev;
@@ -662,7 +689,8 @@ static int ft260_hid_output_report(struct hid_device *hdev, u8 *data,
 }
 
 static int ft260_hid_output_report_check_status(struct ft260_device *dev,
-						u8 *data, int len, u8 bus_busy)
+						u8 *data, int len, u8 addr,
+						u8 bus_busy)
 {
 	int ret, usec, try = 100;
 	struct hid_device *hdev = dev->hdev;
@@ -691,7 +719,7 @@ static int ft260_hid_output_report_check_status(struct ft260_device *dev,
 	if (ret == 0)
 		return 0;
 
-	ft260_i2c_reset(hdev);
+	ft260_i2c_abort(hdev, addr);
 	return -EIO;
 }
 
@@ -730,7 +758,8 @@ static int ft260_i2c_write(struct ft260_device *dev, u8 addr, u8 *data,
 			  rep->flag, data[0]);
 
 		ret = ft260_hid_output_report_check_status(dev, (u8 *)rep,
-							   wr_len + 4, bus_busy);
+							   wr_len + 4, addr,
+							   bus_busy);
 		if (ret < 0) {
 			ft260_dbg("failed with %d\n", ret);
 			return ret;
@@ -771,7 +800,7 @@ static int ft260_smbus_write(struct ft260_device *dev, u8 addr, u8 cmd,
 	ft260_dbg("rep %#02x addr %#02x cmd %#02x datlen %d replen %d\n",
 		  rep->report, addr, cmd, rep->length, len);
 
-	ret = ft260_hid_output_report_check_status(dev, (u8 *)rep, len,
+	ret = ft260_hid_output_report_check_status(dev, (u8 *)rep, len, addr,
 						   (flag & FT260_FLAG_STOP) ?
 						   FT260_I2C_STATUS_BUS_BUSY : 0);
 	if (ret < 0)
@@ -839,7 +868,7 @@ static int ft260_i2c_read(struct ft260_device *dev, u8 addr, u8 *data,
 		timeout_jiffies = msecs_to_jiffies(timeout);
 		if (!wait_for_completion_timeout(&dev->wait, timeout_jiffies)) {
 			ret = -ETIMEDOUT;
-			ft260_i2c_reset(hdev);
+			ft260_i2c_abort(hdev, addr);
 			goto ft260_i2c_read_exit;
 		}
 
@@ -853,7 +882,7 @@ static int ft260_i2c_read(struct ft260_device *dev, u8 addr, u8 *data,
 		ret = ft260_xfer_status(dev, bus_busy);
 		if (ret < 0) {
 			ret = -EIO;
-			ft260_i2c_reset(hdev);
+			ft260_i2c_abort(hdev, addr);
 			goto ft260_i2c_read_exit;
 		}
 
@@ -1037,7 +1066,7 @@ static int ft260_smbus_xfer(struct i2c_adapter *adapter, u16 addr, u16 flags,
 				hid_warn(hdev,
 					 "smbus block read: invalid count %u from slave 0x%02x\n",
 					 count, addr);
-				ft260_i2c_reset(hdev);
+				ft260_i2c_abort(hdev, addr);
 				ret = -EPROTO;
 				goto smbus_exit;
 			}
-- 
2.43.0

