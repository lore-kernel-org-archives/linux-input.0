Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150861;
	b=ByJDzepRx1guKP8A3gVpF7elMfcumF2BLMdmjO63/w3hhCDquhtlbq/N57YInIyRLBa5
	 PwXiVwz8pL7PWnvqIoUMppS/pCDuWUOFuprUf3DGGh6TV7AeK88Obsd16zRaqwaH9nBvG
	 2tqkq6VDqaPWS3UJTGtlCqZrBoCuMMCg2MgPST9NFkZsTiM3bpZHVatTe8DE+ADM3rzcU
	 h7bJ99pWWkXA7tZxdS9NqN8c0+eDMn+DL9nHoGZPm5IkZRrZ9hduzPWz10XELVoz+lMuI
	 Tk5/YsUEGAw86Akipt6FI00SyEDwgVaIakiSbIIZ9N9trqTdGzPnxsAagHU80yaas4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150861;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=eeTqG1lV2DTr7QWFaOevqRW7DhC+zlKKqax8nBmb/fI=;
	b=sZ+4Y3qvC99dcC6StkSG/kEU1go+QeNpXcDOI17tkgvrw1EtUGWfn63c2mWBbP2T/Zg1
	 3XGCxqLFV6a9yHjQyPoT7+TFxcl80/Z4GRHHCS/xpnBec15HIiaFx4pAxLnEBdfDDNHRt
	 e/22Tfc0NkpMpcKF0PR5LrBgc8VpePza5pszMPuI5nuEZyv9rl4GbyvS4VeSJMBrpoEyD
	 8h4j5kfog3QX/6MhHSKTrfJlHn7UWPOjNmj+XrI88iSL/CHewHtUwTnub9f3y0Rfn8NRQ
	 lOMRr0UOZj3V4b21iT3ngjx7DbfillgPmzyiGboxWt2IIx5fJBNLFpzMzXco/9elYzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dbaHmw7G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5DE1606A6B2;
	Sun, 13 Dec 2026 08:34:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dbaHmw7G
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150861;
	b=TPt8BRvBTv/ai+ZJBgE2aUOPCTVkNHX306mgCcsGEQb8D0ZpKH2QeBrc0NtnVjVeOaDF
	 pZUIcgrDvHfBZuhHxrOYesuvwoPGLc0QPziGdAla7mgUKABTZQr2nDvmHv284AcjNxIVc
	 s18GAafxF/fhpnRnNke22B7tI34vOXc7rcYQ6g4eicSAoDpMSVwpeE8TBp8X7RMKkXadz
	 rRmC+OuLH/AEEqL2SbHe/LRjafc109hTApop1XE36T5Wo1V9yWGevqxkeV6SotRscXyjH
	 p3Q5lwWJWGl3h8MjPu7q3NLhThD9J00/juZRF5yQKFVQTIqJtV5YpW5xl1k45NZZ/YA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150861;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=eeTqG1lV2DTr7QWFaOevqRW7DhC+zlKKqax8nBmb/fI=;
	b=HmIWqlCOGwC7JfLdiKVD7HHJ85hQsYsbDN+sTi8m8snZQtPcvJCPFFFxKbKT0souVb2E
	 Mdb8WEBj2ES0ood4LNUNQ3+QGEJw80y7rymScPw9mRAfRgAftgTBjXqHvJ5aBpmVpLHuj
	 TVOnrZ45/iuGzrfx6DY1ls+wLUhDeZ96ZMYeIVAak3/0Ja/tGKxgGW5mrbd5Oc34wOQKH
	 4550y/EYTI5Ylfvz4MzoYc7kPR7yXcIad6R+IkgU9qdFyDCfCpXZ+n7y5viU5f2c5ViPm
	 NJo3FI/1t9RUW5cdC+cxFfm+GQyFtCO0dj0yMzFKAY9H/sR2z0qgGwIfdp2bK7/DIKQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 974391F01568;
	Sun, 13 Dec 2026 08:34:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150861;
	bh=eeTqG1lV2DTr7QWFaOevqRW7DhC+zlKKqax8nBmb/fI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=dbaHmw7GxfcFmh2yqN6lZoHBGb/3P5ZVvcEYyHG7utiRpjdtHZGDozM5aPwngAgFu
	 6omFLvzaG9vzgWGY4G1nXLCio75hjCnPtqoKYZm9/J0lg0zbrwltMxSv3s159TRHNF
	 DS/Y0eM0qKFEABl9hf+kiagKNweFyJ3DqgV4fnr5an5w7NHxfMVM9AWWkdqhhCsACl
	 CkydZhhJtdw5Kre3jdwjuqbtAwNrQFloYDC7+MznFbHQFqxdiIuHefxnWPW1pCpTtl
	 K/M6rCM2OhQiV+MXwfCj+m3eRO88NKkcaV9IA3ieMpbPJKshkrRkgKZ5L7AmIo4pWG
	 zcamRXwHlZTDw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 24E9053317;
	Sun, 13 Dec 2026 08:34:20 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Subject: [PATCH 0/3] Input: mtk-pmic-keys - Add MT6363
Date: Sun, 13 Dec 2026 14:04:18 +0530
Message-Id: <20261213-aries-keys-v1-0-1ba26a95e838@yahoo.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM3QpAQBCG4VvRHNsy6y9uRQ5Yg6HQDiK5d4vDp
 77vvUDIMgnk3gWWdhaeJwf0PTB9NXWkuHEGHegENYaqeudqpFMURnFmqA5SbCNwh8VSy8cXK8r
 fstUDmfUtwH0/TlIv124AAAA=
X-Change-ID: 20261213-aries-keys-1459ceb071f4
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Chen Zhong <chen.zhong@mediatek.com>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150858; l=1215;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=dA64/HK4rFzBgiPhEOkiEIVpa/BSsu/WL8E8eZEgWbQ=;
 b=1hDE/EtGnWfxNvzr7ZYKOnYsR3Jtn5CmQytMPlxuyYLnHgMS89JZk5yMfS6bNs7nkN4ro4Atw
 ZOeWMS1S6ULDVKOAKR2cF1zRc06nPzA6iPOByLzHMAoDNiJW90ZY/hP
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com

Add the keys of the MT6363 SPMI PMIC (power and volume up on the OnePlus
Pad), after telling press from release by their interrupt, which the
slow SPMI status read can't do reliably.

The MT6363 keys are a child of the MediaTek SPMI PMIC MFD, which isn't
merged yet (AngeloGioacchino Del Regno's series, v12). These patches
build and apply on their own.

Tested on the OnePlus Pad, including power key wakeup from s2idle.

I used an LLM-based coding assistant to help write and split these
patches. I reviewed every change and tested them on the OnePlus Pad.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
Venkat Yadlapati (3):
      dt-bindings: input: mediatek,pmic-keys: Add MT6363
      Input: mtk-pmic-keys - Tell press from release by the interrupt
      Input: mtk-pmic-keys - Add MT6363

 .../bindings/input/mediatek,pmic-keys.yaml         | 28 +++++++++++++
 drivers/input/keyboard/mtk-pmic-keys.c             | 48 +++++++++++++++++++---
 2 files changed, 70 insertions(+), 6 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-keys-1459ceb071f4

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>


