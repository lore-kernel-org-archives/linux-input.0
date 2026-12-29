Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561183;
	b=eVFRMa6HrShCjabzhOMt7FD0PVwZXxK15RbjwPDlAUQm+pP+6pJ9PaJXBMCqJex6lfYi
	 wtxAxbRDmvxPSP8R+nUaGurtOefRvaH3pWVso2dkRXEQ2VXD4xkvNXh8kKLCu1lvOx6gf
	 +uoSAFshuxro/ARg/j0uPV79dxZbqBr83vbo2gWynhF24l7IJArAQbihzMqn/zydoTPTn
	 JEeE6b8Qp7LFP2tqnK8ipkyXL6iJRMZ45fCx1T40KnlhY84TVGybxJ1XhPpTIaSQ20K+y
	 v2f08ufxZwzlpxokH1Qx7+vjLtz2c5sxZTHEDKi8de26lUoIGkZ9Nm3A1oQ0tBGWRYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561183;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hgUmKi2k066g354OOO+s31N3GH47xZUqAADzfJjZCVw=;
	b=1KA9CNzFFhytC8h10pJRTezcjfRFv3Pr1ARULXhG9K0VccpZe3DRsKPqkT8dpk29xEYN
	 rw4Vxo696RXqI5T9EuQ1yJ7T8wJCDZz56taecsQzfhR9vGEr7gDkL577KT7+FRt//oA/j
	 ztcjYkMirJAR1T8orhBio361nVJft5Ic5MDMe/0LBt9ra8jm5DVeMJWy02LBnPe5GXosM
	 euZPSINpO1guFu48uM9b1e7UId95unVsDlbtMNUiMEU8YJ8fRTLL/nI65WAXOEkWLfv+9
	 zXl0zJnYC8ZnEuNf87Dq+nno7F7kHuQEb7qdmQicCtw04VD3/7il4iIYA1LfmLqrfTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HUe9NmJ0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC68860A3830;
	Tue, 29 Dec 2026 16:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HUe9NmJ0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561183;
	b=DT8h7nHXRjsHL9vK/os4RpuG8CkitijYTogTixYVnHoe5bpg3RpDcl7BMyRzk2gco/nC
	 jmu381wmQ7meRzkbZ1m3q+JLTtWhSlsFdzpyq7L/Ay4BkS9WP2GIcqUcn12r1RpNSDGKX
	 mfnG6EMbMC61EcMvb8w0+zqOCWSxm0CZNaJ/9EBrPB5nqvdOR0TwKGzS5L7PJuJ2huMsb
	 T2XlEtn4XLNVOa/0QG9kXkp3fb8aMFWo4Kf1ZJO1OSMToVPE/LFqggiSjWGqN+Ttu8s5z
	 UGQLaHGpoUzcX+4UG+CnkA/vqjd644rg67HStBYk9i53K0egz7qNFeMhJm7IuFhQY4w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561183;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hgUmKi2k066g354OOO+s31N3GH47xZUqAADzfJjZCVw=;
	b=tbQP+Ptguu6sOggS6Ai/G1kQviTXI4rn3ceBEJkXhCeXQzUruDbteax0+4lrbLsub9IK
	 CLNR2464HUahtngulMXKgfvtDdkgfw+NyKzoKobmN6eSkZZ4bu77C10uW0tCOiSbSJRNO
	 w9XdGb8l5M/uKFNkJKDsMIkia+KSmjpZi9vLIaKzsfvkkQddoxu/ufe1jjSQfXjw6+T45
	 QnNqThCvb4gEAFmYsR1NY0b5mET0Q/oOUM1u62cwA67M0tcYSylfrjqBZNJdXE16AQ+g+
	 xcPtxzfUwyxoXoexF3NgjdLpUeLRrn3Fk5EzxYNb1bkMRmvZ1KAzfn8zQtkkCgGPYYw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 319EA1F01827;
	Tue, 29 Dec 2026 16:19:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561183;
	bh=hgUmKi2k066g354OOO+s31N3GH47xZUqAADzfJjZCVw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HUe9NmJ09tR1faL1OaIVDvEuTQkIAHVl4+6J59xFTAvyoYNWpDfRpY+MlpdUnN0/Q
	 SkavTCAlFNB9GwlAYh0X+11E1KodQhQB/7oXBncF6WHqGSsNBnYADtN+ypi3aZM6Vi
	 c0gpxy6FVRBo2vo7qaTaIzt0nwLGbpGQZKJGtNzUynw+8MlkqhJcVMMHiUVS1e0xea
	 01rvp81xQ4eODn0B4Qf4j6u+J2VNO3EZFUXh3WR6TVe0bnOw0pgxLk94xea4D704bJ
	 hH1Ly8oH8NBg1mO4bOVu/XEN/QymTjxbGeM1JS8bNNpIDcOuwQH1cYj5akeu8JlmG5
	 1X47br8olB+EA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7945E587CF;
	Tue, 29 Dec 2026 16:19:21 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:29 +0200
