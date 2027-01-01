Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798786721;
	b=etAswQNymIRlqAeu0hu5eZCm6JfqrEZR47tpPx7ZKgjNl2gYcT5ywai9954Q8dtvsN/t
	 HNHvtruqEiKExLv9vP59U5uJt4c2AeimC2IKO74bwlE43YE1dvrZ8kf3lYaOrX5VHshHh
	 EX56+gRq4Pst6vNoB9KYVlUY6BnXzIdWpueuOh2qAqqRfboXwoOt/Do/+3rv+XBRQXw8K
	 Qf7rJXNxHED0dNex45t5Y5Isrc4K2FIOB5bDPE0b4PrprNFzTmqZNbQZpd8R9h8lv2saC
	 jsuH2iH4f+Twa213zlbvfUcvuPvYJ5xiihs+vuB+nJSDhrOOxPE9Vce+hpgvhoQNw8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798786721;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=23r1/WHzL2ZGW6QiDwFuGlvFBQ6nbBjZnGqLktjNSrk=;
	b=gHoxj8wGLZwHgJL8956hAxyUfwcdvci6a0sj1w4vGWo1Bi719velAFoA0eNcWyI2Dgqb
	 WRxl7sobVQGP7e+Ltqb/xSOsdtBIUWreyCAMlvV2ziITOmQbNVrns7NlAu7bKo0iz5RBm
	 EJLizNGTeweCwARi/cFMdBforwdJ6FTdGLOsBDlghYnSLPYtiaciM7/7q7y28hX/SYBxk
	 sFIiNc2h2Nr56rP6lWCNZDOL/iLWoXdEvVj0KTDw1NnAfw/iY9HUact1JhWyS8Q0BxWj8
	 /YqvTRRo7ktdBw29QNhVa8c81Gy59pCzcMEmhmtG0Vu+CbvbbT4e0KBuzStiHQZMGWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Lyp/dcuR";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A6B9606A31F;
	Fri,  1 Jan 2027 06:58:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lyp/dcuR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798786721;
	b=WBn5uRzif7sL/Vj26GFADCUbrebc2I/KmVxjYFem7uggF7fDP/PXqYKxbh3xxQh92g57
	 aZ3v0+rJw1EKFYdp764OPvRJt8r1lXCCBzbfQTTK61cexfb6tN6M6N6fpM6d497xOJlL/
	 MghRnr8nfNMaFgW78E1eyJ1oRPPdObP6BuUKN1S9oBGR/BA80zJx051havYYtO5KplqFW
	 gxBkCRh8WCq2dib2exWRWWJrABeAWYxqrrEeTQSEWe8xwc0i5zTYo9dNxJsM5yB1XBHZY
	 4Sw1RwJrxa4etv7tiT0B+JgXLOM8xDGOaPhKpPiO4JwfukA66Q3ZbDCCxl+4WE7KEGg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798786721;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=23r1/WHzL2ZGW6QiDwFuGlvFBQ6nbBjZnGqLktjNSrk=;
	b=CzWKG+h6m9OuPjT2TgOAvGt108Y4mSAdRJm/kik8QYTgselH8lN7s4wwgffiafLXdxxS
	 x0d/NyN8Txvt0TZ64B03h92ghn8lNYxeQJh08tVHgyzZ+lv1Yg3KCN50WNktcwfZdSySd
	 7uMSq42CBxOop4s3tv8NiOYhnPY9dBx7uCOqfKf+Z4UCqDurbL/Um7QGAh+5CBZsGeCJi
	 SYRIl6AjWrLK863V7K1qryMNS6B91sJL9gdba6Nb6X7fMKCX2+U12hHSSsDoMfw0ClWfM
	 OHvYeDACYhRB9z8UjkAaUTe3lkBsudDwKDQw3Ltrh3LC0ODlZQva4M1aDIhjuNEyXsw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 965F11F000C4;
	Fri,  1 Jan 2027 06:58:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798786721;
	bh=23r1/WHzL2ZGW6QiDwFuGlvFBQ6nbBjZnGqLktjNSrk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Lyp/dcuREFKDA1BETGxMCv/ObGnoYjFkdVZnzNyZSIGCgNXnP0IIFPXGTGNjfI5Iy
	 1EkZUOtBFLFaLOBLmp/xqIxjzHyEvJh6LLJ1l3qoUBZWxDOuTiIRLJ3qqgwpOuZy47
	 DYm1KZeGKLnjGTND78YoaPVtOlak8OODwkzo9Vae9wkfIRoxVyOMPKdSA9oGjRsZXE
	 vY4XgQ/v0H6Yv/m+ae+/Bn7r9JtcqvsnEoMjFP2iwAp/GXpjakoVzLjwqW7j8csqxn
	 edVc3LyVl/5L/kyqhVo1fS7GEkf9XJwz5WZkkZuwrc39IA6G9syrQwesYv7aU9aL4T
	 tx/7UCj9Cgkqw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E6E2255001;
	Fri,  1 Jan 2027 06:58:39 +0000 (UTC)
