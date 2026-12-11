Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021086;
	b=1fkIdXupHf7EC/0KHrpUQrdPyj5U9gKLgvgEBrLdocVH+PDJ7tWwlYuQ+JDhN6Kn5F3R
	 eDk7VuZlUIyN+AIc7Jcb5o3knwnayMaqZ+E4iBKLUVKhcn9K6/WxFutibT+S39duW2Too
	 un9tTMXgClHOeViDcfH6A0Se0UiwPB3dyCcHRetmr2sWBfelAq7qi2HX8CBcy4jrXZli0
	 V9MGM5t3/rR1B5NQGWtLvsCzSfivx264HTBhHnKIKKVPgB1fMCqmWuh7BVSFLEUQe04JW
	 Vtr/hChlEQCknGDgPge9v/Bed6SLXk9tIPb/A5h39IQYD8lPd+nhEPcwAeAFZLUxORA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021086;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mxNVtJwxXX5vMoS/DgzCcPGhMvz6EdEek6qrXQd2JOE=;
	b=aq+8VRzg6CNM1sf/Jzeijgng68nLmmD3IXLGIoypcAdA4MxjE2MBvyiupmU5bfrOCQoA
	 LV6VSEo+th957aPGyD3XjwhTZzxnkcxFKO/jWBa16/tRcTDf3Cz4Y/WActzBpNS0xphNz
	 6Po1rvN+giSSD24EHtc4Lxk/gyxc+RRn9LcUcw+WU/AZoCSVCo6ax/rJjPoMHrhKyiWMr
	 o0CLNNdJgBBWYzBHUwOKjWk56NVhcXiPiajVAEbPGHnArqiT6hhup1yr1DbMXmhtqerb0
	 Gk/wO5lgxruXG+yo0rKtX42m5gavG4Mr2L9Zn2eeWl2DfpiEs1x886mq11ytYhMKnyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEZhYyPM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CB05606A31D;
	Fri, 11 Dec 2026 20:31:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEZhYyPM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAD601F01568;
	Fri, 11 Dec 2026 20:31:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021086;
	bh=mxNVtJwxXX5vMoS/DgzCcPGhMvz6EdEek6qrXQd2JOE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aEZhYyPMKw7EVPSK0iOlTvw0K9pm1VrqLFwWQ1v4siDkUOl1bX7G3lU67DbVEPhDR
	 yDjgCr51XBwOq6k24Nrh3eWB9B6c1QmbOdk57jarzqSKyO7KKMigSWIGBNdm003Bx+
	 G1Ee4lz3+eCSdeZfL9cbXIZY4EjV7qV5RvqBgmM5JtmvBYdaYDd4D2Sm2kYIkL1rBo
	 y4vRq4kp98nEeGt/4lz8j/n3Qc3133BlAcYBq4FjdBma7DLy69E2m0xduQQk8k1mL5
	 4aYe31493OTXRQ78804gQ1Qwgl4fiBiciwMsCG8TUHiw7t54/t7aaCggK82p35FlSk
	 SmnkC0QHh9w5g==
Message-ID: <sashiko-outbox-264542@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] ALSA: usb-audio: Add Windows volume scale quirk
 for EPOS GSX 1000 v2
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrei Aleksandrov" <aladex@gmail.com>
Cc: linux-input@vger.kernel.org, linux-sound@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211-gsx1000-v3-1-9eb49797db58@gmail.com>
References: <20261211-gsx1000-v3-0-9eb49797db58@gmail.com>
 <20261211-gsx1000-v3-1-9eb49797db58@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 20:31:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ALSA: usb-audio: hardware volume desyncs on partial or probe
  write failure
- [Medium] ALSA: usb-audio: data race on vol->value in
  __snd_gsx1000_vol_set()
--

commit d0f8ecfb8d9ea3b4b2d1d2dd33f5ae88a1643458
Author: Andrei Aleksandrov <aladex@gmail.com>

ALSA: usb-audio: Add Windows volume scale quirk for EPOS GSX 1000 v2

This commit replaces the Feature Unit 12 volume control on the EPOS GSX
1000 v2 with a 0..100 control that writes the Windows inbox driver's
fractional dB table to channels 1 and 2, along with a piecewise DB_RANGE
TLV.

Link: https://github.com/Aladex/epos-gsx

> diff --git a/sound/usb/mixer_quirks.c b/sound/usb/mixer_quirks.c
> index 4c7d68311f204..b340e443efda9 100644
> --- a/sound/usb/mixer_quirks.c
> +++ b/sound/usb/mixer_quirks.c

[ ... ]

