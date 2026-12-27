Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798395627;
	b=QRlyW4YM2ty2iT1j3689ZAatGA5P+BiA9nwRdaiRITrGUDrf8cpvNnfa7km1Z83X+wGh
	 42bxg2+AVPyzj4v4dXUpVXPpfprJg3co5ttXNziJKuMxOm/KddvECw2/VxdlTS9uktIIL
	 5KxHF+IhGROStWpcfj2pJrk8nvU1jgdLjk6nE+ka2vZmjO4cyMBWAbz5B2CpAiITpj/+/
	 uEyy1sn9rb1GM+wmHqxu2+YCvadxcbiJzVmP09gbtdhbsoiRgraXhNt3k2zgVFNPpkIOg
	 ui3ihVOh8q7MEUUEKC0Da9cXiVvPD7hiQ/GZur8k2wCKWwa4wFcMIsNMHCrsVMT1UxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798395627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KBHm0aU8gHaA7pFJKf82vdOoEKGwxrO0IUw+Xqp2FgY=;
	b=Msyx3gsUmuVIHWXVypNBv7sXA4C2riZj/44VaYpgEhbBIdcFs6kKwRJGM3A+Y/iqbBRj
	 tfkeEcLef19snDRzz5XpTO/H7ZmIbSfVJPzw0lf+PziRjKWKk3SxWiBRjWpaXaEK60w79
	 DdoQMapwUvfs0JIH+SajfPsKGITSfKgFXPqAgVnO8PiNJ7Box5CqBu0Rs0A+Q6yn7Ohq0
	 SWOURhfIFgp5txGa80LNxFJmV5q5ndrh2Pu6umpc0lh5YmW0xolNg0BLz+RFSEIxzCgVo
	 ntuPAqb+6wB2D7RPjFK1xprZfouqnt4aFQ02R4/UZ5Rd9Fnsh/aCfhTZxCJPtiJ+1fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="a7qaFUU/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 399E3606A31A
	for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 18:20:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 399E3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a7qaFUU/
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55e785b41fso739466866b.2
        for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 10:20:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798395625; cv=none;
        d=google.com; s=arc-20260327;
        b=bttkAOIYwwddZPIyB3uje8bjmGu1em6r6dEZCIaOaBUqixOA8STB2NMa8qnJJNyzDQ
         4HX/0b1AgBNimuv2aahwPWeGM2m4BM1DJgSh0hJZahNXcLhKbdcDgaTkmOSWaAeUN4+C
         2i51wgPxnGWB28FkeLNodo16aYBs9Vwq1TXuL/4aux15w11O0KXCyf+1U1R5gCqcmMDU
         5j7XzP59Wld+2KyrvV2yzh+1h6DRtj7TXIyWx722xmYbRsXq3P527+I7KA4DjrQRYVe8
         pya7FEqzi9H84KU7AaQmFmyHFHSZExe7rztB7IMqHft/lRZAvUgrbLCuGY4tsud7Rt/K
         15hQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=KBHm0aU8gHaA7pFJKf82vdOoEKGwxrO0IUw+Xqp2FgY=;
        fh=d+74OnQtWmV7wRcfThgW3TZUtgCCFqCuV5oe+vL+Gd4=;
        b=WWLSYRODEVxDpGCgLtUpyF1YVVphdjbv2HuvYIBZBZxE+97q2gN1r2Ss0K4KrIUXwa
         2tt7Z1bLpj0sBGjUC+eDEzA+1g9os9s+mjMeroshDncJmrZORe41m62g1CGD89G825WC
         tM/K1YNqpEd3LIvmrVWy03ksWnxj5hUtGOJSYrX7g05nPmYgmLRjzTCEMUshtLenycLW
         bQTQ0VVGutdwGLatuR/f7xGcqv0QBP5GbZwZLV8T3NR1jb2cC4TVQa4peHUvs5NaCe07
         +gVfX2TJ6lF31ZZMr7OT4Z1oq3SwTCDMrrN/uEAQGs08G4Dn8z2Zy5j7LO9pY3d1Il8u
         1YUQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798395625; x=1799000425; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KBHm0aU8gHaA7pFJKf82vdOoEKGwxrO0IUw+Xqp2FgY=;
        b=a7qaFUU/9PkeQoXe3+gh1y5aY0+raRTL25pT8ApfD7oKSsx1jzhLEqP3Qi5ekfjlL0
         q3dhVVs5udmILMkDTfd8SUA7Q3I+WIVMCk35RU3Gsv1cz2gvVmlWEJHKHlmYd3Mvxz2j
         bf65sZYdTFO5uooyof3hxSP13j9a3bol85B+dw2dyeBBBk1d0hO09Cbw4tNpu3ND8Xjw
         9PAOuw+T/vf64NsQM6KGBgWFgPJODnu4i3JxqPjcI0OtzYxAR8R+uROw51fXPHlZ643G
         af++T+21X7HM769ysRnSSEtMI5zCrbP2LMyQyrHZ2ql0ZxsBkHtq+Y3SNTtdC6yJhZVM
         bO3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798395625; x=1799000425;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KBHm0aU8gHaA7pFJKf82vdOoEKGwxrO0IUw+Xqp2FgY=;
        b=HE2YmcCTuLo7NgMKnowJG4zjWxrzUkgW8tTRtz/EZ6voBN5QRcxfAVSbSgl+tvPe9w
         9lAStOPvDLZgAAZxhYHh9ET4rfag3g8hq3Nw27/BwkcePUfDgl/UuXTiZ2Ugyqe0d7xI
         B502UtJ8VSaqZ3NjSkviC6G6jM7k02Ov0OLgJpUDofyrmHugRpiSbr8TaXrWO6V6cTxb
         Y06HAcKhhWANuUVOWt9OTrlz0RqRa00c2wD+1oA6dgOt3FSqiMFZ6JptHsah0dIBECfT
         lHl5mSTrB1JnfPrBrSpV53LQpQVKNEJiaoJeEoNx/DtRlsnkXZfxh7DQzXUJ+jaTksWB
         p6BA==
