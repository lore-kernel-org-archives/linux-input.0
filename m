Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797693348;
	b=LmotSqui28oSTaol+x0D8E6sc2SS+VBoVxda7bfNwZXJtSHBHrJxA5+hDU76XYE11+Wc
	 zlG7Gfq8DWuopBLF/wdmVZjVJGqyK9gRLvqiQGByP8AfZule2RI2SPsdo/UAzyaKH/5t5
	 EPSHS3A8vPsVDH2qKMFuUZ1XN/hFBbNJ01uopdo5m6CcW8QV2ug5EjIxl+bjTpqLqZP7S
	 w8AkwFhCiUnXysZJiIUnazNahwjVb9nzTOPGpyaO5fn+cCmD8wADP7Iatd2s1bEcUYigM
	 4H8IYWZEUzczZxhQS+eyFMLD9/Vz4MbGbNkRyx21ps7HFT7T1i3D6bGDk0vyGVVW2Jg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693348;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ZBmR07MoSdjUEt+/bUZDf0hTe4z4rvrAwHLHfzxq5WQ=;
	b=wVesx/ssxyzGR/3PG1LKOZ2LuGJTwF+YtSJQGUiZUpefsLgizut19gMgyMmtBtXpqltI
	 VnFzDFdxhxVvpupWmAliOVJ6Xasho/k2U50c6eSz/qHhSeR8G2fmGg9EYgv0cMvBs1sDx
	 Gqk3JLIlr7vCVgWR92k1z6dCvYbE7jP6JyJYqQ/609oVLPZSk/Liw955zJgLU3rtLsFyf
	 OPXWNqFQwJ6u2reSWg4VFcUB02QSHcoNpvCJjEpg3BP8XUcIDY5tS5BUN53XmBKKZ5VkL
	 8lb2KhTepNJeI2tw2QBrRcpRDx0ilPN1tVYejcLP9ZI97Y3MFW7Cb1DbytepdJfce7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IaRSHWrJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C890A606A32F
	for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 15:15:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IaRSHWrJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797693348;
	b=NOg/thKOycLDkKJaknFCrLOzdPm8c8n6zKnV8+CnHo4piRldGA+HtRpLbqfm+sGm4cx1
	 XpcOworwXkMTO+ni6GzhhLT5B4ifTLrL53Ng18PRow9tN5DnwHIwjt4cUJC6SG9HpZYFz
	 p6Z0VBZSk7xIFD6mcLrmCNjGaQHkNL6DftlVO3MaI7B/QWD9f+3+ErGEjOvyf1We8UITP
	 /3tsHkmzNCCtJ37NElyNKozw1wZUuz0aj0bP2olCb7kd6TNtwWxbhL7KKyi2+aVKBjfWN
	 8y5Q+22f3e76eOlqKd0c1yAshEDP3biWjWfuMqaPoY3prNdRSJAggIn8f8OySEyqZAw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797693348;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ZBmR07MoSdjUEt+/bUZDf0hTe4z4rvrAwHLHfzxq5WQ=;
	b=i7JjL59W5jE+A4MgCmyECNVCUXAfqvk7017DU+BfFVOREF9t6urbyjeqgGBHTzRYNHnx
	 vQPsk0JPqRdsMBX5YfKS0G+TzORqE7K9klqXvPfRm9T1Gm+zpe7WZ7jPjP/RYOsyPma3b
	 nxXq1ZgOp67nSufHP+BCk7BKWEe8DBdKM3a5tKX1TGQHl6ZuFgYSyNrSR8ghM56g3mIZ1
	 orK02NpA1P9ELsepxFTheppmQ6gexTY7FD/uExBgR2W7IjRMBLiVAmAXm4ukNiNIlCxt9
	 1tU2gVsXMJfNF/OaKISQ0v8HLsqHwFJdZhSLn5Z54uoBUkb99JaLIRNUjL+xmaCquVg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DC7BB1F000DA;
	Sat, 19 Dec 2026 15:15:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797693348;
	bh=ZBmR07MoSdjUEt+/bUZDf0hTe4z4rvrAwHLHfzxq5WQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=IaRSHWrJATcNQw7hq4jX6rbMMUVRxtG0sdP37N1G83Dup06LlEEgpx1cqyYNPZmrd
	 jo4ZyGrypF6jnpdIc4FLq5WCRAe+NV0Ivr5swFVaMfXB3wnvrmoyBgUJZO512GRrqG
	 8IAAU0RpiqgtBI8wkOa2Of374QayXaThh4iLjD+gNUvCOxuJQYR7grYqRTTzAWW14r
	 9Ticw4fZ6ejVfVhnxj7BDFEmj328QhXZH1fD+U7c3uao/lXLUDbayaUFRRE1fZ1ykm
	 kBx8ztcsjp6uVMH//B3hKz00tSI4YTqL/SPklkssklfFMAINII3x2xdzBCjWe8il1O
	 BGiBqcq/Qf76g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3CAFA558FE;
	Sat, 19 Dec 2026 15:15:47 +0000 (UTC)
