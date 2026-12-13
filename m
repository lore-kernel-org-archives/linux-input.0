Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181800;
	b=z3HUWqHFHK0yuQKf7/uJiEWGvH17rwQAEL9RlX2ahK7ZTqJmu5mNSo6qLngIhMCsrI6e
	 8uxev7YQVyxXev6rQIkRAtGFXDN+NW1jSZi+hZyL6ZAk3ZwM5tYgUar/up+BsHhfKdWxU
	 RUVcP/TZ9H00VStPEMfd9+CWKN0M7GXVv1ltO2B+5BYGYf3GviymndmcW4ho5B3i5O8aK
	 guWhYBbnrArH35Lie3P4lcj96KqcumRFw5jREVw1/P97EdpwQ8H2iwSWhfDtXVnHb2dLH
	 ar9XLRUYGgUqBXyjB7VYhYOQbM//KYkmxBUccK88hAjri3n8hyWGJxZM8RuOyRhqj5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181800;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uwntQ8eLXCWyY79IY+hpkWbvNmsuy5V/ID+wq36AZMA=;
	b=ImFY9K76sDoG5nz/may3IFxAjTxHY8aNs+jf7IBu4y2mWZFBbMR3YytUYFmmtwlk3Cdl
	 QDaXCaSD9WUx1y0g3dkR3+0v2zO3oomVlGHU2XYncOCofMfOmVYCz34vfSm9AUnuaRAOF
	 MDiZszlSsDRKM9b1b9w4wLoCEO7tqNJzUEKZdPH9hv7LF+S1rid9GqfjRDi6mLawjjElz
	 497slXIO0FDIw5aAK+L7JWtDce3dKGcB96TOb7zrzM1rbcGC0upK1BFS6RwHWEpWPucQD
	 Ym6YhUlal+DbpBuZ8kpteKSmXGdS+4vfPlTBnLlR3mc/c/ibCEth53wPpa3RndpOgzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fFFVGnyN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31AEB606A31D;
	Sun, 13 Dec 2026 17:09:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fFFVGnyN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 796301F00936;
	Sun, 13 Dec 2026 17:09:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181799;
	bh=uwntQ8eLXCWyY79IY+hpkWbvNmsuy5V/ID+wq36AZMA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fFFVGnyNKPXhGNWzxBjXaL25yOVQkUx7/A5iH07E2JMAUSsR8V5C+s6nQh0urDqb/
	 gm8r6w7nkbp+z5XGENhgtpDUxtLOx4gU0uBTb9qKl4oQqNff4jxR2V5znysRNzNkbh
	 3mJa3YvMRMDti5mndnkiqT8vjXS9Tl5sZ+rz4I8VjOlsLAieZW9SetqXp6e2pzRRqP
	 YxADahaVcomTK5b98kODf3WeZL4Xe3NTrK/1Rr5QX2/Y7gHwbFBo8LcCcDDX84MIQf
	 AUa9TPbTH6iKTgXXJDgNJzAEef7VclOv0iHQmcyFt6Vf24Fg8XR2ZaRJSEYRO6eayC
	 nj8hGus9jK59w==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Stefan Achatz <erazor_de@users.sourceforge.net>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	linux-input@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 5/9] HID: roccat: pyra: Resolve USB device from parent in actual_profile
Date: Sun, 13 Dec 2026 17:08:13 +0000
Message-ID: <20261213170910.3500930-6-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213170910.3500930-1-lee@kernel.org>
References: <20261213170910.3500930-1-lee@kernel.org>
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

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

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

