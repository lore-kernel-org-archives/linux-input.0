Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957965;
	b=BNnyxHCPEt60E+OmcIomFBWJwVv8Wr+w3OEbf3faGCOYA2XtLJsgqLO2HMzbiJKMJg4e
	 PbWT7M3EOiYRwwYKaKCDW33I/v/GaXYh+ifoTx474+c3cKytbJ0zZ5voulRIzGNOsurhW
	 XcaKQyGcj38wnhMY9Ub3aKzbONQ7ZaTer+UoknAjlZnl1oLd4f29ozF2hp74Ji5yVSt/Z
	 WcmDGjgIA30op9hCw4jTHOZ5o7Qmbra2sqp9zL/3/Z6wtsbp3J+y/uDUW8YaxMS5mtJXN
	 EcDY7tzu7gZIW3pZ4Mf7sSkhsVOICCqfYnjNBxcUkTforD2oU+d/CZvWnvTlwtKLkkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vYYNoDzIFHdFg56qPfvKVYtd39Z0T92zLb0iLjBMeXk=;
	b=JQXcuJfb7Tc3+xHNSDwsF8oLEt9ylO0PBb8Z9ZQq5A02P+liyo5W4OuxroPl3uUsTgHJ
	 Wt8k9eoaFWYv3SjHTP9/WcyFv45uKoJOMsFuz3dQ03q8GnepImrSVofvFF3/aTWn5ytLB
	 b5n8Tgu1YsHWe8wj7/ss6z7/kj9CWGkBF1jkA9NBOfE3S3qpETYQatwiQoPbDIOZlXrKE
	 O4fsCHzIfH7hjg1U8Q1xTQ0e/jGjLCc8x0sPMhFE/U2eRV3IXbqdSLLyV47RVXmIJrEFg
	 yYdP5zGB21NBBB6i5BGbPoSfv3AYTLiVSqoyv7XFz7j92UoL7LW4v9HB11Ix0rN5wZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0o8n9LY8;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13079606A31A
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 02:59:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13079606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0o8n9LY8
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b86bbbe954so50805a12.0
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:59:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957963; x=1797562763; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vYYNoDzIFHdFg56qPfvKVYtd39Z0T92zLb0iLjBMeXk=;
        b=0o8n9LY8b59Ajq9Zi1TfMXwwNTafJXulEr7PEMEDbFjECP4OqscJEfNsonzuHyzUUN
         2MqNX8vikNYstQFaY7TE78ogzn8UWsIANgJF2tGuhqyxiiC+/1XiON1if/8tre4Xjkvl
         hPgUO55KFqVf/rE0uTHB+YEBzpzCmHTaBMgAuCXWmiJylD3sNrJtMnBLX/BhBHlUMmRT
         BCrbTJCjNUTBQvrosXSwKoZhOronEfG4fy2IgwICj9eakLQuuoR8PuSXTjzswvWjvANe
         R5Nr/AkkvuD6hZwVBoMQD49esIxTuFeNW6qEGkppah0wMvy0YNjlgAp3VfFpPEWEgkPX
         rubQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957963; x=1797562763;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vYYNoDzIFHdFg56qPfvKVYtd39Z0T92zLb0iLjBMeXk=;
        b=hnLDzy9RSg3lVbuJJO38ttGnBzdLD5A2L2vw30+ZIzEM7aU+lLZXhhT4neFxW9OGkW
         wBQ0HAo5UW8VjBJjuitxXM65YGCJ3KH3HvavBIQ1u6JOSVd/zah0C0b4c53g98NfplN/
         mvZQdB6n69Il1/9y1VZK+b351barjddBAYdmSrnVzXF9ZTRAOEFbwBWGyJ8TiMxsk+/e
         LWIAsWK75bn2wHucUhcNUzH1jWZb2eA0LkWFAtO4Wxg712CqFVV/XuTYHQIE9lARI/l2
         H7Qtw+HxJMAJXI8zV0B48XzVL45ymEOl2XOs1DpjjESfcd7g8jMyNh3reeNKueHbS9Sd
         QE4A==
