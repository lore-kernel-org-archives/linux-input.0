Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796647168;
	b=hmQaMg55BXz4FT06LlZtF8/4mKHxjn6e8OdJT77JocN6VLJh1QiNudfWEGr7Y51UP/Cr
	 NPfaF9Dd+u/vM8lkZHjaFakAvcWUsMD8v6OpzrndI3zfJ3Q06Ro3v4vITpk48B8vkyLr6
	 JDko5mpGMoCRZ+1z1Ok5jSWGdp73PtQUe24QD3Z2Z0BU5FyslpNCNzOJ3l5PG/gKswvpD
	 CfdyBca2a4wHRcpjYnPwnEvhyEjtVXrlWyvFPRvFNFacMXY6EcNhAbkXXOgW7GMnlv100
	 SLfm+auwMf6WOad299sLU+CIv1eRs1VGwR/y2jk0VPBKtYnP5j7aWd8hOviY926BwGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647168;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2b6Y4NY2Yx0I/hB3GVLpiYczhm9K90vq0yzMaNF/7Uo=;
	b=WzBgYWiWCU7ylpN5Jeff/SHOh6VahjrNqjUakyuNcyZAT1jECi5pSVtGSQa7EaFGMu4f
	 SpSsI6wWWaDSZLGjjMoMfs0/4bVj2ACKqV2yb47FsWmdWin5c++k80aNL7MIkGYyBE9JF
	 DD7pakCPsmhmXnTr0/4PVKVZa7uyVl9dMx0TWsI2iE+SXJWPedq1e0n2XYK0hlzTrNGKg
	 Q7xz/+Y3qKP5LsGV5PSmBxqGMp5Q8GVgH2/3nWTcGFWhtu5AOUDgzqiQx1LzDYYm/kehy
	 PjTB/0RCaK/Oy7vHDtaosqw41kJK0yTunijJZoDWDrM+qpIQqiCZh2Gv/XZvUp0L1bg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRRt5Gh3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5327560A2619;
	Mon,  7 Dec 2026 12:39:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRRt5Gh3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796647167;
	b=wEp5r3yRIAlD6+CDykgTTug6jt4qOBd71n0zUpd8cB49W7ICQAQxLjfkFteCNsV4Yo27
	 fEKlmghdK+bUdRhWORqjd11Xw/qyKAhm+dtagI19C4djL8yCOysOolrXhssfrUD1z9pFR
	 vqrfA3gBo9s0GcaTndOc1VkQjFMbaVzL5742t3U/PBOGbMEGWRSgoe+ikpcP/kVUPbfrs
	 p2U0s1PXDp53nNqpSWEAONosLH/KsvBoCtF00g6jFos7NVh6SiQd9EjVXCdmqCjQLOQa7
	 iWPNVcavfsekaRw2gSIXX4XLtFW2hSbo2PD2I89YGQheMSWiBHSs7Qz6fQiyc0qaYMQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796647167;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2b6Y4NY2Yx0I/hB3GVLpiYczhm9K90vq0yzMaNF/7Uo=;
	b=OiVY8zF+qs5Ne4IRDa1b5QEwD8B8l85RJUyk8zMuCPXT2SIMWjLQL5tYuhh4fBsOlcwZ
	 Ol/Y5XFAGMdTTfC11uQ9/BAdCUXXl92dfeGR6tel4+jZTEWZX1zkOkhzkMwpXb3KDxfnM
	 nPbktoLlNMdHT9Dow3wKuDQKlvVw3uRg2RFlvkl0yExi/9ZQ7P5aADNZkFD7jP2K52wso
	 w4JAOWckdS+sm26CRwMtto5D4irxDAeS57kmv7V1HE71N3rBCGAVjmHwHQIDmKVfZrUtE
	 NSpAo9ZYhCG5NVKYNbghypUpsz2pFzQla1c77IDlUPdxK0SjWkSPuiL72eIoDMMdf3g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 56EAD1F00A11;
	Mon,  7 Dec 2026 12:39:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796647167;
	bh=2b6Y4NY2Yx0I/hB3GVLpiYczhm9K90vq0yzMaNF/7Uo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PRRt5Gh3bwET34pZTvAKxfyWr64lw4TlIuvGsiGmKbikF9bMADiDCiHN0LSOQp8/y
	 peuES9xmL13NkEGWePNCVV4LmR3AivfAWfPvguv15nd8BM8xiLElaOClWwYGihP0ae
	 IfVsfwuNXECvvoM7x8WNVghzubCyhy3DZ8oo9r0AfAicWVIk7DLVxb/2gRoh+zHDML
	 IYNxq7kyR/k9Bo+LEgHWTVyi2G7HIGboVVFj3VSrZcIHsakGlRkJhqYDakqbGoW/Lp
	 6iReenKfLjLR8T4Rqhf0NBzykJkzGsO2HFbSAKWD262AKz7k0Z5fXiYCo0idX2hpXW
	 vQ4JH8Ci0aXLw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D662650D08;
	Mon,  7 Dec 2026 12:39:24 +0000 (UTC)
