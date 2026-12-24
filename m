Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798132582;
	b=LZeFLOBtosxWyU0mOjDe45zwsTlDGBmqWpOE80MagaiKX43IIRsOYblyxcB8cDbzpSTC
	 zQKIOVPhOsEJB8NzTDjYvwe+eaPn43Z0VK1g+gD1wJrA9jDeQzwsMSnFaT8HGFiMEfuDm
	 DKx83GGNCLbZpNwLhpIVS7bSEJ2UaL79nznugs4jtWWSnhU37B262sq02G4SMgho96fIv
	 RFUrLquxNE5oo7/kHcbhp8a1gsgiY/zZdMmkrV0gJ+HKunbClHwAmUMdy6/tp7j0psRFl
	 QUxBODoR8jvEl1BwswhivCxfgOVidsKgYTgLFy3EqOcW6ad9b9edY2hP6ouY9dIfuuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132582;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Qw7iuGeJUH8nDk10Aq1wS04VjERX/ZhFc4AGiQ1H7E0=;
	b=ZefQSySc3vkqk5BmTy+DoswVDETT32IG/cnZku7fjXSdxYRxfDgPfdj0txMwwYZyvGdX
	 jeMJYzDLwhkuAlY4f3VecVIY4UgXyCPSd5l3/A9KrB+SgBr8pqvuSB9XRQsNJMpYaX2hJ
	 F0tlh7aDoOOII3yx9+JUGQT+XKTJT4kxdhytZ7yscVTPVGN1n3tqf25MRn8wERfmZV+jA
	 1UxHRZ2dEDtq3iv13Xga7PKqsJI1kTJFvNdKsfpE3Et5nY3IJPdhnpj4mBOU+uw/18qmv
	 CI84dijz/YCUtPn14rGQj/jdbsPY4I/RU0erxt2idNKu17EW0+9kXLAZvVY81XzF3Hw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4jgM5ZO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 524EE606A321;
	Thu, 24 Dec 2026 17:16:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4jgM5ZO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798132581;
	b=CLW+NOO8C1YybU3ifMAq931r4wCzJd3ENMaxXNArbWrpvXVGqJHLJJs3idYKG5bTmdfB
	 gRn7WEJBv7YwGfKnv/F82keWCKqtLsC5iGAjXZoGaWPn4kLbPd27cCd316WuQ0Yp7hxTw
	 V9owPiGWGoESvX7RWI5g6xpMhTJn2lcXZsolku98LIMzCEd8IM8KZZKaax+JvoNcRfJJC
	 dwpBNqjsxiZrzY+M4QDQUe3A7xOD73Ex7kORKpvV0fQVIEKSS+1A2t8/2YxlJFj8L4WAW
	 1+fl8TmhYAQZMEMuOUZzB/66/053YjN/CFr8xn88kXHkQBHzrttjmwdxbjdDcu4Zw9A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798132581;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Qw7iuGeJUH8nDk10Aq1wS04VjERX/ZhFc4AGiQ1H7E0=;
	b=T1ZeCaoh4u5Wf6Q33iMEZRvN1SwBJUYiPzizHqPeZNMlFnGzza4GyrD55lFMkf4uDpdi
	 XgSpfJJjkUG+kGPhwzMkQhihoaITxQ5zkCOR2ikYjctlbOJ5qSy8NMO0gDik6uklchzaU
	 tfqzUKOHFspU8Y+AKaILNbqP+F/BD+trudzGo/x66rzgawZ9I9W2YC2QPGEJG2yAFXiPI
	 Yrz3OOduNlhhbbsN/iY7tKKTFVED0QP/tTCVhjhQvlkljjMFkFDSa/bSH+Z8LDUNG3SyU
	 3YZndX/Ff9rUPlqqv/UDxdB0fxtfv52UqXXV8RxgmZJFYhRxyxMXYKIsKWnoQEE7ojg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AEE8A1F000DE;
	Thu, 24 Dec 2026 17:16:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798132581;
	bh=Qw7iuGeJUH8nDk10Aq1wS04VjERX/ZhFc4AGiQ1H7E0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=W4jgM5ZOBYlWInNJ4AwXMmvpKkY8i3EDSXXESRVFF4HT9+RAn2e2fgKgLDovr/Dii
	 J85sFeRiAoV47MgmI+bc321VVF3Eyh56sIdRDT9q0P3DV3btcNxFa/aNlF62+OKmdO
	 Ogx8GU1v5n7YVKhbqO2k1v+WLuNes+j/21J8gV48rPjhfS7QRSFVno/hCi72rWsRGV
	 rcwMGeYo2yj3VLlml1ndC6iiOD2j/GzrKc+aLInjdSiVSTDbhGYeQ5mElg22j2YvP7
	 ZDB50UhMKiKraRijyeR9F34TM2a3u2qDWGpeQc/YSMZKH3qDAv6qO+AyCcvqz0LH5z
	 qzxsZjqUyfEAA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3BF1C5763A;
	Thu, 24 Dec 2026 17:16:20 +0000 (UTC)
