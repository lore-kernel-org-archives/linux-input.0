Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.77.101.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797767247;
	b=LHZR5E0yyEV68xfkHmHsWLgWx0wE3a7Po6xyv+asB+CfxnVb8OnNSYEJdnLqAnyNczhE
	 /cTH4D7j4k4RHilzB/4EHkox8Kir7WvqACob47dNXOyHp+nuPrcScNJQSx9wzMqbeJA3v
	 aBNGz3Yrbm1eaOdaETWHeY+V4PaWAMMIJv7zavOz358UVCip1htBXEOkXRcjJ9fftyScr
	 Od6RV/c75l9qG4ngcJBk/EKCmLMAdg7jG+tgt0F9J0aDisjgvhDUB172vrdcKJmgE6sEh
	 PRHckIiibh/UmG69OHhc6zQKu53o4UkhDQZOa2IkRDfWkk+c57R6F+8L8JCuqXYU0iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797767247;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-WP-MailID:X-WP-AV:X-WP-SPAM;
	bh=ysgG8SOyYlftoyxhRBdu/jNS8uLzYkuLct0OofR2wwg=;
	b=jtcQCr8i3+jpTfeayWVKgRaWsx50u+925U+bJD1asi0MzFrzTJMzdf8cW+v//bfGGrv8
	 HhuyTJGsfp0NNXE0R4IShBMZco9EaiDpR972j0/Ny5lHCucEFwEsTG3WjVAsONSMaC/v6
	 gQylAiB2u19G+ogOrGjE+bCvsHGv6MaBKN9VA3hjtYyGLx7tHYP8oGhcwvjOJYQQ+IReg
	 VHl+/xJrZ1fVyRD3J4qOJ6//ras+/7bt/SgLuirmy+AUGncuFy6KmVHvqemTadoINKZWG
	 e6FXJLAuxzJ5/8nRQ6eIpvoVyqdjoTWJ4Vy91iEzc17td2AhMhCdtX89QsINhBdnh+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wp.pl;
	spf=pass smtp.mailfrom=wp.pl;
	dkim=pass header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=VA6jyNuM;
	arc=none smtp.remote-ip=212.77.101.11