X-Forwarded-Encrypted: i=1; AL+hErG4p3nlkOKXQWLY3oN8DixldczuIjlSpelcp6AIBZbiZmaorMrxu54ZpzhfaF1ZuE3KVjkvlLNKWjdXTg==@vger.kernel.org
X-Gm-Message-State: AB4q+uG/K6hkJhFmGju21Otpy5MbNtpY5ogDc/dsW/yKALqcL3CVr7FU
	XgmB3UyzTA/tCxLkqqazVU2D3SQGQ+/3RNsFNqI6bkmOaNNuXht889Y1
X-Gm-Gg: AZFdTZcEV5K/MFZjQyfjU9ZYXI4Z2cuNeC2jsRqZlxb5HeKuzszvf3xlZ30Kmc0n9o2
	3dmd2ky4MWBdm8JAx7MYl2OoYDcwKjYNzaCQ2w0BvQ+aTbYtpCCee4CnY36CVcoU+hItUmuJtrd
	JtJYg1NW9GR9cDZ4tna36JcDWt3vQCQiPW1+1m/bxut2rW8vSjWN9+VRku4yhyHZCGGuiFWXaTJ
	BlH6nPJKnaBwiwYNoYW0H4DbnTRFDzrBbVECuBIaPmo+DfPmsNph02UHPrIQq4ABs8eXZQwrAB3
	TgdeMisLe2SsvB+NdclyhdtmFbkVJmsYoxAXCxF3i/5eVxA8wK9PJVaoF0HDA1cnm1MpC5TWn/i
	Egwbe/D/X6/NwPZzltzHJYw2CnxuMO1xVOTpPSMPN4RKjqHQgb/ChxZnUtnrZKXgy50IiMRv1EH
	pOcBcDBBv79/s4W5or9rqcm7tMmg/xSk/J9cBXtkW0RIsPxdo1OHuPHkJ/2G3ik3zLwVe9/utKA
	H0Mxvcn2PM3kywb5tkqvVmWAuZc85R3DuP/Kg2y+Vwu+Nb5IYFu8rat7j0+fi+GAcQulsBl3c60
	EAl1t5/OK6D66xpurYowpTu6prNJqR8LvaQ6j3xOHTPs+ffroR9Sg8nfTMw+llX03KQygPEMNsj
	snKEzfzU=
X-Received: by 2002:a17:906:ca44:b0:c51:4fd:1aef with SMTP id a640c23a62f3a-c55d10edaefmr69208866b.2.1796957963389;
        Thu, 10 Dec 2026 18:59:23 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:22 -0800 (PST)
From: =?UTF-8?q?Tomasz=20Paku=C5=82a?= <tomasz.pakula.oficjalny@gmail.com>
To: jikos@kernel.org
Cc: oleg@makarenk.ooo,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tomasz.pakula.oficjalny@gmail.com,
	yfzhang23@stu.pku.edu.cn,
	me@cherr.cc,
	info@w-valzelli.dev,
	alessandroturnaturi@libero.it,
	lemon.xah@gmail.com
Subject: [PATCH 00/44] hid-pidff fixes, new devices and refactor
Date: Fri, 11 Dec 2026 03:58:33 +0100
Message-ID: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me first apologize for the size of the series, but half of it is just
code refactoring without changes to logic. I split code refactors into
separate function-by-function commits so it's easier to follow and spot any
possible issues, though after testing, there shouldn't be any.

I'm reposting fixes from other contributors, as they were posted when I was
already underway with code refactoring, so I had to smartly integrate them.
They are all front-loaded and CC'd to stable.

William provided a workaround for VNM wheelbases that return an invalid
block load report. It's a simple fix that manually captures the response,
fixes the report ID, and reinjects it into the HID subsystem. This is gated
by a quirk so it doesn't affect the generic path for devices not listed in
hid-universal-pidff.