Subject: [PATCH RFC v2 33/55] leds: rgb: leds-qcom-lpg: Support SDAM
 described by the NVMEM cells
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-33-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5935;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=wGhO4EBvdp1I+S6V3Ud407LwprrIu4QCLn0Px8u1Z7E=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM91OpTXrYYikeICjT1SNj0MteGw4jiZc+tHt9
 HC4ytKNd3OJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdTgAKCRCLPIo+Aiko
 1Z6+B/9/vzEJSXGjXBZBCy+KeYlJaAvRuqW19+PI4qSLHesYsESfinXZmvj18W0Vj8Ot9eu0Nsr
 eSk4m/ObcLHRYD841RjKGTCD41J2WyR3tvDQvmPz+sprBg5tJ4iIWQTIZ3RQk5VXBKeF00jiong
 cPRwotRw+awT0Dt1Qy0ltGIhNzPQiRhpyuF3B9nQtgWJ+ShtgBstOVqku+TcZXfBLSo0xojYDFu
 pjKni4eImYNhc6S7XUSIjuHTQndB9Y66QwN6aJFppkPRAdW/BfwqUQC7TSuEFfqhSatvlIzlKMJ
 WLSrMgM55q2jZD7/w9pGPiQX45AknMLqVueafCfm9z4Tji3e
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The driver expects each SDAM module to be a separate NVMEM device. The
PMICs described by a single node have one NVMEM device for all SDAM
modules, so the driver can't tell which part of it should be used. The PBS
trigger registers are not accessible through that device either.

Get the modules from the NVMEM cells, if they are present, and use the
function provided by the SDAM driver to control the trigger. Use the cells
only to find the location of the module and write individual bytes: the
module also contains the counters updated by the PMIC, so it can't be
written as a whole. Reject the registers outside of the cell, as the
device of a single module does, since they belong to another module.

Existing DTs, which use the nvmem property, are handled as before.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/leds/rgb/Kconfig         |  1 +
 drivers/leds/rgb/leds-qcom-lpg.c | 63 ++++++++++++++++++++++++++++++++--------
 2 files changed, 52 insertions(+), 12 deletions(-)

diff --git a/drivers/leds/rgb/Kconfig b/drivers/leds/rgb/Kconfig
index 309282ea7401..423fe6643ea3 100644
--- a/drivers/leds/rgb/Kconfig
+++ b/drivers/leds/rgb/Kconfig
@@ -117,6 +117,7 @@ config LEDS_QCOM_LPG
 	tristate "LED support for Qualcomm LPG"
 	depends on OF
 	depends on PWM
+	depends on NVMEM_SPMI_SDAM || !NVMEM_SPMI_SDAM
 	depends on QCOM_PBS || !QCOM_PBS
 	depends on SPMI
 	help
diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
index 2d85a8d33a4c..ac61e49cc6a0 100644
--- a/drivers/leds/rgb/leds-qcom-lpg.c
+++ b/drivers/leds/rgb/leds-qcom-lpg.c
@@ -16,6 +16,7 @@
 #include <linux/regmap.h>
 #include <linux/slab.h>
 #include <linux/soc/qcom/qcom-pbs.h>
+#include <linux/soc/qcom/qcom-spmi-sdam.h>
 
 #define LPG_SUBTYPE_REG		0x05
 #define  LPG_SUBTYPE_LPG	0x2
