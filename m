Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798207386;
	b=jf8JxTKApjjE8L1sOmKqNmQutMYufhIDonwRgs3uIWxJio7QbK1jiEBZEkqQ2Tx9/+qz
	 Oy7VTDQFAGAh1wQ/+CvlmfWkL2tjHMP+eVg7ufmunh11KWTHzsgkLZjFrAuD9GGs28RBe
	 lbqoXm8pAG/myraJQAii6kDTSRIvtt8u/nRj3PsILN04paY/T9JMO5KHmQyN/hxUYx+qb
	 R0jFDgaH15TE6qYMv3JYrIUeONTNgDCWjulKk0Inz5jqqjC3Xq7Od7Roh73KitAEsxDzq
	 RaU++eys7Jkp9aALApu6hdxm/j471mcvn6JLSJn7cM5BEmZNd22Xvv2CF/NCRWH4EoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798207386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gJd3PpRAa7ZuYgsAEOy622kDvA3hEYk5T90xW3F9UCE=;
	b=nMq2EM9msUgPiu3VS0kXZ6DIANssckc06BV+lQwZicnDxNkOxAHA6CW/GFVgNWe8bsON
	 iSTgK9dyztIMtqvUhklgMmkYb+N9QmXH2NV6q+rE/7IUWv0LNtU6HPII0EYqskMVUVBKp
	 NyztfBOpm8JTXj8dkCMZO5KGgW1tfi+NuS0FdvVqDwPEgTfg3cIy+fHw9b9/dOmxOnoUy
	 CxOkqV3Wni35rD6auhMgOpJbFDI15oZicn0P4DTpAy4Okh8CcFnksWGZ7MWwcy4u17Jm2
	 zRzB4Zqs3QKiArlgYAhPz4SvN0E6T0RoEImThjHU1RUfplgRjP8rfQcsiA4IDq40PDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hJbdeSPU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D56606A31F
	for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 14:03:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77D56606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hJbdeSPU
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso3837323a12.1
        for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 06:03:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798207385; cv=none;
        d=google.com; s=arc-20260327;
        b=E2vrD+O2PkAMaXM67ndWWR+AolPYPDdVaDiUKDaudjXmHy1HWAh8kKQ4s14qqWcsqk
         wo/BSEy8OLf0tgFeNcymXz2hLL5eXSkpePegFdXaORCubFQjAL7eIYcA5m57PImvNvjm
         oJCTSep4P1XBeLRlzHBCYvSRiUqCIlx14Q9kltmmGK2m0xTZr6bcAufPFop/HBzaWZUQ
         OBA2RJiO6955spE0AGhacRRMyqFFG6yWxFyDiM2BKZn9qJY4U7Wfo2X42xCqRXJojpZG
         IAWZP8ik4XKqMJARZhozrfPO1JYJFg8CxQxIWKdVkflvP0U4jD01TqVVrROvM+JnjwsD
         fBdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gJd3PpRAa7ZuYgsAEOy622kDvA3hEYk5T90xW3F9UCE=;
        fh=K8Et5hfWmdIaNZ4D9i37xbk+KGeJXGpjAkM1uO4iAY0=;
        b=p7jVqcdBdQwUkI6RgUdKZp7PNK3aG1348w8W8JracsSK6XF47Ea9345s/FY1W+ag4I
         IBl8AcUwkpi9PCeBkBGNLsnVq59j7qifFW4fhU+A9z4kPBV643tGybWqM2Grwaic2zrA
         tsHXS4q2Lrl2gutLqstQSzlmUIep1PWkyGWbiwEJHVBfLQYBir2kLOGGNOttPFzs13X7
         IlL5pSF59CgBnptcIHbPsJJ9PBYvkVXUPNJg5oONRfblfxzGL2WZpy/Rxquk4JwzVjTV
         JKXFpd9mQMFQdm3eEQb7p+71DIKfpfCOG4NLf/Kteb0lTV9a0yRvaq1jeTo69gmH/wtH
         YPZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798207385; x=1798812185; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gJd3PpRAa7ZuYgsAEOy622kDvA3hEYk5T90xW3F9UCE=;
        b=hJbdeSPUG1Io7lfYEr6aSHnZHTCv/CGgmsbWdfqXde4f+6ANrKbDj4594pOpt9UgvR
         BTNzgcSVJXODP1r00KiG4YgDS0pblw6YXmQEJzz2Pamf5NjGgq2JjKqHERF+WwIfLjXq
         rP3rWJ4yyHl37SiUZ3HXmVqp/szZvd9UueQ8RGu9XILDOKSpxLsB4R1S7RgrFpE/yTCo
         Bl45qiUUQipw6RfWkft1SDZLsxVAxwcrUG1T0LeJNSXYoH9L0s4v8jPOhZQ6cl34PNTK
         UzXWf4r3jXVixZchXwGaSd58MPqfR1czmbeIWPvwKixF/09DgKNS7uzWJLWissvirCRW
         RNzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798207385; x=1798812185;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gJd3PpRAa7ZuYgsAEOy622kDvA3hEYk5T90xW3F9UCE=;
        b=CexpalrsAE/MaaRsaq9q4Dy3Bu0WqG7Q9e901sb+Sd7+wWsqLq2TZXHiDcvCKut6z6
         lw9zfxOTvaIViX7yM0kSgLl9VOxSUUhM0kpdN79I5Mh5nut4Wo/3JBucN2IlpyA2o0qK
         ZOyUKHyDs5FLqXPEGt9xhEvkmaQ5ncEc2M3Ox8tkZ3IFJEmH8XwH473WidK6DiWb/oN3
         cyJrjsudecLH5O/UhDc49232WsV81yJ9+gAUFDEYd9Z+2RtrQHaNKqQcXQPPxxWAAHgt
         5+mVyoUzgqEDu6qA4IPT6cWMq/FpnIL5xsKvhsgFZ9GEl1k3xfrOCMl6YeFj8cehKLRO
         Ha/A==
