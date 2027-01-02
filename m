Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798867295;
	b=L/twbap5RPnVNjfTQA95s/lA+HHN5LHnFbKZBA+mJV6myTdjNLEUgPsb1CkIDcmZ9YW6
	 mUb0eqc+fztFbkdQIPJ4zWsAjlYLXvNlx8CaywGzh7qSU0z4DVFjmdR2u4QfOR0UYc0uO
	 YjbNBQ6g0jXEHHSXOAz1uV7KQFitecY/piQrWNl9jnO+N9HqUIywwQA8vPFQZHODj25jL
	 CkyCzTwZHfvUwoQZgvYyZqprlLQsBRXXvGKsUDSqx1g9Zf7DoTok9WR4wsHneRJ8LGwc3
	 AYNSdSyHM7ho3QfMKf7wxWL673BujujuRdk+tjtj0GFKHGFrur1Y3z2ha0j9JNBuSyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798867295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y1/7+iwCYgTwKrmc0OPgmnqgguT1p9oGPQr2ptpAcDU=;
	b=F01WzQaIT5/KRuCWwNylu/QwXk+zPVuaeTkQ84VTwFHca0YuwH8w6UUMxBgfWoZwY0as
	 OxHvLigQGqJDQOagGQmsu8pxITWBnTzAchav8FVZSvbu3WqS0cNGSF/2eGZMpBVAq7nGi
	 +leoXFKjSmUpsOCO8pten7MOaamT4qGcGmfHNOwq0vRFNTkeT1fj1JI06L6rlLE0TAz/v
	 fTvNgfAiu2MRXT3E+rJNRLwaw4pj5sSTnJeEBqAG8Wvy4UlfQX1lSQ8qZZVsmHa9HdMY6
	 bOsnicTNbM6a+RnoocV8Na5kq3W9XfiO1im9QHczAjHKDIwCnLEXS/LAZSwgf7lupMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kenhou.net;
	spf=none smtp.mailfrom=kenhou.net;
	dkim=pass header.d=kenhou-net.20260707.gappssmtp.com header.i=@kenhou-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hKuNmV29;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0937606A683
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 05:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0937606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kenhou.net
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=kenhou.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kenhou-net.20260707.gappssmtp.com header.i=@kenhou-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hKuNmV29
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38aa67866a5so1197454eec.2
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 21:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kenhou-net.20260707.gappssmtp.com; s=20260707; t=1798867294; x=1799472094; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y1/7+iwCYgTwKrmc0OPgmnqgguT1p9oGPQr2ptpAcDU=;
        b=hKuNmV292/ruaOb5qnF1bzBQHGq0fyX4VTOob66mK50xj69zVoLFkAVYhn1B+IzWjj
         rHdn1kRjLsunUsl6zMIJIR+Nm5EKVZMHuIivIETh0mJtwsFkUJqMJj8oX1AzXWQy2i9K
         gNxUiJpzOXJnZIsoKXO6ILGZjKVXbwYQUvyyKH0irdVNA5VBupPuPtas34TrIwDm9+XG
         wqoYG+RmUvGsvm2CiBZPZzuFitBQn3hySlJzpNW33mFJMfMhHN9iq0hbiZja/AoiEMTP
         dGrkdEi/vAb3acKe2Kmfpnrj2V9o+61NgZfxZCeCg9qjIoANmYtPLt7ohT5Ra9Rmskv9
         20BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798867294; x=1799472094;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y1/7+iwCYgTwKrmc0OPgmnqgguT1p9oGPQr2ptpAcDU=;
        b=c1SxGrJk0yUPt0UD9CmcfwFgb2FpgfXt0OFNP8HHUZ6UonRRI9DP+Gg6F9ifU2EN98
         lJWvHBJUEwoBUxceJgPVJxdexlJfy6afUDXp44fm+9RaYl3YIPQQn/lYLbnXOOO0f5eS
         ReJd/5+dMzfyjvMFWf21iqm/eLMAI/wqmB6oyvkP7g+3nwKrdl4UHUusITh3B8zwjqsj
         Gupo0eMUIOylySTJMae/FOKPP+N5FGs7LyikxkfAXADqpMk3IPJbtBek4OXjZKzw4ZqA
         m9AgTH5aqD2azLiqTeTSpIkfxzPruSPp3fddjlNlhUtsIJFi83EjdZrEz600zFxNzPjP
         ockQ==
