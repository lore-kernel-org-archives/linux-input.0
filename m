Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796526538;
	b=MM7PQpBw7M/ozeGaaX9q5RMuydH7zqZJ2YiogP0cN2tPaEgNYbfT8716K9kGu0Q8BCCx
	 Fh1riJodGzAWrJgY1XftCaVO2qh2UydZOi7QFio95bE9SXcxJzv6g2i3Smz92cTK2ubJU
	 JIfQnIau1FCHrn1CQ+Hhf6cKrBrne7Riu3bLE+D0C144BatprC/fKU4yyvja20d6frazK
	 PAEYKNhwrgUrU4Wd+TKImK6ueLq5cqa8cZ/mfQQVirZD0SGiGPFTAnKE3eupSASDVe4Z0
	 euU8v0EqSJ+3BMcPqZ3M8MWBSsakoqzlFFpEv9bT0KVBSSWc1DnFZdARKPsvVu8kIuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796526538;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=FYsifbZzFlvUje6kPlrOWhiljfIZA2OrsAg4scESip4=;
	b=FNFn4/V8mMMetMbpWo8O0EaiIzPGa3wKoVHSLgEAe7T8rQz0AV1qr0UF0subHR8M5mjg
	 kEhfzuf2uMowsR2wQnVzuTV6uyrt1lMayg2akN2d+3TFXfu5B/EHnS9tZO8Lbcl59hitj
	 7xhBWZcIb7nEMHz9LB7Kgljp4TfiutvqgUNjLtjuc4JlSySDK2hECtgqltYrG+iITbVm8
	 G6YIrmG7n7t0XIap5bDaDx78pEzywNBkDucR6zmIGn3vYMrWDdb4RxcR9f33vBZfmi0vF
	 wFdefU/87jIzt8/jjhBfIzKy2PExdI2Ve2Z1jyHshCFwFmTwZPR5FTNAcnbWrq/nCOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rytn3wpm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2721606A332;
	Sun,  6 Dec 2026 03:08:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rytn3wpm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796526538;
	b=VCz/V1szklhLDcv/r2hBRv5Zgu9tSoZAFeXX8X3s6KkvuMfUI0yK3cW39NEdLBRSnyoC
	 W9TuNww2FYp3FLUvhEt/3a34Ip0baTxobSK93pkrqnyik42kD22/ykN6kaPynBrRj9flf
	 Kw5IlpWo+If0oHEQa2fh4VAiT9F0DHUc8OwhOpUiPfEnRNMhaHBhe2L/D6ZD2V67LjQse
	 2GzG9EKqzZXgEAV6j0sYWOc8FvewwOVqyTIgNEfBUhhZiWVuzyRD8OpFg37snNRb0HNiS
	 XD8H29hq79WkW1APnwTLIS6gZDXF5RgfX+9gIzPUDDGCIt0lkRxmvbRIq4ydvUwO9+A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796526538;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=FYsifbZzFlvUje6kPlrOWhiljfIZA2OrsAg4scESip4=;
	b=01W0UPDXpeFLLR5Yb0dqxxg8mKWkXZuxHd7/Pi9Gwe4IhYUxEgAaJbP424b3Rag8asy2
	 FbYQg4+LvdcJjD+8be8HeOn6pdY7EKUD66wYy0RTPifC+NgZ/qJIg8UegxgBdksjgvu5X
	 BHWtvw13+BpUnbtAEkSsRu3JmnIrZ+/FyUvIMLLX7nrY5fIKXcD+jVH4uo3iNlbWkmCQH
	 gAE3guf2PoVFS0zIiGVga6dFp0wmBlPxOfb0KF9LRsYmV8clPEH/OKBAvJL/WAZMLS3j5
	 nM8KvKBxlbcX0rHMbDsYn3BtQ8fEzaEwvQH2w5HsV5qbLCtDlbThHGdtPg2t7AmsRCw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 06F501F00A1E;
	Sun,  6 Dec 2026 03:08:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796526538;
	bh=FYsifbZzFlvUje6kPlrOWhiljfIZA2OrsAg4scESip4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Rytn3wpmd0rr6N9g5PA1E9ky/UnFQpn/wqlPgnTkcrzFTyM7sMtGddw0i3nCZww35
	 TvHw+/eIzZrRq7fmvLyOmI4siGvUK9F7Qn+NZpEKzV3bkL9jlTYBLjXCB5F3+E+BQM
	 hTOyqOOfq6NR1f26Hx/XJKpl98nZSAzWr0RjbiQnG+1MIl4qV3hhPFomnIXox+BxFI
	 oAzGmdJq9opPDptQkeYpv390t+/i0hPk8+PvCMZH5Oa0rnSAo671fRLHfqFU4xHSFj
	 YG9dt/NrxWdT0ExifDNWpMf/qBKUwU43+dchEf6w95nqzAEVhcLQAkGd4V0Fkn6wc0
	 JeycGYgHwLmVg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 876B4505A2;
	Sun,  6 Dec 2026 03:08:56 +0000 (UTC)
