Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796647166;
	b=3eXMu9XObeZDA+8mkHZf7G4/WlORXpX1q2TW2paaMAgop3+jMflqhg+7eX23Ei71g1L+
	 1MkGbDwrCBPM8MJdgIH4WHXONW6P6fbE/BYxaC8XcfFBeVCcgQGTPe7h2Fam437qEZaH9
	 /dKGoMeSeCm5oCkyvl+PWHY1iTwZwcxoylQcX6SJjkZTOtKVyjwk9toneuC9OuUtMlhDv
	 xlu9c6r82ZDhq1niw5u2MgsJ56HnqELaZTDP8YiRowHnWzij0/NbWTa6rN+i/9UAQYs3G
	 6mi1b4IBdXRZ7o+EVXBuHrBZMMQYl7vVpnbBfEhMQdr5oJ3X6TMvAZ66LL3SRuWUAbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647166;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=tFwXRYMtx0WQ8y/AxD9Oj7soWxKSssel0zBls4riKEQ=;
	b=uLRpBC+MYaccWpjvYSijTJ0IXXObtc64CwT81fswOH71OmSNXfhxHDGbFZiISuj93fZd
	 K4RsorF5QC4T7+StPI0spnsA+f7y7I+OXCGyDLcVOnHMIjrATKKI/vCtlqcqHTKsk731D
	 Pqgbrrx+hDa9jUAaN9wwB2bjHBMJ8QplefpJ5du9jlv6GxUc/FDv1zqfm4Ei1e6PBi0gq
	 hPXLuJl3nOb/IpbPIP9tLhNKubVHIEv1lmoQR5AvRgqhLSXk8nTkAnALRIAmFIdS6PCvD
	 Fu7G1U137e06fBWisOwUc1sGxvBfRE8kStxnCj9T5dANPcQX3i1xei+prq59JDrmgSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G6tMIADS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40268606A321;
	Mon,  7 Dec 2026 12:39:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G6tMIADS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796647166;
	b=krgwQhZw0Co7C15vIqQMNX6/aiSKrvrxVU7O0VmC//2d1cf4hZ5uXxNKrad8Wbl/qbMU
	 +SwZXykDjHj4S7BGd1xzvM0oTL0eI0FKvChpO8MZLnvI/useXNl5ZEcXE+Ew4kIc6zaQM
	 ezZUotbHTL8kdB9GpIMInyuUXp7pXAejsdiu2VMbBoAta0dkbZ89g7wDl44RwXXvSyl4r
	 Pfx1/ycVMVKsvS91MDVoxm4hJbkvQB+gi65BYRoy4mTOuR5FbvAcV64XbSpwQHHTBQuCO
	 fuDX2UyQsaLYS+i0eSVlRSLcdz6ZXjp3VP136fTZ2dbl0b1CIp/XOP71ZdCSDAFzbAg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796647166;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=tFwXRYMtx0WQ8y/AxD9Oj7soWxKSssel0zBls4riKEQ=;
	b=LjGA1HrrFQM9uab/mxPy4KxPPBHhpnKba0b9eAYJbTocCz4sJJ++zZl/yU992bN3Penx
	 LXluRGG6fha65uzuM/i9u5K3yP2aWzkxDxjMHEKkcfFDiflRjkD489u7ugDLwhvL8JtOp
	 NXygd4eAlOcTu8SF/HjHPCKKTCtzWnXxn8ytXbwN7Rkfe2bvPwEohUnVprJ08PZmMRa1W
	 WOqTLEig/QRDy50eJn1PsD7QUfQ73O/YaErQCKuWAWzNzvrkUJwHhFIc7nIDCxU+bvmGm
	 djkV4hRHGuAU9FIo0lZujzUtpL1LwSY/iI/gbMZtmxABuYh1QENA1fh4Qldt0Eqhjgw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E66C61F00A21;
	Mon,  7 Dec 2026 12:39:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796647166;
	bh=tFwXRYMtx0WQ8y/AxD9Oj7soWxKSssel0zBls4riKEQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=G6tMIADSSaMop+xiLvrcgCDOd7YLzTtBS+6/WYHvr8cs92jncL6t7XN2yp+0jXlWk
	 r1xB1JWkCS1mjsMReGL5Gy2lF4FWVJsQc6Mz7XZOLkYvkT1b2tTGQZRMvduMOM8Wmi
	 l+ZUUfnLefS1VJPaRsfaVLpMX/AwmfVEgWJ2oWjf+t4NxpoAJ5eWutoooOo17qjAKH
	 yWpZUHjy/4OyyndegkdkliZf+0qzEU+XsfswaYHBphH8CYXpRGi+4LFWoydQwfNCvV
	 4SQ6TgakOxNopWJfCChPDwb9JlyySbPIhtQifKjBIN4eFRPJ6loJLQd9zDUohYlXqA
	 3b2LqLvqHQF4A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 50E2750CFE;
	Mon,  7 Dec 2026 12:39:24 +0000 (UTC)
