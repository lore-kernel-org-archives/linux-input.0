Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507606;
	b=SJDpkKYUDsrw6DwLRGjqvpPOneClVPlJqCoGGJoIi5/wq52qtEWspMo6wGuXt91yVwN1
	 NJ3Y88dfflqMtE6ld1JS3KLgo3QPVWC6fhCEePxoSbZSYvODVLtaPg1jkLa/7LlUzntDJ
	 D+e0OdLjJghLmvGVoFzodwuI7u4J+nvQA+uF98//NIXtaO0l0K05T8bQG91HexnDPOsiN
	 +nthwkrhQR1+Q30Egli5BJ7BQ57X2zKpHZ2ecK341bmdCf+H5Os29O9wR37jZfjtpNm+E
	 OX1cbHvqq+MG5eBCMTU7AT7uI/Y4ARuu6glgeCANSJw+8OefC60+BXfsU2q0irtnBpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507606;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=cQswpTk/dG494q7M2I82T6IUwQGuJSvwDZ3ymcANgRU=;
	b=ngsI07QRDplDYvSw3/Hix56ZKC3HK3qU34E13MOv642fSe2q/G5rp3sAUlB6XIeE3d7L
	 /XWpuV3TyJxMrPJkMh5r4eQ4tZ3KkuA0faYV2TKL+IQUCTY1nlVElMSr7FzLhlNdCVy/J
	 /QbVRbBGSMHpveOo9JQ+7GQSRz37G1EFlOEzKXMqIl5yI2pAt5MnYb30w/Y8ELLJbgiEL
	 FIdBtXNtKiHM86clGif0zqEgei8qQBsVsdn9eyuADM2dIksIIrKpPZAdS11EUs6K6W2Nd
	 diKXrqtfy/Eb1WY+wLgJga4udkvSdA1ZDaqbMxa+rHAF5NPrmlA5F1IchA6XrpcoB2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLfLPyIx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADA8E606A33C;
	Thu, 17 Dec 2026 11:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLfLPyIx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4EF21F0156C;
	Thu, 17 Dec 2026 11:40:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797507606;
	bh=cQswpTk/dG494q7M2I82T6IUwQGuJSvwDZ3ymcANgRU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=SLfLPyIxTmY/mBgaoXqn4wv16UgbiVvnaZTkA1mr5wkmvAHlWfeAoPqfDgw1PdK6X
	 6taOeyI/lG+kFaujHFJmdJ82LPTaVNrXHSiuOuVg7gfnFSYaui3yQ1EgS9NkN84fJ9
	 IYzgX12ldoeAtM3rA77APwt0N1kCA+yXe+m+b6Eis6fCMwJgos3TqX9KLzyd1ugF8i
	 HgViJnPrGXclpm3mkJIGTrns4VuCkPvKpDcdW7DFES/Oaiy0TALL5hySt1K6kZTpz7
	 nnDMfeOfeLnK6224561ajxDsPxTUqjx5T28b56bUKjFO5zGOYB/RU18NEaW15K0CGE
	 AGvLz3GDTkjgg==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Thu, 17 Dec 2026 12:39:49 +0100
Subject: [PATCH v3 2/3] Input: synaptics-rmi4: Support drm_panel_follower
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
Message-Id: <20261217-topic-rmi4_panel_follower-v3-2-8e5d1067ebdd@oss.qualcomm.com>
References: <20261217-topic-rmi4_panel_follower-v3-0-8e5d1067ebdd@oss.qualcomm.com>
In-Reply-To: <20261217-topic-rmi4_panel_follower-v3-0-8e5d1067ebdd@oss.qualcomm.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, "Jason A. Donenfeld" <Jason@zx2c4.com>, 
 Matthias Schiffer <matthias.schiffer@ew.tq-group.com>, 
 Vincent Huang <vincent.huang@tw.synaptics.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797507590; l=11011;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=5uz944oO35OgnJ0Xu8Yld0zVx8zmIRQi3Y0X9i7pR6A=;
 b=jvcwEiGOR3bAhU2mVprCuGmahqMAm0eBzHvEzkYNnloGook5fZWc7QgJIphRwU5JdqHIwmshu
 uG3U8z2hBXRAz0CeAB5fDScj8iqerVxwHJou3EXGUEE84rrhuOCCUPZ
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Many RMI4 implementations are present on in-cell panels with very
tight power sequencing requirements, normally handled by the DRM panel
driver in Linux.

