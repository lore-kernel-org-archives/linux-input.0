Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797362173;
	b=Ey5IL85pd4sz6C4YsUH6R302Bm6NjvYwicJQ7QQa9NXU+i1FMOLueZgscjZchBqI6HDC
	 yspDlEiTI9HPsMijftVXBhsWMnGzGN7kz3UzsdQ/MOvtyIBtkxndBN9hT328La5Z+8MgP
	 OCsAEM0MkW8e+ZfsGLyIda49yf8RnxCM9Cmu0M49t8o4C1MljBq4scmk+LQOW+TQqRtko
	 dSE1+z/Aa6Ufy/sJRrkn65YVppwjuHUvY0GSU+UEgbewRlyuKhzGrs2yyQ4e3fybUjCT0
	 vmlxo2Ky6v23wWDwdbwSDedQN5De9/CXtL+GT6oFB5ckPXS+csfeRiJO4NjL+jFLTcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lvtEa4RQdmlMR0swv4UC0rnquqH5VSMCyHysuU6RMog=;
	b=FQpjkKZTnPdLShk2F/E+mvs8v7/uH9ErbyRWtipuuiEI/h9TcELEtIvzYB0jPEY3b5CG
	 /tBka5ojlrhn7YltT24/g+UN2D2WFPz8OqvAhIpPq4Vs4FRl7vM8p7GjE0sISowIxhZo0
	 aEnZ2aey6wjfM5AOqhzxz9mBv4R35L9x0V3a4KgDUNP3M7qWMnMA5Ci7D/ZmyAuve854+
	 ECnhmDYyXtWJunwtJhoiQUDuqLOhk+NkXi05mnuwBqde2KWFERp12pgmkDuft8Z6o57i0
	 r4BDY/AsiCk9qUWBQig3LB++EHDSglAV0vV8YLkv4E1kPMw4QcV62MspDEnI7VEGXXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PX5h/YgK";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E9F7606A321
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 19:16:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E9F7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PX5h/YgK
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f4f5bf835dso8611855ad.1
        for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 11:16:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797362173; cv=none;
        d=google.com; s=arc-20260327;
        b=CWH+6f8X4Whxj8e697fsw+Ai2S+msIZZyN2A/6AqdI3+yYrlUfZ3hUnnhbe8q4XGZf
         BDnxRHYI0wCAQdbN7jCMYUlmWIo5VLOwgUye04VBcLm1CpdDm+Od9eivob7+EF5Pd+gA
         bCN2VvE/OADN2W0ML6xr4Bfye1tJQwEhZcCknvJm3dXIWdPdgaE8rnPcVOOgYP6FUrdB
         4+re31Xe8MEtC/S6jlNwZ/51DqBFKtCq0Cv7hWxAtIT24d4TOyu8cRh/Lfv1C+7cOkZ5
         ifACD/xSXVRgTJ5rIDQOTQMsOIlXWI1eKUWNHz6p6Ak8TXKdhf41By4+x4G6efKVZTIk
         P4Cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lvtEa4RQdmlMR0swv4UC0rnquqH5VSMCyHysuU6RMog=;
        fh=rxUhguJeJ6ofLFmXd+yPDTCHonN18QmaXvpK/EIVNoE=;
        b=DAqgcd39yvvyE0sjUarTbl1xglfI2cr7zavpAohIBNfN8WCFgNCa9sdy6+JIc1Hv+x
         8ZI78EbLqIlIjuqJJxCmM6K52ivbuJdMHyABf9Px8+m3ROz7rEV6wlB7AsXKHTrvqSD2
         cyZPEVXUKzw8gLz8kIaglb8104kf36dOE4DsRVG+XmD2BXfZ81xRDTvRtRlw0GlLi+/b
         dzDAgIsqULGzq9k9Ce5YbYPJyJHbFAw7fmkHuGyakquW00rT6SX+pr4CV0YqL8d5EwuG
         EBgO0APwwlqCYi8Xawi30wB33sQqFKyeezNRedWHV0xeITeOay4+X6+11+zuOkMGAVS5
         dXPw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797362173; x=1797966973; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lvtEa4RQdmlMR0swv4UC0rnquqH5VSMCyHysuU6RMog=;
        b=PX5h/YgKAmAkm5Q6zR7Pp4nczH+6pfEAWQouGLCovty/qkgSbblWLdlCOLKNZ5h5Lx
         BFSfvhGTtXQ6OVmLLE98rzJKTMjJ0ELx699qJsi3FW8s8C9EAM5BVc3UAv4ZtNLddrqD
         1wFRWUQGpecA2uO7Zukow4lCZpiCLQ6cJ3qcNdhQpZzZGobs3vCeNgtHTYIDeykdp2Bn
         fo5E2+P2tsw8A7Hrlbs5AtRS/kVEugMjHDk5HyQ27QCciWlUitcMeqDgNFOJ9A1y0zjW
         tl/dglqrv24I/y9Ifx5qycU2orI+1Wxwm6RiMYb2TmWQ4PPjr0zA9hBH5/cCIjOKDcSs
         WUQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797362173; x=1797966973;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lvtEa4RQdmlMR0swv4UC0rnquqH5VSMCyHysuU6RMog=;
        b=a3za5DWOMhukbmPMieB4N6lveAZMCKsQm/r1av3B0bhorGYoANaGC6AVP6P1uFOMd9
         tNUcwoipYCYgwUj82HSuRPsWxnrxBOUkvI+feUC3/yzfCRBUspCSjkW1t1lHO6BP/oLz
         LPBTfmdRDjLsJ2wRTTkeX9I3p6fYiXRy45M/peCIAh4+QzXxZCfjR+OQI54SwE1GiPvZ
         /Kdb5PoOji+plmB+23zl3p6kTDt0tmzgtD+shEvrMZnimNT1Bi69+S8H2TxLIdNKOQjC
         BH/KrgCYqBgGWT0IMrgczYZUInqg7GIfOn0IhOlkGHzmbamokFZ+4h9cSBFWiKLDnzQ2
         wKMQ==
