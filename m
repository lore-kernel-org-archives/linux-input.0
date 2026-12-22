Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797899860;
	b=RlzzA1QGA1GXXjbl3c1V/OJG0qC7GfB91s9g7qhW5KUv8pcTOHkGpoSEXc4zQPhVLayJ
	 oHUseQ6mWXkVj2I6eMJ2PYI4KknzLk714nN7+h7JZdOmw7FuRooYu8MY7dqRPT54rbtw5
	 qhKN5zOm8PfN4+BPCYhCpw3fQvXcM886ui9/qtRsTV1BI6+g/MB8EsHW3nZ+0i8kAD1cw
	 KMVSHsCuFHH1UbLqIW/yupVz7RH6xVOOPSOGE3Hz+0YWMv/3isF0Z7gDUTOjgs5hm30Ec
	 9LmpbOet6FRpj/6tTW34S8fqISzGke8WUnmF8EO4ZOmGFbeBQvbOcM0EVk7JUVvvc+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dNF/bhlGyF28Bm7xT38J81YQ7CZUm158rgRnt0FnZqY=;
	b=gxOO25vYG9UyDGH+Jk3YqEuxl9DK8lNyPl3jxoPbfmu16cpc+RSnw1FuxH97l2P0Cvi3
	 tknPWUMiy5r+9MqUF5Ug7hfHMUkwDlSxNDJEUS7rFHGnCkUdzFKGiHoYv9B8IM8rOQk9n
	 n4wnEX4XGc8yI4xMPugXrOgHL5uLjGvXSdGhWV7ghg9OhqapubS74dHLdKdcP5yWJGgJY
	 KVU8KPabQi03MR7R+nBxQvizofxX5pcmUgRa2ElBaJdqzh5M/cMRoqfPXACURsRLFnXu2
	 Y92WhAL0uUIRme1YOXjvzkeHySYWHKnzsS6usoottuXNGCZYtMlLAjxFRfL4JwiSo+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cwwh5KOL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D402606A31A
	for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 00:37:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D402606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cwwh5KOL
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b8f6f6b224so2594857b3.1
        for <linux-input@vger.kernel.org>; Mon, 21 Dec 2026 16:37:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797899859; cv=none;
        d=google.com; s=arc-20260327;
        b=H6thCCrbNR6deQzQ6QG1lLQ2ewSUlCC5TGXoFwOcaSeQcBAT06NMz+DMukfv2JZQKA
         SIafhWkP8+kSpD1uZEb4otLA0mABKVhlxCvQgCkWvV/f74FQdvOcBA3XXwSfdCEtoSDR
         ESCRi6pNL7zMJt2BjnzqzwpKCdNjMht87Udn1LYUy8dEJdaRwcKVwgNG0Ey18H7x8MD1
         piQSRYafG9/70l6kVMxJDeTJusNCP3BGROA5jJkiIYAHY1QDCWuuqkrUTHXP1tizTOb4
         cP2qV667aXvUXumwljIQcxHmwiGX6DDbRXXpJvnMoRInBZCwHj5ESOkxqcwrjz8OwjIN
         s7Sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dNF/bhlGyF28Bm7xT38J81YQ7CZUm158rgRnt0FnZqY=;
        fh=Cz6Z4mzEt72QAOvNnRWwrQqD2JBu9nLi9800WS4Ll5A=;
        b=nClUoDb4wcJLQ6Nz7bHTLdxPsoVkAkKldhaPxr/NhTBFHXIN/dFB5dR1dTa8sWV6Dj
         eMNjvQ7KGwnfsZttuNkuoxIlzu3bRaurHPj5duKpTz+x3234vFjQfSznhheMauomM3GG
         t4u2Xio3zKgeB7PkVQgqF+8EGNV0e5h0G3EVl8VX46E66yh2XzkwOSs2B/LTsA4QMYh2
         YS/eGZvtYlnzg2TSjgMGnVyqAfSsPrRhmVtW15B3/q9hCmg3PnExSuN+q+wgmosffJm6
         q6/5yxw2/qFy3de2Z5B7a66HvxuQtGUDfCD9KcPbYGcsVeMRivQgQQKo9vYEO7dhYQ1g
         fOtw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797899859; x=1798504659; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dNF/bhlGyF28Bm7xT38J81YQ7CZUm158rgRnt0FnZqY=;
        b=cwwh5KOLYHZ584mhZ2k7LUSig7r4ilWH04VoCT3f3NPyVYlCG86LlBaJWbbPNoxh0I
         FeucegaxfJPlvh5h0mIp51J94ILHdpEJLOqNU+h21xHMQLI5KcMsckI+45ZKMyiGMPE1
         Uz892ys0CQOsWlak58Y643IsheFGpz+r3NTayZ7eJHLotbOiIep+9zVIuRta+IDYjmtT
         gNFA5H6H1DfSZjkx+6VMc0fOKtng7PwgnIFsD7+i/CnDyyuA1AnHD1MYJPRYu5SOwjO5
         mie4+ftgwKjVQEYRTIoxAf9taMvjMIOYdjnsZIZoegEONx/eNPhIQ7H4UeKV9DvePHdI
         B13Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797899859; x=1798504659;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dNF/bhlGyF28Bm7xT38J81YQ7CZUm158rgRnt0FnZqY=;
        b=CAuZqomjryDFTYwUdJIe3DXbm1BeF6fOujqCFRzkNqoNgUNyyX/32zj4dUWRtKrF+n
         eJM6yx0pPqk0kXylNfVHDVit9l8/8uqMMZ29p/xVKSHRUwU1B5zg8YppeB1xhPxKsBvk
         tclmhqO1rD5HcwN4ONhOUid360sIdFV7o2tL+V7SybID2OTb+640Ahxh0KR9iSRKnWgg
         rkYDhE4FHhfEfYstBikkrvFyAl7VKFfv6X29lJeB1oN3rxhSngCDy+FWGGgMTXaVYOvM
         HvN+kCjIcfbny/197LW9nIwyZD4GcGyjIBnrqhLiSmpTWIxgAP9mkNzZcytyZEjpEnZo
         zgCg==
