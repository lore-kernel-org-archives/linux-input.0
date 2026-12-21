Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865461;
	b=qZjnNUDWO/InxvwQYUW1YvSXTGNrYav7YwvzFMt2qfAPvpToVjaNMJQfW8YypNedbSvr
	 Ogub6zKIBG+2l0AjrHE6Ssdm2UqoogFq4gIcUi0r+2BYKE1lEyu9oVSPL/USeCf6qvU2e
	 wcHmmGV/xvQbjaR6pfjJy9sTXJs3x1k84C6cwcHP5whN0pC4peDJfS7TtLQWR7k9EyJhD
	 y/jZDsBZxn3haIXr+TuAs+whM/ZlGOyVhFGaSg5SehutoXavAZam9F2RKMnpv+RlJF/QJ
	 w/PnQ3izwPfJERUG0yWZpbot+ZzJEgzQyWU87o1UznJRtpFWL5M4ySb5rUKha9gCM6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1UiOoBoUlwB4Yrn4bhiqZ6JVk8MNuAAGszSNaPmiVp8=;
	b=Zh30fmFLvjaBqPongLkQF0HdH/yK24w266YPdaQVtctE2oLNiVpO58FgKDmpQgBKZGMk
	 22bdPXk9AvWxJb1snU+fp9ZHoW5y2epvHgirEzam3ahViM+iyDNgCnzEK/1A5ya4dp3rt
	 sZiYo7Bp0TvT4fRnBiDBJVr36Tea4+MVa0YqRhpDlLgerRluQniNvqKx0ogoKkTkskLf/
	 dCoXg5fU2TO54M/gZN8rAXsEDexBuHKgYioTu5TMyDCa8rKXJo3q1Fc8tMhjtE+B8i+dw
	 7E6rmg4+yH2bPKTw7E+gOp3VGgYRHx5acbn31zzyv6SASbhVPY1u7WgVKtNhUxRj0dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=iyLNQQnz;
	arc=none smtp.remote-ip=209.85.217.51
Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com [209.85.217.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB254606A333
	for <linux-input@vger.kernel.org>; Mon, 21 Dec 2026 15:04:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB254606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=iyLNQQnz
Received: by mail-vs1-f51.google.com with SMTP id ada2fe7eead31-7db1bb9523aso164833137.0
        for <linux-input@vger.kernel.org>; Mon, 21 Dec 2026 07:04:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797865459; x=1798470259; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1UiOoBoUlwB4Yrn4bhiqZ6JVk8MNuAAGszSNaPmiVp8=;
        b=iyLNQQnzzYEYwK9yBXPn9bPkhIH8HXrTnVIP8RSM9/1qS+0bHCShC9vps5V8JvxXWg
         KRE6h7aJllRxNE5kNoj/eaNFZs3d8w5gECZvHMNz5dk6MZtKZWCDa1esiTqB0yhbmpxI
         VvVhl03fin+cVNlXEUTbkkRzP+xgwfp3qljqQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865459; x=1798470259;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1UiOoBoUlwB4Yrn4bhiqZ6JVk8MNuAAGszSNaPmiVp8=;
        b=ctr+RrUCgAV4ZPLaBdAguPoTFvPblNPNeoa8ikxDt3xLgTlMt57lV1ZnFqukhgY3xJ
         0Kyhnfquh0v5QpWsvi563D3XyS2rkEVrOiADXq2mM5mjBIdE8oIDY+UUBkIlMlW8ApaA
         MFLA9kn1uWnzihpoHmic7XAYouY/6fR9qzsCT24c2t70PMRVZDkPE9x/gxaYD1tyuikV
         IinKixNkM7lMEl6lfvCc9QGHNYHq82ktaOMCdnWdy2UA1RYH7/F3F7AFuyXHx6U8aEUr
         xVi4NsoslQDrMTywkUBdYdPP+XOZkSRVuBA1R134xA0oCw7uVi+QfxkzfsjfcLBsJeeG
         ik7w==
X-Forwarded-Encrypted: i=1; AL+hErF2+bUBxvSswN86WbkoYygNy2lsrBzTbuKLeWswt9DanoZ6n32quDBVUtn7Ile4vqVqd/vw5tNKJXIHAQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG+lrEim+5ExFgH53hS4fk7frGM+GIuCcj+YzP9OrHrUOT4VQYG
	xxRcEyRnDwGZl/W5cwkDzdQWQ+o8WTCqeCiYIElsB1Hr2R9XzZFRvd7XgNauIWFQdQ==
X-Gm-Gg: AZFdTZewGpCh6pOk3SbP7sWenHMKhtMBSAJAyaPRNBz3GpZQmforzVIsrZOjdvOUD+w
	oIk9sVg+PL6PyMDD7tZze5zHXxn4jlrwcUGWsG9g1b9XgUUmftFUvbkQWysg0/PgphSlRmPZYkL
	EupSwe4vckHQzNKXkc7HiBZWnsc9Wng5UvA/cYMCZxpFvbcfAXDfEtCIVR30Yd+Q9CoLb27C9K/
	BFjLlZ3cN2guFgGkkVAlKglbxWTpjLpw2oOrsc1LQVzV9jJSJTJ3LCodKnbNxdjQPuMBdTwbj23
	sczgHH51vwDcUXmhXe9m2Efjda0/K22KrSd8L8ChUgtWqEulO6Z+BHL1EE8H8kvs8xhwGtxZ/Na
	BLNvAJmwD14RAaQGctXjF4sVNQfVmXiyhStEcHTcTwtVccZwg+I+LQ3jMOhk9O3avHweVufu+n1
	RWRgJmiaPvocj0lx73z2TwVgGYwpd98S/92IBmBIvAD/iYVkkE8b8PHgOM+20rLEtpDOhjYIclM
	b2QbqcjNoHUUJQ/pZPQLXwyAYtAXpIBfmfms7N/dmL15fmfBS67PMmlVEWZ7nCPA+T2s53L6GwX
	Rezi/FRMxlR9KzIPDoHfy1lsQoFIQ6GHSPIE/IW6Hye2mtGlOX11dkJXMUPItx03wfRYkdoy2xk
	5CkjkGdiHubY8Ee+43TpUy/cu7ktb0/EJC+ohkwB7mXqNW16DV1+T++XlWC8=
X-Received: by 2002:a05:6102:e12:b0:7d8:70b0:6b08 with SMTP id ada2fe7eead31-7ddbbfe20b5mr113161137.8.1797865459519;
        Mon, 21 Dec 2026 07:04:19 -0800 (PST)
Received: from seobrien.c.googlers.com.com (217.179.85.34.bc.googleusercontent.com. [34.85.179.217])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd908f8bd3sm2324730137.9.2026.12.21.07.04.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:04:18 -0800 (PST)
From: "Sean O'Brien" <seobrien@chromium.org>
X-Google-Original-From: Sean O'Brien <seobrien@google.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Angela Czubak <aczubak@google.com>,
	Jonathan Denose <jdenose@google.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sean O'Brien <seobrien@google.com>
Subject: [PATCH v2 0/2] HID: haptic: fix returning to autonomous mode
Date: Mon, 21 Dec 2026 15:04:02 +0000
Message-ID: <20261221150404.2791769-1-seobrien@google.com>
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
Content-Transfer-Encoding: 8bit

This series fixes two bugs preventing hid-haptic from returning a
haptic touchpad to device-controlled (autonomous) mode:

1. Patch 1 fixes hid_haptic_erase(), which currently inspects a freshly
   default-initialized local ff_effect (WAVEFORM_NONE) instead of
   active effects and therefore never calls switch_mode() back to
   HID_HAPTIC_MODE_DEVICE. It also handles updating an existing
   press/release effect in-place and waits for SET_REPORT completion
   under auto_trigger_mutex in switch_mode().

2. Patch 2 handles touchpads whose firmware persists host-controlled
   mode across reboots by falling back default_auto_trigger to
   press_ordinal when WAVEFORM_STOP is read at probe time, and calling
   switch_mode(..., HID_HAPTIC_MODE_DEVICE) in that fallback branch so
   the device returns to autonomous mode without touching devices whose
   initial GET_REPORT failed or was skipped.

Changes in v2:
- Patch 1: No changes.
- Patch 2: Move switch_mode() inside the WAVEFORM_STOP fallback branch
  so a failed or skipped initial HID_REQ_GET_REPORT (e.g.
  HID_QUIRK_NOGET) cannot overwrite the Auto Trigger feature report
  with zeros (thanks to Sashiko AI review).

Previous version:
- v1: https://lore.kernel.org/all/20261218212411.2729790-1-seobrien@google.com/

Based on hid/for-next (05d8c8475bbbe).

Testing:
- Compile-checked per commit with W=1 on x86_64 and arm64
  (clang-r639965, defconfig + CONFIG_HID_HAPTIC=y): 0 errors, 0
  warnings in drivers/hid/hid-haptic.c.
- scripts/checkpatch.pl --strict: 0 errors, 0 warnings, 0 checks on
  both patches.
- Hardware tested on an ELAN2705:00 (04F3:3377) i2c-hid haptic touchpad
  on Linux 6.18 (v1; the v2 WAVEFORM_STOP fallback path is identical):
  - Verified Patch 1: erasing/flushing uploaded FF_HAPTIC press/release
    effects restores autonomous click haptics (Auto Trigger returns to
    WAVEFORM_PRESS).
  - Verified Patch 2: booted with Auto Trigger persisted at
    WAVEFORM_STOP (2) and no userspace FF_HAPTIC client; confirmed
    hid_haptic_init() logged the fallback to WAVEFORM_PRESS (3) and
    switched Auto Trigger from 2 back to 3 on probe, restoring physical
    click feedback.

Sean O'Brien (2):
  HID: haptic: fix switching back to autonomous mode on effect erase
  HID: haptic: restore autonomous mode on init

 drivers/hid/hid-haptic.c | 87 +++++++++++++++++++++++-----------------
 1 file changed, 51 insertions(+), 36 deletions(-)

-- 
2.98.0.rc2.307.g244b56dba8-goog