From: Nizat Mikayilli via B4 Relay <devnull+nacht.dxdmail.cc@kernel.org>
Date: Thu, 24 Dec 2026 18:16:19 +0100
Subject: [PATCH v2 5/5] Input: s6sy761 - add support for ST FTS1BA90A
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
Message-Id: <20261224-b4-s6sy761-fts1ba90a-v2-5-f6aa24a08f4d@dxdmail.cc>
References: <20261224-b4-s6sy761-fts1ba90a-v2-0-f6aa24a08f4d@dxdmail.cc>
In-Reply-To: <20261224-b4-s6sy761-fts1ba90a-v2-0-f6aa24a08f4d@dxdmail.cc>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Henrik Rydberg <rydberg@bitmath.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
 Andi Shyti <andi@etezian.org>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
 Paul Menzel <pmenzel@molgen.mpg.de>, 
 Lukas Timmermann <foss@timmermann.space>, 
 Nizat Mikayilli <nacht@dxdmail.cc>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798132576; l=6045;
 i=nacht@dxdmail.cc; s=20261004; h=from:subject:message-id;
 bh=9F8ltJU4k8IdZlqOlnv6h9rw06InGEdDCYa8IQ0MHmo=;
 b=CkID1Ffmkf4xpZGoKJHJnbpzlknskNvkFI8ZrKB+vAP/sR9VWUI9vqyl6AV/m3lyxPeBwv8os
 s1zzb3884kuCk5Dk/hR5SjxP3RwARVpm5+HAsIzKayRIV4nxWN7kl/P
X-Developer-Key: i=nacht@dxdmail.cc; a=ed25519;
 pk=Kay3P3pOJq5klUD+0/I8QX8JGOh0CeQXEwRVv7CMm4k=
X-Endpoint-Received: by B4 Relay for nacht@dxdmail.cc/20261004 with
 auth_id=1111
X-Original-From: Nizat Mikayilli <nacht@dxdmail.cc>
Reply-To: nacht@dxdmail.cc
Content-Transfer-Encoding: 7bit

From: Nizat Mikayilli <nacht@dxdmail.cc>

The ST FTS1BA90A in the Samsung Galaxy Tab S9 Wi-Fi (SM-X710) uses the
S6SY761 protocol, but its firmware has 16-byte events, touch IDs starting
at 0 and different device ID and scan commands.

Like the vendor driver, reset the chip at power-on, enable palm and wet
detection, and do not use the firmware integrity and application mode
commands. The touch type is not evaluated, so palms are still reported
as fingers.

Right after a cold power-on the chip is still booting and the reset
fails. Wait up to 100 ms for its boot complete event first. On a Galaxy
Tab A 10.1 (SM-T510) with the same chip the event comes after 10 to
20 ms. On the Tab S9 VDD stays on and there is no event after a resume,
so send the reset even if the wait times out.

