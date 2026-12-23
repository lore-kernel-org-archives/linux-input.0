Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798033963;
	b=gheEoEKSWDxS7/7oA2aPP7j6tNVAMqadIW4Kbr0b13ZBC+MEedlBR4t9/hB4YsAYNoC/
	 VcCk9LsJpWv1Wrs2vKIqbS0ZyXxMaETVV2cEjiRJzqf1P7hDnAmbPhD6/WGjLb8ZYwz9i
	 YlQC7TZJrce+3ZHdiiZRjflRPndAwZ0boTJpbH/Q3o9PosmPrew2oSfga2GbIWiFV6deq
	 POf66qcpYfZONG2zENeW3mmYI+vNjCCCgfn+Bx8NIIPxHD8rDeGP9IlWi95c69Sjm3aTZ
	 Y7stJGFJXTn7rA6oN/Ps69MEHk6Ed01nNZdPGZbZ+li7CXrBMEkP7wAzuiv37dGYmZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IIm8quyuqPkThEun08j5z2eQTIvslI9I9CZktNOxhfw=;
	b=GoB3meTwEJJzujYC2p79CIyAIju6KjamnsjRWY9piky8bbRh3NO+lXAWQK+B3HgZBZjE
	 ILABhklsxpuDQfzyWuY1+ZbvKN5gFMVixNg6xAZ+2uxOJt1Fjban8/Kfb52DIRINAQfP9
	 wo5rYud/zySyhD1lhmLF//rg1XMmSfKf1oW8bnQVBIrslhqP3s0GYVL3+Icfa8//sc/Un
	 blapeV/4gyk/6PtC2GI+ayJdb6mHLWJygr707Gslt81EaikbSX3L87HtPjgKJH4Ok/dA5
	 FdelJM+d98VgpqwN7GtRkb2FoFmPfJGCVrAgXF38sCDHALkT/zCXKbm7kVSWYSIANsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JHio+0mc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61BD5606A31A
	for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 13:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61BD5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JHio+0mc
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b9149a795dso17574077b3.0
        for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 05:52:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798033962; cv=none;
        d=google.com; s=arc-20260327;
        b=EFS1jnggkNsuP6CzFGkjVOxP12ox4DPFGKDjDo/ANKOSIAaXfkJPDJhZxa3ov9u7Ir
         zj+uV2nOhCfq/mkvFWXKWrLxMFPBTdc5VvLaKzglgph+9zxdhA2pII8aeqidLplMMH2Q
         nbErl8+7pAuM8ABV16qh7K2Oz+z1+sk+JPGyfktSwm+qPZEtNF9VD/XzfZ6k7EHBGSsd
         CI6/8Lp2+4cxcmQZM9Wm3WoIel0DSa1bmyRMhMhrQjV1OyzXdKfQuCvtYtARcm7cikhu
         /4KI/P3OCQuW6x4/tErCjV53ilRY5G/OI0kpkldasY+kdNUjdjBPLmQ4e0VEkVY2C0Yk
         PB+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IIm8quyuqPkThEun08j5z2eQTIvslI9I9CZktNOxhfw=;
        fh=hSKLeyoRKpF+Ncuw7f1Lsg2jTnRSbCFuD4enuqp55rU=;
        b=rpD50WVftzrH+hwc+IIBP1wHXZdxj1CSLuo36IY8k2oNktBUmhv55G8C1DOdzcOepS
         kqsmz7JZMNu1FsC7SnF3yOd4mNPofN3R/iysC8U/xqWdYASWqkUa8XcGuD/pzpOroA7V
         3xc3yri7a++glFC6eocBB7MaxYht94PiFoN6AYprVmlmNmiodfcZui3TmKOYzIwUI2ns
         afklD0WgLPwSw9QYc9CqVr4sXX8CXPdPViccDpGLb5Ct4kxtROxVN1cnuYOLYV3+eNR5
         iiskMfWAMTH5gFkomLZX/gAdtO09rgoyhN39/1w6chu6sE2SwxcbV8xEwBRAGx9nHdf4
         FhcQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798033962; x=1798638762; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IIm8quyuqPkThEun08j5z2eQTIvslI9I9CZktNOxhfw=;
        b=JHio+0mcib+wExInd4Y5u+pfTeSBrmB89NX4/RGR+0eSe9GMuy9sArQU4qTG+xWJWR
         oihUjmwPd2Ua15d/p4Ux/DyfmW6rA/dRCNGEPb0Ne8bdwsiMnC8q5ZV29qzkGctEofeK
         qbZOnsvWlwXphK7GRvLMygTDP4rh4FMSINm19ZqMiWLJCLx3C1rSe95RCfqLMvZzzDBp
         Q+Dwyf3n/pj2qEe6M8SBi9oD0wUyPgbO3MI5MjjW6EJBgVT7J8jqDPHS3gm5iN21Hb2I
         owoS+DFj6C2m9mcuRImjYmjhuhE/TkSBROBG2Az8FKtDVEavZkrMj+9dGx3GvFfuExzj
         HHgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798033962; x=1798638762;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IIm8quyuqPkThEun08j5z2eQTIvslI9I9CZktNOxhfw=;
        b=MWOVJbZikcQu6LjYtduzRxvXxERvZ0Re613CLH6zoA51VqJsuL6TEx+M4IQXJcPCmu
         +PyxMoSzPMCPTkhn6tiFRUndh+0V567QidA7s2oBneWmQZnsJKMmI4orN+Vfr/Maub6b
         C5yDdzyQg5Ntflq/PU0PSdRt4qbmav84X/5/5S3a1FljAGGZYPAVI8asSiSGWbOTXxOf
         73q6BrKCltcn2PLcYz/GjmgHxwTcPbNOLP+iVuLKpn7/l0jk3U8xUEhhaP7nozTQt9Kt
         a527Cw6O+D5k199hLRTy5HJOemtJF18qboj3U5a6cvySN+kYfm55GrrQwy6o/NzO+S9X
         /CTg==