X-Forwarded-Encrypted: i=1; AL+hErH80pWdoyVsihCbHhGS3N2V6hIA6Lm5zC9PO2Qhtw3UBrO3szwY8Je6ImI0cPH2arzkDSRCH9b6TDVqWw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHZKWz1dW428EJhZTP4Yxo4udm87jARmGhHZu3FzEeBuEUDM5Mb
	DZPiSxgbi69C19U0CKE9KgOC0ohGAkZ2zZx03K+TvJm5vYchZgIch360KBRk23Xqn9NuyRU4qiL
	Fnkxqij6YowU1cydt/YQ3uRkWSz8VopLzgBj+i78=
X-Gm-Gg: AZFdTZcfvZhGrwOEor+7KkBTlPZlfW8CB299R/ihOhnZkceRkiVeBLpLRT9NmKUTXBJ
	3VD4+FigFBq1nEwM6ZtFnL/iPFmuEWo94QD1fuHCLUdP3mBiuqxEBpNAzWWIKnNxkCKP/BBlqOU
	gdcah07u5WhtWV+yOZgBD+jrHe7is8TQt7KvuzSxjSQrJuVbOejWJ1pJEIXNuwCIN+dDsdk4FYl
	E639NxVHUzvVGcWrTJCe+gM0rDhfpyXRHDNUy+Qd1+pvYcHGhcfUF4y+LlIeaz4WSIXZJJtBdMX
	WBpQ+bY7gPMJSbfoJ8S+cmFj3/jYKgSRx8yVGW9xe/ykLVS2MO9h5vkx958C/hv4PUVia43Q3Vb
	v7UayCGd1q1L8zzI13nEbDD1kqr+UO501SpYE504aLvdP9x85PAVsBKJ5/cdvrCDDqNOz0A==
X-Received: by 2002:a17:902:d509:b0:2f4:9806:6213 with SMTP id
 d9443c01a7336-2f51f1b1afamr2529995ad.8.1797362172347; Tue, 15 Dec 2026
 11:16:12 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <f8889b684bd17ba939427d1b83861850@gmail.com> <010601a278d390c4-9e9da017-daf3-44da-b113-6dd26814334e-000000@ap-northeast-1.amazonses.com>
In-Reply-To: <010601a278d390c4-9e9da017-daf3-44da-b113-6dd26814334e-000000@ap-northeast-1.amazonses.com>
From: Curcble Forceps <mqf080@gmail.com>
Date: Tue, 15 Dec 2026 20:16:00 +0100
X-Gm-Features: Aa3M54p5wABGfIZ9nLsrEvHpamotUCccDRgFyjYRBFrCklrmd_ETTSmjrLu1kiw
Message-ID: <CAP2PDzOKxjVfLKfd=kePqLqwyoscESvLrCvb6Dow4oBC2u=WCQ@mail.gmail.com>
Subject: Re: [BUG] MECHREVO Yilong15Pro (GM5HG7A): keyboard dead after s2idle
To: Tom Song <cucumber@salad.best>
Cc: platform-driver-x86@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-pm@vger.kernel.org, Shyam-sundar.S-k@amd.com, mario.limonciello@amd.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Tom,

