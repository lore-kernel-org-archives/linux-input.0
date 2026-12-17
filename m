Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797541046;
	b=a3+1YQz/r49bKzgISBnh3hYMlUWdoEjizRsHwD5n2MQH/Bm7ZgzgsAGbjYIWxKYvt48U
	 UEXouF6CXvlByJ7uNiJL1e63eCi3tklXdAulDPsVmZLuROC6rSUI1LWn/N54JkpdX5K/M
	 qsEbSADFutOOr2YSgd8xSLVkKeNF5kJ40yJn0tky5cIglTaBOuY1PxJszn47DDK0bNMf4
	 sV6HpzeEWdJPKQoIJUDdp7RKKE75rjMPBKNLRORKQh8f1SU6AvehngJQrr+oqwbZQH2jw
	 ZphClzx57mE2Q0pVEK/puzqS5ZOugaYiYn3dZLEzD9FXCH7DSeuHYyqGONjVMCLpt5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=W+GPtyUsph/nzPzJR/BgPpchOG96cc4tejMa4p15sHs=;
	b=qSau1cf49ffZTVX66Q+YN0mtDKrTwMCO9DqoEHmMG5E183Wre5HhO7FOxyJ+yTbpVQKJ
	 5Ay3Ws/+2je+KKHdM3fJeh1L284U+338LlRm+luRaslYYLw08BpIpt8/Mrkotxw17fhh+
	 kig7Fol4C+9zZQIsIDKyNTAKIEIlVM5j4ml3DgKObIqD1OpvYLXufE8Du+ieifovnfuy5
	 Ka+8PBlzoLk7ZyMb3620UKcaFvk29pBW9MNFU1Qr04Y/a73aJ27tcCsMmCZAyrC0peWEr
	 prYfCLVVVqtQd+Sku+bUXF44YbzRCaeFMb7SgZPFyimeVPOru9KYlPn+87NNqcwYUzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JqfKkXgO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CAB6606A329
	for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 20:57:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CAB6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JqfKkXgO
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f03f3631b2so6446825ad.2
        for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 12:57:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797541046; cv=none;
        d=google.com; s=arc-20260327;
        b=InJ2+MoOZ7fpYUIQIKJzbjRjn3F18Ci60dUbJMAU3tlWsR6uMU/KXYZKgUO4CDIeaX
         u+CSNOtfh6DArn+n1JHWynpaK9OpuSaDZNnbBSPoyAEdcNr8fqfiKiSo99s7stx1oMz7
         8rPmC8Rzb+aAUSY1LZJQx2q26WW7AeSmQeiZFj+A53ZeprlTlDXr3jgPnxZMBmrG24Ef
         xOfQtoaytB1o5y6UTDg7RXZPwrHNQ6E/sVj3coxwV/onYYOiCSt7Bs3BLtyrzm/ICHIR
         cdymr9DpeL0e+hb5+EZgUVdtGvywWXrQo5qdzl8/wAI8rwcSo4e6bW0xPwtgZuOPvwkm
         QtrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=W+GPtyUsph/nzPzJR/BgPpchOG96cc4tejMa4p15sHs=;
        fh=8UqwcyHgxE4bpWAE2B1911QXVSIhGxNb0Rx3ubF60nE=;
        b=dPGTkQpMEPIRB5xMSLxC4bkWPMNIA36cahCadjQrK5L/RtwydTu0+NvZe/FZF0CER8
         uQhMOadtiqJCAzHDLtpZJuKbcR/p4QI+MbpOfiwmMInmcofC/sh0XWCGI9GEB5BZFEQa
         9NSSm9jdc8mExFUaEigQeFs2mdRZsVHkOVfxK47qmTRldBvaMy5bfPkipU6ucvhUWkz8
         0+yfCHyrjXca/fIUabK8ujmuXeQvQqHUFEVVCzHbo9Bi5/vYYNpyzFSwvy2I25fFvaW+
         wuXou5Xhc62SiprPUC3NzkgwMDb++c1WgzXAsh2JzmE+uncqrJeo1aZPHiGnqYqda50a
         E6mw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541046; x=1798145846; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W+GPtyUsph/nzPzJR/BgPpchOG96cc4tejMa4p15sHs=;
        b=JqfKkXgOEc4TNy0WcqCW0DlLhjoZsNrszILnLVGybBd4SRbeP8zpcczBomgYpmioqY
         xWQm39b9LRn+HiiznGyYylC3+oG0XY7U42d15Ye6K73s1bUljls/kiOE8Z8vE3kc4HYk
         r/H9H0yXVwxjRT632bTBpx7mrqJ4GyGZ3kTwYbZAZ6K1FOqCuTKjIewAAYxMOZY70tI1
         alhVBi+E75P1sX8vd5gZPAnF4X4YXisi+gIiCeyWwW25LNMn30EytmtMufCjgYAgOvGl
         w3FtwlrLwF0a5UXRiZ6unxsa8Ku+TpeVZ+KvVulblvnI8EWRqN1u0eqWlGpbDZvIV/A6
         UZjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541046; x=1798145846;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W+GPtyUsph/nzPzJR/BgPpchOG96cc4tejMa4p15sHs=;
        b=K3RTpiytCTekKowsYwgXIPeIPzQxHobTr5MqGjpLNZElko7vdYC8WxNcYp72Y+K6Sz
         uM/8rPdAxVdXECex3/0vQQTFEuuKRJfIzQbOKM1pkBxJvXIJzk0LQGxJ/E9Zl3k5OAbt
         Kcf+8ZnG7QXLsGIhPDCiLFRJ67M7zkPbRP+Flhq/eBsx0aDMKII5dym1TSa68JfyFvyx
         ylMM5gQ6X5OohVY0JfzDuepFdS73YzwHHmBJYxv6rbDCDGoENr52sXLAoF0sHDzBBTPd
         YCIBn2SeBehXOl5mg7zldiVXI/dgEeJ3dqlb050HRSe4cNaA+gGduosRh5gQ9u8q4TQR
         QbiA==
