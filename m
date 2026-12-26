Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798284409;
	b=h4X3Ls9iyY8Kw2t4VANAtoCyh2ml52jgj7NwZb8GXziTib6bOoq+yk4vhZGyKuAB/c+r
	 zS+mVB0IClztHEczIoSDz0Iyi9MpA0ODxXt8gf7ZYLtDg27NrOuhxwSgDJIRaKuNQ4tfQ
	 q1cdVYs2RHqkxyYr2LRox9kvcWmYS0ILOzONlnWfG0Q60DlLmOFsYLcoIxEjKrGiFbeLF
	 G4U9jFvZ938gx6Xt+nyIf3qoUT0qsVZQX8gVT+fNxOQXKGClZ3gREI52qR3pVHjDtz62z
	 LxQzPxP8TziJRjdv71xB8u5wTASKZIxOk6qD82C7ytWeqfPnPTkej3oA7/rzZnTuvLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798284409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=feIfxKz1k6n96mDxSxlemJhGL3Ur2IU0nIKJpGpbS40=;
	b=q4B2HPXmZZJvdSvUw5aoB7Vg3LEF98VxZlbmHWv72XHgsdf043KWnytKaQRDdJ6fBkSI
	 d5avIt4QpiIdb1+pyTFG56lcxADVPbtDBZoXIAmU+uaG+XzeDqW5cOB02h86Jnupt5Vio
	 w0P/UW9AmU624isJ6OF2jiSUWKt/d2sF5TbJ7L5g/RYnXko/2rQ1Vdf7H5TU0sL5RGR4G
	 XmoCTQsi83JdWsWr5k471fkvt0RSoFGduwHNW4Z4tRxAoL30TGC9QfcYCt5KdhWv8USZF
	 UbXBBh/8TpHfF3T/pA5lcfryVpPOD32dSwX7E6sRVL+ILsWhV9JYRKk+PozgZeeZrCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n2fzkmZj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A63D3606A31F
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 11:26:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A63D3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n2fzkmZj
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b7d6fd7eb6so33802187b3.0
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 03:26:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798284408; cv=none;
        d=google.com; s=arc-20260327;
        b=jA3RY2xyWzrG1oWzv2+N3nh2o/7dKuc2D80vAFp8itvIOTQKqUIaVMxVIS57cSJZZG
         hDH4uuSUYBj9OkrL1StrfsPYimrNUYzxq+Sxr6eO+mNVHEXdJu3yM3Ygt6v0coGae5A9
         eimXAZv9Om5Ha193ETaCQ7sjO4RLKRcwJSW/fo56ZEv2E/I3XkhbootNAyk91Ki8RTAd
         DO6sxpozzwUc7vYSrgHqD5Q6HNqgU6tsC4L4PzSmokDHwoZnC4u+JFMO/D6XXkPcngLl
         xjTTdhLrKNw782ilgioBqafHdJ6q+fp8eDLhliB8rZ2WgS4YKqTnsXv//R2iiRrx/uDb
         FOUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=feIfxKz1k6n96mDxSxlemJhGL3Ur2IU0nIKJpGpbS40=;
        fh=k42z/C9/9Ohd4RNfBuyTbfIhuyugNwvn2bZGfqq/6kM=;
        b=UOL946Gn3XgH67BgBSE+IvQpdKkqIonQLcg6sGPtEtrB4PdEA+nYWolzQcWTvdJjZJ
         JFurRPrJY1N/X7/QQyKMOtqQSUJSakbW1vk5+zsrKVEWEKS1JLs7LL8nSthL/1+9YAW5
         6zydIg3R2BpwCdY0JBH1orgqh7Xp2L8/NjOXABkGp96RoADhwmQjhNOe0qrjDJmiC5ep
         xizFeIYXvfRo+PNlElN/gWxH/t1OgqKRH4WhqZLMonC6ECwrEEDjDphVLc/x/eHkZk1x
         NG8ygXm7aU5qPcoN5l9iaozNNdhsPQRrefX6NmMi4I/1J8+NVbGJeHyQD8HJmjwrQvxi
         Rjtw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798284407; x=1798889207; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=feIfxKz1k6n96mDxSxlemJhGL3Ur2IU0nIKJpGpbS40=;
        b=n2fzkmZjsz04qSBosGxkvVrv5DyqprQgwQ3d7ofOjUoP78Ghj+MTUkMXKiMBysYm0P
         dh6fJ6GHxoAX8KHsG5W7zL3s9QrBzzxeazcEhKaPsOB8h+imGMZUt9guuSOgQK1v/pKk
         9ISwdkH5HLOws/AyLFf2UOzH8ynfactSGzUjnJo7wezupRec9i1Uircpq+juJuadNxq7
         IgekuW8is3PbBo0y7WSIUGHuO67nKTWsRkMgzvD4FvLzsryRvVXTAKhD7aDtIYyPtcUU
         xbwJl0GMTXBfgLPVgWlSyaezdsu7JEqL/Ig3cT6gpdtLU62ceJ7N1BkT1JXeqjOt801H
         eu6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798284407; x=1798889207;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=feIfxKz1k6n96mDxSxlemJhGL3Ur2IU0nIKJpGpbS40=;
        b=klHqpFzFo4MqWFwPsw7ulEI0fSMoAJPK9E7+INnAXz0gpllidKisXJiFlXJYBhRDkd
         LQAEvZZFPA/6CwX5FgxPwwKlZ7I8QlKQLhAezS2rma0wXMnumgbr3lERnQd/A8vmSucl
         WzJ/sgajgOSCvhp5669XxOt2nG7ilSYPobo8LRAW5AjFV8B1+37v/j6/1hQfhQtxK0FG
         wcHhTT3VHzx8UQGFtvmocAaZX5wBL83//N9juL0zqFcdZLtJoX7Es3GQzrwd17ibc+eU
         nzkLaFuGjAi0p9hV+T9Mpq/Mi1T1+IoAwd3/o4kaWp4wa9Smn8sx5vNJx194SWxz0g9m
         Kbqw==
