Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650430;
	b=Y0GRLwK6yvM5epQ86p/NjFejbG4rQ3rz14cuvYeLa34oUchit/wvDWIrQ6dgtwWrZG6J
	 ZJHrSyN9LqViplenjNx2KjyPke4ii1jwGv2dDmix/CYwsLria7DfcuG2TJPLr2Tm37CK5
	 G7TSnz2A39xgnCtCgCFzt58CKvIqLA2IhGffcUbEZGG5LwjB9RMcFCq1t080a9qfpBacQ
	 crachUjQuaLsM7Ss4NqXSjFUqadMhZ6kkl5blH2XY5ADdENmhy09EVgUKZzDEhVqLmBWk
	 uLDyvXIkW4U+Ayr5g2GfNWHUccBLdPNzd4C4OCscwMN8qKwLhuaE6foNHKqOlQB0GBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=Iovdj5jcRW2NrGtqAnb4xhc3BSqyn5Ek0nlWFZAoSwo=;
	b=jy0kUxM4hdbaoo6/AHdEE5N1HkF/UbQ7F/bnbneid2if1VjsZne8noc31uRgR8vEizsy
	 ZgGSKkzADqhcwz270WRNK3f3uqWBCzcKTPvKjmlf+nMHW65m9esk+JQ1S+O5yRum0bzWf
	 xwcS1tN58/E18TZ803PIrVQuHxG2GFv/SQJX7OvDUQ8xpMHvSKp66L9C4sYEGltxTGybo
	 1LUa0AmewNXdIVt6dF0v7ou2jmCruwrD13g7d8GLJ9K6hLy58wRTowqNWp6QhJ4HoARwl
	 0Tu8BbXA3vtSiNYinHZL8XdyowDchzV8xv/OfwM4B7HYGppMqKcKvaT8z0WVp/Aek+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PWQqLM+F;
	arc=none smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B5F6606A31D
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 13:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B5F6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PWQqLM+F
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3ae5ab4fcdcso27999301fa.3
        for <linux-input@vger.kernel.org>; Mon, 07 Dec 2026 05:33:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796650428; x=1797255228; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Iovdj5jcRW2NrGtqAnb4xhc3BSqyn5Ek0nlWFZAoSwo=;
        b=PWQqLM+FddqMindUlRd/R2GwSmyOpQryHpZxwciMvHyRtS2c63F8Xzvv58lE5MDdI4
         MDlfOQq4Gi1O3eCJiAnbxrQn67YICCpMX3+99lJln34DYLT0jSab5s7i+yplc+huy6h3
         4H1HKeog6ESdWm72AC9erxBjjBZIHuTc33u1Ak9BpYEe5OuZTufTrSWL8tRrcNMtLMKJ
         w92273WEFE7ZViccFeVqD0dMiRLRgj6/EbciDbhw2b9Mr5dfX5jhyZyJMiuxtvjuZq5R
         A4mT/dtr+QO0BdkYNeZ6MhekI/viMbW/ITqJ1ly+lF4AdLO42B/Y9k7DnHKE4q90jMRq
         Zjpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650428; x=1797255228;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Iovdj5jcRW2NrGtqAnb4xhc3BSqyn5Ek0nlWFZAoSwo=;
        b=E176uR0yRfnG52IQPOXcp8pFg3Vj3wtmTGTHLFx4RxUep6O2a3f0eX3AIvZIUdYioe
         spSckYDArG6Rgo639eTsR4zRvGZ1Wh7jKFcKJOSeFjjKzgZRuwIloV7wj5bIpXp+Offk
         frYseMxc6Kn4sBXgm2kqCr1s3GMK+A76EBde56I5cmneRKLATBm54j0HiIlmYv5SSvmG
         cfHIt1cyjk+hb1gpw3ZFiMfyvubM/r7cjgozz9chJvv/CCgkjTPf0Fm/Z1KkkyTt87jI
         QfpB7i+lEa6AFRpedEWYt1YjYFPCnAYOMTQn471QEJq9CK0stVnopoNvcjlOkalMRVth
         /eJw==
X-Gm-Message-State: AB4q+uHqbqcPy9613AjPafH1K50nQ/QYQUQZoNwJIvDJmRLfija9EU5w
	y8WrgDeEEJ1urJmTskxbEgIepI/PM8Rcs2xMyrBAs3bOpBz/fL9FSpmwPVVLigZcKKIfwg==
