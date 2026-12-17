Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797544686;
	b=mMIG/5YR89GJlwisr4zsDnK7IBzw6rEpaQPBm0OogHlknfvFlGKr/uRmXz8dAhAyVz9t
	 Op36jmZG6UnAqEZlbLMj0im1QzWL2PgzZwih6UMFCcjK7EyEaEEXVAuDlB6h2ZUeNAWMO
	 gX0On3CENxTtXh4VxcHbgwPA4vHPAAPoCVvn8tfvHzqqXMncUUQsWnklsTC8giKGFEU8W
	 UcN2PehZNyJPwLhDhfeY2CWvfOsP1NoNi3PvFdg5xDYr5uzF4WBbZyv+oEFZHKmJPmpCW
	 zzBzUCxR87UShPgQVmmgQYo0bLmHQfVnsrvc+buLBclxys97R3mUtCjWh82vc+4icmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544686;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Report-Abuse:Feedback-ID:X-smtpcorp-track;
	bh=8JIMNnpE2TFxdqvMehnTRwfJuirRRn5vQMEMKFz71tY=;
	b=jV7RCYjNvSg2CZnXTSHRspCnn4yCS6LQAqjzO25V78YaWHd7Q7OdoAs/Il6iFTw1nFhO
	 4w7zwf18ilyBPDMYXgu6NA+s0eLvU/xb5TH2iKwEzFlD8yI7rFObolWH6ziahWfoTs7sQ
	 gHUwdpQLHwTYS4Py2e/f9VEok8g5bIxeG0Z/hUmEIkND3hm/amwNaNZfTWWuL4JjdWpF5
	 ljhqpQ6UnOEo9lmNSCwoGxHeIO8WVDIS/+4aoStvT16mB8CBwLZTcdrWAYgBnTEyCf8dy
	 lVgW6V7PnxxR0gOErLTQK3BWHChbP8Q+BL0ICLTYPXKVKTltuI5qHSk3AcEYVzqkNGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schn.dev;
	spf=pass smtp.mailfrom=em1293540.schn.dev;
	dkim=pass header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=YZQ5HKT2;
	arc=none smtp.remote-ip=158.120.83.102
Received: from a4i870.smtp2go.com (a4i870.smtp2go.com [158.120.83.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6807606A32C
	for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 21:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6807606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schn.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1293540.schn.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=YZQ5HKT2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schn.dev;
 i=@schn.dev; q=dns/txt; s=s1293540; t=1797544678; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=8JIMNnpE2TFxdqvMehnTRwfJuirRRn5vQMEMKFz71tY=;
 b=YZQ5HKT2lf+H7GmbAGg4iEE1mivOHAWPZe7hGd/W9G1dkJVrSmZGkbX7uoABtC5aR3n0p
 VzFDTQwXEphaVG9693lwcEoKGs9gfu1Id5S6dYhwW65hmmpS66VszBt0oe3D9vEPukv8pzY
 4BBXXJ9YLOhdlUJ7twwDnMzD8Vw/iniQIEX6KeZ9zdMIBPA08jDfAzDr3+3KBKYbE1a6mMB
 bdHeB960qcXLsktiHnxBXkDsmfRXaRNTrAaqb4iJtw0AhxU7dh9h0QBsEBJARyNjMV5R9JE
 jsreVQGnEvEErTnA3fDyboZbW2NEgRSIyryuzKZQ3WY4Y9d0GeNhovo3LBEw==
Received: from [10.47.251.38] (helo=desktop-sofia.tail6da7e8.ts.net)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <sofia@schn.dev>)
	id 1xeJU4-FnQW0hPymoy-JUmP;
	Thu, 17 Dec 2026 21:57:56 +0000
From: Sofia Schneider <sofia@schn.dev>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sofia Schneider <sofia@schn.dev>
Subject: [PATCH v3 0/3] HID: hp: Battery naming, validation, and suspend/resume fixes
Date: Thu, 17 Dec 2026 18:57:49 -0300
Message-ID: <20261217215752.707057-1-sofia@schn.dev>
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
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1293540m:1293540aeMqBQq:1293540sksXP9BU4j
X-smtpcorp-track: IH7OkKX7pzNJ.TI9XUiXfNPNw.RS8tHgiz7Dd

This series addresses three issues in the hid-hp driver on top of
hid/for-7.5/hp:

1. Use hdev->id instead of hdev->uniq for the battery power_supply name,
   since the HyperX Cloud III Wireless dongle reports a hardcoded
   all-zero serial number ("0000000000000000").
2. Ignore out-of-range (> 100) battery level reports.
3. Pause periodic polling across suspend/resume and disable work items
   on removal to avoid failed raw requests during suspend and races
   with concurrent resume/reset_resume during unbind.

Tested on a HyperX Cloud III Wireless headset across system
suspend/resume cycles.

v2 -> v3:
- Patches 1 and 2 are unchanged.
- Patch 3: Add a NULL drvdata check in hp_raw_event() to guard against
  reports arriving during hid_hw_start() via hid_pidff_init() before
  hid_set_drvdata() runs (reported by Sashiko AI review).

v1 -> v2:
- Patches 1 and 2 are unchanged.
- Patch 3: Address Sashiko AI review feedback on probe/PM races by
  calling hid_set_drvdata() after hid_hw_open() succeeds and checking
  for NULL drvdata in hp_suspend() and hp_resume().
- Patch 3: Regarding Sashiko's remaining report about hp_suspend() /
  hp_resume() racing with devres_release_group() in hid_device_remove(),
  I am still fairly new to kernel development so I may be mistaken, but
  from looking at hid-core.c and other devm-based HID drivers it seems
  like serializing HID PM callbacks against driver removal would be
  better addressed in hid-core rather than in individual drivers. Please
  let me know if I misunderstood and this should be handled differently
  in hid-hp.

v1: https://lore.kernel.org/linux-input/20261213075115.553207-1-sofia@schn.dev/
v2: https://lore.kernel.org/linux-input/20261215193546.134076-1-sofia@schn.dev/

Sofia Schneider (3):
  HID: hp: Use hdev->id for battery power supply name
  HID: hp: Ignore out-of-range battery level reports
  HID: hp: Pause polling across suspend and resume

 drivers/hid/hid-hp.c | 46 ++++++++++++++++++++++++++++++++++++++------
 1 file changed, 40 insertions(+), 6 deletions(-)

-- 
2.56.1

