Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798601211;
	b=kA6tV4eVYr6N2jt4pcNrmxPW60sJwEmPZuw6+2KLqPuYk9mVFAxgOk+mG+DmLJn0uJlq
	 yMsMD2azcaVVlN3USpTK+eqy+jR91twxKvf1AWIzcxCE7iHakDmWZt3tpVXaxUrq7rJ1f
	 mubraLvOBn4dWO7xnbdAwOTNpmkaoAQcieygurHjP7zpCf1hfz1CnlzsWErVzYucPr11k
	 ClmzbZ15re9yzskGhtZpwTzWpMRBYs0ZHjsLRzE1B3MuWm96DM98eJWcWyeVDnageeLsZ
	 G6Bve9zwbfxa6whdY5m0/m1HhUaghYkEUXMhwqocUixMpfK/e6IWzpLk3JKjU75kA/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798601211;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=x76LlmnRmhqYmafPY/9lwD1suEoi/Jz01XR5d54oKHk=;
	b=KCsBszTm9zMi7xX9dWn1H93zM7RAi66i360tsNURzuasZOfkSQl++P/G5rYlrGgoVmQz
	 B4R6RDA6nOKd5SG5RhaLFW95oHMuEjf9fK8lXx1AEbxFzXnZkVKia8uGQyjS0saUEfUt2
	 x2XWabBQxT3vDJSUflqj4ZDBoiLtth4xuqzglqcu9qn/rFQFS+aMiVL5Q48ydVnduS4gR
	 u5x3Gbp8IO4JqomSMNiJotcqNn/yEPpb37i7bIqsGZJQvSESD8UkgfHYlIhOsQEts9key
	 0FeFmiQsKoc0TXpaWAdVktfRtY4V2gpQfSXnWNGDRV6V3wrI8CNI1NCUIKePBQ/3Ttg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RFPJWpqE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 760B7606A335;
	Wed, 30 Dec 2026 03:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RFPJWpqE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798601210;
	b=a4wbRG9YBzFw/i+84RQgnoPWIGBEqUrJVXgFobkPyjcBzN/R0f4S0vPAzBFr3NWhkakM
	 fd+WOCdJ97UrIGWKMDxqibtZwxfy4GjQuAu01imU8K5GwHQPhCp9FGB4SChV0BL2vflIa
	 sKM6qr1vRQNN0GlrLqAtTt/H4Lh1TNmvt/9Mx2gF39mguTjEJ+T8Ps8BO0jA/goQJm7Xw
	 8PPusLkqqRTIyz1Wrp3rpMJ2i43i0ioW0VIvB32rIcPLRD/ifhOP6sCLWaUOHSZYomUJr
	 tdiq61LGDlF1hl1suWETeLn4Bib58T4MyPi2g8SyVYC6Xl91Lc3DH6rkbkUhicjVzaQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798601210;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=x76LlmnRmhqYmafPY/9lwD1suEoi/Jz01XR5d54oKHk=;
	b=RvLdq4yl98CpN/wxVmoUUWKxS3B2f2Epb5ERX21AxKoBBdmWG88RGM9cBBs4UZC9ZP3j
	 UjNnQJqupb7tatEr/nKY5B/1jzzkb2u4tI0cXv2VEkqpyoVzSMnFkMV516zUTptdh11hU
	 gIGGe3L+Gy4u0OnQzMA3nVR1uSpAGva/304P/6mwJYa/Em3B1kFIvFBUEiEoqJ68QPtrA
	 N3mBaoOLUON79SISdazXqdhrZoXvnAk1jpAaKrJrhfYVM6LgQIY717XGygyYyYsSl0bTl
	 7xqcoLKegpP/qL09ptMpBFmJnJup1wOmrQEdpuJTr17DhQ9pzis7EVA64KFTzc5m79w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1914A1F000D9;
	Wed, 30 Dec 2026 03:26:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798601210;
	bh=x76LlmnRmhqYmafPY/9lwD1suEoi/Jz01XR5d54oKHk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=RFPJWpqE2WIibJrQiffaFI9N2hvIqhcBDmiwVqTKLJO6hfsoaMkFFEPmgxX4huDS6
	 v9vofWwZi689w18+y11aPe+ytnmr55T3tkSwJiyiZm/hk9fGZHLU+9D8YIIXLzMskD
	 qsgRR9E/Y9PLpKJNGGqPiVlM9AebhWki1FfZjk/kE9+9U2UMb1QTG05DYIsmmdJVox
	 Kj3/iAZRbDQEw4wF/x3PAdrBokz2Nahhs5q0jBvLcOabJz3sdjMeF3qDuoQH4WLNyz
	 5NGf+YzyseJDrqb/Z6Z4uOUcNV9+d1U+BLOrEBCzBrFpelQD8zG35y636hArKzqCNA
	 gI0hjoXPIAlSg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6CD14589A1;
	Wed, 30 Dec 2026 03:26:49 +0000 (UTC)