X-Forwarded-Encrypted: i=1; AL+hErE6H6Ml+QyG28fD7cLvhZPW7kK8i1TX6j3hNcPWBz2PW2LPaJQiLWu8ziOjaU5gWiCh6m2zo2RFvp2MjA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE/QKDtBhbZcj7BVUyEy6Sey4Q8NYIpLUoesQ0Oiq5T3i3J9Mfw
	ZZxsrVsEn+FVAJ0uYdacYDnxeyWluR94nus51xwpjBFpqfYNxhu6smDPhqEpKIDEYF6iwQs1tWP
	7X1lRZOj19q/fpcZnhTfGQTipoRTm4do=
X-Gm-Gg: AZFdTZfGZL5cLCH6DUMvXeuTdKAbAQCUz5pAd63YIyuLPZtlK6E0YiwlBw0Wav80LVq
	VolAezm/BDUwjP09UtjneyNlbcGNWmqM3MwP3is6AirvFRh8JKWAIiVGPwDOLR8dYfmjyR2s4DV
	lZ/LLyqbWE2utFEcm+vuQbvDiy8ve7NB22r6dTWkaBWdC1OyxFaofko4MHw+4LA9I6QsDMTdVBw
	vc66Hww6rG2oJszxJIG77mx+l7Y2W531h01Pqy5/Q24T+rOYBxnTIDd60TwUcR3Whu0KfBtUBGx
	zvj6HTNe9SpDM7dKldTatqV5/9uRT3tYoR5a8lI/1y9YxxYltr7y/z+M5a5XLk1aI5au7t6ld7I
	yGXiGAn11SpG1dQE5p43vVpUFjcIYjXylhgtz+pqta28kWWirZtMX6sCxS2HtywmX2+jf5DwOQB
	D7Kwi0hNARio7t4a84zatspfsq73rvBYopDyUyfAcaqqqCTtiO
