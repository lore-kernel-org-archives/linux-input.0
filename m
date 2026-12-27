Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343764;
	b=xo7tS1OqEL3Ck0tg6cj4S/7RUdwnFxCSF/DlHjcvNIEDRDq0mj304EuPkd1eGkgmRaB4
	 mKqYcpknYARYQO0WBnZ5IR3LkEeNTWHpA77eOMeGdzYC6M1sMrTQbYSbVBlnWkbBxTQ5r
	 7bdimGNnp9XEiYCbFeUEKd+nX02gELfNHiZjIXgbEPcOSbhp6+/09OUCI9Bk4qW9bvwxj
	 sF3J7m2+s4SHCrebsojvqlSZGbP3QE16bUzJji9SuaxY0COPyjt5VmuGOx1xDEc+oIH0j
	 pksVqboy2l+kdfi8X+a94Bv6AGFIYEK5tZuEUIB54kGaN5RAMyirw7jgydz8hG7m6Iw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343764;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=f+eiIUrJcnNHtTQmQHNjo8rqfYrMUNq4vnLxHS9+v1s=;
	b=eblkEfO0RnK3dDetczK5fxQk4r2s+GqwebnAIMFHc9WwduDruKDnnyTeGiNLotJOsxyy
	 tcPaBKDsg7o5jKx/6M4w84eyqCHJjxXSr3hlYcTvfIkUS1a8nttFA3H2NQprUzm0oJOdz
	 U1ZviAS3ruu+pAyy4tfTl4zykvGedahhT+W4F1Wp3Ig9nzp01BQ0iKvvV3URPBvvyJfEe
	 5v866Jp88OFoZlyiySQ12z+sWeLPYF2uulRrbLb39KcfdvJGQ1kcqKWC6uddQJnpnXltJ
	 9VKs7A0avt4K9ZXAq2E80/9Wn/Dl8MD0xz25GPn3/juvGrUT2aWmq5T93+8WwEaMGYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AIUSU07d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BD82606A683;
	Sun, 27 Dec 2026 03:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AIUSU07d
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343764;
	b=mdLHawUOdEF0cbtHTy5hM0Q1ua+LOAVMzqY/V0oeU254ihcm5cLSvusRQl8Ovks5bZeV
	 R5XEXH1vE/AsHr9oCLz/hhnMxoGl4Ar6q00GTYAra0gZ7VQ8o7o5FtDb8JOaL2wodkuS9
	 F1PPO3K/KyIYJOJzvHukPCJcA3IiX7KusN3HHY19WT9SB0KVWBii8cBcIYm3GI7nYfQ6Z
	 pb8z7PGdF3iVrLFNAOhUoiCukCfwCpTQlknjQ8venkVBYf+qZOqtKqQBxQddpM3r7x2kz
	 1XW3EPnK4DEYI2E0u0+z9HuSG8aFZ6zpvLNQlsB3sO1M7OOzyI2Y/A3K6PPeQHu3TTQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343764;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=f+eiIUrJcnNHtTQmQHNjo8rqfYrMUNq4vnLxHS9+v1s=;
	b=C3ktAF6EhKwgcDhJnjBp9ynUHSO6pFk276is3YQLGOUNc+/f+b6dZX4Gpw5LiacNRwCk
	 oa9wOIzu4igx/in7XFhOtIhIXlrd3az9qXc3uszplAn9Hi57XF65jJbr9bJgkgjthQfle
	 lafP+j/VA6lqKEE2aFzJD5D9T4b3shffzIiwub+snv3YmosIwlzmWrtumOxiJvcKCDUyS
	 AlLr23Onsyi7JZdcA6lWpc3IGWusyU1RwgxSP1WexgC1thTrGwPhx417Uptu8G3jpjsbs
	 vyPMdMbZHuRdUWnoCKqpW2MPsgaBbD68jDfSKwZL/6OwZ6ap9H11SCxlOpk9nvfY8SQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5728A1F000DE;
	Sun, 27 Dec 2026 03:56:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343764;
	bh=f+eiIUrJcnNHtTQmQHNjo8rqfYrMUNq4vnLxHS9+v1s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AIUSU07dhOUdrF/27UkqB4UJhXY0KSRAFZAfFurCtjWc15dlSBB/6Hz8p2iAEAD8B
	 7ee7GRcVitc8VZfLjsZlxS/CPYUc2t9zyV/6bkbCyXQBd1HC5QjzN3bwYsUbsCmrRB
	 PVAzVQDH6PfmgPZk849On4tpuz9qwcx1Vp71CbEePaYGko73iz9AtRuZLjZN21GV5o
	 lCiFXYeYuLQ6M/R8XbRSy6nf82IjHr5lYd2otMy2dcOmrn5f8YM2P0HYjzpX+qTgE5
	 duReRHRZZAwuaOD0nNy4ytwSqAdofTYuESdrmwLAvZgZTdrp8+TE5uDJh/VxwBxtgP
	 LfeDfIVFykFqQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0379457F12;
	Sun, 27 Dec 2026 03:56:00 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:09 +0200
