Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561173;
	b=2zp7Qvcc+fBVL/EmI1WsuIQUIe3xxD3PoaPY7KXDCIG/gEx+7BSK2QUp3ea9FEA5Omlt
	 d9PHL950fTz+nfCYXaP0R+qtb1HyjF/UxCmiU9ybt1sPa4iLD0wS7ay2ng24jmCG/rkpy
	 RJDx3CXJP2Pai/vLaxxEUY1ZXNczRjEbUMqD/7rvgMs0YeRGnXtGFjRCMwL9z8DcDsGEI
	 3WhuPEmOWWnQIWY+N4dTmywxd5UK5zWw3XcyrGkdBrALil9+UzasG3XzHffGhidjxsQSS
	 b/AeyPmNu0RXBoG9Qqfu7YS3a1fZYd7awUABmtegLx6et+Lykyjdq51cE5luu0Ao4HQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561173;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Rzm/wewZxGzkflpSpfPpbJm5Bo4TKad0WblitaQXIVc=;
	b=XP8VdcBNdovhcNUmP0L37J9HkJzkLwxJ4EnFkGaaTstB5zWvsn/uY3aJujFwEcuiyAIW
	 ec3jm9/f6cIveaw/XES8a9y3G77tkLxcvvMdXSzyRQpnkoWy3IgUsMZM3bIUhMZON2p5H
	 jsw8N+kfsavON92XhOSZpriYBaOh29rudS9zUCOVi9XJXwYfNUTbqH3D19BNtdLQiB2NV
	 5FC83y/zwCPlB+Tf6nazXcUWPRsmduFjxvy/KfB9JFLqFyQSSTLK+vLVEBkbnTMLWhPCe
	 D/oKXH07KfK7EeVfRzeTcmO/qpn8AMc1jQEwlYyPxjjhpI+EGcWvI+jj6FQR+f2x8Uw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ClFpQDXJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A03D606B237;
	Tue, 29 Dec 2026 16:19:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ClFpQDXJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561172;
	b=i23d+oGzqOpN2X4pOjfjmQUUwk/8yR75w/u4S4iVdjC5vrr5SFee7U95L2USRiE39EYO
	 36Yn7I1MiU7u7jfGgt/SE8MuQwcdToK06NwFZs54KaCWVnhl6143A4sQnD+P26rqctUG7
	 JksIsfl8iLRNtdNmzcSCK9nZhKvG8wSmQDBSZ2mcVnJE/8TeBxZzujANr9ZRIKMzfDAEB
	 GrIU22GKy7u2n/kTJCYDnHgLR6nFOR9tuaKp+ubGu8/SnUaME7wvox96apxeUzf/vk+bh
	 x5R5hfzHD+xK4i9eGPbYvqD+B8BYDiKMon3uEFwucuPVKIty0X8Fa0r6Ub5/AvxcmqA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561172;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Rzm/wewZxGzkflpSpfPpbJm5Bo4TKad0WblitaQXIVc=;
	b=XfROgwAoICvF4HdrKTvYdEbFC2QmCb4+tNgVqXHkPnn5dX2/bgcYSSVaVvGNb3uF+83a
	 io7sH+yDrAltQ5vHJngED3OpREuOcVN8jYrUsKps3Nc4uqplG2Jwic7Yz3/pNTXFo1Uru
	 QnALeeD3SEEBLqIjyMoMJs5tSxEIA41pXwB+vXzZzdEdKjl7V+nlpBU3kX9p1Lfg5Yl/n
	 9Qjjt/WUXbLnZLao8KjympMUuxNneK2HfPZcgMltboOEjSd5mOrUHS7LiOiHfUSGjVEVc
	 sQe7EogY54w6084Zu3xZUIUS+Ow/AkTpHW1lhuN6qMulQvFdBmT5Q/FTdU5ulCqjl9A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 05A511F01553;
	Tue, 29 Dec 2026 16:19:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561172;
	bh=Rzm/wewZxGzkflpSpfPpbJm5Bo4TKad0WblitaQXIVc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ClFpQDXJe5trFI0Q48E5/8LDcYNlid+fF/ieAGOZR0Ow8UhPHEHiwXOcM/ejIw+ZZ
	 5OPErXlPj122whq4Cy3X3UuYZmuB1h4KHPPldnm6V1FBmplqOR/p+PrCrzZjVt5Uxu
	 244jcMU0Su6ZItWPvLkzIk5CDJMWP1M6Y5/5h0PFZ2s1QESG8JtYEFf+3WuKdQvwLA
	 skqrzR19+KI6d/v9LQvtTroUA+XYOQ4vJ2FKxG8UUbqwrA3fiSYXRSnfg91T3OwTTG
	 p2ZEbBeoyLutyvMMB+9jbQs5FjJfFr4sdMyXesMQmoDni0ExHhdxwP6FIPeHV2Ubux
	 DXC9If68qXfDQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 96D9F5878C;
	Tue, 29 Dec 2026 16:19:16 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:11 +0200
