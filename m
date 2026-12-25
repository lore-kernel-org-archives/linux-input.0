Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798195631;
	b=LFfugvWVsFkRy7sJdt4jCnm21tKcnve/RiTjw1JdwvcJiua31mDsJ10EMYwHlql0go/B
	 bBSbFDTamE3EAMOp4DLmijsXMH4Ak6WvCMQqneLBde62qOmsZFfju7hGeSl+Uh8Ob6tue
	 0jCzSJfvlPof3zjJLz1mfRYhGW/lfxaHebY40ewvZPHZeKISgH9dCz1+ItAwDvOm+uEyS
	 sG3MxH+ZkHqlpPCDGLIKX8u2DcgjvKzvBS4z9HY+8IRvwiSp/4Hp4z0B6abJc+vpINsvl
	 M1qA51P3qgfGVgp6cBeU1dD0ohQzDdscJ4LF8vn3NSZ9tDzwSyi+NYPKn+cWedj+w0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3zZzNqlSFQekWuImyhOPpgL2XrK3Ifr5WsLzvN13UsI=;
	b=CYe+nDWHAiOr/bhRFA6o0wAy2fWbs8F3xH9BZendT3XjaVFElYg/Y8QR353mKuGsY+79
	 NewmuFcQqIy6Y0i9DlIqnO96Uz8/gMArmnyeB+hxwHsITBcofRyDr/7LTI3n741hb9Y92
	 Qjovz5Sg1/83yLNGYlbsJ2Zrf3/RDZ5XNkBxG08Z2waltAhF3yuCR5KMTwwAUDFv3C+rC
	 zRTxdbPKKagHJL65wUP0nm9mI1kniOQsjwfTdxqUuFmSLmEjZC8U+7yUnY0XWIdmf1XGU
	 LMpNuWJIPgxMwGd4ymYTncpOar5TqwkJ/Nb2DK0dMTD5ypL4bmkwkH9oMnwdPMW9HiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qAG6KzSD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4496E606A320
	for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 10:47:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4496E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qAG6KzSD
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3b008db1662so34375711fa.1
        for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 02:47:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798195628; cv=none;
        d=google.com; s=arc-20260327;
        b=eeyKswSIY+T9bpeRNLVVmwinZSG7F8we3hIHSG5qjTJZrekIGm1Zv8+IWwjmNTdWFP
         uqsBzTopoyTrpP6eqAhbM5R+soEVhWsjpjKP8qHPaKrqVZi5edNzR/0+NdK5B0y/TIi8
         v91q/DrYJ04FlN6xz0hqm9PVMOjJBzPAKvdi8fR9+XCBicl/BJ/f52LEWUH7K57viUDK
         4bWYqRn2i0VHtIITP7LCXK2NspwinahTzkC2XPkFYlgout5eEekqmwXHeU0SDSwGddqH
         l8xvqIAgv2zPvTTBfHM779JgmvhXAc8xItH2yHoMtvhOm5mgcxVIRkHO3IK4IUolI3p9
         zKpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3zZzNqlSFQekWuImyhOPpgL2XrK3Ifr5WsLzvN13UsI=;
        fh=Hh3lmMKCGZueqr2WDlzTgDjrObIy+7hTWbEMt7OHDbg=;
        b=NO8O+ibHPWLevDPpGtTYC5GKTmecoBKUVAu1xqIhfQ8H6jLyBqgo4I+PbU/Nxb2iuW
         IrONTfboXL+sGCNwSdHFkTGzng2Mvz2E9QB5zmqeZVKzs8nsQ3GtMZNLeIbFR044X9Wi
         BfE5PGyo/ieOwFq1OSHcx12HHKMTreYUD4CDhJvRdJL55evQ89DrkkPY84+b8SXalRT5
         sH6xlkD/CGbHgJvNMDg3p5LStXD1d7Zjt+nOljKccrMb9U3Vuhepu/ebokmodxmIRFZt
         5i8misT7IlO0/7Fpn9Y3YzcRlJAcMG+3KKZkm9jIIEOMpnvriYUWRJQE7ouJ9Gr6q6k3
         GzQg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798195628; x=1798800428; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3zZzNqlSFQekWuImyhOPpgL2XrK3Ifr5WsLzvN13UsI=;
        b=qAG6KzSDBDbCI2r+OUbueibpbdfIgbeV38Ytb3IloXpKp+e+iwND8JxBJTjl7H9edk
         7JVoGx8BesnDAtVWvug4MNBc0pQ8b4v18o7P3AMWMZwQamEJeH2xAiOrf+SJfDmy1d37
         NmTAQjG7KO8RXxe9JiuxqcCrriNSe/YEfYJai18IU2o2VODLWGdklX54Iq1b69gChdyJ
         34Z2d+w9ZXQb5F/k6/QMJZWKZoLxKpowst5/xSEaBgGfACFTpeLqyHaeo8TDExa6pcEY
         coPLTzamkKQ2DdPLj+sLBElvZ1T1ZEMm/2IgplGr6Yj+w76jBA5kQevy15sMfCA2t35D
         FxzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798195628; x=1798800428;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3zZzNqlSFQekWuImyhOPpgL2XrK3Ifr5WsLzvN13UsI=;
        b=YXKoW2Iwd63QIFTymqqLCUBsq/MN8YpyYQt1otTIt3u0k5vAveoSdxGeYGoCRSFli9
         y9yY7V8uhy6V6vScUuiG58z0c12NWHTn5Xj/JK5F4kF/zjWYR0LXq/6Gj4s5dnEgtSZb
         pbf8QP5kJdgJPL/0SmCxvQ4Tr5Ccic9RBkQvmaj7cPeLJGmnf5vxDzKIGk9l3kwfrV8Y
         AIeYlUAVg/mZejRRlD28cq6ePjhKQsBiP6OoKuXAFLCOwHwZKAXMJzD/t9BBUqm4N+6X
         fgPQXMqcBtU1iW7tw4/YOsV6+VsSpqudeK2Nbrkm5GDSXZfIBB6tYzsx8UnwskiGdQxb
         6dEg==
