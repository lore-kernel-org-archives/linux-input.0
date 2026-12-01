Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167365;
	b=JcPmjZf/ASVOcLggMUepd66Hi3u5VpbvcKQyo3wGM7VScN6OJXgTzGjacWjsM29Sj7et
	 dm/EVxNMjNI52i3PGZeTfKU1SCqpOsa8R56jl0qZ1YF3OLmhBIBIVo86B+wxjumQ//+Lv
	 xs383W+DzXu1n//G3ZD6TVWdGs/7hvzP6bRDnahGoAemu7bVk5KJu4QbkekpgpjswD8EM
	 5UIPC7k6KsY+dvhWYWoMRnFJBGuMMYcILymUCxAn0f6FGlk1bmEiC9GiHgMhoPvCRLe1a
	 1RygfOFXbmm6X/LxzAfu9u1it8Eu7+xsICF7zbIcbXSP2wmVw0q8iX1AtaZgNrh5FdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167365;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gmail-Original-Message-ID:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=vzWX4wzpFK8GwOhOWse8oLjy7yCIvBRsztCJOJp9M28=;
	b=wC6lnURk/w1xterhx7gj4xJZrNcHo6d/COSYLUWi3fFWFUX5sSvwQdLHWpjK55gezYUf
	 14X85ZYfc1lwzUbGhUcgNiXOB9+zCFFjujIPnsVMoXGRFNfUI7dOsI9v+QK7K32Li4QY4
	 WmkITZvX1X+bb4fI8tsCxecsnfdHRluCA/1TwaORGwFqGoU7yYYaEoDE+km+GZASe+ADi
	 7/QF0YqlGC+fzDlgjXM3FcJVo/wvPbNgNHCC1FZ7L2M0I/tFChewySsIRDj+mOtQ1+Xas
	 PbwsKYZhHQewFG7oBR80+6BvHhRGnZeP95Gx75a+upQUEaMdug7Eg/3TBWcb/b1wtXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=joseduarte.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75242606A320
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 23:22:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75242606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=joseduarte.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6bc4867022dso1335426a12.1
        for <linux-input@vger.kernel.org>; Tue, 01 Dec 2026 15:22:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796167364; x=1796772164;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vzWX4wzpFK8GwOhOWse8oLjy7yCIvBRsztCJOJp9M28=;
        b=fm+9pXRsiExXeWHV1WdEzG+IDOxP26PPmFxOK4WO7TzTxqk6wHCUne/Epc2xPymtaK
         /RmAbdaWcS8rsHNH/kLS/aBan2FyhMawJ5DtCAYFjGtIk+bHqkW25RKw4eaXr+/kGigY
         OkcG3xz/EgRZizjzfJdSsias2L90mCAy/rOAxm+m7PS9NJPPYvM4NepdxuZqc3r2Ukwz
         JdMYJqHtshvonZYKF8CLl+fRl5jYq32RvTPKvsswTmlw6cmuKcnlJGOYflzqjeqh7u2T
         q/+meTEgkGf61+yzrHubujtRFHJoBddq+cuen83ywWnmDL4Io7MaFHo9f9L+7lkBHIVr
         Sm4g==
X-Gm-Message-State: APuU4Z+u1LZc7ivMh2zaDfWrWr5YCbsidOuGD4RqBvlcM+7y3s4GBATm
	YN08QD0biStkTSxdegDnwOLoMwZb17EdPflD8DOpHIkRzGcS0NH8QE8zbbuTTzTRu/4=
X-Gm-Gg: AZFdTZeESAzl4Tj1EpOtZn0uSjKNCI2dxOBwtx5LIP4uUw92dfcjAtBjR5XVOJH5uAF
	f9AvztwZXNI/Z63hFM+Zs6vF/6NHXQRR4a5OAraW0ojgCNwUNEtSNyFTl18T1HSDchMOCyevzjc
	7U5207RUss/c3O8pbsMHHkg2Bo5ugkK6BLcsH5Qt8+NJqs8E4VkkutsoWfvXOpkTXLIlePfpPxQ
	3y3a0pcFIYiDaE5P9tcEDyQUP97UFwkScA0Qs6Nkn6+jLI5D/l+FcwJPhy+wc4HHra1wlg3ZXoj
	TN+CQQxU2vydjxxGpJ5M/OE2OEZcxDaQyAiye1M+Z33gelIToHQvizh5FugXtJZK0jsO+EH6g5B
	0+cveQ5g/IUyrkz+K50QAU2JVi3IJqoOPjQlQS4wXxWGYp4rl8W2GcwYxhrVWX0lTPBRxazjvCK
	Xe3EZ5L0mPVsLxJJNfBUcSLpzCOimpFYfxI2jvlFuKFiQbGSzKRDCtLymbMCVKuBe3aJXVv8z3V
	NKWx4bfHIaBVv3fUB2Id+HdQyOCniaTCmO1LFXz/e5ZbMvddELXzhzyPoFcv7ir9wNL3+PQZBWt
	B6LOI7V9pgZVd1hShkS10XZrEgb51Aucs/eE2IvXqK9ALJxtLJDSNOOgUu+AQ9kWoxACdFRZ4t8
	RZURf6ZubbnEcwOlj6Ww0kAc9UPm7ycSTxeEI9/Fskik=
