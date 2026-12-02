Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796171524;
	b=QFXJmb53Nk1nh9aTntqxRFQ9auQLqmF1z3ZkS6o+CgE5CKKpmiBIBHU+v8qUt2YPkr9P
	 VD8wmkm4Fp9TV5FCRhzakXKMEgqpQ4IqUaUjK/geYOxcayXFwYhQwWM67Dm9DDvtySoIt
	 qAiREExYaFmveD0ZUAbQ9/wQGMZzgyaD6oGdY1UaDXhNZDbD+n4+1LwzBdih38mQ4GsO/
	 PoX2oH1TPianOWwFxfZrNP26rWAKwr6J1Y6NnprVLhlnI+itqGLNt6KOJlr0nItwJT7Jn
	 2I9fGVD3jrZIGq5hFjSi+224z43LxYt0P62zIUDvFyi4bKaWfi5OgT30EBams0sNvNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171524;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=9oGlh9EKgDnf8qlV5V86HG6KXmqcUgwGH9h3McHbOMk=;
	b=u3Gwp1eEFd5BRQePG97OVQAY91e351hJNXyRUDpCpc0bu9kl9dRUTd6/06Htnvrxm3+I
	 qGanr1G5APWHvrIW4XzLc3ohnc+qx2QdGB5hbs6Ehq9feX2Em3lEnQup23JnoHu/TWZb7
	 wadlbp82XqN2Sahgt+aNpsK6R3LaI89cKkK7VQ5jJS3J9jJJKtAHfJHjMwL3sSMSP2nny
	 TcGlRxzMIhrFb5c1b8Nsmh/sD+v4vw5/BwddCMuIOs9fQRtamYMKOdEhj52wkZpHMQCbs
	 acCZPy0CHE1/zMKdmrk8M1TM+1337WFT7G/Qz803spXFoOLv6Y4OltynGMrU77Ei7ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=vtgQSpDK;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1D961606A331;
	Wed,  2 Dec 2026 00:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D961606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=vtgQSpDK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=9oGlh9EKgD
	nf8qlV5V86HG6KXmqcUgwGH9h3McHbOMk=; b=vtgQSpDK++IZAsqUAU3okX4Uoe
	ItxJIx6MiKpZ7Yy2egrCvUUYyMGVC+ySKRE6cL8e+h8cLsCDo07L+wyOXR5vHXAg
	H4q4PZK5AlCTY7VePOs8kUBIb7EQMxTLGcIk/B/FdJ7coEMlSo3yaEq2GrK1JhWS
	5nKHrbVmkSRwc0ClM=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgC3Q0j_Zg9rb3wZAQ--.2047S2;
	Wed, 02 Dec 2026 08:31:59 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: dmitry.torokhov@gmail.com,
	hansg@kernel.org
Cc: linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	konrad.dybcio@oss.qualcomm.com,
	kholk11@gmail.com,
	gchan9527@gmail.com
Subject: [PATCH 1/7] Input: novatek-nvt-ts - add transport ops abstraction
Date: Wed,  2 Dec 2026 08:31:53 +0800
Message-ID: <20261202003159.1321846-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:3pYKCgC3Q0j_Zg9rb3wZAQ--.2047S2
X-Coremail-Antispam: 1UD129KBjvJXoWxtr18Ww1UAr4xtry7Gw4kZwb_yoW7Zry5pF
	WUCanIyr40qwn29anrtFWDZ3W3tF1xGryfC3srG34fJF1Ygr9YqFW0yr1rZF1Sk34xGw1U
	WF4jyFWj9w4qyF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvKb7Iv0xC_KF4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVWxJr0_GcWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xv
	F2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx0Ex4A2jsIE14v26r1j6r
	4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kI
	c2xKxwCY1x0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbV
	WUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF
	67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42
	IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF
	0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxh
	VjvjDU0xZFpf9x07jUkucUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREJB2sPWKIDYAADsg

The controllers supported by this driver can be wired to either I2C or SPI
depending on the board; only the framing of a register read differs.

Move the register read into a bus ops structure selected by the transport
specific probe function, and keep the I2C message construction in
nvt_ts_i2c_read(). Store the device and the IRQ number in the common
private structure so that the IRQ, open/close, and PM paths no longer reach
back into the I2C client.

No functional change for existing I2C devices.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

---
 drivers/input/touchscreen/novatek-nvt-ts.c | 54 ++++++++++++++++------
 1 file changed, 41 insertions(+), 13 deletions(-)

diff --git a/drivers/input/touchscreen/novatek-nvt-ts.c b/drivers/input/touchscreen/novatek-nvt-ts.c
index fa718a99e2ba5..d1aa42533db2a 100644
--- a/drivers/input/touchscreen/novatek-nvt-ts.c
+++ b/drivers/input/touchscreen/novatek-nvt-ts.c
@@ -47,13 +47,28 @@ static const int nvt_ts_irq_type[4] = {
 	IRQF_TRIGGER_HIGH
 };
 
