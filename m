Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343768;
	b=JTx5n+xMCeBuKZKveeuX0tkQ/XnqLlgnNhZ0hgZyVBecyE1+JQZjkdq5Fl3Ew9YTSlxY
	 t2e6clPCqdZweS48hsd9H3CBxFMmj0mC3y5pJqfyTjZBoILX7h/1DdL5+0AnsUF/V1+nL
	 sFpe9gEmDi9DcaJ0OA7ofAZKy+jPW3HB2q4Uof6S6OshSGICPRCSVdh7C95fjxVDTBVPO
	 ezgdsUyP2dgyVhVDL78noUqr7qjfqYo4NktPHZXEz+1zhoyvnYuAKCS9R2mv53qXxTh5W
	 9OqvY1pa6KSHSsmq2QaRfOZetw6TfH7ASkjdJXBABFeag7IApLPZEnJBoK/JK2eB7ZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343768;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TTZG1t01x7bjaLJHxUmbNEHn2wQDB0qA7HQ99Z2R5a4=;
	b=nWrYOKLSWdxJl13GVOj1XYkIQ6O+g2+NBNkSbpzd1F3Q9EtEuJRBp2hbANUMb/4hQITs
	 dTVtCHqjfXy7dElnGSRT91cCER0xsqctsQoRigYoHORDUFD/KnJnjoM0B8Cmm61daP0FQ
	 nt0rTu+DoLQvQHETdXv0Kh+YRQfcrQxx6VoC5FESis4/YO120w3UqSKxMOe4dzFngiDZe
	 3kh5wnPov2a4VijR7KJGVH3/etUUw2Valw0okRP6DZzPQnFt2iW4XVGA7BTN/pM/TXYb3
	 k+9e4rXqcnn2Sxd1hBI5A+npoJw21cvg8tOMQ2s20l3Y8RCk3uShiVCNPQD9TGqgB8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iLMHuaAx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 562F060A382A;
	Sun, 27 Dec 2026 03:56:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iLMHuaAx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343767;
	b=sORIiKt9XF0f+N4PB2Biip0HncZ6JaD1Q7Dan+6uF6TS0NWMWTiXPOg9UB+8beVweV4h
	 AQisEw2e/EaTfqEB4noWR8TGcwDRurS5dlsu/fAQAzxtMgJwZfnkBRHFMSGiAz+7eZDyf
	 QGCeEyPutcxS90L6mDcF6iDQ4eFuK69AZk36GvzDyDFGvLKM/2p1OCw6s1bbIv/i2Wm8r
	 VCfN+tVDayW0kLIvMaof8DXBssnGjqVj0xMa+iDgm81BCD80VrukJv5Fkst9Fr8rqbmpb
	 +K39DGjole7utxMs8lp3znilL97YKFUUZNM/DhcZ2CG4oFIUG23kR1ZrGmPU7A7O3lg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343767;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TTZG1t01x7bjaLJHxUmbNEHn2wQDB0qA7HQ99Z2R5a4=;
	b=VTrTeh0+5KPc1zF+H7e0FNcTQ/+/EoWERLYnAY2uZNxp245dSOYzZ6yotNVaGLj9aVos
	 XeN6wvfn2Zov7hrup1CFwRbfKY2ESO0FkOMtjE75fCOFc4ZNQ2hM37vBe3AnibwbNdrHA
	 Cy4xWuBOw8wahGa3vNM4uyPN5oFeQo/r+wCtoT2ypaikG4KQJ1f1mvVf6pBoLnvaxhlq2
	 M8SZmzadWk/iudxmiHAFtvkBo6glv9aBUhGp7tuZtpSHHsup0PeTSJA3h8yGb4Qf4To7R
	 p1ChZi3E66CLu29cib58zdD9tjPUCPLmj+l8p9thDVXzWH4/pQlEdZfo2rxYD/izT6A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 52B6F1F00AF5;
	Sun, 27 Dec 2026 03:56:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343767;
	bh=TTZG1t01x7bjaLJHxUmbNEHn2wQDB0qA7HQ99Z2R5a4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iLMHuaAxV1x8DBdP/CTWRn4Ixmsgkoydkd6TvSIO5kStu5YaYCj/okxz8GmmAudpI
	 69p0B76PcJh5YBXfV9n5l+MI8VtrdiDBN6Njx9DiovhbMFiAokTOcwgMWLyHp9bO9y
	 iZpZhcZYC61dqYZP39M45o2o0q1D/Ovx2lCfZtqKkNmISUyy6zwQGSoFBk/vEKv1+m
	 wxxG1G6F3+WJXQg7WV3Cqx0vBMOEASKhJfEGy/doO3G/KSF5ypPqHnO7GOKCW120SM
	 G1mQGeQBqozhwTYiGFCSVbBilMcWb542Fg32KWHKea0t8Sx6KwQmVlNTrQcrFynQxA
	 COZu36MeQmwhg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1934D57F21;
	Sun, 27 Dec 2026 03:56:01 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:13 +0200
