Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112966;
	b=JVtoVEdKxqT57nVJrXNfQkbT1kzwsB/UokIxlau0SvsuT4l5LeJvoUYLBCiNc6hBSwHo
	 ubtIZSe0Hnnwx/Kjxrk277Cjxxe00wXitTwTSHauPt1D+d39n1rQcyNdoEcazT035vaVH
	 Hf87/G4STbxOkBr70FehpisF9TBv+8RyZA81xd9Z8UzXgZKggrvo8ZmIUsNCksvGYz4WV
	 vYwzAv4D+ECaQOai8d6/ZX5wM4eEy461ACb5ry3fhqhWWwviJ7vuyPbalxT/aCbwIwLzA
	 n2VbHAZa1YCExRTNq6uYsvG9tcyMaC6DXVuw3kXdL+7SNv1HeH3BaC9/kYsgdu+guIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TpOh71P0sxxJNqrjnLpJimffUZs+xVs2bpFELXEcYTY=;
	b=bzHbSMj0TgFW3omoBfkDj1CyjHgd4k6Szy5alBbz4VvolV3ZpwWiMEESzMT5HQOkqAxa
	 buQrRl05D5m3TjuRhYDGgtfGZySJCmuevS7bTIJ8nsEjZuQc1BVMCZTNZoQsSEH0aRdGa
	 Jtj57f5vTO5b/IV/y6YMGspjXZhR37KwK9z0DHso1svld/FWjrBBgwS1aZyweUTB8bYlb
	 2PSh/wfbcn9Wane6/urf1PdmBdfiB80ZNiO/Qw464VF+ubz5qC0AbaH0DztwcxkT+/eVm
	 3MrK+gZ56ma1n4OZxWqn9m+6kmiZyWNpj+n57HhokMknVzIvUDxOThrf7hUzaPu6ULQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y6t5pSLr;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF87606A69C
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 22:02:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BF87606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y6t5pSLr
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48e3b22e971so897291f8f.0
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 14:02:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112965; x=1797717765; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TpOh71P0sxxJNqrjnLpJimffUZs+xVs2bpFELXEcYTY=;
        b=Y6t5pSLrgEheccOjrqWYjW6sQYT5+GB/qU8efH/anrKfd8D7QyloOn+e3BVXFCWpjy
         21JZRDJFfKUUjo5sevI2mYJPI+bXQ/IdVSkfbVZ45+b83RR5fHJnnwddc/yoWaS6nMiq
         xreIYPN5AwRJNt08QhTyQLSt7bX9CU4x+cGWuc7uk57mbosexnpNa7qy+r+SrTyObidi
         8k6JgToxFqUzdZtmx1noGNptt5YbTtsUGeq2JR6Kv64Cl08hhovKY7UWJDCMCOVsIduS
         /j2Q+Rwq2NLBmIQ1aXX5W++JPlupGNVEu4c3JFmSfquiMyIpW2cZEBDy3Q6CGJ1cFxJB
         3+fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112965; x=1797717765;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TpOh71P0sxxJNqrjnLpJimffUZs+xVs2bpFELXEcYTY=;
        b=dC9S55tNU4enIH3HBOCkwobIHqQlJnxE4hOtrh2+6HlQ8syUZS6M5XkWpHYb/4JGcD
         pBeTw9GQpE/2A7f0BEN4OW7jZS3oY+/spLZZanq+kuN7s5fyHUdbkKSXk5+qQ/tz8ujy
         XLPUM31nOGHA5ZJKaK3PpAP5nOmf1nf/j0+lL6X8RmYC/aLNYgaf6LYALOPc6z1xHBbn
         VwRYwfn76/cs5/Uz11sJgAbLu+OLKpdAQUmk+nABDFjDPXPP18TBAixBPv9NiowE/wPJ
         IuGvJc7n0A0f+U2lE1DDBqZv5noIFXHmARwxtbvAf9YIggBvJO5h3KtvBj9lvSC3aBzz
         CQUw==
X-Forwarded-Encrypted: i=1; AL+hErE6+OxfU/EmtW7sHpr77MzYozeWp3oOpmnJy0hFzDkdnEIgsJumfR1SysxSkxqNcIT7RB32g8rD4YNDBg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGPj3obLj2SvF/1iJzWlG9cVK31pzcdBiwupRkZBVThu7sa5zIJ
	K638Cv24kOTKWcA7PX3URcHIYXK/ylEowy2eSw+8HQFsckPSF3chmXzAl4BdgBmy
X-Gm-Gg: AZFdTZeQZDjcybE0ai0Wq3C8tO7Wfiuh/43MRFz8OUqjY825/H+LSQfNZCr5mQHeZHl
	FMoBM4J2ikKGYsJiU0V0NsTKqN9yW++gy+25nYtFOuRHJJT9ylhaU/KF1nOkd0LEn/LLkwxA4ps
	I3kDIq6OJ4y+ZTTTNDzi+1DSEU2zdgD9G+G6bBBwBAGW7ixGHmiXa7MIjgix23mKn2ibcP73SsR
	ee2MG5VftZqtOjjk3znG0SakpWRevn52LkLxSmKOK5HeTQCMsA4pWcWAW/vIja5vypFEsJ+9OWh
	rt/VWB6U5c6BvyUthT28p0YsGm5WlJnJFTyCrpAa0pN/76jftzdFblChPFvJB6XaRKAPP6S7C7H
	wYcLupfIqKADitJ1QhYRwcXAd6IW41DPLjW5WdiGkIeA4FQBH056ygGJsJjKSEOwKVu086tMq1e
	glhb5HpaHYaIFUJaKOM2hi+/FAIXFFCQeY1ZvEJwZCdpslH8wEutUA5ObTbZlwkv0kos/gpH1pO
	arm9LUx5mP7fSwMWG7q5Lvy6mAr6134aSbiYJcJvP2vbiFptWiMAfRnbT3qCSUN/8DV/NWhyVV/
	h+vBhG0YYEpwUhP5TDwBjfM2+ZLl8h/FIGbHwbkWpGKncNBysoWsFvmiDs3ZUBUH6kB2cm0=