Finally, the code refactor was needed for further issue-hunting, be it
driver bugs or issues higher up the FFB stack. I decided that all value
assignments should be performed in just one place, which will be easier to
follow and will lessen null pointer dereferencing.

Some other common operations were made into helpers as well. All this
enabled me to finally rewrite all pidff_set_<>_report functions to clean
them up and make them way easier on the eyes. I found myself often having
to "compute" what was happening with value assignments instead of focusing
on the PID logic itself.

As usual, I added some of my magic touch to some of the last functions that
weren't blessed by me previously. In all seriousness though, I strived to
make them easier to follow, as they compacted a lot of logic operations
into very minimal code. Something like pidff_find_special_field was always
a pain to understand during debug sessions, especially the
"enforce_min" behavior.

The last change that needs acknowledging is moving all "special fields"
to be contained in pidff_usage structs, instead of just hid_field struct
pointers. This was done purely to align all operations on HID fields/usages
in the driver and only use one set of helpers for everything.

Shengzhuo Wei (2):
  HID: pidff: fix undefined shift for infinite duration
  HID: pidff: bound the unit exponent rescaling loop

Tomasz Pakuła (38):
  HID: pidff: Remove PERMISSIVE_CONTROL quirk
  HID: pidff: Rename FIX_CONDITIONAL_DIRECTION quirk
  HID: universal-pidff: Fix debug messages
  HID: universal-pidff: Completely remove fuzz/flat
  HID: pidff: Simplify error detection in pidff_find_effects
  HID: pidff: Automate effect detection in pidff_find_effects
  HID: pidff: Use bool types instead of raw ints
  HID: pidff: List all missing required reports
  HID: pidff: List all missing special fields
  HID: pidff: Clean up special_field searching logic
  HID: pidff: Add/update pidff_usage helpers
  HID: pidff: Add quirk helpers
  HID: pidff: Add hid hw helpers
  HID: pidff: Keep track of device's max effects
  HID: pidff: Add effect count helpers
  HID: pidff: Move special fields to pidff_usage
  HID: pidff: Refactor pidff_find_reports
  HID: pidff: Define attack/fade max and retires
  HID: pidff: Refactor set_effect_direction
  HID: pidff: Refactor set_envelope_report
  HID: pidff: Refactor set_constant_report
  HID: pidff: Refactor set_effect_report
  HID: pidff: Refactor set_periodic_report
  HID: pidff: Refactor set_condition_report
  HID: pidff: Refactor set_ramp_report and set_gain_report
  HID: pidff: Refactor set_device_control and reset
  HID: pidff: Refactor fetch_pool
  HID: pidff: Refactor request_effect_upload
  HID: pidff: Factor out request_effect_upload status check
  HID: pidff: Refactor effect playback
  HID: pidff: Support Effect Start Solo operation
  HID: pidff: Refactor effect erase
  HID: pidff: Refactor upload_effect
  HID: pidff: Refactor autocenter
  HID: pidff: Refactor check_autocenter
  HID: pidff: Refactor driver init
  HID: universal-pidff: Add support for PXN dd wheelbases
  HID: universal-pidff: Add Turtle Beach VelocityOne Race KD3

William Valzelli (3):
  HID: pidff: Fix negative saturation scaling
  HID: pidff: Add FIX_BLOCK_LOAD_ID quirk
  HID: universal-pidff: Add VNM Elite wheelbase

Yifan Zhang (1):
  HID: pidff: validate effect type usage indexes

 drivers/hid/hid-ids.h             |    8 +
 drivers/hid/hid-universal-pidff.c |   49 +-
 drivers/hid/usbhid/hid-pidff.c    | 1179 +++++++++++++++++------------
 drivers/hid/usbhid/hid-pidff.h    |    8 +-
 4 files changed, 735 insertions(+), 509 deletions(-)

-- 
2.56.1

