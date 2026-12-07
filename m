Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796647166;
	b=WMvsEAmI1zVt1aBcv2/23EpCWnomCapgK/2Rzn39Bf9eLJlS8fhuxmp00i+XPw+RRQ/p
	 XFO4DgZTDunph4c+cgydu0dn9NToSHVnzB8iWD2S5YiCKM2uxV/4CK4ByqQ5WT90IaI5g
	 qKIouuilJsBvqgnSE3tJAlUpHWT3rIlUT4EcWogS33v3SDbVF7Ld6c/DK3LGg4s4yQwir
	 YAuxvUCk3l/bd1LFq08qmua7ZXx+EuNoRzpLruvDrx0RmEgk4lpqfmlZNu5WXs28pEpLW
	 XI9gHzkcqbEkUrHljH8feN36c2Mr9bi46i5ikqGdN7gROpvlhw7wIWXFZ5X4NLpOSIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647166;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=r2QDSWpIAMcnRRYI6VQ2hTz9h01BDRI1GIuAIxl+G08=;
	b=QxKUSz37GIWBHKxUJ2pcVZ2SEf0ItkysWmCud45hIo1fEx6ETZGUNlTYczlTYVu628s0
	 +43q4oKZCie0WKbuUE1Q1NSa8FmKYEk2bG+CCxv8ydk+KxSkEmnE5If7QDcxIEd6cmB3+
	 Cu4HhKAEafatwVv+5DRFmJp3Gu+1eck65j+heukH95Pt1W6sW5dGF6ACbLkUoDyMA38ZN
	 pubiVhuJoWvSGNNZP9rnJMgBaDwu4mndMDv1tdmwBo6n0HfWXMEB9CJfSJ9hqkn6qzDG8
	 nZQTAg2PhPd0Ocjz+Q6+ibh/oNriHcdmGOTq3fCsFUOXH9L4MMu/wZ61eMaaITVUPdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FkaLlW+Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B532606A6B6;
	Mon,  7 Dec 2026 12:39:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FkaLlW+Z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796647166;
	b=JQFOgwkT+02+m2d7UwbgQKwqVZZ/BqYJ03LlsY1y/hEyGAPj58jSzJ8wowTYJybs2G5J
	 X1Kpyc4cnvObaa6scrRSBLNprhhMDL0lNJxEy5RkCgi4TTqCp0ajCcee/n3LDvM9R4cJs
	 j8emGuVJn49D7Wj6rDfGzuCOT7XIoofPpvhWlU0z76GXPRAiRPppikWmaJq6R5A+4rE0B
	 vbK8YiKOTapf8eCn/5envluOOtzcjvwGU6uLpiaaN1oCdl9t8k9DfR+hzWxxNm1o/SZyA
	 XnwvCGzFVn5wykNkJq0IwAJGltRVdhFR33UEy2o3M7fhbZDe+Zm4eEgtGPQckWRLV6A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796647166;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=r2QDSWpIAMcnRRYI6VQ2hTz9h01BDRI1GIuAIxl+G08=;
	b=zC/z5qSg6SLAboIsMsjG00pke7wg04UDPSXhq3nQ8uNcUyCWYi8XQA4tRZQaYPgOEnR7
	 dr7TJv91H4KbrR0M86XzobDTl9N1hVElugyqLFSqHDB1Txgq5gMxIWB8iRZPtrtIuA1/2
	 rinC86bhu31YdBayx9nDJ470LhNxh4S3m0v7Aybns/7gw3FO0kBZAMw3IX9FuicnWjj25
	 4Q82+loK8D5yQ/rR2upqYGwsSv65s+eQUunhd1Sl9vGFFYmTKIgTPIdUCG9FAX4PrpecX
	 qjYLHHwmZNofAmtKBagf2+9lL2ohbdOMytbAS0DxQN/RiVn+1XTu6Q+0sbBz3UVkd0A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 024601F00A13;
	Mon,  7 Dec 2026 12:39:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796647166;
	bh=r2QDSWpIAMcnRRYI6VQ2hTz9h01BDRI1GIuAIxl+G08=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FkaLlW+ZAvWkRFwMEJ3i469RNAg/GUDrK/LuZt3z5kAaPC9H3ZNjz8yUXHoGr61OJ
	 7Crq3X/5BPNf1F2vvwaBRQSIwdyknXgIEtUTIcV+1LY/TrJD6vAGYU4dLqpwh+6MeU
	 O6nCdvkCLIBfVEG45gKc9J1K3wfIGIKxjuUcrDmFPBaqRIPt3y2t/t/NzzWKlSFXgg
	 Ge3QSI84H4FEQTjfsv+nK/7GXHOUODVGypXCEcrCk81xqdqLye5RrgmuxUZmv6yylx
	 atbaDiEQ1++0LjCVZGbFTgZl2+eqaYPveNuY33sXsO2gRvOd56r0SRdxjQfKGwl9sD
	 BsYQva5mLy6Iw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7E24350D02;
	Mon,  7 Dec 2026 12:39:24 +0000 (UTC)
