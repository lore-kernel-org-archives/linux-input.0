Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646204;
	b=Z2Hk7QRrxGHAT/X0xy3LOiqz0Y7MHpAT5dzjmbVN6g6K0M6DNT4pzOGdXPzQQP3rlXI5
	 qf8wpu0MXn4UZPUsghspfSzT3aJ47yva6Ptl0K6s8XDjaRo81O8qLpYlwxhIRJlGufdqm
	 Aega4FyOVg+/wpGzDB0OKeSHLHeAXct1OHlEDedFrSm3juvSbG/h7O2Q5DSVqhsz7bU+1
	 +X9MaWUv1aN/5YVJ6DrX8sJkvN8l0xuwG8TL03AkvSaEO1XRFYeTnf9nfOuhbOTJUX+ht
	 yWzN9k/5ZKcMhvXBCFrtWpp8g6H0N2gIBIFJqWfyfAcpxiN318Ug2B2XCLBg/RLRHCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=tuxVr3UoQqJA7B0Td13k2U6e5bFA6CBdsacWmbYR1Io=;
	b=K5RrKIvDXziBQGEdRe9umaGYccEsiAD+lHxC9oqas6PdZppzdYEx7OkRsW4fiht6qBYw
	 x34PRYIfLkxQa6my1ZjRL/VFo6w9qXyvXL19lgbENLlhsyae+xR2PTm7K0LJ4elowfm34
	 gq5jT6zvQyifa6G1UO+B/csVGc3vvLAErKq6cMaqYi8domj26xHmFXdsn8qfw9a7fXGrS
	 REgjxeTjdtYrje3rLUb8HaOHlot4HH9tlmD93gRL1rA2JuGgwjDrICRwyGPp1Om0Gmpk1
	 DPRQ8AgMNTSagGUpxLXxrkGyZb/J8hBNeKWnQ3t/ZBTdYSiT6dnCUiq1wLf7QrZV/zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cvtbj5gr;
	arc=none smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C3F606A321
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 12:23:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12C3F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cvtbj5gr
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso3416051e87.3
        for <linux-input@vger.kernel.org>; Mon, 07 Dec 2026 04:23:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796646202; x=1797251002; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tuxVr3UoQqJA7B0Td13k2U6e5bFA6CBdsacWmbYR1Io=;
        b=Cvtbj5grfBuwFpcP8ebCzLWyyWT2ZeSGKn3F23p/OQiQb2iMaLgpm2z4AW+Uw4d14p
         rzYv5qzN502Z9mEnZDyXDeu1JjB4oY1WSuCnfxolzU36CLLuMO/UF6P540RkVmSyd9hj
         gD2TuXBGlvKyMQpkJMoq7afSTB/Q8J7TE0fClBr+21NNPjvbAHvBLO3bVgcg6frlTKdO
         xZaClIyr2XOdN3AqO5l56+ohLwRlCPYl3hf4CO+rIgUMDPrJgtkrFDppea5Q6mI4+AI8
         MJ0s4YnoSl0eWsishIJ/yzS0VXZzQ5T/Fqpm2pDL8fdeo4ZMdW4RDYeV+GqmiK6QuYB9
         4cmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646202; x=1797251002;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=tuxVr3UoQqJA7B0Td13k2U6e5bFA6CBdsacWmbYR1Io=;
        b=OgIOQBLa2HarILdvYf0DawEzjf+WdpwN1t1cbrNgTbfd6HArXwWgFV3CtbShr5zG9c
         fzRMQCfhA68fpaToEJuoA6RwH1hZWBoyDC4mlb3VgDlYol+GD0NL5PyQFcPipJfcQLWR
         HKPxOEOi9iL5Yx6RnZG2VzLSjSVSEQ6+njo5xLRBzA+WB90HlIyqW3Hv2vJhxZQBGzsz
         2TmF5XRNk1xYdjkXpxJeA2ThXzdaBa5eMBRIqTeWvcA5yVpDTqHbPBcC8klAWtJEUM5T
         nK2onBY1F3Yaeee7OTWOCnDGyBWFFaK/Exvdm2plMUznCCPuRqjWWUbdNbZCTRuF5oSR
         3ffA==
X-Gm-Message-State: AB4q+uHwl10rdGNgA39eikTC289JKhbkQJwuJDzMYw97aYZdh81fz2kS
	M+No3hhjv54VcYsbr2Ggjlic4iU4O5DkMK76fJG2mhOf07HUsEZNFU77
