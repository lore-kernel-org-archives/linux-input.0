Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798029810;
	b=IsJQhUSd/0w02v5HvCGpHsR9GmeM+AQF6BZH8EIgXYLNLqXicdwF7qs52jBOgHCb/83Z
	 LLj1Ac068pzIzy+GGBqi/DjLw8ytEJ5bmALmmaA2ga8ZqSpHqmPITFNFXwGThgFufspw0
	 PtnP2dFjxQ32mQurNFBQ7g3roJ7GP37gbzAjUqi1fuugmGx6tN+BUeKbJvZH7CKYSLc/Q
	 icpYNOpt4FMU2lHpe6xa6aELgHkdpmsgyccb8teuf2mLrqN2GZo4K5xxFC06f29jWTgoF
	 zEXQM27r4jp77f3Jb+7RJt8KulHmn0aYtj7hjb83dhQ+bCpfpppgQlNW4jm/PXudcKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=COCqYzHqC9AwLFsSGT49xijLXvu7X9hXF57BZ8hEC60=;
	b=HcT8d3YytkXkwPFRSfUYqmeWF0KSE8YVSqQtBKRYsnAillL6AuXi1c8dAo/OAHOrHX0/
	 5DeEbf9NCFM66nMOQNPEomxXgtKk+ULiA0TFKfvYEl/Q1ZWqR+8IqlQxdzo36KswGK09H
	 HRH0KYdGy9h9Z48BvFl7vB8y9utPIIIlesEOHHUHaieuvCriPfVEO/0hE86bAWvMDtD4S
	 zhWRhUlmPPTT5r3NQGqAP/xBLJpLclMJ1LgTKwLjP6FkwPWhdzzVOnV/lZYjFsVRx1a+a
	 H328fauUGOck+G7PtsxORUhTr1FLjdONfe2vrcGSFubzXJBrR6RCkc+fqpNXArGkeNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gth83YBU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 062C2606A31F
	for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 12:43:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 062C2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gth83YBU
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b90daf44d5so18572847b3.2
        for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 04:43:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798029809; cv=none;
        d=google.com; s=arc-20260327;
        b=V9Fu1CdzuM1FQAkyg18Ph90HPm+1uTGukfmp+LfX300uGdDmVVcoF15k1vRJHH5TEo
         ZcQbpOJH0PVeWrQFnp12UQiVtHMkMR055GO35Wvej7jcxDUoX5Wlb4R2sN/a5ovDjkvo
         w8ZdDtBBV8bsstTBCumZQ+KQcZq8K9/uFi53fmBgBzdoHcbZuzVFl0MNSvEHE1ipxGkH
         le33yhJY6Q6Ef3GgjzM3101wp0IoNf1EiUUSjV4hij7zcBUVXoao1xZeyBVcfZ3aS1Q3
         IJ4VsC/1OFxbA6g8qthuBNSJv1Bz+rqwU9/pJxiuVIfKQhaFIBpwETP25tzw4AYnkV1k
         Ouqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=COCqYzHqC9AwLFsSGT49xijLXvu7X9hXF57BZ8hEC60=;
        fh=DJGXpmQZ+NxjIXjMeGyvnxuVH7Sv9+COvJjt3Ti2yTY=;
        b=ra+/WtXBDZ767Wqnhzz5abmM3nJuOqLBDitxyd2WqXIpj/BOUDpkvr+8KUkzxwaBRu
         4Ru/zRcnhiFTcrPQf7adrn3N6MQlAgtw760OPzoJEkF5XgzBEU1+CIy314NJEFAHpEQB
         A+0cQe7EqqwVgO6BHS4tJAOsr6U3BW+3vfEN70Fd9yGaT5SaX7+HPu8sF5JjaYycZPTC
         gYJrrNpmAyPVtiC+9H2HWMHPnVpcjEYgL8/aZ9WfHdWwT2ykVfRnpZX4oqvwhcyWRSKV
         dcNtYn/i+bKAKSjl3of07WcRTkA+LjGAsw4b4xvVMzb2YtEO4UF6eTnKmBP+gyrmNCET
         pENA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798029809; x=1798634609; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=COCqYzHqC9AwLFsSGT49xijLXvu7X9hXF57BZ8hEC60=;
        b=gth83YBUIA+FDjnsxXDPEnfzu+5udvzKB/m7JmhdyMFLvluL3njGhl7EqW7RhYZ025
         QEq5FEfxf0QBvDzHgzafptGjZDcoz6uPyMYl+ZH8vujX/s126S7F8M7Ir98dSJf4NrC5
         ERyM5/PCeXUQ658BCdyNXRRRLknAZfAakc1VEbfbGpk7a/JifiTMMF4NpOXV+31nj9I1
         JFblbHyo06KQIACMmWCmR5ZcAR0UnagFM/9idpcf9JbtmGXEAD1cnAO5T7SNnH+Hrcxy
         TRmaeC/QbYsrnw/2H/0R7wi+dHiGSyXiOLGiiAxw/4AAV/62RiQD3D8SbTOYd7qSV6YL
         qULg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798029809; x=1798634609;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=COCqYzHqC9AwLFsSGT49xijLXvu7X9hXF57BZ8hEC60=;
        b=yN/tvuS1Qh995ALVglOsaOLsCH1B9S70FcedZ49IrabHi4/qp24Ih5BYnEhZFCEmc4
         1/g9yeqzD425yaamKZtHTAHXac1FdspxzOsAI/Z7loz2Sf060sbrZs28nk9uOrHk4/Dq
         x0neCknrH5X0jOVl0fZ99S+GL3m5MROVWrDDPR0vhYlVrd3Lsdttr/V45A9nai4ok20j
         nsU+2jITAH4Ev70xgzeWfjGkSCOfqu+ZkPb/rl1cIyie+bTQfgOhZ6x6/w/4Z7pt/6H6
         YAONF/pE5h3e4TGDzqHJHlqlOfEUeLqMF6RO0SxfMaLUCNixx3mbPZpR85TGVaSyWjri
         pvFg==
