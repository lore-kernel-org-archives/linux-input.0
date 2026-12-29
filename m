Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798533495;
	b=OZkD5zi4xegTTi2aFkFcUw8GPGoq3AM+hwts4ZnCcr4Wge1xuMEBxEuEYc6xnNaqTHuh
	 gazVoiARMGL4LdbxpqQzowgdNkCitz07gCi5OjBY+im8J8JxcYGPHe6Q64zsfJIa2OeoT
	 8vwChgKRnSwOWGR+AGWMcWKMiQd3mC2bhOgEpwVByhXdvMlATkz+AtuMBDNH2RIw9gMKs
	 2+lxqVj2jOUfH31+Q2pGybFoMUiiqlQ+xAtscyNMe1lgyCjlpUCrb6mmKUiPcqq1Xv8LN
	 Kw0wVn5RsYTnNKv7ShDsBeu8EK6hPBB6+OvWmWRzDF/uJOb+sqYPm1bsZU2WTzYtDJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=FBthENH3uo8fkxvN2DlpJ0PwJEhdx9dDQLpJTlEEgGs=;
	b=Znn9Nou6CdnXyQL5roaLGOth/y35t9JPwdHujUZaWqF0OfQnf9gJsmGlAIfxtOVjNRBy
	 UyFnsQAqPd4DMlWF1u0OujZIiA+7u6EPgv7TWtHXnHwKVdI6MKK1FzsGz9n/NE46ea5PV
	 8cetkLWcKK5xsQW8VIYqiYjsFGyXnvH4phLa0m6pw0HqBza01lcvyQi8qFuTbM3boqr6y
	 VEYAl4zi49MQc7iE7NaJLA0Z5mIRR7qpLjkmpcWAmWwVLPoZyKGI7BC8pIVpxlOT2Yqmj
	 bzddv23qTBm119IJgFuIVShiCl0i1c9ibo6IPU/8c8U8NQujX1Lpuycd9KaM+uhho+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L9uBn7DS;
	arc=fail smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A6A606A330
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 08:38:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3A6A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L9uBn7DS
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c59a1620ef2so986551766b.1
        for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 00:38:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798533493; cv=none;
        d=google.com; s=arc-20260327;
        b=eSav/DuZao+JuBRDZMhYL8MEtbRHUjR6QYMDgjbQpe6NdYM1+u3D8chlIGbFiKmjLw
         WmG0sA84+xYenyukqnTAen2o/XLFx/wLdO1P3NzH8wyaSeXeeAnDCvfkBahgQjgHX+jV
         /0lxsIHkIwRs5eGFRLbm/iEmgByRck2veRegGmDssdJ1qcAbfeNKbVlS97hbH111RFbM
         cRiQ8OHc3N0/MvH6DPECnNl6Ms/8bd5nPjulHxCUS9G/AMzPGl6Abl+1d1aHVzov3wW5
         tOMUBCK1Afdf6lKL0NQ8dSWr4r9ucGm7OSsZqd5x8BoKNrwjri/creabl5NBr5bHADKs
         dyIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=FBthENH3uo8fkxvN2DlpJ0PwJEhdx9dDQLpJTlEEgGs=;
        fh=pya+Nb1Q81l95cbRJBKLzi1ptb/D6Il4NWRRTT7fEwM=;
        b=YmSZLrOuVVLwxNlTTRFs8QK2ul7Ki9VUdst2uEATnHlxfsvZKt96FyJpEBGyqu/tFO
         ZvpJDw9VOvQyakK56E5SXuuTlDwqUXpE2MnSRGjCWacjmMPEENvVkHOBkj0Zv32lqyhu
         Kgs3y5oarr5858IU5oL3AD/TAzrxNbI91wuSR7cbDYvDsGijDPB/bXdxKRGR1H6RChBs
         9+eabX14EP62kbrgRumHztLSd5+8myFP5vPl00VFKIu7AALbXf7ncpAn3m/pTQdtBTNI
         kLvCbE9vgTm78U9JEcyPNY+iNBIAhv/HSgpj8N6L/Z6Yh0H7pIgc6AekA4b0kBgmXIvP
         h6Lg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798533493; x=1799138293; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FBthENH3uo8fkxvN2DlpJ0PwJEhdx9dDQLpJTlEEgGs=;
        b=L9uBn7DSBk7c5neEIDE+6D4LUsTkX2hQnRZJ7e9s9yE5qnXYXYxVPOL7sLwDa3kvJu
         7hklHIgupc1YsMrEqlzVjyd8v/0fjKmJ0CxDTxo4Q+fGKg0htWhUwKFmJySa4uGrT8v+
         WQTrAV1tKUH+9jM8JuCAphUtDr5JE6V4aap6rL3RjpUIuATSQ6izrm0pCHSwWYV1NdTA
         4mKCgd/rniiFciFv7upmi11hGCS4gcH+xISttlw2sR7D69wnQyeB9khfrxDjm1wIHx3r
         91GRGmarZMvtHW22Hvz64h86KdKyGr4Ff+b0YJNKJSPNiCt5vBgGYnjvZJ7orzSMJqkg
         5Zkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798533493; x=1799138293;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FBthENH3uo8fkxvN2DlpJ0PwJEhdx9dDQLpJTlEEgGs=;
        b=0i/MSU6GYEwIlQNRLCUXF42lO2CtkmcdBhVd23qr586b+Kve+Tklny1Hk2ttpnOoIn
         EGm4I8K11uDR/EhkF0Gu/KGAoHGwleV3Am8YVA2WOdQjjTL61btcrrz95d3aAgviPiIQ
         6aRF5M/+cXyeUBB/pv8S/HC1j6eC69n/S8hB7NaHMIsqoLRg7S6sx66fFRHoWbka2q70
         yGqugQ6DyIHGHWaMICVzpY/Fm/sB91WbB/IBPESJGBkNEM/zmA6LE6NzvtckTbdfqOZY
         ym6w4820TfTELZz5523wJhsk8k8NRbio3bwjfzQTeU4cJTiRnPDRjuFj5SqCq53EtuRN
         pWhQ==
