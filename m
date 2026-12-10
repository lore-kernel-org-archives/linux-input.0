Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796931545;
	b=EwSLCluLx0aPHrC91cINEHOxIHmetur+maybJQmzzO/Ne4apZkUuGaC+V6oah3gXr1M8
	 xvnn10KkZMLNNaKaZgPXex6j/RxTEpJt42s8IyfLZbXpHMYwO4YSGVUGq8UzMNIoT3UiW
	 CjqCRQYzXf4Ig9YvBTafxosfRyNFYl7k6A57XPmqum4ngJmIV8VlUkwswWd3OXLiZOjcR
	 DUgQ3lWHh0bpgbwEKX8RPIMvmWCWw99Ftw//aeIBoRrsVT3l6LHyqNuwdzLPtAYFLwkQL
	 ck3n9YBKeT5l61nrilgYIFYHDvk9ExKKDyZmr6QJsIvULxPnPwILx/WcM/AEdo64M8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931545;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=vhgp0nHdj01F7tAF7zMvTjhEbOrMk10sCtHu2RRezOc=;
	b=YuOnQgEjqcsvyzN5OApvyXQ5lxzTJCLzD1eVlC9smpeZWirD7cttRxgQobpWPyFKGZyA
	 vSJ8/jfFrXuf2qK1yMA1Wr39LU30zEYcEz6fsH627BzVXGTaGWnv6FNkkpezP9K2hpQ4I
	 IQJLhg2VnjAYiSHAx6wNmPHeO4TLqDuCP/FAOyFIz8EapGEGSZnh5KMHQKH6SeJa0xFxJ
	 bVc9uyWjeQk7aqTF1sqWXRyxJQAzAOW9FQ9QJcwNK9TCDqU4Lwy2hrtA/5aadjfJEZYEF
	 gIpJpPD3EYHbE8Iyv3IDQ4VWNQwLoeOfdvTs4x9lSRWGj+z9Rblvh6p5tgT1O4AWjAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=DegNNheM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D055606A686
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 19:39:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D055606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=DegNNheM
ARC-Seal: i=1; a=rsa-sha256; t=1796931539; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=A8qWRKvfsAE7CeO9ZKSmXUgDYp1Ch7FaLKfAcKOD1p74txDRG+lelaGtgtVMN0OBjCa23g8I3E4mWanGRllq0Q5EBq+AyDCHuPi2UBcRPpUO9hVDiVPJ5CrHlR+jMPKnusnPFcoyueBG15rxTXHepOz5qiSINF+W4DMy/s6B9ac=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796931539; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=vhgp0nHdj01F7tAF7zMvTjhEbOrMk10sCtHu2RRezOc=; 
	b=XLLW5LGM6uLL5XJc6aax8EakNIAuioV5g0KTJkmZe8rDoIibmwYd+2KE0hn6uDn22cbvJmZkITwynzyqnI/0lvsosh54u+OV3XQEQfugaZWWnOVyPbAgUaWG3X96Uij1UJEbu355ILvSw8Je/6BKjDy/oYpmh7nchIJaRdmwX8o=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=DegNNheM/yA/GVZn9D5+xwbbr6X7mYNtc07fKm7Zpw2FJLnE/PLPgjqUjChSTO81vq6Yr4QWJxtR8FfHFoH1IMUfwaou3ft3ZPFo6RfNc4q6MVioPfhFH16ooEAcanNwbpRzngPcFpuJp5Qhw4MD2SUv0RzNDIxvRUWx+LDGxoshWMhmYjXqRwrqNAB13P2qHT94i4m3Bk95thC+WcP84cJea6u4EEdTq4kOXHL2aavXW0M5D6bo++Hbi5Cr+BDTqZ9c5qTgGR2OqT7ll4jFvT5r49k2jLblmE9QLKWjlvp8w4FxKPsADR6YKC0UG5cvEAEWyKfWgRnQ7fWuV1AxLg==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=vhgp0nHdj01F7tAF7zMvTjhEbOrMk10sCtHu2RRezOc=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796931537134720.8223015611047;
	Thu, 10 Dec 2026 11:38:57 -0800 (PST)
Message-ID: <cc0ebc21083dd340cc0e17d61f9533a8d237e183.camel@rong.moe>
Subject: Re: [PATCH v8 12/15] HID: haptic: Decouple from hid-multitouch and
 support other devices
From: Rong Zhang <i@rong.moe>
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <sashiko-outbox-261907@kernel.org>
References: <20261211-hid-haptic-kmod-v8-0-5cdd4ade6c42@rong.moe>
	 <20261211-hid-haptic-kmod-v8-12-5cdd4ade6c42@rong.moe>
	 <sashiko-outbox-261907@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Fri, 11 Dec 2026 03:33:53 +0800
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.2-1 
X-ZohoMailClient: External

Hi All,

