Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612276;
	b=nlFGXbP0Zh+aiYECqSXqMuSaUgpfNlpBlcva/mnJa3geAcn+mG7gO9FCrZzzZX6cX4FW
	 Hz+/hbMSgslqcI1zKuGs4S5ztRfaZVHvDjpGT7IGkkAHn4xqGxyELCergVXCNL6N8VPzW
	 9k8Zlfo+WSI4NJ7DBVUVTt1Sbd8E0jajejLjo+ct/MgHoOVmVQFj2NI4sg85pMQ7fKrWT
	 1/YK4YUYWYuQ8cGE3+wTVCLoPGjzXM8Y2d3NC6koe/eM0MC6wnRQbYH3fooWv/IaZ0S+S
	 dn2V1XCvs2NY0fD/Gh9MlwhASWGFMMuyB062/vxE5zaJaiH0HZ7s/0kgzRiB1pi8MfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612276;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bWjNjxGfxAc/IDapBcyOs/JF3aVzsgaqrA90p9SJr3k=;
	b=N0KhIZyzyedRl7jWJLDBeKzSbngVYfzwnsvYPM02F6GfYUQr0R2YRACjoB6iVOKzV2Bp
	 /vjnhrZ70xtFTbQQT5TGNbZv3mGgB4Jn3iPFdfUd5ptriUm6RaLujOA5dLUK0bFd+wb4f
	 0UKmDq0hQtPP170obD736r+4GazsLbGPGuTvk1lG4IAS62Gf5yzpRyvyiwg2qNM6lyRvB
	 Gs7KkEplwCr1RCBL+h9iCH7g/MTocG/EJNqBA9zS8ID9pRcct3lbgWrRdRDN3LWMWHbab
	 +gFj7+f1d158JYnPBGSxFbrYZx+j1KWl0cY/lFadih6uRN6mE40MyWRZT39W2Eduzmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=APcyLFct;
	arc=none smtp.remote-ip=162.62.57.87
Received: from out162-62-57-87.mail.qq.com (out162-62-57-87.mail.qq.com [162.62.57.87])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 107D3606A32D
	for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 16:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 107D3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=APcyLFct
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797612269; bh=bWjNjxGfxAc/IDapBcyOs/JF3aVzsgaqrA90p9SJr3k=;
	h=From:To:Cc:Subject:Date;
	b=APcyLFctBubqgDjaqaKDaxAm3LrVBlEthsh0KXmGO4JZhRoSK5BwJ6EWWQw9bfWae
	 24rMvYP8R8vOUJkScvCSivRRU4UuF0JGzjY/xGxWbWbnKA6XwKwzmwYRMJlUebW0Go
	 FCeuGexPy+RTt2dI3GQKbcebmwfULbjJIgL2KwJo=
