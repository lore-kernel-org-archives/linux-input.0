Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798413997;
	b=Nq7QbFGFgUVzgY7s9eN//HctzqF816Ksbqdm44CR/0LC6gR+q6a8NaB4Buzl2q07hSqU
	 s6LfrcU3yiDi9FadoQuh/g/7YZmpU6Jd7KzPcnVMNDZgZ3V6TCf3JYYk+yRPSSjMmUqAT
	 AYCOi1eUHz0SGiGs6RRXKHm55louGFJP/sYuxeW3episrdm3/dX2d/nri1IcamACMSydl
	 v1rL4CB/62isneq8873RAFUCIGRRUHmJ0GHQBLFRWyqoo1V6xB/kEOA34yFci3R3XBUkT
	 tR2CCvMqdmswE7dtvJTfcBR9sx61rgP9d+ciPDOfo0E39fObyYxmXV5FiMG7NzkRf4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798413997;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=qCfxdEi/HgNKx5BPV5k7U+Yyas4DzLjxHeZtNN24Yj4=;
	b=iumQa5tujHD8lgeW1rXA6irkPeihq4GogxRsSusg5/UD4xMgZoh27M26QV8CXjznxs2e
	 4gpk/7gVJJLMucZY+Mav4g7DVgDoSHQvEXTzZRVYthlCH4+eAL3mRLGu0h1Fzdn5/lkCP
	 /P8Qk63ueAnz+A2vAlrcaor4Ef1CDRIvaMUdPVmnBKNMla47z8oGBGKuMmLWiSDmJvYHd
	 Vh/Vft6XThg8BLhMafLuUQ2pdtq6R9HqaFlGboJv+pBdhYv6p+BygVpKROCH6UWDGU4dd
	 HP1f3+EwZy34gChqlhCnzIc2t7YWTUWV3s7ip86UpVrD8Nv4nEMI45zsRfte2zxkUAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OKFXfp3Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A10B606A32A;
	Sun, 27 Dec 2026 23:26:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OKFXfp3Q
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798413996;
	b=RHzL2cZQ4ydt3T9hufF1B4sTGzojp2wJqbvKFrnpRGtPwiorYxDb5wrU8yEtHJc7pFSo
	 9rSUlJ8Wr3PhfN8MlL9gqj4IsYPOYrA2+JeREnvcbKrBCfeyafIxpEJ8oQ4WJyiIx10xf
	 MRo52ev8lC+KeJu8KqjeGSG1zFKOYzGGdgyM2Fh8M4RrFrrU9tX/qxwlbwatPZ33lbIVo
	 pcFTv2rtyjsWB0fwfA2zvMo54xTbwmMz43wK9pQzaRU8RnKla0X+TmDk+7lrNoKVyqBwG
	 jJJWV7FxARoHEiSxOX3QsVChBALYBDYdgAMI6B5ZxqTHzRaocPD0uRrZnAEblHn90Mw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798413996;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=qCfxdEi/HgNKx5BPV5k7U+Yyas4DzLjxHeZtNN24Yj4=;
	b=ggENhYKSPjBb5v3Ho6m1Uf2IQpOZM3525TY7ef0zUP3Jz1sNz+7R0jOJWFcY5abJBF2i
	 z6giT2Ly5sgDGxwK3Y4z5vLVjHsyV0k2kWO2eX0xSu4XhIRCgoNKp00EkiIW2p7zxJ3Cg
	 k/DwCWBQapTdImVLxMyI4SRdB2ocPpDUZP88lZK08FXTCUHkPgnapKYTJP/zFmKIFg7Gv
	 ryLJ7B9SuK+cJmC8dJjho7OFg51bvzQLTTkMocHf4QlguLVFtfhmnSbqsQvgLGKGiyz1W
	 af3DyTiS4VsIBqYOsBmYWBK5OsnulvJvog1/d3du2ZXMnib4+nH8ILBe46oIfFcdjzQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 25F881F000D9;
	Sun, 27 Dec 2026 23:26:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798413996;
	bh=qCfxdEi/HgNKx5BPV5k7U+Yyas4DzLjxHeZtNN24Yj4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=OKFXfp3QqsUBJ7NW50AZtRkC1bjMhd4wXA4okcInyDx2I0CTPBv7RJsrjX/w8okGU
	 6daYblO00mLm8us5vMF2ee9yOL92mrxoqtqrghIrtNPGl7UEDvCcRxatnha7QSr7Nn
	 EIJjv4SazKQWRQ6dnOKEZHfIcQ03WtoB75iFr3thxBdm8LHq5laBFHt15ipPFBqlNr
	 IByZlFVYzLi1Hl60DUIG/sazcxdS5OHsRRrvk4X/BNOsbEEgF/M2pgWWMP7tsPWvfW
	 Vz22iLbfL+3N+3wbj2K3KXKQmOkfM1Asnjm3oz7U/MFlwpmrW4mAlhpeMUmAWOMZG9
	 SNKERk3goA6LQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 770365820A;
	Sun, 27 Dec 2026 23:26:35 +0000 (UTC)