From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9_via_B4_Relay?= <devnull+r4nd3l8888.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 13:39:28 +0100
Subject: [PATCH v8 08/10] power: axp20x_battery: Estimate AXP192 capacity
 from the OCV table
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
Message-Id: <20261207-axp192-v8-8-26fc6a4890b4@gmail.com>
References: <20261207-axp192-v8-0-26fc6a4890b4@gmail.com>
In-Reply-To: <20261207-axp192-v8-0-26fc6a4890b4@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, Andy Shevchenko <andy@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Sebastian Reichel <sre@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, Lee Jones <lee@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, linux-input@vger.kernel.org, mfd@lists.linux.dev, 
 Aidan MacDonald <aidanmacdonald.0x0@gmail.com>, 
 Alex Bee <knaerzche@gmail.com>, 
 =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?= <r4nd3l8888@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796647162; l=4189;
 i=r4nd3l8888@gmail.com; s=20261206; h=from:subject:message-id;
 bh=6xIWUPEHQpMZ0KY44IS8ouNsoaxAX0QLUWCpkbWRR8Y=;
 b=4aVVnIbSyjuJklWXsgijSAYUQv+gpJv91q73NF0vS1LVO8WtX5ItKCxAPE0C9/gVuwZ9Xp+x0
 r2Gy6MNqujvBY6keYZJTKGF3JT9dr5RG6ltNIWF0wRJDwb4ntfCjjRP
X-Developer-Key: i=r4nd3l8888@gmail.com; a=ed25519;
 pk=o0eaP3d+Tu4uOuWOIB+3z9PU2PVp44IJx39jgd4q4F4=
X-Endpoint-Received: by B4 Relay for r4nd3l8888@gmail.com/20261206 with
 auth_id=1775
X-Original-From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?= <r4nd3l8888@gmail.com>
Reply-To: r4nd3l8888@gmail.com
Content-Transfer-Encoding: 8bit

From: Molnár Máté <r4nd3l8888@gmail.com>

The AXP192 has no fuel gauge, so the driver does not report a capacity
at all. Userspace then has no idea how full the battery is: UPower, for
example, reads 0% and powers the device off as soon as the battery
reports discharging.

Use the OCV table of the monitored battery, when one is given, to
estimate the capacity from the battery voltage. The voltage is corrected
for the drop across the battery's internal resistance when the battery
info has it. The battery info comes from the power supply core, which
keeps it for the lifetime of the power supply.

With the capacity in place the AXP192 reports the same properties as
the AXP20x, so drop its own property list.

Signed-off-by: Molnár Máté <r4nd3l8888@gmail.com>
---
 drivers/power/supply/axp20x_battery.c | 62 ++++++++++++++++++++++++++---------
 1 file changed, 47 insertions(+), 15 deletions(-)

diff --git a/drivers/power/supply/axp20x_battery.c b/drivers/power/supply/axp20x_battery.c
index 223ad8072..1e150f32b 100644
--- a/drivers/power/supply/axp20x_battery.c
+++ b/drivers/power/supply/axp20x_battery.c
@@ -21,6 +21,7 @@
 #include <linux/err.h>
 #include <linux/interrupt.h>
 #include <linux/irq.h>
