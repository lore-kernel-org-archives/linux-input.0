Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797392764;
	b=VPr+1BSOxD8LImhSGANtQUTR3Z0tSNN7gP/S9qDFy0OQqH9AITaSAGLhLOkLrvfZ/FJ4
	 VRYtGWX7iMPJioq6EQDQ0KMBTy5pHis4e+w9ppQ5tz5B8vX6iuWZeU9X9+fYR2/sACBld
	 Ipr+a7D1biBWFtSp2ncj7Rtzg/yXmSKbYTr26NwRBkB5crUtjrq5Gqi/jcSjgI6jaCI69
	 skUO6tArpMqEuKKFXpbA2N5PFtoGo7KMP6R1yn+uYv+VVz1ZmMUx7U57SZLj2sKEPnxQ3
	 LfjYum+QKKvN+ebRuixe2BL6fY0dNKjD2aqJl/CkebVgkUMtOa7yPhmFq4TUaWxAAIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392764;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=v9SZ3Fidr+x479zt4cZhCXb08kdpLdwZoLvk74BDsaE=;
	b=4jLz99IJtc1LHK1guuHVBzxvxWOF7dSOm7pIt61WpzOJH5DgrVAqbxy4VLsLnqwOcu3v
	 +r2c8ZfYpOjHQ7qgCQOAkOMZR8S7FfAQeoxh8lDj0Q5Td5yl6MGS3m+u/mBew+TzFkkVb
	 Wx1pWGn0n+xfgO4U9Zd7qEGD0/9niCrUbKlQ8GFh7hik6OedL6wM+PkcW7Jn/NLYcQEN7
	 UrhSXQCk8x9kxf0tC+oKtutyowQtXZq5RToQWmVF1lmXNz6Y83NuqJ14p/tj0MSxozfnu
	 Z4iiIPYwz6iRvhz+LWQJxNM6vUM4dfXvhxYzIPaVeK1TPIqFiy9aZchuiysLUTt6NkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBFnhXev;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E61A606A31F
	for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 03:46:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBFnhXev
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797392764;
	b=UvwER0oFcKKfvAK6DTiWGAHMof6RGSsWd7i+7qtKgpX8pMwrVX+gjULp/UzNWdey6A0U
	 +CivZ7K3etOGQ4vVBzEKG6npgkFGUhI/NOM8Ja5UihNks7aT+sEcCdayuWJM7IdN9Myb2
	 3sfdkxSN4Tycqzk8jAw2TFUvT9Y9yojFy6IkhMbsLg1H/57rp1pVxzNaKurfJ0+e8kRbZ
	 Mbmy5mmlh/3Ds7SSzmF8FWrBRR/PSlCe4wQAksEGqHBHPghoGf45WUdQt76t6K2kzR7WA
	 siWCQ/uBLw07V3k1exgOTtL972+LmvW6RYO/d2P8SyLtUmbU/gMSJMnEqj3jpFCe6wg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797392764;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=v9SZ3Fidr+x479zt4cZhCXb08kdpLdwZoLvk74BDsaE=;
	b=Gc30rsUn7tXAw2OL7vPcfYd9MyeheSzhgHfzOZUXho71XmOtEbWI7Ve/0jlf/TESd6kY
	 D/1T5CuM8/PxbnmIzgJxrRWv3MZPb4+ajUnf+xl7F6OtHRna5P6aC8x6A2JvayKF7s/4Q
	 xL7PQzdoQDr3TI0tepxKow9UE6Jl/NdkBMUagjFpUr9qSobxj7HnZpGeVQhKsiuWb2qEj
	 JmTdOPcsM4pZ5TOeUlT8yNs9/8w9+XG1pbgjY9zdUAKX7edgaGEkZ8Qcd6ojYWRhBaB5Q
	 6z2xxT3vjqIWn1eHOsOFwwwTDDVq+fD3hv79adkJQ2WwSO33rQI0gAMllMCyvnzMU5g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 90B791F00936;
	Wed, 16 Dec 2026 03:46:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797392764;
	bh=v9SZ3Fidr+x479zt4cZhCXb08kdpLdwZoLvk74BDsaE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=oBFnhXevPtKdGuPox6HbGW/HWCA3qQlvQGySQ02djENIOp0PriI0QDbJrtBy0uK+Y
	 fs/+nHmz+u3QFFC/r8eLtpPh9uQKmjfLA0/KQaL1re+xbcFBe4toX22IWncW7L9QK/
	 7rd/5tB4+IVLVjn6CZdKeYewF5zrgaJ8nqW16IMoWTR7fqd7BerEshQ0tdFbUVueLx
	 YFJZqEsSwQrJFttqAf3U7yo6ypUq9btF8DerxCUGNghsuXoREA1OVsiM1OQmMIDHzl
	 2CxJ1Zz/PlzB5M9kmvx4YWYVGCuG+ySdBgWaO61I2bgkb440GsR6+pzOQeZ3S8SENC
	 Y/FXoNJiE6jpQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E93D3544BA;
	Wed, 16 Dec 2026 03:46:02 +0000 (UTC)