Thanks for the follow-up and for pointing me to amd_pmc.delay_suspend=3D1.

I tested it on my machine (MECHREVO Yilong15Pro Series GM5HG7A, kernel
7.3.8-arch1-1, BIOS N.1.09MRO19) and it resolves the dead keyboard issue
here as well:

1. Runtime test (writing 1 to /sys/module/amd_pmc/parameters/delay_suspend)=
:
   6/6 consecutive s2idle cycles resumed with a working keyboard and zero
   atkbd errors (previously ~60% of resumes failed).

2. Clean cmdline + cold EC reset (power-off, all i8042.* and atkbd.*
   parameters removed, booting with amd_pmc.delay_suspend=3D1 alone):
   4/4 consecutive s2idle cycles resumed with a working keyboard
   immediately and zero `Failed to enable keyboard` messages.

Like on your N.1.10MRO28 BIOS, `atkbd serio0: Failed to deactivate
keyboard on isa0060/serio0` still appears occasionally (3 of the 4
cold-boot cycles), and I also saw one `Spurious ACK on isa0060/serio0`
on one cycle, but neither affected keyboard input.

Here is the full line logged by amd_pmc for platform-driver-x86
reference:

  amd_pmc AMDI0009:00: Delaying suspend by 2.5s because
delay_suspend=3D1. If this solves problems on your machine, please
report this whole line to: platform-driver-x86@vger.kernel.org so it
can be automatically detected as affected in the future. System
Vendor: "MECHREVO" Product Name: "Yilong15Pro Series GM5HG7A" Product
Family: "HPT" Board Vendor: "MECHREVO" Board Name: "GM5HG7A"

That confirms `need_suspend_delay` in `amd_pmc` works across both
N.1.09MRO19 and N.1.10MRO28 for this DMI.

Best regards,
Qingfei Meng


Tom Song <cucumber@salad.best> =E4=BA=8E2026=E5=B9=B412=E6=9C=8815=E6=97=A5=
=E5=91=A8=E4=BA=8C 09:31=E5=86=99=E9=81=93=EF=BC=9A
>
> On 12/11/26 03:16, mqf080@gmail.com wrote:
> > Summary
> > -------
> > On the MECHREVO Yilong15Pro Series (GM5HG7A), the internal PS/2 keyboar=
d
> > is dead after roughly 60% of s2idle resumes (10 of the 16 complete
> > cycles in the retained journal).
> >
> > [...]
>
> Hi Qingfei,
>
> I have the same laptop (MECHREVO Yilong15Pro Series GM5HG7A, running
> Fedora Kinoite with kernel 7.3.8 and BIOS N.1.10MRO28) and ran into
> the exact same dead keyboard issue after s2idle resume.
>
> When testing on my machine after cold EC power resets (and waking via
> lid or an external device):
> - Trying i8042 quirks (reset/nomux/nopnp/noloop) did not stop the
>   `atkbd serio0: Failed to deactivate/enable keyboard on isa0060/serio0`
>   and `Spurious ACK` errors in dmesg.
> - Booting with `amd_pmc.delay_suspend=3D1` alone (with all i8042.*
>   parameters removed) completely eliminated the unresponsive keyboard,
>   `Failed to enable keyboard`, and `Spurious ACK` on resume, leaving
>   only occasional `Failed to deactivate keyboard` messages without
>   affecting input. It has also been working smoothly in daily use
>   since then.
>
> Could you check if booting with `amd_pmc.delay_suspend=3D1` (or writing
> `1` to /sys/module/amd_pmc/parameters/delay_suspend) also resolves the
> issue on your N.1.09MRO19 BIOS?
>
> For reference on the platform-driver-x86 / amd_pmc side, the DMI
> fields reported on this machine are:
>   System Vendor: "MECHREVO"
>   Product Name: "Yilong15Pro Series GM5HG7A"
>   Product Family: "HPT"
>   Board Vendor: "MECHREVO"
>   Board Name: "GM5HG7A"
>
> (I also posted these findings when withdrawing an earlier i8042 quirk
> patch on linux-input [1].)
>
> [1]
> https://lore.kernel.org/all/010601a2773fcdc0-9c9ad012-019f-4aa3-a163-bf65=
5c4ce612-000000@ap-northeast-1.amazonses.com/
>
> Best regards,
> Tom