X-Received: by 2002:a05:690c:e146:b0:8b5:27f1:6889 with SMTP id
 00721157ae682-8b919321e96mr12209687b3.30.1798033962260; Wed, 23 Dec 2026
 05:52:42 -0800 (PST)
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
In-Reply-To: <CA+zHp_bqDzJ7_WeYBS=CAPT1_qugm5FCyW2cOb1G=LaZdG5UZg@mail.gmail.com>
From: naor livne <naorlivne@gmail.com>
Date: Wed, 23 Dec 2026 15:52:30 +0200
X-Gm-Features: Aa3M54oPJAHUcMlgnec-18aYJFDdCPv6gLXb7dPZno218zX2MLeOHkTa-C8NiXc
Message-ID: <CA+zHp_ay7Rid02ouFucsuFtx8hhXMqX_0SVehn4Y5pgVgveLpQ@mail.gmail.com>
Subject: Re: [REGRESSION] Input: synaptics - ThinkPad T490 (LEN205b,
 TM3471-010) misses short taps over RMI4/SMBus
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: lovekeshsolanki00@gmail.com, =?UTF-8?Q?Istv=C3=A1n_Bosznai?= <istvan@bosznai.hu>, 
	linux-input@vger.kernel.org, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Dmitry,

Two more results since my last mail: doze_holdoff only seems to matter
while the driver is setting up the pad. Setting it later doesn't repair
a bad load.

I wondered why doze_holdoff=3D10 also fixed taps after a 3 second pause,
when the pad should be dozing again by then. So I ran 15 loads like
this:

  1. Load the driver with doze_holdoff=3D10.
  2. About 3 seconds after the touchpad is up, set doze_holdoff back to
     0 without reloading the driver, and read it back to check.
  3. Only then start tapping.

So the pad was set up with doze_holdoff=3D10, but all the taps were made
with doze_holdoff=3D0, the same as on a normal load.

None of the 15 loads missed a tap: 90 of 90 single taps detected, 3
seconds apart. In one load two of the six taps were a single frame, so I
count that one as unclear. I was deliberately tapping very quickly and
lightly in that part, and a bad load normally misses most taps. None of
the 15 loads had the slow TrackPoint probe, against 13 of 39 loads with
doze_holdoff=3D0 in my last mail.

  doze_holdoff                       good loads
  0 (defaults)                       17 of 28
  10                                 14 of 14
  10 during setup, then back to 0    14 of 15 (1 unclear, 0 bad)

Then I tried the opposite: on two bad loads with the default settings, I
changed doze_holdoff on the running device, without reloading. Taps
detected, out of six single taps 3 seconds apart in each step:

  doze_holdoff      bad load 1   bad load 2
  0 (as loaded)     1            3
  10                4            3
  back to 0         3            4

So the same doze_holdoff=3D10 gives different results depending on when it
is set:

  set at load and kept at 10       84 of 84 (14 loads, in my last mail)
  set at load, then back to 0      90 of 90 (15 loads)
  set later, on a bad load         7 of 12 (2 loads)

So my guess is that the pad sometimes dozes at a bad moment while it is
being set up, and then stays in a bad state until the next load. If
that's right, keeping it awake only during setup (the probe and maybe a
few seconds after it, as in this test) might be enough, for example with
the nosleep bit. The firmware's own doze settings could stay as they are
afterwards. I haven't tested nosleep that way.

None of these loads were blind, and two bad loads is not many, so treat
this as a strong hint, not proof.

As before, an AI assistant (Claude) helped with the test options,
scripts and analysis. I have manually reviewed all of the AI's work.

Thanks,
Naor Livne

=E2=80=AB=D7=91=D7=AA=D7=90=D7=A8=D7=99=D7=9A =D7=99=D7=95=D7=9D =D7=93=D7=
=B3, 23 =D7=91=D7=93=D7=A6=D7=9E=D7=B3 2026 =D7=91-14:43 =D7=9E=D7=90=D7=AA=
 =E2=80=AAnaor livne=E2=80=AC=E2=80=8F
