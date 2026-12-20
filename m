Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797748584;
	b=qF3nl1a+pXvf65p8zW5yjO84gzLbIIeCvHjsZLWTs7SIII+TAVlN+rtMZ0DMeJQOJ+Xp
	 T9Iif35JkEijJrCUpP0EUEf4WkJLDNQdCbEOudwd6nV6VsGcJfoQyazCiqY9npTkxfxEx
	 MOQGk9Cf6At7WJh/QRa3bVZFURFRtMKtEC/Gs7GJRTzxC3ys6qg1xYzRciVQDN1G66YYi
	 OIuWefz47Olu0bzaIu5HcaT6Rciw1XURIQUItO2dYNtn2trGHSGr0vZyCp2MhYZuOBvoM
	 OtMhPQFPz5DBa3a1ILGTC3NyLxlHdLQ1aiHJRUUR5X+DBe4AzzOfygnLUAhvAlwcetA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797748584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MEKtdja4Kd8B8C/RnJ2c5YRqApdA3IbosPsr+bA1GX0=;
	b=GG0ikEcLFFq08DAKAEJ/XtLmoE1PUdpzEbp2eCU2EQSLOJmZcUopiVW42waUGBjYjpj5
	 lavouknu2Q7nW7e15j8cM2ZY2ZAK0Y3JdKn3fAxw+i/qi0pqPDrztBqpSvaKGuCk9maVR
	 YzGtV5/GjZeS8beMRK81ojqbh1tzUYiOrXeAp7wHLv8ksit+ppUjF1bbBLSP0b/vW+Oa1
	 3+uL9jiM9XLe/ZUnzjf3SSyXi4cRtD0IoQwIudpEdoCn4DOClv19z5MyzLen4bKgKTwF8
	 NHI29GOsbuRACVMYyqQeM7hXgXKsumC3mVwDvMhmWJcH51Dg/6S84cS+JarJu1ew5Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RGpCKicK;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56E17606A325
	for <linux-input@vger.kernel.org>; Sun, 20 Dec 2026 06:36:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56E17606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RGpCKicK
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38ab8092b33so65859eec.1
        for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 22:36:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797748582; x=1798353382; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MEKtdja4Kd8B8C/RnJ2c5YRqApdA3IbosPsr+bA1GX0=;
        b=RGpCKicKJcvQxoguHD2PMBM4Z1oceVH8T4XTNsbDidIyUZ2qYlT+Meh3Y430yr8BLP
         lG+bItE9emoEIQ7cP89KCJAWzQeOwDU2ZNMaaZPPrRMDCeOBAB1SQp5B5e4pJ5PrAyVE
         B4cjI6dqXpUdVtDC0DuQmoVOLKdygB54q6WI6kCTUZz+kTG+ECFYq21JbUAXm3i4C28t
         sRLspjReNaEEuHBvI24O3thn9qk1JiV6B8pw134QINm9fIZu4ahZQDm8l5ANLv3xXQvG
         jpeVCdItHxC7f/18vMqrydPlrjyV7eqsIVL6cARPSAtxXZzQ2QHH0GgO4Ia6qcwigny1
         6aHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797748582; x=1798353382;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MEKtdja4Kd8B8C/RnJ2c5YRqApdA3IbosPsr+bA1GX0=;
        b=bf6PDXs5cIo8cklyJbZJLwCWThoCWdopJA6Xzha8HwrIgmcZK5lsDWLVtKTjnN4G77
         iSIdjhD2+fOfOWJMvbJ2YTQjds5vj5ijqUqLd+beuVNVhqBLPKrUK4m7AS5CffpdpVzR
         KDXNNCsSFTPQhNp3T+siabwObpK0MKh+2lYP8UlNw5qwTHpBOQ/KrvwTEqjsqKQeHl92
         mSFHFUsdLYblUm7bkXOfjAoEfE/mRbeW+zDQXsF7TTs+tH3tUSzbuvBJ6Y9mwOPD4b80
         bbABz2757wqivHVM0epR7BNDUJXCo8+yfhuBEPeSrgCEskIGupcONAXqzhECISGnIsAA
         4izQ==
