Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797070333;
	b=NQHT7AC/mla4fJN00NqrZrz2HyI7nQCrBb/W6oL76HmLy1+6/3U4kKS+vKiHdbDoZqmq
	 UUkopeH/JG4ttxHHQjyD/gohloklAGgWRmRNzDM37QvQNocxUFVbH7F2WIYWbJIebtE84
	 O5ZdwPXAfk8FXjXl49HORAqd9RYbV7ywdO7pkCrupyO3TbsrNBucBwra54EaQgqgirlUo
	 jjAa//mAxdWlRpXrdSca0oBZrG1A3aEiyXFiIO+CpXQauOrrvKqVaihjuq4PCbqxeeaOt
	 f4RdIxPg2mBQH3FEYHw12IYL6PbJTDhhffR3vdkF6JAGq0xZuK4OcrlxfMMWejtTVpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070333;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=BHQjqEfVCyc06d5sefgItSyPHRSdmwneQofnjjuzpR4=;
	b=afmHvBLG/EHUAV7XJdTLihLMnlQI/AcUPQYQLz7mnzsrDqMWpj49xvcGlGwEgi3/J5oU
	 gKiwBiQyfJwFobuGnH7StHLaP4tNLfu5Kg9UjCO4KOlZuROSRD6JBgoQvDqALpd5McuD0
	 PgSwK4GxM03+vAE8nOefg8SkKZ+h4dcXVdbC+ByoCS1Jo0GGQ2OLoyKD5F4elmyNYrNbk
	 fRo+PISRiK/QBAoIhJjbG6REViE/sHpZv9fbDjxz2usUiYEKkQdjFgwqwvj6Ogs8p1Wle
	 pD+0D8eTowxKxN2bZracrxzAt0X0diTgry9SF1A72xquXcfV6VysOTVSGvrSKdWQAbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gSK5kZqJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 009E5606A33A;
	Sat, 12 Dec 2026 10:12:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gSK5kZqJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797070332;
	b=R1omwP1mmhFVS/yxWfacAbylgpGc83jxadJYO7NgV7+B2pKQaniynbQXB5C7W1LRdLAq
	 s5+z+dY7I14MDpt5VuC5xheDyZhc7ZuxSn+dkYHrYQbhtwE5ZFh+ADqiPQukxvifxAaLS
	 EcspbxMSQdDvI9vORKjp71zZyqyEmG9eoL2Po2fMwg9VTkuCDg8QIWlMu9GlTYxWVZN6a
	 yvgQff5k9gZDlKh51o2JP0E41+X9yvmtb4Uj0TCTvsXK91rCXz8H9y7kuo+BG+9mKlwqx
	 NaVeoeClEbsA0nLLwESl0WJ7YtdK8A+6tdz9GHuTCIllz9DjO7Gt5V9WEmCY3oSbg6A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797070332;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=BHQjqEfVCyc06d5sefgItSyPHRSdmwneQofnjjuzpR4=;
	b=VaYHtYcQsFLJlj9nm8J4rSWjLRhJUxxIj6S7FpSPg85TDO9DeGgODJT9NKkGGSebsyYQ
	 o5DvwI0YNy2lA172pxrGphINkp/4Na3iy7e8F7tKoBDmZumfJEfckcfBOOZNPhBtIXGaY
	 xr3A6BV316u10sNTBA3HPyA34v+p2CXnlPgoVcW53yQvfPdx4WK37h/qCApIN7q3vaAK6
	 rUs4zcVh2yQyEksn71mpeyDlCI97CtO241SpgFj81pgHsK4LuCosAOfCqBK+2Dici8zaT
	 4EU4d35u05qfuwuj1oymKRbUonMDsbBGso2viDifts+EFp/MeWvZ1cotsI41CKafKkA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5EFE31F00936;
	Sat, 12 Dec 2026 10:12:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797070332;
	bh=BHQjqEfVCyc06d5sefgItSyPHRSdmwneQofnjjuzpR4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=gSK5kZqJxGMqLYNy2NRQCdbXqnRJONqdM5iitZiqiKoLfFbCZgWU9fvnpjrgRHJ7v
	 MtzMbHoNxUV9K+z9TRJkKiWRoiFF7MwV4N+URTuXX7ZAZTKrS5YhhieRX1Ua2tDfZV
	 U1IhR8aZtBDgP5Fbb3E7kImdFYToQk78dEfzI4+iEtK4F7i3+v1If0xjompL9+5dAf
	 7RsAqk0Bh1q+pyzGV8HnV8wUrz4HtLnJo41eGY7rDRh3tm2qJRuVU6QH7LbVegy+t0
	 71wKUCOro9WynHuP/9q1xpzlrm5EAsSd2Low6Bl4DZapnrZZaDVnKlceNHIBtTLO6p
	 cCvzxVwzp/H0Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 96B3552DDC;
	Sat, 12 Dec 2026 10:12:10 +0000 (UTC)
