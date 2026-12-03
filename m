Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280000;
	b=oriZvFEDkp53zKlNXFHAwGAObihwdSP7c659k/ZxNVFXqh/ghOvBo+8BGOU3mpt4SNkW
	 7bSL68evz1nf6JrH4xApvWT2N/EzvustzwGrlE8DJqrL/mbM7OmcFQitggCkbgPtMj7I6
	 mnXL1eFQtKJOBLpaYI37mOhhAPk8EJwcr4wnU5ZrX8Bbyw7BHbc6YcX5EbsVlfzq1ZbGs
	 OYuQfxmoaqrAQ8WRGycfdRjg2+IdAiJvpN4rJ/hiXcL0SGXF5ueGX3JwQjadv2aTgIYj/
	 GZ1b+abTQp+BVBUNH3/Mi8hAsHnlyaOSeLIdfwaAsACGdS5C0Fl30zuK0xJK4rrUmyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7J0ahApvOiu3U61+4XvAtWyrSWaP0tNx2IAW5feXxbY=;
	b=czvBOfBtfFsyZop2MoMR2pq41yA5dzrpn7gM9iRY8OT/x2Q+ZB7LLBud1nc6QUPAtv2c
	 PAEnqSB5hjZMs2ekP13/Yb88uBsgh1lIvDgTSMVm64+zKtHjIR9hsnTn9BtCZjj9P+wEb
	 6LJcW8Q3/hHqAPqXlx+U2j/51VqIPnWN+2ZtDbk7m676Oe2ZVQITm/IOUrofz0KszdkYn
	 qyCqGoPo1JeFptoXx2H0DCLKeP6fSdpXPQwXxd5C8kUkd3sYz9QPXb+0JaCw3/GgB8VQ6
	 JcaacHN14rvbMFZRgc9rRMq3p40gnUBHkFXXP4lyPXv3frRL2T2J4qEJUW/sElHsnyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pHuCxd2F;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60C7A606A32F
	for <linux-input@vger.kernel.org>; Thu,  3 Dec 2026 06:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60C7A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pHuCxd2F
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so97747505e9.0
        for <linux-input@vger.kernel.org>; Wed, 02 Dec 2026 22:40:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796279999; x=1796884799; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7J0ahApvOiu3U61+4XvAtWyrSWaP0tNx2IAW5feXxbY=;
        b=pHuCxd2FZdjTGuXfqpR9/rgaEPMKPvw5zgt3nBkCTYFSGnLYgCXvEeRCR6NfVT9bnZ
         JdPuoWeMDNCf7LCjpvkhE6zYFehxdQoxtB7Xs690UaLYg6kNxJ1dWSJoaBRiE4boP8fh
         LGlZtQpArHLz4LXTX+wxfNvLdhkxgvlYY/g3YDPyCH0p3nne01WuC1Ys3cgj3/u7wnFa
         wzjcctEFPVPkMJzf8C/LZsoC6lnm21+JIgIPd0fvHWR8AoGvOWnvRAmTfssxLB5Ey4Xl
         l2CWfYBVSr70gyXG2v/bEZBtrYfQERDUbKdT4T+FENliYnjDz41A5b2EAnCiAdGoe9/V
         VU0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796279999; x=1796884799;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7J0ahApvOiu3U61+4XvAtWyrSWaP0tNx2IAW5feXxbY=;
        b=n4m+DFgNDzDiM07AcyDMax+cPbSX0IUUp6cVoX2DJaCv4N0OV8bLyLAWPdgWZHvTRQ
         nVuqaR0HAeOJEOR4A/WdCiJ60kNy9ZP8J1IjhXeqlfTTChnBc7obmOfhTWNRD4Mj1+fU
         qVj0A/L1i44Kgr2c10W7g7fd9LtGoa3JV3nuV8c9I5f9VVGNAvuhUy4uiUkAEMlFvR3J
         VBkgE33x/+VMs5bPb8UxjB6KR5Kn6ESy3tKEVtCE1zMmmWZyncGXqQB1A8DaYSdlIC4V
         TftQ+/ZNs3+fsN8AsMpftBy26QCN9ZMrdwX4PlaKUp7l1NCXtWIR/Uph5dfRmeaGJZP/
         9hlA==
X-Forwarded-Encrypted: i=1; AL+hErEESchc9xUDRrPuisnh/OBxRgh0/buxi0OwqveT8VnRVKfi5q19y++YL13rzGMKdzfY9RExmp2UPeE5WQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8VSt+K7ng9XjBen4mqwT+xokpLlQFGAtLuleEQ54lEMoi6jPdg
	IXA7mVdGNPTaECaL71VSvUtJ1I1NB+N4aXdHmDc5NoYDY+/MZerEBtGE