From: Harpreet Saini via B4 Relay <devnull+sainiharpreet29.yahoo.com@kernel.org>
Subject: [PATCH v7 0/2] input: misc: Add PixArt PAJ7620 gesture sensor
Date: Tue, 29 Dec 2026 22:26:36 -0500
Message-Id: <20261229-paj7620-v7-0-346b8d6e3b83@yahoo.com>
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
X-B4-Tracking: v=1; b=H4sIAOx5NGsC/2WNQQ6CMBBFr0JmbU2tZaquvIdhQctgh0RKWmwkh
 LsLuHT5kvffnyFRZEpwK2aIlDlx6FcwhwKcr/snCW5WBiUVnpQyYqg7g0oK2V5t2aCVWl9gtYd
 ILX/20qP6cXrbjty4zTfDcxpDnParjJv3X80opCgVOavRndHq+1T7EI4uvKBaluULzJUGjbAAA
 AA=
X-Change-ID: 20261227-paj7620-0f9b5d6b0448
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Harpreet Saini <sainiharpreet29@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798601209; l=3403;
 i=sainiharpreet29@yahoo.com; s=20260427; h=from:subject:message-id;
 bh=7MOeJy+iow8RY6U1Hdnw4+tKG/cSrjTWJCUDQVTf5TA=;
 b=UWXGbtd1I8adiZjujNftsOKYqVq4c2mBIlH+I8yyJHW8muP+JmVno75WEImZ0SURVvWXWPQHo
 hUPNtd65nMcBom5NuJ2UKbMPpm/IX+ft/Q8CILRjGq2cPjQu/7RCaZ5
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

Changes in v7:
  - Listed the 9 gesture items explicitly under linux,keycodes in
    pixart,paj7620.yaml per Krzysztof Kozlowski's review (dropped his
    Reviewed-by tag due to the binding update).
  - Protected register bank selection with mutex across IRQ and PM paths.
  - Requested IRQ with IRQF_NO_AUTOEN, validated client->irq in probe,
    and registered the input device last.
  - Switched PM ops to DEFINE_RUNTIME_DEV_PM_OPS() with pm_ptr().
  - Cleared stale latched gesture flags during initialization and
    checked for malformed linux,keycodes properties.

Changes in v6:
  - Rebased onto current tree (no functional changes since v5).
  - Resending as v5 went unreviewed.
  - Link to v6: https://lore.kernel.org/all/20261227-paj7620-v6-0-d1b08137fcf7@yahoo.com/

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

 .../devicetree/bindings/input/pixart,paj7620.yaml  |  92 ++++++
 .../devicetree/bindings/vendor-prefixes.yaml       |   2 +
 drivers/input/misc/Kconfig                         |  12 +
 drivers/input/misc/Makefile                        |   1 +
 drivers/input/misc/paj7620.c                       | 333 +++++++++++++++++++++
 5 files changed, 440 insertions(+)
---
base-commit: 716b3916fdf42dc02869e209074e437d05ff2a00
change-id: 20261227-paj7620-0f9b5d6b0448

Best regards,
--  
Harpreet Saini <sainiharpreet29@yahoo.com>


