Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797337193;
	b=Yiqb37cxvS6YwVjtjGV9Kd3t97dxswGRqCFBhmhcPMTRdV/KWdokTvQRUQD+5LDyF5ed
	 ew84lZ+dUln9BgX+1rB8VJ26wHwbklbjToqbFP/nCyuvBVVF47EYWoSfDFmmeSXS3Pz0z
	 4IbLuxF8cagx5o2DdtE/v7S6dKL4IrJDFj74+1E9JWlErahvRrBmYFOH4P/AGGr8WmOeZ
	 L3xuDBJLEoqR4YxNwGyN4SPuAvxWg8w69MfW27Tk8M0ss8k6nr4XuJkVccnNjCp0f1i38
	 zOCv+aYqeJFJtPsOm6YXgbo0QPH5CadgHR8GCQz8s6ke0BikhXHATh/kJhwtTZ/kiAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337193;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=TQoLl/wVFZ9Z7ixuVpd6O78D8gG07p1KiWwyQ+u8q7Q=;
	b=jzBEXnukpUwTHnGBP8/2JzCQh6Z2aQToSUnjqixJs+gi/gFYYSOYRQiz2cpBofoOLv2/
	 ltgYON7ituZ6/f2mksbLilpfi86N6OwyFxLkK1QcmRgdlTViHO9Il+dQN+dEsFItCojOw
	 2/LTo7wIF6gDLe77OdXcg37H72aNsFmoEeSQ8fqzxWvOTZXTbPWNZJYdR1yK9sbb+Ej+d
	 K9uyYXpkFKk+zUy8Z9elwQHOMqPpVBCfUqHjyX1a1A1/ANeByPfFZnzA5odI9iB6MPOI1
	 7v0QinUNMaAKicI1zXGOXK3rrkG+yVE68uSlinu03QH7ea2EyYwKihL+kpEQV11pw8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PXqmUSn/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A0B606A31D
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 12:19:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PXqmUSn/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797337193;
	b=Em0chyINyCqIdvbwpTpVhzpTPi+Qewx09FMEjKg+9E6XjvW3IdJGk5qUGTdrtXLwudZX
	 iuvJmvwxqhaTKkrvKFlM21/2gPgoJoA9Nn0JVVpxS8mBBWMkNGlrMtFETP7+Eib8gkGrF
	 61XdXspLQWuSavu8Dhqeo07FfUxDrCovKBVD7QfAF7Falpjuvoq+51eKrs2VM6oR1W2bR
	 AmtKrTdSPxl8IT2HA1qugI1cWesKPxjKHNR4Jeh71EqkN1hZrqoiac0QP2K6N0+Wp9O5C
	 ZB/dmYOl5smBwnN1WjnTWE+iOarX1VGJIRssLxlBgmjJCukr2WkTe5nbyNwOrqiVnXw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797337193;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=TQoLl/wVFZ9Z7ixuVpd6O78D8gG07p1KiWwyQ+u8q7Q=;
	b=cSWMZd0DV8S+YBYiCWtVgscIoPZBmYTEF1LkAtEg+kDxkn8TdH9h7ODoKjNBJjSH+/1U
	 SPiow3GmWnb2Otn8Mzk1/hLWxlwwtdB8hg0DcBHnFQIp0VhGdj0dgT/bE61PgisYpq9Vz
	 5SEq3hio4Kq2jv796J/mpr8VcV5No04uh3YrhBbfaG6JZqr/YM2ghQO5bdF/PPzUwBB+c
	 suonF1ggvgRd+7Cg5vNLdTK/jeE3e4w8FudU0vsuHCDHhOkmlq/ZmV1aCPxFlv6jF4jmK
	 FjH3qlIbsg920SH/P47DMXy03a3/tMpbODQ/oX01hNg9Si2h5cYAIoE8qsEvukud5xg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B54D91F00936;
	Tue, 15 Dec 2026 12:19:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797337193;
	bh=TQoLl/wVFZ9Z7ixuVpd6O78D8gG07p1KiWwyQ+u8q7Q=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=PXqmUSn/JRe2xazkeqOnHgippIj6rxMTIb+ZoqcPdlItYg/gX7W8SlE14S+j6//91
	 8lBpeP3liIH7HtUjEU7T6Z9Eej9bdJwHN88rZc6CvWuVcL2uF1x1TqyZCGaXlxL5w+
	 HjApN+vJDKlWF2wurm2rRQL+3kJsytalNlCFY0R1JUrrweW288D2oBYd9tbXwnzKtN
	 0krbhaa2gPNwmCEIox6IgWuOeFsuODqxDBbiJvdcU46+ieuv63EgXU1YAU0ALzQcUT
	 WHY/7aRZq/bCNdoMpl3FH0iUaUiOVIJDhif3dlLHfx9ggFxwLI6BmryQbCsFjbrPR1
	 Q/1MGVCm2C0Cw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 16C3D540EB;
	Tue, 15 Dec 2026 12:19:52 +0000 (UTC)