@@ -170,9 +171,15 @@ struct lpg_led {
 /**
  * struct lpg_sdam - SDAM module used by the LPG
  * @nvmem:	NVMEM device providing the module
+ * @cell:	NVMEM cell covering the module, NULL if @nvmem is a single module
+ * @offset:	offset of @cell in @nvmem
+ * @size:	size of @cell
  */
 struct lpg_sdam {
 	struct nvmem_device *nvmem;
+	struct nvmem_cell *cell;
+	unsigned int offset;
+	size_t size;
 };
 
 /**
@@ -260,12 +267,27 @@ struct lpg_data {
 
 static int lpg_sdam_write(struct lpg_sdam *sdam, unsigned int reg, u8 val)
 {
+	if (sdam->cell) {
+		if (reg < SDAM_START_BASE || reg - SDAM_START_BASE >= sdam->size)
+			return -EINVAL;
+
+		reg += sdam->offset - SDAM_START_BASE;
+	}
+
 	return nvmem_device_write(sdam->nvmem, reg, 1, &val);
 }
 
+static int lpg_sdam_set_pbs_trigger(struct lpg_sdam *sdam, bool enable)
+{
+	if (sdam->cell)
+		return qcom_sdam_set_pbs_trigger(sdam->cell, enable);
+
+	return lpg_sdam_write(sdam, enable ? SDAM_PBS_TRIG_SET : SDAM_PBS_TRIG_CLR,
+			      PBS_SW_TRIG_BIT);
+}
+
 static int lpg_clear_pbs_trigger(struct lpg *lpg, unsigned int lut_mask)
 {
-	u8 val = 0;
 	int rc;
 
 	if (!lpg->chan_sdam.nvmem)
@@ -273,13 +295,12 @@ static int lpg_clear_pbs_trigger(struct lpg *lpg, unsigned int lut_mask)
 
 	lpg->pbs_en_bitmap &= (~lut_mask);
 	if (!lpg->pbs_en_bitmap) {
-		rc = lpg_sdam_write(&lpg->chan_sdam, SDAM_REG_PBS_SEQ_EN, val);
+		rc = lpg_sdam_write(&lpg->chan_sdam, SDAM_REG_PBS_SEQ_EN, 0);
 		if (rc < 0)
 			return rc;
 
 		if (lpg->lut_sdam.nvmem) {
-			val = PBS_SW_TRIG_BIT;
-			rc = lpg_sdam_write(&lpg->chan_sdam, SDAM_PBS_TRIG_CLR, val);
+			rc = lpg_sdam_set_pbs_trigger(&lpg->chan_sdam, false);
 			if (rc < 0)
 				return rc;
 		}
@@ -302,7 +323,7 @@ static int lpg_set_pbs_trigger(struct lpg *lpg, unsigned int lut_mask)
 			return rc;
 
 		if (lpg->lut_sdam.nvmem) {
-			rc = lpg_sdam_write(&lpg->chan_sdam, SDAM_PBS_TRIG_SET, val);
+			rc = lpg_sdam_set_pbs_trigger(&lpg->chan_sdam, true);
 			if (rc < 0)
 				return rc;
 		} else {
@@ -1560,21 +1581,39 @@ static int lpg_init_lut(struct lpg *lpg)
 	return 0;
 }
 
+static int lpg_get_sdam(struct lpg *lpg, struct lpg_sdam *sdam, const char *id)
+{
+	if (!of_property_present(lpg->dev->of_node, "nvmem-cells")) {
+		sdam->nvmem = devm_nvmem_device_get(lpg->dev, id);
+		return PTR_ERR_OR_ZERO(sdam->nvmem);
+	}
+
+	sdam->cell = devm_nvmem_cell_get(lpg->dev, id);
+	if (IS_ERR(sdam->cell))
+		return PTR_ERR(sdam->cell);
+
+	sdam->nvmem = nvmem_cell_device(sdam->cell, &sdam->offset, &sdam->size);
+
+	return PTR_ERR_OR_ZERO(sdam->nvmem);
+}
+
 static int lpg_init_sdam(struct lpg *lpg)
 {
 	int i, sdam_count, rc;
 	u8 val = 0;
 
-	sdam_count = of_property_count_strings(lpg->dev->of_node, "nvmem-names");
+	sdam_count = of_property_count_strings(lpg->dev->of_node, "nvmem-cell-names");
+	if (sdam_count <= 0)
+		sdam_count = of_property_count_strings(lpg->dev->of_node, "nvmem-names");
 	if (sdam_count <= 0)
 		return 0;
 	if (sdam_count > SDAM_MAX_DEVICES)
 		return -EINVAL;
 
 	/* Get the 1st SDAM device for LPG/LUT config */
-	lpg->chan_sdam.nvmem = devm_nvmem_device_get(lpg->dev, "lpg_chan_sdam");
-	if (IS_ERR(lpg->chan_sdam.nvmem))
-		return dev_err_probe(lpg->dev, PTR_ERR(lpg->chan_sdam.nvmem),
+	rc = lpg_get_sdam(lpg, &lpg->chan_sdam, "lpg_chan_sdam");
+	if (rc)
+		return dev_err_probe(lpg->dev, rc,
 				"Failed to get LPG chan SDAM device\n");
 
 	if (sdam_count == 1) {
@@ -1585,9 +1624,9 @@ static int lpg_init_sdam(struct lpg *lpg)
 					"Failed to get PBS client device\n");
 	} else if (sdam_count == 2) {
 		/* Get the 2nd SDAM device for LUT pattern */
-		lpg->lut_sdam.nvmem = devm_nvmem_device_get(lpg->dev, "lut_sdam");
-		if (IS_ERR(lpg->lut_sdam.nvmem))
-			return dev_err_probe(lpg->dev, PTR_ERR(lpg->lut_sdam.nvmem),
+		rc = lpg_get_sdam(lpg, &lpg->lut_sdam, "lut_sdam");
+		if (rc)
+			return dev_err_probe(lpg->dev, rc,
 					"Failed to get LPG LUT SDAM device\n");
 	}
 

-- 
2.47.3