From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9_via_B4_Relay?= <devnull+matemolnar88.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 04:08:56 +0100
Subject: [PATCH v7 4/9] power: axp20x_battery: Add constant charge current
 table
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
Message-Id: <20261206-axp192-v7-4-0200fc77da53@gmail.com>
References: <20261206-axp192-v7-0-0200fc77da53@gmail.com>
In-Reply-To: <20261206-axp192-v7-0-0200fc77da53@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Sebastian Reichel <sre@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, Lee Jones <lee@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, 
 linux-input@vger.kernel.org, mfd@lists.linux.dev, 
 Aidan MacDonald <aidanmacdonald.0x0@gmail.com>, 
 Alex Bee <knaerzche@gmail.com>, 
 =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?= <matemolnar88@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796526534; l=4376;
 i=matemolnar88@gmail.com; s=20261206; h=from:subject:message-id;
 bh=D5ti3GIYhSUEohzAorgIlBk6Ij2FsVmivq5onb5mcM0=;
 b=LHxLWjD+K245EQo4bd4MZHXgzxBgfCz79hFaAjDgtyCpUw2GACuI/JHhS0jyciqI84ZVosy+5
 ZIzHX4esMPjBkRvfh9bvYRuc84B8vJdz6gaopymRRP6IL8KkETEm3DH
X-Developer-Key: i=matemolnar88@gmail.com; a=ed25519;
 pk=o0eaP3d+Tu4uOuWOIB+3z9PU2PVp44IJx39jgd4q4F4=
X-Endpoint-Received: by B4 Relay for matemolnar88@gmail.com/20261206 with
 auth_id=1759
X-Original-From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?= <matemolnar88@gmail.com>
Reply-To: matemolnar88@gmail.com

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
 descriptors and callbacks; dropped the review tags because of the rework]
Signed-off-by: Molnár Máté <matemolnar88@gmail.com>
---
 drivers/power/supply/axp20x_battery.c | 59 ++++++++++++++++++++++++++++-------
 1 file changed, 47 insertions(+), 12 deletions(-)

diff --git a/drivers/power/supply/axp20x_battery.c b/drivers/power/supply/axp20x_battery.c
index 4af1a209c..f31b735ed 100644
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
@@ -675,16 +686,35 @@ static int axp717_battery_set_max_voltage(struct axp20x_batt_ps *axp20x_batt,
 				  AXP717_CHRG_CV_VOLT_MASK, val);
 }
 
+static int axp20x_get_constant_charge_current_sel(struct axp20x_batt_ps *axp_batt,
+						  int charge_current)
+{
+	int i;
+
+	if (axp_batt->data->ccc_table) {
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
@@ -714,14 +744,14 @@ static int axp20x_set_max_constant_charge_current(struct axp20x_batt_ps *axp,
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
@@ -972,7 +1002,12 @@ static void axp209_set_battery_info(struct platform_device *pdev,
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


