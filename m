Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797713541;
	b=krbgVLg/EZrrygQRkyrpf4DWsb1+IarnM0DnzNnk51n1NOKGo2sRt/yJivW9vq7mRCMI
	 K+rWdwqOdzoNhD+QFn1cFSmY0gupHmk5MpEwHyzp9G22mQwhPBaqd6PNtkmRUmwEFS2NW
	 5iG0RB10w0+u9B7HWGUbzxH4qydP6alBBICBkdI+ySOH33cTFwT0CmC0jSMvh4Sxr+xAq
	 VgM0pACFAgnqQ2EziKHTZhDYxDnXn0bsgOsHcJj1L2jYFCtwGpRUr9zR74eo4Pf9+M+X6
	 WdOWDJwrYjrxZg/rsHD1F71VqVVqKQGwAsXwIWPoyng3qVI1FA37HYLy7twwaJBADgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797713541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WlH+y54MWnqL1Foh17XUPrt7zB3IydEmpUpBB8da7B0=;
	b=EDpuQn0sYhNsDXwjV5QF0OXYisxm+wzKsSItXpD73qq2Hj/r7JayfL085wQPkZHXWOt3
	 xtq2N3FiSxEuz6wUiwtMv7vwJpL6qhLpEQKa82cVkFRagc0ASUBuysJsqTUbsbC00Kc9/
	 0QCWoBMwq0/padrIEKdhRROdzg2j/NcgImfIV+89wMY8Lr5ITe6y4S3xl9GOEdMsI8Tvy
	 MGEBJRAFswmZLpvFahJN3n+VJJGUqM2n+/IBd7bLvBh4dGRf+YDXv/j7LGVNNnfpR+CTT
	 XoGupni/YsgZRFFN0KpF2PWUya66Ino+eVa3aokRQZXfv+jZgc5WUFMAExX0udvsB9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BZMioaqf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07ACF606A332
	for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 20:52:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07ACF606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BZMioaqf
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1b586179dso1005260a12.1
        for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 12:52:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797713540; cv=none;
        d=google.com; s=arc-20260327;
        b=FWVOWu+4VGR0Hdb70O408T9heNifgREBnUfvs3MtEJHTVHMsIQM+jONoSmgvU3648F
         3ufDkRtmJ5j1MRC+PjoIR5oHKXY5TLUBzztdmil7TutuykA5WWnUMeIggknebglfWScm
         w4cS+s/Gx0s+XnLf0f21aFXWQMDauEhgsy/MRNjWSTsQ0FsmDFnGusD+27t9FaGAdhiC
         NlXAhPfSj2Dbf1Blla/S40d2W18lr6J+AVdmgULjxYY5IHytNitrXBp8HPXjfFLruebn
         6zUDk9LY4DtsJmyxWwB2VJVHSLuXPHa1DrzDAmyql4y7gIDJSSIrf0+CKN6PLQxsl3pM
         gIyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WlH+y54MWnqL1Foh17XUPrt7zB3IydEmpUpBB8da7B0=;
        fh=ei/W4uf8QeXnlFjsibOljeQnjVFUBk0KYpots13XS6o=;
        b=ewSGPFpihD68Egk3hiUYr2Vl8geUoEFuw59jrU4yCS4Sp0zb0u5dVBaH6qwxbRTk7k
         lTgreAtKlpeqAkHk/dUokbl1Yr74x3CwBGkaFSeUZldE0SMBjXLn3ntAS0oLXq/v2a8G
         umc5Fvnvj7wOK53K4Z1tpF1/2nbU6s3rupKEpk8asQgoo72dnQfmOKkuLd/jOcPTQPdn
         v1mB4oZFh9etDBv0KFwz2e6/J428jrEvW/dHsyvwd2cyEtmX7IqBYhpg1MjscoQDwcaz
         FDegcFYwdQWXxp2r+Em84mvp3IcFAZB4dHaqSHDcHy+/pD+PHn9OxzSxDMuC+uQkz773
         5e+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797713540; x=1798318340; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WlH+y54MWnqL1Foh17XUPrt7zB3IydEmpUpBB8da7B0=;
        b=BZMioaqf/xv6rWUV64jGiFQNT9a9V3pOrJ4JyqFSZxxFSF/T7iLlnhYWmDwn5G6u4q
         cLymnN3a1SMazPziy4W9S8otJpBnkkzD0FyK7WFsv6ja5cFj9Sq4VOZf8AeOJ1NUQa4i
         NcLwHHKSbQ42VWTbVzreCzaPpwGHWfBo2kUsSnsGMlHzRyFihzBSyhfOwk0hC4m+c3KF
         EnUnwmE22/G4U953sCQx6yKb+1HuOjCqnvsuXfkaQf6FxTJ6yHrMAJi0FmED3caECPNS
         Wqcl9ig80ixQQ+SVAEQjGuXb2Z1ZnDhnh3Oxx9TImrz+LDbh8/q5+gP0kblWg7AP/wOk
         gn2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797713540; x=1798318340;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WlH+y54MWnqL1Foh17XUPrt7zB3IydEmpUpBB8da7B0=;
        b=mA3pe9IFr3vSXhFGO1hl8Ht73aQGsh9hGBRTxeti5FI2phU0tRw8rSBV8nyjzAyU6X
         4w6Q0Ovbbe40Ozh7M4ZOb63WG1ZjSWrBiqVKvjDddEJgCrND+v3MhCejRU85nJyugv4p
         nR7z590eAlrfmkIycLgWvdwCpio5YdSe+s5QZP8E4ImmHTuXHvn+G1b5HPm4YHPxZfdb
         IVbqCQMUZYGdzLNK57jEtZyXaOdx4RP/yPIaX6++mdydzCw+/cImSfWyHy40bvk8bkHa
         IUJ2mhmS6kKOU2a7nM9mBwGDZmGELJ0wLfD6TRMlX9IbGgZN8lp3zIPGASzyhU20NSMo
         4CsQ==