X-Forwarded-Encrypted: i=1; AL+hErEGY7r5Mx16NIawAhusJ0z64Q9oKiTDri8EJ6pK2GLDbN4VmGPwbyMygp0t8lYNheQG+DdsYo5ES079fA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHz+8Y/lYeEFIZM2dojZh5GuNP0IuThmGs0aDGZg0mtMzptMYw9
	l0f1GQ8GK58XhxRMBaCEpYHIXRDxNKRbPxxnYm6uekFFR8V5Yyc83PKCgAOPDWcXF61rn9F84jw
	KvAffbO+SLLI8UMrWni6cc716HSwjoPc=
X-Gm-Gg: AZFdTZcq/x5NUP4tx1KFX1thVTuirowmu2wwKMrJRkdRYnrJngzBTTwuQEe1fc5qWYy
	y9WH5AT7+TnitV5DDHZh6zeHhtkrCqwk99v82T8uVIrA5K5gtdRcXLdEHNxfcrounYmS8gQAnN/
	nouJpIYVvZLzrh8209VcjEJsd/ildBpRvDTFuJ5gGZqjNQBVHXn1X8KS6dbKDtxpHTftPESMjcz
	cHBAj1Sr2fYo1+FZb3fIYe83wg2ytRjV1KdBFVMK16PBRfkpnWyTTTtGYan/0fVsBrauv3fhxPw
	x/7oS9f/ZFEJqgrYh6pbH+8mp98Y5Dfu81O3X9UjHBNuc08DzGYjGmDY2UGpNE4iIhwbg5R+/OI
	TeC1kCP4wneK1LxqOkOgm6EfISnbdrhu6E8BojLlnZKEq2OG7v1EwQ+drK0R9XGB1ix3GKfots1
	ekIiXrlv3fRXKC+Jmj
X-Received: by 2002:a05:6402:28c9:b0:6d7:ea4:ae62 with SMTP id
 4fb4d7f45d1cf-6d70ea4b0e7mr1568634a12.41.1798207384547; Fri, 25 Dec 2026
 06:03:04 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225023726.105514-2-eraykrdg1@gmail.com> <DNTRTNI4VCVK.WZ6O03KDBTRK@schn.dev>
