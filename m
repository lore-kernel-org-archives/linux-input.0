Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796097146;
	b=fnk9kMgcKFZ50F6uETc7Ljq/rX8mO6FJeOGKCXLhv0uuS2gHzuK418lcS27CY4UF3bWT
	 whrnDqv8Fk4RVFapmU9i7p1lQQnoIr3KpKXoVartniQ4xZgC+gWP/gfbnkvO4PeqCbpl8
	 FV58SjctVSTXCqFPUhlr8doxlcTRHPvXmcYRLEA5c4+uu8qMOKViCLr0GpCtr/XR6nwVP
	 bmK4FPY2OWzxo+haZOsUtBr+XrpG0NvWKZcgEXrwScTr23P1f/kg1YtyZK+UxiyZSS0uo
	 9y0xumnTV29bae0l2DnwTSYiMp2vKVIarToQl7vVJJgO/iWJbozdeFHNmjs1p5Ej8qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796097146;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YMmVTXt2Wt7+wXufdTR0798OrbpKvGW4vgqFzG7gsew=;
	b=segeghX1UAjsol4crt02Ysk5keXDejQ/Lo3KWZyNdCOVRm6Z3db9OP0BWmyGlp9fMLew
	 ImCRKphbcFEtFuVSIVH752vVGRJbEyBXfhoqgAk41Vsrxlgm/CuNMdzuJv77IYpkuIQ/X
	 T+8k/NfLSFvOz7C1xekVsvqD/9cEAfQOi+js/WxVZ3sIBV+hllqzkC3Q8Vb9+a6uqE4jW
	 f0RNdaVRDy4VTpA5H8hwB96z/rx7m70zo+pHv1Taiy2dae9KeiKZhkdfMt36Vgl6elWiv
	 mFFYq08MztNQv+gKF1u2mM4O5KcxpcXd5dEZrNQ1EV7zxn/wU8QCyenl1T4uXc8E4yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b="A/pR3Epa";
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9C36C606A31A;
	Tue,  1 Dec 2026 03:52:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C36C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=A/pR3Epa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=A/pR3Epaddhf+CoK+fxfNYNKOA+k0qbgtABzB8WM4cuV2gnKJPm4C8MkGTukABi4suvBv2jwTtfc4
	 6MTbBrQCtD7ZB8N7044AdOWwEip9gvtGjNOW4e2zYxhOlbrwPwJwH8XyHjDaS7Hdl895Rr3nPV6x3g
	 4N2C570yeVnFqgvw=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app06-12006 (RichMail) with SMTP id 2ee66b0e446fbb6-4e469;
	Tue, 01 Dec 2026 11:52:15 +0800 (CST)
X-RM-TRANSID:2ee66b0e446fbb6-4e469
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from FHD-W7400297 (unknown[10.55.1.70])
	by rmsmtp-syy-appsvr03-12003 (RichMail) with SMTP id 2ee36b0e446dc53-12e3a;
	Tue, 01 Dec 2026 11:52:15 +0800 (CST)
X-RM-TRANSID:2ee36b0e446dc53-12e3a
From: Aibing Chen <chenaibing@cmss.chinamobile.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] Input: ili210x - widen the firmware address types
Date: Tue,  1 Dec 2026 11:52:12 +0800
Message-ID: <20261201035212.105-1-chenaibing@cmss.chinamobile.com>
X-Mailer: git-send-email 2.50.1.windows.1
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

The firmware write command carries a 3-byte address, but the address
variables are all u16, so an address of 0x10000 is truncated to 0.  The
firmware blob validation explicitly allows the last block to end at
SZ_64K, so df_end can reach 0x10000 and the dataflash area is then never
written.

Widen end, start, fw_addr, ac_end and df_end to u32, from the ihex parser
down to ili210x_firmware_update(), so that the full 3-byte address range
reaches the command.  Use put_unaligned_be24() for the address and for
the CRC instead of the open-coded byte shifts; the CRC is 16 bit, so its
upper byte is the constant zero.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/all/202112071130.VjoibOrG-lkp@intel.com/
Fixes: c6ac8f0b4ca9 ("Input: ili210x - add ili251x firmware update support")
---
v2:
- widen the addresses in ili210x_firmware_update() as well.
- use put_unaligned_be24() instead of the shift and mask expressions.
- keep the Reported-by and Closes tags of the smatch report, supersede
  the earlier submission that only added casts.

