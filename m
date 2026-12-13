Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168886;
	b=FRV6+rsjbe+RG1UgQBnK+4EfHCHN6ZQc2weZbQ9rg2/IEwQjMWpviYBipL3d2w7qIEkX
	 pSxLih4MLuhE1cf0ki0PBew4rrDOZXjoEm9y2FP048coC9DDPtmLgcCL8F3x3VyeJ7u0x
	 F7osNuGzqafZB4zsk1GUO4YSa5uH4D6h2briVpIoDdTvGnW4kbSvJppZM3nVNjPD4v2pg
	 icEzEuz9JxvE8sSKI7T5DV3kvXVtAgns+yTRM4Mm5MrxPXl5HyH8ZkwGjCiT0cuCZOllI
	 A6UJUMD+Q9hKdcmc1r5Q4f/hdSlvDAbVqz0BjpR516BneoLf2FUJX7KBOWZ47jq1R1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Li59MARWt9BF9CJFQ4h8vFacZa07cVtN9bindH01Riw=;
	b=hkygFTUBC3PN/luTFmUAWTV5jhftCE5KvcJqUdcq8/yuv+PaC7WFf23brrmvjOyI02pI
	 QfHy/BsfGlj/7QEseRx/LQIB537kayH0zZlj5eLdWNmPBlXR5HYHr/NzOPDoURZUKVcm4
	 IaJkOlTdyK7kcw+PY7Ye5C0qYqG0612U93Q/rDY4vQY1VitZJyVZbEfSaazvy3Crd8CN7
	 2YoKCAtdVb3t2+6TK9PkZ1KoX4hT/ArqtvsuC6FG+CFUHJHDZnJM6j2ZuTs7izeYp3nf0
	 Vkv1CwFIdIjvn3FqbcrL9Qdp8YqlqnOaFXZhCwGTW/7gRo+FxWKuVgv8fNCVUgVxu/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jsgyaaZD;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34423606A329
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 13:34:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34423606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jsgyaaZD
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cc751eddf25so1590257a12.3
        for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 05:34:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797168885; x=1797773685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Li59MARWt9BF9CJFQ4h8vFacZa07cVtN9bindH01Riw=;
        b=jsgyaaZDX6KPsrgk919fOaWpMtpTJyg13UKhgpj6xHDc51FCCbikYlTyNMp/FLU4ra
         vq/scFlHal1QZBWvrzUYnKTVci26O/x4SyRR7SPMtb/0UrTPFImHK2tHU9b49rP85ARW
         skCJT/RiEFJXY1v2SeQAEU5j2w2lVzjwPT3YOpYJ004+mnQCPk4ltUCFbZB5IY1l4pPc
         JLuTHXPl8POHAthO+vRayafW8eq4aKyT0+ObGVgEcR9BvkVTxDqQx3QZ6+KB0fSQGb2i
         YvjeBVUMQWK5qYSNGqFr2zqMr8UMTw9E0RmwCZbcDTbAvIn//1CIhtU4z0cxBol0mRqK
         sIBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797168885; x=1797773685;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Li59MARWt9BF9CJFQ4h8vFacZa07cVtN9bindH01Riw=;
        b=Se4varr6bHsnY0STmSrrI8NlQAax5NoFTtnI8Pgv5aCGwfR1PMdgJ6pbhpM2Pv90f7
         Bh1XTxi9OXRfydFMIVfk+TeDygv6sGyPRQJtdCiE6Y25W66sv64d8NLzJk8KfT7C946e
         vMLT3fFR3/PVVQVdT8Blcpo36K1/CG7VP3tXFoS+SUpjO6yvCiWt8HBTblIg0gVsoEwU
         QVwahg3kkMnIhz2R4M1oYQfTRSmQ9IPC5ZWVcyVWjHOyHJJ8373By+4kLCuchBdxvaWf
         UaaXvUaqo1EBBvfM8Y5ucXUuaarDPvS9H8R4OSIZpDfSZETQztJRRyx2U50BPfhTJSLY
         Wbig==
X-Forwarded-Encrypted: i=1; AL+hErFtbETfkbpvnhY9BM4mKwpNDTzY+ums0Sonmtbf6gVOEVtnaha+0szwrg5LZ8hJ0RzY3wIXzAsjez1hVg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEzQJU9zwDelutMshiG6lut553xhF94fiQbANdt9I8alzdIg1jy
	Y5KuNzga1S2q99POyTnJo+F0BLRI0sa6gyUUJd6Cpm6EaRcF4Nlg/g72
