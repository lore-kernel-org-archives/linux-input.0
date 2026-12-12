Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112974;
	b=wH2N6+0c9X7HjUNln3P4IhbvFYuERKRShY06oqmyPUFq6sUOwZQt4P2pwdpqpK/Z/77e
	 sgVuz9segAJ1wGC5nMkb2VC2tSbmTJGQT1DWkzZqisZqovVIG3sWnrnDGEiwg6SL2Y11e
	 +nPgEivqunJ1fWeSaNVV2ApZ/Or4y8CGa26slwyjcI+2Odh9XefpZwgCCguMkDtYGzz78
	 0O6c1t5Vz9BC4cji0Lba5BggDLTwBNgv9iFcdJnC0Jr8LBiX/hMPAnDx8tL4tTlMLyKZa
	 9IIH9xr6GkMHBl7+G6DBjYFZEq1Aq4aA+NJ8007EdmB/8W5H+mPrUW2iwxpcI2OK5Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=my2ehhxRKDNaL/LFx4xo4dWSGn18Y1GdnYcpFtTJdCY=;
	b=lAVxI/2ceW3FSWy4Nl8R48ktuDpMIcy2z0mq3IO2nKbkCwXMeiE986oFGpWyHMBpzR7d
	 RJdgCvwXHgysNUZ+675Asbm/y01Sw25axbzHVeyuvlco3FAAwunC1e/lMtGZZJDzV3tOQ
	 mSewlK4LcEjZE4C3PY9YWy7dlMXg1e/21hARswyA2ENNFswhMg+vFmAHMAbzXLvpt3+jT
	 h8SWcQ2JITmhoiPI28IGy5Ts3UzlIuwtYqe1HUmSDsV9LSZRPvUNGfx4EspQvFtlQrXet
	 XjAgNGIdlJH9TAeRHYZyIHS/rxPPvnfV7ww4zlsiVlzAM2k7MREFcERzYLc4cEw7x9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ApJ/BnI6";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E7F7606A690
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 22:02:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E7F7606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ApJ/BnI6
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so1480091f8f.0
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 14:02:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112972; x=1797717772; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=my2ehhxRKDNaL/LFx4xo4dWSGn18Y1GdnYcpFtTJdCY=;
        b=ApJ/BnI6mrt7Il0ukdACfhvaFEvxVmZ2/GnQnTSSKSIiIEceQD/686lIDhF9vsea0G
         UeXjofKC01tVv79L5miZn4rctXarsXqM6s+qoC28l1IRM3+1ehBY1H8W4rFHhX8llCh2
         Eb6SnEgMtfQ8EDAbn3ZzuVfonNHKMZjN7aBUzYdLR1bHDW/tFx5EPisxweiib5XrvRQo
         FHQGjidoZQmJyBUqGL3gWTcxM5ePHw81ZgzeYjnG+yToc9boug4Up05ihQcfLhmEO37H
         NtCS5QekLM3xN3RU7KHS6rjRWYt4qGErXhENeqnjsQNZlPJlxbnwUg7X50FF+Hk4PE2z
         Fs9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112972; x=1797717772;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=my2ehhxRKDNaL/LFx4xo4dWSGn18Y1GdnYcpFtTJdCY=;
        b=VdGyWQShrUJUSYjVI3Z8rM1EvV2dZq4J9Wqhl8JGZTEqclx7IzqFC6hbmXy2TUwH1o
         Ch/n0Ih9mdRYapAMaLw0JrJuHl0Dzwz2HUQZViS0ahd4WoOEL4F8fkCpvJrKoraMOvpy
         ZrRWhSba1+RdT3vAvMh7EZfKZKMjguqYr2Ac0HlmrVP40CkzymGPtRLe4I6hTYcRoY6c
         u3Eix4qdCGJf6g/iIzXXnU5Aa27syrcq0h2UH+CcAVyh27mHUA8mhDE+WOyCdgiMBBFh
         bYQRg4zv6oSAVhvh9pRZ461ona209tm/5dWKy+1ToWFFDTRkg8S0kLXJqZHke0n0/ryK
         RNdQ==
X-Forwarded-Encrypted: i=1; AL+hErE3IOlIXc0NGLdiYiYxWGHM42nJxN36lHR4j9JkxwWr23aKN556Dr13u/UcZMGiB95rSDspyneJE7eggw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEptFeA79afPn9aJ69bWM+fnYZjbnqsShyUXD2SfBppbojCibTW
	b6SCKMbtps7Uz/hPOEP6Y0CgGjSBpqsxOYxL64jclxq2b4wqiAgAGOGu
