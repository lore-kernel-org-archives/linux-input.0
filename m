Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112973;
	b=PfEoKJ8uU5geYFA2fh4NaroV/ZT6vpfP2gTidHtF3TzpECB/6+gFZNJYob+0GAl0yAtn
	 0HKUY/3OX4NsMMf1KKWwoh86kcNGZ5Kaf/4lwd+lxbYm6F3NRS65bgQL1TmDAX+9OIg3k
	 d9slcRCOXndFbtJohx4vCegItyWGjA7hAPvC51ls2OTppQUAMPoofmo2V5JdBkrYP1JCJ
	 mioWCg+PcKf8nYEXzrae2fcNRUmVmxJDKix7MbVyT0/EW4DSNni4R7m8RXVMGDr3LEJLm
	 2oYwXzz8mLxO1mNkQpHO5MUe8MT8rkFTZylV7ZIhUgdJsD3s6PCRDft9t1IQ1u1f21Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AagiKGaxNu1ldZpWcUH6KpzJPBAsCYQWigbCCmz07p0=;
	b=vSDgEh5hACHmsUQv8FmhLkkR9R0lUaMNN8cnEtjwHvxQqNUj2D1ZGgDAbdQAcP5Bau8u
	 Hc6KU7T3r6QTDAZFqczPooPsEJIfDbjJStfehWI8tLDM/woSwZEt/V5phitlDCosoiyRe
	 2uFM59vrnSbtDgwPZbZjh+w4cwnMt5JedJGnWB8UcNMwteohOgUsUsHdOWkP+jwS4uLLx
	 quK0WQx4PRPC4nnE1eqRIu5r/uA8R2QicUJdujF9jzE1DEvar4faPiWsv8uR7ImbUdT6F
	 THM1oZ06EZSyLCYJNTtyZcBU3TwzOzCIuOZacjC3i009OJsNlWyNwifgQOhoD7ZTLWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WjgRON1b;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC520606A681
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 22:02:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC520606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WjgRON1b
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a358881793so1240994f8f.0
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 14:02:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112971; x=1797717771; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AagiKGaxNu1ldZpWcUH6KpzJPBAsCYQWigbCCmz07p0=;
        b=WjgRON1bSYflcC9QM+2x3HUpw0/hp2mn+s82HG4aNDn9hTcu/9eSsgScgdp/JmXZvs
         7kerjaN/aA5G5kdUtrgWr35SYHHGd33d4lvmEb4O2qeUUUBO3rP2BkjywusrmIt1zhJE
         H11/7/MiP/efw1x8qf6TPjBtsyUX44BLg2O4tGb34C8YsaOx2kz0o2AiclXsXF8jxADW
         zHpYIDw1/LWwj+RltIv+5v+XgzvVyl840TLKgTtKLttW8m17J/oaipSX2XAqnpbKpkwy
         mBBxjjQDCde/otjL2MgvsviJNiXH1M19PMOj/DWd1utznjds9BujnhLfrrZt7/u/tEJq
         sqRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112971; x=1797717771;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AagiKGaxNu1ldZpWcUH6KpzJPBAsCYQWigbCCmz07p0=;
        b=1hetWGCCZ9rbwBtgTof9nwDlUWIZxx/TFfNVqzLoNH0/z+HgYzzi5DVKktOjvf7dK9
         yMq1oyJ9E7xF6YOjRZNFpGEv9sF9DCLhbN+diAiJSLoL3hePhN9gb0+hOCNeOpsWwWF1
         8XRwqinhg1Vwd9BZhwDOpZs7Uqk9KX0kNYLGEZMtHb3OL5bhC2/WVHQA5sGsOfEPtcE3
         S8NLPm3LtFkHW6bgsaigxOnkBnWMA5Iivr3tHB3KwHLzTZTJGl4t7+xFdOS1U3E3igum
         Bu0136FzFyOFQ6JdEpKZXXFo7sCbhY4ONFdBMGKJ5LrNFLWuJtP5CFt2KwDjtgkVrSBe
         tHyQ==
X-Forwarded-Encrypted: i=1; AL+hErF67XWzm/4libAsV2TOGtxkTrIc9tg4w17Yui+h4ZQsOmarER8//8nQmQQMUiAQ8uePjbxkwjzIAQdSgA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFzKT0raXBVkI6TXJTaCsncgEokpcBIjXyrbCX+8oeE8wRSG7WR
	ghlCyHJoe7BA/RFG2oAvyMRbh15ysWFtGHqlG3fn7XaOSEkOVX016EgR