X-Forwarded-Encrypted: i=1; AL+hErFxW9LHv9Ofxvtog9SD2/uvgOXT/Lo6gZTiGtDpG0YNpmlYfjCNV3WrPsxojLdTzzfs3nWYrXROA8JCbA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGUMJUuq0iVHgjQbbzALhLnYcB76ly4gE+Ap+Ov/VqsGpN/PrJs
	EKwf4r7MMCwe/3uNJnm1NSSK/V2PkSYwjn5RfJt8swgcL6EdflaUOx9ASbQXFvq/0K99BhgRl3N
	/+/Nj783K/el+atQdkbWcd9IN9J+1bmI=
X-Gm-Gg: AZFdTZdd3kvk1tHLIJuivuOJ+SYatBZ801Yu/mnQvFmiuZo2MCRhG3R9e44p4Oo5lNQ
	Q6w5bOJCppjATAzbyv9qK7QXeNp+KKnGOP1QRqTgjTekqqL/OGlG1y+Zs4TiGvVt2Wp0jpN3hCE
	E4RCTaHJaASQ1pMxVDypkIbZGOnfb6lO+a3TLbzog+1gTTrzNfyot7li6ue0IyVD1mvIV1+5rOF
	8DT5NMa9gXV14KQ7iY0ESQh72qnLUvwF/pLauj7fNj4OeFO6k/0SHIU3BxYXXt07oL6xNUiX1t3
	Hyj9uXxlzwmYokshDA9H2RID61fMndeePP7bnO9ORGVI+ylC4ypEolp6ghOu07K1usvAwW7XdbG
	ilWK/A4oe0dciktEJ9kE0OBpMgKCJQt8wBxXhy84npeSjjM1zjUx9yV4y+VVn+xi8v3cZEWXkTH
	uflaSSwQKV3pLl51c=
X-Received: by 2002:a05:690c:a41b:10b0:8b4:c1ef:9666 with SMTP id
 00721157ae682-8b9192edcacmr12904417b3.56.1798029808794; Wed, 23 Dec 2026
 04:43:28 -0800 (PST)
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
 <65a3ddc61df62e23f8f8025ef7b63f08@gmail.com>
