Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.109
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798240643;
	b=LLYaYpVuy8a0tvrn8vbyD/tfGWFaFK2jtnGwyOsWGFyttyY6/Pf13qwo694IgTf+5DOv
	 A5SbICOKMMFZ7NrrNPi8481QvfXrNPWPvfaR5DU5zPAEXBGvNtj9OR74EGAdZFF5zG7N1
	 LSEei/qKpz1Kk64hHrE1DdCnHAfh5WWDfMPJrjQSfP0hSMO+LLY1NLtZOK1BfSXfEXymd
	 R8kn9dmHCiZ77UHcUSKpQ6t3WghfN2i6lfxWIKhi1cpcykUgGtk0xdcpQwqY2Apfkb6nl
	 /ed12PoyrFIv0QX2uS8VaIS9H1W9lRihcJ9Fm5U+HGBkXD0SWqqSnWmttn3XOcpRv8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798240643;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Zoho-Virus-Status:
	 X-Zoho-AV-Stamp:X-ZohoMailClient;
	bh=qaSRTyTsGghHzpnezWAJreH2ljvyJfYobmMIlPYXL2w=;
	b=L9be/YEVNCKnRPBNlKucKjTbBWkqzqm8kFt5DM+vcDwMsefh3vfF36uGCv6ZVAwbWOiE
	 F9UcWwkrNYVXRyIoMURz1jBDLPvusDXidVF7jIMFmvK9BlQJXreeWX8WICqXNcolyAykb
	 YI3r5SNvlPozHpXpGfQOeN2fHy/rAX4KoyBCFgBEnr0o8XleDgIojUl57LhSwnsoHNmKr
	 clOmEmDYgfnDpVanGVbiOGkvJoZqBEkA07EI/dx3SydmZzqL6SqV1Ju9n9CfRC8xwvt+W
	 c7kcdj/2vMmHHgq5tfzdBbOP+QmOipjMQVFw37dNZqMSm196YkvZG63C0QTclDMSL0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b="aKHU/eap";
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.109
Received: from sender5-pp-e109.zoho.com (sender5-pp-e109.zoho.com [165.173.182.109])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 570C9606A31A;
	Fri, 25 Dec 2026 23:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 570C9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=aKHU/eap
ARC-Seal: i=1; a=rsa-sha256; t=1798240635; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=bVUoNjhFIYUba+I6y3tH56Iiw11hV0vCyXq0NKcwPi2pGeEjcL4h+ru5aE3c5pYlkvGjLKlUozDDW4/+3rjKA0yn0is8M+7nTorQHbbXV77kPfm64IgarTA/JclqGAS1eYcV+V3Sca6lVQGR/WvPEJP6T8vdNfPPLuYHgERINjo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798240635; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=qaSRTyTsGghHzpnezWAJreH2ljvyJfYobmMIlPYXL2w=; 
	b=QHYk0DsH55Ie/hKy24T+RykDyZ5wRCYOOlFvFTZkTVXeqGIrHSur8NUxkv8Py12sYkAVvkp3DuL3MohS9NWI8Sq05RQd5cej27be9ZZLtlTNh/xYOidMRqLQPKqy6A09sCiV9pBjuGkm1xwjt4TzAH4i++ujrIcGeuKzrAlH3ww=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=aKHU/eapowe3uHmLZKouZo4/iCu97Q4icu/8ca/BDiHrFUB27TjyOQpnp1xHf2YLNjdncaV/W4iqi0amINkVI1VJE3O9/MLitsYUj0mpgQsFIDUtyQtx9bcV7wx2Na9xifVCXC/A0Nn6Z9cjh4B5k/iLfI2k8ds0p0BTg3QvnJg=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=qaSRTyTsGghHzpnezWAJreH2ljvyJfYobmMIlPYXL2w=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798240632804770.8335511953959;
	Fri, 25 Dec 2026 15:17:12 -0800 (PST)
Date: Fri, 25 Dec 2026 15:17:06 -0800
From: Brian Mak <brian@bmak.me>
To: Ahmet Eray Karadag <eraykrdg1@gmail.com>
Cc: Sofia Schneider <sofia@schn.dev>, jikos@kernel.org, bentiss@kernel.org, 
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] HID: hp: Report mic mute button on HyperX Cloud III
 Wireless