From: Harpreet Saini via B4 Relay <devnull+sainiharpreet29.yahoo.com@kernel.org>
Subject: [PATCH v6 0/2] input: misc: Add PixArt PAJ7620 gesture sensor
Date: Sun, 27 Dec 2026 18:26:23 -0500
Message-Id: <20261227-paj7620-v6-0-52ecb46c36b4@yahoo.com>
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
X-B4-Tracking: v=1; b=H4sIAJ+eMWsC/yXMQQ5AMBCF4avIrDWpCS2uIhbKlLFAWkTSuLti+
 SX/ewE8OSYPdRLA0cme1yVCpQn0U7eMJHiIBpSoMkQttm7WCqWQtjLFoIzM8xJivTmyfH1PTfv
 bH2amfn/ncN8P2waDlWsAAAA=
X-Change-ID: 20261227-paj7620-0f9b5d6b0448
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Harpreet Saini <sainiharpreet29@yahoo.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798413995; l=2728;
 i=sainiharpreet29@yahoo.com; s=20260427; h=from:subject:message-id;
 bh=q9HBbxgYm3voz98CrWgYhJxz6y63He5vaOKymBDZjZ0=;
 b=0cmAv++ElQJ+nqjp17OjgnTJRd9MkZv3NKBOwgbtwukdRxTRwSqMKvHTN8uM4TW0iU9oKK84T
 Rz/DxBPC/EYAGB/Fe7HFRj9qy0dfF9jZ/78jXXnI3TdrSZ7iQe+AEmt
X-Developer-Key: i=sainiharpreet29@yahoo.com; a=ed25519;
 pk=xht+vKyGRLShWSTBYoH2qBaDzKUL90zr77TVwj1ra9s=
X-Endpoint-Received: by B4 Relay for sainiharpreet29@yahoo.com/20260427
 with auth_id=754
X-Original-From: Harpreet Saini <sainiharpreet29@yahoo.com>
Reply-To: sainiharpreet29@yahoo.com

This series adds support for the PixArt PAJ7620 hand gesture sensor.
The sensor is connected via I2C and supports 9 different gestures. 
The first patch adds the DT bindings, and the second patch adds the 
driver itself.

Changes in v6:
  - Rebased onto current tree (no functional changes since v5).
  - Resending as v5 went unreviewed.

Changes in v5:
  - Added this missing cover letter.
  - Linked to previous v4 discussion.
  - No functional changes since v4.
  - Link to v5: https://lore.kernel.org/all/20260427-paj7620-v5-v5-0-6f9bbe7b4ce3@yahoo.com/

Changes in v4:
  - In pixart,paj7620.yaml dt-binding file added allOf: with $ref and 
    unevaluatedProperties
  - No changes in other files
  - Link to v4: https://lore.kernel.org/all/20260421041505.4548-2-sainiharpreet29@yahoo.com

Changes in v3:
  - Moved sensor power-up and paj7620_init() to input open/close callbacks
  - Implemented dynamic keymap support via 'linux,keycodes' DT property
  and enabled userspace adjustment via EVIOCSKEYCODE.
  - Updated YAML bindings to include mandatory vdd, vbus, and vled
  supplies.
  - Added gpio-controller properties to YAML for hardware completeness.
  - Link to v3: https://lore.kernel.org/all/20260418062241.104697-1-sainiharpreet29@yahoo.com

Changes in v2:
  - Moved driver from drivers/iio/light to drivers/input/misc
  - Updated DT bindings to include mandatory vdd, vbus, and vled supplies
  - Added Runtime PM support with autosuspend logic
  - Combined bindings and driver into a single series
  - Link to v2: https://lore.kernel.org/all/20260417052527.62535-1-sainiharpreet29@yahoo.com

Changes in v1:
  - Initial patch for dt-binding and driver was added to iio/light
    subsystem.
  - Link to v1: https://lore.kernel.org/all/20260413000308.7618-1-sainiharpreet29@yahoo.com 

Testing:
  - Hardware: Raspberry Pi 3
  - Method: Verified all hand gestures using 'evtest' to confirm correct
    input event reporting.

Signed-off-by: Harpreet Saini <sainiharpreet29@yahoo.com>
---
Harpreet Saini (2):
      dt-bindings: input: Add PixArt PAJ7620 gesture sensor
      input: misc: Add PixArt PAJ7620 gesture sensor driver

 .../devicetree/bindings/input/pixart,paj7620.yaml  |  84 +++++
 .../devicetree/bindings/vendor-prefixes.yaml       |   2 +
 drivers/input/misc/Kconfig                         |  12 +
 drivers/input/misc/Makefile                        |   1 +
 drivers/input/misc/paj7620.c                       | 338 +++++++++++++++++++++
 5 files changed, 437 insertions(+)
---
base-commit: 716b3916fdf42dc02869e209074e437d05ff2a00
change-id: 20261227-paj7620-0f9b5d6b0448

Best regards,
--  
Harpreet Saini <sainiharpreet29@yahoo.com>


