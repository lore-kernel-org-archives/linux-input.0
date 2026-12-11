Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958528;
	b=paFWHg6n2C/aN33uff9+NItMVm7o6HBLnXQjAn3Y3eJepRVsQSPJV+Kdw9of3qZK63Jx
	 53TDoNFSuqXPLHBc2lf0VLwTMUM+mhJ3rEmljIK/NPyAQiQpdyFCcrfSqrXaVSCsMxxTD
	 kR4TdKp7XyugXhIqEW3uWeH8Qmdi9B4Kr/gV64j9Lc0nr6WnLnJ6QSMb4m0+tWBaXE1Qs
	 8Y5UjvHJ8u80rT/WvQY1YgyJxlXyO+QeknlLbADk0UO8yU64cjT8jFSGX3iYMdb6WwtHa
	 I7o+A0IzWskMJ3ScbNKpG2xAqj5rfdsx+p2n/1rc5zK0lHzByloeN93QRtYeGfONBig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WL+wqblx3knuoWIANdpy6Guva2LaLXce39jbsYc4DH0=;
	b=Nwp+GcrJrSI93sYc59ci8p6UBq0olxwOayL4kitPKSLFY3Amfsu8piOCKxDpeDUY2+2F
	 69rTvxhmXWL4F8BIafqM2Y+OadpuWZMj8AW8anpujVnFtWnJjP9e32FO5nESqV7WwaMgN
	 KpF7NuJt9urvoJxtKTV26rXKIsuyZKGEVz+SDF5gfB6YikubQE5jnerhFA80HRxP0hDls
	 93V5tdVbLv4zHmEtTQATjELtFNjzKaE325sYFKn074RyIaDW7pVproXeRt7RQ2kBrI3Nc
	 615WTf6R3JDdjzeRpwKmg0R3DaGz3FZ20+H1AwE4Pv9CdmEJADD2P4bNA3JUNmC+sAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zrqO7GeU;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87609606A31D
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:08:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87609606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zrqO7GeU
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38699cf08dfso542822eec.1
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 19:08:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958527; x=1797563327; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WL+wqblx3knuoWIANdpy6Guva2LaLXce39jbsYc4DH0=;
        b=zrqO7GeUOv2U3yFb9fpCrSUNcQ3LDLVFRegL33mEB0w0Vvs0qw5SMN6FiF+sFgzElz
         BNtEAbBoMmgId55ZtBH3lTQ0yfaVW5SfdJgfdiD8D5q6OV5rAiekddZKUzaBGc3MMgSX
         K4l+69KUMIlSICQGRosBV0m0QqeOjZvSVaFQUakanc5zFQrzeC12B6WvXlyF1BIQ3/Fv
         QpZLPYb4j+2LoCuiYIUBI8RmpUDIEz9yxIApMazsw5uWrD6mHUi6nhRzQguMMX43XFVN
         jEJgre9TXOHZBeNby8tDsvBZtUdfW7lPtlAeHg+wnv9frgGBgCbHp0b3qByeXhhjzt35
         P2KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958527; x=1797563327;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WL+wqblx3knuoWIANdpy6Guva2LaLXce39jbsYc4DH0=;
        b=tk3S7XEaZ0UR0GkSyBo/FZXmqdg+xTXZ8f/mAdxZJs6I9+3nLX7Iczgoom4sgpsvJB
         BGS9RvUy9C/vpPNHmszeN4bXyJAaDWVb0igWT1EHxdxpuFgtNDgcKwSQQHEk5SD/En4G
         qrp57YH0BG01MCrTThsksOvJ46XwrMaBeEK5G1Tmr8dUzF0yp43crZy4N9NQokfYWTng
         ++4WLyYxXkIuvCU//BKHAM0AV9Tj4mDjjoEvPGayfCDngp7GA3WAUihs7PVPyzfkULtc
         KcuSjgk978dnaO5C07U8c6486TvTZjC+t7geyKIFmuznJM49VrubFrGX8Ytlm6t0PM/t
         m8dw==
X-Gm-Message-State: AB4q+uG9Qh/cWV6tGBh7DysKwP2gX6LzI3o5XPEYFrISijcGhCuqxEOg
	V7mne5bLVzS9hbxzmWnbdoDydS+Hlgpopn4rZcYbIcKgfFLeEdOPRe1mN7/FgQ==
