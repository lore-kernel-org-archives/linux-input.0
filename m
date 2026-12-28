Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798480775;
	b=46ocS8Hg1aP0N90sBRROd7tLsNXltq5z1AU83Uvy+raxh6LyWdqqC/xzo9Ij1WcTHlzJ
	 eE4jY4gnrOpM+d69nRGH4W5dRgfzjuTKuYFBBGODz34kB440aUB5bACFz0/kLYvOQ9QnU
	 hAtdyGC5qT4Jq8VE8loy7FA/yCli0rLF+/7L4r/L1i42C4FB1w0/xfYYj2kK3ZUTKppn8
	 7whbWq8rmc6sYILn2MbW4cmrTA/MCXhhyIiX9RaC2d4Qq3cgS7yBsAgPa3OXyjGmKbnWZ
	 rwWldGXuNcj7lIAfeaLUmC79KbpGgry3z0vfIHmG7teg5+96TDscdXNxzKkkdejwEzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798480775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=TbAbFddxL0QyONtZKNcjx59WBvjEN9e/CY4w6814GM4=;
	b=iGDeRIUWC4Mqcogbey+7nHrT+nfRA+NylyUDTOALgDDxRB+IWcQere+6IoBdzZCR+Y6P
	 SQ1KWT15rrhg6yIpeqhPzsaB5yshAP2lcf6geUVnHhFxHk6u1qhB3D223lyJY8JTkuXF7
	 KvY3ni0vsTGYBV473jv0Mqvhq/9GGCWLU27vF2BlP5LeR1hHSCyAEnGUF8DN7hZBcTzUw
	 gi/tYJl/i2SwuVGqN2vDvrhIuzliHvDZrvfxFCyXyE0DMxZRLAf/am6Yi848UPVJ44PUU
	 IszXezSZs5hNY9A3qNP7zb81SXi6Rsx6wur3Q8yQ4yb1K7MlGq4BqsVb1Jib0MOSxxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hKyaRz5I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA866606A31F
	for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 17:59:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA866606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hKyaRz5I
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso9214742a12.1
        for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 09:59:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798480773; cv=none;
        d=google.com; s=arc-20260327;
        b=bnbmAhaw0lEAZ3L0+pkRiucMshVVLhPd515c4W+XywUz0py9lvbz2B1Pz435RUkxuQ
         GmElyyAK/MNtIlkjN7QdqCQbGU3f1ZnoNzoOMGDTvGO2iQSTOxEWcEfEiMO4fRmNvpyN
         rphwE9U4hSyPRdixk1xsGQ8m4LFKLsRsVOu5FeF3YJH1F+hYyvKuZ7EdR4sRMkY1qSLF
         sHpHgXyA+3G8QLlgTH0PQbnYlIV+yqYIDbFBhQ7dhbtv40zKzT0tYq9819548ZR3W7Qh
         LApa8rQKpxDRzBnVQSDFgXiqfjQm8B/GJXITzY6DCd/xUPy/fYle05h/zVulEmsz+DMt
         IGjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=TbAbFddxL0QyONtZKNcjx59WBvjEN9e/CY4w6814GM4=;
        fh=6SojDNOdUsx8BldkslaKZXO6doGA9uxt0tQnHsnNuOY=;
        b=Q8zcfpzz1FwGHIhx4J/O0AQanpEXIdCIgAESlBW55kXjm8e+yC28Ijn0BZHSQvi8IN
         +2jeACw5ZhcBD8ORrmM3oSjhGRrCxEI4dP+H6GSglV3wFlHsqlxebMWvR4q1vkG+JqQD
         tm1JlfSXGINWepBwUU1/C1yv1stcNqrRlAaCT9RJlnpTJtfsJ/sJcUFthittirI8mZj4
         YpiRXBs0QhoRhmhXmCpr7UUqKptnH8AoatMllXocwFRCseX+PGmOaYARxs0Vng3XLA9r
         elFxBBGO6igdLG6FTY7fGZKzNWsgbgf7vKAf8gf4txZfQTiqeQ8cmU6gfB+5HtX5hnng
         tD3A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798480773; x=1799085573; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TbAbFddxL0QyONtZKNcjx59WBvjEN9e/CY4w6814GM4=;
        b=hKyaRz5IX+fQTNI5zmsb4vIkIHLY+AbtuEuADkO/z6RDcJv/q8reKaIxtWarG+qq1v
         1ZUuhBsknD0mEJQoJIM5mEb752GyztYLPBegVyAKRugVQqV5N8My+4wVfyEQt3rpCUyG
         chSl66w3W9RgozedMLylTqwF8Nz1Qq2ZHzNl7ccjikZiFzKvkfx4gteD+l9rebM8UM2z
         4UPKZ8jaEa0ZCvaj4ERlZwCC4dnOqj1wNxRA58vts+kTsMaBXbADyMEt0BiZFlsPSibF
         c+O7fCKkWYz/L5B0bfcggs7lXYBIhCNlT12zyMK+FJNWePoEkH9gtfQEJCtvMnSV8I/n
         UnPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798480773; x=1799085573;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TbAbFddxL0QyONtZKNcjx59WBvjEN9e/CY4w6814GM4=;
        b=zT8Mcf7/xvTKnf2PiT9uC3TxhkGCymX951Fbet0Mlurfx0ZNo3sEsqFnQRmH53SjGL
         SeDqow3/iSNDyqR6fFIfZuc46X1cJ7tjdoxdJ7bwwkIHpB7a5UZJU9hgg73vwym5L010
         xti7YdIbVnnW2EI2sBSC59I1QRpKV3Aszo0eLftbXxlesUSXXBXCueGCg2E+dYPYdnUS
         vUOZQ6Adrh+BKyQW96BAaigHq+Zhx+la6sCjhf7oS75B40fJVZZBe1CSIkSL536QIP6e
         odGV3+BdsA+90SXQeoPuNwacAnklfCJ0pNU3cqcqhBYuuoK+SE9vNniLB6+LLT/CaTjD
         Ux4Q==
