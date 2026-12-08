Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690390;
	b=AzposNJQPhtx5abBgYH6MayGMKxL3Tq4ZDe2ataiUxx68ObiUnY8i5Yi//3TE6+h/ZmO
	 1g4X1idmA/aQE2NjKBsLFpcXUd1eZko8KGuiNnQER9C6gR1JztsaE5B2Fvck4qCJGtkUp
	 Flbc8W//Mgki1ZxfJNpGYddd7QPiXBopy4ydV0NLQ3rw8LaRib0gJt7Z2GjBJmg7vu/Pd
	 Y+qlU1KKBZLxspLzqtslACRclP6aird6WJcBSvsF0Xn+KYG+WQsmy8SadBnPt2WyRvyXW
	 c6yk1k/q6Xa25VtSjV//kivDhIVN2cPPcsTJ7e3kdW8/noRJdo9qDjQ6rYBDe8EzVgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690390;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Uofn4Op8+kd2wKcmjtITT1cQbIP5EOjPUfvVhAB0U5w=;
	b=AHi1tbQqTzsZaCAQ0HZFYgfCQwiJvPYpPucbxtiK6jdRed74Gjjg7Cp3sP2I3lve9IX4
	 trundiSCn1eDMcP6WftWhk9ivZ0A8EKOCKAcGmLKLmLlOARb0bAL2c/DI3mzTkwkm4dnD
	 3EZD4n9gg4aAuMY7YHTqymaw7AZSFIjXnxY3atjFn0yLWgP7NPI89y5bLqlQK5PkA30hl
	 adMrTLXdH0Xgl/hnT7pBuGZYGiDcxdd9cc+VPE5jLp3qEgmE35jbOyHOdYUQEwdjqbeIX
	 6rqat+vCgt08ycgzMs/bA4y6hvF9wLADVW4QlXCOueXmsq6NW/Q8ZqaWniaOJoFWijg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=rRbvxjhr;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 387A1606A330;
	Tue,  8 Dec 2026 00:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 387A1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=rRbvxjhr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=Uofn4Op8+kd2wKcmjtITT1cQbIP5EOjPUf
	vVhAB0U5w=; b=rRbvxjhry8UVfQJj9GIMpTDwQGRlv0E8bZiyWRrmQsIiAJC5h9
	OmhzDvlyuAgsgbcHfTJSNwNJQhIwkpDEFK704clhnpziUQIxO9acxJHddsO7QbBo
	NCXOHUwCWw1lAlWOs8YQr7OvtmgwBieLLR9bNg1WXSKVj4hYgyoXsQHoA=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.183.134])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgB39DjKURdrAco6AQ--.1643S7;
	Tue, 08 Dec 2026 08:39:46 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: dmitry.torokhov@gmail.com
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	zeknes0202@163.com,
	26rote@gmail.com
Subject: [PATCH v5 5/6] Input: aw86927 - handle the AW8693X play and boost register layout
Date: Tue,  8 Dec 2026 08:39:37 +0800
Message-ID: <20261208003938.641444-6-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208003938.641444-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261208003938.641444-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:3pYKCgB39DjKURdrAco6AQ--.1643S7
X-Coremail-Antispam: 1UD129KBjvJXoWxZw47ArW3AFyrAF4fCw47twb_yoWrtrWrp3
	WUCFyUtrW2grW2kw1vyF1vvF1fZrnFgF4aqr9Fg343Jw17Xw48KF97tw40yryqyFyUKw15
	Ja1vqF9F9rsrWFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBCb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2
	z280aVCY1x0267AKxVWxJr0_GcWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2
	IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4U
	McvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCY1x0262kKe7AKxVWUtVW8Zw
	CF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j
	6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64
	vIr41lIxAIcVC0I7IYx2IY67AKxVWUCVW8JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Cr0_
	Gr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42
	IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUgebkDUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREOB2sV8CO1HgA9si

AW86937 and AW86938 share the AW86927 register map with two differences
that matter for playback:

  - the boost mode in PLAYCFG1 is a two-bit field at bit 5 instead of
    bit 7;
  - stopping is a two-step sequence: select PLAY_MODE_STOP in PLAYCFG3
    and then issue GO in PLAYCFG4, as the dedicated STOP bit does not
    exist for these parts.  A standby timeout after that is a real
    failure, so return it instead of forcing the state machine.

AUTO_BST is at bit 4 of PLAYCFG3 on all three parts; on AW86937/AW86938
bit 2 is BRK_BST_MD, which selects the brake-boost mode and has to stay
clear during RAM playback.  VBATCTRL bit 6 keeps the same meaning as
well: 0 selects the software tracked VBAT value, 1 the RAM/hardware
compensation.  Program both bits per model instead of assuming the
AW8693X layout differs.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Tested-by: Joonhoe Kim <26rote@gmail.com> # Lenovo Y700 Gen 5 (TB323FU)
---
 drivers/input/misc/aw86927.c | 60 +++++++++++++++++++++++++++---------
 1 file changed, 46 insertions(+), 14 deletions(-)

