Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326243;
	b=LjewuGyCydNGzoGutQIYYgBMSRj8tRqjfCSMHUPP74WNemI3AhcV68EV3pPlLnDZWcCR
	 g81gJK1k3UOd+/6Qc1bGLwUqXtF7UCY+SZXOk4QShYY7lhsuoMb9TV4kGV7jwGvrQwDmd
	 4zrrVLuJuekJEVcsw1WpHfNn251Yn7StdGXJE8ynBKiKo+k39JqwtzcKoowNmAYCTXrgx
	 kIqXK+GOs9RSfD8ZVuyKxJcDsvYVA/eqprhDkvTy06W1BCyiHEXFGidGTeJpbAXM1oo1J
	 Pc9ppf8ESHstF9kLca9tixtQsL0miIqOw8D9owFLDtwCjrnY5F/1Ke/Z+qiLOmXHXDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=vaTPuT/v5P45zoHdF30pO/NOPcNamdnndcMIFTsyM/4=;
	b=f4eZf1UtWokZxYIkuvMCDwjZz5NsU+Rl3z9xFv2RvDQgGwRGJ2hyZkEKxkuTa7z75qGk
	 eJqyHng7d5k3fvlf+rh9ecirHuDAIDmwUyVIF0IhBD8is6Rs2FdNT8/zSckP9hQ0J1Ics
	 sqzbW4wklDMfbMa0Qqjwp1UJFnQ1BeVk+hmEs2xWKMxvQvertBfM7UwocPhdJTjdozjQA
	 s+SB3mzNGxVCGD9+xCsbnUpg+gtPoup5ltjLUt5IJYaIPWHgCyI5HawTefUYJISFPBt7y
	 w8FteGXQGfKjMqpbKuj7gFTM5jf0xY01CXKoHQknVfpEEKFnGFbo/XfRboJdvYrHgIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eoAXw9xF;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE31606A31F
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 23:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DE31606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eoAXw9xF
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a3a7cb097so8184045eec.0
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 15:04:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326242; x=1798931042; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vaTPuT/v5P45zoHdF30pO/NOPcNamdnndcMIFTsyM/4=;
        b=eoAXw9xFkXvEYWej9i0iqiGfNf7vcgvZF+D9vwizHGgp0TDKbAC+/NE/kVrnhZtUoT
         FbGUarS4uIHTg+0aOj+lGoGW5eM04dqbIgZakDr2Ba7A68OnfYPXM4Z2bSRlsRfxkTny
         r2W3q5kK0cN1TYOxH+mGyA3Nqz9TdYJL2bNhVX0YuyvQpmo3rjFGwWvpxGFw5rsgtjYX
         Udc8u6NRvCYb57XwnspNT2Nbsc6sZ5plOZ7j0q6V6fATSlKRY0tYo5dDG4aV/tCshOxJ
         IDEZoYbwIaPhO7sprYzHUG0T2Cdxw9Yi9j8zAPN/107Xusrn7Ma+jL3F+uGecLqam79d
         iwYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326242; x=1798931042;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vaTPuT/v5P45zoHdF30pO/NOPcNamdnndcMIFTsyM/4=;
        b=mMPgkjM0FiMnHP464XdS+1y/wP/cK2TO49l/h1lqeIHK+eFNbMq8CpUUL973+mKhej
         Lmz2QG/DCZdSjXBkUgk66geS9Ok7TNn1y36orRKNLoJtbwcKAz2UdczNElEN8f3cyOWX
         WtDsPJOU7tgNyjpmq5pV6T9/TSUtzqcO58QQXxMwUUi/K6w3HrKy2QoweA/oDJuLfASY
         wvoPwcitKRoVk69rebjyxhCpuC4Gli3+YrFvM41b4ah39zlq99Oq4iM8MtRbYVjW2ylI
         XauYNi57S8DxllktZfQvegSEwvFiNmWUEKFXSWxhIpWu05mYegXji07j7byS2+x/3Zri
         fR/A==
X-Forwarded-Encrypted: i=1; AL+hErGeevNuC7Q1W/OVKQX3gHcx/0V0eUm927bbdmYEj8T0kni6MurdZ8BQquo6z0Q4ip4/cE2dmhXQEjw8PA==@vger.kernel.org
X-Gm-Message-State: AB4q+uETSFIho3s9Y2X9h2AhP8GpHKqFsSgoC1l+ljTiRHbtB45Zi4DH
	k7q+/CmS1UkXJhKAYhZyG61qfPaYjOTvtlgpGlkI5jxDgxuYXZ9WmKIn
