Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641012;
	b=FjKmZVt6kNdYq6byEd1vkVTgW1fh9cU/AXhFcuyHcbPGXksIJ4Ver3UEo/qUI+gsDQer
	 Gw3iSg//+W+UHJfzr/GCTjBTxKVGQuZOCfPOb1CH1fFHfCkxQy5+UzpoaO9en75yTRRR7
	 xNcpH/vXJMAmqVPl5y35/BOcJEQm3S7e//traITPsEvuqARNK5tk2wZfgh5UMN1agarne
	 S7H16dHDSKZDrBYXKOdA3TZ6FUFvQpleQZZR8zcDvcmNgtX+vSrIYMJimwMQhqFmMyhe7
	 j+DEbzzPgEIv5u2x9CSPMdIrVCd4bmrQGUqfXA9CnlX/fr35O9675FuEtHT9EWgM4uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641012;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=EWHo9B9UTr2nHDSZA6Q13wG6F+hpOgn0xmgAIPxFiuQ=;
	b=5BHtq8NytNivxWFZ93UMBxsU1xWyD3M+TFLNNZSM2XJcQ6Sl2Frs3C7eiOCG627Hqwdo
	 gAaep4EYRCMZdgTFh+C37e09I4/K5tNS+Wyn+dBiGqMd3/ORsbmAMcLkqogtiQ4nTL86K
	 FBg52LOvCeNkXnnMdQZwb1CZulDxBu91s28Ex3/GqijQyhebE10Izee4Tj6uO0mNQ77PY
	 Y5fCuABuzxGDli6NYwbNSEQnELowrsm+4SZd19xe+Zhakc2AcHkSTsny+yavMpbAM+wNX
	 vsMHj+dvrnaq168MB3vBk4893l5RVhNiNbHPkzWo3H6T9VAZpwrZuBRcLAiS3kFzxEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qqOSgTT3;
	arc=none smtp.remote-ip=202.12.124.136