X-Gm-Gg: AZFdTZdMDDP4QP0oC+KHEe1CXB1JtYg+jHURde3a5IbiuZAlcLVLqtqG/jLOITkAJbK
	se2WnVegKyh9a5fo7F/rNzZy2BudBQ9YXIv/K6FNvF91bZqCtfMPm1bmCFRTgJq7utjUC7nsSy2
	ELvv/FnRmQUdlCOmPVVA2jRLtvhOVZsg2mt2bo00M0BvEQujgrxrt49206Mj0uxvSsIxZQ+wrIE
	ByqFC268AY2hAoQr0omdEjp5AKQJnPnANOOPl1LWpyLP4+SRY0TMrAVvo0WE9LlgZugn4OuF65h
	Cs+XI5mS5o8KCtDXds+L4KVDWdVi06ywcDE63wx2X+kRtoDlNAwd0liBy8X4sPED6Ul0F6W+82l
	i0S3bP4aYZonZ0sDvkVdE7P38Xu9olZtpjHgKTSgUpZB9XEvUbhlHmUD1i0ZSFcV6HzqJzJmn7y
	LnVDGFpWZGZCN2XpDFAIqFj5xx0C711uh3svDWNU94lDN3/eeXAS/ViTI2Z1F1Em7V7n4pyayBa
	xXWNSmVpCZsSySRUy1ETyBXWTnpizic64u9Qmbf0gIv/+FcHDfOyOeHIheqb2QPfl4USDBgutqa
	BzBvlxRpnapKZZ4L9xzup+Ogd/I1konsx/uw/VuqvMs3/4qLiw==
X-Received: by 2002:a05:6000:2002:b0:4d1:90cd:c422 with SMTP id ffacd0b85a97d-4e557100a8bmr3120108f8f.3.1797112972592;
        Sat, 12 Dec 2026 14:02:52 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e64c6d92a3sm32466f8f.21.2026.12.12.14.02.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:02:52 -0800 (PST)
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
	Michael Zaidman <michael.zaidman@gmail.com>,
	Chris Keeser <chriskeeser@meta.com>
Subject: [PATCH v5 10/16] HID: ft260: i2c: fix large write transaction failure
Date: Sun, 13 Dec 2026 00:02:16 +0200
Message-ID: <20261212220222.26874-11-michael.zaidman@gmail.com>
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

Fixes a regression from commit 5afac727defa ("HID: ft260: missed NACK
from busy device"), which waited for bus-idle after every HID write
report except when the report flag was exactly FT260_FLAG_START.

Multi-report I2C writes keep the bus busy between chunks for atomicity.
Treating those middle reports like a final STOP caused ft260_xfer_status()
to spin on -EAGAIN after the second HID report and fail large writes.
Write-then-read combined transfers still worked.

Pass the bus-busy check policy from the caller: ft260_i2c_write() and
ft260_smbus_write() wait for idle only when the report they send carries
STOP; intermediate chunks and the command phase of a combined transfer
do not.

The SMBus side matters for register reads. The command phase is written
with FT260_FLAG_START and no STOP, because a repeated START read follows
and the controller deliberately keeps the bus busy to keep the
transaction atomic. Checking the busy bit there makes
ft260_xfer_status() return -EAGAIN on every retry and the command write
fail with -EIO, which breaks probing of clients that read registers:

  ads1x19 6-0040: Failed to read config register: -5
  leds-pca963x: probe of 6-0008 failed with error -5

Fixes: 5afac727defa ("HID: ft260: missed NACK from busy device")
Reported-by: Chris Keeser <chriskeeser@meta.com>
Closes: https://github.com/MichaelZaidman/hid-ft260/issues/35
Tested-by: Chris Keeser <chriskeeser@meta.com>
Reported-by: Bruno Giacomazzi <brunoceg1@gmail.com>
Closes: https://github.com/MichaelZaidman/hid-ft260/issues/42
Signed-off-by: Michael Zaidman <michael.zaidman@gmail.com>
---
 drivers/hid/hid-ft260.c | 35 ++++++++++++++++-------------------
 1 file changed, 16 insertions(+), 19 deletions(-)

diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
index 4c6b37452860..6a16221c0b4a 100644
--- a/drivers/hid/hid-ft260.c
+++ b/drivers/hid/hid-ft260.c
@@ -555,9 +555,14 @@ static int ft260_xfer_status(struct ft260_device *dev, u8 bus_busy)
 	}
 
 	dev->clock = le16_to_cpu(report.clock);