X-Gm-Gg: AZFdTZexBpDlWrKlIPN6wi4BURUmNqVTIzjgMiiDcEyA1651ZVlRSLpKzu4gC5ZlD28
	CV0xd0MK18tXAAepyuCGMlIw1a36CLATspFQHRwg0QUz2wMNTakGXYRzPZ4QJZMK9gQ9cagUDbE
	URRJ9xNGqX3s4zV7eK1Rgh6PNAzqqf7DWsVPXKgeyF5RSfFDPYD9Mb+5AL5IteKvdWs0W5pRCXq
	mBSRFw8nXq2klEYMMmmGzMpKDIV7O+Uyd1IWkGpUgzxgvfCfJ2E15ViruIt1PAdVwQqJJu6wagW
	MPprfRdhDfZiFYLM6kapxkSmjMkaITQY40V/1lqAi6njqojKKM+q/9kOPsEFzyzKWvG8tn/PbJ9
	sIwD2rEWdaUkS25h2USyc4uUS20fu5jaqIjY2EzPfo3YZntJQZN4EAOgyojMimjU9hBO9HjFC3R
	R4bfw/dUoOw/yl+NtwEFGWgw8/5vCDqJDJS1oxO9IN6cXcj6QSs8GCI1ALDle1xtFj83VDI762j
	8lgXay8aIE1yS1EVaNXgRu4M3MTmjFpmH6KmqEceVUXfV0j3eRVRoVAN/h4dZ970UjE0PQ4KYKE
	y4nij6fhJnA5FOAd7lqrFRykyohwQ2Wn0zZU2ccYLCodKszTHxJqOUI=
X-Received: by 2002:a05:6512:1193:b0:5c3:a483:ae55 with SMTP id 2adb3069b0e04-5c3a483b12bmr301799e87.45.1796646202042;
        Mon, 07 Dec 2026 04:23:22 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b02cb36009sm5057161fa.27.2026.12.07.04.23.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:23:21 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
Date: Mon, 07 Dec 2026 15:23:11 +0300
Subject: [PATCH] Input: sx8654 - quiesce SX8650 conversions on shutdown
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
Message-Id: <20261207-sx8650-quiesce-v1-1-0a9771b20670@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ5AMBBA4avIrDWpSktcRSyoKWPhp6MiEXdXL
 L/FexcwekKGKrnA40FMyxyRpQnYsZ0HFNRHg5LKZEoWgs/SaCm2ECuLQmHv8rIzUucGYrR6dHR
 +w7r5zaGb0O7vBe77ASl7BG5yAAAA
X-Change-ID: 20261207-sx8650-quiesce-2edf38b60536
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, Fil Dunsky <filipp.dunsky@gmail.com>
X-Mailer: b4 0.16.0

SX8650 can leave NIRQ asserted by an unread conversion when the device
is closed with pen-trigger mode active. On Securifi Almond+ the
controller remains powered across a reboot.

Clear the conversion rate before issuing MANAUTO. If CONVIRQ is still
set, read the pending conversion without reporting it as input. Use the
same sequence at shutdown, even if the input device was already closed.
Serialize shutdown with input open and close so a late open cannot
restart conversions and a late close cannot disable the IRQ again.

Fixes: 43df039c6d92 ("Input: sx8654 - add sx8650 support")
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 drivers/input/touchscreen/sx8654.c | 77 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 75 insertions(+), 2 deletions(-)

diff --git a/drivers/input/touchscreen/sx8654.c b/drivers/input/touchscreen/sx8654.c
index 23fb0c683592..dd8694dc9ca8 100644
--- a/drivers/input/touchscreen/sx8654.c
+++ b/drivers/input/touchscreen/sx8654.c
@@ -97,6 +97,7 @@ struct sx8654 {
 	struct input_dev *input;
 	struct i2c_client *client;
 	struct gpio_desc *gpio_reset;
+	bool shutting_down; /* protected by input->mutex */
 
 	spinlock_t lock;	/* for input reporting from irq/timer */
 	struct timer_list timer;
@@ -253,12 +254,60 @@ static int sx8654_reset(struct sx8654 *ts)
 	return 0;
 }
 
+static int sx8650_enter_manual_mode(struct sx8654 *ts)
+{
+	struct i2c_client *client = ts->client;
+	u8 data[MAX_I2C_READ_LEN];
+	int error, stat, mask, len;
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
+	error = i2c_master_recv(client, data, len);
+	if (error < 0)
+		return error;
+
+	return error == len ? 0 : -EIO;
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
@@ -284,12 +333,18 @@ static void sx8654_close(struct input_dev *dev)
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
@@ -359,6 +414,7 @@ static int sx8654_probe(struct i2c_client *client)
 	sx8654->input = input;
 
 	input_set_drvdata(sx8654->input, sx8654);
+	i2c_set_clientdata(client, sx8654);
 
 	error = sx8654_reset(sx8654);
 	if (error) {
@@ -457,6 +513,22 @@ static const struct i2c_device_id sx8654_id_table[] = {
 };
 MODULE_DEVICE_TABLE(i2c, sx8654_id_table);
 
+static void sx8654_shutdown(struct i2c_client *client)
+{
+	struct sx8654 *ts = i2c_get_clientdata(client);
+
+	if (ts->data->has_irq_penrelease)
+		return;
+
+	guard(mutex)(&ts->input->mutex);
+	if (input_device_enabled(ts->input))
+		sx8654_close(ts->input);
+	else
+		sx8650_stop(ts);
+
+	ts->shutting_down = true;
+}
+
 static struct i2c_driver sx8654_driver = {
 	.driver = {
 		.name = "sx8654",
@@ -464,6 +536,7 @@ static struct i2c_driver sx8654_driver = {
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


