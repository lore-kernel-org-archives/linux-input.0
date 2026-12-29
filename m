Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519265;
	b=BBUHVQvlHYhMTTvmjEoOzUjvPfCwZG+Y9iUk0PAub9l3kvzbV0jCNHizudaX7ZJOMY7h
	 r32iYS0AJDfnmcS1M8IaISmLmvIIli962Md24n5/q0GVG789MwP4rv4qpY9/7Nu32XMHR
	 y0e67+sQO4FhX2tOPulJXc1Lp3rgft/6h6GewjUv0i1hu3X8Iwd1ojk1Bm6PmPdTEcZiX
	 lmGODql8LQXlt9MkuwbhjXD6zEYrwy8O6evlHBBfwvtCzt2ie85LxCJtFQNaqrI9SYxro
	 HwH3+8g0ulkxL1yCK1EdEH6KWEAp/s3faqTBhqm/o+gXvRQlXLIVVxxM2Pc4ERaYjQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=e53iUKdv3WuS9UfZNATQdG98A4V9JiOMqPxT1nsOP6M=;
	b=r6EgpA9kdckt+VP1EHyQaXRNv+XdrgBqAwBHgPCoaPhxcs4RRfMizBznnD5ctwXpk2lx
	 x9VaSdJKWF6QcXFGsfiiTlJLMNvjoGPN0zX+5uVlLUsc0IYjqYeOxdk1MZisT/u3MuoJ7
	 DkMyEWzOnopURbkDdUmvF8so6zSaVAyVD8csCcGteDOfyy8Q8qkfptR3KSrnQPpkvAmu/
	 HTgzIUwDgeuNtyMXKO5bc1rHOAddJUn6iPNJmrgNz//R53adWExo9mBxAfgYh8BdLRw4T
	 S7FE/qDidBikt+HX+7+AgY9xJaQpPGlP44nOnGOxKResc2RGcaNSLdhUWwgZmlFjlpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GkiNweSs;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36844606A31F
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 04:41:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36844606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GkiNweSs
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38af265f23cso13048423eec.1
        for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 20:41:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519264; x=1799124064; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e53iUKdv3WuS9UfZNATQdG98A4V9JiOMqPxT1nsOP6M=;
        b=GkiNweSsxN6zh2d6H/yHJBiO8ZIUaCyiG2g/wPHrK7PWHWCrvqmPdtqE2fwe4s5O+s
         KUBEyKEtSpUEWtYCzbwNiKByxAYho6gYYK137zerwLUZlHGd4SDw06E0f1o7y/g2srsn
         /AnDyySyb2Bx07GxWwu5/UTk9IAC+MEnAzy7BtXjHI5tTdBFBcYtYbWvueIvgJldieCS
         f3qGmWpvUXiq/YSeR9C2mUs6Xb/HkbY3a5zYaLYhcmFjuYDIoMdPnigRvXNNkWEtPnFj
         S0r9BH1kExcdAZnXVbkCrok8N7a8xEUR7C1ANDBrC//+7YJQe1w9VReO7fa4SJvtBRl2
         rWvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519264; x=1799124064;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e53iUKdv3WuS9UfZNATQdG98A4V9JiOMqPxT1nsOP6M=;
        b=jz18eXrxbskUgztnN+TbQBR4Fj7Aq7FGSPOdgI/8d1o0vXcBtLeboBfPjLZY0GIZFj
         kQMQP7j9ZaSuxrqVat43K3lt3uJmaFaf3QC/QQhsTo3MCsoltVm2xqDhUSV6jgHguYoH
         u6JSpZYbMZ+DfoKRLqA+EJ9q9Y5ftdV2OTwLCYhPCU3tMaV3gwWq/DADmbp2dLMay9ha
         5Ui8jaq6TojUBuiL2kXaWMU2On3X/qPXj5W25fl13yJtMe5O37LgysDRAnca8XR2JlFc
         6rf6aeEELVEHs1iPXZurk0SDMBLtzfjUsvjGjJrUZtA/HqkjqYPNpIKVD2w7WUap3BPD
         7UOQ==