X-Gm-Gg: AZFdTZcQ9UI674hmJWvAr1bkfpsnw3HB8HVeoHP5XL8+ucApyk01e7OOu18PDWI6usA
	SGC7+t/mw67DjSE1E7nU7UohFDTWNLc8mu3GwJ2rkfxoiwfPCw3z+vZwuyIyc/oJ9v4IowiAhum
	wB1hgRvJOyRrffM9HY4Js2VO6EZ5joaXTgdpwQqlsH326yS40mgqVyTVHijmxKRROHrn90XzlOr
	/Pg9H9AOy8Tbv/Kvl/qVtl8izEyinJesJW9pcZTjaueUzHg9M+dwZ308oENwz1c4enQu+6ZPlzG
	R6eK7kEuI4uSvjDbUmJ17s3oV006aD2MLS0XQfLsDAEHivWYyXd5d8u+APx8xqdplpagSonw0jq
	SlU1gRouGOhM8zsDpA972oxv3IncmJYWRlL2xQewH0CYUp05WDFubkXmYBDYlt49G5Mx5inhF+w
	AkyHDinxbjPdKJ///VI6/wAwoenx7bNXNJn+tVCCJx2KsAYcmBj4AG5RFYJdwEp0xyDZLnxcBTp
	UYw6G0lncmNmFWVFBPdQNIcUf+3y64fJo3VnU/wjNtojQFfia0wNJrQDGQVmTJgRFuJvvcT5o6D
	LA7GqeoXQG61ece3fP8GN/E2NXFo3x81neZ+Me3wnkzDnWVFYmK2rXc=
X-Received: by 2002:a05:6512:3e1c:b0:5c1:5976:1d30 with SMTP id 2adb3069b0e04-5c38619f285mr2538644e87.57.1796650427727;
        Mon, 07 Dec 2026 05:33:47 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c38f24a7fdsm1961017e87.23.2026.12.07.05.33.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:33:47 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
Date: Mon, 07 Dec 2026 16:33:31 +0300
Subject: [PATCH v2] Input: sx8654 - quiesce SX8650 conversions on shutdown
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-sx8650-quiesce-v2-1-cf14bdf64b3b@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNQQ6CMBBFr0Jmbc20hBZdeQ/DAsoAY4RqCwRDu
 LsF1y5f8v77KwTyTAGuyQqeZg7shgjqlIDtyqElwXVkUKi0VGhEWHKdoXhPcWVJKKqbNK80Zqm
 GOHp5ang5gvfix2GqHmTHvbIbHYfR+c/xOMvd+xufpZACy4sxslKoDd7avuTn2boeim3bvt1bN
 lq+AAAA
X-Change-ID: 20261207-sx8650-quiesce-2edf38b60536
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org
X-Mailer: b4 0.16.0

SX8650 can leave NIRQ asserted by an unread conversion when the device
is closed with pen-trigger mode active. On Securifi Almond+ the
controller remains powered across a reboot.

Clear the conversion rate before issuing MANAUTO. If CONVIRQ is still
set, read the pending conversion without reporting it as input. Use the
same sequence at shutdown, even if the input device was already closed.

The I2C core no longer masks the IRQ when the driver has a shutdown
callback. For SX8654, SX8655 and SX8656, disable the IRQ if the input
is active, without issuing I2C transfers. An inactive device already
has its IRQ disabled.

Serialize shutdown with input open and close so a late open cannot
restart conversions and a late close cannot disable the IRQ again.

Fixes: 43df039c6d92 ("Input: sx8654 - add sx8650 support")
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
Changes in v2:
- Keep IRQ shutdown for SX8654, SX8655 and SX8656 without adding I2C
  transfers. Leave the SX8650 stop sequence in place.
- Keep the number of bytes read separate from the error return value.
- Sashiko reported the IRQ shutdown regression:
  https://lore.kernel.org/linux-input/sashiko-outbox-254032@kernel.org/
- Tested on Securifi Almond+ (SX8650) after a normal reboot into USB
  Debian: input close/reopen and a physical press and release.
  SX8654/55/56 were checked in a host test using the I2C core shutdown
  dispatcher with mocked devices.
- Codex generated the driver edits and host test and drafted this
  changelog. The review traced the I2C core fallback and verified the
  regression against both v1 and v2.
- Link to v1: https://lore.kernel.org/linux-input/20261207-sx8650-quiesce-v1-1-0a9771b20670@gmail.com/
---
 drivers/input/touchscreen/sx8654.c | 83 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 81 insertions(+), 2 deletions(-)

diff --git a/drivers/input/touchscreen/sx8654.c b/drivers/input/touchscreen/sx8654.c
index 23fb0c683592..b5d1145f3e57 100644
--- a/drivers/input/touchscreen/sx8654.c
+++ b/drivers/input/touchscreen/sx8654.c
@@ -97,6 +97,7 @@ struct sx8654 {
 	struct input_dev *input;
 	struct i2c_client *client;
 	struct gpio_desc *gpio_reset;
+	bool shutting_down; /* protected by input->mutex */
 
 	spinlock_t lock;	/* for input reporting from irq/timer */
 	struct timer_list timer;
@@ -253,12 +254,62 @@ static int sx8654_reset(struct sx8654 *ts)
 	return 0;
 }
 
