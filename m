Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798661797;
	b=FdFs7Y/kkPpYD+JMnhFRzLDTCFvheOvM0+QEogNttgkjD3xxUo5KLmrVL01c6R4JxdTe
	 OwHGvpSWJS8ndNOfTjeDx9XJqWd8XQwXWA0QjBZ2ACDze89Jambd6VsieQipIGy+LLoCf
	 culB9rPM9B6Hb1YqjKIMnS+1RTWG3aWyUzmhSLletXtVVAc8ie34MwMZcCXBbiQ4/TpZ4
	 XL71YE06DhkW4w1qLuc+tF5ScZ12nfz93A2f0lvv9/B52+5uP9SYUqJJ2EpV2LOHMoObG
	 uqHc8fZxvvD14yjNAY93U5wdY3saJTHYmw7A/DOoIU1tDrWoIZxuoY+hfhAmS3b1LCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661797;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=8nA0B5j6yH3FYAp9iaRQnyakYUoPG8kcEGErkeeMcMU=;
	b=CCZcPkQcrBp90uSVxAbkbtr8Fdb6SsR7vyFycB9O42pwiw4F/ymQcmJwKsoWTJn6gOs9
	 xjfO57XIy0r2iEXfB20Qts/SaC1nnU4/Zum7u9KPvNmrs1YF9e1Z1q2G+33KWFFzZka3n
	 Cm0h9QxHb0THXTz4k/DViCli13LrGS5kEXUxljP5ParOGoPzXlfTL1nOz/5+KaQ9dQkGU
	 bXRHZhJwu8e4JC8DJx/QJ0+XfjBQQ8GAsQkzVWZqy5boxKP8V/j4Au4GO5l36uDq38WZe
	 HevRNQ8lC0ZTO2WEETrFW7y0eZTqs0e3QcBeDsE8qx1ERL2YdXvSGpaSMBqwv7UvXHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eRszJE2P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABA7A606A684;
	Wed, 30 Dec 2026 20:16:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eRszJE2P
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798661797;
	b=VLLoHHb1NdRLN5ICNpATWUMzK22HC/IOM2AmkBknqPQ3xoPx0A7qiVYvI/ge2PbLgult
	 ncKf6LmoWfaz/Eu0iMKFCAPzWkX4LTt2zU+J79W6esjE7XBGj1NSMijsKC2qlcpXk5vRf
	 0hWyOJP2ZVvvNEjPdOMTLo5O32AvccW+2Rulh+T1/htetu9i4Lu9oiiC2LcZvUUTD8OHc
	 CDtrUU5iUtRgclkg3bT2E8Lvu0e6jFwQVeb/cuuOTIxcpAvr23L7hOEJKyoRbcO+uxzqw
	 orQl80xS0+vsC/FSAaX2bO85mWagn8q8nRMF0ti1pNdV1lVpAYmYsd6Ws+6ps+VKXtg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798661797;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=8nA0B5j6yH3FYAp9iaRQnyakYUoPG8kcEGErkeeMcMU=;
	b=PDikmRAI9gretTG3shnvyol4hYKsLN8hiF3BdpF+41Z2JBj/7h30CrNH+DeTNy06RbFd
	 kJ45nhdmnoFm5i7f8sDRu1jdTGHqyShIttd80R2Lx9kDxGXptsxWDTwVP/luQn8ZNdncz
	 Abijws5x/cuo9maBmVqd16vFQL2Ct65DQQNwjH/yugm02Ap+ZWyTbefuKEpC8FcuQB2yk
	 42e29ngbmuG+MVONoPvWCk0nBrXEpAsbeQFMA+1Ql6b171nflpRFARRFTw9LY/unqqsoA
	 foeI5mUtQQD2fvPRpdTiOBIqZiEIyma38RhXu7Gz7g5FsCPSIkB3RwR8gpPEVVHUIKA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8D8471F000DA;
	Wed, 30 Dec 2026 20:16:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798661797;
	bh=8nA0B5j6yH3FYAp9iaRQnyakYUoPG8kcEGErkeeMcMU=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=eRszJE2POZgWUETjlJQNt/H9bQY/1o+z7eTY7hldBu0QXSasEUoKEHn12ynNvmqSd
	 RWLSizQOF38F+X9rAadgUFaMUsiuNRDNHm8mAreD4Ck3QHZaL+y4C/ogF81Px0e4SN
	 su7lDjy3WBnp/K+uVI1S4A7h42ci2VffSNqF69xAwQteexOkOLm6hrVheDvo5Rtk9i
	 RA62an1PyJw3zlI0naRzAQCyquEsYcRBdp5e1/PNMULl1b2G7uZy7KPJ3FWJ8udZdR
	 /ar2PYd8YHhWuj8W3Ppbs6GEYu+a5DNTOyMiRhigYPx2I7EwAf5qSPZTOOEhwYBuRi
	 BL3jR1RG5puDQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E132458C5C;
	Wed, 30 Dec 2026 20:16:35 +0000 (UTC)