Received: from mx4.wp.pl (mx4.wp.pl [212.77.101.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F98C606A325
	for <linux-input@vger.kernel.org>; Sun, 20 Dec 2026 11:47:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F98C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wp.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wp.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=VA6jyNuM
Received: (wp-smtpd smtp.wp.pl 40918 invoked from network); 20 Dec 2026 12:47:15 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wp.pl; s=s20261130;
          t=1797767236; bh=ysgG8SOyYlftoyxhRBdu/jNS8uLzYkuLct0OofR2wwg=;
          h=From:To:Cc:Subject;
          b=VA6jyNuM+13+qHoVFY0xUJ2mSaXDkkg9ay3vDxuQOC+4CHMySFfa1gpxBMunXUwCi
           6EupsKrdM7jRjy/82ShRn1JTZcuFAOwLuZehiIYoJV41i87p876A3rM5eteybD1u7G
           wUhK5Ec4nAxWLQU80hhZq4yHNqGJ6KmsjcHnGUmbqOoxCQvSGo48KaL4N7KKdi8Zk1
           PT9frtNgWV3qQLwmvWIK8EEXKmcr6qjGIjsLTzWtjuc421QyKqy414V0bUR8uj+XTi
           CYppWg/R3q+ABhBSWz5SS8xZjdhTZhPmFGB0iXSFiaPtJtffhjPTdXUXzQWwYJLytc
           /7ytNLq6B/LOA==
Received: from monika-vivobook (user-46-112-222-142.play-internet.pl [46.112.222.142])
          (envelope-sender <mikolaj.q@wp.pl>)
          by smtp.wp.pl (WP-SMTPD) with TLS_AES_256_GCM_SHA384 encrypted SMTP; 20 Dec 2026 12:47:15 +0100
From: =?UTF-8?q?Miko=C5=82aj=20Kuligowski?= <mikolaj.q@wp.pl>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] HID: i2c-hid: add NO_IRQ_AFTER_RESET quirk for ASUS ITE5570
Date: Sun, 20 Dec 2026 12:47:01 +0100
Message-ID: <20261220114701.9056-1-mikolaj.q@wp.pl>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-WP-MailID: 14e67f7583e40b9b1557299dc1219dee
X-WP-AV: skaner antywirusowy Poczty Wirtualnej Polski
X-WP-SPAM: NO 000000A [oXOk]                               

The ITE5570 I2C HID controller (0b05:5570) in the ASUS Vivobook S14
(M5406WA), which drives the keyboard RGB lighting, never raises its
interrupt after a reset. The interrupt count stays at 0 for the whole
uptime, so i2c_hid_finish_hwreset() waits for the full timeout on every
boot and logs "device did not ack reset within 1000 ms".

The delay is not confined to this driver. i2c-hid-acpi probes
asynchronously, and do_init_module() calls async_synchronize_full() for
every module that did not request async probing itself. Modules loaded
during that second therefore block until the probe finishes. On this
laptop that includes vfat, needed to mount the ESP, and amdgpu.

Add the device to the quirk table. With the same entry in the i2c-hid
module of a 7.3 distribution kernel, amdgpu finishes initializing
2.65-2.68 s after kernel start instead of 3.72-3.86 s.

Boot tested on the M5406WA with hid.git for-next (7.4-rc4): the timeout
message is gone, the device is registered and the keyboard lighting
works.

Assisted by LLM: a coding assistant was used to trace the delay, write
the change and draft this changelog.

Signed-off-by: Mikołaj Kuligowski <mikolaj.q@wp.pl>
---
Not tested on for-next: suspend/resume. The quirk table entry has been in
daily use with the distribution kernel since November.

 drivers/hid/hid-ids.h              | 1 +
 drivers/hid/i2c-hid/i2c-hid-core.c | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 9134e3ef7..8d0238824 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -227,6 +227,7 @@
 #define USB_DEVICE_ID_ASUSTEK_I2C_KEYBOARD	0x8585
 #define USB_DEVICE_ID_ASUSTEK_I2C_ZENBOOK_KEYBOARD	0x4b42
 #define USB_DEVICE_ID_ASUSTEK_I2C_TOUCHPAD	0x0101
+#define USB_DEVICE_ID_ASUSTEK_I2C_ITE5570	0x5570
 #define USB_DEVICE_ID_ASUSTEK_ROG_KEYBOARD1 0x1854
 #define USB_DEVICE_ID_ASUSTEK_ROG_KEYBOARD2 0x1837
 #define USB_DEVICE_ID_ASUSTEK_ROG_KEYBOARD3 0x1822
diff --git a/drivers/hid/i2c-hid/i2c-hid-core.c b/drivers/hid/i2c-hid/i2c-hid-core.c
index bf54c6102..d0e04eafb 100644
--- a/drivers/hid/i2c-hid/i2c-hid-core.c
+++ b/drivers/hid/i2c-hid/i2c-hid-core.c
@@ -157,6 +157,8 @@ static const struct i2c_hid_quirks {
 		 I2C_HID_QUIRK_DELAY_WAKEUP_AFTER_RESUME },
 	{ I2C_VENDOR_ID_BLTP, I2C_PRODUCT_ID_BLTP7853,
 		I2C_HID_QUIRK_NO_IRQ_AFTER_RESET },
+	{ USB_VENDOR_ID_ASUSTEK, USB_DEVICE_ID_ASUSTEK_I2C_ITE5570,
+		I2C_HID_QUIRK_NO_IRQ_AFTER_RESET },
 	{ 0, 0 }
 };
 

base-commit: 05d8c8475bbbe25471dce23ae7198321c11dc6fc