From: Veltos-Core via B4 Relay <devnull+veltoscore.proton.me@kernel.org>
Subject: [PATCH v3 0/3] HID: hyperx: add HyperX Cloud Stinger Core Wireless
 + 7.1 support
Date: Wed, 16 Dec 2026 11:46:01 +0800
Message-Id: <20261216-hid-hyperx-stinger-v3-0-bcf874e06a1d@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NQQ6CMBQFr0K6tqa/gFBX3sO4gPZrayIlbW0gh
 Lvb4oaFcTnJvHkL8egMenIuFuIwGm/skKA8FETqbnggNSox4YyfgAOn2iiq5xHdRH0wSXAUygp
 6AShk1ZE0HB3ezbRFr7cv+3f/RBlyKRva+GDdvL1GyN7fgwiU0XvbiUYhipq1l9HZYIfjC0k+i
 HyfqH8meEo0IMum7xUgE/vEuq4fxWDVpAkBAAA=
X-Change-ID: 20261212-hid-hyperx-stinger-1341b91e9c4a
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Benjamin Blume <benjaminblume@posteo.de>
Cc: linux-input@vger.kernel.org, Veltos-Core <veltoscore@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797392762; l=3429;
 i=veltoscore@proton.me; s=20261208; h=from:subject:message-id;
 bh=hL6Inm3jlH/IA/Guy8cdNfCD1S9+lCxCNl8lfH5nJ1c=;
 b=wzgf9URTqr5NZI8m1C3aIhyve6vx6mJkc++RfsRwJmSEKxD4j+2JSum6SuHbOg+aysrKhfj/0
 /iLzvJai5lfCS1iDkegFurUs+qxX39Lx/9P+YkJ6kLxfmMv6RqdY9Pb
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
Changes in v3:
- Keep drvdata->connected synchronized with drvdata->battery_valid when
  0x64 power reports arrive while drvdata->suspended is true, deferring
  wireless/power_supply notifications until resume (or autosuspend abort).
- Add bounded discovery retries on transient non-ENODEV errors while
  drvdata->connected is false during initial probe or post-resume polling.
- Close the hyperx_suspend() window during cancel_delayed_work_sync() by
  rechecking mute_pending/power_notify_pending under drvdata->lock,
  resetting miss_count/discovery_retries across suspend/resume, and
  returning -EBUSY on PMSG_IS_AUTO() during active retry/debounce.
- Treat 0 mV readings with non-full charge status as invalid telemetry
  instead of publishing 0% CRITICAL capacity alongside -ENODATA voltage.
- Link to v2: https://patch.msgid.link/20261215-hid-hyperx-stinger-v2-0-71c37bbd1e09@proton.me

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
 drivers/hid/hid-hyperx.c | 791 +++++++++++++++++++++++++++++++++++++++++++++--
 drivers/hid/hid-ids.h    |   3 +
 3 files changed, 767 insertions(+), 39 deletions(-)
---
base-commit: 563171caffa85d56de59fdf2141d41c1087df0a9
change-id: 20261212-hid-hyperx-stinger-1341b91e9c4a

Best regards,
--  
Veltos-Core <veltoscore@proton.me>