X-Gm-Message-State: AB4q+uFphgS9hbuAWRykVh2LW9RPhd4OiFuqCtlK0xEjnplUTE7HiKIt
	9+tIr3yy5Zk6AbRVQQv33WQkjbgT2UYK7xHPoYUNPWLbEs0pVZvKRUVe
X-Gm-Gg: AZFdTZdnKqjXurAENoj6F/sT+GwnOG6RIJK5v4UYXsZaRL4BUshwVWAlJy2z97Znziq
	iIa9l4Nsy3UzDxQccL6sG+IPItV84Gjf0YvslRzjP5Wzza2VT6p1iu6W4vRkyn5AnCG67sfMJ/s
	9oBwKJq2dMYJeu0I9AoVBcETMmfoZU6UFDaP3dXb3xnd6feLC6Ms1apdA4jJdNRZj6tEfqKnORs
	Ol0o2+Mr4IOvLspn3tT6Rxo43KuDa2cOPnEs89b/r3O165u4EmGhQhE217iN5aAVKj6GesMBDKb
	DdjLnufu+XpAznQ5ete7hxAVBXRfTT0akpjU7bc+4TYntyUYAmkK/ygfkJZarumeCUVW/g8MYqF
	TId1nS159IwPRYyy/P8fS8YX0FmL6WFhgliJUnrAR3mcy3IxEL1YyALfBvj+OYCF0LmXXATIjqe
	a+dUZ9+YCb3bZUKxp5kRT1y9jvp3ChLJ9sWijZy0qDGRkx7S8RcjgeqGq+2QM7GKfCW6sqwXd7Y
	Fo6tCLK4bU04ADbEggv3qQ7p713wNDO5SrLlwVWAuCofTMSSWGal3RIPwAMLWCApSkzjYk7Ch1g
	gxQ1OOtC5wNybletaQ6W9elX7XlkfLv/CLajKRvdY1xyS4YrjQor/85sOni/xBNub3L7lxHcb24
	lW5Yox1jClGQROzQsH+Mfr2KEoJKZ2+cpBTT9jrTs1O/w3bIVTEt0pg==
X-Received: by 2002:a05:7300:80d6:b0:387:474a:c46c with SMTP id 5a478bee46e88-38b1834725fmr32354445eec.12.1798519263930;
        Mon, 28 Dec 2026 20:41:03 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm33102586eec.6.2026.12.28.20.41.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:41:03 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	kenhou@kenhou.net,
	green.koala2979@fastmail.com
Subject: [PATCH v6 0/9] MSI Claw suspend, resume and ROM commit fixes
Date: Mon, 28 Dec 2026 20:40:47 -0800
Message-ID: <20261229044056.600035-1-derekjohn.clark@gmail.com>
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

The Claw's configuration driver talks to the MCU over a single control
interface with one command outstanding at a time. Suspend and resume break
that assumption in three places:
  - A resume that resets the device leaves the driver holding state the
    MCU has thrown away.
  - A reply can still be in flight when we suspend, and a store issued
    against the suspending interface waits its full timeout before it
    fails.
  - An RGB write issued while suspended is dropped after the driver has
    already stored the new value, so sysfs reports a setting the MCU
    never received.

On top of that, three other issues exist:
  - Four write paths end with SYNC_TO_ROM, which wears on the internal
    flash for changes that only need to live in the MCU's working copy.
  - The RGB family reads and writes its state with the wrong lock or no
    lock at all.
  - The RGB work item sits on the deprecated system_wq.

This series fixes the above problems in 9 patches:

Patch 1: Queue the RGB work item on system_dfl_wq
Patch 2: Protect the RGB state with frame_lock
Patch 3: Keep RGB state in driver memory
Patch 4: Track queued RGB state with a dirty flag and generation
Patch 5: Add a commit attribute for MCU settings
Patch 6: Re-init on reset during resume
Patch 7: Drain in-flight MCU traffic before suspend
Patch 8: Defer RGB updates while the MCU is suspended
Patch 9: Add sysfs entries for hid-msi

