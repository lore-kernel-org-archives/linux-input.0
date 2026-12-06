Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796574795;
	b=iavlcbE7b9+YgFxOznR4UVbcYfKa6st8PS23vJNxqUDKpNtKAiJljf3miFToTLFp/bPm
	 OVA21bT4Baa3ocyAJQSCOnQoo+GFdvjjMTgLNAHVystm7cG1sApXcuvg9AazzzwYsIsL1
	 u2eCOTvP4FKHjrkzdeaAHXFqiHnABre0WqhE2oHpdfrOM/e+lgFTHduIrS0/zloK2MMCH
	 k0vxDOcAEM1pSOyEy/BsvChoYk9Iqn9iWCUTTnmEdi5k6gAjhGKO1+KOfWDb7jJvXSRGa
	 Ypy7HitCwDsXH79UmvyHwtKh3/V8eRGr+v/gVW2dQE7UfDg+q/uJ1b+B7WePQ06V9fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796574795;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=lir8I9xObvyi5ybDTV9/grUp+alOPpIIkbDhL5p9Dgs=;
	b=1Vjqyw8LzY9fdi89EyhgUZI8ePwekndEkl6scWv0QTuGFoZJqqjIyaktll4H/sKQ7C4W
	 q7Um8qSbIlw7EsWZlUw/7/r0/70xALquBLIQZPmTYahmAmP0b4YTJiMHxTk1tmhrwSwYx
	 X0v1v5UmtpE9QF5Y+NJZYffVIDGMhnJs0Te2a9GLJBxgVyofsZMrVT+GjncN/Xoh3dALy
	 jULySa/La5l67ZqUUjSLQFCwBEHvV+3umadpzSvQHkcUlXAtdaRFMrLCFQTIHWAK+bEXD
	 jgDQVMUKuH0pWeq5CcBbMjMI5pbfz/Q7JX1M3DhkiJh/32K7ZE6Dqhvs5HQuV6SpBmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.43
Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com [209.85.222.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8DB2606A321
	for <linux-input@vger.kernel.org>; Sun,  6 Dec 2026 16:33:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8DB2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-97ccbba8e86so501084241.3
        for <linux-input@vger.kernel.org>; Sun, 06 Dec 2026 08:33:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796574794; x=1797179594;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lir8I9xObvyi5ybDTV9/grUp+alOPpIIkbDhL5p9Dgs=;
        b=ynPHYOrpP3e01Jbow26oShSlMT6M1zZoT8o6KYKjAaEnLcx8rt2Xyh8le7GFdFdo9m
         omTY2igZfNkCJJllZSDjD1/R0bX30qq7/AckhV2vZqnixLJdX7tbv0zbQZlq17NhjaXL
         +vqapNxf+nR622nbCx2a6ZAJKsD3m6bHBQTngwhUFR/FVpDP+2iGbglcp6bGhF+Kl6eC
         WOkb0ZjggEhUJIFDmcuq2cXCDkEjxCzL26sDjdwbICk6r8f2i45pAwirsr1Wz3XCqof8
         mldDgxmw9tx3tsnHglO0gL4LE8B/jA3UFqzPcKv24iYQhf9G+zvT1dNTGdz9FozRKqy8
         HV7g==
X-Forwarded-Encrypted: i=1; AL+hErFJkyDfg6NRj27fVb+xMn9KixobUtNIya19OV4eJac/nQrksxTDF9jP74umFCMqAsfijGxYzwfXLLcPkw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGWxK7LXRJOhLo+7v0Uoye0kQK9u3q6d6OKtyC93OvLsIbrp/DQ
	vHRt/fIp0dqPNiQASV1WYx6vIHX710YsStybBYnvsxxC7s6DDYaVMSN8DeeXNGjz
X-Gm-Gg: AZFdTZciKebWcpi+PGtUTEwRlNQ/nH6vNLY06D/Tui5AojNc+W9KymccmclUZrdJRyf
	UzzLqRg2CrzyVohxtmwAt82hFzmeP+GY5f41UF1j6LLQ3zOKFFlRkQlKrbYXNzhFE1JfVCxdK4M
	9gqzZY95uZkap0K7Syje0pZGRNLy7ig5MyChaZyCt4TsUtaJa/GZu4qqYnjnBVAmZjr6QMktpIZ
	GIKq32BerQ9L2n6G8PlSSASb8FpnvvZKaizEijganBhJAjPmObuEdY9zuKWKsGeT5/ohnFtEVhq
	UoVgkCfF593nsbUWm4tAsDI4Z80eM0SELexBGsdLHGAVzLypD1LqOnSgIBRWDoPijAeEKMHjQ0E
	PmewYz0OzruI8aRCU65E14moRIDlwq0eKL7idwWDd6Y5bZMn+Yu4FeiHsnb+9A2Bt0VEdg0RlUY
	0uGVp20iQEBTA9w+rL/qvus9ZKiKb8zUeNOHSBa54/pNiEXEOsatpMz3+BHcc3vuqnaZHo1xNbv
	rpopxxgtxjX+J/pZLi91J9aLyxn3D00ev/MUU3yLdLsoAB8MGe2leIe2mwbU3m896RT4us9wg6c
	2hIYvM7z8s0aYtz56svVYUmXGqCkvRNt5QjiloYyebrLbxjritQSd8oQHfluuuzIWg==
X-Received: by 2002:a05:6102:e07:b0:7d0:56e8:d146 with SMTP id ada2fe7eead31-7daec7719demr6534884137.12.1796574793645;
        Sun, 06 Dec 2026 08:33:13 -0800 (PST)
Received: from mail-vs1-f42.google.com (mail-vs1-f42.google.com. [209.85.217.42])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99f22dc3815sm4049429241.10.2026.12.06.08.33.13
        for <linux-input@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 08:33:13 -0800 (PST)
Received: by mail-vs1-f42.google.com with SMTP id ada2fe7eead31-7cc81984fceso797763137.0
        for <linux-input@vger.kernel.org>; Sun, 06 Dec 2026 08:33:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHUJvOezxOIkLPWMBRjMe8zFRrXjeqVj3OzPW5BQPOGVTgxZxiutX73CdynzNX9VSp98Gz9xJ2PKzre0A==@vger.kernel.org
X-Received: by 2002:a05:6102:5345:b0:7c0:1d48:b2a2 with SMTP id
 ada2fe7eead31-7daec89e984mr6534672137.31.1796574793089; Sun, 06 Dec 2026
 08:33:13 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201164021.1170152-1-linux-dev@morknet.de>
 <99f5d4890e592841187d73efeb7f4fa5@gmail.com> <0679839b-d603-49a3-a065-9f16f1bbaffd@morknet.de>
In-Reply-To: <0679839b-d603-49a3-a065-9f16f1bbaffd@morknet.de>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 17:33:02 +0100
X-Gmail-Original-Message-ID: <CAMuHMdVYemmm9Lz--acnXCQr20_nvtJhV6MjdaoUt7dEM=9_ow@mail.gmail.com>
X-Gm-Features: Aa3M54roNVGlB7dzD8HAbrGXXDdUpE9NEVRI7blX7wNsu6qQeri_D96ezDBAMDc
Message-ID: <CAMuHMdVYemmm9Lz--acnXCQr20_nvtJhV6MjdaoUt7dEM=9_ow@mail.gmail.com>
Subject: Re: [PATCH v2] input: amikbd: fix scancode to key code conversion
To: "Steffen A. Mork" <linux-dev@morknet.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, linux-input@vger.kernel.org, 
	linux-m68k@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Debian m68k <debian-68k@lists.debian.org>
Content-Type: text/plain; charset="UTF-8"

Hi Steffen,

On Wed, 2 Dec 2026 at 16:53, Steffen A. Mork <linux-dev@morknet.de> wrote:
> Am 01.12.26 um 23:10 schrieb Dmitry Torokhov:
> > Commit 5fa28ea42f28 was an intentional change in 2006 to keep 2.4 Amiga
> > console keymaps working, and Roman Zippel pushed back against switching
> > to standard Linux keycodes when this came up again in 2007:
> >
> > https://lore.kernel.org/r/d120d5000705031217h64db0644qb1e8bc8d8af6e78c@mail.gmail.com
> >
> > It has been the driver's behavior for 20 years now and changing it will
> > break setups still using existing Amiga keymaps. Unless Geert wants this
> > change, we should leave the driver alone.

> IMO we should rethink the 20 year old behaviour since there is no
> scancode mapping in evdev and X11. So X and espacially xterm is unusable
> with the actual amikbd.c

Unfortunately currently I am not in a position to test this.
This definitely needs synchronization with the distro people, as
recovering from broken keymaps is never fun.

BTW, which X server are you using?

AFAIK there is no more support for non-packed frame buffers in recent
Xorg releases.  XF68_FBDev was removed ages ago.
Same for KDrive/Xfbdev, which gained non-packed frame buffer support
just before its early retirement.

Gr{oetje,eeting}s,

                        Geert


--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