X-Gm-Message-State: AB4q+uFGI+vAvpYes1tk0PkA6YW880ATlSnbQZ5YxhjRUOm1Bv4ufpRp
	jzTQ7mFroKdeJbgZQaU/YHrzWnlYkdUHJfLdknp90mhsXNczPsR4amQCG3GLZGL9ljr5f4J4lQg
	D7aqdchdy26KN5nSDwgCixuE9kXdx9oA=
X-Gm-Gg: AZFdTZevRoS77ix7D1kVBogI+xlEW+sKOt15N8iiphadn0GflDNaYRwc+7dNVePoe90
	f6F4QLdFKznJoSQxdUPrvtcRZ0GQDwsioZ9OlZJMsuuIQsznLFfPF8Q2zVd86xDJM2qJ+dbXIR5
	2JF2eW85/AY1JldlGlAqOUoaIX9geyC/XPyXbMyFrBV6Tf9jBrmgokMES9i83maiDx2lRZVARbp
	WHFJZyFV8Ig0zLcaTX60+fLtzcwngrfSDAZaY+fdVmXYkIQS4JCG96B+YiEQoaHP4FJk7+KtVRG
	bwBCm4KF5zWXqtmVhltEvar107BXOWwtrI2M2ysJ13elCsVKdQ3DMPh2Qkfe30d30xyHz1XcEY/
	HU18mDGBzF+QuYxeJILHPZY4wLdHOF4rTdmL2gWtQoYPeWfXjUj8bIMQHTfM=