This revision was built and run on an MSI Claw 8 AI+ and on an MSI Claw
A8 on hid for-next.

This series applies to hid for-next as it stands. Kenhou Iijima's guard
against delayed 0x06 ACKs [1] touches the same command paths and is at
v7; it needs a small context refresh to sit on this series, which I
raised on his thread. Ana Veto raises a uevent when the MCU changes the
mode by itself [2], and stacks behind both. The reset-resume re-init in
patch 6 relies on the USB core quirk merged into usb-next [3].

This series kept returning to the same two problems across multiple
revisions:

1. An RGB write that raced suspend, a reset, or a commit could be
accepted and then never reach the MCU, so sysfs reported a setting the
device never got.
2. A ROM commit could fire while an RGB update was in flight and write
half-updated state to flash.

Each earlier revision fixed one surface and left the other open. This
revision fixes both, but accepts some best-effort limitations:
  - A failed RGB write is retried a bounded number of times and then
    given up on, so a stalled MCU cannot spin forever.
  - Commit returns -EAGAIN while such a write is still pending, and
    again if a store lands while the flash copy is in flight.
  - A commit waits for an RGB update in flight so flash never sees a
    half composed frame.
  - Fully serializing RGB state is not possible due to the lock order
    required by the LED core.

LLM Disclosure: I used a local LLM agent for this series. It worked
interactively from my instructions. I used it to discover and validate
the bugs, to brainstorm options for resolving them, and to fold the
review findings against the previous version into these commits.

[1] https://lore.kernel.org/linux-input/20261219155933.21417-1-kenhou@kenhou.net/
[2] https://lore.kernel.org/linux-input/20261219230347.56003-1-green.koala2979@fastmail.com/
[3] https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/usb.git/commit/?h=usb-next&id=ba41ab8822cfdd9a9ee1c4e5772a7c4ea5cfc4bd

---
v6:
 - Queue the RGB work item on system_dfl_wq instead of system_unbound_wq.
 - Read RGB state under frame_lock in the worker and the publish path.
 - Clamp RGB speed and brightness to their min/max ranges on MCU read.
 - Stamp each RGB submission with a frame generation so an old submission
   cannot clear a newer one.
 - Clear stale dirty flag under frame_lock, when no newer write has landed.
 - Re-read MCU state after a timed-out profile read so commit report is live.
 - Writing the reset attribute now re-reads the MCU.
 - Button and rumble reads and writes return -EAGAIN while re-reads run.
 - Refuse a mode switch when a reset lands while the new mode is being sent.
 - Emit interface uevents on state changes instead of on every retry.
 - Check and increment resync under frame_lock.
 - Clear the resync flag only when no new reset bumped its generation.
 - Drop the redundant re-init log line and the dead is_reset local.
 - Report -EBUSY for profile reads interrupted by suspend.
 - When an RGB write races suspend, queue and wait for resume. Override if
   a new state is written before resume completes.
 - Prevent a suspended MCU from re-arming profile re-read from RGB queue.
 - Correct the ABI entries so only RGB writes are described as queued.
v5: https://lore.kernel.org/linux-input/cover.1797555152.git.derekjohn.clark@gmail.com/
 - Hold resync flag under mode_lock and frame_lock, re-checked every store.
 - Return -EAGAIN during resync commit so flash never sees stale profile.
 - Stop a resync from overwriting an RGB value the user queued.
 - Hold a pending update off an MCU that is resetting.
 - Reload the stored flash profile on reset, not factory defaults.
 - Restore the effect and enabled defaults only when no update is pending.
 - Clear the resync flag only after the LED class is published.
 - Serialize a failed RGB read against the reply under cmd_lock.
 - Fresh retry budget on a new store and on resume, no burn on suspend.
 - Clear the dirty flag on give-up so commit stops failing for good.
 - Ignore a brightness store while the LED class is unregistering.
 - Re-arm setup and send a uevent when the commit attribute lands late.
 - Drop an orphan label reported by the kernel test robot at W=1.
 - Correct ABI entries.