X-Forwarded-Encrypted: i=1; AL+hErHpMo6x6kRUYlaXqyuiTr9rGdXDaaWQq9s6eXhQvrU53A02POdt/T2M/V7UgcOpFAheCuXUj2nojN8p3w==@vger.kernel.org
X-Gm-Message-State: AB4q+uH4JiMuQFOkrFpVTWWxfLUSeLC6AKP+nHOL61UbROuUi2Z09cfo
	W7v/jhuuQWdu/7ScJ4tcJXhGEH3NHyLp4Ph8M4Doywr1ZfMORNtfqeGC1Zt0YR6ic1wPfrknAI7
	sFG3hQFVkvSQsPQtjASYS21VzJyaXisY=
X-Gm-Gg: AZFdTZdP9ENrumb+ooSO/IA+hf+1Z2WMYWH7SyRKka5HgBC/rL8F5TwiQycDC00ddKW
	Vl51fUw5rnzEz+TcQoxaauCRAy1plX5BApcFkIbLMAutJ9vALR4mfWspQRbYnYiUfV4tAr296h7
	SnjmQhMGFwHKLT//fQAf8LvOU3D+nfKG+liDxEM3X5Hqqr7H5TCPTU5jAvqz3oFalWrqopTMawm
	nQB8qMMqRJzWfNbuN63I27d1Rf/5o9QzDJOXNHMPZ9HbcNjq0RT9YBygo3izy5uTLYaS43mCqTk
	Emz453SNJncXtnrZzEG1r//zDrMSzDU8eDD+r1zuAmEqjmXUD7OL51E7yETzgFPBSBMOsGX7Q+J
	C6FdFVrjZYJH0wNBWcYmidiVOf2VJii0bueWKuubzJb04LIUSTBrmpvt0pUCT86XMCcs226Wm2L
	LpJ2xy