From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9_via_B4_Relay?= <devnull+r4nd3l8888.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 13:39:26 +0100
Subject: [PATCH v8 06/10] power: axp20x_battery: Support battery status
 without fuel gauge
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261207-axp192-v8-6-26fc6a4890b4@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796647162; l=4608;
 i=r4nd3l8888@gmail.com; s=20261206; h=from:subject:message-id;
 bh=bN3C3ra5TkL5H+s+GZbieisoWd73H9ohqcrEXkjjY/M=;
 b=4GluxIhl36Q44BoCvt8cAYdEERKR5YpWiX+jzXALJ/3QKtsvBH3PNCx6S0G2PxK/jlhBIX7pZ
 00P48NInJpOCLf4LPcYmHNhPYPqfW2D34YPxghAANC6DOsqcUYQL29o
X-Developer-Key: i=r4nd3l8888@gmail.com; a=ed25519;
 pk=o0eaP3d+Tu4uOuWOIB+3z9PU2PVp44IJx39jgd4q4F4=
X-Endpoint-Received: by B4 Relay for r4nd3l8888@gmail.com/20261206 with
 auth_id=1775
X-Original-From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?= <r4nd3l8888@gmail.com>
Reply-To: r4nd3l8888@gmail.com

From: Aidan MacDonald <aidanmacdonald.0x0@gmail.com>

Add a "has_fg" flag to indicate that the chip has a fuel gauge.
Report battery full status on chips with no fuel gauge using the
battery voltage, unless charging is disabled or there is no battery.

Signed-off-by: Aidan MacDonald <aidanmacdonald.0x0@gmail.com>
[Molnár Máté: rebased onto the current driver, which now has per-variant
 descriptors and callbacks; dropped the review tags because of the rework;
 move the check into a helper, check the charger enable and battery
 presence bits, use MICROVOLT_PER_MILLIVOLT, set has_fg on the AXP717]
Signed-off-by: Molnár Máté <r4nd3l8888@gmail.com>
---
 drivers/power/supply/axp20x_battery.c | 58 +++++++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)

diff --git a/drivers/power/supply/axp20x_battery.c b/drivers/power/supply/axp20x_battery.c
index a954fe906..c412d3a7c 100644
--- a/drivers/power/supply/axp20x_battery.c
+++ b/drivers/power/supply/axp20x_battery.c
@@ -28,6 +28,7 @@
 #include <linux/regmap.h>
 #include <linux/slab.h>
 #include <linux/time.h>
+#include <linux/units.h>
 #include <linux/iio/iio.h>
 #include <linux/iio/consumer.h>
 #include <linux/mfd/axp20x.h>