X-Forwarded-Encrypted: i=1; AL+hErGnqX6cbc5xC69R4+w+GNjP53PnfOs8CLNaZ6rp9WEmMZ3pUpPOLu0BbmMjtnAXmXMztW3HMXDi1TBD8g==@vger.kernel.org
X-Gm-Message-State: AB4q+uF54ZupuvSx8zhqsG1Ml271GviYCGHUmg4HSlk6yJel/wkgc2bj
	hwHjUAofcTvmSHbShPWFvUZEKZUUXXOFpSZyo1WIZkzpXpmJMQfdW+Zk01f7EmJUl4OcWN5ndzB
	tWnlfyQXNT9828QqDcUBzCGu+DqDyxZM=
X-Gm-Gg: AZFdTZeIHP7UQyenJmZnCv5P2s+If1ZqaR0sczXNec+JkA7WP0EyaSA4FAEnSvetF8H
	KvBT21xVmpS7BTMZhDhwPDdKhJDXo6e4wTsLcOLv517YaasdqZTWlLOwATV8tmlZmtjbVCvf6gS
	Jb5KxOnvLgOmPQrA7MQuwBJF1BDFEXdlql/C1qKhKj69e/l64wmlubKNnETIEa8TqQIeJTGS7CG
	Otu4x8zWLkSYBeOi5xILdntfbhtC7Sso58gGhkwJorLpqv3Be3/Pge2k1SgTuUPjpR9HcGfosOO
	KdieU9f71cjZWM6q4+wRjyqM+EDBOSojZSL/6ZMhnRoBXN0XDRgQWilzN96vnrgVBBYeir37Hqy
	CZOP9rw0LRUZslveDchqoNglFl58R8JBzUtu/cxMwNf1J2BZVZPp4RjuNgNchUa1cEU2cpRbzG2
	Za32i5lwaJK13kJRgJRSjR+gA1cY5Go/Q9JRXvSjRGnA0/3TnK