X-Forwarded-Encrypted: i=1; AL+hErE1cqBJOo8d2ncfJk3Hv7gN8xJ2ODmy0X5jSWbrvfsuZCHsdPA0jYMo5qjiuhOuCq5WlMVY8seHSkd2Cg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF6YmFdVIWNLDWkI1f6VCpMpXCcKp2QXlo10iu6lZtmiVcxUOyO
	szSLpQHl/+wXHSQha4Mkavn6d+/vHEjH26G+yhP0AO/IBz2w2WYS3YauVHrCmh3wi0Q=
X-Gm-Gg: AZFdTZfa/lRtF8nB/eMWkg4W65LFAbtDm2p4T6UCUF6Rv0aAoMQhvJ5UkXX1Ka2VAYJ
	X6HTXrUoKPTDrk2lqZQzyEdEELm0gJXFoma8LTTC7B97FmL1z++bKH7HJPdonrC/rjVfn2cIhJl
	dGluqkxDRDzxkhsiWwusKql54gXPjTb+qV25nZX7jRAAUJxpuxEB4D5/1vjzs0sioGDc+OI27wx
	RAU0c9PK1EyaemT/BkSZBFgV0Z/18CUHFSPD54V/V7XbUKiCTYnv45MflDEy2zBhUL5clcO+mRX
	RZzCIk+zEkr8wPoGtphw3NTTE/hnrC1K0dufX8cmq2M3DaFXQp0q0X+8alyu8AiuM0a152KT07b
	s+YPvNqTNmEDEFE7rCqnjjpbNd9ouKTneeJa9AB2q8PJCRJLOWY6aUM1EmMys8nPNr4i26a+pu+
	XxEQax5ved+MJhk8QxXzseHnQ1wRa8ldg0XHXJP6yCH/kLaxgpcW81e0LVzWmODOqNQBi7BP71L
	NYCpyZLtzlqmuk9gxvlcGrhygvestAdCr81CiIrcFAFlwwtVYbVPpmrYEPNXkNI2lH3IzzjtiQZ
	bV98yxLBK3pf55qUPfBf7hM6YAr9pKhvVs0/lVHLsp4Bq3NYo+l+1Tl8ZB5r0bU0yPD/q9oZUBl
	v2Ezd6T74IzdRTVSEh+DKiZeUlUKeKRXspPsYFDc3ZPh9I9DX8vGkKJbnnT0=
X-Received: by 2002:a05:701a:cbe2:10b0:146:ffa9:2117 with SMTP id a92af1059eb24-1c9b4e5b12bmr46766495c88.1.1798867293517;
        Fri, 01 Jan 2027 21:21:33 -0800 (PST)