From: Harpreet Saini via B4 Relay <devnull+sainiharpreet29.yahoo.com@kernel.org>
Subject: [PATCH v9 0/2] input: misc: Add PixArt PAJ7620 gesture sensor
Date: Fri, 01 Jan 2027 01:58:35 -0500
Message-Id: <20270101-paj7620-v9-0-9fa842085045@yahoo.com>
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
X-B4-Tracking: v=1; b=H4sIAJxON2sC/2XNQQ6DIBQE0KsY1qVBwA921Xs0XQhixaRixJIa4
 90LdqFpl5PMm1mQN6M1Hl2yBY0mWG9dH0N5ypBuq/5hsK1jRpRQyCkVeKg6AZRg0pSqqEERziW
 K7WE0jX1vS7f7N/uX6oyeEk+N1vrJjfN2FSD1/lcDYIILarTioBkofp2r1rmzdk+UVoM4unJ3I
 jrGQckaDFOS/Tp5cIzsTkbHyzonQuaKiebo1nX9AM0PxuMgAQAA
X-Change-ID: 20261227-paj7620-0f9b5d6b0448
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Harpreet Saini <sainiharpreet29@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798786719; l=5186;
 i=sainiharpreet29@yahoo.com; s=20260427; h=from:subject:message-id;
 bh=QR21apQtxplWbAG7dZoqIFYJYoU47d/0/3P937rNlEY=;
 b=sz79My/eNNo02eRAAuBRqJV5Ru7hD7F3oPyGKCw0UF4cOdJU2CCVV+sOnzYhXHBum56CIyf/K
 8lk2H45CGUABb0gpmTdQfH83W3BQPWfoTn8aPtQS9SIXzXtDlmTp0Jj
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

Changes in v9:
  - Removed spurious spi-peripheral-props.yaml reference and fixed
    property ordering and continuation indentation in pixart,paj7620.yaml
    (dropped Krzysztof Kozlowski's Reviewed-by tag due to binding update).
  - Fixed directional gesture bit mapping in paj7620_report_keys() to
    match the PAJ7620 register map (Right, Left, Up, Down) and protected
    keymap reads with idev->event_lock.
  - Switched wake-up polling to read_poll_timeout() so transient I2C
    NACKs during oscillator wake-up are retried cleanly.
  - Tracked active power state with a powered flag under idev->mutex to
    prevent unbalanced IRQ/regulator disables after a failed resume.
  - Powered off the sensor cleanly after probe() ID detection and on
    power-on register write failure, and checked regmap_read() errors
    when clearing latched gesture flags.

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
  - Link to v8: https://lore.kernel.org/all/20261230-paj7620-v8-0-49d10781b37f@yahoo.com/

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

 .../devicetree/bindings/input/pixart,paj7620.yaml  |  91 +++++
 .../devicetree/bindings/vendor-prefixes.yaml       |   2 +
 drivers/input/misc/Kconfig                         |  12 +
 drivers/input/misc/Makefile                        |   1 +
 drivers/input/misc/paj7620.c                       | 427 +++++++++++++++++++++
 5 files changed, 533 insertions(+)
---
base-commit: 295899b6fd1b6aac9399e15c3b5d8265c9282389
change-id: 20261227-paj7620-0f9b5d6b0448

Best regards,
--  
Harpreet Saini <sainiharpreet29@yahoo.com>