If that doesn't take place first, the integrated touchscreen IC refuses
to work properly.

Add support for drm_panel_follower to take care of that dependency.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/input/rmi4/Kconfig   |   1 +
 drivers/input/rmi4/rmi_i2c.c | 212 ++++++++++++++++++++++++++++++++++++-------
 2 files changed, 182 insertions(+), 31 deletions(-)

diff --git a/drivers/input/rmi4/Kconfig b/drivers/input/rmi4/Kconfig
index 5db58fc9e11b..15f7534d6626 100644
--- a/drivers/input/rmi4/Kconfig
+++ b/drivers/input/rmi4/Kconfig
@@ -16,6 +16,7 @@ if RMI4_CORE
 config RMI4_I2C
 	tristate "RMI4 I2C Support"
 	depends on I2C
+	depends on DRM || !DRM
 	help
 	  Say Y here if you want to support RMI4 devices connected to an I2C
 	  bus.
diff --git a/drivers/input/rmi4/rmi_i2c.c b/drivers/input/rmi4/rmi_i2c.c
index b0b36ddb2760..3e4ea474d548 100644
--- a/drivers/input/rmi4/rmi_i2c.c
+++ b/drivers/input/rmi4/rmi_i2c.c
@@ -9,6 +9,7 @@
 #include <linux/of.h>
 #include <linux/delay.h>
 #include <linux/regulator/consumer.h>
+#include <drm/drm_panel.h>
 #include "rmi_driver.h"
 
 #define BUFFER_SIZE_INCREMENT 32
@@ -27,6 +28,9 @@
  *
  * @supplies: Array of voltage regulators
  * @startup_delay: Milliseconds to pause after powering up the regulators
