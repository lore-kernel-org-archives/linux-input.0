Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.205.69.214
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135089;
	b=fiiLzNa0M7MHueszLD7uyrDDRcbmJhUI9K5oZrEjfeG/+CXRgOQFzyWByCmnuEhYmIXP
	 ac8SHgo3eN2dh/Y4Wx1X++74ORgtY94yd2P8PeNp04E2qLNgQNslHZIF6CmFiBoNwa/Yt
	 4d7SUkByFu9SwzClQ0wMYHC7i9CXnz1IJAx5/0mVxxzt16R1TZXvs5SZa5W4e/iapMBR3
	 vbpJSnzqweH9Nm6E73YtEzo76RcURqE/Xl87qstEX28cd6bWp0Szm1tvDwIcQefFqVVIg
	 244uUNPlBwhuiGRgoLYeyqtHBX8CkcNDWxMl4Cf53/1I7Px1GNxHvue2hWw4c7P7Tvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135089;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Message-ID:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Feedback-ID;
	bh=Fmhs67AgYKc/fFMnj6kd+kbdrlv7yvvkyA9CKHT4PPs=;
	b=5OVhnpaIksqh96ZqBCibOQas35aOIntsrp9p9O3ZBJxw9+6TeDMBLW//xWSfRHtQFMBW
	 xzuQjxsQbfEtOYL1pFX9ORpiBh93IjOw32543NgIVXupd2SC4C/X0ojbtjUj85S3bH0ZI
	 fzFB+1e9+Yk1qTCZ98hgBSa9MxGycZpUbCH0ClBkoooJoGp532qwvMsFlA44gN3TpjNOI
	 4O0pa3I/nhB4JMqEZc69DPV9Y3tdPp0VbxesB1PFjBApPQVeCrEfb0lGEXx0soNgYkdmp
	 tnW+ZTjt/VSAY8Q6tLbLWzLNl1J9z1HgrgJQmOyZeg0uaLDZ1o36maWZQMbOAGmcZAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nekopon.pl;
	spf=pass smtp.mailfrom=nekopon.pl;
	dkim=pass header.d=nekopon.pl header.i=@nekopon.pl header.a=rsa-sha256 header.s=s1 header.b=d9uE5M4q;
	arc=none smtp.remote-ip=185.205.69.214