diff --git a/drivers/input/misc/aw86927.c b/drivers/input/misc/aw86927.c
index b2a343ec7..909451022 100644
--- a/drivers/input/misc/aw86927.c
+++ b/drivers/input/misc/aw86927.c
@@ -49,6 +49,10 @@
 #define AW86938_PLAYCFG1_BST_VOUT_VREFSET_MASK	GENMASK(4, 0)
 #define AW86938_PLAYCFG1_BST_7000MV		0x09
 
+/* AW8693X: bit 2 is BRK_BST_MD, keep clear during RAM playback. */
+#define AW8693X_PLAYCFG3_BRK_BST_MD_MASK	BIT(2)
+#define AW8693X_PLAYCFG3_PLAY_MODE_STOP		3
+
 #define AW86927_PLAYCFG2_REG			0x07
 
 #define AW86927_PLAYCFG3_REG			0x08
@@ -282,7 +290,10 @@ static int aw86927_play_mode(struct aw86927_data *haptics, u8 play_mode)
 	case AW86927_RAM_MODE:
 		err = regmap_update_bits(haptics->regmap,
 					 AW86927_PLAYCFG3_REG,
-					 AW86927_PLAYCFG3_PLAY_MODE_MASK,
+					 haptics->model == AW86927 ?
+					 AW86927_PLAYCFG3_PLAY_MODE_MASK :
+					 AW86927_PLAYCFG3_PLAY_MODE_MASK |
+					 AW8693X_PLAYCFG3_BRK_BST_MD_MASK,
 					 FIELD_PREP(AW86927_PLAYCFG3_PLAY_MODE_MASK,
 						    AW86927_PLAYCFG3_PLAY_MODE_RAM));
 		if (err)
@@ -290,9 +301,14 @@ static int aw86927_play_mode(struct aw86927_data *haptics, u8 play_mode)
 
 		err = regmap_update_bits(haptics->regmap,
 					 AW86927_PLAYCFG1_REG,
-					 AW86927_PLAYCFG1_BST_MODE_MASK,
+					 haptics->model == AW86927 ?
+					 AW86927_PLAYCFG1_BST_MODE_MASK :
+					 AW86938_PLAYCFG1_BST_MODE_MASK,
+					 haptics->model == AW86927 ?
 					 FIELD_PREP(AW86927_PLAYCFG1_BST_MODE_MASK,
-						    AW86927_PLAYCFG1_BST_MODE_BYPASS));
+						    AW86927_PLAYCFG1_BST_MODE_BYPASS) :
+					 FIELD_PREP(AW86938_PLAYCFG1_BST_MODE_MASK,
+						    AW86938_PLAYCFG1_BST_MODE_BYPASS));
 		if (err)
 			return err;
 
@@ -312,23 +328,38 @@ static int aw86927_play_mode(struct aw86927_data *haptics, u8 play_mode)
 
 static int aw86927_stop(struct aw86927_data *haptics)
 {
+	bool aw8693x = haptics->model != AW86927;
 	int err;
 
-	err = regmap_write(haptics->regmap, AW86927_PLAYCFG4_REG, AW86927_PLAYCFG4_STOP);
+	if (aw8693x) {
+		err = regmap_update_bits(haptics->regmap, AW86927_PLAYCFG3_REG,
+					 AW86927_PLAYCFG3_PLAY_MODE_MASK,
+					 AW8693X_PLAYCFG3_PLAY_MODE_STOP);
+		if (err)
+			return err;
+	}
+
+	err = regmap_write(haptics->regmap, AW86927_PLAYCFG4_REG,
+			   aw8693x ? AW86927_PLAYCFG4_GO : AW86927_PLAYCFG4_STOP);
 	if (err) {
 		dev_err(haptics->dev, "Failed to stop playback: %d\n", err);
 		return err;
 	}
 
 	err = aw86927_wait_enter_standby(haptics);
-	if (err) {
-		dev_err(haptics->dev, "Failed to enter standby, trying to force it\n");
-		err = aw86927_play_mode(haptics, AW86927_STANDBY_MODE);
-		if (err)
-			return err;
-	}
+	if (!err)
+		return 0;
 
-	return 0;
+	/*
+	 * The AW8693x reliably reaches standby through the stop mode above, so a
+	 * timeout there is fatal; the AW86927 sometimes needs the nudge.
+	 */
+	if (aw8693x)
+		return err;
+
+	dev_err(haptics->dev, "Failed to enter standby, trying to force it\n");
+
+	return aw86927_play_mode(haptics, AW86927_STANDBY_MODE);
 }
 
 static int aw86927_haptics_play(struct input_dev *dev, void *data, struct ff_effect *effect)
@@ -604,9 +635,10 @@ static int aw86927_haptic_init(struct aw86927_data *haptics)
 
 	err = regmap_update_bits(haptics->regmap,
 				 AW86927_PLAYCFG3_REG,
-				 AW86927_PLAYCFG3_AUTO_BST_MASK,
-				 FIELD_PREP(AW86927_PLAYCFG3_AUTO_BST_MASK,
-					    AW86927_PLAYCFG3_AUTO_BST_DISABLE));
+				 haptics->model == AW86927 ?
+				 AW86927_PLAYCFG3_AUTO_BST_MASK :
+				 AW86927_PLAYCFG3_AUTO_BST_MASK |
+				 AW8693X_PLAYCFG3_BRK_BST_MD_MASK, 0);
 	if (err)
 		return err;
 
-- 
2.53.0

