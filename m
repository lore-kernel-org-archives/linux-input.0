Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797134925;
	b=uITyfPjvzxJ2mhYpcRbe1Fv25uVq34/uIDaUEcVHwygTWnOm+ccwnRLA/ArZ22ixZhzl
	 XqZ7lYifnwfqzIh05Isi8oUmlitnZSfPRvC6FzSyeLfkyM1HRQj4BqMFiyH/wXBKxYZuv
	 1uaDpQxnXRn5tFVRpnXz3+Qb//0MgUdiL3JX0na0L/zeIdqu4Iit2iIDEQFHLmO491TTq
	 SpcOu4ft824EqHSNBAUefDY/MgCvScCsz/wclEmMa13bOn+zYp0YiZ+SNkiu0m20KJR4i
	 ED4KSNxM0HDm4dmE4324rcIniPg7eZhACtA4XJUcRCOaa9f4IK3MmUeozTjBKf+O42w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797134925;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=UPJATVxIxmRBQjhJ4wOfOv6nTKp0EX60zg9BlL9pkfE=;
	b=LDwCtJkrR4OC03FFyJL/o4BcL0VsLalIXvgxRrDo04oIqFqQmLvNgGyXOYpgbV05mB53
	 6YUunCx4V5IKWVoE0VQ2dHBgUY8CmXVFath5QLb2+XGnccuBpiaRbWTyt2Ku+K3snSYEH
	 c/75HxV8JoB5akQq4KLzyqIsVjWb8Jh4aFNQw8fFGjKmWp1Wlz8KWkOdOUgWRaWyjmvVV
	 qgd++iTB7yCn5i5Ap9xQsMkrO4jO1O1HItmv1eN0raZgajkQkfCDWddHHCYpvaGsuMq3J
	 zlhJb8lGB95Y5Zw088IA8t/Jvlx+6/b6xd8OpT2yJc8i03B1V+xFDHOum1Q6JpWFMFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=msh.ge;
	spf=pass smtp.mailfrom=msh.ge;
	dkim=pass header.d=msh.ge header.i=@msh.ge header.a=rsa-sha256 header.s=protonmail3 header.b="nN2t/Lbs";
	arc=none smtp.remote-ip=185.70.43.23
Received: from mail-4323.protonmail.ch (mail-4323.protonmail.ch [185.70.43.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 467B7606A32F
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 04:08:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 467B7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=msh.ge
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=msh.ge
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=msh.ge header.i=@msh.ge header.a=rsa-sha256 header.s=protonmail3 header.b=nN2t/Lbs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=msh.ge;
	s=protonmail3; t=1797134923; x=1797394123;
	bh=UPJATVxIxmRBQjhJ4wOfOv6nTKp0EX60zg9BlL9pkfE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=nN2t/LbsdiUXS7TI0hFzJY7VG8/2Z+irLm6D/PNSwdh/cxtP0zXOMtL0FPwKIVHZO
	 q6jnLNxfYVfdFV0zuEWNSYguBBrlYJ3K9j6yOj4c9Gs0qWMKz63QxLA15a7I3IX/mo
	 JS5d7q3YqcfIOzMYUCZnMbWgrAdSsbuccTISSO23AteZIpCa4uwmy5bah+RtSx18xo
	 d/KjwyKflXOQqlBOPOAM7exPrJQcXeZ1AuBkrlukGvucvB0wv1+qTcyJqu5LdlTkJ5
	 7vnpfBvKyXkWIZI9Nuj53ZIzjPny9WUMFV4Ugz0b2IzoevcxNoPU1M57wr1os2Gm5R
	 iz3oCuEk8d2ow==
Date: Sun, 13 Dec 2026 04:08:36 +0000
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
From: Mirian Shilakadze <mirian@msh.ge>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, Denis Benato <denis.benato@linux.dev>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, "Derek J. Clark" <derekjohn.clark@gmail.com>, Adolfo Rodrigues <adolfotregosa@gmail.com>, Wankey Cheng <chengwq@flydigi.com>, Mirian Shilakadze <mirian@msh.ge>
Subject: [PATCH 2/2] HID: flydigi: add Apex 6
Message-ID: <20261213040946.80995-3-mirian@msh.ge>
In-Reply-To: <20261213040946.80995-1-mirian@msh.ge>
References: <20261213040946.80995-1-mirian@msh.ge>
Feedback-ID: 170041685:user:proton
X-Pm-Message-ID: e2574d29eef5a0d910163f3395fe262cffe013c1
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

The Flydigi Apex 6 (37d7:2502) uses the same vendor protocol as the
Apex 5, on a HID interface with usage page 0xffa0. Add it to the
device table.

Unlike the Apex 5, its reports are unnumbered and 32 bytes long,
and its replies end with a checksum, which the driver ignores.
It is of the new protocol generation, so its battery level is 0-10.
The driver already handles both report forms, detects the generation
with 0x07 and finds the vendor interface by usage page, so nothing
has to change.

Tested on an Apex 6 Pro (firmware 9.0.7.6) over the dongle and the
cable.

Tested-by: Adolfo Rodrigues <adolfotregosa@gmail.com>
Signed-off-by: Mirian Shilakadze <mirian@msh.ge>
---
 drivers/hid/Kconfig       | 6 +++---
 drivers/hid/hid-flydigi.c | 1 +
 drivers/hid/hid-ids.h     | 1 +
 3 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/hid/Kconfig b/drivers/hid/Kconfig
index 7a70624a3..d6e1ae712 100644
--- a/drivers/hid/Kconfig
+++ b/drivers/hid/Kconfig
@@ -390,9 +390,9 @@ config HID_FLYDIGI
 =09depends on USB_HID
 =09select POWER_SUPPLY
 =09help
-=09  Provides battery support for Flydigi Apex 5 controllers over their
-=09  USB dongle or a USB cable. The battery is exposed as a power supply.
-=09  Gamepad input itself is handled by the xpad driver.
+=09  Provides battery support for Flydigi Apex 5 and Apex 6 controllers
+=09  over their USB dongle or a USB cable. The battery is exposed as a
+=09  power supply. Gamepad input itself is handled by the xpad driver.
=20
 =09  To compile this driver as a module, choose M here: the module
 =09  will be called hid-flydigi.
diff --git a/drivers/hid/hid-flydigi.c b/drivers/hid/hid-flydigi.c
index 687170ff4..5e812cd7d 100644
--- a/drivers/hid/hid-flydigi.c
+++ b/drivers/hid/hid-flydigi.c
@@ -535,6 +535,7 @@ static void flydigi_remove(struct hid_device *hdev)
=20
 static const struct hid_device_id flydigi_devices[] =3D {
 =09{ HID_USB_DEVICE(USB_VENDOR_ID_FLYDIGI, USB_DEVICE_ID_FLYDIGI_APEX5) },
+=09{ HID_USB_DEVICE(USB_VENDOR_ID_FLYDIGI, USB_DEVICE_ID_FLYDIGI_APEX6) },
 =09{ }
 };
 MODULE_DEVICE_TABLE(hid, flydigi_devices);
diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 761a6bb6b..4976aae63 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -539,6 +539,7 @@
=20
 #define USB_VENDOR_ID_FLYDIGI=09=090x37d7
 #define USB_DEVICE_ID_FLYDIGI_APEX5=090x2501
+#define USB_DEVICE_ID_FLYDIGI_APEX6=090x2502
=20
 #define USB_VENDOR_ID_FUTABA            0x0547
 #define USB_DEVICE_ID_LED_DISPLAY       0x7000
--=20
2.56.1