v4: https://lore.kernel.org/all/20261215181251.742256-1-derekjohn.clark@gmail.com/
 - The USB reset-resume quirk was merged into usb-next [3], so it is
   dropped from this series.
 - An RGB write now sets a pending flag and a generation counter when the
   value is stored, so a write that races suspend, a reset, or a commit is
   replayed instead of lost, and a commit that races a queued update is
   refused.
 - The commit attribute now lands before the suspend deferral, so the
   pending check exists from the moment the attribute does.
 - A failed RGB write is retried a bounded number of times and then given
   up on instead of spinning or being dropped.
 - All reads of the suspend flag are marked, and the ABI entries now match
   the errors the driver actually returns.
v3: https://lore.kernel.org/all/20261211030844.1379480-1-derekjohn.clark@gmail.com/
 - Disable the RGB work item when draining it in claw_remove, so an in-
   flight LED core callback cannot re-arm the timer after the drain.
 - Clamp the brightness the LED core hands to the driver, and add the Fixes
   tag the brightness change was missing.
 - Refuse RGB stores with -EAGAIN during a resync, clear the pending
   profile flag when an RGB read fails, publish the re-synced profile to
   the LED class, and keep a pending user value for rgb_enabled.
 - Sample the RGB generation before frames are composed, set the pending
   flag in the same lock section as the counter, and stop replay paths from
   forcing an extra write pass.
 - Emit the change uevent once a re-sync finishes instead of on every
   retry, and do not burn a retry when suspend closes the gate.
 - Drain cfg_resume before the suspend gate closes so an in-flight resume
   cannot reopen it.
 - Correct the ABI entries: -EINVAL instead of unsupported on reads,
 - EAGAIN on writes only, true or false values for reset and commit, the
   (not set) read sentinel, the full button mapping value list, and the
   errors and cached reads of the RGB attributes.
v2: https://lore.kernel.org/all/cover.1796595081.git.derekjohn.clark@gmail.com/
 - Rename apply to commit.
 - Keep the requested RGB state in driver memory instead of reading it back
   from the LED class.
 - Drop the brightness_set_blocking change.
 - Retry a failed resync three times and refuse mode writes while one is
   running.
 - Serialize the RGB read against writes under rom_mutex.
 - Restore rgb_enabled after a reset.
 - Close the suspend gate before the work items are cancelled.
 - Track pending RGB updates with a generation counter and refuse a commit
   while one is queued.
 - Return -EAGAIN from the commit file and the two mode attributes when the
   MCU cannot take the write.
 - Document every attribute the driver exposes and add an F: line to
   MAINTAINERS.
v1: https://lore.kernel.org/all/20261204001846.3801336-1-derekjohn.clark@gmail.com/

Derek J. Clark (9):
  HID: hid-msi: Queue the RGB work item on system_dfl_wq
  HID: hid-msi: Protect the RGB state with frame_lock
  HID: hid-msi: Keep RGB state in driver memory
  HID: hid-msi: Track queued RGB state with a dirty flag and sequence
    counter
  HID: hid-msi: Add a commit attribute for MCU settings
  HID: hid-msi: Re-init on reset during resume
  HID: hid-msi: Drain in-flight MCU traffic before suspend
  HID: hid-msi: Defer RGB updates while the MCU is suspended
  Docs/ABI: Add sysfs entries for hid-msi

 .../ABI/testing/sysfs-driver-hid-msi          | 303 +++++++
 MAINTAINERS                                   |   1 +
 drivers/hid/hid-msi.c                         | 773 +++++++++++++++---
 3 files changed, 942 insertions(+), 135 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-driver-hid-msi

-- 
2.56.1