Tested on the Tab S9 Wi-Fi.

Signed-off-by: Nizat Mikayilli <nacht@dxdmail.cc>
---
 drivers/input/touchscreen/Kconfig   |  3 +-
 drivers/input/touchscreen/s6sy761.c | 64 +++++++++++++++++++++++++++++++++++--
 2 files changed, 63 insertions(+), 4 deletions(-)

diff --git a/drivers/input/touchscreen/Kconfig b/drivers/input/touchscreen/Kconfig
index 9b9ae8ac3f7f..c24a8b13a4a4 100644
--- a/drivers/input/touchscreen/Kconfig
+++ b/drivers/input/touchscreen/Kconfig
@@ -531,7 +531,8 @@ config TOUCHSCREEN_S6SY761
 	tristate "Samsung S6SY761 Touchscreen driver"
 	depends on I2C
 	help
-	  Say Y if you have the Samsung S6SY761 driver
+	  Say Y if you have a Samsung S6SY761 or ST FTS1BA90A touchscreen
+	  controller.
 
 	  If unsure, say N
 
diff --git a/drivers/input/touchscreen/s6sy761.c b/drivers/input/touchscreen/s6sy761.c
index 57573560103f..8e9257530414 100644
--- a/drivers/input/touchscreen/s6sy761.c
+++ b/drivers/input/touchscreen/s6sy761.c
@@ -10,6 +10,7 @@
 #include <linux/input/mt.h>
 #include <linux/input/touchscreen.h>
 #include <linux/interrupt.h>
+#include <linux/iopoll.h>
 #include <linux/irq.h>
 #include <linux/module.h>
 #include <linux/pm_runtime.h>
@@ -27,6 +28,12 @@
 #define S6SY761_READ_ALL_EVENT		0x61
 #define S6SY761_CLEAR_EVENT_STACK	0x62
 #define S6SY761_APPLICATION_MODE	0xe4
+#define FTS1BA90A_DEVICE_ID		0x22
+#define FTS1BA90A_SET_SCAN_MODE		0xa0
+
+/* FTS1BA90A scan modes */
+#define FTS1BA90A_SCAN_MODE_ACTIVE	0x00
+#define FTS1BA90A_SCAN_MULTI_TOUCH	BIT(0)
 
 /* events */
 #define S6SY761_EVENT_INFO		0x02
@@ -41,7 +48,7 @@
 /*
  * the functionalities are put as a reference
  * as in the device I am using none of them
- * works therefore not used in this driver yet.
+ * works therefore not used for the S6SY761 yet.
  */
 /* touchscreen functionalities */
 #define S6SY761_MASK_TOUCH		BIT(0)
@@ -90,6 +97,9 @@
 #define S6SY761_PANEL_ID_SIZE		11
 #define S6SY761_TS_STATUS_SIZE		5
 #define S6SY761_MAX_FINGERS		10
+#define FTS1BA90A_EVENT_SIZE		16
+#define FTS1BA90A_DEVID_SIZE		5
+#define S6SY761_MAX_EVENT_SIZE		FTS1BA90A_EVENT_SIZE
 
 #define S6SY761_DEV_NAME	"s6sy761"
 
@@ -105,7 +115,7 @@ struct s6sy761_data {
 	struct input_dev *input;
 	struct touchscreen_properties prop;
 
-	u8 data[S6SY761_EVENT_SIZE * S6SY761_EVENT_COUNT];
+	u8 data[S6SY761_MAX_EVENT_SIZE * S6SY761_EVENT_COUNT];
 
 	u16 devid;
 	u8 tx_channel;
@@ -278,6 +288,16 @@ static int s6sy761_set_sense(struct s6sy761_data *sdata, bool enable)
 	return i2c_smbus_write_byte(sdata->client, cmd);
 }
 