Received: from szdytom-matebook.sustech.edu.cn ([2001:da8:201d:1103::2a8])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id B1B2E8E9; Sat, 19 Dec 2026 00:44:27 +0800
X-QQ-mid: xmsmtpt1797612267tqp1rrn63
Message-ID: <tencent_C659B931FA85DADE3E2B2D33F310B0489406@qq.com>
X-QQ-XMAILINFO: M+0iS3SE83ai8aRS26aKGGD/vreZrS+4JYyTR+4c1F7aS1rsHMHkI7/NcgTxuH
	 Df8wlo69h1D8Wuj+St5+FqdYrmx2+nagb7gw8tGOAlXk8ykGJrOkPHFlAQ9+D+d0w6YeLA+vodX9
	 yfWGG5MIuQxoPc6rf3KEhgeYX9F6OGWxjJaLz+d4Oh1bOJRpRB14k83urvaVm6WEJi7hcOTBy2IT
	 afqjF7liHeNIL++01wjE5WN55DZelZ2wdNkZEmD/CHlu3KGQAnI+z9fspefZvXQIMxfVWnFBmgZb
	 WOUK5VcLuPd9MXj2hNqL72oUTr6+a1XN1IOqSc8zlQH5Gc/x9tQQIYRo/Y5pgF4mW66e+iXIEsYH
	 9Z/2kPg7e8GFn2LAmTYh2OxdKnHfcxS0z7BXM84xuPNyz8KYSha1txy+yrRBZsiaE4dfJGID35Um
	 Pj/gUxm83uNIb86XLwfmIbEfOS8i6noB/8TzAoed4ZBYl6NZ1pkBLR6XywP4Ultn7iPoyV5HFsBQ
	 +o3ktFxIAEPlTEhOShTmainZIQbhbqEAvVZiwCF0xESj77ACz/SYRRA1Ee8f6k/QUHWridcr3Qwv
	 sb0/a1GGF6M2LIOq67p/DZ4MdIyE95m1wqUftLvwSUje3ezl7wvCa8iZ2jz4Yo88oULwuzHNA6TL
	 KwMPgMrSCFLzv9CaklzLqTkf4svZS0fs8ELqG/Vl1QrkXGW0VWlVhNK3s6T2g9qTb3Yvj05fTsxi
	 +JsPQQLqOtHC0CS2hw/UZfSpuJ2KV9vFlS8vbaywZxdsTgdYms3gJ8IB4jOS6TEcvhHpX6P5E3tU
	 J+hEuJM0oj6r87CaJNF8rCTN3m79j0ZS05YjdnqFJu0F8GkvG6qq0agGsPcf5qCteZOKEKjtfv7g
	 imq5aK2RSuwZcEIvTXu0DSm5H5VVAnKa2eb0lCGWV0PXkRsg7rT3Q8UOJu4SwR/EJ0NMWI8gVApG
	 Y191O70gcw/fOJulL6tg3yJyh3RgWryowQXLP2z8Ofo2IGGcdUcwjctxnCNEKZSpM7Vug+IlXnM7
	 yeOrEq/rYv1kHAoP15W8yBLLV7KEKoicHX5AUkF/i5PGbioyXDoCpbsHkgvps=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Shi Lecun <szdytom@qq.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org
Subject: [PATCH] HID: i2c-hid: wake the FTSC1000 touchscreen on first open
Date: Sat, 19 Dec 2026 00:44:27 +0800
X-OQ-MSGID: <20261218164427.18680-1-szdytom@qq.com>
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

On the HUAWEI MateBook 14 Linux Edition (DMI product name FLMH-XX),
the FTSC1000 touchscreen (2808:5662) acknowledges the initial HID reset
and registers its input devices, but touching the screen after a reboot
generates no interrupts. Another HID reset elicits a reset completion
interrupt without restoring touch input.

Another MateBook 14 owner reported the same symptoms with the same
device ID and restored touch input by reloading hid_multitouch and
i2c_hid_acpi.

Sending SET_POWER SLEEP followed by SET_POWER ON restores touch input
without rebinding the device. The same sequence immediately after
hid_add_device() did not work. In a working boot, a udev worker first
opened the device about 425 ms after the last feature request.

Add a quirk for 2808:5662 to send the two commands on first open, with
the tested 100 ms interval between them. Serialize the sequence with
resets and avoid repeating it on subsequent opens. If waking the device
fails, return the error and allow the next open to retry.

I used OpenAI Codex to help diagnose the issue, instrument the driver
and draft the patch. I tested the touchscreen and reviewed the change.

Link: https://discussion.fedoraproject.org/t/fedora-42-on-huawei-matebook-gt-14-touchscreen-didnt-work/154765/2
Signed-off-by: Shi Lecun <szdytom@qq.com>
---
I tested this on a HUAWEI MateBook 14 Linux Edition (FLMH-XX) with
BIOS 1.20 and Arch Linux 7.3.7-arch1-1. Touch worked at the login screen
with the instrumented driver and after a reboot with the patch below
applied to 7.3.7 without instrumentation. GET_REPORT for features 5 and
12 returned -EIO on both working and failing boots.

The sleep and wake sequence took about 169 ms on first open, including
the driver's existing wakeup delay. I have not measured the minimum
sleep interval or tested whether a delay alone after probe would suffice.

