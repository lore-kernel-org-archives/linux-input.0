Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561170;
	b=Icdm7mrEmBRU5EfVTE9qPASjnqmVxhp5Tlg3vqiWZhrhGOI1PMNPcqq3W1lCD0FYKXJa
	 rEkUw2oUjKfZRVQOYkovAX5vgpiBYna5n+VaQS9iqv1au0DsjTzuwk6/FmU/ggcbHQyLs
	 Pbktwksg9f0T0OjavrEBOA6OtAlf8YZOKO4moI7Df8z7f+fwedU+POnItKIechNLMZ8zr
	 DaubhZbleIF50RGb7cAY7oUinN7S14EO+LXE8z1tQ1J+I87+AGjJMClbi7Yg+k7E+LRx5
	 ttSr68KXSbC39ULxki1y7hLaVjRgeM+Ie6SMs7nU937AkMTrbKg441AH8BzjVq9RdTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561170;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8QWufRMkmrYz7FE6yRISM7gblhfMxkGri4zrzDQXksc=;
	b=49pzd119Ixwmap2VugvP0iODh5AJl4eKmUlp4vnESWrbNq65Wq7YwSvx6sZrblHD/G4O
	 IopIxUQgRe1Z1+EthlUghqDz+qLxUyTWNEnh59ZYxPRSsoneQG5lF0DCYWMqeLLMvqf3W
	 pq4gR93Azk58carUSL+3etKa2/WYivLBYafC9L+UynbfPm9O1Wmjsmt7NdpHb5CiIPnk2
	 aS+ehmr3FgNqiwcrdAHE4P19t6FQyle4JaHESL7oD3g/fw4U7ArhgOsx19auPCQYX2vE6
	 bIdeoYZNjsGYJsnw8LTnJN9opf0XKRKVWGuq95WGyx8UwhoSm29+LmUivgwCH61opgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSRWr2tz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0584360707ED;
	Tue, 29 Dec 2026 16:19:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSRWr2tz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561169;
	b=iu9WqudTDE/nzl8MtMsJ8MeWGgrMANp1cwhGEuZofH3vH/UTCOWDwc/Fj2r59J/qcjvg
	 OBsKP59z7B4VvhHP66ttk66/E+rCWPGw1eQnkrcM3G+RIaNOZS1eflGpRfdtK9OrbYnBb
	 X+McOXw4y4q7S7+Le3y6SR0pmwsHHy4CQgQm+E8AelUgn+rIBNWv7U6JoteeVUbB7RfCs
	 7h6YzeClVdfgNbkvF9r/QLsNSAR9/nve3kPJxFoYjMhKiBPt/X6e89Pe/VpGM8CUD3TIH
	 4VT5ahwdwleFSxRQiVAlpoYQOLf2sEOptNfaP3lgkTSfENsHtO3OlOSM9TEHfYJULrQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561169;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8QWufRMkmrYz7FE6yRISM7gblhfMxkGri4zrzDQXksc=;
	b=EfGhwj53HdwjBnOeUpB4AyVF45LExtJOHkqz6/3JR/nFv+DaEOCIvJ7BUmoAsj/SQXD1
	 sv/ylq6+C90KD5Ne5TtqM9etIh76ViL1P+JdCUcOxrOdB3wzEs7xpi2nMAub6IFefqbTr
	 Wbj4f+jnjvc+1TWXUw3pU5uYcMAX32+cSvA9T95i4/toGoeDZYIk0fJof3tSxpghKqb8t
	 C5QKcxzY5k8BoOYAYN2WZUp/9t736JeNpqp0jPKeAGm0xDM49DGNDYSqLdrMR8ojd8n4Q
	 3lmitjN1yMtqMfOVGxyCCGuYMCJQ4BHI89LpXTn95kOltMNae/qUzkn2B+FuGOJSL4A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DCF9C1F01552;
	Tue, 29 Dec 2026 16:19:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561169;
	bh=8QWufRMkmrYz7FE6yRISM7gblhfMxkGri4zrzDQXksc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bSRWr2tzCMb9RqJoq/wWiz5nIwJfZRqf/cZIZX6qAGsfBAKie8U1arYTXr1PrlzMl
	 ZethF2oJQNSfmPTMzLldND7a3kQcr6aWVR6JItB9ZJvB8F9METOa1SgUbHShOeePSo
	 qkbaiMTmtlXn5UMHGmTlCmRSshB77fa9G4lm1I0UQl4rDsxw+XfI/ZGL6RfHzv748c
	 BQUXChbvcogF4A/4QH5f1FqUZ9zT9dyv5GFraxVUwiXyMMEK8YxVSCUJwKvgbANPMS
	 kITPP4O/7p+z758ybM03DVjZT+pvI02kNbu21Tvi/AwBaUQC9MZUWvi/iLRNZT4RQU
	 R8CBfjKKTNNDQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4FFFA58788;
	Tue, 29 Dec 2026 16:19:16 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:10 +0200