+static int fts1ba90a_set_sense(struct s6sy761_data *sdata, bool enable)
+{
+	u8 scan_mode[] = { FTS1BA90A_SCAN_MODE_ACTIVE,
+			   enable ? FTS1BA90A_SCAN_MULTI_TOUCH : 0 };
+
+	return i2c_smbus_write_i2c_block_data(sdata->client,
+					      FTS1BA90A_SET_SCAN_MODE,
+					      sizeof(scan_mode), scan_mode);
+}
+
 static int s6sy761_input_open(struct input_dev *dev)
 {
 	struct s6sy761_data *sdata = input_get_drvdata(dev);
@@ -313,7 +333,7 @@ ATTRIBUTE_GROUPS(s6sy761_sysfs);
 
 static int s6sy761_boot_complete(struct s6sy761_data *sdata)
 {
-	u8 buffer[S6SY761_EVENT_SIZE];
+	u8 buffer[S6SY761_MAX_EVENT_SIZE];
 	u8 event;
 	int ret;
 
@@ -356,6 +376,31 @@ static int s6sy761_boot(struct s6sy761_data *sdata)
 	return 0;
 }
 
+static int fts1ba90a_boot(struct s6sy761_data *sdata)
+{
+	static const u8 system_reset[] = { 0xfa, 0x20, 0x00, 0x00, 0x24, 0x81 };
+	int ret;
+
+	/*
+	 * Right after a cold power-on the chip does not accept the reset, so
+	 * wait for its boot complete event. If VDD stayed on, there may be
+	 * none, so ignore a timeout.
+	 */
+	read_poll_timeout(s6sy761_boot_complete, ret, !ret,
+			  5 * USEC_PER_MSEC, 100 * USEC_PER_MSEC, false, sdata);
+
+	ret = i2c_master_send(sdata->client, system_reset,
+			      sizeof(system_reset));
+	if (ret != sizeof(system_reset))
+		return ret < 0 ? ret : -EIO;
+
+	usleep_range(10000, 11000);
+
+	return read_poll_timeout(s6sy761_boot_complete, ret, !ret,
+				 20 * USEC_PER_MSEC, 3 * USEC_PER_SEC, false,
+				 sdata);
+}
+
 static int s6sy761_power_on(struct s6sy761_data *sdata)
 {
 	int ret;
@@ -612,9 +657,21 @@ static const struct s6sy761_chip_data s6sy761_chip = {
 	.has_app_mode	= true,
 };
 
+static const struct s6sy761_chip_data fts1ba90a_chip = {
+	.boot		= fts1ba90a_boot,
+	.set_sense	= fts1ba90a_set_sense,
+	.touch_function	= S6SY761_MASK_TOUCH | S6SY761_MASK_PALM |
+			  S6SY761_MASK_WET,
+	.event_size	= FTS1BA90A_EVENT_SIZE,
+	.devid_cmd	= FTS1BA90A_DEVICE_ID,
+	.devid_size	= FTS1BA90A_DEVID_SIZE,
+	.devid_offset	= 2,
+};
+
 #ifdef CONFIG_OF
 static const struct of_device_id s6sy761_of_match[] = {
 	{ .compatible = "samsung,s6sy761", .data = &s6sy761_chip },
+	{ .compatible = "st,fts1ba90a", .data = &fts1ba90a_chip },
 	{ },
 };
 MODULE_DEVICE_TABLE(of, s6sy761_of_match);
@@ -622,6 +679,7 @@ MODULE_DEVICE_TABLE(of, s6sy761_of_match);
 
 static const struct i2c_device_id s6sy761_id[] = {
 	{ .name = "s6sy761", .driver_data = (kernel_ulong_t)&s6sy761_chip },
+	{ .name = "fts1ba90a", .driver_data = (kernel_ulong_t)&fts1ba90a_chip },
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, s6sy761_id);

-- 
2.56.1


