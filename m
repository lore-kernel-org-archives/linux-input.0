Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796048776;
	b=hUQEaZjK2714karQtZ+B7Njlb+pKc2X4LRap/WM9EXP94criqtCCfdHDjn8KiOHoF0O0
	 eE5rBRzTOtEKde2JcL4Ow8D9hw777V2W6Z3q8VcpesLLARohmhNjS5ANr2CtLok7eUL6W
	 vL2vlYUSfMyVqNYX0adSqQ6/e4ORuhnUSYSGfNkBmhfWHRez4ypvcvYv0gzf9BbDisz16
	 bNQnyvgLKQ1l6KLYjlJkk1Dq7V8f3WJDJUniXwCRcR0sN9apaGpwo8GpuzveK+OUFl745
	 cg+A/2iy0TDrMaEwSG/MFEaWETxrrwRQesru3A/rilId8DueVXpCu8DqYbR2S0UtQOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048776;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=pHYhLA3pI5rjgOEsgAJxJ7a35UoIhdPSSmdXGoKaj0Y=;
	b=3xu3L5xb2kL6GuQX3WCkWzE5ezN2C6tY8os8gbzQUySGIcfPnskM9P/5fHx2IIK/l5zk
	 DO+KOy0V6Iwq9/2Z+2FRs0NnD40gRxu2oDKdluyVWJDcC/Y+Y04qFScDuZdoVSNHIeels
	 hBhrMR1+BynEsEPXSgZ/gA1ogldPJDbYdKw6JKlAU+GuMzh5VdOLyDW/WIaaYSZhk0+Hb
	 HPdGxPwEVEzpsAs2aKuQfy1pQkgr/rzOAWbLgFAB7B4k841EPKCmaf50vOnpa6x2xCmRN
	 eiP31N/QkEvC6o7J91/hBAD5wCitGDAcB7XwVPGqxejTwdIadY3aoplCgd9Q+WiMmzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=HZ9br7Li;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