Subject: [PATCH RFC v2 15/55] nvmem: qcom-spmi-sdam: Support devices
 created by the PMIC driver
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-15-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6517;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=C0HN/EGAOPnnJw2dN5wQS3wZRU+7ZwMMWomB0H/q9Tc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM90zigODF0eRJwsNL0Rl6huDSgXhx5JuTc4hK
 soA8JqMSpiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdMwAKCRCLPIo+Aiko
 1WJZB/wNvIWHkugBij6lgMKML6lQXPR9C4/6L9Nju8grh+z6VRGmhhcVnzyj8+R2Ku2clWkzWre
 /3mE8Gis0O/AFF0rnONfpcqzv7nS8UtpjWRo5LoR0Ktu4o2Qe+tGYN0ggTXnw+6kINEvN4sWl70
 vbzsDez+nY45yXkQvQ7ZdjwoLgljd7DYw1vktT1cDA9x8kFfFX9cfqoX/rqSa01JyQdxnPCt5WY
 xUPv/QHTmntusUjZFtXnkYtAlEME+Eve9GFWrwcMHfMmUdFxDWJC6+nPyLZpnFTnFq+ZtZNFj9h
 6bUFD3KYc+RVVu9P747scVwIMh7zjcefl9o1M8slXW4AHYUr
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The SDAM driver requires a device node with the register offset of the SDAM
module. This makes it impossible to use it if the PMIC is described by a
single node without the register offsets.

A PMIC can have several SDAM modules. They are identical and use
consecutive register blocks, but only 128 bytes in each of the blocks are
the memory. The existing bindings use a device per module and the register
offsets, starting from 0x40, to describe the cells.

Provide a single NVMEM device for all SDAM modules of the PMIC, combining
their memories into a contiguous space of 128-byte pages. The registers
outside of the memory are not accessible through this device. The number of
modules depends on the PMIC, so get it from the platform device ID.

The devices using the existing bindings are not changed.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/nvmem/qcom-spmi-sdam.c | 100 +++++++++++++++++++++++++++++++++++++++--
 1 file changed, 96 insertions(+), 4 deletions(-)

diff --git a/drivers/nvmem/qcom-spmi-sdam.c b/drivers/nvmem/qcom-spmi-sdam.c
index 1b89e944ca86..43ae17a7ce97 100644
--- a/drivers/nvmem/qcom-spmi-sdam.c
+++ b/drivers/nvmem/qcom-spmi-sdam.c
@@ -4,19 +4,33 @@
  */
 
 #include <linux/device.h>
+#include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/of.h>
+#include <linux/nvmem-consumer.h>
 #include <linux/nvmem-provider.h>
 #include <linux/platform_device.h>
 #include <linux/regmap.h>
 #include <linux/spmi.h>
 
+#include <soc/qcom/qcom-spmi-pmic.h>
+
 #define SDAM_MEM_START			0x40
 #define REGISTER_MAP_ID			0x40
 #define REGISTER_MAP_VERSION		0x41
 #define SDAM_SIZE			0x44
 #define SDAM_PBS_TRIG_SET		0xE5
 #define SDAM_PBS_TRIG_CLR		0xE6