Received: from kenhou-claw.tailf09bb7.ts.net ([2400:4051:e0c3:e700:32c5:79bd:d4c4:da52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm127143911c88.0.2027.01.01.21.21.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 21:21:32 -0800 (PST)
From: Kenhou Iijima <kenhou@kenhou.net>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: Denis Benato <denis.benato@linux.dev>,
	Zhouwang Huang <honjow311@gmail.com>,
	Ana Veto <green.koala2979@fastmail.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Kenhou Iijima <kenhou@kenhou.net>
Subject: [PATCH v8 0/2] HID: hid-msi: Guard against delayed 0x06 MCU ACKs
Date: Sat,  2 Jan 2027 14:21:27 +0900
Message-ID: <20270102052129.195389-1-kenhou@kenhou.net>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series rebases the delayed 0x06 MCU ACK guard (v7 [1]) onto Derek
J. Clark's hid-msi v6 series [2] and splits the sysfs ABI documentation
update into a separate second commit at Derek's request [3]:

- Patch 1/2 carries the drivers/hid/hid-msi.c changes only, with
  Cc: stable@vger.kernel.org, so it applies cleanly on top of Derek's
  v6 patches 1/9-8/9 without depending on patch 9/9 (which adds the ABI
  file and is not Cc'd to stable).
- Patch 2/2 carries the Documentation/ABI/testing/sysfs-driver-hid-msi
  update on top of patch 9/9, without Cc: stable.

No functional changes were made to the guard code relative to v7: all
added and removed C lines in patch 1/2 are identical to v7 aside from a
one-line context refresh in claw_rgb_queue_fn().

Tested on MSI Claw 8 AI+ A2VM (0db0:1901, fw 2.30, Linux 7.4.0):
verified flash commit ACK hold-off (~558-564 ms commit ACK plus 35 ms
quiet window), concurrent gamepad_mode reads during an open commit
window without premature completion or warnings, post-commit queued
SWITCH_MODE ACK burst drain before subsequent profile writes, -EBUSY on
WRITE_PROFILE_DATA and 500 ms RGB worker deferral/recovery under a
sustained SWITCH_MODE stream, immediate -ENODEV abort on unbind during
an open window, and s2idle / pm_test=devices suspend-resume with
deferred RGB replay.

LLM disclosure: From the same brief, three LLM agents (GPT-6.3 Astra,
Gemini Neon, and Claude Opus 5.6) independently rebased v7 onto
Derek's v6, split the ABI patch, ran multi-round reviews, and tested
the module on the Claw without seeing each other's outputs, producing
an identical C diff. I then audited and reconciled the commit and ABI
text with Gemini Carbon and reviewed the final series myself.

[1] https://lore.kernel.org/r/20261219155933.21417-1-kenhou@kenhou.net
[2] https://lore.kernel.org/r/20261229044056.600035-1-derekjohn.clark@gmail.com
[3] https://lore.kernel.org/r/CAFqHKTmvfbbz_Jhv6+TV2=E3oRbsO+zs5kNzuxwOu4OxTCzkHg@mail.gmail.com

Changes in v8 (since v7):
- Rebased onto Derek J. Clark's hid-msi v6 series [2]; guard C code is
  unchanged from v7.
- Split the Documentation/ABI/testing/sysfs-driver-hid-msi changes into
  patch 2/2 (without Cc: stable) and added Cc: stable@vger.kernel.org to
  patch 1/2 so the fix can be backported alongside v6 patches 1/9-8/9.
- Clarified the ABI -EBUSY sentence for button_m1/m2 and
  rumble_intensity_* onto v6 9/9 to note that earlier commands (such as
  repeated gamepad_mode writes) keeping delayed ACKs pending past the
  wait bound cause -EBUSY, and made three minor wording clarifications
  in patch 1/2's commit message (can suppress, driver's suspend
  callback, direct store vs queued RGB worker retry).
- Link to v7: https://lore.kernel.org/r/20261219155933.21417-1-kenhou@kenhou.net

Changes in v7 (since v6):
- Rebased onto Derek J. Clark's hid-msi v5 series
  (https://lore.kernel.org/linux-input/cover.1797555152.git.derekjohn.clark@gmail.com/).
- claw_rgb_queue_fn(): placed the -ENODEV && claw_removing() early
  return right after claw_apply_rgb_state(), ahead of both the -EBUSY
  deferral and the retry budget.
- Documented -EBUSY on window-wait exhaustion for button_m1/m2 and
  rumble_intensity_*.
- Link to v6: https://lore.kernel.org/r/20261211082859.97967-1-kenhou@kenhou.net

Changes in v6 (since v5):
- Rebased on top of Derek J. Clark's hid-msi v2 series
  (https://lore.kernel.org/linux-input/cover.1796595081.git.derekjohn.clark@gmail.com/).
- Replaced window clearing in claw_remove()/claw_suspend() with
  removing/suspending abort flags, switched deadlines to 64-bit jiffies,
  serialized SYNC_TO_ROM against a prior commit window, and used a
  sliding 35 ms quiet window with bounded wait timeout (-EBUSY) and
  pre-send signal check (-ERESTARTSYS).
- Link to v5: https://lore.kernel.org/r/20261205062637.84074-1-kenhou@kenhou.net

Kenhou Iijima (2):
  HID: hid-msi: Guard against delayed 0x06 MCU ACKs
  Docs/ABI: hid-msi: Document -EBUSY from delayed-ACK waits

 .../ABI/testing/sysfs-driver-hid-msi          |  13 +-
 drivers/hid/hid-msi.c                         | 330 +++++++++++++++++-
 2 files changed, 329 insertions(+), 14 deletions(-)


base-commit: 47d0d5ce3cfca63a04eabcbeef7086d06240ff97
prerequisite-patch-id: bae50e633748888fca9c5aedcb777de0b274a944
prerequisite-patch-id: 8888edd7499f0d6413a5e5f51cf203b715029385
prerequisite-patch-id: 3e69a7595d6579b47a73c89b731b4843360b5e12
prerequisite-patch-id: 847fce0a03fdec7ed2125f372b1721652a0e9beb
prerequisite-patch-id: 7c5f29d415b0156f1ff7395c57b4aab89fbfc830
prerequisite-patch-id: c2cd128be6efff29a207d7434a461374ef62e495
prerequisite-patch-id: 09bd0f08f1f33702c760b1ade32cd799007a93af
prerequisite-patch-id: 4dd1ef402ce5d36d0643b7b60c210dcfc8d16be3
prerequisite-patch-id: ae8cdbd4a0fd73fd34e740d918d2b2b23eac4a84
-- 
2.56.1