X-Forwarded-Encrypted: i=1; AL+hErFO+oP3BcB5GiSvEco2XlbjJvFNgVWXu1LJM9rQID4MShQoxRCm6ZhtpyrvYuZHMGrSMS1D2A5yiw6B7g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHq1dHZ8/qzofqrIpYudpa6AIczOiaeALdkki85kUYXQWbnzQqR
	FBKWw5cwUAWCQpRvYQfalggkG9vUx9t6EJ9FNi2ySJcjsdFYInp4Rxd/txMVIQ==
X-Gm-Gg: AZFdTZdN89IQaQO2WkNW5GeRD1xHG5GHUZExPkRwsKksAc1pEXzYOyrQb2xzD2SFGPL
	4V+O+SF/pUyPhv9Fc8Gw0gUngUlPyJfbpo55C4bokJz9h3X+oDTB7g9sgoDI96Wrpuxhmd5qn9z
	xvkeRH0Xv5rN2k+yI8OEnu2JOXLuYCJmP4CFuVa4YKdERQJpXY7y6hzLKalwAgp2ujkfGlhG1hY
	c7lxAYK1gZWqf+o3Cfrfj8V38xVDiL2qN6ns9AxVqPS+G+hNW+ENnGkUMdAclBEsXX66ABAZmeM
	RHQbBogLNOe+x8nnqpuyblNDfjOO1J4QxKHaWhstY3uGnh5t/FU0EYcj27uB8QYajOssmol7YEz
	WiJcXJy5Q4yiK3iLY29dQAvYRpB96vfSBA615OeZBK1GkYWIIrdEZafNGUKJBQwRRsr5g4iGDqg
	BLhMcGLPvANgUUxgvlpEJt5Tz8KfH6+gxMaaz12qJGWLltoIbZwEzRvUy8h8HjR79Mq18bQQS0m
	RRDClX8tbxGVYutRjEYbirUn6vgy4CUx+nGXBGd3tbSf2zRJ0i9GeaUW2dAbmRuyb1QKhhK/iVC
	DWoWOm9txS0y9IVIXxcJ/Q+UR2OqSfc3c321Lux9S3jX5UQQMHxu6Nj6Ne2DkNAxdkurMtwfJ59
	M6IojQDaUppDsUevGSIfhXNzmoSn9+nf5HOpvj4yBeBZbGfevQGQ4Wp5RL7MO
X-Received: by 2002:a05:7300:6145:b0:386:959c:11ac with SMTP id 5a478bee46e88-38a9cf5b122mr5362655eec.6.1797748582315;
        Sat, 19 Dec 2026 22:36:22 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:6d70:29a5:31e2:f246])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea2bcsm12351605eec.3.2026.12.19.22.36.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 22:36:21 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Hans de Goede <hansg@kernel.org>
Cc: Maoyi Xie <maoyixie.tju@gmail.com>,
	linux-input@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] Input: silead - switch remaining transfers to plain I2C
Date: Sat, 19 Dec 2026 22:36:18 -0800
Message-ID: <20261220063618.2289775-1-dmitry.torokhov@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

With touch data reads moved off SMBus to plain I2C, none of the
remaining register accesses need SMBus helpers either. Replace the
remaining i2c_smbus_*() calls with local i2c_transfer() and
i2c_master_send() helpers, drop the unused SMBus block functionality
checks in probe, and avoid per-word allocations during firmware upload.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/input/touchscreen/silead.c | 104 ++++++++++++++++++-----------
 1 file changed, 64 insertions(+), 40 deletions(-)

diff --git a/drivers/input/touchscreen/silead.c b/drivers/input/touchscreen/silead.c
index dc599180778c..b7d374b4e3bd 100644
--- a/drivers/input/touchscreen/silead.c
+++ b/drivers/input/touchscreen/silead.c
@@ -239,32 +239,63 @@ static bool silead_ts_handle_pen_data(struct silead_ts_data *data, u8 *buf)
 	return true;
 }
 