X-Gm-Message-State: AB4q+uFr4JIL+BJq6yDTPEKX9mKSfQGiZspL6OY7/M08PV4CXfjmgKNR
	GVKCsDEb8xglvfl8TEAqAKCuMTtVR2meF7v6eEEi2TZDOaqXqJ8HH1C/+5vVFFFgH5nIE99N/Xl
	vi92+KVrWQTGZVKQw6O3xQiIF2D98E3gCS6MTVnjqHw==
X-Gm-Gg: AZFdTZdffPT8/o5C/eipqxv3/nx5cIGbmKJ2f+Zyntt0X7peYj4upW1l7kI6YyvOTzN
	XujMHNJfBiVgjID+WXLh6TyW2OaOfYMq08oBjnLjT5zmcy4nEJl2DpOY0WesL7393OOUAVXbXpQ
	y5gInaG2kB/oa53Ukxbzm82bJwGwLZlnXYqiSF6bP2fOv3cLL4EKFBlNhs0RLr1KEMr5cJnzLjv
	077Dyvhw21duNgqzt6q/Cr5LeQXG7ziFXrlJ8GKAIs1BJu8TN8G+9rv2SmP1xqth62GpPe4EpCm
	nBKJOuz1hVVKqmF0ZS7kI/PYQJAp/XnuaPwDCdoO62sEsxv8sSgExWAy9VvzuJn2ijcaxWTaI3S
	kkgfYFpuBqdTBJbZZZvOZSokWd19hu4wgmvXTBhXmJ4saL5cNkU0E9hDSKMk=
X-Received: by 2002:a17:906:a49c:b0:c50:4b6e:329 with SMTP id
 a640c23a62f3a-c59ea7be6a2mr1051875466b.15.1798395625575; Sun, 27 Dec 2026
 10:20:25 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?0JvQtdC+0L3QuNC0INCa0YPQt9C40L0=?= <dg.inc.lcf@gmail.com>
Date: Sun, 27 Dec 2026 21:20:11 +0300
X-Gm-Features: Aa3M54rMAndm7wObIhWZPvlgPYLBK_BBat26ggGweipqSWeNfpyl9Fl6aOK0yfs
Message-ID: <CAJHJmhwYC6-P7iiZU7MO0TcRfk4kynVPuKayZuWz6gPZZpiXog@mail.gmail.com>
Subject: [RFC] HID: script-and-delta legend metadata beyond bCountryCode
To: linux-input@vger.kernel.org, linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi all,
More than thirty years after bCountryCode was defined in the USB HID
specification, it remains effectively unused in practice. Nearly all
keyboards report 0x00 (Not Supported), and host OS stacks ignore it.
This is a request for feedback on whether a minimal script-and-delta
extension (exposed via an optional Feature Report or a future standard
HID descriptor/usage) makes sense to prototype in Linux and propose
upstream to the USB-IF HID Working Group.
Problems with bCountryCode:
=E2=80=A2 A single 1-byte country ID cannot represent dual- or multi-script
keyboards (for example, Latin paired with Cyrillic).
=E2=80=A2 Country IDs map poorly to physical keycap legends. Within Latin o=
r
Cyrillic variants, almost all positions match a shared base layout
and only 3 to 6 keys differ via swaps or diacritics.
=E2=80=A2 Classic deadlock: firmware ships 0x00 because hosts ignore the
field, and hosts ignore it because firmware ships 0x00.
Rough proposal (~20 bytes for common keyboards):
1. Base script bitmask (2-4 bytes): declares the base character sets
physically printed on the keycaps (Latin, Cyrillic, Greek, etc.).
2. Compact delta entries: a short list of (usage_id, unicode_codepoint)
pairs covering only the keys that diverge from each base script.
Leaving bCountryCode untouched preserves backward compatibility, and
active input-method selection stays strictly in userspace/OS policy.
Exposing the parsed metadata (for example via sysfs or udev properties)
would let desktops and tools inspect actual keycap legends without
guessing or prompting users to press keys next to Shift.
Before drafting a concrete binary layout or a small test patch (e.g.
against hid-core / hid-input and open firmware), I would appreciate
thoughts on:
=E2=80=A2 Whether this fits better as a standardized HID Feature Report usa=
ge
or a descriptor extension.
=E2=80=A2 Whether exposing raw script/delta attributes from HID makes sense
alongside existing input/udev metadata.
Thanks, Kuzin Leonid.
