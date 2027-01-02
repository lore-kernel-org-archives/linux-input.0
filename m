Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798891983;
	b=Ndw71ubY5pbYzqLarzFH8ulNQiInENHvK8cuRUKAEyuWoWn97iOhTeu3B5HOwMBmFfp1
	 17Or/n7WkaFCPoL/2Lhs18rmgG2FyYoZB0+RegCPiE8PoX7iy0Xsm4hFN73RvnGfI1hDw
	 wFhgvNnXbHVkeR0agfCwCfEa+UhUFf+iJPG/c8IpZgEILj9onIYIUf+4XIEGMxTJieWug
	 y6D8kY1Hi66QvIt2Knlqvx7eshdE4ZCo1/yJtpq3jSWgTc7qzDJKeF3mFq9OU/5LIeaZV
	 iXwLqOqLDPGX76y7AC7KsqRlZnRiCUxqiTMQkiC6NNfSSp0abAIMh9LJ8wPwtd6QsNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798891983;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Vl0Jlb+HKfxELmfGQvgpU5E6Rr3UbnsJWj5iEcVdyJ0=;
	b=U12ZjM4y4BOD1rxmC63oqBgMnXgHxa96cE4PLz7SSrfdoaZJohD65CgzoONJUn4wn1bi
	 KWdErtG4BwjrIwkimMS63EJIQax6umlzuRiF5yxEcfPInH7BWMz706XqeuZBAPeVp6qiS
	 qGK/hPpkFobBEnzjaDIKWLlMqrD6EF/9L2C0XadtkqaiMAbjMXa7cfytt5Qhv+Pg804uU
	 LsEyDV8PhiQZAYyL1r7jzXlyYTLUvArFhNouSotEk1aM0S/8voBFVgisVxPjf+hC63QSU
	 kaOvP/h/bJNFwyAUmuSNX0wlOxXvdz6YWtLATYbLYVt5+MvI4oqXFpBszu6XyrXq7EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nura.eco;
	spf=pass smtp.mailfrom=nura.eco;
	dkim=pass header.d=nura.eco header.i=@nura.eco header.a=rsa-sha256 header.s=key1 header.b="iAb/hHoD";
	arc=none smtp.remote-ip=95.215.58.104
Received: from out-104.mta1.migadu.com (out-104.mta1.migadu.com [95.215.58.104])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8155E606A31F
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 12:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8155E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nura.eco
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nura.eco
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nura.eco header.i=@nura.eco header.a=rsa-sha256 header.s=key1 header.b=iAb/hHoD
X-Envelope-To: linux-input@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=TVdlU7vSGhjScK5WQoyC5k7RoPgWcA73k1SPWFwj0aQ=;
 c=simple/simple; d=nura.eco;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798891980; v=1; x=1799496780;
 b=iAb/hHoD/MKRMN3blHM8lHOF7tXfdtA3AQzT+0dFotOOFJK+nT8ajOO6NPNuBkgtlD3+8N+/
 a4I3sy1IFyf/EZsyJKyYMEkii1H2dGYTBskwlJ+UeyQrKCOx3HDME5XSlVOb0assWr+4B1CMVJG
 QQcYpjklQSOpFbWZ2THRUlxFmA1p7NPLpzvHAD3ff4Nlcf2NGXJCSpVtXUoSQFWEaSwNFcbnsX1
 N1SCSB+kNA1kFF+pq/eeApjNKMkknDY6afp2Ax29OzMkYhWpXDbxMYy5brW8U8GZZnwyiUPIJg2
 8PcOdW3lqu7aGtys2Q3dSobBdomgHCUYeBuZW7gOveKQw==
X-Envelope-To: linux-input@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1e4ff49f562d656b;
	Sat, 02 Jan 2027 12:13:00 +0000
X-Mizu-Trace-ID: 1e4ff49f562d656b
X-Migadu-Flow: FLOW_OUT
From: Anton Bambura <jenneron@nura.eco>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org,
	~postmarketos/upstreaming@lists.sr.ht,
	Vivek Desai <aqemail@gmail.com>
Subject: [PATCH v2 2/2] input: adc-joystick: support IIO_CHAN_INFO_PROCESSED
Date: Sat,  2 Jan 2027 14:12:05 +0200
Message-ID: <20270102121205.101216-3-jenneron@nura.eco>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270102121205.101216-1-jenneron@nura.eco>
References: <20270102121205.101216-1-jenneron@nura.eco>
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

This is required to use with qcom-spmi-adc5 driver on SDM845-based
AYN Odin handheld console.

Signed-off-by: Anton Bambura <jenneron@nura.eco>
Tested-by: Vivek Desai <aqemail@gmail.com>
---
 drivers/input/joystick/adc-joystick.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/input/joystick/adc-joystick.c b/drivers/input/joystick/adc-joystick.c
index 71aa1f07bc443..f168d4621e52a 100644
--- a/drivers/input/joystick/adc-joystick.c
+++ b/drivers/input/joystick/adc-joystick.c
@@ -16,6 +16,7 @@
 struct adc_joystick_axis {
 	u32 code;
 	bool inverted;
+	bool read_raw;
 };
 
 struct adc_joystick {
@@ -41,7 +42,11 @@ static void adc_joystick_poll(struct input_dev *input)
 	int i, val, ret;
 
 	for (i = 0; i < joy->num_chans; i++) {
-		ret = iio_read_channel_raw(&joy->chans[i], &val);
+		if (joy->axes[i].read_raw)
+			ret = iio_read_channel_raw(&joy->chans[i], &val);
+		else
+			ret = iio_read_channel_processed(&joy->chans[i], &val);
+
 		if (ret < 0)
 			return;
 		if (joy->axes[i].inverted)
@@ -231,7 +236,7 @@ static int adc_joystick_probe(struct platform_device *pdev)
 	struct adc_joystick *joy;
 	struct input_dev *input;
 	unsigned int poll_interval = 0;
-	unsigned int num_chans;
+	unsigned int num_chans, i;
 	int error;
 
 	chans = devm_iio_channel_get_all(dev);
@@ -279,6 +284,14 @@ static int adc_joystick_probe(struct platform_device *pdev)
 		return error;
 
 	if (poll_interval != 0) {
+		for (i = 0; i < num_chans; i++) {
+			error = iio_channel_has_attribute(&chans[i], IIO_CHAN_INFO_RAW);
+			if (error < 0)
+				return dev_err_probe(dev, error,
+						     "Unable to query IIO channel %u\n", i);
+			joy->axes[i].read_raw = error;
+		}
+
 		input_setup_polling(input, adc_joystick_poll);
 		input_set_poll_interval(input, poll_interval);
 	} else {
-- 
2.56.1