-static void silead_ts_read_data(struct i2c_client *client)
+static int silead_ts_read(struct i2c_client *client, u8 reg,
+			  void *buf, size_t len)
 {
-	struct silead_ts_data *data = i2c_get_clientdata(client);
-	struct input_dev *input = data->input;
-	struct device *dev = &client->dev;
-	u8 *bufp, buf[SILEAD_TS_DATA_LEN];
-	u8 reg = SILEAD_REG_DATA;
 	struct i2c_msg msgs[] = {
 		{
 			.addr = client->addr,
-			.len = 1,
+			.len = sizeof(reg),
 			.buf = &reg,
 		},
 		{
 			.addr = client->addr,
 			.flags = I2C_M_RD,
-			.len = SILEAD_TS_DATA_LEN,
+			.len = len,
 			.buf = buf,
 		},
 	};
+	int ret;
+
+	ret = i2c_transfer(client->adapter, msgs, ARRAY_SIZE(msgs));
+	if (ret != ARRAY_SIZE(msgs))
+		return ret < 0 ? ret : -EIO;
+
+	return 0;
+}
+
+static int silead_ts_write(struct i2c_client *client,
+			   const void *buf, size_t len)
+{
+	int ret;
+
+	ret = i2c_master_send(client, buf, len);
+	if (ret < 0)
+		return ret;
+	if (ret != len)
+		return -EIO;
+
+	return 0;
+}
+
+static int silead_ts_write_reg(struct i2c_client *client, u8 reg, u8 val)
+{
+	u8 buf[] = { reg, val };
+
+	return silead_ts_write(client, buf, sizeof(buf));
+}
+
+static void silead_ts_read_data(struct i2c_client *client)
+{
+	struct silead_ts_data *data = i2c_get_clientdata(client);
+	struct input_dev *input = data->input;
+	struct device *dev = &client->dev;
+	u8 *bufp, buf[SILEAD_TS_DATA_LEN];
 	int touch_nr, softbutton, error, i;
 	bool softbutton_pressed = false;
 
-	error = i2c_transfer(client->adapter, msgs, ARRAY_SIZE(msgs));
-	if (error != ARRAY_SIZE(msgs)) {
-		error = error < 0 ? error : -EIO;
+	error = silead_ts_read(client, SILEAD_REG_DATA, buf, sizeof(buf));
+	if (error) {
 		dev_err(dev, "Data read error %d\n", error);
 		return;
 	}
@@ -330,26 +361,23 @@ static int silead_ts_init(struct i2c_client *client)
 {
 	int error;
 
-	error = i2c_smbus_write_byte_data(client, SILEAD_REG_RESET,
-					  SILEAD_CMD_RESET);
+	error = silead_ts_write_reg(client, SILEAD_REG_RESET, SILEAD_CMD_RESET);
 	if (error)
 		goto i2c_write_err;
 	usleep_range(SILEAD_CMD_SLEEP_MIN, SILEAD_CMD_SLEEP_MAX);
 
-	error = i2c_smbus_write_byte_data(client, SILEAD_REG_TOUCH_NR,
-					  SILEAD_MAX_FINGERS);
+	error = silead_ts_write_reg(client, SILEAD_REG_TOUCH_NR,
+				    SILEAD_MAX_FINGERS);
 	if (error)
 		goto i2c_write_err;
 	usleep_range(SILEAD_CMD_SLEEP_MIN, SILEAD_CMD_SLEEP_MAX);
 
-	error = i2c_smbus_write_byte_data(client, SILEAD_REG_CLOCK,
-					  SILEAD_CLOCK);
+	error = silead_ts_write_reg(client, SILEAD_REG_CLOCK, SILEAD_CLOCK);
 	if (error)
 		goto i2c_write_err;
 	usleep_range(SILEAD_CMD_SLEEP_MIN, SILEAD_CMD_SLEEP_MAX);
 
-	error = i2c_smbus_write_byte_data(client, SILEAD_REG_RESET,
-					  SILEAD_CMD_START);
+	error = silead_ts_write_reg(client, SILEAD_REG_RESET, SILEAD_CMD_START);
 	if (error)
 		goto i2c_write_err;
 	usleep_range(SILEAD_CMD_SLEEP_MIN, SILEAD_CMD_SLEEP_MAX);
@@ -365,20 +393,17 @@ static int silead_ts_reset(struct i2c_client *client)
 {
 	int error;
 
-	error = i2c_smbus_write_byte_data(client, SILEAD_REG_RESET,
-					  SILEAD_CMD_RESET);
+	error = silead_ts_write_reg(client, SILEAD_REG_RESET, SILEAD_CMD_RESET);
 	if (error)
 		goto i2c_write_err;
 	usleep_range(SILEAD_CMD_SLEEP_MIN, SILEAD_CMD_SLEEP_MAX);
 
-	error = i2c_smbus_write_byte_data(client, SILEAD_REG_CLOCK,
-					  SILEAD_CLOCK);
+	error = silead_ts_write_reg(client, SILEAD_REG_CLOCK, SILEAD_CLOCK);
 	if (error)
 		goto i2c_write_err;
 	usleep_range(SILEAD_CMD_SLEEP_MIN, SILEAD_CMD_SLEEP_MAX);
 
-	error = i2c_smbus_write_byte_data(client, SILEAD_REG_POWER,
-					  SILEAD_CMD_START);
+	error = silead_ts_write_reg(client, SILEAD_REG_POWER, SILEAD_CMD_START);
 	if (error)
 		goto i2c_write_err;
 	usleep_range(SILEAD_CMD_SLEEP_MIN, SILEAD_CMD_SLEEP_MAX);
@@ -394,7 +419,7 @@ static int silead_ts_startup(struct i2c_client *client)
 {
 	int error;
 
-	error = i2c_smbus_write_byte_data(client, SILEAD_REG_RESET, 0x00);
+	error = silead_ts_write_reg(client, SILEAD_REG_RESET, 0x00);
 	if (error) {
 		dev_err(&client->dev, "Startup error %d\n", error);
 		return error;
@@ -465,10 +490,12 @@ static int silead_ts_load_fw(struct i2c_client *client)
 	fw_data = (struct silead_fw_data *)fw->data;
 
 	for (i = 0; i < fw_size; i++) {
-		error = i2c_smbus_write_i2c_block_data(client,
-						       fw_data[i].offset,
-						       4,
-						       (u8 *)&fw_data[i].val);
+		u8 buf[1 + sizeof(fw_data->val)];
+
+		buf[0] = fw_data[i].offset;
+		memcpy(&buf[1], &fw_data[i].val, sizeof(fw_data->val));
+
+		error = silead_ts_write(client, buf, sizeof(buf));
 		if (error) {
 			dev_err(dev, "Firmware load error %d\n", error);
 			break;
@@ -484,9 +511,9 @@ static u32 silead_ts_get_status(struct i2c_client *client)
 	int error;
 	__le32 status;
 
-	error = i2c_smbus_read_i2c_block_data(client, SILEAD_REG_STATUS,
-					      sizeof(status), (u8 *)&status);
-	if (error < 0) {
+	error = silead_ts_read(client, SILEAD_REG_STATUS,
+			       &status, sizeof(status));
+	if (error) {
 		dev_err(&client->dev, "Status read error %d\n", error);
 		return error;
 	}
@@ -500,9 +527,9 @@ static int silead_ts_get_id(struct i2c_client *client)
 	__le32 chip_id;
 	int error;
 
-	error = i2c_smbus_read_i2c_block_data(client, SILEAD_REG_ID,
-					      sizeof(chip_id), (u8 *)&chip_id);
-	if (error < 0)
+	error = silead_ts_read(client, SILEAD_REG_ID,
+			       &chip_id, sizeof(chip_id));
+	if (error)
 		return error;
 
 	data->chip_id = le32_to_cpu(chip_id);
@@ -664,10 +691,7 @@ static int silead_ts_probe(struct i2c_client *client)
 	struct device *dev = &client->dev;
 	int error;
 
-	if (!i2c_check_functionality(client->adapter,
-				     I2C_FUNC_I2C |
-				     I2C_FUNC_SMBUS_READ_I2C_BLOCK |
-				     I2C_FUNC_SMBUS_WRITE_I2C_BLOCK)) {
+	if (!i2c_check_functionality(client->adapter, I2C_FUNC_I2C)) {
 		dev_err(dev, "I2C functionality check failed\n");
 		return -ENXIO;
 	}
-- 
2.98.0.rc2.307.g244b56dba8-goog