X-Received: by 2002:a05:6000:45c7:b0:4aa:2bf2:4d98 with SMTP id ffacd0b85a97d-4e4e7428e1bmr3315121f8f.29.1797112964599;
        Sat, 12 Dec 2026 14:02:44 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e64c6d92a3sm32466f8f.21.2026.12.12.14.02.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:02:44 -0800 (PST)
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
Subject: [PATCH v5 06/16] HID: ft260: i2c: reduce bus errors and transfer traces print severity
Date: Sun, 13 Dec 2026 00:02:12 +0200
Message-ID: <20261212220222.26874-7-michael.zaidman@gmail.com>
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

The driver logged errors when the FT260 reported an I2C bus error or
when ft260_i2c_write / ft260_smbus_write failed after such a status.
That was meant to flag unexpected failures, but bus scans (i2cdetect,
HWMON discovery, transceiver monitoring, and similar) hit missing
devices routinely and should not fill dmesg with lines such as:

  ft260 0003:0403:6030.0001: ft260_i2c_write: failed with -5

Keep returning -EIO, but print those via ft260_dbg. Still use hid_err in
ft260_hid_output_report_check_status for actual HID/USB transport
failures, which are genuine errors. Its text becomes "failed with %d",
the same as in the write paths.

ft260_i2c_write_read() printed the read offset and the lengths of each
write-read transfer with pr_info(). Print this trace via ft260_dbg too.

Drop the extra __func__ from the new ft260_dbg calls; the helper
already prints the function name.

Signed-off-by: Michael Zaidman <michael.zaidman@gmail.com>

---
v2:
Fix for the issue reported by Sashiko: the write-path messages
printed the function name twice, because ft260_dbg() already prints it.

v5:
The pr_info() to ft260_dbg() change of the transfer trace in
ft260_i2c_write_read() moved here from patch 1 (suggested by Jiri
Slaby). The transport error in ft260_hid_output_report_check_status()
keeps hid_err(); its text becomes "failed with %d". The subject names
the trace too, because the trace is not a bus error.
---
 drivers/hid/hid-ft260.c | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
index 3faf2ce7f681..7c3245a76b89 100644
--- a/drivers/hid/hid-ft260.c
+++ b/drivers/hid/hid-ft260.c
@@ -555,7 +555,7 @@ static int ft260_xfer_status(struct ft260_device *dev, u8 bus_busy)
 	 * to 1, bit 1 is also set to 1.
 	 */
 	if (report.bus_status & FT260_I2C_STATUS_ERROR) {
-		hid_err(hdev, "i2c bus error: %#02x\n", report.bus_status);
+		ft260_dbg("i2c bus error: %#02x\n", report.bus_status);
 		return -EIO;
 	}
 
@@ -589,8 +589,7 @@ static int ft260_hid_output_report_check_status(struct ft260_device *dev,
 
 	ret = ft260_hid_output_report(hdev, data, len);
 	if (ret < 0) {
-		hid_err(hdev, "%s: failed to start transfer, ret %d\n",
-			__func__, ret);
+		hid_err(hdev, "%s: failed with %d\n", __func__, ret);
 		ft260_i2c_reset(hdev);
 		return ret;
 	}
@@ -630,7 +629,6 @@ static int ft260_i2c_write(struct ft260_device *dev, u8 addr, u8 *data,
 			   int len, u8 flag)
 {
 	int ret, wr_len, idx = 0;
-	struct hid_device *hdev = dev->hdev;
 	struct ft260_i2c_write_request_report *rep =
 		(struct ft260_i2c_write_request_report *)dev->i2c_wr_buf;
 
@@ -661,7 +659,7 @@ static int ft260_i2c_write(struct ft260_device *dev, u8 addr, u8 *data,
 		ret = ft260_hid_output_report_check_status(dev, (u8 *)rep,
 							   wr_len + 4);
 		if (ret < 0) {
-			hid_err(hdev, "%s: failed with %d\n", __func__, ret);
+			ft260_dbg("failed with %d\n", ret);
 			return ret;
 		}
 
@@ -677,7 +675,7 @@ static int ft260_i2c_write(struct ft260_device *dev, u8 addr, u8 *data,
 static int ft260_smbus_write(struct ft260_device *dev, u8 addr, u8 cmd,
 			     u8 *data, u8 data_len, u8 flag)
 {
-	int ret = 0;
+	int ret;
 	int len = 4;
 
 	struct ft260_i2c_write_request_report *rep =
@@ -702,7 +700,7 @@ static int ft260_smbus_write(struct ft260_device *dev, u8 addr, u8 cmd,
 
 	ret = ft260_hid_output_report_check_status(dev, (u8 *)rep, len);
 	if (ret < 0)
-		hid_err(dev->hdev, "%s: failed with %d\n", __func__, ret);
+		ft260_dbg("failed with %d\n", ret);
 
 	return ret;
 }
@@ -823,8 +821,7 @@ static int ft260_i2c_write_read(struct ft260_device *dev, struct i2c_msg *msgs)
 		else
 			read_off = *msgs[0].buf;
 
-		pr_info("%s: off %#x rlen %d wlen %d\n", __func__,
-			read_off, rd_len, wr_len);
+		ft260_dbg("off %#x rlen %d wlen %d\n", read_off, rd_len, wr_len);
 	}
 
 	ret = ft260_i2c_write(dev, addr, msgs[0].buf, wr_len,
-- 
2.43.0