X-Received: by 2002:a05:690c:c142:b0:8b0:8e22:d937 with SMTP id
 00721157ae682-8b919322eacmr608267b3.33.1797899859267; Mon, 21 Dec 2026
 16:37:39 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CA+zHp_bnBpWbnU3nhFQYvubbAG58XDy+sfUP3DLJpJEYGcjxwQ@mail.gmail.com>
 <728ed94266ddb69bcfaca30d9fe23678@gmail.com>
In-Reply-To: <728ed94266ddb69bcfaca30d9fe23678@gmail.com>
From: naor livne <naorlivne@gmail.com>
Date: Tue, 22 Dec 2026 02:37:26 +0200
X-Gm-Features: Aa3M54qrKEpAN4f7249hoUgJIVWC7F6NjXc1POXMQpciUrfviV1_gPtP7KVP-Gg
Message-ID: <CA+zHp_YbGLDNzascC7mDwS5u_Bag=kiV4Q_KB+tRbF=RWNr-Lw@mail.gmail.com>
Subject: Re: [REGRESSION] Input: synaptics - ThinkPad T490 (LEN205b,
 TM3471-010) misses short taps over RMI4/SMBus
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: lovekeshsolanki00@gmail.com, =?UTF-8?Q?Istv=C3=A1n_Bosznai?= <istvan@bosznai.hu>, 
	linux-input@vger.kernel.org, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Dmitry,

Dmitry Torokhov wrote:
> Could you and Istv=C3=A1n please give the patch below a spin, send the "F=
01
> defaults:" line from dmesg, and check whether rmi_core.doze_interval=3D6
> fixes the missed taps?

Thanks for the patch. I built rmi_core from v7.3.9 with it applied, for
my 7.3.9 distribution kernel (Manjaro), and loaded it in place of the
stock module. Apart from your change, the code is identical to the
stock module. I passed doze_interval=3D6 when loading the module, which
should be equivalent to rmi_core.doze_interval=3D6 on the command line.

F01 defaults on the T490 (LEN205b, TM3471-010, fw id 2867793):

  rmi4_f01 rmi4-00.fn01: F01 defaults: ctrl0=3D0x80 adj_doze=3D1
adj_holdoff=3D1 doze_interval=3D3 wakeup_threshold=3D25 doze_holdoff=3D0

and with the override:

  rmi4_f01 rmi4-00.fn01: Overrode F01 doze_interval=3D6

Short answer: doze_interval=3D6 looks like it fixes it, but only one run
compares it directly with the default, so treat this as a strong
indication, not proof.

Results
-------
Each run was recorded with "libinput record --with-libinput", aiming
for 20 taps at about one per second. Frames arrive about every 15 ms
while a finger is down.

The difference shows up with casual, quick taps, the way I'd normally
click. Two back-to-back runs, same tapping, both on the patched module:

                          doze_interval=3D3      doze_interval=3D6
  short taps recorded     9 (in ~17 s)         15 (in ~12 s)
  single-frame taps       7 of 9               0 of 15
  typical tap             1 frame, 14-17 ms    2-5 frames, 57-91 ms
  gaps with no events     several, 1.7-3 s     none, steady 0.8-1 s

I tapped 20 times in both runs. At doze_interval=3D6 the missing taps
must be at the very start or end of the recording, because the rhythm
is unbroken. At 3 they are missing from the middle, which is the
problem I reported.

Earlier runs at doze_interval=3D3 with the same casual tapping (stock
module on Dec 20, and my first try today) showed the same thing: 11
and 15 short taps, mostly single 11-19 ms frames, with similar gaps.

When I tapped deliberately (firmer, about 100 ms), doze_interval=3D3
registered every tap: 20 of 20 and 21 of 21 in two runs, with 3-7
frames per tap. So only quick, light taps are lost.

In the runs with missed taps, the single frame that did arrive had a
pressure of 33-56, which looks like the lift-off end of a normal tap
(peaks of 53-62 in the good runs). That fits the pad waking up late and
reporting only the end of each tap. In every run, every short tap that
reached evdev became a click.

The direction of the fix surprised me. If doze_interval is in units of
10 ms, as rmi_f01.c says, 6 means the pad checks for a finger every
60 ms instead of every 30 ms while dozing. I'd have expected a longer
interval to miss more short taps, not fewer. Maybe the firmware reads
this register differently or I misunderstood something, but I can't
tell from here.