Received: from mail.w14.tutanota.de (mail.w14.tutanota.de [185.205.69.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD6D606A32A
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 14:24:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DD6D606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nekopon.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nekopon.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nekopon.pl header.i=@nekopon.pl header.a=rsa-sha256 header.s=s1 header.b=d9uE5M4q
Received: from tutadb.w10.tutanota.de (w10.api.tuta.com [IPv6:fd:ac::d:10])
	by mail.w14.tutanota.de (Postfix) with ESMTP id AC5551B4DAC77
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 15:24:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1796135086;
	s=s1; d=nekopon.pl;
	h=From:From:To:To:Subject:Subject:Content-Description:Content-ID:Content-Type:Content-Type:Content-Transfer-Encoding:Content-Transfer-Encoding:Cc:Cc:Date:Date:In-Reply-To:MIME-Version:MIME-Version:Message-ID:Message-ID:Reply-To:References:Sender:Feedback-ID;
	bh=Fmhs67AgYKc/fFMnj6kd+kbdrlv7yvvkyA9CKHT4PPs=;
	b=d9uE5M4qVg53Wb92LNVu45UtPxst70ioxU3ruQvBVRR79Uq+psXQdne82DZhuRJP
	Ec6Bg9YJUcrtlC3o+d0EzzGO6cvnbfoXCcsO/Iv/LkloD5V6StU6UDlo8PgkidGXPdi
	dSzPsLBLzwMARAToa4Pze0sIXbr8IkaBSFPIBm5ncVBaKpLRATAT5lH8gWnwxp1ZnvI
	kGlX+YJt2oe/xVvMakp8zotRo8lsduu22BR21Pr8N7gIuUzIVefnKJrH8CGhZ45EL1c
	6crbpJGHYahGFwkc2WN/+iUUEE/zNMz/dVh/aa7S90J/tbDuNHhA07fisZZKMVZ52O1
	pZr/gFkMLw==
Date: Tue, 1 Dec 2026 15:24:46 +0100 (CET)
From: Natalia Laskowska <nat@nekopon.pl>
To: "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>
Cc: Nikolas Koesling <nikolas@koesling.info>, Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Message-ID: <P7lzaZL--F-9@nekopon.pl>
Subject: [PATCH] HID: pulsar: add ATK A9 Mini+ and Compx 8K dongle support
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
Content-Transfer-Encoding: 7bit
Feedback-ID: 01132552ba4ad6eef97e3999a4071ddbf87f7bbde2dd5925a6b10ad749dd1f619c18d90bafc86f56123395ac2addfb95aa:018c36acb2cf269ff1fa89517846328c7295cc775c61f42897802065297e4e35aa1d02f5faeab1e59892f530a9d111cc87:tutamail

Add the ATK A9 Mini+ (373b:128e) and the Compx 8K wireless dongle
(373b:1278) to the device table, using the ATK device type already
handled for the VXE R1 SE+ dongle (373b:1085). Both IDs share the
0x373b VID, which hid-ids.h already names after each brand for the
shared 0x3554 VID, so the dongle gets its own USB_VENDOR_ID_COMPX.

Both devices are protocol compatible with TYPE_ATK: the vendor interface
exposes report id 0x08 as a 16-byte input and a 16-byte output report on
usage page 0xff02, so they pass the report layout checks in
pulsar_probe() unchanged. The command framing matches as well: a 17-byte
request with report id 0x08 and the 0x04 battery query, checksummed so
that the first 16 bytes sum to 0x4d, and a reply that carries the level
in byte 6, the charging flag in byte 7 and the voltage in big-endian
bytes 8-9.

Tested with an A9 Mini+ over both its wired connection and the 8K
dongle: battery, charging state and voltage are reported correctly, and
the charging flag follows the cable.

Signed-off-by: Natalia Laskowska <nat@nekopon.pl>
Tested-by: Natalia Laskowska <nat@nekopon.pl>
---
 drivers/hid/Kconfig      | 3 ++-
 drivers/hid/hid-ids.h    | 4 ++++
 drivers/hid/hid-pulsar.c | 7 +++++++
 3 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/Kconfig b/drivers/hid/Kconfig
index d17d960ab..f1628ac48 100644
--- a/drivers/hid/Kconfig
+++ b/drivers/hid/Kconfig
@@ -1391,7 +1391,8 @@ config HID_PULSAR
 	  Provides battery level, voltage, and charging status
 	  monitoring via the power supply framework.
 
-	  Additional supported devices: Kysona M600, ATK VXE R1 SE+
+	  Additional supported devices: Kysona M600, ATK VXE R1 SE+,
+	  ATK A9 Mini+, Compx 8K wireless dongle
 
 config HID_WACOM
 	tristate "Wacom Intuos/Graphire tablet support (USB)"
diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index c40d81841..8f2c1fbb6 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -265,6 +265,7 @@
 
 #define USB_VENDOR_ID_ATK_ALT		0x373B
 #define USB_DEVICE_ID_ATK_VXE_R1_SE_DONGLE	0x1085
+#define USB_DEVICE_ID_ATK_A9_MINI_WIRED	0x128e
 
 #define USB_VENDOR_ID_AUREAL		0x0755
 #define USB_DEVICE_ID_AUREAL_W01RN	0x2626
@@ -370,6 +371,9 @@
 #define USB_DEVICE_ID_CODEMERCS_IOW_FIRST	0x1500
 #define USB_DEVICE_ID_CODEMERCS_IOW_LAST	0x15ff
 
+#define USB_VENDOR_ID_COMPX		0x373b
+#define USB_DEVICE_ID_COMPX_8K_DONGLE	0x1278
+
 #define USB_VENDOR_ID_COOLER_MASTER	0x2516
 #define USB_DEVICE_ID_COOLER_MASTER_MICE_DONGLE	0x01b7
 
diff --git a/drivers/hid/hid-pulsar.c b/drivers/hid/hid-pulsar.c
index a1f0dcda9..d5814a394 100644
--- a/drivers/hid/hid-pulsar.c
+++ b/drivers/hid/hid-pulsar.c
@@ -12,6 +12,9 @@
  *		-M600
  *	- ATK
  *		- VXE R1 SE+
+ *		- A9 Mini+
+ *	- Compx
+ *		- 8K wireless dongle
  *	- VXE
  *		- Dragonfly R1 Pro
  *
@@ -744,6 +747,10 @@ static const struct hid_device_id pulsar_table[] = {
 	  .driver_data = TYPE_ATK },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ATK_ALT, USB_DEVICE_ID_ATK_VXE_R1_SE_DONGLE),
 	  .driver_data = TYPE_ATK },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_ATK_ALT, USB_DEVICE_ID_ATK_A9_MINI_WIRED),
+	  .driver_data = TYPE_ATK },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_COMPX, USB_DEVICE_ID_COMPX_8K_DONGLE),
+	  .driver_data = TYPE_ATK },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_VXE, USB_DEVICE_ID_VXE_DRAGONFLY_R1_PRO_DONGLE),
 	  .driver_data = TYPE_VXE },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_VXE, USB_DEVICE_ID_VXE_DRAGONFLY_R1_PRO_WIRED),
-- 
2.56.1

