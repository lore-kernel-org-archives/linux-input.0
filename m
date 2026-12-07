Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796647168;
	b=P6n2NmWbRvBMlAL/J/IAQQva+15qx4U9NHhv5gTruOb1DryT9owjfrB8Uj/n9UmTKcuR
	 vcFFvDPZiBV4n30Rg6dMvAogIxPgI9cggOmkwuQbl7g772jkYfgc5jr1CS5j4XAMm5p2B
	 evPnnzfjR8ueE6Z5dtXEeaACgIMWPRoMO/BfoOG/FXpwQ0r7j3ZBPGbuYxQOqkCm23Zis
	 EgJ/cBaRfzTv5rw9Rsb7vjQWrCmD4Xf1ybN/lB9FGxjxyOr9nVIqKEg0R0iYwfMyQDxIx
	 +Fp2I4rE9jqqKcFSZpqSa5rWkb7SYqftjFhPuhwdwT6PFFVTEbG4FQjEQX3ErAGnOcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647168;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=453z0+rtaFlUSQKaiRj2IacM5TboR+nUbRUQUVvDhPI=;
	b=R9IiqZKE2/Urp41b9V+IKwRf+GcKkMXlC2gPvoYo3DnRqD3N4eezGGaYCmnnmLk6Cdbw
	 PZe9Px1JWtFtsMZ2e030IIQU0Rq3xGgGE5ZF9OqsFeYF8+hUPX0xUhy14NxR5TkSOR1sL
	 MI99BJOgo7S+L44XouqpBJPYS5wb/KYgEWagr1lpw4Tmk/EF6Afj35b+Ud4n283AmXwa4
	 GRkLIN+QQCTtYORo15xh9yHR2P3px4GaFbZEiWDU3FOA4WPFy3CKWWV1CBxz6khmmwnyx
	 FIqb2Di1TKwVevT0ZYhjBTSTBU0VWa4SE60HeKnH7U0uZhzyMn48rnhl5jjR8ULlEug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mdS7ZXRn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1257160A2612;
	Mon,  7 Dec 2026 12:39:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mdS7ZXRn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796647167;
	b=nZA+FiJ/Qwn7U++n0AcVSRxOyR3TdN9JiE4pAeN7JYpIX6yr3xGxT3ynmNixt3TNH7Fi
	 AXFOydEyjLexHOYXp5VyhOtlyamLCis7C5mPad59F9krPQ0Clnpe7q+uW526gmLRnSgOL
	 cJt6r1NX+tfcKBk3RJE2Bw1F4Eme3SZr1kINKJLE5iJ8oslbBQqCfJT6GSQl9dot27Y3d
	 4KgATSpHwMDVmQYyHUsNIzg3geMUoH7UkaITetmWLHZkUpk8vO/++m4vIYsTNb2pFzab/
	 r2aPOrV0xLzBiSw06+y93XEm4opz/kRCLXIBxaGwB8vKfE+W98/su3rjVirSgu8m0Fw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796647167;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=453z0+rtaFlUSQKaiRj2IacM5TboR+nUbRUQUVvDhPI=;
	b=sMoFVN+hrK8V0z6XIXXyoUQvOVLcC5554wTYZhzUTW4+0G0Sb4lKDuuxOy39Kz2yE/Gw
	 JoIEzRcnKgqvG4bkGamc0ywav1q8UhzJ/0yeXpCZNoMDxu1zvD83Fdl8mVWZbt1p838Rw
	 VqsCSbcBialhssck4vbgCwiFRArhsT/rSASEOlJU/Jt51NCZTxQxATwy+wIQumMOodZVN
	 dhWmx/1wUZLzDJKqERKx8b3xb82w42qto90N63vuRWQlH/VvKmhIscXx74gjwQjdsFUMX
	 uHkg0OcdaTu1yq+xc6pV6bGktnLR7iyZKcOGsG30bNJp36rsRokvldXbe0TkQ1CUaLA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2DC031F00A15;
	Mon,  7 Dec 2026 12:39:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796647167;
	bh=453z0+rtaFlUSQKaiRj2IacM5TboR+nUbRUQUVvDhPI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mdS7ZXRnuhoT9o0UUlWxJy16QN3dN+N+/9sUuQj5gnHQ73BI/MSoBSo4ukH45qv0Q
	 qkvvjJgoSHT0jZ1WHrNsAYxYoLaTAzvPYqLZ56H1OQ75R/6busWXXyGqPCtPtXw0aX
	 i2pnGQvihCdYE7Rol4R7kO6O1Rk57HLiT+fDGfwZ2f1Gn6B5WVilstvMAI8cczuIOA
	 eWwrsed+3HKUwIYsta95c4j6hksjed0hRSwXtZk8jqeu2Q67SyAWgQv0DmWQgsoj0r
	 ePgELC7MvvO4I8y2GBVoBzkeCbeat+PcxWCnFSCCgKeetpvbVkl9UYHVmPBK2tGFJg
	 TlprJkZ00J+NA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AC73750D05;
	Mon,  7 Dec 2026 12:39:24 +0000 (UTC)