From: Andrei Aleksandrov via B4 Relay <devnull+aladex.gmail.com@kernel.org>
Subject: [PATCH v6 0/3] ALSA: usb-audio: Make the EPOS GSX 1000 v2 volume
 ring work
Date: Sat, 12 Dec 2026 11:12:09 +0100
Message-Id: <20261212-gsx1000-v6-0-70a833d73e24@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XOTW7CMBAF4Ksgr2s0M/7vinugLmzHDq4KqWIaU
 aHcvQ4sqEBZPul9b+bKahpLqux9c2Vjmkotw6kF/bZh8eBPfeKla5kRkEYkw/t6QQDgTkEmZ4w
 EC6y1v8eUy+W2tP+45/oTPlM8L3xpHEo9D+Pv7dSES+91dUIO3AqhlIzCBEu7/ujL1zYOR7asT
 rTiqDnw7SXI6Knzz048HCE+nGjOpSCdcaYLyj47ueJkc8JrrT12StqXe2rFqeaMxqSysxhy/O/
 mef4D9XjFuJABAAA=
X-Change-ID: 20261127-gsx1000-950f29774080
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 linux-input@vger.kernel.org, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Andrei Aleksandrov <aladex@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797070329; l=4844;
 i=aladex@gmail.com; s=20261127; h=from:subject:message-id;
 bh=kLKe29+JJfsrJIkw3sbl9PTtqE9zvRxIsNbYeFleWPg=;
 b=x2rKrli7GtFaP1rRIhZrnEcYwbV9zUb4tXJvV0W0BPG6J0FpP6qBhydX15O/pcclKT7UtBcBL
 d1MARLWgYoQBtNTDLydNyWuHhZkjXGqWBWJw14kLgTI03D9rpbkGnpw
X-Developer-Key: i=aladex@gmail.com; a=ed25519;
 pk=BRFQEVGQ1X027TItMW+SIsAtbYscopzlk1EJT8Girkg=
X-Endpoint-Received: by B4 Relay for aladex@gmail.com/20261127 with
 auth_id=1663
X-Original-From: Andrei Aleksandrov <aladex@gmail.com>
Reply-To: aladex@gmail.com

The volume ring of the EPOS / Sennheiser GSX 1000 v2 has never worked on
Linux: turning it makes the volume oscillate or run down, and the usual
workaround is to disable it with a hwdb rule [1][2][3]. This series makes
it behave as on Windows, based on USB captures of the Windows inbox
driver (usbaudio.sys + HID, there is no vendor driver):

- the ring sends HID Vol+/Vol- until the volume the host writes to FU 12
  matches the ring position, and compares it with 1/256 dB precision;
- Windows writes fractional dB values from its 0..100 % scale to
  channels 1 and 2 of FU 12, in 2 % steps per ring detent.

Patch 1 renames the DualSense input handle connect/disconnect helpers
so the GSX quirk can share them. Patch 2 replaces the 1 dB FU 12 volume
with a 0..100 control that writes the exact values measured from
Windows, with a DB_RANGE TLV fitted to them. Patch 3 answers the ring's
Vol+/Vol- in the driver with the Windows step: an input handler with a
.filter callback swallows KEY_VOLUMEUP/KEY_VOLUMEDOWN from this card's
own HID interface only.