X-Forwarded-Encrypted: i=1; AL+hErEeZAUNtyoakdknZF0hHpahDUlaPwcWgT+TTndhgXtEnDYh9/J5bDPmNabuVI/JdfmmVJc4PKLG/520Fg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGb6CIrCl3gaWJn8Z4Pxg/O9jEo1m3gMvSUOtZ4yoZ7RdUc9FCy
	n/WQ4wcLjCUsv0aIp9P91NIJoB1JJMAWiV9iuXvZSZFYhV3gsuOX31LNbUI7huHwFg46BAxB+gO
	N86je7AUk1D0cGs5sosNhOSSvYKDiPjc=
X-Gm-Gg: AZFdTZenkl4VPuzoZCW4lVIaZEiZkpae+oTGUL1Krk3gPvFPvdslWc5LwmCRyn7T1E2
	57QD+YI3f6tz9B2J7XU+sCJS86dGAM0unrdUbCk+tTHboSYUQG/5mzRZnStciGxF6m3G0kgNV4l
	Wb4QID0CAVY65wdQnTd/lepEljIfDcDtGhvnlz8JZgemn7t2ec6xXAW62OCTnPnUUElxyY9slRe
	YaZkxivkv2auH6Jlp+FgdalNeBPNmOqStyv3boOyaNZ5opYGXF5w5/K0REz0EFvAw02c1BNHWke
	p+ZLGxFC/ydAVNluWK3Wn4MQsa6rA60ijanaZF+EkHwiQQi+SSTbgkpPJv0MUyGeCQ1DhK85tOw
	3hG+0QaZ8SStls7sWzmQefQ8h6IpdAvU47B/XGw3XDFYc78deLBMc/Kw2FGO5BvJB7CX6fQpxOA
	A7C5o6xKOioIi79GqlzUH1I5GGb5i7b4BEclWEG9v9YXkXNds8hi5EN48YXaOilL6uzOGAYGtfd
	TWjPKA+Seq/
