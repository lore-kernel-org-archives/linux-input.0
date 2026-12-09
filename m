Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835726;
	b=fhVRYSXOuW9T0FeLNzOxtn8W0Ms3O4PqoV0irCGTe1jEryc+pT8Yl5XHv6ZFcfdFsw4e
	 nVq7dhbFjdXb63NcOKOE3xjfI6SGfJ5vsa0soL7kmjW9d1G5OaOMaRRveixNFCZno2iPO
	 90gXoy3qYiCJrd3irdceBReraGsu1q3ln0H3Vo44K754RMYQ3ZP9h66dC+pllBveMlVjv
	 coAmmN3k8cX7w1sF8gXe6LCrvdhLLiSiTmG5xjWv0/XnRssdj8tPYC4HkYnsng4DsXDtb
	 tWaYhW/xZRP62QXY861/BUxmcce8KU70gbNnzkxdlXaN4r2aZoGZMzJKdCJM1NwRP7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835726;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=gbJEXNACJWcD+lussCtd0VaAnsnQRPjAJ+OcwMU3KpU=;
	b=dgUio4olMVVJ7EUD2DtalQ8O9XL+46nmPcXyvzQu3gQYp0zgxAf1Otf1aoxbf/8ovGlF
	 6gNd4xJKnmeCYbvCpbOzEgCW2BsweqwDyHw3MpnDm1H5OVrW5dnHxFyRS3TjrXQNnxFmS
	 r2prrG7bEbGyX0PvfOMLby3WBlfE8tVETQdi6f0ZL1JJGSbd25+y/ygtAqApscLvZWMiJ
	 6r+MMwpKWryx170lBDEAzvXOKBPH3AE1zmkHgYbIDovbo56Yt/8ZRXF9OKjnhJB0T77bj
	 Vg5wnxTEC7tJ306Y3nVpOmkOgVBxT6kLAhc9WBSM6fR9mcI8MsbV/aOzG9Fx140ozIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RexvEPiv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05FA3606A334;
	Wed,  9 Dec 2026 17:02:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RexvEPiv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D47801F0092B;
	Wed,  9 Dec 2026 17:02:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835725;
	bh=gbJEXNACJWcD+lussCtd0VaAnsnQRPjAJ+OcwMU3KpU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=RexvEPiv99BBJt4SrAGiA+qaHDDk2t4AtPFGJczGmAtSJREXgNaK0lK/kAayJHHJH
	 eW5He1gwmFyZ4JWiNXRuXKsALrxFdXn3BcuRJ4O5q8bGDRIIohP3Hc5uoIqDOpSApv
	 c617OpivUlhdz6io6Y8kiwBb5peRX7TGlxAgg5TuOW/0P7qv9JvJ4fDqHnxt/NT+yB
	 zSpaioPz2SSMxC305xDSEYMy5I1OUlvMDALWhKu70/OWTHnaUGu8mQJTWtCMQVc59C
	 rGW6NkuSFoJOnYq8Np5yHmRDbeQhgb3J+De22cw4lCZBTjKZu6rPMnW0CwgZvc82kR
	 SJuWZO0E2DUkw==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Wed, 09 Dec 2026 18:01:47 +0100
Subject: [PATCH v2 2/3] Input: synaptics-rmi4: Support drm_panel_follower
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
Message-Id: <20261209-topic-rmi4_panel_follower-v2-2-726a9bfd2041@oss.qualcomm.com>
References: <20261209-topic-rmi4_panel_follower-v2-0-726a9bfd2041@oss.qualcomm.com>
In-Reply-To: <20261209-topic-rmi4_panel_follower-v2-0-726a9bfd2041@oss.qualcomm.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, "Jason A. Donenfeld" <Jason@zx2c4.com>, 
 Matthias Schiffer <matthias.schiffer@ew.tq-group.com>, 
 Vincent Huang <vincent.huang@tw.synaptics.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Shujath Mohd <shujath@outlook.in>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796835709; l=8890;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=Q605wEDC4n9SUQ0bADtkhv1lEibSd5AQi0ZFtN/zwp4=;
 b=VVNqep2z5/MSp+4dKmRZ+jqCvAhB/kcELYZ9aNSKhX5ECkTBtjkpWDc8OolzhibmCTyvdCwEe
 M31v19wZM4LC47JjJF1s6tYxO56UiCiavrDxWiPFCtF4xohStTtFh5Q
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Many RMI4 implementations are present on in-cell panels with very
tight power sequencing requirements, normally handled by the DRM panel
driver in Linux.