Subject: [PATCH RFC 09/48] nvmem: core: Add a way to get the device and the
 offset of a cell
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-9-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
To: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, 
 Bjorn Andersson <andersson@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Sebastian Reichel <sre@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, Nam Tran <trannamatk@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org, 
 linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, 
 linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, 
 linux-sound@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2933;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Q3Ab94sm7JudQnU12n3cTOGV5GdxEx3bsPt83zM/PrU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIwkUI3wpF2jH2Zqnuxw1owWzRSqtgF8U47z9
 XaYyUL29XOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMJAAKCRCLPIo+Aiko
 1RqZB/9WcHS/I3A3WPmzvRckSr7JkU7b47a4DtEHGFGxIqdGBODAA2msyGNJt6vWTyfpAfa6Ex9
 evAp2fp9NV7C+82innYb6O+l2adaRCpsZTQLH0XQsYiFpUi2flzrq8W61F9fzRqhJqZ6GCra1vF
 ImhwEalwPSYXUWKAcH+VHkHu319qVnlbNGlMrsEPxNrDYn1KLszLnAWLoO4PGlw7UWE1r7Wx5mI
 W1yIfy7JZdv8GmdZUy1pOb8mV+v9JW222i9rIfGuHKLePtNepQ1u7rpeu0XgItP5iUypEj++wcp
 ou3+MO55OHAS4CMlLlBIxnZQBOIROhFUIY0ShuelO9lY7sMT
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

A cell can only be written as a whole. This doesn't work for the cells
which are shared with the hardware or the firmware: updating a single byte
requires rewriting all other bytes, overwriting the changes made by the
other side in the meantime. For example, the Qualcomm LPG driver uses a
block of the PMIC memory, which also contains the counters updated by the
PMIC.

The functions reading and writing a part of the NVMEM device already exist,
but the consumer of a cell has no way to use them, since it knows neither
the device nor the location of the cell.

Add a function returning both of them.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/nvmem/core.c           | 19 +++++++++++++++++++
 include/linux/nvmem-consumer.h |  7 +++++++
 2 files changed, 26 insertions(+)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index 0da4c509ad40..acd7dcf0e5c3 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -2283,6 +2283,25 @@ size_t nvmem_dev_size(struct nvmem_device *nvmem)
 }
 EXPORT_SYMBOL_GPL(nvmem_dev_size);
 
+/**
+ * nvmem_cell_device() - Get the nvmem device and the location of a given cell.
+ *
+ * @cell: nvmem cell.
+ * @offset: returned offset of the cell in the nvmem device.
+ *
+ * The device can be used with nvmem_device_read() and nvmem_device_write() to
+ * access a part of the cell. It is valid until the cell is put.
+ *
+ * Return: nvmem device containing the cell.
+ */
+struct nvmem_device *nvmem_cell_device(struct nvmem_cell *cell, unsigned int *offset)
+{
+	*offset = cell->entry->offset;
+
+	return cell->entry->nvmem;
+}
+EXPORT_SYMBOL_GPL(nvmem_cell_device);
+
 static int __init nvmem_init(void)
 {
 	int ret;
diff --git a/include/linux/nvmem-consumer.h b/include/linux/nvmem-consumer.h
index 5315bd862f5f..c4d3d737823d 100644
--- a/include/linux/nvmem-consumer.h
+++ b/include/linux/nvmem-consumer.h
@@ -57,6 +57,7 @@ void nvmem_cell_put(struct nvmem_cell *cell);
 void devm_nvmem_cell_put(struct device *dev, struct nvmem_cell *cell);
 void *nvmem_cell_read(struct nvmem_cell *cell, size_t *len);
 int nvmem_cell_write(struct nvmem_cell *cell, void *buf, size_t len);
+struct nvmem_device *nvmem_cell_device(struct nvmem_cell *cell, unsigned int *offset);
 int nvmem_cell_read_u8(struct device *dev, const char *cell_id, u8 *val);
 int nvmem_cell_read_u16(struct device *dev, const char *cell_id, u16 *val);
 int nvmem_cell_read_u32(struct device *dev, const char *cell_id, u32 *val);
@@ -129,6 +130,12 @@ static inline int nvmem_cell_write(struct nvmem_cell *cell,
 	return -EOPNOTSUPP;
 }
 
+static inline struct nvmem_device *nvmem_cell_device(struct nvmem_cell *cell,
+						     unsigned int *offset)
+{
+	return ERR_PTR(-EOPNOTSUPP);
+}
+
 static inline int nvmem_cell_read_u8(struct device *dev,
 				     const char *cell_id, u8 *val)
 {

-- 
2.47.3