X-Gm-Gg: AZFdTZeCxwaLEvlv9gqnz5YOvUp9cGZFcrKpvJ3MdM4zjKaelJNSdlKOldJJpoRH7Db
	jpwoU7UXkyzKM5xu6LozNRJpGOvmv+xDQOm5f2Fi7ipOCBvBX92TWW7r7AGWHRLOeKUeaGAB1jl
	p0J0tg4sR/7qhoPRq6E4oJAO+SnvAV7LXKZBN+rMerRSHpDAk44qVH66HEsY+pB9Vuz9z0eQxL6
	+H4ZdipIVWfTHpMoA5Gx4ULIwd0+82sKJeDa4d5FnIMi6Qg4p7ovCVJ80bDCHNdnT9mtxkw+MEc
	m3L84DgrHydBPfbduCJAch7UulVvOAlPGNbGpS7vbVoUsDhKu+scB2LoR8oSfehXSrFspxkSBsR
	EA39I/WrnRceWusjakjhC+u/Gl0lLrj9gI/xohMQlu/Qbxy0hrptM8mIF8VFuhyou2YcM18ymiV
	jZW81gviFE7K2fTJLRZ0jbMV5yAqmaVXUn5yG35ob9zWOF0sbd95TgAw5aIgF8MjlbOiFA7srKL
	9sSWyw9UFli+CjhWOD7nXofEo8a5HmJ+dj/VjBuJLxwFARvniwCRxa0GPONeyiOuj1DMvhHrkQQ
	soLOD6u+va3du6lNSa33/uTVGNjOw8eBgQm9UzlACvAOOellDKQ=
X-Received: by 2002:adf:e011:0:20b0:4ab:f0ca:853e with SMTP id ffacd0b85a97d-4e4e472a540mr3342574f8f.10.1797112970598;
        Sat, 12 Dec 2026 14:02:50 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e64c6d92a3sm32466f8f.21.2026.12.12.14.02.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:02:50 -0800 (PST)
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
Subject: [PATCH v5 09/16] HID: ft260: group sysfs attrs per HID interface
Date: Sun, 13 Dec 2026 00:02:15 +0200
Message-ID: <20261212220222.26874-10-michael.zaidman@gmail.com>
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

Split the single sysfs attribute group into per-interface groups based
on chip mode (DCNF0/DCNF1):

- I2C-only (mode 1): I2C and GPIO attributes on the I2C HID interface
- Dual mode (0/3): hid_over_i2c_en, i2c_reset and clock on the I2C
  interface; GPIO and UART attrs on the UART interface
- UART-only (mode 2): GPIO and UART attrs on the UART interface

i2c_enable is GPIO-related too: it switches GPIO0 and GPIO1 between I2C
and GPIO, and its store updates gpio_en of its own interface. So it is
on the interface with the gpiochip, the UART interface in modes 0 and 3.

i2c_reset is an I2C attribute, so it is only on the I2C interface and
not in the UART group, which holds the GPIO and UART attributes.

Signed-off-by: Michael Zaidman <michael.zaidman@gmail.com>

---
v2:
Fixes for the issues reported by Sashiko:
- The i2c_enable attribute was missing in modes 0 and 3; it is now in
  the UART group, with the gpiochip.
- The i2c_reset attribute, an I2C attribute, is no longer in the UART
  group.

v3:
The err_register_tty path, which patch 3 adds to ft260_uart_probe(),
removes the UART attribute group of this patch.
---
 drivers/hid/hid-ft260.c | 58 ++++++++++++++++++++++++++++++++++-------
 1 file changed, 49 insertions(+), 9 deletions(-)

diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
index 36b921b8deca..4c6b37452860 100644
--- a/drivers/hid/hid-ft260.c
+++ b/drivers/hid/hid-ft260.c
@@ -1563,7 +1563,7 @@ static ssize_t i2c_reset_store(struct device *kdev,
 }
 static DEVICE_ATTR_WO(i2c_reset);
 