X-Gm-Gg: AZFdTZcGaz2PKeFMjKxfN+4pSVHvNhE+wsRs1jty1hqkXcdnJzgK+itc8GMZinA/OON
	2tSYHG+xKXK14tahhGsMeSijPE5B8tG7bJfbCBO/GWHyuq5iX7E1Q1F/6REZQVof9GikZntWhip
	25iXuAjewnMoIT1H1RUBNbdt3u0GeZtbohOP9rzLGXyUl8odzUTLD6guBOhrrziqZZ66z0coBfH
	lTwnuwDD7fX6PZlUHCeVFKGMAsL5F0oINQcO23Lq7iMd6rLgeTPYnrA569u/JQpP52CfEmPZQE9
	qRZhhzOawWNVRkl/BeLFVLppkPqeIA7s2RGvcLuA2fAt6iuxpKhbE8T/dy0RZ+32LruwrHzJE8t
	x1o4IV2wJCFrMqzip55IvKHT2ZvbQWNmBWEd+yFmPCDNAk0g4rTDY9i4brA6o1nwYk5BhtJBWiE
	ney1SMzg0wHfYHROTlqMaSDwaAGelU7cyuEg/crTI/km6gfbdCTaj+B8KhPFKmCHSlE6cCjOVgb
	YuaERUVuOmFw0Z8+etz/j3sbUgsbXaDUXDs5wO/S6IztUpOOm4Yn2nzLj4V3sV+iNrx/px6aXvn
	09afGU5KbbTnrG2HXPoSzmE6h7KwWzqlZKZaFSBkX+MVBL9iz1FRcFMudnRcxH9SRyD0vxbzoIi
	9B25lKrmH4NL5TIWfsh+oyA==
X-Received: by 2002:a17:90b:1d43:b0:3b8:b825:eaa6 with SMTP id 98e67ed59e1d1-3b8e05c199bmr3217113a91.23.1797168885486;
        Sun, 13 Dec 2026 05:34:45 -0800 (PST)
Received: from 192.168.0.11 ([2001:e68:5474:eac4:d039:4f6f:f988:cf5a])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bea50206sm11990117a91.0.2026.12.13.05.34.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 05:34:43 -0800 (PST)
From: Dracen W <dracen1111@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Mattijs Korpershoek <mkorpershoek@baylibre.com>,
	linux-input@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Dracen W <dracen1111@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] Input: mtk-pmic-keys - fix MT6358 TOP_RST_MISC bit definitions
Date: Sun, 13 Dec 2026 21:34:33 +0800
Message-ID: <20261213133433.19460-1-dracen1111@gmail.com>
X-Mailer: git-send-email 2.54.0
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

On MT6358, the long-press reset control bits in MT6358_TOP_RST_MISC (0x14c)
differ from MT6397:
  - RG_HOMEKEY_RST_EN is BIT(8)
  - RG_PWRKEY_RST_EN  is BIT(9)
  - RG_PWRKEY_RST_TD  is GENMASK(13, 12)

mt6358_regs mistakenly reused the MT6397 bit definitions (BIT(5), BIT(6),
GENMASK(9, 8)). As a result, programming the default timeout (0) into
GENMASK(9, 8) inadvertently cleared the real RG_PWRKEY_RST_EN (BIT(9))
and RG_HOMEKEY_RST_EN (BIT(8)) bits on every boot, disabling hardware
long-press reset even when mediatek,long-press-mode was enabled.

Define and use the proper MT6358 TOP_RST_MISC bitmasks in mt6358_regs.

Fixes: 994673dc6657 ("Input: mtk-pmic-keys - add support for MT6358")
Cc: stable@vger.kernel.org
Signed-off-by: Dracen W <dracen1111@gmail.com>
---
 drivers/input/keyboard/mtk-pmic-keys.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/input/keyboard/mtk-pmic-keys.c b/drivers/input/keyboard/mtk-pmic-keys.c
index 6f14318f3..422a1f429 100644
--- a/drivers/input/keyboard/mtk-pmic-keys.c
+++ b/drivers/input/keyboard/mtk-pmic-keys.c
@@ -29,6 +29,10 @@
 #define MTK_PMIC_MT6331_PWRKEY_RST	BIT(9)
 #define MTK_PMIC_MT6331_HOMEKEY_RST	BIT(8)
 
+#define MTK_PMIC_MT6358_RST_DU_MASK	GENMASK(13, 12)
+#define MTK_PMIC_MT6358_PWRKEY_RST	BIT(9)
+#define MTK_PMIC_MT6358_HOMEKEY_RST	BIT(8)
+
 #define MTK_PMIC_PWRKEY_INDEX	0
 #define MTK_PMIC_HOMEKEY_INDEX	1
 #define MTK_PMIC_MAX_KEY_COUNT	2
@@ -110,13 +114,13 @@ static const struct mtk_pmic_regs mt6358_regs = {
 	.keys_regs[MTK_PMIC_PWRKEY_INDEX] =
 		MTK_PMIC_KEYS_REGS(MT6358_TOPSTATUS,
 				   0x2, MT6358_PSC_TOP_INT_CON0, 0x5,
-				   MTK_PMIC_PWRKEY_RST),
+				   MTK_PMIC_MT6358_PWRKEY_RST),
 	.keys_regs[MTK_PMIC_HOMEKEY_INDEX] =
 		MTK_PMIC_KEYS_REGS(MT6358_TOPSTATUS,
 				   0x8, MT6358_PSC_TOP_INT_CON0, 0xa,
-				   MTK_PMIC_HOMEKEY_RST),
+				   MTK_PMIC_MT6358_HOMEKEY_RST),
 	.pmic_rst_reg = MT6358_TOP_RST_MISC,
-	.rst_lprst_mask = MTK_PMIC_RST_DU_MASK,
+	.rst_lprst_mask = MTK_PMIC_MT6358_RST_DU_MASK,
 	.key_release_irq = true,
 };
 
-- 
2.56.0


