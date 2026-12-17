Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527718;
	b=N2aQJhr48iWgEqvz8TE50YXRrHtTDFGhdrE03FgzEvEaLpIrrPtW+qXnm7iCmv1NEkrG
	 mib4z1Z75gnqxvVY/u+EtJW7CrWlB4e/acKx7c3aXdmJJV3pJHxwQrAYndCVR1lHuzCAm
	 pZSV7yI+1NpL9fXpELIFlzWAlzc0De2Nc3kQx2f78rQBUElJQXEU8zLhoC2zO9XfgOUey
	 sktKuLNTBviinkbDBVqQfh2Yltb1FsraC4Lcs4mqcnRRW6WK7t9hSFq45NGfpfXuN670L
	 nLb4MMb1kNN5hDIoTYeBDzHNm+82C+TtOkfPltqIRuHzOCX1wesKKJLYytB6sh6yScw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527718;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RULkSh/VjjXK2DVi/CpXdFtk6alSpDxE5TVfIPlyBsk=;
	b=sdCPmysSO3n+tT0NEBp0np2camnWbK4rTaBSdfdtBBsAOG1xbX3R0IOTYx88ZKPZel2k
	 DtxLnbTI3gTz9x7qBbFaPCrfbCkBmhnWJbp0mt5jqQjfUeWduBmRh6sfnD39r8tVjxjbI
	 5lRyXY96rq+Xpon456JlrZ4VHpHUGcYOV7gkWhr68RxtFf9j3BNC/+6vFOV9zbUW9LH/D
	 GkPbC++sBR8FsXC9uIWYNeCL7PomfjEmJZpbOopd4kBseiC5c3ISZ291Vj93oyRb/rpb6
	 Q4MZ7HNZcsREpPHI3DCZ069MjrIbMcuoLg2CjiL7b9VKyTwhR1JkPdChc3pMvKrzBBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XPD1xNrf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2ACA606A697;
	Thu, 17 Dec 2026 17:15:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XPD1xNrf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C3DD1F000D9;
	Thu, 17 Dec 2026 17:15:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797527718;
	bh=RULkSh/VjjXK2DVi/CpXdFtk6alSpDxE5TVfIPlyBsk=;
	h=From:To:Cc:Subject:Date;
	b=XPD1xNrfGiX5oFK93nK55qqhSPNlWDnyMQGWb5KlVjUn0HjHmaRJifjt7MQYNbwap
	 L1GzztXrSimMptX6KOtfZl9q9G9IuqgRF4cd2+ODXqgHUHObI3c2+T3si6VTg32o3s
	 3PkwHkbPkTAs3dAkkmhenHuND703+20Ux3PuUlo6kon/90uBmbLqH1hcTtMMRDQC4u
	 mgUUE/RSv9yHX1fLRadTiSpUL1UHVdu1h5zPBgenN0HbSm1WtxNa4XYL8N9qLRLbMs
	 S60EzgV96kQ7+N+w0rBLe1kyswhTT1xXKOU8CT3X4Fvyz8ce4p6MJ8PWrGJtpBJGSn
	 HdENCl2nm6EMQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	"Pierre-Loup A. Griffais" <pgriffais@valvesoftware.com>,
	Adam Buchbinder <adam.buchbinder@gmail.com>,
	Christoph Fritz <chf.fritz@googlemail.com>,
	Dan Murphy <dmurphy@ti.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Dominic Cerquetti <binary1230@yahoo.com>,
	Elliot Tester <elliotctester@gmail.com>,
	Franz Lehner <franz@caos.at>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Griffin Kroah-Hartman <griffin.kroah@fairphone.com>,
	Hans de Goede <hansg@kernel.org>,
	Ivan Hawkes <blackhawk@ivanhawkes.com>,
	Jan Kratochvil <honza@jikos.cz>,
	Jeff LaBundy <jeff@labundy.com>,
	linux-input@vger.kernel.org,
	Marko Friedemann <mfr@bmx-chemnitz.de>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Oliver Schwartz <Oliver.Schwartz@gmx.de>,
	Pavel Rojtberg <rojtberg@gmail.com>,
	Steven Toth <steve@toth.demon.co.uk>
Subject: [PATCH v3 0/5] Input: Fix work teardown, suspend, and SPI bounds bugs (batch 2)
Date: Thu, 17 Dec 2026 17:14:41 +0000
Message-ID: <20261217171512.3330867-1-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These issues were reported by Sashiko.

This v3 series reworks aw86927 unbind cleanup and drv2667 suspend/resume
work handling following static-analysis review, rebased onto latest
linux-next.

v2 => v3:
 - Rebase onto latest linux-next
 - aw86927 (patch 2): replace devm_work_autocancel() with a devres
   action registered before input_register_device() so play_work is
   cancelled and aw86927_stop() halts playback after ff-memless teardown
   while regmap and driver data are still valid
 - drv2667 (patch 4): track haptics->work_disabled so resume error paths
   keep work disabled without unbalancing later cycles, keep regulator
   enabled on failed standby write in suspend, clear DRV2667_GO on
   standby, and re-schedule work via READ_ONCE(haptics->magnitude)

v1 => v2:
 - Drop the two already-applied patches (v1 05/10 and 06/10), the two
   ADI driver patches superseded by Dmitry's rework, and the
   goodix_berlin_i2c NULL match_data check per Dmitry Torokhov
 - Trim goodix_berlin_spi (patch 5) to only validate max_size as
   requested by Dmitry Torokhov
 - Switch xpad (patch 1) from cancel_work_sync() to flush_work()
 - Rebase onto linux-next

Cc: "Pierre-Loup A. Griffais" <pgriffais@valvesoftware.com>
Cc: Adam Buchbinder <adam.buchbinder@gmail.com>
Cc: Christoph Fritz <chf.fritz@googlemail.com>
Cc: Dan Murphy <dmurphy@ti.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Dominic Cerquetti <binary1230@yahoo.com>
Cc: Elliot Tester <elliotctester@gmail.com>
Cc: Franz Lehner <franz@caos.at>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Griffin Kroah-Hartman <griffin.kroah@fairphone.com>
Cc: Hans de Goede <hansg@kernel.org>
Cc: Ivan Hawkes <blackhawk@ivanhawkes.com>
Cc: Jan Kratochvil <honza@jikos.cz>
Cc: Jeff LaBundy <jeff@labundy.com>
Cc: linux-input@vger.kernel.org
Cc: Marko Friedemann <mfr@bmx-chemnitz.de>
Cc: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Oliver Schwartz <Oliver.Schwartz@gmx.de>
Cc: Pavel Rojtberg <rojtberg@gmail.com>
Cc: Steven Toth <steve@toth.demon.co.uk>

Lee Jones (5):
  Input: xpad - flush presence work on xpad360w_start_input() failure
  Input: aw86927 - cancel play work and stop playback on unbind
  Input: drv2665 - disable haptics work across suspend and resume
  Input: drv2667 - disable haptics work across suspend and resume
  Input: goodix_berlin_spi - validate SPI max transfer size

 drivers/input/joystick/xpad.c                 |  6 ++-
 drivers/input/misc/aw86927.c                  | 14 ++++++
 drivers/input/misc/drv2665.c                  | 15 ++++--
 drivers/input/misc/drv2667.c                  | 47 +++++++++++++++----
 drivers/input/touchscreen/goodix_berlin_spi.c |  3 ++
 5 files changed, 71 insertions(+), 14 deletions(-)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