From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9_via_B4_Relay?= <devnull+r4nd3l8888.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 13:39:27 +0100
Subject: [PATCH v8 07/10] power: axp20x_battery: Add support for AXP192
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
Message-Id: <20261207-axp192-v8-7-26fc6a4890b4@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796647162; l=3076;
 i=r4nd3l8888@gmail.com; s=20261206; h=from:subject:message-id;
 bh=aX2g7IPE0g002dKsJaOQYHICBUapivmbX95f9OHbrpI=;
 b=LFatcThjFlmeRaPa4KaC2+G4ecAW8xTap7BSfze8z0+7gl/+SV+UhLiQKucxL35sS15lOXt4Q
 xN3YjL12fVBAS0kGs+5IWiyOiqXlbNB7ykkcl+o7sRoITd3/eBbUgGQ
X-Developer-Key: i=r4nd3l8888@gmail.com; a=ed25519;
 pk=o0eaP3d+Tu4uOuWOIB+3z9PU2PVp44IJx39jgd4q4F4=
X-Endpoint-Received: by B4 Relay for r4nd3l8888@gmail.com/20261206 with
 auth_id=1775
X-Original-From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?= <r4nd3l8888@gmail.com>
Reply-To: r4nd3l8888@gmail.com

From: Aidan MacDonald <aidanmacdonald.0x0@gmail.com>

The AXP192 has a battery charger similar to other X-Powers PMICs,
but unlike the other supported devices, it does not have a fuel
gauge and can't report battery capacity directly.

Signed-off-by: Aidan MacDonald <aidanmacdonald.0x0@gmail.com>
[Molnár Máté: rebased onto the current driver, which now has per-variant
 descriptors and callbacks; dropped the review tags because of the rework]
Signed-off-by: Molnár Máté <r4nd3l8888@gmail.com>
---
 drivers/power/supply/axp20x_battery.c | 44 +++++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/drivers/power/supply/axp20x_battery.c b/drivers/power/supply/axp20x_battery.c
index c412d3a7c..223ad8072 100644
--- a/drivers/power/supply/axp20x_battery.c
+++ b/drivers/power/supply/axp20x_battery.c
@@ -972,6 +972,29 @@ static int axp717_battery_prop_writeable(struct power_supply *psy,
 	       psp == POWER_SUPPLY_PROP_CONSTANT_CHARGE_CURRENT_MAX;
 }
 
+static enum power_supply_property axp192_battery_props[] = {
+	POWER_SUPPLY_PROP_PRESENT,
+	POWER_SUPPLY_PROP_ONLINE,
+	POWER_SUPPLY_PROP_STATUS,
+	POWER_SUPPLY_PROP_VOLTAGE_NOW,
+	POWER_SUPPLY_PROP_CURRENT_NOW,
+	POWER_SUPPLY_PROP_CONSTANT_CHARGE_CURRENT,
+	POWER_SUPPLY_PROP_CONSTANT_CHARGE_CURRENT_MAX,
+	POWER_SUPPLY_PROP_HEALTH,
+	POWER_SUPPLY_PROP_VOLTAGE_MAX,
+	POWER_SUPPLY_PROP_VOLTAGE_MIN,
+};
+
+static const struct power_supply_desc axp192_batt_ps_desc = {
+	.name = "axp192-battery",
+	.type = POWER_SUPPLY_TYPE_BATTERY,
+	.properties = axp192_battery_props,
+	.num_properties = ARRAY_SIZE(axp192_battery_props),
+	.property_is_writeable = axp20x_battery_prop_writeable,
+	.get_property = axp20x_battery_get_prop,
+	.set_property = axp20x_battery_set_prop,
+};
+
 static const struct power_supply_desc axp209_batt_ps_desc = {
 	.name = "axp20x-battery",
 	.type = POWER_SUPPLY_TYPE_BATTERY,
@@ -1114,6 +1137,24 @@ static void axp717_set_battery_info(struct platform_device *pdev,
 	}
 }
 
+static const int axp192_ccc_table[AXP20X_CHRG_CTRL1_TGT_CURR + 1] = {
+	100000,  190000,  280000,  360000,
+	450000,  550000,  630000,  700000,
+	780000,  880000,  960000,  1000000,
+	1080000, 1160000, 1240000, 1320000,
+};
+
+static const struct axp_data axp192_data = {
+	.ccc_reg = AXP20X_CHRG_CTRL1,
+	.ccc_mask = AXP20X_CHRG_CTRL1_TGT_CURR,
+	.ccc_table = axp192_ccc_table,
+	.bat_ps_desc = &axp192_batt_ps_desc,
+	.get_max_voltage = axp20x_battery_get_max_voltage,
+	.set_max_voltage = axp20x_battery_set_max_voltage,
+	.cfg_iio_chan = axp209_bat_cfg_iio_channels,
+	.set_bat_info = axp209_set_battery_info,
+};
+
 static const struct axp_data axp209_data = {
 	.ccc_scale = 100000,
 	.ccc_offset = 300000,
@@ -1170,6 +1211,9 @@ static const struct axp_data axp813_data = {
 
 static const struct of_device_id axp20x_battery_ps_id[] = {
 	{
+		.compatible = "x-powers,axp192-battery-power-supply",
+		.data = (void *)&axp192_data,
+	}, {
 		.compatible = "x-powers,axp209-battery-power-supply",
 		.data = (void *)&axp209_data,
 	}, {

-- 
2.43.0