X-Forwarded-Encrypted: i=1; AL+hErHIIN7zZlkW/sL4719u6bwfEV4nB3ApNziNQp9FRh9yKBNJ062rpl0sDOgTTUgQkU/eIm4+voOA0vlKsQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFwaSTpS0MHQgFJiq1veKsXZla2p55AnrOdQZQAxxXuSiGtnjFC
	AuQEMaxkmRGwu2rEprEV2bn0bbRU4nr6TD8RzchoOlanGkO0KthZkGCsBpt9oo1IFs0EDXvZHTn
	5U4gzRT5w/h7BwT5S3eSTm5KYTOk2xAw=
X-Gm-Gg: AZFdTZdXpZTIsLwI8C8NBh9MuG9Xnx3MRD4h4h7TaYpVLB+lPcxVk9brFBDPeYYBN2E
	NXMwTmOObkeLbuitp+98HZHC6v4/51FEXEt4h3WOGnohPAj7IX6bekg6hokcTtuaTLvuGrBW6YT
	xOl3NtuQb1mxIti5CVs/O5boADeut0YRAqQ6CxWPBJn4tyBdfUKUNtBrP/dRtRVXLgJcJjUSatS
	KfcvZYJzFY+NXRQJQMuYA0Ozape0ubISjXLoysQ+d3m5wtmN1km84cQRxCUZKP0BYXGgoPlHPo0
	u/geqI/OhcP/GaGSB+B963iKAAjfgNrf+DuaSCn0WIBqgdxxVIeCVgnzAnKbdGkEk0tiIWxPBT7
	9I3DupGdjbrL0splGFgGUPKMMX38xfrQWBNWfuxWTXmEO9ZGMxFDY/WGxzhffctFXPVKJhBfqOQ
	8vbMR5XM515ncNh2g2PDOut2To6FisJUVtIJ2GikcExTxXv0QW
X-Received: by 2002:a05:690e:11c3:b0:682:fd8:54a8 with SMTP id
 956f58d0204a3-6820fd85685mr3611307d50.32.1798284407544; Sat, 26 Dec 2026
 03:26:47 -0800 (PST)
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
 <728ed94266ddb69bcfaca30d9fe23678@gmail.com> <CA+zHp_YbGLDNzascC7mDwS5u_Bag=kiV4Q_KB+tRbF=RWNr-Lw@mail.gmail.com>
 <65a3ddc61df62e23f8f8025ef7b63f08@gmail.com> <CA+zHp_bqDzJ7_WeYBS=CAPT1_qugm5FCyW2cOb1G=LaZdG5UZg@mail.gmail.com>
 <CA+zHp_ay7Rid02ouFucsuFtx8hhXMqX_0SVehn4Y5pgVgveLpQ@mail.gmail.com>
 <9e19c0580e8466a7b4a8130661c6e605@gmail.com> <CA+zHp_b7F36HeiKOMaUVz_NiFhW2M5X-pMiPAhwLNpFBFkMq+g@mail.gmail.com>
 <0e35a9d7aecdae580d4469d5334eb059@gmail.com>
In-Reply-To: <0e35a9d7aecdae580d4469d5334eb059@gmail.com>
From: naor livne <naorlivne@gmail.com>
Date: Sat, 26 Dec 2026 13:26:36 +0200
X-Gm-Features: Aa3M54pn51UDIgXstW0Q0rAVRfCVNakuS9_8OHhRYqHrfdrRgN4FQ7C0a2nCw0M
Message-ID: <CA+zHp_a58ZhdUgnyyHBEWBUo=TmhN=wOf5+-pMGYwaba5nOUAQ@mail.gmail.com>
Subject: Re: [REGRESSION] Input: synaptics - ThinkPad T490 (LEN205b,
 TM3471-010) misses short taps over RMI4/SMBus
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: lovekeshsolanki00@gmail.com, =?UTF-8?Q?Istv=C3=A1n_Bosznai?= <istvan@bosznai.hu>, 
	linux-input@vger.kernel.org, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Dmitry,

Dmitry Torokhov wrote:
> Before adding a quirk, could you please try the 2-line patch below with
> your nosleep toggle test?

It works. With your patch, taps keep working after nosleep is set and
cleared, and every normal load I tried was good too.