In-Reply-To: <65a3ddc61df62e23f8f8025ef7b63f08@gmail.com>
From: naor livne <naorlivne@gmail.com>
Date: Wed, 23 Dec 2026 14:43:15 +0200
X-Gm-Features: Aa3M54rX_4xCjEQiLdQ0GTor5e8-e2WOoptPmqvSz1L85y7vdV3Vu6pMm0Z2kNI
Message-ID: <CA+zHp_bqDzJ7_WeYBS=CAPT1_qugm5FCyW2cOb1G=LaZdG5UZg@mail.gmail.com>
Subject: Re: [REGRESSION] Input: synaptics - ThinkPad T490 (LEN205b,
 TM3471-010) misses short taps over RMI4/SMBus
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: lovekeshsolanki00@gmail.com, =?UTF-8?Q?Istv=C3=A1n_Bosznai?= <istvan@bosznai.hu>, 
	linux-input@vger.kernel.org, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Dmitry,

Dmitry Torokhov wrote:
> Could you please try doze_interval=3D1 and doze_interval=3D10 or 20 with
> the module you already built? That should tell us whether the
> firmware interprets this register differently or whether 3
> specifically misbehaves.

Short answer: the doze_interval value doesn't seem to be the cause, and
I need to correct my last mail. What does look like it helps is a
non-zero doze_holdoff, as you suggested trying next: 14 loads with
doze_holdoff=3D10, none of them bad. Setting the nosleep bit in F01 ctrl0
also avoids the problem.

The problem is intermittent per driver load. On a good load every quick
tap works. On a bad load most are lost, and many of those that arrive
are a single 12-19 ms frame. It stayed that way for the whole recording
each time. My earlier "6 fixes it" was probably just a good load.

doze_interval
-------------
Same module as before, a fresh load for each run, casual quick taps:

  doze_interval    good loads   bad loads
  1                2            0
  3 (default)      8            8
  6                1            2
  10               1            0
  20               see below

I ran 3 both with and without your override, but rmi_f01_config()
writes the value back on every load anyway, so I counted them together.
There are too few runs at 1 and 10 to say anything about them.

20 was bad in a different way on all three loads: short taps mostly did
nothing, and the pointer did not move unless I first held my finger
down for a moment. That would fit a 200 ms interval, so the register
does seem to work in 10 ms units.

nosleep and doze_holdoff
------------------------
I then added three test options to the module and compared them in a
blind series, without knowing which option was active. The first one
had 24 loads in random order, 15 seconds of steady tapping each:

  option                                      good   bad
  defaults                                    6      2
  reset_delay_ms =3D 500 instead of 30          6      2 (one borderline)
  RMI_F01_CTRL0_NOSLEEP_BIT set               8      0

So a longer wait after the reset doesn't help.

The second one had 12 loads, with six single taps 3 seconds apart, so
the pad had time to doze between taps:

  option                                      good   bad
  defaults                                    3      1
  doze_holdoff =3D 10                           4      0
  RMI_F01_CTRL0_NOSLEEP_BIT set               4      0

On the good loads every tap was detected. On the bad one only 1 of 6
was, as a single frame.

I then ran 10 more loads with doze_holdoff=3D10 only, with the same paused
taps (not blind, since it was the only option). All 10 were good, with
every tap detected.

Summary of all the runs above ("defaults" includes the 16 runs at
doze_interval=3D3 from the first table):

  doze_holdoff =3D 10     14 of 14 loads good
  nosleep               12 of 12 loads good
  defaults              17 of 28 loads good

TrackPoint timing
-----------------
Bad loads go together with a slow TrackPoint probe behind F03. This is
the time in dmesg from "serio: RMI4 PS/2 pass-through port" to "input:
TPPS/2 Elan TrackPoint", for all of today's recorded loads except the
ones at doze_interval=3D20:

  0.14-0.24 s     48 good, 0 bad
  0.35-0.78 s     5 good, 15 bad

I also have the timing for 28 more loads where I didn't tap. Together
with the series above, that gives:

  defaults or reset_delay_ms =3D 500    13 of 39 loads slow (over 0.3 s)
  nosleep                             0 of 21 loads slow
  doze_holdoff =3D 10                   0 of 14 loads slow