Signed-off-by: Aibing Chen <chenaibing@cmss.chinamobile.com>
---
 drivers/input/touchscreen/ili210x.c | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/drivers/input/touchscreen/ili210x.c b/drivers/input/touchscreen/ili210x.c
index 03e4451d6..6ff41c790 100644
--- a/drivers/input/touchscreen/ili210x.c
+++ b/drivers/input/touchscreen/ili210x.c
@@ -595,7 +595,7 @@ static ssize_t ili210x_calibrate(struct device *dev,
 static DEVICE_ATTR(calibrate, S_IWUSR, NULL, ili210x_calibrate);
 
 static const u8 *ili251x_firmware_to_buffer(const struct firmware *fw,
-					    u16 *ac_end, u16 *df_end)
+					    u32 *ac_end, u32 *df_end)
 {
 	const struct ihex_binrec *rec;
 	u32 fw_addr, fw_last_addr = 0;
@@ -696,14 +696,14 @@ static int ili251x_firmware_busy(struct i2c_client *client)
 }
 
 static int ili251x_firmware_write_to_ic(struct device *dev, const u8 *fwbuf,
-					u16 start, u16 end, u8 dataflash)
+					u32 start, u32 end, u8 dataflash)
 {
 	struct i2c_client *client = to_i2c_client(dev);
 	struct ili210x *priv = i2c_get_clientdata(client);
 	u8 cmd_crc = REG_READ_DATA_CRC;
 	u8 crcrb[4] = { 0 };
 	u8 fw_data[33];
-	u16 fw_addr;
+	u32 fw_addr;
 	int error;
 
 	/*
@@ -716,10 +716,11 @@ static int ili251x_firmware_write_to_ic(struct device *dev, const u8 *fwbuf,
 	/* Unlock write to either AC (application) or DF (dataflash) area */
 	u8 cmd_wr[10] = {
 		REG_WRITE_ENABLE, 0x5a, 0xa5, dataflash,
-		(end >> 16) & 0xff, (end >> 8) & 0xff, end & 0xff,
-		(crc >> 16) & 0xff, (crc >> 8) & 0xff, crc & 0xff
 	};
 
+	put_unaligned_be24(end, &cmd_wr[4]);
+	put_unaligned_be24(crc, &cmd_wr[7]);
+
 	error = i2c_master_send(client, cmd_wr, sizeof(cmd_wr));
 	if (error != sizeof(cmd_wr))
 		return -EINVAL;
@@ -781,7 +782,7 @@ static void ili210x_hardware_reset(struct gpio_desc *reset_gpio)
 }
 
 static int ili210x_do_firmware_update(struct ili210x *priv,
-				      const u8 *fwbuf, u16 ac_end, u16 df_end)
+				      const u8 *fwbuf, u32 ac_end, u32 df_end)
 {
 	struct i2c_client *client = priv->client;
 	struct device *dev = &client->dev;
@@ -842,7 +843,7 @@ static int ili210x_do_firmware_update(struct ili210x *priv,
 }
 
 static ssize_t ili210x_firmware_update(struct device *dev, const u8 *fwbuf,
-				       u16 ac_end, u16 df_end)
+				       u32 ac_end, u32 df_end)
 {
 	struct i2c_client *client = to_i2c_client(dev);
 	struct ili210x *priv = i2c_get_clientdata(client);
@@ -868,7 +869,7 @@ static ssize_t ili210x_firmware_update_store(struct device *dev,
 {
 	struct i2c_client *client = to_i2c_client(dev);
 	const char *fwname = ILI251X_FW_FILENAME;
-	u16 ac_end, df_end;
+	u32 ac_end, df_end;
 	int error;
 
 	const struct firmware *fw __free(firmware) = NULL;