For now I'm back on PS/2 (psmouse.synaptics_intertouch=3D0).

As before, the measurements were analysed with the help of an AI
assistant (Claude). I have manually reviewed all of the AI's work.

Thanks,
Naor Livne


=E2=80=AB=D7=91=D7=AA=D7=90=D7=A8=D7=99=D7=9A =D7=99=D7=95=D7=9D =D7=91=D7=
=B3, 21 =D7=91=D7=93=D7=A6=D7=9E=D7=B3 2026 =D7=91-7:48 =D7=9E=D7=90=D7=AA =
=E2=80=AADmitry Torokhov=E2=80=AC=E2=80=8F
<=E2=80=AAdmitry.torokhov@gmail.com=E2=80=AC=E2=80=8F>:=E2=80=AC
>
> Hi Naor,
>
> On Sun, Dec 20, 2026 at 08:56:54PM +0200, naor livne wrote:
> > I have not tested that change on the T490, and I have not read the F01
> > doze registers on this pad, so this is a lead and not a confirmed cause=
.
> > Some TM3471-020 pads are reported there to work at the default settings=
,
> > so T490s with a different pad may not be affected.
> >
> > Would setting doze_interval for LEN205b be acceptable? If not, could
> > LEN205b be dropped from smbus_pnp_ids until this is resolved?
>
> We have similar reports of dropped short taps on other TM3471 ThinkPads
> such as LEN2068 (Istv=C3=A1n, CCed) and LEN2072, so if the F01 doze setti=
ngs
> are the culprit I'd rather understand what the firmware defaults are and
> fix it properly instead of just dropping LEN205b.
>
> Could you and Istv=C3=A1n please give the patch below a spin, send the "F=
01
> defaults:" line from dmesg, and check whether rmi_core.doze_interval=3D6
> fixes the missed taps?
>
> Thanks.
>
> diff --git a/drivers/input/rmi4/rmi_f01.c b/drivers/input/rmi4/rmi_f01.c
> --- a/drivers/input/rmi4/rmi_f01.c
> +++ b/drivers/input/rmi4/rmi_f01.c
> @@ -7,9 +7,13 @@
>  #include <linux/kernel.h>
> +#include <linux/moduleparam.h>
>  #include <linux/rmi.h>
>  #include <linux/slab.h>
>  #include <linux/uaccess.h>
>  #include <linux/of.h>
>  #include <linux/unaligned.h>
>  #include "rmi_driver.h"
>
> +static u8 doze_interval;
> +module_param(doze_interval, byte, 0644);
> +
>  #define RMI_PRODUCT_ID_LENGTH    10
> @@ -552,6 +556,28 @@ static int rmi_f01_probe(struct rmi_function *fn)
>                 }
>         }
>
> +       dev_info(&fn->dev,
> +                "F01 defaults: ctrl0=3D%#04x adj_doze=3D%d adj_holdoff=
=3D%d doze_interval=3D%u wakeup_threshold=3D%u doze_holdoff=3D%u\n",
> +                f01->device_control.ctrl0,
> +                f01->properties.has_adjustable_doze,
> +                f01->properties.has_adjustable_doze_holdoff,
> +                f01->device_control.doze_interval,
> +                f01->device_control.wakeup_threshold,
> +                f01->device_control.doze_holdoff);
> +
> +       if (doze_interval && f01->properties.has_adjustable_doze) {
> +               f01->device_control.doze_interval =3D doze_interval;
> +               error =3D rmi_write(rmi_dev, f01->doze_interval_addr,
> +                                 f01->device_control.doze_interval);
> +               if (error)
> +                       dev_err(&fn->dev,
> +                               "Failed to override F01 doze interval: %d=
\n",
> +                               error);
> +               else
> +                       dev_info(&fn->dev, "Overrode F01 doze_interval=3D=
%u\n",
> +                                f01->device_control.doze_interval);
> +       }
> +
>         error =3D rmi_read(rmi_dev, fn->fd.data_base_addr, &device_status=
);
>         if (error < 0) {
>                 dev_err(&fn->dev,
>
> --
> Dmitry