From: Veltos-Core via B4 Relay <devnull+veltoscore.proton.me@kernel.org>
Subject: [PATCH v5 0/3] HID: hyperx: add HyperX Cloud Stinger Core Wireless
 + 7.1 support
Date: Sat, 19 Dec 2026 23:15:45 +0800
Message-Id: <20261219-hid-hyperx-stinger-v5-0-efea142cfcd5@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33Ny2rDMBQE0F8JWkdBVw/Lyqr/EbLQ46pWIbaRX
 JMQ/O+V040JJsuBmTNPUjAnLOR8eJKMcypp6GtQxwPxne2/kaZQM+GMN8CB0y4F2j1GzHdaplQ
 LmYKQ4Ayg8dKSOhwzxnR/oZfrfy6/7gf9tEpro0tlGvLj9TrD2vt4MANlNLbW6IBoFGu/xjxMQ
 3+6IVkPZr4l1C7BK6HBC+1cAGTmnRBbotklRCWcj62WyBoL4Z2QW0LvErISQkURg/WqAdwSy7L
 8ATPDfySPAQAA
X-Change-ID: 20261212-hid-hyperx-stinger-1341b91e9c4a
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Benjamin Blume <benjaminblume@posteo.de>
Cc: linux-input@vger.kernel.org, Veltos-Core <veltoscore@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797693346; l=5145;
 i=veltoscore@proton.me; s=20261208; h=from:subject:message-id;
 bh=8EL+tN1hTBXG6aVSXL+6hT85w6xYs9lMDcqQLST7bGY=;
 b=IB7qDfHDebqhya0Inm14qKLVpbeqAAFkPXdLpI2/K2bLDNPXwCBHD6ycFk15NFpWbilVWud2K
 fbkKfMdCAxkCW4Gj9fTfWtUh2GgiVUTM7n7LIX35ZNCdnRi9vUIEqIC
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
Changes in v5:
- Extract hyperx_stinger_resched_locked() and share it between valid
  zero-voltage replies and out_resched: so repeated 0 mV non-FULL
  responses keep discovery_pending set during bounded 2s retries and
  back off to poll_delay (60s) once HYPERX_STINGER_DISCOVERY_TRIES is
  exhausted.
- Keep discovery_pending set when POWER_ON arrives while battery is
  registered without valid telemetry yet, and recheck discovery_pending
  on the post-cancel hyperx_suspend() -EBUSY rollback path so runtime
  autosuspend cannot drop unvalidated battery polls.
- Only expire mute_pending via boottime timestamps after a real suspend
  in hyperx_resume(); on -EBUSY rollback in hyperx_suspend(), schedule
  mute_work with delay 0 when >= 700 ms elapsed while I/O stayed live.
- Link to v4: https://patch.msgid.link/20261217-hid-hyperx-stinger-v4-0-35f3fdac561e@proton.me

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
 drivers/hid/hid-hyperx.c | 884 +++++++++++++++++++++++++++++++++++++++++++++--
 drivers/hid/hid-ids.h    |   3 +
 3 files changed, 860 insertions(+), 39 deletions(-)
---
base-commit: 563171caffa85d56de59fdf2141d41c1087df0a9
change-id: 20261212-hid-hyperx-stinger-1341b91e9c4a

Best regards,
--  
Veltos-Core <veltoscore@proton.me>