+#include <linux/math64.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
@@ -335,6 +336,47 @@ static int axp717_get_constant_charge_current(struct axp20x_batt_ps *axp,
 	return 0;
 }
 
+static int axp20x_battery_get_prop(struct power_supply *psy,
+				   enum power_supply_property psp,
+				   union power_supply_propval *val);
+
+/*
+ * Estimate the capacity from the open circuit voltage for PMICs without a
+ * fuel gauge, using the OCV table of the monitored battery. The OCV is
+ * approximated from the battery voltage and current with the battery's
+ * internal resistance, when it is known.
+ */
+static int axp20x_battery_ocv_capacity(struct power_supply *psy, int *val)
+{
+	struct power_supply_battery_info *info = psy->battery_info;
+	union power_supply_propval v, i;
+	int ret;
+
+	if (!info || !info->ocv_table[0])
+		return -ENODATA;
+
+	ret = axp20x_battery_get_prop(psy, POWER_SUPPLY_PROP_VOLTAGE_NOW, &v);
+	if (ret)
+		return ret;
+
+	if (info->factory_internal_resistance_uohm > 0) {
+		ret = axp20x_battery_get_prop(psy, POWER_SUPPLY_PROP_CURRENT_NOW, &i);
+		if (ret)
+			return ret;
+
+		v.intval -= div_s64((s64)i.intval * info->factory_internal_resistance_uohm,
+				    MICRO);
+	}
+
+	/* There is no battery temperature reading, assume 20 C */
+	ret = power_supply_batinfo_ocv2cap(info, v.intval, 20);
+	if (ret < 0)
+		return ret;
+
+	*val = ret;
+	return 0;
+}
+
 static int axp20x_battery_get_prop(struct power_supply *psy,
 				   enum power_supply_property psp,
 				   union power_supply_propval *val)
@@ -448,6 +490,9 @@ static int axp20x_battery_get_prop(struct power_supply *psy,
 			return 0;
 		}
 
+		if (!axp20x_batt->data->has_fg)
+			return axp20x_battery_ocv_capacity(psy, &val->intval);
+
 		ret = regmap_read(axp20x_batt->regmap, AXP20X_FG_RES, &reg);
 		if (ret)
 			return ret;
@@ -972,24 +1017,11 @@ static int axp717_battery_prop_writeable(struct power_supply *psy,
 	       psp == POWER_SUPPLY_PROP_CONSTANT_CHARGE_CURRENT_MAX;
 }
 
-static enum power_supply_property axp192_battery_props[] = {
-	POWER_SUPPLY_PROP_PRESENT,
-	POWER_SUPPLY_PROP_ONLINE,
-	POWER_SUPPLY_PROP_STATUS,
-	POWER_SUPPLY_PROP_VOLTAGE_NOW,
-	POWER_SUPPLY_PROP_CURRENT_NOW,
-	POWER_SUPPLY_PROP_CONSTANT_CHARGE_CURRENT,
-	POWER_SUPPLY_PROP_CONSTANT_CHARGE_CURRENT_MAX,
-	POWER_SUPPLY_PROP_HEALTH,
-	POWER_SUPPLY_PROP_VOLTAGE_MAX,
-	POWER_SUPPLY_PROP_VOLTAGE_MIN,
-};
-
 static const struct power_supply_desc axp192_batt_ps_desc = {
 	.name = "axp192-battery",
 	.type = POWER_SUPPLY_TYPE_BATTERY,
-	.properties = axp192_battery_props,
-	.num_properties = ARRAY_SIZE(axp192_battery_props),
+	.properties = axp20x_battery_props,
+	.num_properties = ARRAY_SIZE(axp20x_battery_props),
 	.property_is_writeable = axp20x_battery_prop_writeable,
 	.get_property = axp20x_battery_get_prop,
 	.set_property = axp20x_battery_set_prop,

-- 
2.43.0


