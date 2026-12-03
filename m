Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796314012;
	b=GUJWWsExHgdaPt2IbkGLMrUz7SVGiTODSV2GqM+ILiXmXOdH20haO3z6/z19Pe7+S1Qv
	 CJXItPBJP1QCrHCPWWp6nfPRwFcg6lReFNU2fUNq42NwDdSFoLRbVnY94nUOBM9iqOJPO
	 EOIVV0qnmAamrruk7dGQJzyLQN8qtGj4sxWVpRjBkEHco73SIGaVa0Ngtqbux+2Z1AIWV
	 N5G0mihXjxQ+5BGyubN58ST0xSxQdfBe/6uSl5l949ae+RV0XbL1ltsqv304/20vXPdL8
	 xaewKph6GpQswgrsrmbts0uSQchKhF+yUeG081m4p0zyeEZPKjg9gjtN5b9/WRAFxkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314012;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=DaqIEWLvolvYOOBful+it2ktbEA91Vvc6zXbWA5XEZI=;
	b=dz7mrsYqanh2g65dO/ZizxXkiA1zQKo+O29IjDv6OniciM3Ohtcx9m6Mh5bNiA6VDh1a
	 bpfmuoplG+GQrY/+mruethc9Vihf/5eoKnyHcDgknKLgiR+HNJ07wTAg5cPYKRl8B6L76
	 2HprMjFPPVb0NxKcqfXR+AEsBLLaHP4/vKufXtxrAEcS531fZjesHSzgi/Pwd4pVBUGJC
	 s9nrwhO0S/dzGy7V+Yp7OqRRWMWNvKAHWSls15V/smqD98Lcw1Cyfk3SwnB5AH/FNpeP6
	 hPvWZ5yQzB51PUyImLliXzRt9FnXWg7937M2leIzW2Ad34ltoEndzid/IX8YRUZaZEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=J+98Qw0n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