Subject: [PATCH RFC v2 14/55] nvmem: core: Add a way to get the device and
 the offset of a cell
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-14-93df25316059@oss.qualcomm.com>
References: <20261229-b4-spmi-pmic-flat-v2-0-93df25316059@oss.qualcomm.com>
In-Reply-To: <20261229-b4-spmi-pmic-flat-v2-0-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3447;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZmZGeY6y23ffNbvFvPC5HiHk4U8NqDlnETGom1qoB8k=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM90yZePxwVCSweHtBG8aI1m0/EOJdkSKfsBVB
 rv2jNm3pO+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdMgAKCRCLPIo+Aiko
 1QXmB/oDmrzLYAuhdOAI8L4RAMrEWUyBqof8DI1cgW3r0Xosz/7al9B6nr020uzuPfs8bHUCuwB
 SegVeVfUuQWMK6X5nz34tsg1TT93EeiPhZ+yrEnSfdMhV88Gb3dVHA2O9nGMWAAiPQazKnw5+R8
 PG+t07aumzencnOLwGcwB3XTRI7Ju47onVlhZbb7eZm+LSyPNOcrRFYeKckCZQAH4mSfc3GJWoH
 12AGTAP3rP1RhgG5lkl2g+gCMsKpsJlJDXvaoKAWnJEpvAXz4iOB9Ue49l6sd3s08y6lsLbMY5G
 FabbqZ2lgqUJlqimdLoDCaWJ+LAaNKbjTsS74Trt6LvPQcn4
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
 drivers/nvmem/core.c           | 31 +++++++++++++++++++++++++++++++
 include/linux/nvmem-consumer.h |  9 +++++++++
 2 files changed, 40 insertions(+)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index 0da4c509ad40..373fbb0078b9 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -2283,6 +2283,37 @@ size_t nvmem_dev_size(struct nvmem_device *nvmem)
 }
 EXPORT_SYMBOL_GPL(nvmem_dev_size);
 
+/**
+ * nvmem_cell_device() - Get the nvmem device and the location of a given cell.
+ *
+ * @cell: nvmem cell.
+ * @offset: returned offset of the cell in the nvmem device.
+ * @bytes: returned size of the cell.
+ *
+ * The device can be used with nvmem_device_read() and nvmem_device_write() to
+ * access a part of the cell. The caller has to keep these accesses within the
+ * cell. The device is valid until the cell is put.
+ *
+ * Only cells consisting of whole bytes and not processed by the provider can
+ * be accessed in this way.
+ *
+ * Return: nvmem device containing the cell or an ERR_PTR() on error.
+ */
+struct nvmem_device *nvmem_cell_device(struct nvmem_cell *cell, unsigned int *offset,
+				       size_t *bytes)
+{
+	struct nvmem_cell_entry *entry = cell->entry;
+
+	if (entry->bit_offset || entry->nbits || entry->read_post_process)
+		return ERR_PTR(-EINVAL);
+
+	*offset = entry->offset;
+	*bytes = entry->bytes;
+
+	return entry->nvmem;
+}
+EXPORT_SYMBOL_GPL(nvmem_cell_device);
+
 static int __init nvmem_init(void)
 {
 	int ret;
diff --git a/include/linux/nvmem-consumer.h b/include/linux/nvmem-consumer.h
index 5315bd862f5f..1bfbe602e33f 100644
--- a/include/linux/nvmem-consumer.h
+++ b/include/linux/nvmem-consumer.h
@@ -57,6 +57,8 @@ void nvmem_cell_put(struct nvmem_cell *cell);
 void devm_nvmem_cell_put(struct device *dev, struct nvmem_cell *cell);
 void *nvmem_cell_read(struct nvmem_cell *cell, size_t *len);
 int nvmem_cell_write(struct nvmem_cell *cell, void *buf, size_t len);
+struct nvmem_device *nvmem_cell_device(struct nvmem_cell *cell, unsigned int *offset,
+				       size_t *bytes);
 int nvmem_cell_read_u8(struct device *dev, const char *cell_id, u8 *val);
 int nvmem_cell_read_u16(struct device *dev, const char *cell_id, u16 *val);
 int nvmem_cell_read_u32(struct device *dev, const char *cell_id, u32 *val);
@@ -129,6 +131,13 @@ static inline int nvmem_cell_write(struct nvmem_cell *cell,
 	return -EOPNOTSUPP;
 }
 
+static inline struct nvmem_device *nvmem_cell_device(struct nvmem_cell *cell,
+						     unsigned int *offset,
+						     size_t *bytes)
+{
+	return ERR_PTR(-EOPNOTSUPP);
+}
+
 static inline int nvmem_cell_read_u8(struct device *dev,
 				     const char *cell_id, u8 *val)
 {

-- 
2.47.3