From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9_via_B4_Relay?= <devnull+r4nd3l8888.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 13:39:25 +0100
Subject: [PATCH v8 05/10] power: axp20x_battery: Add constant charge
 current table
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
Message-Id: <20261207-axp192-v8-5-26fc6a4890b4@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796647162; l=4522;
 i=r4nd3l8888@gmail.com; s=20261206; h=from:subject:message-id;
 bh=Vm7FoVzqz3kc9cG8DLSFZWPQj9g/3p1tdbMq4S6+8qI=;
 b=PA2vQE/NzLeBLCoKhlF04nGATlSuxBFUfo2+tVyzZ0q0l+NNHUqIabyDqYgwiJOs79SSYSCyH
 WGCG1yFPHP3B6fcx1pzwAmu6H+g1bnbL/jDmeglskKNRec0cSYKKRFL
X-Developer-Key: i=r4nd3l8888@gmail.com; a=ed25519;
 pk=o0eaP3d+Tu4uOuWOIB+3z9PU2PVp44IJx39jgd4q4F4=
X-Endpoint-Received: by B4 Relay for r4nd3l8888@gmail.com/20261206 with
 auth_id=1775
X-Original-From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?= <r4nd3l8888@gmail.com>
Reply-To: r4nd3l8888@gmail.com

From: Aidan MacDonald <aidanmacdonald.0x0@gmail.com>

Add a table-based lookup method for constant charge current,
which is necessary when the setting cannot be represented as
a linear range.

This also replaces the hard-coded 300 mA default ccc setting
if the DT-specified value is unsupported; the minimum value
for the device is now set exactly instead of relying on the
value being rounded down to a supported value.

Signed-off-by: Aidan MacDonald <aidanmacdonald.0x0@gmail.com>
[Molnár Máté: rebased onto the current driver, which now has per-variant
 descriptors and callbacks; dropped the review tags because of the rework; reject currents above the last table entry]
Signed-off-by: Molnár Máté <r4nd3l8888@gmail.com>
---
 drivers/power/supply/axp20x_battery.c | 62 ++++++++++++++++++++++++++++-------
 1 file changed, 50 insertions(+), 12 deletions(-)

diff --git a/drivers/power/supply/axp20x_battery.c b/drivers/power/supply/axp20x_battery.c
index 4af1a209c..a954fe906 100644
--- a/drivers/power/supply/axp20x_battery.c
+++ b/drivers/power/supply/axp20x_battery.c
@@ -98,6 +98,14 @@ struct axp_data {
 	int		ccc_offset;
 	unsigned int	ccc_reg;
 	unsigned int	ccc_mask;
+	/*
+	 * Lookup table for constant charge current, if provided this is used
+	 * instead of ccc_scale/ccc_offset.
+	 *
+	 * The table is indexed by the field AXP20X_CHRG_CTRL1_TGT_CURR so it
+	 * must have AXP20X_CHRG_CTRL1_TGT_CURR+1 elements.
+	 */
+	const int	*ccc_table;
 	bool		has_fg_valid;
 	const struct	power_supply_desc *bat_ps_desc;
 	int	(*get_max_voltage)(struct axp20x_batt_ps *batt, int *val);
@@ -253,7 +261,10 @@ static int axp20x_get_constant_charge_current(struct axp20x_batt_ps *axp,
 
 	*val &= AXP20X_CHRG_CTRL1_TGT_CURR;
 
-	*val = *val * axp->data->ccc_scale + axp->data->ccc_offset;
+	if (axp->data->ccc_table)
+		*val = axp->data->ccc_table[*val];
+	else
+		*val = *val * axp->data->ccc_scale + axp->data->ccc_offset;
 
 	return 0;
 }
@@ -675,16 +686,38 @@ static int axp717_battery_set_max_voltage(struct axp20x_batt_ps *axp20x_batt,
 				  AXP717_CHRG_CV_VOLT_MASK, val);
 }
 
