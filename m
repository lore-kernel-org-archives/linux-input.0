Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933878;
	b=t1u08phW2EwLYPfdB1guhQQFXQ69dJwTjaBn+BqSQIx4PUMqaooLwQvOpeVfQzp2pWqt
	 mARMkyIMIVE92KymP/wIrzzpkHgLAMGmXysgXarzFv1frpzv6LmB7uhKNO8mlB4x5c8dn
	 dZ7NQlLURe6DNq6N6T8OW5gyml4dZ2cZWQl/6/J8EPp972rtzKgYseammDnLQR3o30g7/
	 Dcv5yWgBsotnCvQDiQVJmZTkwymxp5p04DqblrWRK7LKD0jJGzJlKfA4o2QpHiunOehSG
	 RdycoTgOko71OX5udcZrYKI7wP+1x/oVF1xp/IY/jpzAWG+xDA73uz9v6GBzPIdi2UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933878;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QTLFz5pv+1mid5OVrDpub1nV0yEkVlL/PXZmmlq0dzw=;
	b=E84YXeXoGr9mqtboJXlxWWEjsxZlW3XcCiE0EH0IbpXhVM4yrdYo2K039EKrpsZqXaLl
	 krbBlY/0pHvBIVj3NQbJTnwB8pyttBVK1mWpi3y3qqKaQ1jzze4SNRamxQUMjtBTwG3Bv
	 ARMBQTY/KY17mYNw5zelJN1W19eF8xGXVmmWbVQMQi9RZfZc+kJvMfEufZhb9oeTqF9eA
	 lldIHLY12AhAsPxLc7/UBEGxu4UZ7L4WUjZVtcE4h1WYv5r2s55jEsaD7SGy4fIcA9fag
	 cIDYVXrs457ZULYKnXzzuKMtdO0FZ7QFqJwQ4SsJNRlY5r/Ft3CpXfNZL1o/eOBbrEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mQk86daa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BEF8606A325;
	Thu, 10 Dec 2026 20:17:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mQk86daa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE8801F00A13;
	Thu, 10 Dec 2026 20:17:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933878;
	bh=QTLFz5pv+1mid5OVrDpub1nV0yEkVlL/PXZmmlq0dzw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mQk86daaeh3aHvs8rdxUnWU5OyHJSqiAKyktj0W++Gq7emS2u8PsM9s0l2e2UX4cI
	 Sc7xysgTwmrNxoBj4rOIKLzNzg1tf6eCMagTgoZMyFrpAbsBwJspc/E0W4soBNYnYS
	 mSiVfH5agUkWqKpSjyIZx3rqYVT4e2YM9hIWEuYi/EooarTyNrlTazuNyOZaw6JKBM
	 c3r1dHXmLONwuNW4LT+NVs8C1WqmfXArIZa3vkXOmGT6KvojXhMLbsMMjgZmtyW+mA
	 YBoV3q3j9gGChP2YhNIKu0K8bon9Do6/KWc80TOP0/Vbg2j2h75jt6Ipe5U6euNtQm
	 2ppQAMdxtqy6A==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Stefan Achatz <erazor_de@users.sourceforge.net>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	linux-input@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [RESEND v2 05/10] HID: roccat: pyra: Resolve USB device from parent in actual_profile
Date: Thu, 10 Dec 2026 20:16:16 +0000
Message-ID: <20261210201714.3623433-6-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210201714.3623433-1-lee@kernel.org>
References: <20261210201714.3623433-1-lee@kernel.org>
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

pyra_sysfs_show_actual_profile() is a sysfs attribute callback on the
roccat pyra class device, whose parent is the HID device and
grandparent is the USB interface.  While it resolves pyra via
dev->parent->parent, it passes dev directly to to_usb_interface(),
casting the HID device to a USB device and passing the corrupted
pointer into roccat_common2_receive() and usb_control_msg().

Walk up to dev->parent->parent first, matching
pyra_sysfs_show_firmware_version().

Fixes: be34380ef818 ("HID: roccat: cleanup of pyra module")
Closes: https://sashiko.dev/#/bug/linux-070d5d7b-29ab-4451-90bf-175ada0a81e9
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/hid/hid-roccat-pyra.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/hid/hid-roccat-pyra.c b/drivers/hid/hid-roccat-pyra.c
index 44c2b416f2db..b3dde2998850 100644
--- a/drivers/hid/hid-roccat-pyra.c
+++ b/drivers/hid/hid-roccat-pyra.c
@@ -290,11 +290,14 @@ static DEVICE_ATTR(actual_cpi, 0440, pyra_sysfs_show_actual_cpi, NULL);
 static ssize_t pyra_sysfs_show_actual_profile(struct device *dev,
 		struct device_attribute *attr, char *buf)
 {
-	struct pyra_device *pyra =
-			hid_get_drvdata(dev_get_drvdata(dev->parent->parent));
-	struct usb_device *usb_dev = interface_to_usbdev(to_usb_interface(dev));
+	struct pyra_device *pyra;
+	struct usb_device *usb_dev;
 	struct pyra_settings settings;
 
+	dev = dev->parent->parent;
+	pyra = hid_get_drvdata(dev_get_drvdata(dev));
+	usb_dev = interface_to_usbdev(to_usb_interface(dev));
+
 	mutex_lock(&pyra->pyra_lock);
 	roccat_common2_receive(usb_dev, PYRA_COMMAND_SETTINGS,
 			&settings, PYRA_SIZE_SETTINGS);
-- 
2.56.1.987.g2ec0ab4260-goog