X-Received: by 2002:a17:90b:1fcc:b0:3ac:a6a5:5757 with SMTP id
 98e67ed59e1d1-3b9b3f0f16amr1639960a91.11.1797713540271; Sat, 19 Dec 2026
 12:52:20 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211082859.97967-1-kenhou@kenhou.net> <20261215182941.774873-1-derekjohn.clark@gmail.com>
 <20261216104519.1032985-1-kenhou@kenhou.net> <CAFqHKTn5PZ1D1oTKhNGAnVmoE9zi4WSarAEOFKmO4sJTdV2EWg@mail.gmail.com>
 <20261219155948.21434-1-kenhou@kenhou.net>
In-Reply-To: <20261219155948.21434-1-kenhou@kenhou.net>
From: Derek John Clark <derekjohn.clark@gmail.com>
Date: Sat, 19 Dec 2026 12:52:09 -0800
X-Gm-Features: Aa3M54pZ_I1XbQxqi1-czPzDXqIY2foNJ3TqfQjaI5ttzZVzCjma1ARSHzT43Wc
Message-ID: <CAFqHKTkjV5VU37Bs7BVU7h3=XQUV0vb_39+b9td4iOmWP1BTGw@mail.gmail.com>
Subject: Re: [PATCH v6] HID: hid-msi: Guard against delayed 0x06 MCU ACKs
To: Kenhou Iijima <kenhou@kenhou.net>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
	Denis Benato <denis.benato@linux.dev>, Zhouwang Huang <honjow311@gmail.com>, 
	Ana Veto <green.koala2979@fastmail.com>, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 7:59=E2=80=AFAM Kenhou Iijima <kenhou@kenhou.net> w=
rote:
>
> Hi Derek,
>
> Thanks for rolling v5. I have rebased the ACK guard onto your v5 series
> and sent it as v7, with Ana Cc'd.

Hi Kenhou,

Looks like you missed the message about be sending a v6. Not a problem
but there may be some more churn. Trying to send today, but testing is
slow. I'll let you know if v7 applies clean or not.

Thanks,
Derek

> The two hunks you flagged moved onto v5 cleanly (__claw_hw_output_report(=
)
> below READ_ONCE(drvdata->suspended), and the -ENODEV && claw_removing()
> early return in claw_rgb_queue_fn() right after claw_apply_rgb_state(),
> ahead of both the -EBUSY re-arm and the retry budget). Two small notes
> on how v7 composes with v5:
>
> - Window-wait exhaustion keeps returning -EBUSY as in v6, so on v5 an
>   RGB update that hits it takes claw_rgb_queue_fn()'s 500 ms -EBUSY
>   deferral rather than burning the 3-retry failure budget. On hardware,
>   routing window exhaustion to the failure budget caused a ~5 s burst of
>   back-to-back SWITCH_MODE writes to give up and leave the MCU LED color
>   stale relative to sysfs, whereas keeping it on the -EBUSY deferral
>   applied the pending RGB state cleanly once the stream stopped.
> - Since v5 9/9 documents closed errno lists for button_m1/m2 and
>   rumble_intensity_*, v7 adds a sentence there noting that writes can
>   also return -EBUSY when an earlier command's ACK stream outlasts the
>   wait bound (along with two minor commit-message clarifications).
>
> I also tested the v5 + v7 stack on the MSI Claw 8 AI+ A2VM (0db0:1901,
> fw 2.30): commit-ACK latency measured 559.6-563.4 ms with subsequent
> profile writes held off until the quiet window closed, concurrent reads
> during a commit ignored the late 0x06 without completing early, queued
> mid-commit SWITCH_MODE ACKs (~16.0 ms burst) drained cleanly before the
> next write, unbind during an open window aborted immediately with
> -ENODEV, and s2idle suspend/resume replayed deferred RGB updates after
> the 500 ms gate.
>
> Thanks,
> Kenhou
