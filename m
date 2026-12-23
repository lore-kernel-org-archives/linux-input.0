Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039386;
	b=SzNt1e6WvSy3ZgVISTZLNQZmOXAuwWMbqxCMaHfwuannwZX7olV0ylDc5GrwEMZbgEmi
	 V5JC4g2jmX+iv/mFPs3QIwLFWiiEFCUCqggP/Syv/pHbe3mqqH5q+a1aTqlEtGnex+o+l
	 KEFFTn1pZX77dNCiAO5EwuFgGxGQCcHG30nkZ6wWwaleIHLWUGBIN7wkkumz+tI4l9OJ1
	 YinwOve9X2SSg+tEkIgnncIHkGQOWvZh19WVkd4IwppPydxqG6LjRtckbTGHX6hyw3GEO
	 ryoE2WimHTiMdgiF/TGwx74VIC8roBCpdNww62bgzRWLxUkACVr3kVVar+PEb4PRRRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039386;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Ia7QOVEHt4ZWTO71Bi5enNsXR5cH5aReGIANvtPiVZw=;
	b=ndDI4c50Y7hzln8JgQgvuW+BxnBbseyC5DT3KdbrgJi/vNAu1/PsWti/ZRXEaPG0Vg3H
	 f6q8kVod64l9V+kRuFBsifwxvGjDY0/XtNdBrM2kOqMBktCNV2hxqiOyqwu49hmePF5lm
	 pSvIwXZPwFgmbiBBsylxIL18nKp+9nZi8zrxiY3njnQ5aIsx0lBjGqbdbPle7ae12Tswl
	 yuygBXGtsHKpQaIHEGSs6JmJN1JnkV5kYx/FLywklhBXOmKeLloP53Ed8wVT4N36EYEsp
	 V+jRZT+ZENrvSFqil+rRn3czNHc4vAifEHjJUXJ0c/bZBZ7B/3xAaIph6pMFv1E7iLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NMuJ8F3S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F179E606A31A;
	Wed, 23 Dec 2026 15:23:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NMuJ8F3S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6209B1F000D9;
	Wed, 23 Dec 2026 15:23:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798039385;
	bh=Ia7QOVEHt4ZWTO71Bi5enNsXR5cH5aReGIANvtPiVZw=;
	h=From:To:Cc:Subject:Date;
	b=NMuJ8F3SRpeIvdIHr7R16OFmCnuvBH2k3U0lrLd2nN93vQX15Gxo1mAihRj6etERb
	 10lzRcQI66dPjcIHs+ATphwPKYicv3PsBx+ffT33MBzi7aHvnlSLBghGobwZ04b9hb
	 ilB7+sVs4Rr4aqIa2N4YC1tGY71PvgA4wX/Sv/imBQY2zBD+ooVP06XOzgV2bUBHsK
	 P1TbfPnZwAsIlU/K+02FjXkR7Gvp6Fs6op5Lfgz+NIgucNmmJcbO1YNWG88/bqI4mC
	 xLLLmR+2TPvhHyvq9qG8409FUqNlCHXy7rxMQ3fWgs43HaCL6qC5P2ANzlr5FtSX0q
	 qUwABH8UvGdgg==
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
Subject: [PATCH v4 0/5] Input: Fix work teardown, suspend, and SPI bounds bugs (batch 2)
Date: Wed, 23 Dec 2026 15:22:27 +0000
Message-ID: <20261223152259.2165114-1-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

This series fixes five remaining bugs across xpad, aw86927, drv2665,
drv2667, and goodix_berlin_spi covering workqueue teardown, suspend and
resume regulator/work synchronisation, and SPI transfer size bounds.

v3 => v4:
 - Rebase onto latest linux-next
 - drv2665 (patch 3): track haptics->suspended and haptics->work_disabled
   under input_dev->mutex, leave the regulator enabled on failed standby
   write, keep work disabled on failed resume, and skip standby I2C in
   drv2665_close() when already suspended
 - drv2667 (patch 4): track haptics->suspended alongside
   haptics->work_disabled so standby/regulator state stays balanced
   across failed resume, close-while-suspended, and subsequent suspend
   cycles, clear DRV2667_GO and enter standby even when inhibited, and
   reschedule work on suspend rollback only when the input device is
   enabled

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

 drivers/input/joystick/xpad.c                 |  6 +-
 drivers/input/misc/aw86927.c                  | 14 ++++
 drivers/input/misc/drv2665.c                  | 44 ++++++++--
 drivers/input/misc/drv2667.c                  | 83 ++++++++++++++-----
 drivers/input/touchscreen/goodix_berlin_spi.c |  3 +
 5 files changed, 118 insertions(+), 32 deletions(-)

-- 
2.98.0.rc2.307.g244b56dba8-goog