-	ft260_dbg("bus_status %#02x, clock %u\n", report.bus_status,
-		  dev->clock);
+	ft260_dbg("bus_status %#02x, clock %u, bus_busy %#02x\n",
+		  report.bus_status, dev->clock, bus_busy);
 
+	/*
+	 * Do not check the busy bit for combined transactions
+	 * since the controller keeps the bus busy between writing
+	 * and reading IOs to ensure an atomic operation.
+	 */
 	if (report.bus_status & (FT260_I2C_STATUS_CTRL_BUSY | bus_busy))
 		return -EAGAIN;
 
@@ -591,13 +596,10 @@ static int ft260_hid_output_report(struct hid_device *hdev, u8 *data,
 }
 
 static int ft260_hid_output_report_check_status(struct ft260_device *dev,
-						u8 *data, int len)
+						u8 *data, int len, u8 bus_busy)
 {
-	u8 bus_busy;
 	int ret, usec, try = 100;
 	struct hid_device *hdev = dev->hdev;
-	struct ft260_i2c_write_request_report *rep =
-		(struct ft260_i2c_write_request_report *)data;
 
 	ret = ft260_hid_output_report(hdev, data, len);
 	if (ret < 0) {
@@ -614,16 +616,6 @@ static int ft260_hid_output_report_check_status(struct ft260_device *dev,
 		ft260_dbg("wait %d usec, len %d\n", usec, len);
 	}
 
-	/*
-	 * Do not check the busy bit for combined transactions
-	 * since the controller keeps the bus busy between writing
-	 * and reading IOs to ensure an atomic operation.
-	 */
-	if (rep->flag == FT260_FLAG_START)
-		bus_busy = 0;
-	else
-		bus_busy = FT260_I2C_STATUS_BUS_BUSY;
-
 	do {
 		ret = ft260_xfer_status(dev, bus_busy);
 		if (ret != -EAGAIN)
@@ -640,6 +632,7 @@ static int ft260_hid_output_report_check_status(struct ft260_device *dev,
 static int ft260_i2c_write(struct ft260_device *dev, u8 addr, u8 *data,
 			   int len, u8 flag)
 {
+	u8 bus_busy = 0;
 	int ret, wr_len, idx = 0;
 	struct ft260_i2c_write_request_report *rep =
 		(struct ft260_i2c_write_request_report *)dev->i2c_wr_buf;
@@ -652,8 +645,10 @@ static int ft260_i2c_write(struct ft260_device *dev, u8 addr, u8 *data,
 	do {
 		if (len <= FT260_WR_I2C_DATA_MAX) {
 			wr_len = len;
-			if (flag == FT260_FLAG_START_STOP)
+			if (flag == FT260_FLAG_START_STOP) {
 				rep->flag |= FT260_FLAG_STOP;
+				bus_busy = FT260_I2C_STATUS_BUS_BUSY;
+			}
 		} else {
 			wr_len = FT260_WR_I2C_DATA_MAX;
 		}
@@ -669,7 +664,7 @@ static int ft260_i2c_write(struct ft260_device *dev, u8 addr, u8 *data,
 			  rep->flag, data[0]);
 
 		ret = ft260_hid_output_report_check_status(dev, (u8 *)rep,
-							   wr_len + 4);
+							   wr_len + 4, bus_busy);
 		if (ret < 0) {
 			ft260_dbg("failed with %d\n", ret);
 			return ret;
@@ -710,7 +705,9 @@ static int ft260_smbus_write(struct ft260_device *dev, u8 addr, u8 cmd,
 	ft260_dbg("rep %#02x addr %#02x cmd %#02x datlen %d replen %d\n",
 		  rep->report, addr, cmd, rep->length, len);
 
-	ret = ft260_hid_output_report_check_status(dev, (u8 *)rep, len);
+	ret = ft260_hid_output_report_check_status(dev, (u8 *)rep, len,
+						   (flag & FT260_FLAG_STOP) ?
+						   FT260_I2C_STATUS_BUS_BUSY : 0);
 	if (ret < 0)
 		ft260_dbg("failed with %d\n", ret);
 
-- 
2.43.0