+struct nvt_ts_data;
+
+/**
+ * struct nvt_ts_bus_ops - transport specific operations
+ * @read: read @count bytes of the controller into @buf
+ *
+ * The controller exposes a flat register space; transports differ only in
+ * how a register read is framed on the wire.
+ */
+struct nvt_ts_bus_ops {
+	int (*read)(struct nvt_ts_data *data, u8 reg, u8 *buf, size_t count);
+};
+
 struct nvt_ts_i2c_chip_data {
 	u8 chip_id;
 };
 
 struct nvt_ts_data {
-	struct i2c_client *client;
+	struct device *dev;
+	const struct nvt_ts_bus_ops *bus_ops;
 	struct input_dev *input;
+	int irq;
 	struct gpio_desc *reset_gpio;
 	struct regulator_bulk_data regulators[2];
 	struct touchscreen_properties prop;
@@ -61,8 +76,10 @@ struct nvt_ts_data {
 	u8 buf[NVT_TS_TOUCH_SIZE * NVT_TS_MAX_TOUCHES];
 };
 
-static int nvt_ts_read_data(struct i2c_client *client, u8 reg, u8 *data, int count)
+static int nvt_ts_i2c_read(struct nvt_ts_data *data, u8 reg, u8 *buf, size_t count)
 {
+	struct i2c_client *client = to_i2c_client(data->dev);
+
 	struct i2c_msg msg[2] = {
 		{
 			.addr = client->addr,
@@ -73,7 +90,7 @@ static int nvt_ts_read_data(struct i2c_client *client, u8 reg, u8 *data, int cou
 			.addr = client->addr,
 			.flags = I2C_M_RD,
 			.len = count,
-			.buf = data,
+			.buf = buf,
 		}
 	};
 	int ret;
@@ -87,15 +104,24 @@ static int nvt_ts_read_data(struct i2c_client *client, u8 reg, u8 *data, int cou
 	return 0;
 }
 
+static const struct nvt_ts_bus_ops nvt_ts_i2c_bus_ops = {
+	.read = nvt_ts_i2c_read,
+};
+
+static int nvt_ts_read_data(struct nvt_ts_data *data, u8 reg, u8 *buf, size_t count)
+{
+	return data->bus_ops->read(data, reg, buf, count);
+}
+
 static irqreturn_t nvt_ts_irq(int irq, void *dev_id)
 {
 	struct nvt_ts_data *data = dev_id;
-	struct device *dev = &data->client->dev;
+	struct device *dev = data->dev;
 	int i, error, slot, x, y;
 	bool active;
 	u8 *touch;
 
-	error = nvt_ts_read_data(data->client, NVT_TS_TOUCH_START, data->buf,
+	error = nvt_ts_read_data(data, NVT_TS_TOUCH_START, data->buf,
 				 data->max_touches * NVT_TS_TOUCH_SIZE);
 	if (error)
 		return IRQ_HANDLED;
@@ -147,11 +173,11 @@ static int nvt_ts_start(struct input_dev *dev)
 
 	error = regulator_bulk_enable(ARRAY_SIZE(data->regulators), data->regulators);
 	if (error) {
-		dev_err(&data->client->dev, "failed to enable regulators\n");
+		dev_err(data->dev, "failed to enable regulators\n");
 		return error;
 	}
 
-	enable_irq(data->client->irq);
+	enable_irq(data->irq);
 	gpiod_set_value_cansleep(data->reset_gpio, 0);
 
 	return 0;
@@ -161,14 +187,14 @@ static void nvt_ts_stop(struct input_dev *dev)
 {
 	struct nvt_ts_data *data = input_get_drvdata(dev);
 
-	disable_irq(data->client->irq);
+	disable_irq(data->irq);
 	gpiod_set_value_cansleep(data->reset_gpio, 1);
 	regulator_bulk_disable(ARRAY_SIZE(data->regulators), data->regulators);
 }
 
 static int nvt_ts_suspend(struct device *dev)
 {
-	struct nvt_ts_data *data = i2c_get_clientdata(to_i2c_client(dev));
+	struct nvt_ts_data *data = dev_get_drvdata(dev);
 
 	guard(mutex)(&data->input->mutex);
 
@@ -180,7 +206,7 @@ static int nvt_ts_suspend(struct device *dev)
 
 static int nvt_ts_resume(struct device *dev)
 {
-	struct nvt_ts_data *data = i2c_get_clientdata(to_i2c_client(dev));
+	struct nvt_ts_data *data = dev_get_drvdata(dev);
 
 	guard(mutex)(&data->input->mutex);
 
@@ -213,7 +239,9 @@ static int nvt_ts_probe(struct i2c_client *client)
 	if (!chip)
 		return -EINVAL;
 
-	data->client = client;
+	data->dev = dev;
+	data->bus_ops = &nvt_ts_i2c_bus_ops;
+	data->irq = client->irq;
 	i2c_set_clientdata(client, data);
 
 	/*
@@ -244,7 +272,7 @@ static int nvt_ts_probe(struct i2c_client *client)
 
 	/* Wait for controller to come out of reset before params read */
 	msleep(100);
-	error = nvt_ts_read_data(data->client, NVT_TS_PARAMETERS_START,
+	error = nvt_ts_read_data(data, NVT_TS_PARAMETERS_START,
 				 data->buf, NVT_TS_PARAMS_SIZE);
 	gpiod_set_value_cansleep(data->reset_gpio, 1); /* Put back in reset */
 	regulator_bulk_disable(ARRAY_SIZE(data->regulators), data->regulators);
@@ -292,7 +320,7 @@ static int nvt_ts_probe(struct i2c_client *client)
 	data->input = input;
 	input_set_drvdata(input, data);
 
-	error = devm_request_threaded_irq(dev, client->irq, NULL, nvt_ts_irq,
+	error = devm_request_threaded_irq(dev, data->irq, NULL, nvt_ts_irq,
 					  IRQF_ONESHOT | IRQF_NO_AUTOEN |
 						nvt_ts_irq_type[irq_type],
 					  client->name, data);
-- 
2.53.0

