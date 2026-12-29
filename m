Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798549960;
	b=XM3FZDkvtqI87j7zvbP49u1HBY7V5uJ9TzjM9r8UPCuzYxWlmlHaBCI4Fc0lUX6QUS86
	 H3LYURH7wl5R5/fmEc6rhDsQFXSIkJQ9+N7rAOq8yLHIQ1tEdYt0D7wRhsha46sLsYjb3
	 lUt3UM0Vvj5/lAFU8/VRsMAhrxZNh18/KOrp22pV+rOWYtceoyXEQinnTNIpNws1ECEvU
	 dEC4p85kWd0SHBvaxOqWFFUOVcVnip104rqjYYy7nXjOz85oAYv0EFhxoWm9MmT2zOvSL
	 A5dtGS1dT7vPcmb66+ZA6tDyKyI/vUYboKhNN3fiMu5mOpUYZo6Q1u69TwNwyyT9KIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549960;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FT/feb3AS/pob0Kf2RTutzzQAInMRv9r6nDKWLX+oNU=;
	b=K29Nfy6WQSOdYQLjC6sHv9ZUbaBE+MgWKQkQYFuF8NVqTBg0P4EZS2xHrw4Fxc4yEm+N
	 LECYWj6hf6UEVp60gnvjWVBAoxl6vM9RCoqgQSByQwQvoLTsTM5Wf6byI9k8sAZHrNaww
	 imOwQpvPbjF5ybIcjnEc0KNL3Kt8hnXLmGyaQbaUL/+oeduGZXOBnX5wgsldvAypk2ejM
	 vwnGY5zkzo/GZIc58KtLQpPfU3njVLvnOYf9RyzujxmH48VZiaGxvKxOF9patqVxPJKCe
	 QvdHs5MmwKoRC4AT7vruLesd/Xev41vPxAowYqAvC2cR1k5WkbWO9woNJm+ddQRB1Hw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xs22O0fe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5005E606A31F
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 13:12:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xs22O0fe
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798549959;
	b=yUpgiMMBij+HW0eQfncQ9uZgOvGtCJ+6sbWGm4mr51ZVoWqKJ+owEzr4wHlh/WV0oUl+
	 KY3ltN3cyB0EP4ebB+GB2HEaRee64dzJTembrTUUejV3mzGyJXYTVv8l9XXxrL1sDN2dB
	 Pbvl/b0lIOz369hxFgsMKatYzrgR9WHc67cVt0b2Ro1bJc4xy7stAxp2SQXRiqQ5S7kAW
	 OWvqgB6I1QIvOjqgchewGwt7Ez2wbFX2676yxUvRC/Hx5XcK3VvEQZRHYymiTBulln2hQ
	 q5M6Y50BE/Dvz0u2xhZ04of8qLJqFQ/52fcBmHm0j4SlgWlOcmK7T/IvTv9QTJ10ehA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798549959;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FT/feb3AS/pob0Kf2RTutzzQAInMRv9r6nDKWLX+oNU=;
	b=M3EObkbXEvB3PApMLtJC3AXzBEwVdpr78bZbQk6Ln3TyLsK9WnOnvXqPY/xqdUd8fzrN
	 lgwd7w//a3BFJCRfsiAcBAPfBO+pUVyPzi7HkyUt5Uom3euOygTwbf+Aro2XAgXFSPfDR
	 cvTIBwCMj5jIUK/n2zx+fpGAps2Ox8SN7MjJPACVz7jE/uV53w2olceIpyU+IumtUgVZh
	 Q+6djq7prf/ywtrhlt1zleEYucpw4ELX57KowPF6w/qizqpn9VnvJli8Q1G6K57Bt18b1
	 wRX/tmsjV2IG8wJCeQxOhOgy4czKqadgNiR7aqVnc2qYJ+6AoauEOqPPCS8Krl8rGNw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 712EA1F000D9;
	Tue, 29 Dec 2026 13:12:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798549959;
	bh=FT/feb3AS/pob0Kf2RTutzzQAInMRv9r6nDKWLX+oNU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Xs22O0feouI2TDbipH84nqiGXOUKhz33Ym6ijlAE1Fg0cLAXKnrFNE5FIo1NbmES8
	 WjjacDhUX/ZHrpM4liblJQVtNOM2JhD9REDf7GW+fMBx2YmWDZxmsAjF+ljkNSLBCH
	 Q6u80qOU2T/4D9CueUb5Tv8HKBDTz99k+Panrn0cTB4b3DT/7IJZSMXQHC8fRPGupI
	 WeUO6aVhfBte2XsdpfslUKYbao4raHOVU2/KdF/FJhd/6kIJTWc7UYMi8Gri0xpdPh
	 57tkQgFjvbVPtS/AF4Wdv1nprdt3P/12s2qghjtgCu6gyx2upf/hfqkGFHIwZCRING
	 PruunDo4wlB/w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D9BD9586A5;
	Tue, 29 Dec 2026 13:12:38 +0000 (UTC)
