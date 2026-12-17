Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797500559;
	b=rLVfRY5IOelbJQFv86WllRH3tAPgxjopMIZqikk/XlHJB1FfLIwNJQ7SJbLq9PG/DdNN
	 7cqIN14XMJ8g8rvaMtlByz19r1VVwiPiCqqvo0pf+OVVe91aRf8Oc1JBqFui9xu10qikr
	 mpDJMIyGEQJM6ODj8751/rLOonMxuJ3i4pEU0pXcy8iZGCxtFkkmKJ5q+EuIaEimkDjB1
	 40D+/XawZzy2a1eB6zjnbKtLas/FQI6hB3lc2OCkQ2GEHuIXmXfK3JpcaKd5uRuZbEohs
	 LsqcB9fTbZtS1hY+Jnl3+i0X5WPuNEtvj03ifh/gp0DB8Sdt3boeaBg+3arHhnOIyCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500559;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=hw6Rucz5nV0PkyiEfYkatlycKbzRwfE+YCLfvwG8cyo=;
	b=mlC650e9HMZ/TB68ZwZ9jIDLHW1yQSzUjdACitQ4Y1iC7xeJ6UKlql8lIAOHXykE8p9n
	 HHKDftXiQCh3jySWQRVQmuxMWppsEU2XfJCkSdq9R7mEkTeu1NSsZFNdrAqMYuGxWLK4n
	 bphHVBCedBf4q5VI4IjVEr0GnGL3TUfMg15FOpAvW96dKc0QrV5E8RUUTitB8al1FfXY9
	 ZyFBWsnO6RbZmvOIYLy2a+cYrhMbfALIko6TwvBe6x1dPutEWwGIA2uMsY7AeMpB9KStz
	 OAgraZRUQobEnCVyVjjye4IRcT47jkFjnRFcJMq8CiS35AzG1ZFMVIb49zsHJbXs9sA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rn9L5A5l;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 025D5606A31D
	for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 09:42:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rn9L5A5l
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797500558;
	b=jlectIDa0PNvCbBxCwLx9JMNUWsDMLjUYalALoJXqIBTYr4Um1JloXjG65w8yU+pGa9Y
	 pNLHxSI89gQbpt4Pss9+RYTgMXaU7tAllnhKqwZYU/MgEmLvAANM776mIWfp8zdwJitpI
	 NLbzT32DOSnLVq6jFZtgfnD5vmwhDxLJ8WJEbH9yw54/Jh6uXWTUxc5kP7rEjT/gRSfW3
	 0s0I9/oW9Pd3C6rFus7toq1RZY+JdrpQZjKMD4sZeGv3Jq0JHSWb1Gt5twDcWTFsPAiMF
	 miUehltmhirQwcMhp0qbIkbDHNEeK4QGZFQmmNUA99LnqQJkIN7RPA2KrQQQxxR1w+A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797500558;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=hw6Rucz5nV0PkyiEfYkatlycKbzRwfE+YCLfvwG8cyo=;
	b=aPdwo65uFsDRs4INDo+PWKx/S/8z6dpieBXl0WL00ksfVZF0iRzjIZZuo+RbOLrfAY0E
	 iquWz12dKNxO/l5YsSacrmarFDI+588+ESVrwN0A29dRPYo6Q5Wlw4oSjn/a8B104oC4c
	 bbCcArjbHukK3QcuWpzm5e8j/RKPB0BWZssVYj6VKPMtO3GOfvOxudLPYJaf83tInXxHw
	 pRbap+L+zynltgRw1q1byqc7dsAj+6VYb6j9YZDiRNCJJxHlf0NtJIeYKG+2MJBDopSrs
	 3VccGYD9NdUZWKeUMHHyS1e3t3oRd3nJI/Ayq5M1jV2rQ1mRI5fq7IZDDBWUQcnejqg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 045C11F00936;
	Thu, 17 Dec 2026 09:42:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797500558;
	bh=hw6Rucz5nV0PkyiEfYkatlycKbzRwfE+YCLfvwG8cyo=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Rn9L5A5l+zB55E0rMKycyYtOhumoXGzY971789RUlGCOfkZhHspzQx4tjmy337wzJ
	 NtLAqK597KbQ5hKQWflhkkJTv5f3RgOPyjsZZVUM1gwHCsTv6xg5Cdij4Aq5I2lJ9D
	 TD8Ye1craymdSTLmcOTyKpZ4PrLxK6HhQY880+iPADg2fLzKvB1abltsgjr+7fZNnH
	 SqBJILnyYtqV+q/cgZUHUvN6TLdJP3IFBlng4WwWOTp2sfzch/dPA4LLHTr03qbAF5
	 NhULQW1Em2h4EECWvAZMtatS9rveQ9wNZuseiSj3yA+C2rcqc/EMIwKKXUmm1QspVn
	 UwB8tsiyBEyhQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5874F54B55;
	Thu, 17 Dec 2026 09:42:37 +0000 (UTC)
