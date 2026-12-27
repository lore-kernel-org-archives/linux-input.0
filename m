Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343790;
	b=hqcY+JQbUIRfoEmkY/c1cSRIOqam2FJfgOpG3RXQ9+ZpYOWZ4Ifo7t1zbeDYU4S57TWP
	 es/XBMP+Gov3bX6Thwt/DSULLG+kyg1mkstONqwBX9FcISNw1Hne4YtZNuD8/DYhtigH2
	 63xvixzDJTBdvusOXEQ1o0c2ZaCVLJjVXU4/LdwOF9PzkXxNu0LSU2kMHanLt4sqa1H6f
	 7kvfG1lXMx5snXRzUZCvc3tq8tm6m4Pgmf5+MUAVVggg8NWud/GoiqyVRaWnL7RKbwlNd
	 db073b46LLxvKoDI8+csR3LaMo63eevE1ZvT4MzRaM+xzGA+Q7xJyceaBbL+F+w7EeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343790;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lZiGnUviGk3Po84rPK63fXr7SnKpCakcTVcZGkPUA4w=;
	b=iD1bf1xGwIvLGZTmcCT3TD5C6VAgfMVaNvFMPWoBA2ij5k+IQ5LMr6L0owq3wgrKIn1U
	 uJcWQPQlgOmU3oUhhqLziM+gloEDInXQe5FNBjLz8s5r7D9PZYPofwkY8vHwwxkVE+siQ
	 UbQYxFe0s718fAN/mDU5rrO0LrZ2XOLdYGeU2YEP8JrElvZ7/Z3XkFDl9lQQ1C3XoDsNG
	 Jkzn8ES9zIPILmrrUOaxTizPg399KMmsxBNPEYaV2hqNFn2VOXKiGoytctADFn/LCudq3
	 lcFTnsTxNXv8kPh+NomiacXZOHGEI0xMHH0DBB85Teb7tgrfA5ky2iH5JKLFEcNwyNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bRIqSQF+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF2836072B39;
	Sun, 27 Dec 2026 03:56:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bRIqSQF+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343790;
	b=dJyEiup27oc6shcpVmyvf4wH6czUNtfPuvQ7za1LUaNoHMSUxhqUXqUCxBDL8AiwofcU
	 lTFZ2+ZUbeETrOenTurJamQmjNLi10Xpw5+NBxOv61+uIH77h52fLb8L8Irn1wq+lUSA9
	 z56XD6rEXvYTVtaZnLGaxvoLxj6f0e7EbaCk9vwSONopsEAlvYgqLoEaMTy+Q2yqy+Bve
	 U8mp8/VtOVX9d91xU2pjf1TbtpPuDj7pljxEog6YRIr/GuVYdYxB1iGxwCfOsu5zuyDUS
	 MLiOWc96QgF20CtPszEMYQ76RAsRqUKbCZS+jVQwE0bUTTVsjGnKawfQvyD1eCPcArQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343790;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lZiGnUviGk3Po84rPK63fXr7SnKpCakcTVcZGkPUA4w=;
	b=IdiWGuTu0wVAgP2SGj2tFzapY5OGeG7QeT2pSZC4p8FAg4ZV/tg4iV1zmwzxPeJk9xJT
	 qw1OQENkdalu6zIQpl39bZyzhMBUlB0fbZE2/4wcXV7Y0lCMaQVWy+BoPmnPcbYenuvp5
	 VNr4ABBRw2QlXN/lfR3Nfnt/V69n0dhHzlwvQVK/+ivA3KJ/Zu25HSIpK0GeexoTqZAD5
	 l9Q+8edHV9f8qIQ8dQ/zbWFKnxGCKRc86DIk7/YhnTWBZ1i/SshyncKZWqdAsI1eXVlvt
	 20WmNDVJBBcm9d9Pi9g6jYNrylcpwn3UgoPPxCjbXcmlaMYmTPePHmB2IHErwxcXFag==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E5CF41F01553;
	Sun, 27 Dec 2026 03:56:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343790;
	bh=lZiGnUviGk3Po84rPK63fXr7SnKpCakcTVcZGkPUA4w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bRIqSQF+fExIqHuKcr/Pr+4h1djVsOGRij6p4vI+VZt2T5qV5Me6CGz3hApYygMtY
	 y1Uo/I1rOnd6NcuV3SbY1aXI6IdEx0mSVYGsHhqQRDm7I1cNoLtFOB3MZ4Lqa6k03G
	 DABe9rvgnmd1AKxxyHs/AAhK0g5r51YEr0qgXDmq0zClDGJTLAOa8mT/sNeVPjTDde
	 I048VFtH/xP6a6L2glrmvYKDbf/3Bcql4BZf4gEAz3Gt3zlpKVWHClzxRZoYVqUGR8
	 H6thsYQF5BYWWyhkkm4UOe91dP0Ai+nIkLYBhusv3+EBD90KH/37ObLHKOS39BGkuV
	 UJmlr/zdPs8sg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6550557F88;
	Sun, 27 Dec 2026 03:56:08 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:40 +0200