X-Forwarded-Encrypted: i=1; AL+hErETE+eA0D8wlcvgymm/fhOn2IcwngKL89uCvKXpURmrYd3Fpck7EHZsE2NsONqVcykCNx8i32ZGRSNW4Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFWxBJ0SDRpNYVkaSDHY9U6suGErbch3PQSmD682Hxs/FXcAnzn
	pVZJEHNEafThDJ5AodU/UxDd9aa4YU5sR1nWdXueS0WfQNC2vnp1D5szLSb96qX8CCcVBFz9V0P
	jWMXO3AuBR6/nHkdau/aAiw1Q3UKFQoE=
X-Gm-Gg: AZFdTZe1DPDYHnGDj9f+OddnDpyHDgNra4N4eTpYOWn7ufsfZg001JucDyza10z3E1x
	7613OJ0d8ISQFFSdB6BiA3cJnln8jRx7wBL/DoOGelV9ulrtdMlpuNGrNIwEdkgLy6aZZvPoaYd
	c/CWnNgH1D6Qd5SXBbynC0qOsHB1wBJj1EeFrKkcV9B63UPCpEogeFf4MVeGPomwolka8tl4To0
	yJg1N28JR2YFEcL3WnNEZgLFIKMlrT/mHkKaK6LJZ4MqkuJ+XFGL6b5bijEKxtNKde6b0mJC4m0
	vAlSkCR3LcVEJmj5TJ8S853VP8kXWMKFCa435zkF4ThW7CuAEm1FXngUTSRP0TreQo6ioOSPxB+
	28WQb+xI1hr77QvxRsFwBAbqPHjPVKCQm0Kqjl+hAHX67h9pXdvjTiQ+IzButT2+zpArFeeu65G
	r0Eg+GFrdNlzUU364=