X-Gm-Gg: AZFdTZcGnmS46wXa9hgfku5GM8YJo0Axfc4ntvE8+YUvUTR+soP0DxUddpzjk08ZlIC
	/mHZmJ+OKq666WrbNbswidU5iFPqo1aBY86Q+0d5Q0pMo83jr6GECngGEZz4KTOAdf+b/R1bHyn
	ML7P+NGXrcw+Z9hTrPWA1/SCESgZ8QNuitiI7EGlMjlWvP1IoohAf2xFSNcT94OmM+0e5b+ebKw
	RiEjQTH9SpRewZVPOXLwPXgGtW7jI20a9qfJxH92Xk4FXyuBNlR2nl2k90ce9fVO80wGfUWGw/i
	geuYr1keaTOewyWHhr9c0dsh9aYulQdk0ok09hB77htQRwKKI85+JqAP9OpHE6Zfk5lW7SQA5WI
	CS1773ZZc7Xz9MtQmBavHhsowlXq02o8UNUSnOXcW7D8FncA+E2sgMtU5PKeFlYxpepSn86ctYa
	4d4CrvKFs9ijUgj3jyAvTAJspfilccwbpWoc+LMgW8eodDPIcKYlMO2w2+LqIEuz1jMOwewA8Bc
	K1kza2PIYuGQi/rIa4aitqC3bxBUjM3t4HGhmJGTCgArvjFrxu+bNJRrF6hVPyVlTCqBbz4/2el
	Hy/8VSPrdn0za8YzFDOWm/9wrwHcxEuZgXGrH38Le3jHphxf/4o3JOcF1/yjS5ppLKQMDyBOumg
	+0QnsPmk+A7fQgdA=
X-Received: by 2002:a05:7300:4349:b0:38a:ae80:a496 with SMTP id 5a478bee46e88-38b278aff55mr21436057eec.12.1798326242042;
        Sat, 26 Dec 2026 15:04:02 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm37656473eec.28.2026.12.26.15.04.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:04:01 -0800 (PST)
Date: Sat, 26 Dec 2026 15:03:58 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: iasnezhkov@gmail.com
Cc: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
	linux-input@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] Input: mtk-pmic-keys - fix TOP_RST_MISC layout on
 MT6357/MT6358
Message-ID: <azBHx9rgWDGZQsYu@google.com>
References: <20261126000706.15649-1-iasnezhkov@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126000706.15649-1-iasnezhkov@gmail.com>

On Thu, Nov 26, 2026 at 12:07:06AM +0000, Ilia Snezhkov via B4 Relay wrote:
> The long-press reset setup of mtk-pmic-keys programs TOP_RST_MISC of
> MT6357 and MT6358/MT6366 with the MT6397 bit layout. On these PMICs the
> reset enable is bit 9, the home key mode bit 8 and the time bits 13:12,
> while bits 0, 1 and 5 hold the PMIC watchdog reset setup done by the
> boot firmware. MT6357 additionally passes the array index
> MTK_PMIC_HOMEKEY_INDEX as its home key mask.
> 
> Patch 1 fixes MT6358 (also used by MT6366), with a register read from an
> MT6366 board as evidence. Patch 2 fixes MT6357 from public sources only.
> 
> Sources (all public):
>  - coreboot: src/soc/mediatek/mt8183/mt6358.c, src/soc/mediatek/mt8186/mt6366.c
>    and src/soc/mediatek/common/mt6359p.c, pmic_wdt_set()
>  - MediaTek LK2 as published by Gigaset (github.com/Gigaset-dev/lk2):
>    platform/mediatek/common/pmic/mt6358/mt6358_psc.c
>  - MediaTek's downstream drivers/input/keyboard/mtk-pmic-keys.c as
>    published in vendor GPL releases (e.g. OnePlusOSS
>    android_kernel_oneplus_mt6789, MotorolaMobilityLLC
>    kernel-kernel_device_modules-6.6)
> 
> Not addressed here: MT6359. MediaTek's downstream driver uses the same
> layout for it, but MediaTek's MT6359P header and coreboot place
> TOP_RST_MISC at 0x14a with 0x14c being its _SET alias, while
> include/linux/mfd/mt6359/registers.h has 0x14c. Someone with MT6359
> hardware should check mt6359_regs separately.
> 
> Found and drafted with an AI coding assistant by comparing the driver
> against the sources above. Not compile-tested in this form
> (both patches only change constants); not run on MT6357 or MT6358
> hardware with the mainline driver.
> 
> Ilia Snezhkov (2):
>   Input: mtk-pmic-keys - fix MT6358 long-press reset bits
>   Input: mtk-pmic-keys - fix MT6357 long-press reset bits

Applied the lot, thank you.

-- 
Dmitry