> +static int snd_gsx1000_vol_write(struct snd_gsx1000_vol *vol)
> +{
> +	struct snd_usb_audio *chip =3D vol->list.mixer->chip;
> +	__le16 buf;
> +	int ch, err;
> +
> +	/*
> +	 * Windows writes the same value to channels 1 and 2 and leaves the
> +	 * master channel alone, so expose a single value and do the same.
> +	 */
> +	buf =3D cpu_to_le16((u16)snd_gsx1000_vol_table[vol->value]);
> +	for (ch =3D 0; ch < 2; ch++) {
> +		err =3D snd_usb_ctl_msg(chip->dev, usb_sndctrlpipe(chip->dev, 0),
> +				      UAC_SET_CUR,
> +				      USB_RECIP_INTERFACE | USB_TYPE_CLASS | USB_DIR_OUT,
> +				      (UAC_FU_VOLUME << 8) | (ch + 1),
> +				      (SND_GSX1000_FU_ID << 8) | SND_GSX1000_CTRL_IFNUM,
> +				      &buf, sizeof(buf));
> +		if (err < 0)
> +			return err;
> +	}
> +	return 0;
> +}
> +
> +/* Returns 1 if the value changed, 0 if not, or a negative error */
> +static int __snd_gsx1000_vol_set(struct snd_gsx1000_vol *vol, unsigned i=
nt value)
> +{
> +	unsigned int old;
> +	int err;
> +
> +	lockdep_assert_held(&vol->lock);
> +	if (value =3D=3D vol->value)
> +		return 0;
> +	old =3D vol->value;
> +	vol->value =3D value;
> +	err =3D snd_gsx1000_vol_write(vol);
> +	if (err < 0) {
> +		vol->value =3D old;
> +		return err;
> +	}
> +	return 1;
> +}

[Severity: Medium]
Can a failed USB write leave the hardware volume out of sync with
vol->value?

In snd_gsx1000_vol_write(), channels 1 and 2 are updated in separate
snd_usb_ctl_msg() calls.  If the second channel fails, channel 1 stays at
the new value while __snd_gsx1000_vol_set() restores vol->value to old.
Any later write of old then hits the value =3D=3D vol->value check and skips
USB I/O, leaving the channels persistently imbalanced.

The same short-circuit happens if the initial snd_gsx1000_vol_resume() in
snd_gsx1000_controls_create() fails: the device stays at its -1 dB
reconnect fallback while vol->value is SND_GSX1000_VOL_DEFAULT, so writing
60 is ignored.  Tracking whether the hardware is in sync (for example with
a dirty flag set on write failure and checked alongside value =3D=3D
vol->value) would let retries resync the device.

[ ... ]

> +static int snd_gsx1000_vol_get(struct snd_kcontrol *kcontrol,
> +			       struct snd_ctl_elem_value *ucontrol)
> +{
> +	struct snd_gsx1000_vol *vol =3D to_gsx1000_vol(snd_kcontrol_chip(kcontr=
ol));
> +
> +	ucontrol->value.integer.value[0] =3D READ_ONCE(vol->value);
> +	return 0;
> +}

[Severity: Medium]
Does this READ_ONCE(vol->value) race with the plain stores to vol->value in
__snd_gsx1000_vol_set()?

snd_gsx1000_vol_get() does not hold vol->lock, while __snd_gsx1000_vol_set()
writes vol->value without WRITE_ONCE() before the blocking USB transfers
and reverts it on error.  Because snd_mixer_oss_put_volume1_vol() invokes
kctl->put() under a read lock on card->controls_rwsem, it can run
concurrently with snd_ctl_elem_read():

CPU0                                    CPU1
snd_mixer_oss_put_volume1_vol()
  down_read(&card->controls_rwsem)
  ... -> __snd_gsx1000_vol_set()
    vol->value =3D value                  snd_ctl_elem_read()
    snd_gsx1000_vol_write()               down_read(&card->controls_rwsem)
      [blocks on USB I/O]                 snd_gsx1000_vol_get()
                                            READ_ONCE(vol->value)  <-- race
    vol->value =3D old  (on error)

In commit "ALSA: usb-audio: Handle the EPOS GSX 1000 v2 volume ring in the
driver", snd_gsx1000_ring_work() also calls __snd_gsx1000_vol_set() without
card->controls_rwsem.  This causes a KCSAN data race and lets concurrent
readers observe an uncommitted or failed volume value.

Passing the target value directly to snd_gsx1000_vol_write() and updating
vol->value with WRITE_ONCE() only after the USB transfers succeed would
avoid both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-gsx1000-v3=
-0-9eb49797db58@gmail.com?part=3D1