X-Received: by 2002:a05:651c:1504:b0:3c6:aac7:6712 with SMTP id
 38308e7fff4ca-3c6aac77071mr2392031fa.9.1798195627950; Fri, 25 Dec 2026
 02:47:07 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <c5c356b9-456b-40cb-8103-33cef0b31d31@gmail.com>
 <324b70e749adbbe5ef17c000013d4c89@gmail.com> <d0686162-ea2e-4bab-ab4e-84dbe389212a@gmail.com>
 <1b6e48b683e74efaa0781a460bfd0a87@gmail.com>
In-Reply-To: <1b6e48b683e74efaa0781a460bfd0a87@gmail.com>
From: Vishnu Sankar <vishnuocv@gmail.com>
Date: Fri, 25 Dec 2026 19:46:30 +0900
X-Gm-Features: Aa3M54p37trOfY7jlqCkuuYKxlTRxnYlyHl2j_Ece_YchpFv1p0jyRLNK6UjcZQ
Message-ID: <CABxCQKu2+3MD04exiPN9PHWTKnfW_F4-CbXR+N1Ah9m7Qm2QHA@mail.gmail.com>
Subject: Re: [REGRESSION] 7.3.8: JYT_NDT TrackPoint fails after s2idle resume
 on ThinkPad T14 Gen 5 AMD
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: me@maltehorst.com, Malte Horst <maltehorst@gmail.com>, 
	Yuan Yao <yaoyuan0329os@gmail.com>, yaoyuan@linux.alibaba.com, 
	Vishnu Sankar <vsankar@lenovo.com>, linux-input@vger.kernel.org, 
	regressions@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Dmitry,

> Vishnu, do you happen to know if JYT_NDT TrackPoints support
> press-to-select at all?

No, they don't. The TrackPoint firmware team confirmed that JYT_NDT
supports neither press-to-select nor the 0xe2 0x2c read. They expect the
device to reply 0xfe to it, and 0xfc if the byte is sent again. The
firmware is not
shared with the other vendors, so limiting the change to JYT_NDT looks righ=
t.

I see exactly that on a ThinkPad X1 2-in-1 Gen 11 (JYT_NDT, firmware
0xa1, 7.4.0+ without your patch):

  2c -> i8042 (parameter)
  fe <- i8042 (interrupt, 1, 12)
  2c -> i8042 (parameter)
  fc <- i8042 (interrupt, 1, 12)

It was the same in 100 s2idle cycles and 200 serio reconnects. Every comman=
d
got a reply within 5 ms. There were no lost ACKs, no "Failed to enable mous=
e"
and no lost synchronization, so I could not reproduce Malte's failure here.

Malte's system reports the same firmware ID, but replies 0xfa to 0x2c
and then sends no data, so the read times out after 500 ms. I have asked
the firmware team why, and also whether a reset is required after
s2idle. Until they answer, I can't say if dropping the read is enough,
or if psmouse_reset() is needed as well.

The __psmouse_reconnect() change looks right to me. I have one question
about psmouse_connect(), which also ignores the return value of
psmouse_activate(). If the reconnect fails, serio probes the port again
and we end up there. If the ACK for 0xf4 is lost at that point too, the
port stays bound in PSMOUSE_CMD_MODE and there is no further retry.

Do you think this should be handled as well, for example by retrying the
enable command once or twice? It could also be a separate patch, as it
is not specific to this TrackPoint.

Regards,

Vishnu