-static const struct attribute_group ft260_attr_group = {
+static const struct attribute_group ft260_i2c_chip_mode_1_attr_group = {
 	.attrs = (struct attribute *[]) {
 		  &dev_attr_chip_mode.attr,
 		  &dev_attr_pwren_status.attr,
@@ -1571,7 +1571,6 @@ static const struct attribute_group ft260_attr_group = {
 		  &dev_attr_hid_over_i2c_en.attr,
 		  &dev_attr_power_saving_en.attr,
 		  &dev_attr_i2c_enable.attr,
-		  &dev_attr_uart_mode.attr,
 		  &dev_attr_clock_ctl.attr,
 		  &dev_attr_i2c_reset.attr,
 		  &dev_attr_clock.attr,
@@ -1579,6 +1578,28 @@ static const struct attribute_group ft260_attr_group = {
 	}
 };
 
+static const struct attribute_group ft260_i2c_chip_mode_0_3_attr_group = {
+	.attrs = (struct attribute *[]) {
+		  &dev_attr_hid_over_i2c_en.attr,
+		  &dev_attr_i2c_reset.attr,
+		  &dev_attr_clock.attr,
+		  NULL
+	}
+};
+
+static const struct attribute_group ft260_uart_chip_mode_0_2_3_attr_group = {
+	.attrs = (struct attribute *[]) {
+		  &dev_attr_chip_mode.attr,
+		  &dev_attr_pwren_status.attr,
+		  &dev_attr_suspend_status.attr,
+		  &dev_attr_power_saving_en.attr,
+		  &dev_attr_i2c_enable.attr,
+		  &dev_attr_uart_mode.attr,
+		  &dev_attr_clock_ctl.attr,
+		  NULL
+	}
+};
+
 static DEFINE_XARRAY_ALLOC(ft260_uart_ports);
 static DEFINE_MUTEX(ft260_uart_ports_lock);
 
@@ -2289,11 +2310,20 @@ static int ft260_i2c_probe(struct ft260_device *dev,
 		if (ret)
 			goto err_i2c_free;
 
-		ret = sysfs_create_group(&hdev->dev.kobj, &ft260_attr_group);
+		ret = sysfs_create_group(&hdev->dev.kobj,
+					 &ft260_i2c_chip_mode_1_attr_group);
 		if (ret < 0) {
 			hid_err(hdev, "failed to create sysfs attrs\n");
 			goto err_gpio_remove;
 		}
+	} else if (cfg->chip_mode == FT260_MODE_ALL ||
+		   cfg->chip_mode == FT260_MODE_BOTH) {
+		ret = sysfs_create_group(&hdev->dev.kobj,
+					 &ft260_i2c_chip_mode_0_3_attr_group);
+		if (ret < 0) {
+			hid_err(hdev, "failed to create sysfs attrs\n");
+			goto err_i2c_free;
+		}
 	}
 
 	return 0;
@@ -2344,12 +2374,14 @@ static int ft260_uart_probe(struct ft260_device *dev,
 	cfg->uart_mode = FT260_UART_CFG_FLOW_CTRL_NONE;
 
 	if (dev->chip_mode & FT260_MODE_UART ||
-	    dev->chip_mode == FT260_MODE_ALL) {
+	    dev->chip_mode == FT260_MODE_ALL ||
+	    dev->chip_mode == FT260_MODE_BOTH) {
 		ret = ft260_gpio_init(dev, cfg);
 		if (ret)
 			goto err_hid_report;
 
-		ret = sysfs_create_group(&hdev->dev.kobj, &ft260_attr_group);
+		ret = sysfs_create_group(&hdev->dev.kobj,
+					 &ft260_uart_chip_mode_0_2_3_attr_group);
 		if (ret < 0) {
 			hid_err(hdev, "failed to create sysfs attrs\n");
 			goto err_gpio_remove;
@@ -2378,7 +2410,8 @@ static int ft260_uart_probe(struct ft260_device *dev,
 
 err_register_tty:
 	if (dev->gc.parent)
-		sysfs_remove_group(&hdev->dev.kobj, &ft260_attr_group);
+		sysfs_remove_group(&hdev->dev.kobj,
+				   &ft260_uart_chip_mode_0_2_3_attr_group);
 err_gpio_remove:
 	if (dev->gc.parent)
 		gpiochip_remove(&dev->gc);
@@ -2486,11 +2519,18 @@ static void ft260_remove(struct hid_device *hdev)
 					   dev->index);
 		ft260_uart_port_remove(dev);
 		if (dev->chip_mode & FT260_MODE_UART ||
-		    dev->chip_mode == FT260_MODE_ALL)
-			sysfs_remove_group(&hdev->dev.kobj, &ft260_attr_group);
+		    dev->chip_mode == FT260_MODE_ALL ||
+		    dev->chip_mode == FT260_MODE_BOTH)
+			sysfs_remove_group(&hdev->dev.kobj,
+					   &ft260_uart_chip_mode_0_2_3_attr_group);
 	} else {
 		if (dev->chip_mode == FT260_MODE_I2C)
-			sysfs_remove_group(&hdev->dev.kobj, &ft260_attr_group);
+			sysfs_remove_group(&hdev->dev.kobj,
+					   &ft260_i2c_chip_mode_1_attr_group);
+		else if (dev->chip_mode == FT260_MODE_ALL ||
+			 dev->chip_mode == FT260_MODE_BOTH)
+			sysfs_remove_group(&hdev->dev.kobj,
+					   &ft260_i2c_chip_mode_0_3_attr_group);
 		i2c_del_adapter(&dev->adap);
 	}
 
-- 
2.43.0