From: Veltos-Core via B4 Relay <devnull+veltoscore.proton.me@kernel.org>
Subject: [PATCH v4 0/3] HID: hyperx: add HyperX Cloud Stinger Core Wireless
 + 7.1 support
Date: Thu, 17 Dec 2026 17:42:34 +0800
Message-Id: <20261217-hid-hyperx-stinger-v4-0-35f3fdac561e@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33NTQ6CMBQE4KuQrq3pa/mrK+9hXND2ITURSIsNh
 HB3C26IIS4nmflmJh6dRU8uyUwcButt18aQnhKim6p9ILUmZsIZz4EDp401tJl6dCP1g40FR0G
 koCSg1GlF4rB3WNtxQ2/3b/Zv9UQ9rNLaaKwfOjdtrwHW3t+DAJTRuqxkYRBlxspr77qha88vJ
 OtB4HsiOyR4JArQolDKADL5S4g9kR8SIhJK12WRIssrMHtiWZYPiXc4dkwBAAA=
X-Change-ID: 20261212-hid-hyperx-stinger-1341b91e9c4a
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Benjamin Blume <benjaminblume@posteo.de>
Cc: linux-input@vger.kernel.org, Veltos-Core <veltoscore@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797500556; l=4255;
 i=veltoscore@proton.me; s=20261208; h=from:subject:message-id;
 bh=J2HUBw54q2vLNOIO9YI4HM8AQgVPg0J01+BrWP3PXWs=;
 b=KJzzuecrycHaTNGOofyZR9GCSE7CwxsdAx7uhjobo5g1oYWVNzbA9+o/Vs5hUJGE6okEyaVwg
 6qD+cl60UoDBkrrAF08Ktsv09FUyBC70f9e7acwrPUa7RcP5957y1c6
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
Changes in v4:
- Clear stale miss_count and use retry_delay when connected without valid
  telemetry in out_resched:, and reset discovery_retries to 0 upon
  exhausting discovery retries so runtime autosuspend is never blocked.
- Track initial probe/resume discovery via discovery_pending, reject
  PMSG_IS_AUTO() while pending, clear discovery/retry counters on -ENODEV,
  and pick retry_delay when aborting autosuspend with !battery_valid.
- Request asynchronous runtime resume when 0x64 or 0x65 reports arrive
  after hyperx_suspend(PMSG_AUTO_SUSPEND) before hid_cease_io().
- Expire pre-sleep mute_pending reports across system sleep using
  ktime_get_boottime() instead of firing mute_work with delay 0 on wake.
- Link to v3: https://patch.msgid.link/20261216-hid-hyperx-stinger-v3-0-bcf874e06a1d@proton.me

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
 drivers/hid/hid-hyperx.c | 863 +++++++++++++++++++++++++++++++++++++++++++++--
 drivers/hid/hid-ids.h    |   3 +
 3 files changed, 839 insertions(+), 39 deletions(-)
---
base-commit: 563171caffa85d56de59fdf2141d41c1087df0a9
change-id: 20261212-hid-hyperx-stinger-1341b91e9c4a

Best regards,
--  
Veltos-Core <veltoscore@proton.me>