Received: from sender6-pp-f112.zoho.com (sender6-pp-f112.zoho.com [165.173.180.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A527A606A322
	for <linux-input@vger.kernel.org>; Thu,  3 Dec 2026 16:06:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A527A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=J+98Qw0n
ARC-Seal: i=1; a=rsa-sha256; t=1796314003; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=CwobnkjzVJe2LreAOzkPp4UdB2bMssypavDrvL9pYgwGPmCJ9c1b4M2B0xzvOVSS+4QCYVuve0WuNBOV7/1fWWAZO/li/VgWr2FXq6iaUAmYyxdiFtJMbxpK62ZWB59eB/4SH+inL/PZpopssIRmezLiyTKhOk7ADGEL0f3sc8U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796314003; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=DaqIEWLvolvYOOBful+it2ktbEA91Vvc6zXbWA5XEZI=; 
	b=J7J8SnGteNcZKZpoM5hOR2jZpIo9xq2rlgZYMMzKxDvccxx3PFHhjkkCes8w0KmxtiNI1Cn3r9jdZUsoXQ/PbA26D0jX5B7JGAloae5RtmkXSpnw8yej0faDMW7l6/Kdwiy6sPb00Yc+ISpz9jVOt49cESPjjCDLZnThIWOr4S0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=J+98Qw0nejR5Vw5ugrutchOFXvMqWza4V1lJ2ON/hMyXp8BADp7VhHlvQ5MoWm2C8c6GjggJXdXTdnaZudHeiV5vFzyih9OEr49UvnljmtviNcPYndm+K++KJBC24J3VquoF97AT8ErfQEbwsE761zJy1pJ1fLmhYG033BhuWsEi3Zs7CqtxhgeQ7iFesO1VZr6EBevOMnTOPD7IJb1izaIczUuGS5g3nkunvIG9MWKZzzMuoI7/Yql77ZlTcoqB9Ht3njdgwIL7I+P79fHmRwPmofSbi0lP3kRbCIZ3A1n4r4KW3vIIQwQDg6OLDS668g3l4vi3QSnWpLArniDCXQ==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=DaqIEWLvolvYOOBful+it2ktbEA91Vvc6zXbWA5XEZI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796313998975313.21696454577784;
	Thu, 3 Dec 2026 08:06:38 -0800 (PST)
Message-ID: <4f0c4e960e1ff2420395c0e37bdb01818a6eba68.camel@rong.moe>
Subject: Re: [PATCH v6 06/13] HID: haptic: Convert to a loadable plugin
 module
From: Rong Zhang <i@rong.moe>
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <sashiko-outbox-246526@kernel.org>
References: <20261203-hid-haptic-kmod-v6-0-95a1273b9e40@rong.moe>
	 <20261203-hid-haptic-kmod-v6-6-95a1273b9e40@rong.moe>
	 <sashiko-outbox-246526@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 00:01:33 +0800
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.1-4 
X-ZohoMailClient: External

Hi All,

On Wed, 2026-12-02 at 19:07 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] HID: input: drv->input_configured() runs before haptic FF
>   checks
> --
>=20
> commit 8be6fb5c6f2eedc7e241b2c32350b9e02e719950
> Author: Rong Zhang <i@rong.moe>
>=20
> HID: haptic: Convert to a loadable plugin module
>=20
> This commit converts hid-haptic into a loadable hid-plugin module and
> moves the haptic initialization hooks from hid-multitouch into hid-input.
>=20
> Link: https://lore.kernel.org/linux-input/auypydfkhx2eg7vp764way4batdilzc=
35inqda3exwzs3tk3ff@oagat6g46zto/
>=20
> > diff --git a/drivers/hid/hid-input.c b/drivers/hid/hid-input.c
> > index 80cdd2f2beffe..847621d53a61b 100644
> > --- a/drivers/hid/hid-input.c
> > +++ b/drivers/hid/hid-input.c
> [ ... ]
> > @@ -2409,21 +2424,38 @@ int hidinput_connect(struct hid_device *hid, un=
signed int connect_mask)
> > =20
> >  =09hidinput_change_resolution_multipliers(hid);
> > =20
> > +=09haptic_ff =3D hid_haptic_input_configured(hid, NULL) >=3D 0;
> > +
> >  =09list_for_each_entry_safe(hidinput, next, &hid->inputs, list) {
> > +=09=09bool first =3D list_is_first(&hidinput->list, &hid->inputs);
> > +
> >  =09=09if (drv->input_configured &&
> >  =09=09    drv->input_configured(hid, hidinput))
> >  =09=09=09goto out_unwind;
> > =20
> > +=09=09if (first) {
> > +=09=09=09driver_ff =3D hid_has_ff_input(hid) || !(connect_mask & HID_C=
ONNECT_FF);
> > +=09=09=09if (haptic_ff && driver_ff) {
> > +=09=09=09=09hid_info(hid, "prefer driver's FF over haptic\n");
> > +=09=09=09=09haptic_ff =3D false;
> > +=09=09=09}
> > +=09=09}
> > +
> >  =09=09if (!hidinput_has_been_populated(hidinput)) {
> >  =09=09=09/* no need to register an input device not populated */
> >  =09=09=09hidinput_cleanup_hidinput(hid, hidinput);
> >  =09=09=09continue;
> >  =09=09}
> > =20
> > -=09=09if (list_is_first(&hidinput->list, &hid->inputs) &&
> > -=09=09    (connect_mask & HID_CONNECT_FF) && hid->ff_init &&
> > -=09=09    !hid_has_ff_input(hid))
> > -=09=09=09hid->ff_init(hid);
> > +=09=09if (first && !driver_ff && hid->ff_init)
> > +=09=09=09driver_ff =3D !hid->ff_init(hid);
> > +
> > +=09=09if (haptic_ff && driver_ff) {
> > +=09=09=09hid_info(hid, "prefer PIDFF over haptic\n");
> > +=09=09=09haptic_ff =3D false;
> > +=09=09} else if (haptic_ff) {
> > +=09=09=09haptic_ff =3D hid_haptic_input_configured(hid, hidinput) >=3D=
 0;
> > +=09=09}
> > =20
> >  =09=09if (input_register_device(hidinput->input))
> >  =09=09=09goto out_unwind;
>=20
> [Severity: Medium]
> Can calling drv->input_configured() before hid_haptic_input_configured()
> and the driver_ff checks leave the multitouch device configured with
> INPUT_MT_TOTAL_FORCE and td->is_haptic_touchpad set when haptic FF is
> skipped or fails to initialize?
>=20
> Before this commit, mt_input_configured() ran
> hid_haptic_input_configured() and updated td->is_haptic_touchpad before
> calling mt_touch_input_configured().  Now, hid_haptic_input_configured()
> with NULL only checks prerequisites, so haptic->input_dev is still equal
> to hi->input when drv->input_configured() runs:
>=20
> drivers/hid/hid-multitouch.c:mt_touch_input_configured() {
>     ...
> =09if (td->is_haptic_touchpad && hid_haptic_connected_to_input(hdev, inpu=
t))
> =09=09app->mt_flags |=3D INPUT_MT_TOTAL_FORCE;
>     ...
> =09ret =3D input_mt_init_slots(input, td->maxcontacts, app->mt_flags);
>     ...
> }
>=20
> If haptic FF is then skipped because driver_ff is true, or if
> hid_haptic_init() fails inside hid_haptic_input_configured(hid, hidinput)=
,
> the input device is registered with INPUT_MT_TOTAL_FORCE enabled (changin=
g
> ABS_PRESSURE pointer emulation) without FF_HAPTIC or
> INPUT_PROP_PRESSUREPAD, and td->is_haptic_touchpad stays true for the lif=
e
> of the device.

So we encounter a dilemma here. We want to skip unpopulated inputs and,
meanwhile, need to ensure hid_haptic_input_configured() is finished
before the driver's input_configured() callback, which are contradictory.

The best approach I can think of is to check
hid_haptic_connected_to_input() before calling the driver's
input_configured() callback. When it's true, call
hid_haptic_input_configured in advance, otherwise postpone it after
hidinput_has_been_populated().

Thanks,
Rong