X-Received: by 2002:a05:6402:234b:b0:6b8:9d20:1371 with SMTP id 4fb4d7f45d1cf-6ba6fbbf22dmr22233597a12.14.1796167363405;
        Tue, 01 Dec 2026 15:22:43 -0800 (PST)
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com. [209.85.218.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc65de7ed1sm95939a12.24.2026.12.01.15.22.43
        for <linux-input@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 15:22:43 -0800 (PST)
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c4d28f75d62so2076071166b.0
        for <linux-input@vger.kernel.org>; Tue, 01 Dec 2026 15:22:43 -0800 (PST)
X-Received: by 2002:a17:907:1396:b0:c48:a838:c16d with SMTP id
 a640c23a62f3a-c513ab4925bmr2154838866b.30.1796167362898; Tue, 01 Dec 2026
 15:22:42 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAL0oAWQxWjMD+iG=D9Yc1jHY5Ec2UzU9ztGmHDFM1RJCd5fb3w@mail.gmail.com>
In-Reply-To: <CAL0oAWQxWjMD+iG=D9Yc1jHY5Ec2UzU9ztGmHDFM1RJCd5fb3w@mail.gmail.com>
From: =?UTF-8?B?Sm9zw6kgRHVhcnRl?= <jd@joseduarte.dev>
Date: Tue, 1 Dec 2026 23:22:31 +0000
X-Gmail-Original-Message-ID: <CAL0oAWSos7PvQd=ZuX2k+Xp0NcjMCGsokGA9dxjD2UcxsoOCzg@mail.gmail.com>
X-Gm-Features: Aa3M54qSpE8RYTFhSLHNwej-GqpdzWeDn9qXxuKDOxCx9UI-1QXlIno-w3_rt34
Message-ID: <CAL0oAWSos7PvQd=ZuX2k+Xp0NcjMCGsokGA9dxjD2UcxsoOCzg@mail.gmail.com>
Subject: Re: [BUG] HID: steelseries-arctis: Arctis 7 (1038:12ad) dongle stops
 responding after headset power-off
To: "srimanachanta@gmail.com" <srimanachanta@gmail.com>, jikos@kernel.org, bentiss@kernel.org
Cc: linux-input@vger.kernel.org, "hadess@hadess.net" <hadess@hadess.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Some more data from another user with the same device, with full
logs and lsusb -v attached:
https://github.com/ublue-os/bazzite/issues/6411

I see the same thing here: one 11-minute boot on 7.3.5 logged
171,180 "input irq status -75 received" lines before the dongle
dropped.

From their logs, the failure seems to be triggered by the driver itself:

- With the headset off, "input irq status -75 received" starts about
  6 s after hid-steelseries-arctis binds, then repeats roughly every
  1 ms (the interrupt IN endpoint's bInterval) for several minutes
  until the device drops.
- When the dongle re-enumerates, the driver binds again and the port
  is disabled ~110 ms later:

    20:07:21.372 hid-steelseries-arctis 0003:1038:12AD.000C: ... input5
    20:07:21.485 usb usb1-port2: disabled by hub (EMI?), re-enabling...
    20:07:53.432 usb usb1-port2: attempt power cycle
    20:08:04.792 usb 1-2: device not accepting address 16, error -62
    20:08:04.793 usb 1-2: WARN: invalid context state for evaluate
context command.
    20:08:16.058 usb usb1-port2: unable to enumerate USB device

- The dongle is full-speed (USB 1.1). The HID interface is 5, with
  interrupt IN EP 0x83, wMaxPacketSize 32.
- Same device and behaviour on Arch with 7.3.6-zen, so it's not
  Bazzite-specific.
- With the driver blacklisted (usbhid binds instead), no errors.
- Works with the headset on or off on Windows without SteelSeries GG.

Jos=C3=A9

On Tue, 1 Dec 2026 at 23:08, Jos=C3=A9 Duarte <jd@joseduarte.dev> wrote:
>
> Hi,
>
> Since hid-steelseries-arctis started binding to my Arctis 7 (2019,
> USB ID 1038:12ad), the wireless dongle stops responding a few minutes
> after I power off the headset. Sometimes it re-enumerates on its own,
> most of the time it doesn't come back until I physically replug it. When =
the
> PC boots with the headset off, the dongle often isn't detected at all.
>
> Before this the dongle was handled by hid-generic and behaved fine.
>
> Kernel: 7.3.5-ogc3.1.fc45.x86_64 (Bazzite build of 7.3.5)
>
> To reproduce:
> 1. Dongle connected, headset on
> 2. Power off the headset
> 3. Within ~2-3 minutes the dongle drops off the bus
>
> Log after powering off the headset at ~22:39:
>
>   usb 1-2: device descriptor read/64, error -110
>   usb 1-2: device descriptor read/64, error -110
>   usb 1-2: device not accepting address 13, error -62
>   usb 1-2: device not accepting address 14, error -62
>
> In another run it reset by itself ~3 minutes after headset
> power-off and re-enumerated fine.
>
> Booting with module_blacklist=3Dhid_steelseries_arctis makes the
> problem go away: headset off/on cycles and boots work normally.
>
> My guess is the periodic status/battery polling sends something the
> older 2019 dongle doesn't handle while no headset is connected, but I
> haven't dug into it. Happy to test patches.
>
> Thanks,
> Jos=C3=A9 Duarte
