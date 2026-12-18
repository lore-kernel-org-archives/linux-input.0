Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797571735;
	b=PggtR0/fvTg6hTH3DL9NGsPlV3XZBjqyjWzCOGTKblFuorRgeb8U+DOxJ8OSXUFdCoHI
	 qFn5vJavWhiPhhIMWCVYt0sQWnu+IyE6mSMBYOcJexoB7dvztei7qF8fNT+DTdagieje9
	 XLYnaBZqBdva6TP80c4NX6UTjG6CgUC8ZRcHtLsgjlr0VT7WEOEZWHQqDUm3XkVXHU/FI
	 Aq4wZM614ZosxIhTFhAJCxtGSiYzELYC8O6JvJrIg7SqB2Avey02DtWcXkWYnHo46MfJ4
	 XA0om1Fw6DF9+8yTLa5Pw/vV/LLyDSFNX3juOF3peEVUULFgZXvDbRObAldCN9y/u8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797571735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oivW0nHD1n/wkm7SqW7WBrVx9YI3Hzdo2SVs7dnCxms=;
	b=nZwcS+JJFa4wdG3CHxDzF06bV75I4SfnlE0u/PGGzASVrqW+eee6Q5Q1/WV8/DqKndLf
	 GQaLr8D/idvJx2DBTWsa23ivJ47Razhp6vxxznpXRxXuY6BA9GQFqQ3Ok7r6nZZzfFu86
	 k9irdQPwtyd+U4G3XjFvqI/g4P1ZCpNmEvXF4yM8spB4xKLHJR5Bjrh0aCS8zBxlm2jEn
	 OXSJMvXqZROwSDyRL2QaDtFkNmAIftqkCsZBUpS426Lg+qycMdzVHtdgANAc4gilC0lba
	 YBLj4tVXgUR8gJ0/tmpX3WjJzUb2FsgpOGvA04p250vI9jMkUNx+XKOfLfY3NdPl2YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PxkWLEzS;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FEEF606A32D
	for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 05:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FEEF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PxkWLEzS
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b589050416so2167570c88.0
        for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 21:28:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797571734; x=1798176534; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oivW0nHD1n/wkm7SqW7WBrVx9YI3Hzdo2SVs7dnCxms=;
        b=PxkWLEzSzgsPMa8rEgVvkCPg+FOnr4LmoAsDXBoaC6acqEiEsOjs4APjw8UxJ7uWVA
         0kQFV6pwfSojg/cn1TFF/WB0SjlaXvw0L2G6uaZyoysjfBko/1kp2s+tEsFLJCLB5bTP
         OVD2u51wRB0MxeXijBMrhJFoXNjG5APOOAY4xExIR/g+tKMLfuVo8NTAP/iIXNKetv2a
         jCRpOa0nH0XfbxogLjF8XToCThiKACjFkJRqSq4f/y3lpJmJ+kB0ULh2GCMvCoxZSeU4
         JZLlycP1ELDwmh+pa/Q1UPgZumyivvWonuqft/SE1AujtwVw0ohu2mEIsi1h/yThgKvI
         d7TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797571734; x=1798176534;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oivW0nHD1n/wkm7SqW7WBrVx9YI3Hzdo2SVs7dnCxms=;
        b=2k6VTCr2kB5BPlWpeBxF/o8Wg+oxzuIyQvVhcZF/B8w3ezf41lNN3p3axWW2LeC/c1
         RNgoPhr8IjLmfHneBCSQHmYhr98PlB49C9NTl11N4A2DCU2uvTPnWqj33RENKcugkMAS
         P9FleR/D1YkXUcWZXwrSjeL8KgkdbFPEZ5FnIp0ZW1mgdmTtWH9TCdgSPv35BhTMGLjr
         INf7iy0bPujOxA/TIER2XmsokGXLR6lJgZ4rY9ZM3jz0CXpYGVLlRPk0vhdS8+4fGOdv
         1iQn5Z3bW2lvRqedX25FMBYZu4FDysIkDRy3nva5FQeiMm2qM0K/93GWvaY4xQkrDYca
         xqBA==
X-Gm-Message-State: AB4q+uEErCWU3EQtmhPxugB9mcLltkeWPKcc4/zbh+yJ0hy5+3f6Wtyu
	cKud31tJV6Gg/wSftskqDgYuSfLWOc3bankIMEoY39sCMmWmkf/4pBYl