Nosleep toggle test
-------------------
Same test as last time, on 7.3.9: only loads that started out good, six
taps, then nosleep set for 3 seconds and cleared (or nothing), then six
more taps. The order was random and I didn't know which one it was. Each
line is one load, counting full taps:

                                          before      after
  your patch, nosleep set and cleared     6 of 6      6 of 6
                                          6 of 6      6 of 6
                                          6 of 6      6 of 6
  your patch, left alone                  6 of 6      6 of 6
  no patch, nosleep set and cleared       6 of 6      0 of 6

Without the patch, that makes 4 of 4 loads that went bad after the
toggle, counting the 3 from my last mail.

Normal loads
------------
The toggle test only uses loads that start out good, so I also loaded
the driver 8 times with your patch and nothing else changed, and tapped
six times on each. This one wasn't blind. All 8 were good, 48 of 48 full
taps. With the 4 loads above, that is 12 of 12 good from the start. In my
earlier series without a patch, 21 of 32 loads with the defaults were.

The slow TrackPoint setup (0.3 s or more) that I saw on bad loads didn't
show up either: it took about 0.16 s on all 12.

doze_holdoff reads back as 0 with and without your patch, so the
register itself doesn't show the difference. That fits your idea that
writing the 0 overwrites something internal to the firmware.

So this laptop doesn't need the doze_holdoff=3D10 quirk with your patch. I
haven't tested suspend and resume, as I don't use it.

If you submit this patch, please add:

Reported-by: Naor Livne <naorlivne@gmail.com>
Tested-by: Naor Livne <naorlivne@gmail.com>

No problem about the tests, I'm glad InterTouch can stay. If you change
the patch, I'm happy to test the final version.

As before, an AI assistant (Claude) helped with the test options,
scripts and analysis. I have manually reviewed all of the AI's work.

Thanks,
Naor Livne

=E2=80=AB=D7=91=D7=AA=D7=90=D7=A8=D7=99=D7=9A =D7=A9=D7=91=D7=AA, 26 =D7=91=
=D7=93=D7=A6=D7=9E=D7=B3 2026 =D7=91-4:03 =D7=9E=D7=90=D7=AA =E2=80=AADmitr=
y Torokhov=E2=80=AC=E2=80=8F
<=E2=80=AAdmitry.torokhov@gmail.com=E2=80=AC=E2=80=8F>:=E2=80=AC
>
> On Fri, Dec 25, 2026 at 01:07:46PM +0200, naor livne wrote:
> > Setting and clearing nosleep on a good load
> > -------------------------------------------
> > To test this directly, I used the driver without your patch and only
> > loads that started out good. I tapped six times, then the script set
> > nosleep for 3 seconds and cleared it again, or did nothing, and I tappe=
d
> > six more times. I didn't know which one it was:
> >
> >                                        before      after
> >   nosleep set and cleared              6 of 6      0 of 6
> >                                        5 of 6      1 of 6
> >                                        6 of 6      0 of 6
> >   left alone                           6 of 6      6 of 6
> >                                        6 of 6      6 of 6
> >                                        6 of 6      6 of 6
> >   set and cleared, doze_holdoff=3D10     6 of 6      6 of 6
> >                                        6 of 6      6 of 6
> ...
> > Setting doze_holdoff to 10 while the driver loads, and leaving it there=
,
> > has worked on every load so far: 20 of 20, including the two above wher=
e
> > nosleep was set and cleared. Would setting power_management.doze_holdof=
f
> > for this touchpad be acceptable? I'm happy to test a patch, or to send
> > one myself if you prefer.
>
> Sorry for making you run so many tests, I would really like to get
> InterTouch working instead of simply reverting the commit.
>
> Before adding a quirk, could you please try the 2-line patch below with
> your nosleep toggle test? Even when platform data does not override
> doze_holdoff, rmi_f01_config() still writes the 0 it read back to the
> doze_holdoff register during probe, which can overwrite
> firmware-internal holdoff state with 0. If skipping that write keeps
> taps working across the nosleep toggle, we can fix rmi_f01.c directly.
>
> If clearing nosleep still breaks it, then setting
> power_management.doze_holdoff =3D 10 for board_id 3471 (covering LEN205b,
> LEN2068, LEN2072, and LEN2073) looks like the right fix. Feel free to
> send a patch, or I can put one together depending on the result.
>
> Thanks.
>
> --
> Dmitry
>
> diff --git a/drivers/input/rmi4/rmi_f01.c b/drivers/input/rmi4/rmi_f01.c
> --- a/drivers/input/rmi4/rmi_f01.c
> +++ b/drivers/input/rmi4/rmi_f01.c
> @@ -615,7 +615,8 @@ static int rmi_f01_config(struct rmi_function *fn)
>                 }
>         }
>
> -       if (f01->properties.has_adjustable_doze_holdoff) {
> +       if (f01->properties.has_adjustable_doze_holdoff &&
> +           f01->device_control.doze_holdoff) {
>                 error =3D rmi_write(fn->rmi_dev, f01->doze_holdoff_addr,
>                                   f01->device_control.doze_holdoff);
>                 if (error) {