The slow probe looks like a symptom, not the cause: I also tried five
loads where psmouse never bound to the pass-through port, and one of
them was still bad. Many slow loads take about 0.2 s longer, so maybe a
reply gets lost and runs into the 200 ms PS/2 timeout, but I haven't
verified that.

Normal boots with the stock module show the same split: of 16 boots in
RMI4 mode between Dec 15 and 20, 7 took about 0.16 s and 9 took
0.27-0.43 s.

It also explains my last mail. The bad run at 3 was a slow load and the
good run at 6 was a fast one. The runs where I tapped deliberately and
lost nothing were fast loads too, so they don't show that firmer taps
are safe. Longer presses do seem less likely to be missed, though: on
bad loads, holding my finger down longer often did register (150 ms and
up in the recordings). My guess is that the pad then has more time to
wake up and notice the finger.

My guess is that on some loads the firmware's sleep handling ends up in
a bad state and the pad wakes too late. I don't know why it only
happens on some loads.

nosleep only avoids the problem: if the pad never dozes, it can't wake
too late. doze_holdoff=3D10 should still let it doze after a second
without touches, and taps after a 3 second pause were still detected.
So setting power_management.doze_holdoff for this touchpad looks like
the better option to me. I only tried the value 10 (1 second), and I
haven't measured battery use for either.

PS/2 mode has been consistently good: no missed taps in daily use since
I switched to it on Dec 20. For now I'm staying on it
(psmouse.synaptics_intertouch=3D0).

As before, an AI assistant (Claude) helped with the test options,
scripts and analysis. I have manually reviewed all of the AI's work.

Thanks,
Naor Livne

=E2=80=AB=D7=91=D7=AA=D7=90=D7=A8=D7=99=D7=9A =D7=99=D7=95=D7=9D =D7=93=D7=
=B3, 23 =D7=91=D7=93=D7=A6=D7=9E=D7=B3 2026 =D7=91-4:56 =D7=9E=D7=90=D7=AA =
=E2=80=AADmitry Torokhov=E2=80=AC=E2=80=8F
<=E2=80=AAdmitry.torokhov@gmail.com=E2=80=AC=E2=80=8F>:=E2=80=AC
>
> On Tue, Dec 22, 2026 at 02:37:26AM +0200, naor livne wrote:
> > F01 defaults on the T490 (LEN205b, TM3471-010, fw id 2867793):
> >
> >   rmi4_f01 rmi4-00.fn01: F01 defaults: ctrl0=3D0x80 adj_doze=3D1
> > adj_holdoff=3D1 doze_interval=3D3 wakeup_threshold=3D25 doze_holdoff=3D=
0
> >
> > and with the override:
> >
> >   rmi4_f01 rmi4-00.fn01: Overrode F01 doze_interval=3D6
> >
> > Short answer: doze_interval=3D6 looks like it fixes it, but only one ru=
n
> > compares it directly with the default, so treat this as a strong
> > indication, not proof.
> ...
> > The direction of the fix surprised me. If doze_interval is in units of
> > 10 ms, as rmi_f01.c says, 6 means the pad checks for a finger every
> > 60 ms instead of every 30 ms while dozing. I'd have expected a longer
> > interval to miss more short taps, not fewer. Maybe the firmware reads
> > this register differently or I misunderstood something, but I can't
> > tell from here.
>
> Thanks for running the test and capturing the defaults. Both
> doze_interval=3D3 and doze_holdoff=3D0 match what was reported on LEN2073=
.
>
> I double-checked rmi_f01.c and it matches the RMI4 F01 register layout
> and units, with doze_interval in 10 ms units followed by
> wakeup_threshold and doze_holdoff in 100 ms units. That rules out a
> driver offset bug and points to a TM3471 firmware quirk, especially
> since doze_interval=3D6 gave PS/2-like 57-91 ms taps.
>
> Could you please try doze_interval=3D1 and doze_interval=3D10 or 20 with =
the
> module you already built? That should tell us whether the firmware
> interprets this register differently or whether 3 specifically
> misbehaves. If those are inconclusive, we can test a non-zero
> doze_holdoff next since it defaults to 0.
>
> Thanks.
>
> --
> Dmitry