Message-ID: <9c507c75-a912-4028-9aaa-0731e833b0aa@bmak.me>
References: <20261225023726.105514-2-eraykrdg1@gmail.com>
 <DNTRTNI4VCVK.WZ6O03KDBTRK@schn.dev>
 <CAHxJ8O9=Aiap7tGk_+iowNPwRYZzxD4v0Jxtvegk1Q1JaSTkow@mail.gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAHxJ8O9=Aiap7tGk_+iowNPwRYZzxD4v0Jxtvegk1Q1JaSTkow@mail.gmail.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/298.232.21
X-ZohoMailClient: External

On Fri, Dec 25, 2026 at 05:02:28PM +0300, Ahmet Eray Karadag wrote:
> On Fri, Dec 25, 2026 at 2:18 PM Sofia Schneider <sofia@schn.dev> wrote:
> > On Thu Dec 24, 2026 at 11:37 PM -03, Ahmet Eray Karadag wrote:
> > Hi Ahmet,
> >
> > I previously tried to implement mute button reporting in the exact same
> > way, emitting KEY_MICMUTE, but soon discovered it was not feasible.
> >
> > The HyperX Cloud III Wireless exposes a hardware ALSA "Mic Capture
> > Switch" via snd-usb-audio. When the microphone is muted via ALSA (for
> > example, from GNOME or with `amixer -c Wireless sset Mic nocap`), the
> > headset syncs its internal state with the incoming request, but also
> > echoes it over HID through the HYPERX_RESP_MUTE event. This causes the
> > driver to emit KEY_MICMUTE, which makes userspace (such as GNOME) toggle
> > the mic back to unmuted via snd-usb-audio, triggering another HID echo
> > and an infinite loop.
> >
> > Since we can't differentiate between that HID echo and an actual button
> > press, there is no way to reliably implement this feature as far as I
> > know. As Brian's reply showed, it is also debatable whether this
> > behavior is even wanted by all users.
> 
> I can confirm this: the button and "amixer sset Mic nocap/cap" produce
> identical reports. KEY_MICMUTE does not work here, so please drop this
> patch.
> 
> I looked at the ALSA side a bit more. Muting from the host reaches the
> headset, but the button does not reach ALSA: the switch does not change,
> "alsactl monitor" stays silent, and GNOME still shows the microphone as
> active. Reading the mute control over USB does not help either, it only
> returns the last value set by the host. So the HID report is the only
> place with the real state.
> 
> Maybe the button should update the ALSA switch instead of sending a key.
> hid-hp could report SW_MUTE_DEVICE, and a snd-usb-audio quirk could listen
> for it, update "Mic Capture Switch" and notify userspace. mixer_quirks.c
> already has both parts: snd_dualsense_ih_event() listens for switch events
> from a HID driver, and snd_usb_soundblaster_remote_complete() notifies the
> mute control when the button on the remote is pressed.
> 
> An echo would then only repeat the current state, so it should not loop.
> Setting the switch from the host still works after the button was used,
> and PipeWire follows changes to it. Only the headset's own microphone
> would be affected, not all of them as Brian described.
> 
> I have not implemented this yet. Does it sound reasonable to you, or do
> you see a problem with it?

I don't have access to my main setup currently, as I'm away from home,
but from what I remember about KDE, if one of the mics get unmuted,
while the global mute is active, it will turn off global mute too, which
will impact other mics.

Your commit message also states "The headset unmutes when it is powered
off and the dongle reports that as well". This would mean that turning
off the headset can have the unintended side effect of turning off
global mute in KDE. Imagine a scenario where you're globally muted while
you're sitting in a call, using another headset, and you left your
Hyper-X headset turned on from earlier. After the auto-shutoff kicks in,
you will end up unintentionally unmuted, which can lead to some pretty
embarrassing events...

Now of course, I'm not in front of my setup to verify this, so please
verify on your own.

Thanks,
Brian