From: Harpreet Saini via B4 Relay <devnull+sainiharpreet29.yahoo.com@kernel.org>
Subject: [PATCH v8 0/2] input: misc: Add PixArt PAJ7620 gesture sensor
Date: Wed, 30 Dec 2026 15:16:15 -0500
Message-Id: <20261230-paj7620-v8-0-49d10781b37f@yahoo.com>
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
X-B4-Tracking: v=1; b=H4sIAI9mNWsC/2WN0Q6CIBhGX6VxHY0Af7Sr3qN1IfibuCUOjOWc7
 x7YRW5dnu0751tIQG8xkMthIR6jDdYNCcrjgZiuHh5IbZOYcMbhzLmiY90r4IyyttJFA5pJWZK
 0Hj229r2Vbvcvh5fu0UxZz4vOhsn5ebuKkHf/1QiU0YKj0RKMAC2vc905dzLuSXI1qr1X/TyVP
 CFBlw2g0KXYe+u6fgD2pyuU6AAAAA==
X-Change-ID: 20261227-paj7620-0f9b5d6b0448
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Harpreet Saini <sainiharpreet29@yahoo.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798661795; l=4218;
 i=sainiharpreet29@yahoo.com; s=20260427; h=from:subject:message-id;
 bh=T9nbSUvZVojjNQ43b1l3ByTvg6mtUIpZHNWiUhVscnk=;
 b=PvszYUZL03oUziMvrjRZWswXy1wk7e7MkYb6hCvdkJAWF7+bhmAa8vPuM9uFXX7CAYicqLWSv
 yv0kNSLUWlRBHy2R7bdjEjMns07QC+Be20B7BGYahfaA46gDmLQPpal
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

Changes in v8:
  - Added Reviewed-by tag from Krzysztof Kozlowski to the DT bindings patch.
  - Rebased onto current input/next and fixed whitespace alignment in
    drivers/input/misc/Makefile.
  - Removed Runtime PM and data->lock; toggle regulator power and chip
    init/sleep directly in input open/close and system sleep callbacks
    using DEFINE_SIMPLE_DEV_PM_OPS() with pm_sleep_ptr().
  - Added regulator stabilization delay and switched part ID polling to
    regmap_read_poll_timeout().
  - Verified the full 16-bit part ID (0x7620) during probe() before
    powering down and registering the input device.
  - Checked input_register_device() return value and explicitly returned 0
    in probe().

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
  - Link to v7: https://lore.kernel.org/all/20261229-paj7620-v7-0-346b8d6e3b83@yahoo.com/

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

 .../devicetree/bindings/input/pixart,paj7620.yaml  |  92 +++++
 .../devicetree/bindings/vendor-prefixes.yaml       |   2 +
 drivers/input/misc/Kconfig                         |  12 +
 drivers/input/misc/Makefile                        |   1 +
 drivers/input/misc/paj7620.c                       | 380 +++++++++++++++++++++
 5 files changed, 487 insertions(+)
---
base-commit: 295899b6fd1b6aac9399e15c3b5d8265c9282389
change-id: 20261227-paj7620-0f9b5d6b0448

Best regards,
--  
Harpreet Saini <sainiharpreet29@yahoo.com>