+#define SDAM_PERIPH_SIZE		0x100
+#define SDAM_PAGE_SIZE			0x80
+
+/**
+ * struct sdam_data - SDAM modules of a PMIC
+ * @num_pages:	number of the modules, each of them is a single page
+ */
+struct sdam_data {
+	unsigned int num_pages;
+};
 
 struct sdam_chip {
 	struct regmap			*regmap;
@@ -108,12 +122,50 @@ static int sdam_write(void *priv, unsigned int offset, void *val,
 	return rc;
 }
 
+static unsigned int sdam_page_to_reg(unsigned int offset)
+{
+	return offset / SDAM_PAGE_SIZE * SDAM_PERIPH_SIZE + SDAM_MEM_START +
+	       offset % SDAM_PAGE_SIZE;
+}
+
+static int sdam_paged_read(void *priv, unsigned int offset, void *val, size_t bytes)
+{
+	struct sdam_chip *sdam = priv;
+	size_t len;
+	int rc;
+
+	for (; bytes; bytes -= len, offset += len, val += len) {
+		len = min_t(size_t, bytes, SDAM_PAGE_SIZE - offset % SDAM_PAGE_SIZE);
+
+		rc = regmap_bulk_read(sdam->regmap, sdam_page_to_reg(offset), val, len);
+		if (rc)
+			return rc;
+	}
+
+	return 0;
+}
+
+static int sdam_paged_write(void *priv, unsigned int offset, void *val, size_t bytes)
+{
+	unsigned int page_offset = offset % SDAM_PAGE_SIZE;
+	struct sdam_chip *sdam = priv;
+
+	/* Each page starts with the read-only registers */
+	if (page_offset + bytes > SDAM_PAGE_SIZE ||
+	    sdam_is_ro(SDAM_MEM_START + page_offset, bytes))
+		return -EINVAL;
+
+	return regmap_bulk_write(sdam->regmap, sdam_page_to_reg(offset), val, bytes);
+}
+
 static int sdam_probe(struct platform_device *pdev)
 {
+	const struct sdam_data *data = platform_get_match_data(pdev);
+	unsigned int num_pages = data ? data->num_pages : 1;
 	struct regmap_config sdam_regmap_config = {
 		.reg_bits = 16,
 		.val_bits = 8,
-		.max_register = 0xff,
+		.max_register = num_pages * SDAM_PERIPH_SIZE - 1,
 		.fast_io = true,
 	};
 	struct sdam_chip *sdam;
@@ -136,7 +188,7 @@ static int sdam_probe(struct platform_device *pdev)
 	if (IS_ERR(sub_sdev))
 		return PTR_ERR(sub_sdev);
 
-	rc = device_property_read_u32(dev, "reg", &sdam_regmap_config.reg_base);
+	rc = qcom_pmic_get_base(pdev, 0, &sdam_regmap_config.reg_base);
 	if (rc < 0) {
 		dev_err(dev, "Failed to get SDAM base, rc=%d\n", rc);
 		return -EINVAL;
@@ -153,6 +205,8 @@ static int sdam_probe(struct platform_device *pdev)
 		return -EINVAL;
 	}
 	sdam->size = val * 32;
+	if (data && sdam->size != SDAM_PAGE_SIZE)
+		return dev_err_probe(dev, -EINVAL, "Unexpected SDAM size %u\n", sdam->size);
 
 	sdam->sdam_config.dev = &pdev->dev;
 	sdam->sdam_config.name = "spmi_sdam";
@@ -166,6 +220,13 @@ static int sdam_probe(struct platform_device *pdev)
 	sdam->sdam_config.reg_write = sdam_write;
 	sdam->sdam_config.priv = sdam;
 
+	if (data) {
+		sdam->sdam_config.add_legacy_fixed_of_cells = false;
+		sdam->sdam_config.size = num_pages * SDAM_PAGE_SIZE;
+		sdam->sdam_config.reg_read = sdam_paged_read;
+		sdam->sdam_config.reg_write = sdam_paged_write;
+	}
+
 	nvmem = devm_nvmem_register(&pdev->dev, &sdam->sdam_config);
 	if (IS_ERR(nvmem)) {
 		dev_err(&pdev->dev,
@@ -174,8 +235,8 @@ static int sdam_probe(struct platform_device *pdev)
 		return -ENXIO;
 	}
 	dev_dbg(&pdev->dev,
-		"SDAM base=%#x size=%u registered successfully\n",
-		sdam_regmap_config.reg_base, sdam->size);
+		"SDAM base=%#x size=%zu registered successfully\n",
+		sdam_regmap_config.reg_base, nvmem_dev_size(nvmem));
 
 	return 0;
 }
@@ -186,12 +247,43 @@ static const struct of_device_id sdam_match_table[] = {
 };
 MODULE_DEVICE_TABLE(of, sdam_match_table);
 
+static const struct sdam_data pm6125_sdam_data = {
+	.num_pages = 5,
+};
+
+static const struct sdam_data pm8150_sdam_data = {
+	.num_pages = 8,
+};
+
+static const struct sdam_data pm8150b_sdam_data = {
+	.num_pages = 1,
+};
+
+static const struct sdam_data pmi632_sdam_data = {
+	.num_pages = 8,
+};
+
+static const struct sdam_data pmk8350_sdam_data = {
+	.num_pages = 48,
+};
+
+static const struct platform_device_id sdam_id_table[] = {
+	{ .name = "pm6125-sdam", .driver_data = (kernel_ulong_t)&pm6125_sdam_data },
+	{ .name = "pm8150-sdam", .driver_data = (kernel_ulong_t)&pm8150_sdam_data },
+	{ .name = "pm8150b-sdam", .driver_data = (kernel_ulong_t)&pm8150b_sdam_data },
+	{ .name = "pmi632-sdam", .driver_data = (kernel_ulong_t)&pmi632_sdam_data },
+	{ .name = "pmk8350-sdam", .driver_data = (kernel_ulong_t)&pmk8350_sdam_data },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, sdam_id_table);
+
 static struct platform_driver sdam_driver = {
 	.driver = {
 		.name = "qcom,spmi-sdam",
 		.of_match_table = sdam_match_table,
 	},
 	.probe		= sdam_probe,
+	.id_table	= sdam_id_table,
 };
 module_platform_driver(sdam_driver);
 

-- 
2.47.3