X-Gm-Gg: AZFdTZdrpr6KL64HINT9jbkawdPQCBBU7M9/18ZGK1bl1ClVyh5idIeFYkiPQdT4W9P
	Cob5tNUAx3RHeoHG3FbX96x9vgRf3fTLajWgQghfvQiO6HnxQeKrV8NNP+I0g0GC7BmNTy3zm8e
	Ls43NDhyELaUJNSDo1oYjN9EkRxpuCMfATkgi06E5cGOLTaDcpgFLhfDWfwxjfDLKsmU+U2nwTS
	7VV/lDUdP1JoGTY07hu/SNfEY/YNceW8+Uiun4zdAfpWvmnjHceFKF0X7OObnsCA6dZfhMg3W84
	niaX4GpE0xk70wtCSk9aKeVBbGJ6rUm3yvmszGU00ieAdymjgvFnUQbLXighc1IT4a5K+ppm+if
	jIz5IkzssspCe79KZjRjL/ULYYZGKsUZbcIlLS43EUkQyCHxFBVAKFIb4K/tQsjxE5EkkdcQiy7
	FRvj/kGzDT54M/WvSVjyTqtr4tSog+HFqyQZuhDJ8eLTPtdFGViVEm6pjhBhRsZE67Oo1Wjayni
	Iofxlqm9qsI5TXo3LuororIARitcZDOm5xGzvwrvELfnArLggam3P4vBeKHpEIdvjhe8vpngiLZ
	TI60QbnFabGTs3C7BsrGCCpkGnbY8wZ7pVqpa7V9HR7BDGCDK6VCOmYWQGVBjHq4AS1r8DXTjgB
	hCfBbJFkmGbCGkHe5fw8+uH99VDSZCrU8ujtudJ617v1me7LpbvE=
X-Received: by 2002:a05:701b:4a:20b0:1b6:1b5a:777b with SMTP id a92af1059eb24-1bc058c96e9mr4544087c88.3.1797571734173;
        Thu, 17 Dec 2026 21:28:54 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm22618881c88.3.2026.12.17.21.28.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:28:53 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com
Subject: [PATCH v5 0/9] MSI Claw suspend, resume and ROM commit fixes
Date: Thu, 17 Dec 2026 21:28:41 -0800
Message-ID: <cover.1797555152.git.derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215181251.742256-1-derekjohn.clark@gmail.com>
References: <20261215181251.742256-1-derekjohn.clark@gmail.com>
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
    already stored the new value, so sysfs reports a setting the MCU never
    received.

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
A8, on hid for-next and 7.3.5-valve1, using test-hid-msi.sh. Every commit
here compiles and the series passes checkpatch --strict.

This series applies to hid for-next as it stands. Kenhou Iijima's guard
against delayed 0x06 ACKs [1] touches the same command paths and is at v6;
it needs a small context refresh to sit on this series, which I raised on
his thread. Ana Veto raises a uevent when the MCU changes the mode by
itself [2], and stacks behind both.

This series kept returning to the same two problems across v1 through v3:

1. An RGB write that raced suspend, a reset, or a commit could be
accepted and then never reach the MCU, so sysfs reported a setting the
device never got.
2. A ROM commit could fire while an RGB update was in flight and write
half-updated state to flash.

Each earlier revision fixed one surface and left the other open. This
revision fixes both, but accepts some best-effort limitations:
  - A failed RGB write is retried a bounded number of times and then given
    up on, so a stalled MCU cannot spin forever.
  - Commit returns -EAGAIN while such a write is still pending.
  - An RGB update in flight delays and inbound commit or suspend for about
    200 ms to avoid committing while frames are being composed.
  - Fully serializing RGB state is not possible due to the lock order
    required by the LED core.

LLM Disclosure: I used a local LLM agent for this series. It worked
interactively from my instructions. I used it to discover and validate the
bugs, to brainstorm options for resolving them, and to fold the review
findings against the previous version into these commits.