From: Veltos-Core via B4 Relay <devnull+veltoscore.proton.me@kernel.org>
Subject: [PATCH v2 0/3] HID: hyperx: add HyperX Cloud Stinger Core Wireless
 + 7.1 support
Date: Tue, 15 Dec 2026 20:19:49 +0800
Message-Id: <20261215-hid-hyperx-stinger-v2-0-71c37bbd1e09@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32Nyw6CMBBFf4V07RimolJX/odhwWOwYyIl00ogp
 P9uwb3Lk5x77qo8CZNXt2xVQhN7dkMCfchUa+vhScBdYqVzfUGNGix3YJeRZAYfOAkCeCqwMUi
 mLWqVhqNQz/MefVQ/9p/mRW3YSpth2Qcny/464eb9PZgQcujL2lw7InPOy/soLrjh+CZVxRi/F
 p1iJcYAAAA=
X-Change-ID: 20261212-hid-hyperx-stinger-1341b91e9c4a
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Benjamin Blume <benjaminblume@posteo.de>
Cc: linux-input@vger.kernel.org, Veltos-Core <veltoscore@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797337191; l=2521;
 i=veltoscore@proton.me; s=20261208; h=from:subject:message-id;
 bh=x0z7vUOUd/Zt/QdmMsN6lr/+pAQGMEBN3/icu1nPkSM=;
 b=qhLfCA1dGgccEdCu/uzMbYU048Z2i6HCPwb4+U/7C/Go6kaZcH4jslZOmpdJIz44PYam5Vcws
 tfMLehz1yuxDJRZh/aiktpt52m6EfQpkGDFlkJQ5cXaXmcuUUHUvYKM
X-Developer-Key: i=veltoscore@proton.me; a=ed25519;
 pk=eVwJgZqZkdElt45bqpJ//w9AtRhTrkiLwaeIzeV08QM=
X-Endpoint-Received: by B4 Relay for veltoscore@proton.me/20261208 with
 auth_id=1796
X-Original-From: Veltos-Core <veltoscore@proton.me>
Reply-To: veltoscore@proton.me

This series adds support for the Kingston HyperX Cloud Stinger Core
Wireless + 7.1 headset (0951:170b) to hid-hyperx.

Patch 1/3 prepares hid-hyperx for multiple device types by factoring out
the shared KEY_MICMUTE emission helper and adding device-type dispatch
with no functional change for the existing QuadCast 2 microphone.

Patch 2/3 adds basic support for 0951:170b: vendor flip-to-mute reports
(Report ID 0x65, bit 2) mapped to KEY_MICMUTE, asynchronous wireless
link reports (Report ID 0x64) wired to usb_set_wireless_status(), and
filtering for firmware power-off mute and power-on Consumer Control
glitches.

Patch 3/3 adds POWER_SUPPLY_TYPE_BATTERY reporting via Report ID 0xff
feature polling while the headset is connected, along with CONFIG_PM
suspend/resume support.

Tested on live 0951:170b hardware (Linux 7.3, x86_64): verified sysfs
power_supply reporting (capacity, voltage_now, online/offline
transitions), UPower integration, and PipeWire KEY_MICMUTE toggling.

Signed-off-by: Veltos-Core <veltoscore@proton.me>
---
Changes in v2:
- Cancel mute_work and validate a jiffies deadline in
  hyperx_stinger_mute_work() so stale workers cannot emit KEY_MICMUTE
  without deferral after unmute or power-off.
- Initialize USB wireless_status only after hid_hw_open() succeeds in
  hyperx_probe().
- Add a power_gen counter, cancel battery_work on power-off, and check
  removed/suspended before GET_REPORT and notifications so in-flight
  battery polls cannot overwrite concurrent power or PM transitions.
- Clear and cancel pending mute work on poll-detected disconnect.
- Preserve flip-to-mute reports arriving between hid_restart_io() and
  resume(), and return -EBUSY on runtime autosuspend while a mute
  debounce is pending.
- Link to v1: https://patch.msgid.link/20261212-hid-hyperx-stinger-v1-0-f8a97dee9508@proton.me

---
Veltos-Core (3):
      HID: hyperx: prepare driver for additional HyperX audio devices
      HID: hyperx: add HyperX Cloud Stinger Core Wireless + 7.1 mute and link status
      HID: hyperx: add battery reporting for Cloud Stinger Core Wireless + 7.1

 drivers/hid/Kconfig      |  12 +-
 drivers/hid/hid-hyperx.c | 727 ++++++++++++++++++++++++++++++++++++++++++++---
 drivers/hid/hid-ids.h    |   3 +
 3 files changed, 703 insertions(+), 39 deletions(-)
---
base-commit: 563171caffa85d56de59fdf2141d41c1087df0a9
change-id: 20261212-hid-hyperx-stinger-1341b91e9c4a

Best regards,
--  
Veltos-Core <veltoscore@proton.me>