X-Gm-Gg: AZFdTZd6Vn89g5QA6CilVgJrUyrttxl24OEcldxNchE0m/xwyeHsj9DXjXMRaCSK4s6
	UBPjVuX/CljSbT1byq8KNn64+LgAmfFKZS8BiAJT5UEmgRXp6EPGUeGo8PDFGd0oT8u8BS4TXZG
	KgylaffRfS9H7yAKCzfu1BZVZ4zCdxQkL2Y1RaWz9ijB99vRYNR5KOrnelITra66FREnmblsHlM
	lMjqIPrDx81PwOLYi1E8BDL4DWfaYQc69AeDrxtbYX3ySHWU+YSGWmYe1hlzaXfa+1BEwaLLwO+
	1NZYb7ZakdjyTq9FA3UTsL09u9pMVSywPc//gGmJlkbpTOYMeHKk564qHi8JFlPvUZ60nubcMhR
	ibxd8kpGpaiAsGNWXn4iMAKzbZjEJSolXIx6NNkfKyUkDRD6KT2QSmMi0i5INfOaDXdFQIBunSp
	aujWlE26clg4P66Jt7efT6xI5C57aLMUTgu0ft73IPzuwVgUUHLARa6SvkcBmBdMUkW1jCy5BEF
	/fUHI1Oxq0X1fajiMnNRLAh958EyYUzd+L10lMbAypcnnqldvX87jy/qkQUMiHlLVcTA38U0x/K
	r9Zg1vnXZanjt1SI9P8a8ZfQ3JgxmaCbbQ6/v10t+gv0pcGW9/EIzMiDlEaIqj3i8EUayiKdj7G
	9O+PNHRK+1BmkllYVGjVCxLY2ma/nHQ==
X-Received: by 2002:a05:7300:8185:b0:36e:800a:71fe with SMTP id 5a478bee46e88-389e34c1a51mr1353358eec.1.1796958526360;
        Thu, 10 Dec 2026 19:08:46 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7797929sm920007eec.19.2026.12.10.19.08.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:08:45 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com
Subject: [PATCH v3 0/9] MSI Claw suspend, resume and ROM commit fixes
Date: Thu, 10 Dec 2026 19:08:35 -0800
Message-ID: <20261211030844.1379480-1-derekjohn.clark@gmail.com>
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
Patch 2: Add a commit attribute for MCU settings
Patch 3: Protect the RGB state with frame_lock
Patch 4: Keep RGB state in driver memory
Patch 5: Re-init on reset during resume
Patch 6: Drain in-flight MCU traffic before suspend
Patch 7: Defer RGB updates while the MCU is suspended
Patch 8: Add RESET_RESUME quirk for MSI Claw
Patch 9: Add ABI documentation for hid-msi

Greg, patch 8 is included in the series so it stays testable as a whole.
If you prefer, I can send it to you on its own through the usb tree, just
let me know.

This revision was built and run on an MSI Claw 8 AI+ and on an MSI Claw
A8, on hid for-next and 7.3.5-valve1, using test-hid-msi.sh. The USB
quirk was found by running usbcore.quirks=0db0:1902:b on the MSI Claw A8
before the entry went into the table. Every commit here compiles and the
series passes checkpatch --strict.

This series applies to hid for-next as it stands. Kenhou Iijima's guard
against delayed 0x06 ACKs [1] touches the same command paths. I asked him
to rebase it onto this series and sent a sample diff on his thread.

Ana Veto raises a uevent when the MCU changes the mode by itself [2]. That
patch is independent of this series.

LLM Disclosure: I used a local LLM agent for this series. It worked
interactively from my instructions. I used it to discover and validate the
bugs, to brainstorm options for resolving them, and to fold the review
findings against the previous version into these commits.

[1] https://lore.kernel.org/all/20261205062637.84074-1-kenhou@kenhou.net/
[2] https://lore.kernel.org/all/20261117132448.57489-1-green.koala2979@fastmail.com/

---
v3:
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
v1: https://lore.kernel.org/all/20261204001846.3801336-1-derekjohn.clark@gmail.com/


Derek J. Clark (9):
  HID: hid-msi: Queue the RGB work item on system_dfl_wq
  HID: hid-msi: Add a commit attribute for MCU settings
  HID: hid-msi: Protect the RGB state with frame_lock
  HID: hid-msi: Keep RGB state in driver memory
  HID: hid-msi: Re-init on reset during resume
  HID: hid-msi: Drain in-flight MCU traffic before suspend
  HID: hid-msi: Defer RGB updates while the MCU is suspended
  USB: core: quirks: Add RESET_RESUME quirk for MSI Claw
  Docs/ABI: Add sysfs entries for hid-msi

 .../ABI/testing/sysfs-driver-hid-msi          | 270 ++++++++++
 MAINTAINERS                                   |   1 +
 drivers/hid/hid-msi.c                         | 508 ++++++++++++++----
 drivers/usb/core/quirks.c                     |   6 +
 4 files changed, 667 insertions(+), 118 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-driver-hid-msi

-- 
2.56.1