+static int axp20x_get_constant_charge_current_sel(struct axp20x_batt_ps *axp_batt,
+						  int charge_current)
+{
+	int i;
+
+	if (axp_batt->data->ccc_table) {
+		if (charge_current > axp_batt->data->ccc_table[AXP20X_CHRG_CTRL1_TGT_CURR])
+			return -EINVAL;
+
+		for (i = AXP20X_CHRG_CTRL1_TGT_CURR; i >= 0; i--) {
+			if (axp_batt->data->ccc_table[i] <= charge_current)
+				return i;
+		}
+
+		return -EINVAL;
+	}
+
+	i = (charge_current - axp_batt->data->ccc_offset) / axp_batt->data->ccc_scale;
+	if (i > AXP20X_CHRG_CTRL1_TGT_CURR || i < 0)
+		return -EINVAL;
+
+	return i;
+}
+
 static int axp20x_set_constant_charge_current(struct axp20x_batt_ps *axp_batt,
 					      int charge_current)
 {
 	if (charge_current > axp_batt->max_ccc)
 		return -EINVAL;
 
-	charge_current = (charge_current - axp_batt->data->ccc_offset) /
-		axp_batt->data->ccc_scale;
-
-	if (charge_current > AXP20X_CHRG_CTRL1_TGT_CURR || charge_current < 0)
+	charge_current = axp20x_get_constant_charge_current_sel(axp_batt, charge_current);
+	if (charge_current < 0)
 		return -EINVAL;
 
 	return regmap_update_bits(axp_batt->regmap, AXP20X_CHRG_CTRL1,
@@ -714,14 +747,14 @@ static int axp20x_set_max_constant_charge_current(struct axp20x_batt_ps *axp,
 {
 	bool lower_max = false;
 
-	charge_current = (charge_current - axp->data->ccc_offset) /
-		axp->data->ccc_scale;
-
-	if (charge_current > AXP20X_CHRG_CTRL1_TGT_CURR || charge_current < 0)
+	charge_current = axp20x_get_constant_charge_current_sel(axp, charge_current);
+	if (charge_current < 0)
 		return -EINVAL;
 
-	charge_current = charge_current * axp->data->ccc_scale +
-		axp->data->ccc_offset;
+	if (axp->data->ccc_table)
+		charge_current = axp->data->ccc_table[charge_current];
+	else
+		charge_current = charge_current * axp->data->ccc_scale + axp->data->ccc_offset;
 
 	if (charge_current > axp->max_ccc)
 		dev_warn(axp->dev,
@@ -972,7 +1005,12 @@ static void axp209_set_battery_info(struct platform_device *pdev,
 	if (ccc <= 0 || axp20x_set_constant_charge_current(axp_batt, ccc)) {
 		dev_err(&pdev->dev,
 			"couldn't set ccc from DT: fallback to min value\n");
-		ccc = 300000;
+
+		if (axp_batt->data->ccc_table)
+			ccc = axp_batt->data->ccc_table[0];
+		else
+			ccc = axp_batt->data->ccc_offset;
+
 		axp_batt->max_ccc = ccc;
 		axp20x_set_constant_charge_current(axp_batt, ccc);
 	}

-- 
2.43.0


