Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796647164;
	b=QHFsj1lUpin0Q0CSd4kqysc0zzXdJ3qBH9j10Fj/L+eiwMV9I5+hpA+PmlhoSbVf9XbB
	 4pk8vKYImY15QvWec0mh7n6G9C0w9GzMWVJhLn05KNZNuw/ZinVovi/gKWi2vETZG4PD5
	 7KU151teYLa7exjDfXp6D3+MyT+Ed/BvtIJaboV4g9CIZjWSqvOcOCMBEyFgESyNTafzT
	 AunIyhpswfoq2bLtvNtITTMLpTWOBlN9otVnD5QGCCP9WKO/moC88GzKzJD7SEZLXr8au
	 BnY+wTF7/wKiu2JKuiR5X67OlMQXvcwc37dArR6sycFerjji+ylXy/UtxrOwcFoV8Cg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647164;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=dqgOoiepG2ggpWBWVoDEx44yZNg4WmLYbkXzOWGG+UI=;
	b=Rq0Dq6JzSSusQ7wbkPe1ClqBR2eTeLRetPZusp8TPNt1N/BcqWsa/f1U+eEvhF9s50Wq
	 XbgHjn7JbcUz/y32fgj7585tK9XZdJlDyuHLp8bPr6+jVRhFPfV5hh6XpXGsfsB1fNnf4
	 SB+71irCXNDaKyRMtyK0DCEEXrIVM3H+5ii5oloHi3sAsd150xIONLx9OmFYTJ4fWB0tg
	 alrGZCyYUi7SjF/TnBEJayRZ7ijyFR/Zw8yNJRjr6EOaT+NmwXjJoWlwcnDOPGERj0Mrd
	 U3xO+ALc1S+XOciClxrVhutF1Hhurox19BuRnrxS/e3uy8t69gEvlcHd1m4QB08QHvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AgNtppa0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7930A606A31D;
	Mon,  7 Dec 2026 12:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AgNtppa0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796647164;
	b=d1GBce3Cvbr0k47dwZ8O8l+MHcEZ5BN0L8+cztewYmHZhmswX3c1dA7lp6TGaHfTcCNw
	 OAP/9sbzA7xn/vBY0Op7tRrE5gVHH/N72ZQVB15h9PieL0ilpZThqqk11LfyNqRcGqoLD
	 w54/0nVStxo6hOeUZ/izoA46sL1N8qjh0vZjVXa23xZ01dFKvpnPtTAec4HeFc2+w2d9w
	 Cg3D2e5guvP+A+Cj+pLnEuSxXthdkcBntOhR8jo3Zz6Exc4ISZitpIuyJjA474c5CfOLu
	 gFT+NHeDlVx93rlUrKLLPB39nXfZepbPNHpBe0un0mmdo2WqnqUu5+Ypjf+2aUMXiOg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796647164;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=dqgOoiepG2ggpWBWVoDEx44yZNg4WmLYbkXzOWGG+UI=;
	b=yqZEJ4I/2CrHsCewCcERVx6oGw+P22aGgyVYuPhiAK5MJU2gzAPzwNx/Jde3AWYrORRa
	 HM4fVr+jadBnIDMO/zS1zz3oLKGTGsYi7UNdWTdJZsPEoeZ2l1L/uZlNQQAu+hKINOdN4
	 VTIwwvFL53QbnwIF4hT8FW5amNIIBQgsbIE+95+/GduTN8TVyTw+/qCJCnJa8r2AjGQvx
	 Ac6wyeKBTZySt/JFL2Zz/bYi5ZzSAjDsdmMe2qsysE8qCZyMjLecUVGM+d/MDd1/Idf83
	 D8ZR3VX6PPcJ1Bqq8gPXxCQjrWqdPTBRoOHA4A1JITJPXHF30UNKaMZpI+j4VXl2L+Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AFE501F00936;
	Mon,  7 Dec 2026 12:39:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796647164;
	bh=dqgOoiepG2ggpWBWVoDEx44yZNg4WmLYbkXzOWGG+UI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=AgNtppa0M//1ksXbv2aYIlN3NHZZgvthyedujHzpTN661W0X8jYTLzLZNNTpr8D1+
	 kiG+utF0jHQ81bte/Hz/RZRagNC2O4CJqP6aZWZn8wsN5h7EPHyV765Bm7Gky1BKAy
	 +vL9PNMqIBE/U5zpgefNH3Ttraoo+I71uqjV/kCASWpMbuWBcPvoxhsc7nUn1zLQSy
	 DklPQFhFoO51A//S1rnQ00QtcdlHAKK0HNmynONZ1d+maDH0krIJUppOa/3bXrXIRA
	 IPctrUdWKMMgCHWJeYKva5zeB0Zk8R+diMrtbTSZCE3dO/yjrbCbu6F5i4jCdMoiDr
	 U0FzCAj+C3AGg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3C12C50CC7;
	Mon,  7 Dec 2026 12:39:23 +0000 (UTC)
From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9_via_B4_Relay?= <devnull+r4nd3l8888.gmail.com@kernel.org>
Subject: [PATCH v8 00/10] Add the remaining AXP192 PMIC support
Date: Mon, 07 Dec 2026 13:39:20 +0100
Message-Id: <20261207-axp192-v8-0-26fc6a4890b4@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAPioFmsC/2WNQQ6CMBBFr0JmbU0ZYguuvIdhUdsBxgglLTYYw
 t0FXLp8yfvvLxApMEW4ZgsEShzZDxuUpwxsZ4aWBLuNASWqHKUSZh7zCoVTCquSXFNQBZs8Bmp
 4PkL3+sfx/XiSnfb1bnQcJx8+x1PSu/cXTVpIIVHKxmrtzKW4tb3h19n6Hup1Xb9SUtU0rgAAA
 A==