X-Gm-Gg: AZFdTZey9MhQ2yeKtEBaaNy4vLt2vv7tNvKzHNC2PA5g59lC+WrM6Abhz29LlZeOl//
	ajdfSAhV0D1knFfWrB+br7Ba4H/oAVr0T8gqNrhus32uZ35U/pwG6s97HJjUJU2f9dF6NjlCa6y
	/0BvmWiRlOslgmCruS1Tz8Xq4tduwoe3cyinEX4fvTg7rMlR+IUqK9qqax8WsgyCFfXCGACqVNt
	xIxnRfb6bj3lnWgWUQbZUIKQlmC8gw7+uzOsuLCTbRa2h9T3s+EKJpzoeU1JPoPIcJeoZaS8c35
	URK2CSDIT+50QZk/mntcuxYuxD0I/+j44FqiL/BL64GFMTEN/iXCwK/pGkKY2ds51diM/iO2+T3
	UCMIJ1V157dREvRS34FsRLe5+y2JBGw8XF0XyMZR9Ecx92L2Kh6jU2ZT+XPVivTnBIpy6bRrJat
	/4mhqXqg6fScJi7Z3vw4sKpgDbgfVFotm50f6qMHXtr7BPnCf0IMQz13B8QnUmH0KpaCekJJlsP
	iwyY8FGlrEgSqWw2bu4oHTSYoUnLqnCuc0G4Fs54/7QPNOMBCeX1JRrtGmV1hZL1URfTOVvB3y8
	wUnizJXaWEx3PD3jaALzCzyLHNmlldjkOX5KOA==
X-Received: by 2002:a05:600c:4e4c:b0:4b6:5dac:b61e with SMTP id 5b1f17b1804b1-4bb88938d2dmr792535175e9.32.1796279998665;
        Wed, 02 Dec 2026 22:39:58 -0800 (PST)
Received: from foxbook (bfj60.neoplus.adsl.tpnet.pl. [83.28.47.60])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff50723sm72924145e9.0.2026.12.02.22.39.57
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Wed, 02 Dec 2026 22:39:58 -0800 (PST)
Date: Thu, 3 Dec 2026 07:40:01 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Erik =?UTF-8?B?SMOla2Fuc3Nvbg==?= <erikhakan@gmail.com>
Cc: Sriman Achanta <srimanachanta@gmail.com>, Richard Thomas
 <dicion001@yahoo.com>, Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires
 <bentiss@kernel.org>, Bastien Nocera <hadess@hadess.net>, Christian Mayer
 <git@mayer-bgk.de>, "linux-input@vger.kernel.org"
 <linux-input@vger.kernel.org>, "regressions@lists.linux.dev"
 <regressions@lists.linux.dev>, Martin Oberleiter
 <martin.oberleiter@netixx.it>
Subject: Re: [REGRESSION] hid-steelseries-arctis: Arctis 7 (1038:12ad)
 floods "input irq status -75" and drops off USB
Message-ID: <20261203074001.06bfeef7.michal.pecio@gmail.com>
In-Reply-To: <4NqFAxIBT6KxKCLoy1neBQ@gmail.com>
References: <822491757.1403966.1796063993274.ref@mail.yahoo.com>
	<822491757.1403966.1796063993274@mail.yahoo.com>
	<1630927346.1412133.1796065950539@mail.yahoo.com>
	<4NqFAxIBT6KxKCLoy1neBQ@gmail.com>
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
Content-Transfer-Encoding: quoted-printable

On Tue, 01 Dec 2026 21:54:24 +0100, Erik H=C3=A5kansson wrote:
> On Monday, 30 November 2026 20:12:30 Central European Standard Time
> Richard Thomas wrote:
> > Erik, in case it helps you reproduce it: it happens reliably here.
> > The receiver is on
> > a root port of an Intel 700 Series xHCI (8086:7a60), not behind a
> > hub. Other full-speed HID devices share the bus behind a separate
> > hub. About 4 s after hid-steelseries-arctis binds, every interrupt
> > IN transfer on EP 0x83 (wMaxPacketSize 32, bInterval 1) completes
> > with -EOVERFLOW, about 1000 per second, until the port drops and
> > the device re-enumerates. With the driver blacklisted there are no
> > errors and no disconnects. =20
>=20
> Unfortunately I haven't been able to reproduce it no matter how I
> try. Various combinations of USB ports have no effect.

I admit that I'm not following this anymore, so please disregard if
it makes no sense, but a quick question:

Have you tested the same kernel versions which were reported to be
affected or other versions? In theory, it could be a USB stakc bug
unique to some 7.3.x releases.

Regards,
Michal