+ * @panel_follower: Follows the DRM panel's power state, if one is referenced
+ * @powered: True while the regulators are enabled
+ * @transport_registered: True while the RMI transport device is registered
  */
 struct rmi_i2c_xport {
 	struct rmi_transport_dev xport;
@@ -40,6 +44,9 @@ struct rmi_i2c_xport {
 
 	struct regulator_bulk_data supplies[2];
 	u32 startup_delay;
+	struct drm_panel_follower panel_follower;
+	bool powered;
+	bool transport_registered;
 };
 
 #define RMI_PAGE_SELECT_REGISTER 0xff
@@ -87,13 +94,15 @@ static int rmi_i2c_write_block(struct rmi_transport_dev *xport, u16 addr,
 
 	mutex_lock(&rmi_i2c->page_mutex);
 
+	if (!rmi_i2c->powered) {
+		retval = -ENODEV;
+		goto exit;
+	}
+
 	if (!rmi_i2c->tx_buf || rmi_i2c->tx_buf_size < tx_size) {
-		if (rmi_i2c->tx_buf)
-			devm_kfree(&client->dev, rmi_i2c->tx_buf);
+		kfree(rmi_i2c->tx_buf);
 		rmi_i2c->tx_buf_size = tx_size + BUFFER_SIZE_INCREMENT;
-		rmi_i2c->tx_buf = devm_kzalloc(&client->dev,
-					       rmi_i2c->tx_buf_size,
-					       GFP_KERNEL);
+		rmi_i2c->tx_buf = kzalloc(rmi_i2c->tx_buf_size, GFP_KERNEL);
 		if (!rmi_i2c->tx_buf) {
 			rmi_i2c->tx_buf_size = 0;
 			retval = -ENOMEM;
@@ -149,6 +158,11 @@ static int rmi_i2c_read_block(struct rmi_transport_dev *xport, u16 addr,
 
 	mutex_lock(&rmi_i2c->page_mutex);
 
+	if (!rmi_i2c->powered) {
+		retval = -ENODEV;
+		goto exit;
+	}
+
 	if (RMI_I2C_PAGE(addr) != rmi_i2c->page) {
 		retval = rmi_set_page(rmi_i2c, RMI_I2C_PAGE(addr));
 		if (retval)
@@ -187,17 +201,110 @@ static void rmi_i2c_regulator_bulk_disable(void *data)
 {
 	struct rmi_i2c_xport *rmi_i2c = data;
 
+	guard(mutex)(&rmi_i2c->page_mutex);
+
+	if (!rmi_i2c->powered)
+		return;
+
 	regulator_bulk_disable(ARRAY_SIZE(rmi_i2c->supplies),
 			       rmi_i2c->supplies);
+	rmi_i2c->page = -1;
+	rmi_i2c->powered = false;
+}
+
+static void rmi_i2c_free_tx_buf(void *data)
+{
+	struct rmi_i2c_xport *rmi_i2c = data;
+
+	guard(mutex)(&rmi_i2c->page_mutex);
+
+	kfree(rmi_i2c->tx_buf);
+	rmi_i2c->tx_buf = NULL;
+	rmi_i2c->tx_buf_size = 0;
 }
 
 static void rmi_i2c_unregister_transport(void *data)
 {
 	struct rmi_i2c_xport *rmi_i2c = data;
 
+	if (!rmi_i2c->transport_registered)
+		return;
+
 	rmi_unregister_transport_device(&rmi_i2c->xport);
+	rmi_i2c->transport_registered = false;
 }
 
+static int rmi_i2c_panel_prepared(struct drm_panel_follower *follower)
+{
+	struct rmi_i2c_xport *rmi_i2c = container_of(follower,
+						    struct rmi_i2c_xport,
+						    panel_follower);
+	int error;
+
+	scoped_guard(mutex, &rmi_i2c->page_mutex) {
+		error = regulator_bulk_enable(ARRAY_SIZE(rmi_i2c->supplies),
+					      rmi_i2c->supplies);
+		if (error)
+			return error;
+		rmi_i2c->powered = true;
+
+		msleep(rmi_i2c->startup_delay);
+
+		/* The page-select register is reset when the sensor loses power. */
+		error = rmi_set_page(rmi_i2c, 0);
+	}
+	if (error)
+		goto err_power_off;
+
+	if (rmi_i2c->transport_registered) {
+		error = rmi_driver_resume(rmi_i2c->xport.rmi_dev, false);
+		if (error) {
+			dev_warn(&rmi_i2c->client->dev,
+				 "Failed to resume device: %d\n", error);
+			rmi_driver_suspend(rmi_i2c->xport.rmi_dev, false);
+			rmi_i2c_regulator_bulk_disable(rmi_i2c);
+		}
+		return error;
+	}
+
+	dev_info(&rmi_i2c->client->dev,
+		 "registering I2C-connected sensor\n");
+
+	error = rmi_register_transport_device(&rmi_i2c->xport);
+	if (error)
+		goto err_power_off;
+
+	rmi_i2c->transport_registered = true;
+	return 0;
+
+err_power_off:
+	rmi_i2c_regulator_bulk_disable(rmi_i2c);
+	return error;
+}
+
+static int rmi_i2c_panel_unpreparing(struct drm_panel_follower *follower)
+{
+	struct rmi_i2c_xport *rmi_i2c = container_of(follower,
+						    struct rmi_i2c_xport,
+						    panel_follower);
+	int error = 0;
+
+	if (rmi_i2c->transport_registered && rmi_i2c->powered) {
+		error = rmi_driver_suspend(rmi_i2c->xport.rmi_dev, false);
+		if (error)
+			dev_warn(&rmi_i2c->client->dev,
+				 "Failed to suspend device: %d\n", error);
+	}
+	rmi_i2c_regulator_bulk_disable(rmi_i2c);
+
+	return error;
+}
+
+static const struct drm_panel_follower_funcs rmi_i2c_panel_follower_funcs = {
+	.panel_prepared = rmi_i2c_panel_prepared,
+	.panel_unpreparing = rmi_i2c_panel_unpreparing,
+};
+
 static int rmi_i2c_probe(struct i2c_client *client)
 {
 	struct rmi_device_platform_data *pdata;
@@ -234,9 +341,22 @@ static int rmi_i2c_probe(struct i2c_client *client)
 	if (error < 0)
 		return error;
 
-	error = regulator_bulk_enable(ARRAY_SIZE(rmi_i2c->supplies),
-				       rmi_i2c->supplies);
-	if (error < 0)
+	of_property_read_u32(client->dev.of_node, "syna,startup-delay-ms",
+			     &rmi_i2c->startup_delay);
+
+	rmi_i2c->client = client;
+	mutex_init(&rmi_i2c->page_mutex);
+	rmi_i2c->page = -1;
+
+	rmi_i2c->xport.dev = &client->dev;
+	rmi_i2c->xport.proto_name = "i2c";
+	rmi_i2c->xport.ops = &rmi_i2c_ops;
+
+	i2c_set_clientdata(client, rmi_i2c);
+
+	error = devm_add_action_or_reset(&client->dev, rmi_i2c_free_tx_buf,
+					 rmi_i2c);
+	if (error)
 		return error;
 
 	error = devm_add_action_or_reset(&client->dev,
@@ -245,27 +365,47 @@ static int rmi_i2c_probe(struct i2c_client *client)
 	if (error)
 		return error;
 
-	of_property_read_u32(client->dev.of_node, "syna,startup-delay-ms",
-			     &rmi_i2c->startup_delay);
+	error = devm_add_action_or_reset(&client->dev,
+					  rmi_i2c_unregister_transport,
+					  rmi_i2c);
+	if (error)
+		return error;
+
+	if (drm_is_panel_follower(&client->dev)) {
+		rmi_i2c->panel_follower.funcs = &rmi_i2c_panel_follower_funcs;
+
+		if (device_can_wakeup(&client->dev)) {
+			dev_warn(&client->dev,
+				 "Can't wakeup if following panel\n");
+			device_set_wakeup_capable(&client->dev, false);
+		}
+
+		error = devm_drm_panel_add_follower(&client->dev,
+						     &rmi_i2c->panel_follower);
+		if (error)
+			return error;
+
+		return 0;
+	}
+
+	error = regulator_bulk_enable(ARRAY_SIZE(rmi_i2c->supplies),
+				      rmi_i2c->supplies);
+	if (error)
+		return error;
+	rmi_i2c->powered = true;
 
 	msleep(rmi_i2c->startup_delay);
 
-	rmi_i2c->client = client;
-	mutex_init(&rmi_i2c->page_mutex);
-
-	rmi_i2c->xport.dev = &client->dev;
-	rmi_i2c->xport.proto_name = "i2c";
-	rmi_i2c->xport.ops = &rmi_i2c_ops;
-
-	i2c_set_clientdata(client, rmi_i2c);
-
 	/*
 	 * Setting the page to zero will (a) make sure the PSR is in a
 	 * known state, and (b) make sure we can talk to the device.
 	 */
+	mutex_lock(&rmi_i2c->page_mutex);
 	error = rmi_set_page(rmi_i2c, 0);
+	mutex_unlock(&rmi_i2c->page_mutex);
 	if (error) {
 		dev_err(&client->dev, "Failed to set page select to 0\n");
+		rmi_i2c_regulator_bulk_disable(rmi_i2c);
 		return error;
 	}
 
@@ -274,14 +414,10 @@ static int rmi_i2c_probe(struct i2c_client *client)
 	error = rmi_register_transport_device(&rmi_i2c->xport);
 	if (error) {
 		dev_err(&client->dev, "failed to register sensor: %d\n", error);
+		rmi_i2c_regulator_bulk_disable(rmi_i2c);
 		return error;
 	}
-
-	error = devm_add_action_or_reset(&client->dev,
-					  rmi_i2c_unregister_transport,
-					  rmi_i2c);
-	if (error)
-		return error;
+	rmi_i2c->transport_registered = true;
 
 	return 0;
 }
@@ -292,12 +428,14 @@ static int rmi_i2c_suspend(struct device *dev)
 	struct rmi_i2c_xport *rmi_i2c = i2c_get_clientdata(client);
 	int ret;
 
+	if (rmi_i2c->panel_follower.panel)
+		return 0;
+
 	ret = rmi_driver_suspend(rmi_i2c->xport.rmi_dev, true);
 	if (ret)
 		dev_warn(dev, "Failed to resume device: %d\n", ret);
 
-	regulator_bulk_disable(ARRAY_SIZE(rmi_i2c->supplies),
-			       rmi_i2c->supplies);
+	rmi_i2c_regulator_bulk_disable(rmi_i2c);
 
 	return ret;
 }
@@ -308,13 +446,18 @@ static int rmi_i2c_resume(struct device *dev)
 	struct rmi_i2c_xport *rmi_i2c = i2c_get_clientdata(client);
 	int ret;
 
+	if (rmi_i2c->panel_follower.panel)
+		return 0;
+
 	ret = regulator_bulk_enable(ARRAY_SIZE(rmi_i2c->supplies),
 				    rmi_i2c->supplies);
 	if (ret)
 		return ret;
-
 	msleep(rmi_i2c->startup_delay);
 
+	scoped_guard(mutex, &rmi_i2c->page_mutex)
+		rmi_i2c->powered = true;
+
 	ret = rmi_driver_resume(rmi_i2c->xport.rmi_dev, true);
 	if (ret)
 		dev_warn(dev, "Failed to resume device: %d\n", ret);
@@ -328,12 +471,14 @@ static int rmi_i2c_runtime_suspend(struct device *dev)
 	struct rmi_i2c_xport *rmi_i2c = i2c_get_clientdata(client);
 	int ret;
 
+	if (rmi_i2c->panel_follower.panel)
+		return 0;
+
 	ret = rmi_driver_suspend(rmi_i2c->xport.rmi_dev, false);
 	if (ret)
 		dev_warn(dev, "Failed to resume device: %d\n", ret);
 
-	regulator_bulk_disable(ARRAY_SIZE(rmi_i2c->supplies),
-			       rmi_i2c->supplies);
+	rmi_i2c_regulator_bulk_disable(rmi_i2c);
 
 	return 0;
 }
@@ -344,13 +489,18 @@ static int rmi_i2c_runtime_resume(struct device *dev)
 	struct rmi_i2c_xport *rmi_i2c = i2c_get_clientdata(client);
 	int ret;
 
+	if (rmi_i2c->panel_follower.panel)
+		return 0;
+
 	ret = regulator_bulk_enable(ARRAY_SIZE(rmi_i2c->supplies),
 				    rmi_i2c->supplies);
 	if (ret)
 		return ret;
-
 	msleep(rmi_i2c->startup_delay);
 
+	scoped_guard(mutex, &rmi_i2c->page_mutex)
+		rmi_i2c->powered = true;
+
 	ret = rmi_driver_resume(rmi_i2c->xport.rmi_dev, false);
 	if (ret)
 		dev_warn(dev, "Failed to resume device: %d\n", ret);

-- 
2.56.1