If that doesn't take place first, the integrated touchscreen IC refuses
to work properly.

Add support for drm_panel_follower to take care of that dependency.

Tested-by: Shujath Mohd <shujath@outlook.in>
Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/input/rmi4/Kconfig   |   1 +
 drivers/input/rmi4/rmi_i2c.c | 170 +++++++++++++++++++++++++++++++++++++------
 2 files changed, 147 insertions(+), 24 deletions(-)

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
index b0b36ddb2760..bbefd989038a 100644
--- a/drivers/input/rmi4/rmi_i2c.c
+++ b/drivers/input/rmi4/rmi_i2c.c
@@ -9,6 +9,7 @@
 #include <linux/of.h>
 #include <linux/delay.h>
 #include <linux/regulator/consumer.h>
+#include <drm/drm_panel.h>
 #include "rmi_driver.h"
 
 #define BUFFER_SIZE_INCREMENT 32
@@ -40,6 +41,9 @@ struct rmi_i2c_xport {
 
 	struct regulator_bulk_data supplies[2];
 	u32 startup_delay;
+	struct drm_panel_follower panel_follower;
+	bool powered;
+	bool transport_registered;
 };
 
 #define RMI_PAGE_SELECT_REGISTER 0xff
@@ -187,17 +191,99 @@ static void rmi_i2c_regulator_bulk_disable(void *data)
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
+	if (rmi_i2c->transport_registered) {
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
@@ -234,10 +320,12 @@ static int rmi_i2c_probe(struct i2c_client *client)
 	if (error < 0)
 		return error;
 
-	error = regulator_bulk_enable(ARRAY_SIZE(rmi_i2c->supplies),
-				       rmi_i2c->supplies);
-	if (error < 0)
-		return error;
+	of_property_read_u32(client->dev.of_node, "syna,startup-delay-ms",
+			     &rmi_i2c->startup_delay);
+
+	rmi_i2c->client = client;
+	mutex_init(&rmi_i2c->page_mutex);
+	rmi_i2c->page = -1;
 
 	error = devm_add_action_or_reset(&client->dev,
 					  rmi_i2c_regulator_bulk_disable,
@@ -245,27 +333,53 @@ static int rmi_i2c_probe(struct i2c_client *client)
 	if (error)
 		return error;
 
-	of_property_read_u32(client->dev.of_node, "syna,startup-delay-ms",
-			     &rmi_i2c->startup_delay);
-
-	msleep(rmi_i2c->startup_delay);
-
-	rmi_i2c->client = client;
-	mutex_init(&rmi_i2c->page_mutex);
-
 	rmi_i2c->xport.dev = &client->dev;
 	rmi_i2c->xport.proto_name = "i2c";
 	rmi_i2c->xport.ops = &rmi_i2c_ops;
 
 	i2c_set_clientdata(client, rmi_i2c);
 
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
+
+	msleep(rmi_i2c->startup_delay);
+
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
 
@@ -274,14 +388,10 @@ static int rmi_i2c_probe(struct i2c_client *client)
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
@@ -292,12 +402,14 @@ static int rmi_i2c_suspend(struct device *dev)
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
@@ -308,10 +420,14 @@ static int rmi_i2c_resume(struct device *dev)
 	struct rmi_i2c_xport *rmi_i2c = i2c_get_clientdata(client);
 	int ret;
 
+	if (rmi_i2c->panel_follower.panel)
+		return 0;
+
 	ret = regulator_bulk_enable(ARRAY_SIZE(rmi_i2c->supplies),
-				    rmi_i2c->supplies);
+				   rmi_i2c->supplies);
 	if (ret)
 		return ret;
+	rmi_i2c->powered = true;
 
 	msleep(rmi_i2c->startup_delay);
 
@@ -328,12 +444,14 @@ static int rmi_i2c_runtime_suspend(struct device *dev)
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
@@ -344,10 +462,14 @@ static int rmi_i2c_runtime_resume(struct device *dev)
 	struct rmi_i2c_xport *rmi_i2c = i2c_get_clientdata(client);
 	int ret;
 
+	if (rmi_i2c->panel_follower.panel)
+		return 0;
+
 	ret = regulator_bulk_enable(ARRAY_SIZE(rmi_i2c->supplies),
-				    rmi_i2c->supplies);
+				   rmi_i2c->supplies);
 	if (ret)
 		return ret;
+	rmi_i2c->powered = true;
 
 	msleep(rmi_i2c->startup_delay);
 

-- 
2.56.1