Received: from flow-b1-smtp.messagingengine.com (flow-b1-smtp.messagingengine.com [202.12.124.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0177C606A33B;
	Mon,  7 Dec 2026 10:56:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0177C606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qqOSgTT3
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id 319291300480;
	Mon,  7 Dec 2026 05:56:50 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Mon, 07 Dec 2026 05:56:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796641009; x=
	1796644609; bh=EWHo9B9UTr2nHDSZA6Q13wG6F+hpOgn0xmgAIPxFiuQ=; b=q
	qOSgTT3mCTnwFtZtMNM63YqLi5FMZYBSPnEGqYWci4nnUFRoBav8saoJKfMS6pxr
	N6zrLOFM+S970T83TemiQ0ButxgoKAr1r62KwD/K3Ueg9MLASEgxjEd49aGnU9Nw
	Lf28rXsCAtFIsb9pXYMEWTzfhQWhdRdh9S2u2Dxxqpf0dIpPyMIVqdRguouailTr
	1s2ODEwnEjIaklwgFyXYfL2gF7bTV3Jx2ZEtTq5v9YgYErmEDIpD/aauJZERC3I5
	FwDxExPrMME2alXXpkM1ch2pg5tJtzM7jb23dVU7JNCcKk6+ty6W/JcPjKaKZR5b
	BfydJaf8Zpq9XWPJDxLrQ==
X-ME-Sender: <xms:7pAWa3CHuvMarPUA_GFu3XZNrkNY64M_c83XwWSeiBfETjItU9rQdg>
    <xme:7pAWa4Ue6TJy4vGd9zbq5ndknzca68SCngtqFNOlmFY3RNDpSQFL8h0UcU2UWLELd
    xEh9-EJ6XJvmBcLEmjNBuN506I56x_U7yy7zVLQK32tib9-eLzDjMNs>
X-ME-Proxy-Cause: dmFkZTGxZTigXKTJC9aITdrVZQsGJVl32l2Pkdrr79mADbDUdKTu4JmpV3/rPvUm7Zxlt5
    irYYDNfVYr6NHix8V+9JkKilY6X71HaOm1/eWImyFWVpwINZGa41r9CrJ374vzd3lLeCiI
    KzGeZ7IONZLsW61I1iLBLEREMUTo3FxVMW9awx9BDsLsIuS/hL+l832mGj55/OPJr51Dvu
    thyoiUhXlq9F77KqVuCXfsMI/W1uUiD4yPiDWokKNlGOip1Cbuyyxb+ohpZHKPbeNdM0Sx
    T4GeWcj7tJyFXXx2HRQTYr+Qmvxls/EPP62vUw9f8wVwahKqqaJBvkl+hI6+uMoObfXncJ
    Nu1jSdRGgBxk2xs2RqxXI8eGEXP1DDSdGqoAQz1lWfqSD3Hhl7hLeB1LCY46TnA7dviN8h
    YSjWmQ4HR/tE5Rh3N79MzvGNa7of79zKldquCn2a5eV6yWsGwd/Z2hM1xq5TdrBEEz6LEo
    +lGkaj3CRlNtWQVKPYfMD12wjKyaqGlUKApJwk5RbAJiATaP8WzPplubC91Uwl3SuxroxQ
    UeIlJyzsU5J5sZg3PhjFHcjgwh7f5P3YR7cELpYIxWlzjDNuMLqH9btwOteHd/c6fM4f58
    5h1UAVxU2FIKDjvInXkxHGqt/S+PVQ3LsNKdZ03aTRtJb0ynPB/eUTiDWJAQ
X-ME-Proxy: <xmx:8JAWa8APOzajSJCH5GYjLMFOicmLh7WmUY1e7x7DAt68bFUins9hhg>
    <xmx:8JAWa6gyBA2cSV7jg62af-HwteXLmV5D7MezV9MPqFAxQVGJvEzIzA>
    <xmx:8JAWaxzS7zXUPg5GuCtyDofozyaD76WJVjXedi2Z4eiktScdNh-nUQ>
    <xmx:8JAWaz1-ZZqjRRwm2ygXjZDaIth_XrdAnStUSDtL5ekcLqhCl6VImg>
    <xmx:8ZAWa6uoZAWDfOrWLM2lHFm8KDcr7kXvp0wIuStwc2kwYBFNv_Fnp1up>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 97EC4F8009C; Mon,  7 Dec 2026 05:56:46 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ADOM0BFBCuYo
Date: Mon, 07 Dec 2026 11:56:26 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: "Steffen A. Mork" <linux-dev@morknet.de>
Cc: "Dmitry Torokhov" <dmitry.torokhov@gmail.com>,
 linux-input@vger.kernel.org, linux-m68k@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 "Debian m68k" <debian-68k@lists.debian.org>
Message-Id: <8ac9fba1-e1f1-4df9-a366-f124e8fab46e@app.fastmail.com>
In-Reply-To: <c74bd1b7-4a54-4ad5-ad91-42130291bd54@morknet.de>
References: <20261201164021.1170152-1-linux-dev@morknet.de>
 <99f5d4890e592841187d73efeb7f4fa5@gmail.com>
 <0679839b-d603-49a3-a065-9f16f1bbaffd@morknet.de>
 <CAMuHMdVYemmm9Lz--acnXCQr20_nvtJhV6MjdaoUt7dEM=9_ow@mail.gmail.com>
 <c74bd1b7-4a54-4ad5-ad91-42130291bd54@morknet.de>
Subject: Re: [PATCH v2] input: amikbd: fix scancode to key code conversion
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Steffen,

On Mon, Dec 7, 2026, at 11:47, Steffen A. Mork wrote:
> Am 06.12.26 um 17:33 schrieb Geert Uytterhoeven:
>> On Wed, 2 Dec 2026 at 16:53, Steffen A. Mork <linux-dev@morknet.de> wrote:
>>> Am 01.12.26 um 23:10 schrieb Dmitry Torokhov:
>>>> Commit 5fa28ea42f28 was an intentional change in 2006 to keep 2.4 Amiga
>>>> console keymaps working, and Roman Zippel pushed back against switching
>>>> to standard Linux keycodes when this came up again in 2007:
>>>>
>>>> https://lore.kernel.org/r/d120d5000705031217h64db0644qb1e8bc8d8af6e78c@mail.gmail.com
>>>>
>>>> It has been the driver's behavior for 20 years now and changing it will
>>>> break setups still using existing Amiga keymaps. Unless Geert wants this
>>>> change, we should leave the driver alone.
>> 
>>> IMO we should rethink the 20 year old behaviour since there is no
>>> scancode mapping in evdev and X11. So X and espacially xterm is unusable
>>> with the actual amikbd.c
>> 
>> Unfortunately currently I am not in a position to test this.
>> This definitely needs synchronization with the distro people, as
>> recovering from broken keymaps is never fun.
>
> I know what you mean. ;-) I'm using Debian/Sid since it is the only
> currently supported m68k distro. Based on the pc105/de keyboard layout,
> I've adjusted the Amiga keys, which differ from a standard PC keyboard,
> on both the VT and X. It's a lightweight workaround that should be easy
> for the distro maintainers to merge.
>
>> BTW, which X server are you using?
>
> I'm still using fvwm on my Ubuntu/x86 machines, so it's straightforward
> to use Xorg/fvwm on my Amiga 2000 as well.
>
>> AFAIK there is no more support for non-packed frame buffers in recent
>> Xorg releases.  XF68_FBDev was removed ages ago.
>> Same for KDrive/Xfbdev, which gained non-packed frame buffer support
>> just before its early retirement.
>
> Xorg/fvwm works fine with a BSC FrameMaster true-color gfx card running

OK, packed pixels.

> the resurrected fm2fb driver.

resurrected?

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
