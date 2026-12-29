Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561169;
	b=U0L0ql4jX5gC/hGhOpE4CSTbNzAvuDKmJHXr43z2UfF8X0DY7ACr2i5bWgjtUXot8esI
	 ssDYYRng3L09U4bW6zXNp6I9EAbTp1QzSmyPSk29yhtLz5J8ocmv1kRoFyldNbqqpkGDU
	 UQwPt+alWl37BUPFFp6tgreLPYyL8myJiwHHFJiY4hR075DV2S+wU2LUyINWItKo79fOe
	 SCMxvCsw+oLjfrgE5Q9PbVijK5JCQS1gMLk3Sqq6+V9cF/qd9pcct9QHUHr6pQk2mLOM5
	 pN4qGOwDsqWgyjNhoSXwL5Nu4xSknJh6fcB9HD2w+8XT+ke8whZ/EFRRZDBzrr26B9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561169;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=43Homx5/Vg33ewQjQeD/gXLUABsEGMqIURpe3DZCcNM=;
	b=d8dAF3Us49/D4sZ8qXniUML3k3TxgGdGjVNMAnaZ7IbvsHwEH52EapicszIcdcKFdz7B
	 eRjt+vrNuF5t7suGYVOMntd6qfJDZ5+uLUeh2NrXjsi2IgeXVrgBtgDkpSWLopB3ZL9a+
	 mC901uSHyVZwGNW+ZvkQ37RQkXjOApzJT1Q2HxCKF+swVgnN94butVH7QZMpATyz2PNxW
	 oBH2O8owPi5sVDj5QY11zMKPX5vDwfDhpTpqFH/D6j/xL8b1RkPuf+kmCbmrH7efCuHOI
	 neD5cA9P5W8vpYy9dKRMROwzsASG71Q1QQbZejIc5GEXdOsZOzywV3pnkk4lmyai8Dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S8fqSQma;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 172EA60707CD;
	Tue, 29 Dec 2026 16:19:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S8fqSQma
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561168;
	b=QvEvYDKrET2C6kEbMd0hlkWtL86LEs7w4OGOQ4QVwoVG4vgllAzfW9xMjbQ3wc/lF+uG
	 Oa4/Z0ceWZVDgyULTwXFagPOsugjm8A5F+r+uOyKhk/WD7WmUEsLCANrOsOxedtPLBjhQ
	 RWTPxVfPa+6BGRQjzQ4W3LRODcH9kFjCD9i3z1dRJaqXRQKbxbV2bXr2w0ew9O8153Nbb
	 K3IXo10BIKr4q8iMFM9ydHsNX5AozyjyINPcrek7YJUIckvcnoqQKLWnXz8ABR6AY4SPS
	 SXvYQgwLvh2BwJSThEN6nTbQIlJeLDHnn9+CXWfhlMlBi3sQ7IWmdoTH8kpKvjpyrPA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561168;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=43Homx5/Vg33ewQjQeD/gXLUABsEGMqIURpe3DZCcNM=;
	b=uWUxbsM+4oduGnV9yWEoseJqQjlF76bx2pj/6eRNVeTkXPY4/0n5kfPMUniNwsNBypDo
	 Wciylj73DIZrQYlF+8KdLjhLD5fMVwZAvZeUEkfO1unkJonnPsdyg3LDakUYWVLzjyvPr
	 5QrvjZsYZow1tCfhhRB3C+MkoKWNx8clrkvqhia4QRHvVS3AugUNCo/7DoSscuAICFcju
	 MHNumCVKIgLoBFM3ljf6JolSBOOmZFfK8YoihZpJdZErD6tc8e4X/T2d4HSvVZykWt1vj
	 8syO0J/O1B85Xe3LHQY/MvW2bVQtE5M25kW9lb3aZiMzm04Lsbn6ATIqWRNtBtKHURA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 589401F000E4;
	Tue, 29 Dec 2026 16:19:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561168;
	bh=43Homx5/Vg33ewQjQeD/gXLUABsEGMqIURpe3DZCcNM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=S8fqSQmabjkSVwbIWxPneSMgSHzWBAtvZBntZpUwgqJM0T3zLoJ3vjVhIKMowro6D
	 PFlkhn22iKgR5oOY8Nukzvxh2fvC/tZifbYx33upMmGVbth3EoDaq7++T3Q9MxCrIj
	 +VGAEQmWS4MEeto2jVMapfUKkMLYh29F/ko15kTAYiVmJwIEpeKUdTBKt3Hb4hlNLZ
	 Y2yAD3b/vlAgbLMfzNy7Y8WhPNBcXWdOIxDn2r8/u/U8VMQT5KDN+U1NzPAHMhkqy/
	 +jSGKi73nEMHmeR/vQWs8uuOkEo1PzjMhofF+zkQ4tiGwZwQh3SGyGn3785LCn7llC
	 clFmBdIunBizQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AE52F58781;
	Tue, 29 Dec 2026 16:19:15 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:08 +0200