X-Received: by 2002:a17:90b:1642:b0:3ac:ea3b:f28b with SMTP id
 98e67ed59e1d1-3b96fe6fc30mr2334826a91.24.1797541045561; Thu, 17 Dec 2026
 12:57:25 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAP2PDzOKxjVfLKfd=kePqLqwyoscESvLrCvb6Dow4oBC2u=WCQ@mail.gmail.com>
 <010601a27c1c7395-b4d7ee28-0c7d-4554-9ff7-2ef60477e189-000000@ap-northeast-1.amazonses.com>
In-Reply-To: <010601a27c1c7395-b4d7ee28-0c7d-4554-9ff7-2ef60477e189-000000@ap-northeast-1.amazonses.com>
From: Curcble Forceps <mqf080@gmail.com>
Date: Thu, 17 Dec 2026 21:57:12 +0100
X-Gm-Features: Aa3M54oa5loOLBGfaTyegYdw9ufaWyK4XnVFVhUXvpOo-Gu7Wqmxu9qffJv62EU
Message-ID: <CAP2PDzMNgtLLHRswrsLYHKvyHjKg4OPxRNgweJYtq5FCzT+TyA@mail.gmail.com>
Subject: Re: [BUG] MECHREVO Yilong15Pro (GM5HG7A): keyboard dead after s2idle
To: Tom Song <cucumber@salad.best>
Cc: platform-driver-x86@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-pm@vger.kernel.org, Shyam-sundar.S-k@amd.com, mario.limonciello@amd.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Tom,

Please feel free to go ahead and prepare/send the patch -- combining
`spurious_8042` and `need_suspend_delay` into a single `quirk_entry`
makes complete sense.

You can use `Qingfei Meng` with this email address for the `Reported-by:`
tag (rather than the display name on the From header). Once the patch is
posted, I'll be glad to test it and follow up with a `Tested-by:`.

As an extra data point from daily use since my last message: I'm now at
33/33 consecutive s2idle cycles over two days across two boots with
`amd_pmc.delay_suspend=3D1`, with zero unresponsive keyboards and zero
`Failed to enable keyboard` errors (just occasional non-fatal
`Failed to deactivate keyboard` lines, none affecting input).

Best regards,
Qingfei Meng

Tom Song <cucumber@salad.best> =E4=BA=8E2026=E5=B9=B412=E6=9C=8816=E6=97=A5=
=E5=91=A8=E4=B8=89 00:49=E5=86=99=E9=81=93=EF=BC=9A
>
> On 12/16/26 03:16, Curcble Forceps wrote:
> > Hi Tom,
> >
> > Thanks for the follow-up and for pointing me to amd_pmc.delay_suspend=
=3D1.
> >
> > I tested it on my machine (MECHREVO Yilong15Pro Series GM5HG7A, kernel
> > 7.3.8-arch1-1, BIOS N.1.09MRO19) and it resolves the dead keyboard issu=
e
> > here as well:
> [...]
> > That confirms `need_suspend_delay` in `amd_pmc` works across both
> > N.1.09MRO19 and N.1.10MRO28 for this DMI.
> >
> > Best regards,
> > Qingfei Meng
>
> Hi Qingfei,
>
> Thank you for running those thorough tests on N.1.09MRO19 so quickly!
> That gives clear confirmation across both BIOS versions.
>
> Looking at `drivers/platform/x86/amd/pmc/pmc-quirks.c`, "MECHREVO
> Yilong15Pro Series GM5HG7A" already has an entry using
> `quirk_spurious_8042`, so instead of adding a second DMI entry, we'll
> want a combined `quirk_entry` with both `spurious_8042 =3D true` and
> `need_suspend_delay =3D true`.
>
> If you don't already have a patch in the works (and if the amd_pmc /
> pdx86 maintainers agree with this approach), I'd be happy to prepare
> and send it with your `Reported-by` and `Closes` tags. Once it's
> posted, a `Tested-by` on the patch would be very welcome. Or please let
> me know if you'd prefer to submit it yourself.
>
> Best regards,
> Tom