X-Change-ID: 20261206-axp192-d66298edf3e9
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
 Andy Shevchenko <andriy.shevchenko@intel.com>, 
 =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?= <r4nd3l8888@gmail.com>, 
 Andy Shevchenko <andy.shevchenko@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796647162; l=4035;
 i=r4nd3l8888@gmail.com; s=20261206; h=from:subject:message-id;
 bh=WvSR3phQ0AMMz/9d8GPqE5wpXkKuY8gD6Kf3cibpLEc=;
 b=XiFiIn4v+dOJgV0rJhChCATb0xhM7gDeKndEgmPx+BQFBecnKFgXnQDYqX2KXVGONzGi326BE
 /LsnmC6zYZkBdSZXYZcl4bREym5YdAfI2igfFvDgF6fc5frn/7vupTh
X-Developer-Key: i=r4nd3l8888@gmail.com; a=ed25519;
 pk=o0eaP3d+Tu4uOuWOIB+3z9PU2PVp44IJx39jgd4q4F4=
X-Endpoint-Received: by B4 Relay for r4nd3l8888@gmail.com/20261206 with
 auth_id=1775
X-Original-From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?= <r4nd3l8888@gmail.com>
Reply-To: r4nd3l8888@gmail.com

This picks up Aidan MacDonald's AXP192 series [1]. The MFD core, ADC and
USB power supply parts were merged back then, but the regulator, battery
and binding patches were not, and Aidan has said he no longer works on
it [2]. I'm resending them, rebased on next-20261201, and adding a
capacity estimate and power key support on top.

TODO-BEFORE-SEND: retest v8 on the tablet, then delete this line.

Tested on next-20261201 on a Denver TAQ-10162 tablet (RK3126 + AXP192):
all regulators come up at their DT voltages, the battery, USB power
supply and power key work, and with a simple-battery OCV table in the
board DT the capacity tracks the battery voltage, so UPower no longer
shuts the tablet down at what it took for 0%.

I used an AI coding assistant (Claude) to rebase the series, draft the
new patches and commit messages, and run the hardware tests; I have
reviewed and tested every patch myself.

Changes since v6:
- dt-bindings and regulator patches: rebased only, tags kept.
- axp20x_battery patches: the driver has gained per-variant descriptors
  and callbacks (AXP717 support) since v6, so these were reworked to
  fit; review tags dropped for that reason.
- New: capacity estimate from the monitored battery's OCV table, since
  the AXP192 has no fuel gauge.
- New: axp20x-pek and mfd patches for the AXP192 power key, which only
  has short/long press interrupts and no edge interrupts.

[1] https://lore.kernel.org/all/20221016234335.904212-1-aidanmacdonald.0x0@gmail.com/
[2] https://lkml.iu.edu/hypermail/linux/kernel/2501.0/00419.html

---
Changes in v8:
- Drop the IIO ADC binding patch, Jonathan applied it.
- New patch 1: MICROVOLT_PER_MILLIVOLT in units.h (Andy).
- New patch 3: describe the AXP192 dcdc-freq range, ldoin-supply and
  drive-vbus-en in the MFD binding, which AXP192 boards failed against.
- regulator: LDO_IO0 starts at 1800 mV, 700 mV overflowed its 4-bit
  field.
- ccc table: reject currents above the last table entry.
- status without fuel gauge: move it into a helper with its own
  variables, report NOT_CHARGING when charging is disabled and UNKNOWN
  without a battery, use MICROVOLT_PER_MILLIVOLT (Andy); set has_fg on
  the AXP717.
- OCV capacity: use the battery info the power supply core keeps instead
  of a private copy, which also closes a race with probe; read the
  current only when the internal resistance is known; use MICRO (Andy);
  reuse the AXP20x property list.
- axp20x-pek: AXP192 power-on times are 128/512/1000/2000 ms, add its
  own table.
- New address for me, v7 came from matemolnar88@gmail.com.
- Link to v7: https://patch.msgid.link/20261206-axp192-v7-0-0200fc77da53@gmail.com

---
Aidan MacDonald (5):
      dt-bindings: power: axp20x-battery: Add AXP192 compatible
      regulator: axp20x: Add support for AXP192
      power: axp20x_battery: Add constant charge current table
      power: axp20x_battery: Support battery status without fuel gauge
      power: axp20x_battery: Add support for AXP192

Molnár Máté (5):
      units: Add MICROVOLT_PER_MILLIVOLT
      dt-bindings: mfd: x-powers,axp152: Describe AXP192 regulator properties
      power: axp20x_battery: Estimate AXP192 capacity from the OCV table
      Input: axp20x-pek: Add AXP192 support
      mfd: axp20x: Add the AXP192 power key cell

 .../devicetree/bindings/mfd/x-powers,axp152.yaml   |  35 +++-
 .../x-powers,axp20x-battery-power-supply.yaml      |   1 +
 drivers/input/misc/axp20x-pek.c                    |  36 +++-
 drivers/mfd/axp20x.c                               |  10 ++
 drivers/power/supply/axp20x_battery.c              | 196 +++++++++++++++++++--
 drivers/regulator/axp20x-regulator.c               | 100 ++++++++++-
 include/linux/units.h                              |   2 +
 7 files changed, 355 insertions(+), 25 deletions(-)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261206-axp192-d66298edf3e9

Best regards,
--  
Molnár Máté <r4nd3l8888@gmail.com>


