Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797021527;
	b=WJibSNF0/sJqxuynStGN9SdVTrzUW6KNvTUYr4M4OWxKDATXE0jK/4VtGz2Un5lfzYsR
	 bSV9hbdOFIFi8JalcdBRHNS468D9i3v3DC4rPTZXLx5sTSPqyjirl0hqMSflBktiYd9gK
	 fznwDiM9qk19p53Ic4yvsKgPL/cEQ+3WEF3P8VdtUCIYEdXQzByAlBXSsKPMgj79T7Mtp
	 uLC5KnnxuFkOwbDHu5WZIJkqxuxGy2+1oFHpgR7MoLOGVEIYMAO5UNJJAu8nOOxQT9aI4
	 h/7zU6INekC5DazM+WXfkoCAabL5efvAQdfeNdRehfPYe2wVIEzRCNln5uZ8TM7xuMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021527;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=dDJXjiKVkqnrLnMxEgHj2kUz4FylYnsU9njqrD+PSsc=;
	b=IdHCP16FcX4F2Bjs1hmgcDnQJIPPRnHV2V2Nlx3BtF35DGzQ5qIbSWJZ8yQIRgonqo8m
	 RdbGjNrgMdmwLrrRwO5efWQA53aQfAc8m5Xa17hWXTvJhknMPf6coeyfdp37j3xBZMbZ+
	 TgxOwWXcn28Q3T0klMw8g3sEL48+7cd+TQJtvMcH1abAINWmCHjAKP93zVRPTIW3GoQsW
	 jG1aA9m1EI/4TD7lIqUtQbCOHXWE5vAS+bvr4Vmr03ZuMY50yxuWO/yyeivlgtPFCMjAS
	 shJ0DafqRbY65hNG18mozW6bmb2rvsZQJO70qlva9YwicKuYisIKgF7GgtW836LeM7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KZPLAsuG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14C67606A331;
	Fri, 11 Dec 2026 20:38:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KZPLAsuG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797021526;
	b=xn20yEg9sQeRug3B+y4EFdpQiIhp4OKmGIpal1uF8gqFRO35v70CekMwOvai+Ik02muJ
	 Xavozgdsmm2DY5QgiEy11DpaL/ipjKOs4/NAiucPGUfldUIoF5I4iRU/ZMh07iZQDDQHD
	 Dx+AwTm+1R5SjNdVunU5jhxL3iwewE/6wvasvs305ln9QZsDUuk3JNuF9wWxSAHRf7XTy
	 sXBaynHbkP88rwk8FjjTkuvJ5TjUyW+Dqhr2M1dk35SLJ/Co9tszWZtv28wrYchunludb
	 QiVMNFKwQQJwkGeXpZFzx0Xz+tud4gY2uKt+KZZfKLqvnHN3UO2gXI63X5ooQk2iOlA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797021526;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=dDJXjiKVkqnrLnMxEgHj2kUz4FylYnsU9njqrD+PSsc=;
	b=Hbyz4/0XCH7AGJBvaEvBoFwMzEKXMin0g8PfTZDHukNdaP918Sqyl4VI1nkOGLbDAWvW
	 OcKGJFaQ+uetwhOaUQo8M7SKlZMweEjiOdfnEanHeMS9bS7NzzpLIpMMR+zscbTUX+Blv
	 mnvBPHQTsHAfzADpCHVXL2ES2Qjf2+4k3ckdgIL3pt2KWC8TCP+ZV0B6+oBitsqv5dqqt
	 vOjMyYa/fDwQFP3JEerdL7aVSQd55Gj55IkxcIwuwhxiquToitbTrfCf+bq6zDb5Z5Gt2
	 yOATyFS3LnLa+AsXUxvoabIA2LlZbpPuCjOhzPrTBBDLS7S9aqIU9qQWeyyHAiqFj4Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D198E1F0156A;
	Fri, 11 Dec 2026 20:38:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021526;
	bh=dDJXjiKVkqnrLnMxEgHj2kUz4FylYnsU9njqrD+PSsc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=KZPLAsuGigPuuqFnBa5ICc6vH3tn5XWFf1X6m1AjdC9sCs9pkaeEhjbc6Nynrnld4
	 xDcNBDtjfGl4N/rsI/O5IGN1eKcyjtwodtKdqSQWZxuA75y04+l6THhRHq3xgJhkDh
	 LYOMR5zhkl5TE2goIIb9ddXAyS/yCQFx81uwtVTd8QY5aBpEL6rSMMIm8wAQdvf7rD
	 NLq01D1/hb63qycHus/huAU2YYt6jclHFyX2jLHB5wj4oFi/aXHxhxc5LvNuMClqio
	 drrug3S/wVndcdmc20FZFIjdU39QA3prdudSLV+tYhAzds205+JQvubKxgmEI7TQpJ
	 FxnCLlQ3d+j8w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 32B5552A5A;
	Fri, 11 Dec 2026 20:38:45 +0000 (UTC)
From: Andrei Aleksandrov via B4 Relay <devnull+aladex.gmail.com@kernel.org>
Subject: [PATCH v4 0/2] ALSA: usb-audio: Make the EPOS GSX 1000 v2 volume
 ring work
Date: Fri, 11 Dec 2026 21:38:44 +0100
Message-Id: <20261211-gsx1000-v4-0-3a666a1d548a@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XOQQ6CMBAF0KuQrq2ZToulrryHcdFCgRoBQ5FgC
 He3xQVG4/In//2ZmXjbO+vJMZlJb0fnXdeGIHYJyWvdVpa6ImSCgAfGUNLKTwwAqEqhRCWlgAx
 IaN97W7ppXTpf3tk/zNXmQ+SxUTs/dP1zPTWy2PtdHRkFmnGepiLn0mR4qhrtbvu8a0hcHfGPw
 +BAh5egZBoL/e345pCxzfHglDVCSSULk2afblmWF7pnWLogAQAA
X-Change-ID: 20261127-gsx1000-950f29774080
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 linux-input@vger.kernel.org, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Andrei Aleksandrov <aladex@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797021524; l=3527;
 i=aladex@gmail.com; s=20261127; h=from:subject:message-id;
 bh=icwpAkA1KTv4iAEtWV1P/jAO2JaU/89gK/TrI2efHCo=;
 b=A0DGeBZMwIVc76GRrsuT6VX3IM6/7V6PPJ3n83vgzmNKd62C5BJFMTU+sACtTI4vScgmkOaU2
 FY4DRIXAALIAbfbKUIsMQC9aQ9yxRMYHwqEdYxcpHXuhy2nGnfY7SDC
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
 sound/usb/mixer_quirks.c | 376 +++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 387 insertions(+)
---
base-commit: 486060b97284c95384744f030706f89e1980a46e
change-id: 20261127-gsx1000-950f29774080

Best regards,
--  
Andrei Aleksandrov <aladex@gmail.com>