@@ -106,6 +107,7 @@ struct axp_data {
 	 * must have AXP20X_CHRG_CTRL1_TGT_CURR+1 elements.
 	 */
 	const int	*ccc_table;
+	bool		has_fg;
 	bool		has_fg_valid;
 	const struct	power_supply_desc *bat_ps_desc;
 	int	(*get_max_voltage)(struct axp20x_batt_ps *batt, int *val);
@@ -250,6 +252,55 @@ static int axp813_battery_get_max_voltage(struct axp20x_batt_ps *axp20x_batt,
 	return 0;
 }
 
+/*
+ * Without a fuel gauge, report a battery as full when its voltage is at least
+ * the recharge threshold. According to the AXP192 datasheet, charging restarts
+ * when the battery voltage drops below V_rch = V_tgt - 0.1 V.
+ */
+static int axp20x_battery_status_no_fg(struct axp20x_batt_ps *axp20x_batt,
+				       int *status)
+{
+	unsigned int reg;
+	int max_uv, bat_uv;
+	int ret;
+
+	ret = regmap_read(axp20x_batt->regmap, AXP20X_PWR_OP_MODE, &reg);
+	if (ret)
+		return ret;
+
+	if (!(reg & AXP20X_PWR_OP_BATT_PRESENT)) {
+		*status = POWER_SUPPLY_STATUS_UNKNOWN;
+		return 0;
+	}
+
+	ret = regmap_read(axp20x_batt->regmap, AXP20X_CHRG_CTRL1, &reg);
+	if (ret)
+		return ret;
+
+	if (!(reg & AXP20X_CHRG_CTRL1_ENABLE)) {
+		*status = POWER_SUPPLY_STATUS_NOT_CHARGING;
+		return 0;
+	}
+
+	ret = axp20x_batt->data->get_max_voltage(axp20x_batt, &max_uv);
+	if (ret)
+		return ret;
+
+	/* IIO reports the battery voltage in mV */
+	ret = iio_read_channel_processed(axp20x_batt->batt_v, &bat_uv);
+	if (ret)
+		return ret;
+
+	bat_uv *= MICROVOLT_PER_MILLIVOLT;
+
+	if (bat_uv >= max_uv - 100000)
+		*status = POWER_SUPPLY_STATUS_FULL;
+	else
+		*status = POWER_SUPPLY_STATUS_NOT_CHARGING;
+
+	return 0;
+}
+
 static int axp20x_get_constant_charge_current(struct axp20x_batt_ps *axp,
 					      int *val)
 {
@@ -323,6 +374,9 @@ static int axp20x_battery_get_prop(struct power_supply *psy,
 			return 0;
 		}
 
+		if (!axp20x_batt->data->has_fg)
+			return axp20x_battery_status_no_fg(axp20x_batt, &val->intval);
+
 		ret = regmap_read(axp20x_batt->regmap, AXP20X_FG_RES, &val1);
 		if (ret)
 			return ret;
@@ -1065,6 +1119,7 @@ static const struct axp_data axp209_data = {
 	.ccc_offset = 300000,
 	.ccc_reg = AXP20X_CHRG_CTRL1,
 	.ccc_mask = AXP20X_CHRG_CTRL1_TGT_CURR,
+	.has_fg = true,
 	.bat_ps_desc = &axp209_batt_ps_desc,
 	.get_max_voltage = axp20x_battery_get_max_voltage,
 	.set_max_voltage = axp20x_battery_set_max_voltage,
@@ -1078,6 +1133,7 @@ static const struct axp_data axp221_data = {
 	.ccc_reg = AXP20X_CHRG_CTRL1,
 	.ccc_mask = AXP20X_CHRG_CTRL1_TGT_CURR,
 	.has_fg_valid = true,
+	.has_fg = true,
 	.bat_ps_desc = &axp209_batt_ps_desc,
 	.get_max_voltage = axp22x_battery_get_max_voltage,
 	.set_max_voltage = axp22x_battery_set_max_voltage,
@@ -1093,6 +1149,7 @@ static const struct axp_data axp717_data = {
 	.bat_ps_desc = &axp717_batt_ps_desc,
 	.get_max_voltage = axp717_battery_get_max_voltage,
 	.set_max_voltage = axp717_battery_set_max_voltage,
+	.has_fg = true,
 	.cfg_iio_chan = axp717_bat_cfg_iio_channels,
 	.set_bat_info = axp717_set_battery_info,
 };
@@ -1103,6 +1160,7 @@ static const struct axp_data axp813_data = {
 	.ccc_reg = AXP20X_CHRG_CTRL1,
 	.ccc_mask = AXP20X_CHRG_CTRL1_TGT_CURR,
 	.has_fg_valid = true,
+	.has_fg = true,
 	.bat_ps_desc = &axp209_batt_ps_desc,
 	.get_max_voltage = axp813_battery_get_max_voltage,
 	.set_max_voltage = axp20x_battery_set_max_voltage,

-- 
2.43.0