Subject: [PATCH RFC v2 12/55] mfd: core: Allow cells to share the OF node
 of the parent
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-12-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2649;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=0LdqYKxye+WLPeXxtuu3hiiHK3Zb9RM+WeQjLfdTUAk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM90vdlvoNZYQBKkMuwHhDyT0WhdaZTxYzCtKj
 4ZmeJw5zDSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdLwAKCRCLPIo+Aiko
 1co5B/0e3LNusSLPyuL3kXFvfnk/h7vwy6EXYBvjYylnmj4ZeiyluXUvnfolhI0FM+mGxJs2X5S
 rj0bGU8xgJIJDXFKxVdawDyhGGpT6gkjBBHoky/xKOjnP1z7k2iHJLNH+ondVbRhMBvxAOEEm6s
 BKa0RJJZzkUk1Jdhk9M4qoi3WUaZE+rJBVFL0DSOzbQH80V8GakLaSPpErpeq6yaRvZ/SPvxqtP
 yjTewjckr6pQVZK6OuxqUHM9e8FrOE7DJyMOaNRpirAXyHUR63ugiSLvjqOjS7O1IQRDd249Vb8
 oOIPBzC2iim8OI/w0s+4cc4IGszbtUvOBD6aZY3HykUia7uL
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

If the functions of an MFD device have no OF nodes of their own, the cells
are created without a node. However, a function still needs one if it is a
provider, like a thermal sensor or a PWM controller, as its consumers
refer to the node of the parent. The function drivers have to replace the
node of the device while probing it.

Add a flag to share the OF node of the parent with the cell and a macro to
define such cells. A software node can't be attached to such a cell, as it
would become the secondary node of the parent.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/mfd/mfd-core.c   |  6 ++++++
 include/linux/mfd/core.h | 14 ++++++++++++++
 2 files changed, 20 insertions(+)

diff --git a/drivers/mfd/mfd-core.c b/drivers/mfd/mfd-core.c
index 16ad4fd26357..3c9afd62a1ab 100644
--- a/drivers/mfd/mfd-core.c
+++ b/drivers/mfd/mfd-core.c
@@ -161,6 +161,9 @@ static int mfd_add_device(struct device *parent, int id,
 	int platform_id;
 	int r;
 
+	if (cell->use_parent_of_node && cell->swnode)
+		return -EINVAL;
+
 	if (id == PLATFORM_DEVID_AUTO)
 		platform_id = id;
 	else
@@ -191,6 +194,9 @@ static int mfd_add_device(struct device *parent, int id,
 	if (ret < 0)
 		goto fail_res;
 
+	if (cell->use_parent_of_node && parent->of_node)
+		platform_device_set_of_node_from_dev(pdev, parent);
+
 	if (IS_ENABLED(CONFIG_OF) && parent->of_node && cell->of_compatible) {
 		for_each_child_of_node_scoped(parent->of_node, np) {
 			if (of_device_is_compatible(np, cell->of_compatible)) {
diff --git a/include/linux/mfd/core.h b/include/linux/mfd/core.h
index faeea7abd688..93d374ae9a42 100644
--- a/include/linux/mfd/core.h
+++ b/include/linux/mfd/core.h
@@ -43,6 +43,14 @@
 #define MFD_CELL_RES(_name, _res) \
 	MFD_CELL_ALL(_name, _res, NULL, 0, 0, NULL, 0, false, NULL)
 
+#define MFD_CELL_WITH_PARENT_OF_NODE(_name, _res)			\
+	{								\
+		.name = (_name),					\
+		.resources = (_res),					\
+		.num_resources = MFD_RES_SIZE((_res)),			\
+		.use_parent_of_node = true,				\
+	}
+
 #define MFD_CELL_NAME(_name) \
 	MFD_CELL_ALL(_name, NULL, NULL, 0, 0, NULL, 0, false, NULL)
 
@@ -97,6 +105,12 @@ struct mfd_cell {
 	/* Set to 'true' to use 'of_reg' (above) - allows for of_reg=0 */
 	bool use_of_reg;
 
+	/*
+	 * Set to 'true' to share the OF node of the parent, if the cell is
+	 * described by it rather than by a node of its own
+	 */
+	bool use_parent_of_node;
+
 	/*
 	 * These resources can be specified relative to the parent device.
 	 * For accessing hardware you should use resources from the platform dev

-- 
2.47.3