Subject: [PATCH RFC 05/48] driver core: platform: Add
 platform_get_match_data()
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-5-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2184;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=3KG067nrTBsO6cwxnuAvdQvzlYftmw9cOKQjS3khD1s=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIwh8m9ZP7ZR4kKMonuuyaEYxpy76pADRRo3G
 R4jrbEowECJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMIQAKCRCLPIo+Aiko
 1dhqB/9px+EKyK5rXy4i/N5JUigM9rqcT5qYViPLtYIp/brCwLsDv3Bcu9m6y2ZFhoe/gZ9R7vz
 5eGa18RY3mdbZxvhsSJS2eF4A6fxEtFyEFXvHXJ/FA9wkAaou0/d3dypHiJmrwZXO4Y6FC3fFTY
 YbUA21Q42+XSm3q5MgOw7oFS9yJ3i8QbVvs8pmxJvmYA/aX3z8qatYWCHIu6GU3CAVFJ6PO2sPy
 W9PmQe/WbXpZoDh55R7Rrv1GzCASGAcAje+nOMEU/SytINKW5obptI+KhcajTbUNbVPJcze+qIY
 6HXzR6pOz1N6FzKDU/Htw3yGtNRXdxCWlZ09T2dbIVXiaS4V
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

A platform device can be matched either by the firmware node or by the
platform device ID table. device_get_match_data() handles only the former
case, so the drivers which support both have to look at the ID table entry
on their own.

Add a helper which checks both, similar to i2c_get_match_data() and
spi_get_device_match_data().

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/base/platform.c         | 26 ++++++++++++++++++++++++++
 include/linux/platform_device.h |  2 ++
 2 files changed, 28 insertions(+)

diff --git a/drivers/base/platform.c b/drivers/base/platform.c
index 7e3d874c9208..766c77d661f0 100644
--- a/drivers/base/platform.c
+++ b/drivers/base/platform.c
@@ -1232,6 +1232,32 @@ platform_match_id(const struct platform_device_id *id, struct platform_device *p
 	return NULL;
 }
 
+/**
+ * platform_get_match_data - get match data of a platform device
+ * @pdev: platform device
+ *
+ * Get the data from the firmware match table of the driver and, if there is
+ * none, from its platform device ID table.
+ *
+ * Return: match data or NULL if there is none.
+ */
+const void *platform_get_match_data(const struct platform_device *pdev)
+{
+	const struct platform_device_id *id;
+	const void *data;
+
+	data = device_get_match_data(&pdev->dev);
+	if (data)
+		return data;
+
+	id = platform_get_device_id(pdev);
+	if (!id)
+		return NULL;
+
+	return (const void *)id->driver_data;
+}
+EXPORT_SYMBOL_GPL(platform_get_match_data);
+
 #ifdef CONFIG_PM_SLEEP
 
 static int platform_legacy_suspend(struct device *dev, pm_message_t mesg)
diff --git a/include/linux/platform_device.h b/include/linux/platform_device.h
index 3bd0f1f0d870..60ffe95fe794 100644
--- a/include/linux/platform_device.h
+++ b/include/linux/platform_device.h
@@ -43,6 +43,8 @@ struct platform_device {
 
 #define platform_get_device_id(pdev)	((pdev)->id_entry)
 
+const void *platform_get_match_data(const struct platform_device *pdev);
+
 #define dev_is_platform(dev) ((dev)->bus == &platform_bus_type)
 #define to_platform_device(x) container_of((x), struct platform_device, dev)
 

-- 
2.47.3