---
v5:
 - Hold resync flag under mode_lock and frame_lock, re-checked every store.
 - Return -EAGAIN during resync commit so flash never sees stale profile.
 - Stop a resync from overwriting an RGB value the user queued.
 - Hold a pending update off an MCU that is resetting.
 - Reload the stored flash profile on reset, not factory defaults.
 - Restore the effect and enabled defaults only when no update is pending.
 - Clear the resync flag only after the LED class is published.
 - Serialize a failed RGB read against the reply under cmd_lock.
 - Bound the reset re-read at three attempts and give up with a warning.
 - Fresh retry budget on a new store and on resume, no burn on suspend.
 - Lock the RGB retry counter so a fresh store rules out a false give-up.
 - Clear the dirty flag on give-up so commit stops failing for good.
 - Re-check the pending flag after the flash copy and refuse a racy commit.
 - Re-arm the RGB worker with queue so a commit flush is not stolen.
 - Ignore a brightness store while the LED class is unregistering.
 - Re-arm setup and send a uevent when the commit attribute lands late.
 - Drop an orphan label reported by the kernel test robot at W=1.
 - Correct ABI entries: unsupported on unnamed reads, -EAGAIN on resync.
v4: https://lore.kernel.org/all/20261215181251.742256-1-derekjohn.clark@gmail.com/
 - The USB reset-resume quirk was merged into usb-next [3], so it is
   dropped from this series.
 - An RGB write now sets a pending flag and a generation counter when the
   value is stored, so a write that races suspend, a reset, or a commit
   is replayed instead of lost, and a commit that races a queued update
   is refused.
 - The commit attribute now lands before the suspend deferral, so the
   pending check exists from the moment the attribute does.
 - A failed RGB write is retried a bounded number of times and then given
   up on instead of spinning or being dropped.
 - All reads of the suspend flag are marked, and the ABI entries now
   match the errors the driver actually returns.
v3: https://lore.kernel.org/all/20261211030844.1379480-1-derekjohn.clark@gmail.com/
 - Disable the RGB work item when draining it in claw_remove, so an
   in-flight LED core callback cannot re-arm the timer after the drain.
 - Clamp the brightness the LED core hands to the driver, and add the
   Fixes tag the brightness change was missing.
 - Refuse RGB stores with -EAGAIN during a resync, clear the pending
   profile flag when an RGB read fails, publish the re-synced profile to
   the LED class, and keep a pending user value for rgb_enabled.
 - Sample the RGB generation before frames are composed, set the pending
   flag in the same lock section as the counter, and stop replay paths
   from forcing an extra write pass.
 - Emit the change uevent once a re-sync finishes instead of on every
   retry, and do not burn a retry when suspend closes the gate.
 - Drain cfg_resume before the suspend gate closes so an in-flight
   resume cannot reopen it.
 - Correct the ABI entries: -EINVAL instead of unsupported on reads,
   -EAGAIN on writes only, true or false values for reset and commit,
   the (not set) read sentinel, the full button mapping value list, and
   the errors and cached reads of the RGB attributes.
v2: https://lore.kernel.org/all/cover.1796595081.git.derekjohn.clark@gmail.com/
 - Rename apply to commit.
 - Keep the requested RGB state in driver memory instead of reading it
   back from the LED class.
 - Drop the brightness_set_blocking change.
 - Retry a failed resync three times and refuse mode writes while one is
   running.
 - Serialize the RGB read against writes under rom_mutex.
 - Restore rgb_enabled after a reset.
 - Close the suspend gate before the work items are cancelled.
 - Track pending RGB updates with a generation counter and refuse a
   commit while one is queued.
 - Return -EAGAIN from the commit file and the two mode attributes when
   the MCU cannot take the write.
 - Document every attribute the driver exposes and add an F: line to
   MAINTAINERS.
v1: https://lore.kernel.org/all/20261204001846.3801336-1-derekjohn.clark@gmail.com/

[1] https://lore.kernel.org/all/20261211082859.97967-1-kenhou@kenhou.net/
[2] https://lore.kernel.org/all/20261214020148.29140-1-green.koala2979@fastmail.com/
[3] https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/usb.git/commit/?h=usb-next&id=ba41ab8822cfdd9a9ee1c4e5772a7c4ea5cfc4bd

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

 .../ABI/testing/sysfs-driver-hid-msi          | 293 ++++++++
 MAINTAINERS                                   |   1 +
 drivers/hid/hid-msi.c                         | 631 ++++++++++++++----
 3 files changed, 798 insertions(+), 127 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-driver-hid-msi

-- 
2.56.1