I based this patch on v7.4-rc7 and compiled i2c-hid-core.o with W=1
on both v7.4-rc7 and hid/for-next (05d8c8475bbb).

 drivers/hid/hid-ids.h              |  3 +++
 drivers/hid/i2c-hid/i2c-hid-core.c | 27 +++++++++++++++++++++++++++
 2 files changed, 30 insertions(+)

diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 85902527f3cd..af6b1d7b36c2 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -526,6 +526,9 @@
 #define USB_VENDOR_ID_FLATFROG		0x25b5
 #define USB_DEVICE_ID_MULTITOUCH_3200	0x0002
 
+#define I2C_VENDOR_ID_FTSC		0x2808
+#define I2C_PRODUCT_ID_FTSC_5662	0x5662
+
 #define USB_VENDOR_ID_FUTABA            0x0547
 #define USB_DEVICE_ID_LED_DISPLAY       0x7000
 
diff --git a/drivers/hid/i2c-hid/i2c-hid-core.c b/drivers/hid/i2c-hid/i2c-hid-core.c
index 896ce29e7647..275dc4f2c3e4 100644
--- a/drivers/hid/i2c-hid/i2c-hid-core.c
+++ b/drivers/hid/i2c-hid/i2c-hid-core.c
@@ -52,6 +52,7 @@
 #define I2C_HID_QUIRK_NO_SLEEP_ON_SUSPEND	BIT(5)
 #define I2C_HID_QUIRK_DELAY_WAKEUP_AFTER_RESUME BIT(6)
 #define I2C_HID_QUIRK_RE_POWER_ON		BIT(7)
+#define I2C_HID_QUIRK_SLEEP_ON_FIRST_OPEN	BIT(8)
 
 /* Command opcodes */
 #define I2C_HID_OPCODE_RESET			0x01
@@ -66,6 +67,7 @@
 /* flags */
 #define I2C_HID_STARTED		0
 #define I2C_HID_RESET_PENDING	1
+#define I2C_HID_FIRST_OPEN_DONE	2
 
 #define I2C_HID_PWR_ON		0x00
 #define I2C_HID_PWR_SLEEP	0x01
@@ -155,6 +157,8 @@ static const struct i2c_hid_quirks {
 		 I2C_HID_QUIRK_DELAY_WAKEUP_AFTER_RESUME },
 	{ I2C_VENDOR_ID_BLTP, I2C_PRODUCT_ID_BLTP7853,
 		I2C_HID_QUIRK_NO_IRQ_AFTER_RESET },
+	{ I2C_VENDOR_ID_FTSC, I2C_PRODUCT_ID_FTSC_5662,
+		I2C_HID_QUIRK_SLEEP_ON_FIRST_OPEN },
 	{ 0, 0 }
 };
 
@@ -850,6 +854,29 @@ static int i2c_hid_open(struct hid_device *hid)
 	struct i2c_hid *ihid = i2c_get_clientdata(client);
 
 	set_bit(I2C_HID_STARTED, &ihid->flags);
+
+	/*
+	 * FTSC1000 acknowledges RESET but may not report touches after
+	 * boot. Sending SLEEP and ON immediately after hid_add_device()
+	 * does not help. Do it once when input reporting starts instead.
+	 */
+	if ((ihid->quirks & I2C_HID_QUIRK_SLEEP_ON_FIRST_OPEN) &&
+	    !test_and_set_bit(I2C_HID_FIRST_OPEN_DONE, &ihid->flags)) {
+		int ret;
+
+		guard(mutex)(&ihid->reset_lock);
+
+		if (!i2c_hid_set_power(ihid, I2C_HID_PWR_SLEEP))
+			msleep(100);
+
+		ret = i2c_hid_set_power(ihid, I2C_HID_PWR_ON);
+		if (ret) {
+			clear_bit(I2C_HID_FIRST_OPEN_DONE, &ihid->flags);
+			clear_bit(I2C_HID_STARTED, &ihid->flags);
+			return ret;
+		}
+	}
+
 	return 0;
 }
 

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24