Received: from sender5-pp-f112.zoho.com (sender5-pp-f112.zoho.com [165.173.182.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07398606A330
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 14:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07398606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=HZ9br7Li
ARC-Seal: i=1; a=rsa-sha256; t=1796048771; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Smg98ckvZKtJ3FjhqOwmLj11AJG3/dwtonyrnp7DvE0r/uW60oXQCe9koU5+lfgqKLVdYyFduxgW+4aFz56zfVS+1IIHHZAORYC8Jf8HgJUwCp3j2tebjeLxT5cz3Xx0v2oeKqumJ4w50sqcVTbkojDPWIB3usBpNJMoeFhFBKI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796048771; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=pHYhLA3pI5rjgOEsgAJxJ7a35UoIhdPSSmdXGoKaj0Y=; 
	b=VS7B77QkHJUbM5N7B7ygxcPDb1LKqddcEYvQyjTUJi7IK/4zzjzmvAbKCM2PZOr7Xdj1CKt1ew/Z3/FWvjFhe80CZNtVBCJqtIobhvQayr/fcSz2IhPy824YlRSFUlIxmJGu49SjiHP1aeH/PmKWM0bguS7CpyPrrxb+dMPJs7c=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=HZ9br7Li+NfBMjIkch3bIZ6ZNZkKPC/4tzKAeom8Rn5BwSf6rcroMtlt1Uejpd8nKxUtr4RqZlTtgBjzv4AWMlrpBfvCHHR7yuQ8L5bvkca+1Bm1tYsJIOdBRDCb1BK+0wZGPchOnpwF1L2DNUJxDWFvLPlO1h6kGz78Xk85wKgYW8JQY+KmbVABLiZAJpirvHwu+sULIjk5YVuI8hZaTSALqUglSL/LmW6U5ttQ1sdhenaeJgo9sc1BUDl7avmy+KxK8EIQhrG31wcrMqcru5JGK22FfFjC0+yk6h+RrStfaK9lRSYuW+vPsfc5+ABf50KQZHDlyDWMkBBXrTr7cg==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=pHYhLA3pI5rjgOEsgAJxJ7a35UoIhdPSSmdXGoKaj0Y=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179604876686630.964090293949766;
	Mon, 30 Nov 2026 06:26:06 -0800 (PST)
Message-ID: <e3302057fb7e7ac41159ef214bfb322aa8167a71.camel@rong.moe>
Subject: Re: [PATCH v5 10/13] HID: haptic: Decouple from hid-multitouch and
 support other devices
From: Rong Zhang <i@rong.moe>
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <sashiko-outbox-239912@kernel.org>
References: <20261130-hid-haptic-kmod-v5-0-4903f73d8cac@rong.moe>
	 <20261130-hid-haptic-kmod-v5-10-4903f73d8cac@rong.moe>
	 <sashiko-outbox-239912@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 22:20:00 +0800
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

On Sun, 2026-11-29 at 18:29 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] HID: haptic: hid_haptic_check_prerequisites() attaches FF to
>   unpopulated input
> - [Medium] HID: haptic: broken stylus matching on composite
>   hid-multitouch devices
> --
>=20
> commit 5e7c8d80793026eea1a44d7350febde68e4e4d18
> Author: Rong Zhang <i@rong.moe>
>=20
> HID: haptic: Decouple from hid-multitouch and support other devices
>=20
> This commit allows hid-haptic to fall back to selecting an input device
> based on collection type or multi-input quirks when the HID driver has
> not chosen one, enabling haptic support on devices other than multitouch
> touchpads.
>=20
> Link: https://usb.org/sites/default/files/hutrr63b_-_haptics_page_redline=
_0.pdf [1]
> Link: https://learn.microsoft.com/en-us/windows-hardware/design/component=
-guidelines/input-haptics-implementation-guide [2]
> Link: https://learn.microsoft.com/en-us/windows-hardware/design/component=
-guidelines/haptic-pen-implementation-guide [3]
>=20
> > diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
> > index 84b35ec8365a3..eab7bbaaf504a 100644
> > --- a/drivers/hid/hid-haptic.c
> > +++ b/drivers/hid/hid-haptic.c
> > @@ -566,19 +566,55 @@ static int hid_haptic_init(struct hid_device *hde=
v, struct hid_haptic_device *ha
> >  static int hid_haptic_check_prerequisites(struct hid_device *hdev,
> >  =09=09=09=09=09  struct hid_haptic_device *haptic, struct hid_input *h=
i)
> >  {
> > +=09struct hid_report *report;
> > +
> >  =09if (!haptic->waveform_list_report || !haptic->duration_list_report =
||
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
> > -=09=09return 0;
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
> > +
> > +=09/*
> > +=09 * A Simple Haptic Controller may be either a Collection Applicatio=
n
> > +=09 * (CA) or a Collection Logical (CL):
> > +=09 *
> > +=09 * A CA is a dedicated HID application, i.e., not associated with o=
ther
> > +=09 * HID applications. Choose the first HID input device to attach th=
e FF
> > +=09 * device, as other FF drivers do. Haptic Mouse usually falls into =
this
> > +=09 * category.
> > +=09 *
> > +=09 * A CL is contained within another HID application. The HID input
> > +=09 * device handling the manual trigger report must be the one handli=
ng
> > +=09 * the associated HID application. Haptic Touchpad and Stylus usual=
ly
> > +=09 * fall into this category.
> > +=09 *
> > +=09 * When HID_QUIRK_MULTI_INPUT is set, the quirky collection hierarc=
hy
> > +=09 * makes no sense anyway, so the first input device is chosen inste=
ad.
> > +=09 */
> > +=09if (haptic->manual_trigger_report->application =3D=3D HID_HP_SIMPLE=
CONTROLLER ||
> > +=09    hdev->quirks & HID_QUIRK_MULTI_INPUT) {
> > +=09=09if (list_is_first(&hi->list, &hdev->inputs))
> > +=09=09=09return 0;
>=20
> [Severity: High]
> Can this attach the force-feedback device to an unpopulated hid_input?
>=20
> In hidinput_connect(), hid_haptic_input_configured() runs before
> hidinput_has_been_populated() removes and frees empty hid_input entries
> from hdev->inputs:
>=20
> drivers/hid/hid-input.c:hidinput_connect() {
>     ...
> =09=09if (haptic_ff)
> =09=09=09haptic_ff =3D hid_haptic_input_configured(hid, hidinput) >=3D 0;
>=20
> =09=09if (!hidinput_has_been_populated(hidinput)) {
> =09=09=09/* no need to register an input device not populated */
> =09=09=09hidinput_cleanup_hidinput(hid, hidinput);
> =09=09=09continue;
> =09=09}
>     ...
> }
>=20
> If the first hid_input in hdev->inputs has no mapped input usages (such
> as an unmapped vendor collection or battery report), matching it here
> causes hid_haptic_init() to set EV_FF and FF_HAPTIC on hi->input.
> hidinput_has_been_populated() then sees EV_FF set and registers an empty,
> EV_FF-only input device while leaving the actual input device without
> haptic support.  Checking hidinput_has_been_populated(hi) before running
> hid_haptic_input_configured() (or inside hid_haptic_check_prerequisites()=
)
> would avoid selecting unpopulated hid_input instances.
>=20
> > +=09} else {
> > +=09=09list_for_each_entry(report, &hi->reports, hidinput_list) {
> > +=09=09=09if (report =3D=3D haptic->manual_trigger_report)
> > +=09=09=09=09return 0;
> > +=09=09}
> > +=09}

Well, makes sense. I will follow the same semantics of pidff in the next
revision.

With some more reconsideration, I think my choice to prefer haptic over
pidff should also be flipped, as pidff provides more functionalities.
Though the two usage pages are very unlikely to coexist on the same
device, at least flipping it should make the code cleaner. We will see...

>=20
> [Severity: Medium]
> Does matching hi->reports against haptic->manual_trigger_report work for =
a
> haptic stylus on a composite hid-multitouch device?
>=20
> On composite touchscreen and pen devices bound to hid-multitouch
> (HID_QUIRK_INPUT_PER_APP with maxapplication > 1), the pen top-level
> collection has application HID_DG_PEN, while its stylus input fields have
> physical usage HID_DG_STYLUS.  When hidinput_connect() processes
> HID_INPUT_REPORT first, mt_input_mapping() changes hi->application on the
> pen hid_input from HID_DG_PEN to HID_DG_STYLUS:
>=20
> drivers/hid/hid-multitouch.c:mt_input_mapping() {
>     ...
> =09if (field->physical =3D=3D HID_DG_STYLUS)
> =09=09hi->application =3D HID_DG_STYLUS;
>     ...
> }
>=20
> When hidinput_connect() then processes HID_OUTPUT_REPORT,
> manual_trigger_report still has report->application =3D=3D HID_DG_PEN, so
> hidinput_match_application() does not match the stylus hid_input (now
> HID_DG_STYLUS) and instead allocates a second, unpopulated hid_input for
> manual_trigger_report.  Searching hi->reports here then matches that
> second hid_input rather than the stylus hid_input, registering a separate
> EV_FF-only input device and leaving the stylus input device without hapti=
c
> support.

I believe this is out of the scope of the series, as devices with this
quirk are very unlikely to support HID haptic. After all, haptic
styli/pens are rare, and most (if not all) of them are Surface Pens,
which do not have this quirk.

If a device with both this quirk and a haptic collection were to emerge,
we could workaround it then. For now it's hard to design a workaround for
a non-existent device. As long as we adopt the same semantics as pdiff,
the behavior should be at least harmless.

Thanks,
Rong