With the TLV, PipeWire and PulseAudio map their volume through the dB
curve, so the desktop percent differs from the number on the device
display (50 on the device shows as 67 %). I'll propose a udev rule to
PipeWire that sets ACP_IGNORE_DB for this device; with that rule the two
match, tested here.

Only 1395:00b1 is enabled. The GSX 1000 v1 (005e, 00a0) and GSX 1200
(005f, 00a1) are likely similar, but I have no captures of them.

The captures, their decoding and a DKMS package of the same code (in
use on 7.3) are at https://github.com/Aladex/epos-gsx.

Disclosure: the reverse engineering and these patches were prepared with
the help of an AI coding assistant. I reviewed the code, and I tested it
on my own device; the captures are from my hardware.

[1] https://bugs.launchpad.net/bugs/1821496
[2] https://gitlab.freedesktop.org/pipewire/pipewire/-/issues/3714
[3] https://github.com/evilphish/sennheiser-gsx-1000

Signed-off-by: Andrei Aleksandrov <aladex@gmail.com>
---
Changes in v6:
- New patch 1: share the input handle connect/disconnect helpers with
  the DualSense quirk instead of copying them (suggested by the Sashiko
  AI review).
- Link to v5: https://patch.msgid.link/20261211-gsx1000-v5-0-761e5f981bfc@gmail.com

Changes in v5:
- Patch 2: run the ring work on the freezable workqueue, so it does not
  race with system suspend and resume.
- Patch 2: take a runtime PM reference on the control interface in the
  ring work instead of snd_usb_lock: probe and resume raise chip->active
  without runtime PM references, and the work is not synchronized with
  them, so snd_usb_autosuspend() could drop references it never took.
- Patch 2: unregister the input handler and cancel the work on
  disconnect, not when the card is finally freed.
- All three reported by the Sashiko AI review. Its suggestion to share
  the input handle connect/disconnect helpers with the DualSense quirk
  is left out to keep the DualSense code untouched; I can do it as a
  follow-up if you prefer.
- Link to v4: https://patch.msgid.link/20261211-gsx1000-v4-0-3a666a1d548a@gmail.com

Changes in v4:
- Update the cached volume only after both USB writes succeed, and write
  again after a failed write even if the value is unchanged: a partial
  write could leave the channels apart, and a reader could see a value
  that never reached the device. Reported by the Sashiko AI review.
- Link to v3: https://patch.msgid.link/20261211-gsx1000-v3-0-9eb49797db58@gmail.com

Changes in v3:
- Add a DB_RANGE TLV to the volume control (requested by Takashi Iwai).
- Drop the RFC prefix and the design questions from the cover letter.
- Link to v2: https://patch.msgid.link/20261127-gsx1000-v2-0-0a0f20f1a2da@gmail.com

Changes in v2:
- Take the snd_usb_lock reference before vol->lock everywhere: taking it
  under vol->lock could autoresume the device, and the resume callback
  takes vol->lock (self-deadlock). Reported by the Sashiko AI review.
  Tested by forcing the device into runtime suspend and setting the
  volume from it.
- Link to v1: https://patch.msgid.link/20261127-gsx1000-v1-0-833554c37b82@gmail.com

---
Andrei Aleksandrov (3):
      ALSA: usb-audio: Make the DualSense input handle helpers generic
      ALSA: usb-audio: Add Windows volume scale quirk for EPOS GSX 1000 v2
      ALSA: usb-audio: Handle the EPOS GSX 1000 v2 volume ring in the driver

 sound/usb/mixer_maps.c   |  11 ++
 sound/usb/mixer_quirks.c | 390 ++++++++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 395 insertions(+), 6 deletions(-)
---
base-commit: 486060b97284c95384744f030706f89e1980a46e
change-id: 20261127-gsx1000-950f29774080

Best regards,
--  
Andrei Aleksandrov <aladex@gmail.com>