<=E2=80=AAnaorlivne@gmail.com=E2=80=AC=E2=80=8F>:=E2=80=AC
>
> Hi Dmitry,
>
> Dmitry Torokhov wrote:
> > Could you please try doze_interval=3D1 and doze_interval=3D10 or 20 wit=
h
> > the module you already built? That should tell us whether the
> > firmware interprets this register differently or whether 3
> > specifically misbehaves.
>
> Short answer: the doze_interval value doesn't seem to be the cause, and
> I need to correct my last mail. What does look like it helps is a
> non-zero doze_holdoff, as you suggested trying next: 14 loads with
> doze_holdoff=3D10, none of them bad. Setting the nosleep bit in F01 ctrl0
> also avoids the problem.
>
> The problem is intermittent per driver load. On a good load every quick
> tap works. On a bad load most are lost, and many of those that arrive
> are a single 12-19 ms frame. It stayed that way for the whole recording
> each time. My earlier "6 fixes it" was probably just a good load.
>
> doze_interval
> -------------
> Same module as before, a fresh load for each run, casual quick taps:
>
>   doze_interval    good loads   bad loads
>   1                2            0
>   3 (default)      8            8
>   6                1            2
>   10               1            0
>   20               see below
>
> I ran 3 both with and without your override, but rmi_f01_config()
> writes the value back on every load anyway, so I counted them together.
> There are too few runs at 1 and 10 to say anything about them.
>
> 20 was bad in a different way on all three loads: short taps mostly did
> nothing, and the pointer did not move unless I first held my finger
> down for a moment. That would fit a 200 ms interval, so the register
> does seem to work in 10 ms units.
>
> nosleep and doze_holdoff
> ------------------------
> I then added three test options to the module and compared them in a
> blind series, without knowing which option was active. The first one
> had 24 loads in random order, 15 seconds of steady tapping each:
>
>   option                                      good   bad
>   defaults                                    6      2
>   reset_delay_ms =3D 500 instead of 30          6      2 (one borderline)
>   RMI_F01_CTRL0_NOSLEEP_BIT set               8      0
>
> So a longer wait after the reset doesn't help.
>
> The second one had 12 loads, with six single taps 3 seconds apart, so
> the pad had time to doze between taps:
>
>   option                                      good   bad
>   defaults                                    3      1
>   doze_holdoff =3D 10                           4      0
>   RMI_F01_CTRL0_NOSLEEP_BIT set               4      0
>
> On the good loads every tap was detected. On the bad one only 1 of 6
> was, as a single frame.
>
> I then ran 10 more loads with doze_holdoff=3D10 only, with the same pause=
d
> taps (not blind, since it was the only option). All 10 were good, with
> every tap detected.
>
> Summary of all the runs above ("defaults" includes the 16 runs at
> doze_interval=3D3 from the first table):
>
>   doze_holdoff =3D 10     14 of 14 loads good
>   nosleep               12 of 12 loads good
>   defaults              17 of 28 loads good
>
> TrackPoint timing
> -----------------
> Bad loads go together with a slow TrackPoint probe behind F03. This is
> the time in dmesg from "serio: RMI4 PS/2 pass-through port" to "input:
> TPPS/2 Elan TrackPoint", for all of today's recorded loads except the
> ones at doze_interval=3D20:
>
>   0.14-0.24 s     48 good, 0 bad
>   0.35-0.78 s     5 good, 15 bad
>
> I also have the timing for 28 more loads where I didn't tap. Together
> with the series above, that gives:
>
>   defaults or reset_delay_ms =3D 500    13 of 39 loads slow (over 0.3 s)
>   nosleep                             0 of 21 loads slow
>   doze_holdoff =3D 10                   0 of 14 loads slow
>
> The slow probe looks like a symptom, not the cause: I also tried five
> loads where psmouse never bound to the pass-through port, and one of
> them was still bad. Many slow loads take about 0.2 s longer, so maybe a
> reply gets lost and runs into the 200 ms PS/2 timeout, but I haven't
> verified that.
>
> Normal boots with the stock module show the same split: of 16 boots in
> RMI4 mode between Dec 15 and 20, 7 took about 0.16 s and 9 took
> 0.27-0.43 s.
>
> It also explains my last mail. The bad run at 3 was a slow load and the
> good run at 6 was a fast one. The runs where I tapped deliberately and
> lost nothing were fast loads too, so they don't show that firmer taps
> are safe. Longer presses do seem less likely to be missed, though: on
> bad loads, holding my finger down longer often did register (150 ms and
> up in the recordings). My guess is that the pad then has more time to
> wake up and notice the finger.
>
> My guess is that on some loads the firmware's sleep handling ends up in
> a bad state and the pad wakes too late. I don't know why it only
> happens on some loads.
>
> nosleep only avoids the problem: if the pad never dozes, it can't wake
> too late. doze_holdoff=3D10 should still let it doze after a second
> without touches, and taps after a 3 second pause were still detected.
> So setting power_management.doze_holdoff for this touchpad looks like
> the better option to me. I only tried the value 10 (1 second), and I
> haven't measured battery use for either.
>
> PS/2 mode has been consistently good: no missed taps in daily use since
> I switched to it on Dec 20. For now I'm staying on it
> (psmouse.synaptics_intertouch=3D0).
>
> As before, an AI assistant (Claude) helped with the test options,
> scripts and analysis. I have manually reviewed all of the AI's work.
>
> Thanks,
> Naor Livne
>
> =E2=80=AB=D7=91=D7=AA=D7=90=D7=A8=D7=99=D7=9A =D7=99=D7=95=D7=9D =D7=93=
=D7=B3, 23 =D7=91=D7=93=D7=A6=D7=9E=D7=B3 2026 =D7=91-4:56 =D7=9E=D7=90=D7=
=AA =E2=80=AADmitry Torokhov=E2=80=AC=E2=80=8F
> <=E2=80=AAdmitry.torokhov@gmail.com=E2=80=AC=E2=80=8F>:=E2=80=AC
> >
> > On Tue, Dec 22, 2026 at 02:37:26AM +0200, naor livne wrote:
> > > F01 defaults on the T490 (LEN205b, TM3471-010, fw id 2867793):
> > >
> > >   rmi4_f01 rmi4-00.fn01: F01 defaults: ctrl0=3D0x80 adj_doze=3D1
> > > adj_holdoff=3D1 doze_interval=3D3 wakeup_threshold=3D25 doze_holdoff=
=3D0
> > >
> > > and with the override:
> > >
> > >   rmi4_f01 rmi4-00.fn01: Overrode F01 doze_interval=3D6
> > >
> > > Short answer: doze_interval=3D6 looks like it fixes it, but only one =
run
> > > compares it directly with the default, so treat this as a strong
> > > indication, not proof.
> > ...
> > > The direction of the fix surprised me. If doze_interval is in units o=
f
> > > 10 ms, as rmi_f01.c says, 6 means the pad checks for a finger every
> > > 60 ms instead of every 30 ms while dozing. I'd have expected a longer
> > > interval to miss more short taps, not fewer. Maybe the firmware reads
> > > this register differently or I misunderstood something, but I can't
> > > tell from here.
> >
> > Thanks for running the test and capturing the defaults. Both
> > doze_interval=3D3 and doze_holdoff=3D0 match what was reported on LEN20=
73.
> >
> > I double-checked rmi_f01.c and it matches the RMI4 F01 register layout
> > and units, with doze_interval in 10 ms units followed by
> > wakeup_threshold and doze_holdoff in 100 ms units. That rules out a
> > driver offset bug and points to a TM3471 firmware quirk, especially
> > since doze_interval=3D6 gave PS/2-like 57-91 ms taps.
> >
> > Could you please try doze_interval=3D1 and doze_interval=3D10 or 20 wit=
h the
> > module you already built? That should tell us whether the firmware
> > interprets this register differently or whether 3 specifically
> > misbehaves. If those are inconclusive, we can test a non-zero
> > doze_holdoff next since it defaults to 0.
> >
> > Thanks.
> >
> > --
> > Dmitry
