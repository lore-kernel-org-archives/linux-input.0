Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618027;
	b=UwEk2bgTqAw71siT3HPPt22F7cV05SVAZ0w7JQy1BRz4vuZYTHVoGjxw+GFzQDh+mknZ
	 P2AFuC2lGN4y7e4krHDt14L75mp0mFweVNqjNuqj/fj62jLYI7s+mo/xJwybtCZ5a9mNh
	 NyUHqRhR8/Jf21HwhP4pXuS6RtYTXLJXiAw5FQ0GbgiGqR7MWTtzabFQUZ577CBB4HHNr
	 Kfl+CTeUzf8Of+/PlvpLfXOnYTQUa+cGv1BjxgN71a6lP0KnwOY9yJkZZG1q3F+KMbSNU
	 bPlNCCGN5+AaNQmQOeyH+pgN7Qqw2xDk5REN0OZ8SqbMrxmOLT5vZEGIfbGTSzjnXPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618027;
	h=DMARC-Filter:DKIM-Signature:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=jSrCo/PINIlEsOA7XdpvadRF95/0Iekp+S578yk7dzI=;
	b=fwE9UT8GT9TkXiLtkpQ9CU2mihoniDx9YqAVWyK8qbdlEZ4wdIidPQovHvbDfPvFUgiJ
	 KvqYfJbLfeHu79XHP6o0XbNX0PG1aFYinavliDPZskc9dipzcT5upIghiWAT2B+MfKiMw
	 agfiYmUjqeI+QnPA3uc2W8Sx1wQz+yhdjGyAxi3Awo+CWkPxQGyYWfER86W42FJBmOF8O
	 9Io+/TEk1lbYjSm8iEZOITxuJGUsgBKNG7bI1kILeB7mTBo/qZ7g3T27BWMquv7evhO6t
	 irXAMbw/dSVwMCcjCg2dJcyhmE8hKEbDZHtX1D6o3p5GmuEJUGMhF4gfrXYLhd8yIvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="XyERq/wX";
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B010C606A31D;
	Mon,  7 Dec 2026 04:33:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B010C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XyERq/wX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Content-Type:MIME-Version:From:To:Subject:Date:
	Message-ID; bh=jSrCo/PINIlEsOA7XdpvadRF95/0Iekp+S578yk7dzI=; b=X
	yERq/wXqeioPVDN1+fS/LwEWhWeF2/0wTu8CMk8FLqbKDsxtYFk5u9LKDHahxV31
	tmrUnu9ZYCpG+z0vQpy6qJmLUo/xeaAm2Qf4nypzQuL+oci48H/PBIKuiEv+7Nib
	ltWKDCLJzFAcYbFWdWr54aF9RtqXDG8esQhos8ULuM=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Zeknes <zeknes0202@163.com>
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Griffin Kroah-Hartman <griffin.kroah@fairphone.com>,
 Joonhoe Kim <26rote@gmail.com>, linux-input@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Input: aw86927 - handle the AW8693X play and boost
 register layout
Date: Mon, 07 Dec 2026 12:33:29 +0800
Message-ID: <179661800997.426268.14973275805120373288@163.com>
In-Reply-To: <20261124045040.559317-6-xiaqinghuan@mail.ustc.edu.cn>
References: <20261124045040.559317-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261124045040.559317-6-xiaqinghuan@mail.ustc.edu.cn>
X-CM-TRANSID:_____wD3H_0aNxZrZ5q7MQ--.52832S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZry8Gr47Zr4DXw4rXFWrZrb_yoWrAry8pF
	45Ca4DtrWjgrWIkw1vkr1vvFyxurnagrsrX3sFg3s3J3ZxJw48Krn3tw1IyFyvyFy5Kw15
	G3Z2vF1qvr4DW3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Us6pPUUUUU=
X-CM-SenderInfo: x2hn0vbvqsiji6rwjhhfrp/xtbC-ho0a2sWNxoEPwAA3Q

Hi Qianhui,

While testing this series on the Lenovo Legion Tab Y700 Gen 5 (TB323FU, two
AW86937 on one I2C bus), I found two register differences in patch 5/6:

1. PLAYCFG3 (0x08) AUTO_BST stays at bit 4 on AW86937/AW86938, the same
   position as on the AW86927; bit 2 is BRK_BST_MD. Writing BIT(2) instead
   of BIT(4) therefore leaves AUTO_BST disabled during RAM playback and turns
   the brake-boost mode on.

2. VBATCTRL (0x4c) bit 6 selects the software tracked VBAT value when it is
   cleared on AW86937/AW86938 as well as on the AW86927, so writing 1 selects
   the RAM/hardware VBAT compensation instead.