X-Gm-Message-State: AB4q+uFAF+7G4HKPxfDx7SWbjdUTkc8GI3lPwlhjQoIe8hLU9AK4kcGE
	GOlOMfPXJv4+RKdEKhfMpmfBbA00gPmNHcJD9DEZL3mqVJUxcW4r0Bszkbu/8BXsw77pI+4eapv
	3mN1rlR1gh8N/j4WVVCDF/QoeEcG/bDL08hMwZzk=
X-Gm-Gg: AZFdTZdOxupZcxwjcUBN34C0g4C5QIW1ZQrZaIRANCGZMxlkQnodqkdEIvnFY7ztkx5
	KQe+5YFcmEhojKMaOMDlmRhVLHDaC8fnjhydy2yvJnWnelSG7snyaOris8BxYctnF7vbVqBiwcv
	W5SWERiaHxMJx7iaUDMNkgRwOX+NMC8mSXppy/JIN2wU+GStibvQX7kMyvuZOC4cQn8jlWwFVH7
	QRWNPi5ndICgRUtvwWF5thXsscvofG/GWmxL6IkiZAAsTdCNRUalx50fcZ3soyEz+Wg4m0ccm1V
	GBQ3BdDHA0dka8fx6wxz/Kyb59C6kan9TUMCCxz3q8xvy2EecPYaU0PKmKA57go3tvCE8YDdMU9
	s94NG1twVPNX9i/oN9I3t2XBPV1jNhgsOF1U+Nf4tpQZEFfbkHA7gujQ1in3yJNwMLo3++qNNTu
	QAmaMM1AOro3u4mKMurnOU2LI7s0z/5Xgaj1t06R4G2Svq5iwiRa33BHgh+ndS0Fw2h+tVh82pG
	mIVrmfQrVDVsHmrSCY8qMNtag==
X-Received: by 2002:aa7:cd6f:0:b0:6cf:c421:42a with SMTP id
 4fb4d7f45d1cf-6d26403f242mr8955271a12.5.1798480773230; Mon, 28 Dec 2026
 09:59:33 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Zara TEST <mahonaki.testing@gmail.com>
Date: Mon, 28 Dec 2026 17:59:22 +0000
X-Gm-Features: Aa3M54o1loZ-K2cfynWnRNB2lwuhqtF_LvPcvbwk_-kRZDyOMDDu7FoYD6BLKmk
Message-ID: <CAFYEASv2TS=PUyk85fNrK0qQrbuOxdtPJvj_gLdg8tRUpf63jg@mail.gmail.com>
Subject: [BUG] Synaptics SYNA2393 (06CB:7A13) phantom finger contacts on Dell
 XPS 15 7590
To: jikos@kernel.org, bentiss@kernel.org
Cc: linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

I would like to report an ongoing issue with the Synaptics touchpad on
my Dell XPS 15 7590. My laptop is currently running a dual-boot setup
with Arch Linux and Windows 11.

While the touchpad functions correctly under Windows, I experience
intermittent issues with responsiveness, cursor movement and finger
detection under Linux.

Initially, I suspected the issue might be specific to my Arch Linux
installation. However, after testing with different kernel versions
and reproducing the same behaviour in a Debian 13 live environment,
this appears unlikely.

Further investigation using raw HID and evdev recordings has revealed
instances where the touchpad reports multiple finger contacts despite
only one finger being physically present.


Hardware and software:
- Laptop: Dell XPS 15 7590
- BIOS: 1.35.0
- Touchpad: SYNA2393:00 06CB:7A13
- HID driver: hid-multitouch
- Transport driver: i2c_hid_acpi
- Intel I2C controller: 8086:a369
- Distribution: Arch Linux
- Desktop environment: Xorg / i3
- Libinput: 1.32.0

Symptoms:
- Intermittent cursor slowdown, jumping and loss of responsiveness.
- Single-finger movements incorrectly interpreted as scrolling or
pinch gestures.
- Occasional incorrect right-click registration when pressing with one finger.
- The issue is particularly noticeable when transitioning from
two-finger scrolling to single-finger movement.

Testing performed:
The issue has been reproduced on the following Arch Linux kernels:

- 7.2.9-arch1-1
- 7.3.11-arch1-2
- 6.18.71-2-lts

I also reproduced the issue using a Debian 13 GNOME live environment,
although it appeared less frequently.

The psmouse module is blacklisted, and disabling the touchpad's
separate Xorg mouse interface did not resolve the issue.

Diagnostic findings:
An evdev recording captured two simultaneous tracking IDs (3779 and
3780) while I was moving only one finger across the touchpad. Both
contacts remained active for approximately 1.34 seconds.

A separate raw HID recording captured unexpected second contacts in
report ID 3. For example, at timestamp 47.023248, the report contains
two contacts with the Tip Switch and Confidence bits set. The second
contact subsequently registers a release.

This suggests that the unexpected contact information is already
present at the raw HID level, rather than being introduced solely by
libinput gesture processing.

I have both the raw HID and evdev recordings available for further
investigation.

The touchpad operates normally under Windows 11 on the same machine.

Could you advise whether this is a known issue with this Synaptics
device, or whether there may be a missing device-specific quirk or
difference in touchpad initialisation under Linux?

Thank you in advance for your time and help,
Zara
