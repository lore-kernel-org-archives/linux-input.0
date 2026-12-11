Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797023578;
	b=jiipwe8KtM3yLEcg18qUeoyiE57HmCc0mm2jFGD7m6ui4kpG2ODiDQ7pIx1/yWoUt2/Q
	 dxKGPHSzNfLG52MvHt4JIgHpTdLsBipksAdB6W2o7SQegQ/Arw/7Vj42jWbBgIesaLws2
	 8KrY8pkda5D0YqxX0HU5R/EIDmCA04tX8Us8nkKOIaM+c2Y4pjt/QFoJSKBYdoFQEFoof
	 SYn3WjqzFKq61G/f6s8Ljc/kmdn6v37GjPJPIgu1vgt5Fav6XAaeU36z416fqfsu7JILi
	 w0tAgvj9/fw0AIRsiXLZv7YlcEin9w+C8f6zkGjQ5hwMzKQ86ozwYapqenLaENKxokQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023578;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=XzconQMCFgSYMKrirIDO/W3dfWQ0eeFRt9eRDBQhW20=;
	b=PvsJevWxfdMvd+FtmELD62IMSBZWHuHMm8MnldXXSABvj3aM58DEMwjfhjtT+mxypkkW
	 DmLmzv6karaZrI1/e1mwJOmE4PdN90wPtjZ/LwmrWovAGrZTOryN80cpjAhvKI7v4bWFe
	 ZPxibnBCA2rdbs5sMozMWtvcC9NBB74ZssIFMWSWdXI3f0CsYsmUVOeT4IBhomy2aRJ4W
	 /1ROh7zhniLNPFMu2kO7ZIwGWCG/LnqnHPzfMmfok1vVVTGJw5VpvBP4H0UQ6KW43Q8KV
	 bOXL3aZhqXT79zh/vEAlHxAxbzPq/LR7CVMCsiB67K5bUxKKFLKsPTyBzqFIjMpbFVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RYyq2pKR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6980E606A31D;
	Fri, 11 Dec 2026 21:12:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RYyq2pKR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797023578;
	b=kBopzu2kJg8i8r5GlDmpnJAmIG48vIuSpmMj/zh8TzvH/ZEDRp9rkw0tKfLWRdyYcJIH
	 YSDrZptrd3sRjH+iKQBBltniD6M0KIJ7HKTKg+a9dGRjEl/OMuKaK87Wj/5ZM3o9a+dhN
	 FgG4qLpsYWh+yuFmkp9Ke870PdtZJuahDrgnOh499OJSloybmXbrUfNR4+WEAvPUa0L+Z
	 BQ/GXqQGWYqv+U+lDLBhqQx/nOLDi+zL2OMYgWcjKz92FlwbZdMK8qfys1BVetZsIL30v
	 W8OYgZn+KrBT112SWvP3eM9Xlw0O0oUFzkn6ZQw+WQYRn4IFqDTGSFn0G5mwzSCj42Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797023578;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=XzconQMCFgSYMKrirIDO/W3dfWQ0eeFRt9eRDBQhW20=;
	b=VhIV4kLv9DVi2ZD6VpvY2HxCCxC897xOvcT9K5t5qvPHZ2+/auY1XpczXJ603cQzwPJA
	 3/TcmKqz2qfn32csQgFvs3DDFxzhyJc3qng9/g9mKxPaQGRN4EK/o7Xg4DLLWKAE+C22e
	 qLvJl13BIwgSfRnOR6BgrA4MW5LPNusyr+ZVTE6ugcCgtABsVGqE8s5ek9OpR6bMrd4ca
	 AnNYOcs1wCIc0xPIzqP9zwxG/x9WAtlhSvkKRmBteDk1egGRWUsEKxweLcSU/aQt4Dy3z
	 cWR9D/ct3X+i0fG+MlpUvlVAldshcFu7VIT86O1tjm/HuVQYVL+g29AOv46NB5AynBA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6CCF21F01562;
	Fri, 11 Dec 2026 21:12:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797023578;
	bh=XzconQMCFgSYMKrirIDO/W3dfWQ0eeFRt9eRDBQhW20=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=RYyq2pKRXRmc+GnrveeQ+N8BKSCH/vds6kmtM1YWRIkjfHAYAPFjhnMkQtKAvdM7f
	 RCuE/vGh+6+0EaCjPCGb8vMkSA8UdeD35MB+kWdZxPJjcy30gjXBgfblcLK4Sj2L99
	 mCM8jFrtlduayKWAPnEbxe4+HrCd2lIx/4vOnmT2MWLBHChtUJ9KHTccr8p7HJ7EO3
	 yL6tYGw+rUO2DlAeJ/ZIKubRsbotO21VneXIp7xqDSMFQKVbYZ6887vaQvdsaRMca4
	 aPRALikhd7apctxa31ABOf3yOIP/Ozppxj3o1sMRS6SGG0UatuffzOVsOoiRN6cMoW
	 kmp7j2K1fZ77A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C0BCB52AA7;
	Fri, 11 Dec 2026 21:12:56 +0000 (UTC)
From: Andrei Aleksandrov via B4 Relay <devnull+aladex.gmail.com@kernel.org>
Subject: [PATCH v5 0/2] ALSA: usb-audio: Make the EPOS GSX 1000 v2 volume
 ring work
Date: Fri, 11 Dec 2026 22:12:56 +0100
Message-Id: <20261211-gsx1000-v5-0-761e5f981bfc@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XOQQ6CMBAF0KuYrq2Zmba0deU9jIsCBWtUDFWCI
 dzdgguixuVP/vszA4u+DT6y7Wpgre9CDM01BbVeseLorrXnoUyZEVCGSJrXsUcA4FZBRVZrCQZ
 Yat9aX4V+Xtof3jk+8pMv7hOfGscQ7037nE91OPV+VzvkwI0QSslC6NzQrr64cN4UzYVNqx39c
 ZQcuPQSVOiodN9OLI4QFyeSsz6XVltd5sp8O/nHyeSEy7LMYamk+bg3juMLnIKzkFgBAAA=
X-Change-ID: 20261127-gsx1000-950f29774080
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 linux-input@vger.kernel.org, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Andrei Aleksandrov <aladex@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797023576; l=4389;
 i=aladex@gmail.com; s=20261127; h=from:subject:message-id;
 bh=n5rTWJFULpTb1ncfISgI1sf5oAj/hSxCQWEDVxH8ZMw=;
 b=B2lBtyPvGMnzvWFRnmxxzixz9yfT2I7TliyuCX0mH7c6PSz7DMwgT+6NE1ih3qkSTm8HmAz1A
 3ZPl37o2LaQDULHNsvFi1yPKohl1DnQhl0++idpfNA7IoruLSnQN2SH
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
Andrei Aleksandrov (2):
      ALSA: usb-audio: Add Windows volume scale quirk for EPOS GSX 1000 v2
      ALSA: usb-audio: Handle the EPOS GSX 1000 v2 volume ring in the driver

 sound/usb/mixer_maps.c   |  11 ++
 sound/usb/mixer_quirks.c | 416 +++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 427 insertions(+)
---
base-commit: 486060b97284c95384744f030706f89e1980a46e
change-id: 20261127-gsx1000-950f29774080

Best regards,
--  
Andrei Aleksandrov <aladex@gmail.com>