The proposed fix below programs PLAYCFG3 bit 4 for AUTO_BST, clears
BRK_BST_MD on the AW8693x parts, and uses the software VBAT mode for every
model. The AW86927 path is unchanged.

Tested on two TB323FU tablets (mainline v7.3 plus this series, Fedora 45
aarch64): while playing, both chips read back PLAYCFG3 = 0x10 and
VBATCTRL = 0x00, i.e. AUTO_BST enabled, BRK_BST_MD clear and software VBAT
mode selected. Without the fix the writes in 5/6 leave AUTO_BST (bit 4)
clear and set bit 2 instead, and select the hardware VBAT compensation.
The patch applies cleanly on top of v4 5/6 (and on top of the full 1/6-6/6
series), checkpatch.pl --strict is clean, and
drivers/input/misc/aw86927.o builds with W=1 and -Werror.

Would you consider folding this into v5, or taking it as a follow-up?

Thanks,
Zeknes

 drivers/input/misc/aw86927.c | 27 +++++++++++++--------------
 1 file changed, 13 insertions(+), 14 deletions(-)

diff --git a/drivers/input/misc/aw86927.c b/drivers/input/misc/aw86927.c
index 782ce3634..909451022 100644
--- a/drivers/input/misc/aw86927.c
+++ b/drivers/input/misc/aw86927.c
@@ -50,11 +50,11 @@
 #define AW86938_PLAYCFG1_BST_7000MV		0x09
 
 /*
- * The AW8693x parts move auto-boost to bit 2 of PLAYCFG3 and stop playback
- * by selecting the dedicated stop mode and then issuing a GO, unlike the
- * AW86927 which has an explicit STOP bit in PLAYCFG4.
+ * On AW86937/AW86938, AUTO_BST remains at bit 4 of PLAYCFG3 while bit 2 is
+ * BRK_BST_MD.  Playback is stopped by selecting PLAY_MODE_STOP in PLAYCFG3
+ * and then issuing GO in PLAYCFG4, unlike AW86927's explicit STOP bit.
  */
-#define AW8693X_PLAYCFG3_AUTO_BST_MASK		BIT(2)
+#define AW8693X_PLAYCFG3_BRK_BST_MD_MASK	BIT(2)
 #define AW8693X_PLAYCFG3_PLAY_MODE_STOP		3
 
 #define AW86927_PLAYCFG2_REG			0x07
@@ -290,7 +290,10 @@ static int aw86927_play_mode(struct aw86927_data *haptics, u8 play_mode)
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
@@ -313,8 +316,7 @@ static int aw86927_play_mode(struct aw86927_data *haptics, u8 play_mode)
 					 AW86927_VBATCTRL_REG,
 					 AW86927_VBATCTRL_VBAT_MODE_MASK,
 					 FIELD_PREP(AW86927_VBATCTRL_VBAT_MODE_MASK,
-						    haptics->model == AW86927 ?
-						    AW86927_VBATCTRL_VBAT_MODE_SW : 1));
+						    AW86927_VBATCTRL_VBAT_MODE_SW));
 		if (err)
 			return err;
 
@@ -393,13 +395,9 @@ static int aw86927_play_sine(struct aw86927_data *haptics)
 		return err;
 
 	err = regmap_update_bits(haptics->regmap, AW86927_PLAYCFG3_REG,
-				 haptics->model == AW86927 ?
-				 AW86927_PLAYCFG3_AUTO_BST_MASK :
-				 AW8693X_PLAYCFG3_AUTO_BST_MASK,
-				 haptics->model == AW86927 ?
+				 AW86927_PLAYCFG3_AUTO_BST_MASK,
 				 FIELD_PREP(AW86927_PLAYCFG3_AUTO_BST_MASK,
-					    AW86927_PLAYCFG3_AUTO_BST_ENABLE) :
-				 AW8693X_PLAYCFG3_AUTO_BST_MASK);
+					    AW86927_PLAYCFG3_AUTO_BST_ENABLE));
 	if (err)
 		return err;
 
@@ -639,7 +637,8 @@ static int aw86927_haptic_init(struct aw86927_data *haptics)
 				 AW86927_PLAYCFG3_REG,
 				 haptics->model == AW86927 ?
 				 AW86927_PLAYCFG3_AUTO_BST_MASK :
-				 AW8693X_PLAYCFG3_AUTO_BST_MASK, 0);
+				 AW86927_PLAYCFG3_AUTO_BST_MASK |
+				 AW8693X_PLAYCFG3_BRK_BST_MD_MASK, 0);
 	if (err)
 		return err;