On Thu, 2026-12-10 at 19:18 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] HID: haptic: hid_haptic_check_prerequisites() only checks
>   first report in hi
> - [Medium] HID: haptic: hid_haptic_check_prerequisites() ignores
>   HID_QUIRK_MULTI_INPUT
> - [Medium] HID: haptic: driver-chosen input_dev skips
>   manual_trigger_report app check
> --
>=20
> commit b21ea4d472c67f208856d17f35c9b4642eacc8d2
> Author: Rong Zhang <i@rong.moe>
>=20
> HID: haptic: Decouple from hid-multitouch and support other devices
>=20
> This commit decouples hid-haptic from hid-multitouch so it can bind to
> other haptic HID devices by falling back to matching the report
> application or the first hid_input when no driver selects an input_dev.
>=20
> Link: https://usb.org/sites/default/files/hutrr63b_-_haptics_page_redline=
_0.pdf [1]
> Link: https://learn.microsoft.com/en-us/windows-hardware/design/component=
-guidelines/input-haptics-implementation-guide [2]
> Link: https://learn.microsoft.com/en-us/windows-hardware/design/component=
-guidelines/haptic-pen-implementation-guide [3]
>=20
> > diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
> > index 45034a38a6c5f..5d736d9a9c678 100644
> > --- a/drivers/hid/hid-haptic.c
> > +++ b/drivers/hid/hid-haptic.c
>=20
> [ ... ]
>=20
> > @@ -551,14 +552,54 @@ static int hid_haptic_check_prerequisites(struct =
hid_device *hdev,
> >  =09    !haptic->manual_trigger_report)
> >  =09=09return -ENOENT;
> > =20
> > -=09if (IS_ERR_OR_NULL(haptic->input_dev))
> > -=09=09return PTR_ERR(haptic->input_dev) ?: -EXDEV;
> > -
> >  =09/* Check the prerequisites only. */
> >  =09if (!hi)
> >  =09=09return 1;
> > =20
> > -=09if (haptic->input_dev =3D=3D hi->input)
> > +=09/*
> > +=09 * Honor the HID driver's choice.
> > +=09 *
> > +=09 * If the driver didn't choose an input device or failed its
> > +=09 * prerequisites check, initialize the haptic device without the
> > +=09 * integration with the driver.
> > +=09 */
> > +=09if (IS_ERR_OR_NULL(haptic->input_dev))
> > +=09=09haptic->input_dev =3D NULL;
> > +=09else
> > +=09=09return haptic->input_dev !=3D hi->input;
>=20
> [Severity: Medium]
> Can hid-multitouch hijack haptic->input_dev when the haptic controller
> belongs to a different application on a composite device?
>=20
> On a device with a force-sensing touchpad and a haptic stylus under
> HID_DG_PEN, hidinput_connect() maps input reports before output reports.
> mt_touch_input_mapping() -> __hid_haptic_check_pressure_unit() then claim=
s
> haptic->input_dev for the touchpad before manual_trigger_report is set.
>=20
> Because this branch honors haptic->input_dev unconditionally, the stylus
> FF device gets attached to the touchpad with INPUT_PROP_PRESSUREPAD set,
> leaving the stylus without haptic feedback.
>=20
> Checking that the haptic reports belong to HID_DG_TOUCHPAD or
> HID_HP_SIMPLECONTROLLER before letting hid-multitouch claim
> haptic->input_dev would prevent this.

Sigh, Sashiko keeps meeting trouble halfway. I'm really fed up with the
egalax quirk.

>=20
> [ ... ]
>=20
> > +=09if (haptic->manual_trigger_report->application !=3D HID_HP_SIMPLECO=
NTROLLER &&
> > +=09    (hdev->quirks & HID_QUIRK_INPUT_PER_APP) && hdev->maxapplicatio=
n > 1) {
>=20
> [Severity: Medium]
> Should this condition also check HID_QUIRK_MULTI_INPUT?
>=20
> hidinput_connect() also creates separate hid_input devices per report ID
> when HID_QUIRK_MULTI_INPUT is set, and drivers such as hid-multitouch
> (with MT_QUIRK_FORCE_MULTI_INPUT) clear HID_QUIRK_INPUT_PER_APP while
> setting HID_QUIRK_MULTI_INPUT.
>=20
> On those multi-application devices, this falls through to list_is_first()
> and attaches a Collection Logical haptic actuator to the first, unrelated
> input device instead of the one matching manual_trigger_report->applicati=
on.
>=20
> > +=09=09struct hid_report *report =3D
> > +=09=09=09list_first_entry(&hi->reports, struct hid_report, hidinput_li=
st);
> > +
> > +=09=09/*
> > +=09=09 * Some drivers manipulate hi->application and could potentially
> > +=09=09 * cause double input devices for the same CA. If this is the
> > +=09=09 * case, the second one usually has nothing to do with the
> > +=09=09 * driver's input, so choose the first one instead by matching
> > +=09=09 * the original application usage from the report.
> > +=09=09 */
> > +=09=09if (report->application =3D=3D haptic->manual_trigger_report->ap=
plication)
> > +=09=09=09return 0;
>=20
> [Severity: Medium]
> Does checking only list_first_entry(&hi->reports, ...) miss haptic
> controllers in applications that are merged into another hid_input?
>=20
> hidinput_match_application() appends HID_GD_SYSTEM_CONTROL and
> HID_CP_CONSUMER_CONTROL reports onto an existing HID_GD_KEYBOARD
> hid_input, behind its first report.  A Collection Logical haptic
> controller there will never match here, so FF is never initialized.
>=20
> Iterating over hi->reports with list_for_each_entry() to match
> report->application would handle merged applications as well.

Well, this makes sense.

Thanks,
Rong
