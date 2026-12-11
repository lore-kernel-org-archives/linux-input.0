Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797020303;
	b=0HxdmQGiv6h411tl5mQPvlC/Y2LxsHSYZwbeunlOqD1lspJT55S7KeFxEM1x8/Ly6rVb
	 OS/9NOdFvg9EE29yYPTsBlpZ3XjgA72iI6XS9Ihe04RMevjAh0xN/TwKdxAyQ8Ress2Ls
	 f2vOgxJcydW4rcCxx3y7R/Ks2eUf7p2ZuVYUvzqa3iGb/gta9p1Jbxdqm5L8tuL6CLLC6
	 cF2dKfT74ZLdW6lmBkE0iSbqEPLujNEwcVx9gB9JBAciR+OcjTdHQAFzKDjgk98eMDa2/
	 /3on39Du4Jt6C4xIcJKwf0EUO6nUsNxlGx07+NTeTYn+Ixcb83Zbcc4qyLnCiFa4a+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020303;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=+/dqaC+Ko5LNat7K26guk6v4AjHN/qybKZ4LNafe5sM=;
	b=VuMmymXnQTuy6DC8AOL8HaK/Z2bUTVEv/CIywhD2GnOY0yAUyEZJF3P4fXzYQ72g+lpY
	 5b+3uxkRBXlM1iTwmFYJ6BUaw09ta7GOG1qLk5tJqa/7WNE0LqCFu1gJRw3YE0rk7zOjp
	 J5V3+8d5Wta/UYwzssVpge/KMIbsk8cTplDlHkXgoguRsssIq2fPpFEealjeOsfGVLZEI
	 fnm+YVmrA2dQDwYte0uqd4z85Dml7M2gRYJYM0FNhny787snZobDpEbwe2GEuGMRY8KGK
	 egyrdTMygcvX8iAG20MIdJCNkfwdUttua4U9IQNuJKj9Bbx5lEO3I/eAkLqhdEOI1jA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6BRmiKs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86FAD606A31D;
	Fri, 11 Dec 2026 20:18:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6BRmiKs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797020303;
	b=cmKXQvszkEdrhT2koEM4gTMS+E2Q1qyJbpUUlmEeBl0h2JhHTbDDYg7/PwhuHPCT8Nu2
	 epImREFpoXNV1Q3cBhbVwknIUzO6Nqv9HyuujLHf4Q7h7UhWHFfR6Ddrh7gK9F/PEZs8N
	 Qj+wU9A5zEHrhH1uYsaPyWjEyVIy2LAyW3yhABaAaJ/5jYYOeG7VSoWWq+eB/Mg8vwnLK
	 3YxAlq+HXH9t4HIRq6iNk9a/hjDNsRXb+9dWbfFl93e/RrKIjhRToWjy2Bg4+5Hj/ZRtF
	 m6t9VbhW+iVLZtNJ0HnU2BdvW0hih8yREGnudqvQczB6tUcNkBRhiQHAamjjn620Agg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797020303;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=+/dqaC+Ko5LNat7K26guk6v4AjHN/qybKZ4LNafe5sM=;
	b=XN9RFGldegWOTk6qqEeE+sOfpnA6VYdJITrhDHAlqOt+EHej8ycRhLYaapE/oSH6GBzg
	 ERPd6UsTfH8HIe2GtvyMx0DSUi2n9Oz5T3URhNfSMLRMfpPs0yu6nHKB63247f0aRKPXp
	 3DqzzD2LfoVy3+sHdv+amyKXPNNBV1zyidH636zb6gj0MGgVkM4q2swg9PbZm6CooxxhL
	 zh87BEhj5yfLlldGRk9jrbwEiy82aP5T4XzjtN9zZcPQmqzGyAhdm5EBeao6BazYVfA4b
	 d9VplO05hAzgzNESjY2fosOtvUoEHnoiifvffD8O4yxe8l/tvGoNzz+IoJE38Sz+YfQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DB15F1F01563;
	Fri, 11 Dec 2026 20:18:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797020303;
	bh=+/dqaC+Ko5LNat7K26guk6v4AjHN/qybKZ4LNafe5sM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=j6BRmiKsEYhl8oMkc4IFmnVcnadN5yQQGqYi0OxmgFIlvVz3+5p5A07kf3wFWSYyt
	 bz/8VQ6sj0mINBuh93A5frl1VUnFhZsX7deLDFvrWqJjidl+PrzIIxectme6ybnmQV
	 wgMbcDsvsjxLiR/A1gcWjp8smRAUl7tJrkkCT4GQdMOlni7QPBT9724vRkliTLYHFp
	 b0yGT0ZBG7sR9TMgCUtM8jNjmvHEn4jEqLn5iQlxstehC7KhsPXFVaebOyda0/UCfQ
	 BP1ch0n0c0A2z90Eb86UDaaTdbhUrdmrEivymZciz3iaZ7ucboqD32bAG9GFA2tQep
	 E6s41ktEsg9Dw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6D326529FA;
	Fri, 11 Dec 2026 20:18:22 +0000 (UTC)
From: Andrei Aleksandrov via B4 Relay <devnull+aladex.gmail.com@kernel.org>
Subject: [PATCH v3 0/2] ALSA: usb-audio: Make the EPOS GSX 1000 v2 volume
 ring work
Date: Fri, 11 Dec 2026 21:18:21 +0100
Message-Id: <20261211-gsx1000-v3-0-9eb49797db58@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WOQQ6CMBBFr0K6tmY6BQuuvIdxUUqBMQqmxQZDu
 LstbkyMy5+892YW5q0j69kxW5izgTyNQxxylzHT66GznJq4GQIehEDFOz8LAOBVAS1WSuVQAov
 0w9mW5q10vny2f9ZXa6akJ6InP43utZ0KInG/1SA48FLKosiNVHWJp+6u6bY3452lasA/HkYPd
 HwJWqGx0d/euq5vUVUkxOgAAAA=
X-Change-ID: 20261127-gsx1000-950f29774080
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 linux-input@vger.kernel.org, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Andrei Aleksandrov <aladex@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797020301; l=3137;
 i=aladex@gmail.com; s=20261127; h=from:subject:message-id;
 bh=2aXtu8thbkO4eDGu3kxRlhSyC8td8THQUs5rBCEStIc=;
 b=25B6WEbDWjieAUZz5avu3XL0UC4RkVIBNOqfLNIrdAoXTlYn9zl13Fb9bevaecYKiMGUfy7vj
 GwuWCNEsXHQB3QAO5iQws0p7DyP4c3DdwJUH0dnvamBNY5zcfSm7q0O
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

Patch 1 replaces the 1 dB FU 12 volume with a 0..100 control that writes
the exact values measured from Windows, with a DB_RANGE TLV fitted to
them. Patch 2 answers the ring's Vol+/Vol- in the driver with the Windows
step: an input handler with a .filter callback swallows
KEY_VOLUMEUP/KEY_VOLUMEDOWN from this card's own HID interface only.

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
Andrei Aleksandrov (2):
      ALSA: usb-audio: Add Windows volume scale quirk for EPOS GSX 1000 v2
      ALSA: usb-audio: Handle the EPOS GSX 1000 v2 volume ring in the driver

 sound/usb/mixer_maps.c   |  11 ++
 sound/usb/mixer_quirks.c | 373 +++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 384 insertions(+)
---
base-commit: 486060b97284c95384744f030706f89e1980a46e
change-id: 20261127-gsx1000-950f29774080

Best regards,
--  
Andrei Aleksandrov <aladex@gmail.com>