Subject: [PATCH RFC 36/48] mfd: qcom-spmi-pmic: Describe PM7250B functions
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-36-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1606;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=3Pnh7EAIR6eNYxHrTuldbS843lxZ/f0Cmcv9aGOQqHM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIw+m+i3VNqBMuJmGAAQ5eJvVTSdgdfGYviAb
 c2dEazWbsCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMPgAKCRCLPIo+Aiko
 1e+4B/sF4CNS9gJn1g32F6mNpGiwigxuOB/lGmLrKzBE81iVYYn29sB5qJ2/h5neBPKSsWneU15
 WomoRo8/R8aG9QTOI2nI0DGCx/s3RleUhLvac1wubUmlGGYDgaad/Nm6KyLj/W7jjA0l/MDMNDl
 w/ZvgbyJIk6PQHIsj+MYPUGZc2wBCWMzUHSTc9X97EJ3ydXadNHEf2mfo3PbnjbcXqV961RtTaw
 2qEitZj4xgQ3hBmD7xmgDlH1RK2jCFkr12FAcIBwY8eCn7NupK2Dt0AJ+RGd8MD8ESwsp1A9Hio
 0nb0brQWYw+y87wOGD6HFSvFvYw18b2ZI3gsIcME1Mw9kZrg
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

RB3 Gen 2 can't use the new bindings for PM7250B, since the driver has no
description of its functions.

Add one. The PMIC has the same Type-C port controller, VBUS regulator and
ADC as PM8150B, but it doesn't have an LPG. It uses two user IDs, so set
their number too, instead of falling back to the generic entry.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/mfd/qcom-spmi-pmic.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/mfd/qcom-spmi-pmic.c b/drivers/mfd/qcom-spmi-pmic.c
index 83533707434b..0d8f1a915ac8 100644
--- a/drivers/mfd/qcom-spmi-pmic.c
+++ b/drivers/mfd/qcom-spmi-pmic.c
@@ -212,6 +212,15 @@ static DEFINE_MUTEX(pmic_spmi_revid_lock);
 		.reg = { (_base) },					\
 	}
 
+static const struct pmic_spmi_cell pm7250b_cells[] = {
+	PMIC_CELL_GPIO("pm7250b-gpio"),
+	PMIC_CELL_ADC5,
+	PMIC_CELL_TEMP_ALARM,
+	PMIC_CELL_ADC_TM5,
+	PMIC_CELL_VBUS_PM8150B,
+	PMIC_CELL_TYPEC_PM8150B,
+};
+
 static const struct pmic_spmi_cell pm8150_cells[] = {
 	PMIC_CELL_GPIO("pm8150-gpio"),
 	PMIC_CELL_ADC5,
@@ -301,6 +310,7 @@ static const struct pmic_spmi_cell pm8916_cells[] = {
 static const struct of_device_id pmic_spmi_id_table[] = {
 	{ .compatible = "qcom,pm660", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm660l", .data = N_USIDS(2) },
+	{ .compatible = "qcom,pm7250b", .data = PMIC_CELLS(2, pm7250b_cells) },
 	{ .compatible = "qcom,pm8004", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm8005", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm8019", .data = N_USIDS(2) },

-- 
2.47.3