In-Reply-To: <DNTRTNI4VCVK.WZ6O03KDBTRK@schn.dev>
From: Ahmet Eray Karadag <eraykrdg1@gmail.com>
Date: Fri, 25 Dec 2026 17:02:28 +0300
X-Gm-Features: Aa3M54rD9mU8_dmGeRsDri4tK6wAoIdwIfmFFm0XemHGPMwpmmPBjCMlZDLOjFg
Message-ID: <CAHxJ8O9=Aiap7tGk_+iowNPwRYZzxD4v0Jxtvegk1Q1JaSTkow@mail.gmail.com>
Subject: Re: [PATCH] HID: hp: Report mic mute button on HyperX Cloud III Wireless
To: Sofia Schneider <sofia@schn.dev>
Cc: jikos@kernel.org, bentiss@kernel.org, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Brian Mak <brian@bmak.me>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Sofia,

Thanks for explaining this, I had missed the ALSA path completely.

On Fri, Dec 25, 2026 at 2:18=E2=80=AFPM Sofia Schneider <sofia@schn.dev> wr=
ote:
>
> On Thu Dec 24, 2026 at 11:37 PM -03, Ahmet Eray Karadag wrote:
> > The mic mute button on the HyperX Cloud III Wireless mutes the micropho=
ne
> > in hardware. The headset reports the new state in a vendor defined repo=
rt,
> > which the driver ignores, so userspace never learns that the microphone=
 is
> > muted.
> >
> > Handle this report and emit KEY_MICMUTE. Userspace treats the key as a
> > toggle, so only send it when the reported state changes. The headset
> > unmutes when it is powered off and the dongle reports that as well, so
> > the state stays in sync across power cycles. This follows what hid-hype=
rx
> > does for the QuadCast 2.
>
> Hi Ahmet,
>
> I previously tried to implement mute button reporting in the exact same
> way, emitting KEY_MICMUTE, but soon discovered it was not feasible.
>
> The HyperX Cloud III Wireless exposes a hardware ALSA "Mic Capture
> Switch" via snd-usb-audio. When the microphone is muted via ALSA (for
> example, from GNOME or with `amixer -c Wireless sset Mic nocap`), the
> headset syncs its internal state with the incoming request, but also
> echoes it over HID through the HYPERX_RESP_MUTE event. This causes the
> driver to emit KEY_MICMUTE, which makes userspace (such as GNOME) toggle
> the mic back to unmuted via snd-usb-audio, triggering another HID echo
> and an infinite loop.
>
> Since we can't differentiate between that HID echo and an actual button
> press, there is no way to reliably implement this feature as far as I
> know. As Brian's reply showed, it is also debatable whether this
> behavior is even wanted by all users.

I can confirm this: the button and "amixer sset Mic nocap/cap" produce
identical reports. KEY_MICMUTE does not work here, so please drop this
patch.

I looked at the ALSA side a bit more. Muting from the host reaches the
headset, but the button does not reach ALSA: the switch does not change,
"alsactl monitor" stays silent, and GNOME still shows the microphone as
active. Reading the mute control over USB does not help either, it only
returns the last value set by the host. So the HID report is the only
place with the real state.

Maybe the button should update the ALSA switch instead of sending a key.
hid-hp could report SW_MUTE_DEVICE, and a snd-usb-audio quirk could listen
for it, update "Mic Capture Switch" and notify userspace. mixer_quirks.c
already has both parts: snd_dualsense_ih_event() listens for switch events
from a HID driver, and snd_usb_soundblaster_remote_complete() notifies the
mute control when the button on the remote is pressed.

An echo would then only repeat the current state, so it should not loop.
Setting the switch from the host still works after the button was used,
and PipeWire follows changes to it. Only the headset's own microphone
would be affected, not all of them as Brian described.

I have not implemented this yet. Does it sound reasonable to you, or do
you see a problem with it?

Thanks,
Eray

>
> If you find a way around this limitation, please let me know so we can
> discuss this further.
>
> Best regards,
> Sofia