From: Nomophobia via B4 Relay <devnull+contact.nomoworx.com@kernel.org>
Date: Tue, 29 Dec 2026 15:12:38 +0200
Subject: [PATCH] HID: logitech-hidpp: add Logitech G515 LIGHTSPEED TKL over
 USB
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-logitech-g515-v1-1-cc6206adef2d@nomoworx.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqAIBBA0avErBNUMqqrRAvT0SaiQiuC6O5ZL
 d/i/wsiBsIITXZBwIMiLXOCyDMwg549MrLJILkshZQ1mxZPG5qBeSUUM5VDzguuhLaQmjWgo/P
 7td3vuPcjmu2dwH0/qk3R1XEAAAA=
X-Change-ID: 20261229-logitech-g515-c8fe004051ad
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: =?utf-8?q?Filipe_La=C3=ADns?= <lains@riseup.net>, 
 Bastien Nocera <hadess@hadess.net>, linux-input@vger.kernel.org, 
 Nomophobia <contact@nomoworx.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798549958; l=1444;
 i=contact@nomoworx.com; s=20261226; h=from:subject:message-id;
 bh=VAAnYJ9iwW3Rd+EuY+JxHxkZeTx5tPkKG1TE2OEFTIk=;
 b=5QutGtRgwKDU3Ky5w9TSaHKygZ54xThhVfedAPt4RniZApKh7WopfbMmML9yCuQsn37t5tOv5
 hp3p7ZfCpPrDx0bDeBoIaHWqJTDHEBpf5d1XMk/2BuiCD6QPu+mpJIF
X-Developer-Key: i=contact@nomoworx.com; a=ed25519;
 pk=hQvTQc7WNSrJe3vY0txgvhr+orcqicepfVlWPN4L5S4=
X-Endpoint-Received: by B4 Relay for contact@nomoworx.com/20261226 with
 auth_id=1999
X-Original-From: Nomophobia <contact@nomoworx.com>
Reply-To: contact@nomoworx.com
Content-Transfer-Encoding: 7bit

From: Nomophobia <contact@nomoworx.com>

Add the USB product ID (046d:c355) for the Logitech G515 LIGHTSPEED TKL
keyboard so hid-logitech-hidpp binds to its HID++ 4.2 interface when
connected over USB.

Tested on physical hardware via new_id and USB replug: all three USB
interfaces bind cleanly (keyboard input, consumer keys, and HID++ 4.2
battery reporting with serial, capacity, and charging status via UPower
and KDE Plasma).

Signed-off-by: Nomophobia <contact@nomoworx.com>
---
 drivers/hid/hid-logitech-hidpp.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/hid/hid-logitech-hidpp.c b/drivers/hid/hid-logitech-hidpp.c
index 573ba7055..b32f1c45f 100644
--- a/drivers/hid/hid-logitech-hidpp.c
+++ b/drivers/hid/hid-logitech-hidpp.c
@@ -4955,6 +4955,8 @@ static const struct hid_device_id hidpp_devices[] = {
 	  HID_USB_DEVICE(USB_VENDOR_ID_LOGITECH, 0xC091) },
 	{ /* Logitech G915 TKL Keyboard over USB */
 	  HID_USB_DEVICE(USB_VENDOR_ID_LOGITECH, 0xC343) },
+	{ /* Logitech G515 LIGHTSPEED TKL Keyboard over USB */
+	  HID_USB_DEVICE(USB_VENDOR_ID_LOGITECH, 0xC355) },
 	{ /* Logitech G920 Wheel over USB */
 	  HID_USB_DEVICE(USB_VENDOR_ID_LOGITECH, USB_DEVICE_ID_LOGITECH_G920_WHEEL),
 		.driver_data = HIDPP_QUIRK_CLASS_G920 | HIDPP_QUIRK_FORCE_OUTPUT_REPORTS},

---
base-commit: 2bab49aaaa1c97aa7bb5a8ba8cbf80d2019981f1
change-id: 20261229-logitech-g515-c8fe004051ad

Best regards,
--  
Nomophobia <contact@nomoworx.com>