On Fri, Dec 25, 2026 at 2:34=E2=80=AFPM Dmitry Torokhov
<dmitry.torokhov@gmail.com> wrote:
>
> Hi Malte,
>
> On Tue, Dec 22, 2026 at 11:49:27PM +0100, Malte Horst wrote:
> > Hi,
> >
> > I reproduced the issue on unpatched openSUSE kernel 7.3.9-1-default wit=
h
> > i8042 debugging enabled.
> >
> > The attached log includes four s2idle cycles. After the third resume, i=
t
> > reports:
> >
> >    [1514.625058] psmouse serio1: Failed to enable mouse on isa0060/seri=
o1
> >
> > The preceding f4 command has no acknowledgement in that sequence. After
> > another suspend/resume, the TrackPoint worked again without
> > unbinding/rebinding.
> >
> > I haven=E2=80=99t tested the proposed patch yet. This capture is from 7=
.3.9
> > rather than the requested 7.3.8; would it be useful for investigating
> > the same regression? I had difficulties downgrading my systems kernel
> > version, so I would prefer keeping to my current version, if possible.
>
> Yes, 7.3.9 is fine, no need to downgrade to 7.3.8.
>
> The i8042 trace was very helpful. On all four resumes, reading
> press-to-select via 0xe2 0x2c in trackpoint_sync() gets ACKed and then
> never returns a data byte, hitting the 500 ms timeout every time. Right
> after that, cycle 1 loses the ACK for 0xf3 and cycle 3 loses the ACK for
> 0xf4.
>
> On top of that, __psmouse_reconnect() currently ignores
> psmouse_activate() failing and leaves the device in PSMOUSE_CMD_MODE
> with timeout resync disabled, so the truncated 2-byte packet on the
> first touch after cycle 3 shifts all subsequent packets off by one byte.
>
> Vishnu, do you happen to know if JYT_NDT TrackPoints support
> press-to-select at all?
>
> Malte, could you please give the test patch at the bottom a spin on
> 7.3.9? It drops press-to-select on JYT_NDT and makes
> __psmouse_reconnect() fail if psmouse_activate() fails. Let's try it
> without psmouse_reset() first to see if stopping the 0xe2 0x2c command
> is enough to eliminate the dropped ACKs. If it still fails, please
> capture i8042.debug=3D1 again.
>
> Thanks.
>
> --
> Dmitry
>
> diff --git a/drivers/input/mouse/psmouse-base.c b/drivers/input/mouse/psm=
ouse-base.c
> --- a/drivers/input/mouse/psmouse-base.c
> +++ b/drivers/input/mouse/psmouse-base.c
> @@ -1703,8 +1703,10 @@ static int __psmouse_reconnect(struct serio *serio=
, bool fast_reconnect)
>          * PS/2 devices having SMBus companions should stay disabled
>          * on PS/2 side, in order to have SMBus part operable.
>          */
> -       if (!psmouse->protocol->smbus_companion)
> -               psmouse_activate(psmouse);
> +       if (!psmouse->protocol->smbus_companion && psmouse_activate(psmou=
se)) {
> +               psmouse_set_state(psmouse, PSMOUSE_IGNORE);
> +               goto out;
> +       }
>
>         rc =3D 0;
>
> diff --git a/drivers/input/mouse/trackpoint.c b/drivers/input/mouse/track=
point.c
> --- a/drivers/input/mouse/trackpoint.c
> +++ b/drivers/input/mouse/trackpoint.c
> @@ -211,7 +211,8 @@ static bool trackpoint_is_attr_available(struct psmou=
se *psmouse,
>
>         return tp->variant_id =3D=3D TP_VARIANT_IBM ||
>                 attr =3D=3D &psmouse_attr_sensitivity.dattr.attr ||
> -               attr =3D=3D &psmouse_attr_press_to_select.dattr.attr;
> +               (tp->variant_id !=3D TP_VARIANT_JYT_NDT &&
> +                attr =3D=3D &psmouse_attr_press_to_select.dattr.attr);
>  }
>
>  static umode_t trackpoint_is_attr_visible(struct kobject *kobj,



--=20

Regards,

      Vishnu Sankar