X-Received: by 2002:a17:907:d27:b0:c55:448f:7d8f with SMTP id
 a640c23a62f3a-c59ea82955bmr1336592466b.46.1798533492907; Tue, 29 Dec 2026
 00:38:12 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261113084852.32727-1-fyhsueh4linux@gmail.com>
 <20261113090229.32838-1-fyhsueh4linux@gmail.com> <c35befc6eb7c89ce2491cadf7e043eb1@gmail.com>
In-Reply-To: <c35befc6eb7c89ce2491cadf7e043eb1@gmail.com>
From: Feng Yi Hsueh <fyhsueh4linux@gmail.com>
Date: Tue, 29 Dec 2026 16:38:00 +0800
X-Gm-Features: Aa3M54r3ZUJXjId74PiqMcj93MuGlUjEInU7mBngS0ZDRGYxDy3oDs5GcE32ggQ
Message-ID: <CA++nQiJ4rbA=-rrVk1iXFsqb8zKWHE3rGdCN_Pf2QfjPF=V-5A@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] Input: keyboard: Add Nuvoton MA35D1 keypad driver
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, devicetree@vger.kernel.org, ychuang3@nuvoton.com, 
	schung@nuvoton.com, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, u.kleine-koenig@baylibre.com
Content-Type: text/plain; charset="UTF-8"

Hi Dmitry,

Thank you for the review, and sorry for the late reply.

On Tue, Dec 1, 2026 at 4:39 AM Dmitry Torokhov
<dmitry.torokhov@gmail.com> wrote:
>
> On Fri, Nov 13, 2026 at 05:02:29PM +0800, Feng-Yi Hsueh wrote:
> > +obj-$(CONFIG_KEYBOARD_MA35D1)                += ma35d1_keypad.o
>
> Stray space before the tabs.

Will fix.

> > +     bool running;   /* protected by input->mutex */
>
> Why do we need "running"? Input core pairs open() and close() under
> input->mutex on input_device_enabled() transitions, and suspend() and
> resume() both check input_device_enabled() while userspace is frozen.
> The only case where it makes a difference is if clk_prepare_enable()
> fails on resume and a later close() or suspend() calls
> ma35d1_keypad_disable() again. If that is what you are guarding against,
> please add a brief comment; otherwise please drop it.

The running flag is needed only if clk_prepare_enable() fails
during resume, as you described. Without it, a subsequent close()
or suspend() would access registers with the clock disabled and
call disable_irq() and clk_disable_unprepare() a second time.
The extra disable_irq() would also leave the IRQ disabled after
the next open().

I will keep the flag and add a comment explaining this case.
I will also remove the unnecessary running check from
ma35d1_keypad_enable().

> > +static void ma35d1_keypad_release_keys(struct ma35d1_keypad *keypad)
>
> Input core already releases pressed keys on suspend, freeze, inhibit,
> and disconnect. Only plain close() does not, and scanning keycodes[]
> against input->key here will emit a bogus MSC_SCAN if two matrix
> positions map to the same keycode (it also checks input->key and
> keycodes[] outside input->event_lock). If you want to release keys on
> close, dropping the synthetic MSC_SCAN would be cleaner, or you can
> just drop this helper and let input core handle it.

I will drop the helper and rely on the input core to handle key
releases.

> > +             while (events) {
> > +                     bit = __ffs(events);
> > +                     events &= ~BIT(bit);
>
> Making "events" an unsigned long and using
> for_each_set_bit(bit, &events, 32) would be cleaner than iterating with
> __ffs() manually.

Will do.

> > +     keypad = devm_kzalloc(dev, sizeof(*keypad), GFP_KERNEL);
>
> Please use devm_kzalloc_obj(dev, *keypad).

Will do.

> Patch 1/2 adds an optional "resets" property to the binding, but the
> driver does not handle it at all. Should probe acquire and deassert it
> with devm_reset_control_get_optional_exclusive_deasserted(), or is there
> a reason to leave reset handling out?

There is no reason to leave it out. I overlooked it.
I will add optional reset handling using
devm_reset_control_get_optional_exclusive_deasserted() in v3.

Thanks,
Feng-Yi