+static int sx8650_enter_manual_mode(struct sx8654 *ts)
+{
+	struct i2c_client *client = ts->client;
+	u8 data[MAX_I2C_READ_LEN];
+	int error, stat, mask, len, count;
+
+	/* Stop conversions before switching out of pen-trigger mode. */
+	error = i2c_smbus_write_byte_data(client, I2C_REG_TOUCH0, RATE_MANUAL);
+	if (error)
+		return error;
+
+	error = i2c_smbus_write_byte(client, ts->data->cmd_manual);
+	if (error)
+		return error;
+
+	stat = i2c_smbus_read_byte_data(client, CMD_READ_REGISTER | I2C_REG_SX8650_STAT);
+	if (stat < 0)
+		return stat;
+	if (!(stat & SX8650_STAT_CONVIRQ))
+		return 0;
+
+	/* An unread conversion keeps NIRQ asserted. */
+	mask = i2c_smbus_read_byte_data(client, CMD_READ_REGISTER | I2C_REG_CHANMASK);
+	if (mask < 0)
+		return mask;
+	len = hweight8(mask & GENMASK(7, 3)) * sizeof(__be16);
+	if (!len)
+		return -EIO;
+
+	count = i2c_master_recv(client, data, len);
+	if (count < 0)
+		return count;
+	if (count != len)
+		return -EIO;
+
+	return 0;
+}
+
+static void sx8650_stop(struct sx8654 *ts)
+{
+	int error;
+
+	error = sx8650_enter_manual_mode(ts);
+	if (error)
+		dev_warn(&ts->client->dev, "failed to stop conversions: %d\n", error);
+}
+
 static int sx8654_open(struct input_dev *dev)
 {
 	struct sx8654 *sx8654 = input_get_drvdata(dev);
 	struct i2c_client *client = sx8654->client;
 	int error;
 
+	if (sx8654->shutting_down)
+		return -ESHUTDOWN;
+
 	/* enable pen trigger mode */
 	error = i2c_smbus_write_byte_data(client, I2C_REG_TOUCH0,
 					  RATE_5000CPS | POWDLY_1_1MS);
@@ -284,12 +335,18 @@ static void sx8654_close(struct input_dev *dev)
 	struct i2c_client *client = sx8654->client;
 	int error;
 
+	if (sx8654->shutting_down)
+		return;
+
 	disable_irq(client->irq);
 
-	if (!sx8654->data->has_irq_penrelease)
+	if (!sx8654->data->has_irq_penrelease) {
 		timer_delete_sync(&sx8654->timer);
+		sx8650_stop(sx8654);
+		return;
+	}
 
-	/* enable manual mode mode */
+	/* Enable manual mode. */
 	error = i2c_smbus_write_byte(client, sx8654->data->cmd_manual);
 	if (error) {
 		dev_err(&client->dev, "writing command CMD_MANUAL failed");
@@ -359,6 +416,7 @@ static int sx8654_probe(struct i2c_client *client)
 	sx8654->input = input;
 
 	input_set_drvdata(sx8654->input, sx8654);
+	i2c_set_clientdata(client, sx8654);
 
 	error = sx8654_reset(sx8654);
 	if (error) {
@@ -457,6 +515,26 @@ static const struct i2c_device_id sx8654_id_table[] = {
 };
 MODULE_DEVICE_TABLE(i2c, sx8654_id_table);
 
+static void sx8654_shutdown(struct i2c_client *client)
+{
+	struct sx8654 *ts = i2c_get_clientdata(client);
+
+	guard(mutex)(&ts->input->mutex);
+	if (ts->shutting_down)
+		return;
+
+	if (input_device_enabled(ts->input)) {
+		if (ts->data->has_irq_penrelease)
+			disable_irq(client->irq);
+		else
+			sx8654_close(ts->input);
+	} else if (!ts->data->has_irq_penrelease) {
+		sx8650_stop(ts);
+	}
+
+	ts->shutting_down = true;
+}
+
 static struct i2c_driver sx8654_driver = {
 	.driver = {
 		.name = "sx8654",
@@ -464,6 +542,7 @@ static struct i2c_driver sx8654_driver = {
 	},
 	.id_table = sx8654_id_table,
 	.probe = sx8654_probe,
+	.shutdown = sx8654_shutdown,
 };
 module_i2c_driver(sx8654_driver);
 

---
base-commit: d89b56aeb013309b75f18c505f989fd966eda80f
change-id: 20261207-sx8650-quiesce-2edf38b60536

Best regards,
--  
Fil Dunsky <filipp.dunsky@gmail.com>


