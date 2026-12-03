Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796314621;
	b=3RQVTojfWhU8ussfaHSbZilfK9UJekKAUgIMnPtpO+IPG+RZ2mu2TQ5GE3hQmOhOIwcz
	 3Tt9Hka8lMV/EUQOEl/4KcSgtAVSchXkUFMUYo1tffHpxrVfFDkwQskdNxkGfw2Bsgcoy
	 kp4FFZIge2aSXM4H8VZuC/l6aIbLdlx0mqGstYFBGdmo3SSghaGi5kM6xBmer9qsYGxYU
	 1dlDRa3vkFeTQWysBfMZ5m5eStQGJVyWARQfjGs/BMkQb2t7vVtgswb3L2awOl4SY7+8u
	 UCWToEGHUkkhdggE2YtcyZ/B+oEpff/xGegKE4/cyNk+F/vvIv+LY/rHWvILqtCfxiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314621;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=dQDEBsUgUDODzlCGIFViInjZ7VsR6amyFMyLaXNQxQI=;
	b=Y5y4VgEdmlQmmkJNG385rz4xT2BiVBE21Kb+KMykOoGUpBoA/8A3lc3SAVYcDQ25JwAD
	 HLfJL/1Idin5Xl0OaLH7LHkSE3Vtxx0qB9QqJOkplQBAbWdRjqzg0e4aAa1USjq616bQx
	 lhuzm0pRTRrWphbp9iu4KHl6ZvqK5L17cPAop0vl5SRfDLMeGOHUPK6qZAAgsEiEFyWPO
	 QY9rAwehCA6wrpdYCCairNIxV9M/wH3xZi+vnjfiPieRbxUVslGZjIBLVyxnCV0AwI81t
	 YdEJWBnbNk6s80qTzDxHu1JJHsscjckqBtU1wR6qipROwpmVeFvhHJzz3GvKmnPWNNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=akDZsyAs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
Received: from sender5-pp-f112.zoho.com (sender5-pp-f112.zoho.com [165.173.182.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07255606A322
	for <linux-input@vger.kernel.org>; Thu,  3 Dec 2026 16:17:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07255606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=akDZsyAs
ARC-Seal: i=1; a=rsa-sha256; t=1796314616; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Lr1MImggqIZ0AjUg+HOB1XwJkw53CIJJefbxRrDgWzCXl8pMl1DiDJMCLPZuLlqoylkDIlJ5KlDguUunsXhV1iyHxM2KfIvl+zpgS86dAAhYjjrFK82h6s8hPYDIetoEamua9h8LcRpquwbTsExY5VkWqnVHTuXGmZ7IRTrJyK8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796314616; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=dQDEBsUgUDODzlCGIFViInjZ7VsR6amyFMyLaXNQxQI=; 
	b=dNwSP1yqgizoK7WttmyPKa0scA6gvvTba8mbChCJ+7mJ97mYNBtNOjE9VQZU1ZuOMy0LdM8o/CraaJOYT7yeHlsymmWmQSy0deAORmAHOAu/8/y20xz07V0d6FRXjpLQdV8R0LCUnB3OKD4PDD58uSqDhRq2mB0Eao9Xowvh3JE=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=akDZsyAsFLmwRi62OcpIXZ2tMj/A3YEKWVqDV5XMCYNU2weFLUQY7tUiHzyOGSc4/CawJeNrnSfquKIENk5nADaVe42eEm9r3KrLZnihB2Bm+vJEXHhz2u1AnnPTTutEg9hvE66uJssBdAjrL+DIlbJf2pyw1CRUsD9yG6LvAat3YQtbs/O4MAgLZlgvZjsyVUEsFCjJ7Z8mlSAg46fHKqvd88NGcmTxXlEwbRX5jaBBBFPs2uI+KeaQpQArU4EvLv6LCqUJjlO8VPR1wS535O7rkpnJ7Jxyxa+u2PdY2KbE9GJX64NyteoODp/cdFq5tQUpPllAyvJbw9PzxVIDqg==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=dQDEBsUgUDODzlCGIFViInjZ7VsR6amyFMyLaXNQxQI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796314612952887.2395265769278;
	Thu, 3 Dec 2026 08:16:52 -0800 (PST)
Message-ID: <eb654bdea2cc4a57ee700c9aa11f4e8bd3843846.camel@rong.moe>
Subject: Re: [PATCH v6 10/13] HID: haptic: Decouple from hid-multitouch and
 support other devices
From: Rong Zhang <i@rong.moe>
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <sashiko-outbox-246527@kernel.org>
References: <20261203-hid-haptic-kmod-v6-0-95a1273b9e40@rong.moe>
	 <20261203-hid-haptic-kmod-v6-10-95a1273b9e40@rong.moe>
	 <sashiko-outbox-246527@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 00:11:48 +0800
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

On Wed, 2026-12-02 at 19:08 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] HID: haptic: stylus matching fails in
>   hid_haptic_check_prerequisites()
> --
>=20
> commit bd7794227e36fff25c1aaa191f88aebef47dc33b
> Author: Rong Zhang <i@rong.moe>
>=20
> HID: haptic: Decouple from hid-multitouch and support other devices
>=20
> This commit adds fallback input device selection for hid-haptic so that
> haptic devices with Collection Application or Collection Logical
> hierarchies can initialize without requiring hid-multitouch integration.
>=20
> Link: https://usb.org/sites/default/files/hutrr63b_-_haptics_page_redline=
_0.pdf [1]
> Link: https://learn.microsoft.com/en-us/windows-hardware/design/component=
-guidelines/input-haptics-implementation-guide [2]
> Link: https://learn.microsoft.com/en-us/windows-hardware/design/component=
-guidelines/haptic-pen-implementation-guide [3]
>=20
> > diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
> > index 40bb641fc1f5d..aae4ff1f0ccaa 100644
> > --- a/drivers/hid/hid-haptic.c
> > +++ b/drivers/hid/hid-haptic.c
>=20
> [ ... ]
>=20
> > @@ -566,19 +567,55 @@ static int hid_haptic_init(struct hid_device *hde=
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
> > +=09} else {
> > +=09=09list_for_each_entry(report, &hi->reports, hidinput_list) {
> > +=09=09=09if (report =3D=3D haptic->manual_trigger_report)
> > +=09=09=09=09return 0;
> > +=09=09}
> > +=09}
>=20
> [Severity: Medium]
> Can this match haptic->manual_trigger_report for a haptic stylus on a
> composite touchscreen and pen device bound to hid-multitouch?

As I've said in my previous reply to v5, such devices do not exist.

>=20
> In descriptors following the Microsoft Haptic Pen Implementation Guide,
> the top-level application collection is HID_DG_PEN, containing a
> HID_DG_STYLUS physical collection for the stylus input fields and a
> HID_HP_SIMPLECONTROLLER logical collection for the manual trigger output
> report.

Totally crap. What an LLM hallucination!

The Microsoft Haptic Pen Implementation Guide does not allow physical
collections at all, and the top-level application collection must be
HID_DG_STYLUS. This is also the case of haptic Surface Pens, see
https://github.com/linux-surface/linux-surface/issues/1066#issuecomment-149=
0825347

Anyway, fixing the pre-existing workaround is far beyond the range of the
series, because no haptic pen/stylus has the quirk and I don't know how
the quirky egalax touchscreens' HID descriptors look like. Sigh...

Thanks,
Rong

>=20
> When hidinput_connect() processes HID_INPUT_REPORT first,
> hidinput_allocate() sets hi->application to HID_DG_PEN, and then
> mt_input_mapping() overwrites it:
>=20
> drivers/hid/hid-multitouch.c:mt_input_mapping() {
> =09...
> =09if (field->physical =3D=3D HID_DG_STYLUS)
> =09=09hi->application =3D HID_DG_STYLUS;
> =09...
> }
>=20
> When HID_OUTPUT_REPORT is processed next, manual_trigger_report still has
> report->application =3D=3D HID_DG_PEN.  Because mt_probe() sets
> HID_QUIRK_INPUT_PER_APP, hidinput_match_application() compares
> hidinput->application (now HID_DG_STYLUS) against report->application
> (HID_DG_PEN), fails to match the stylus hid_input, and places
> manual_trigger_report on a newly allocated hid_input with no input usages=
.
>=20
> As a result, manual_trigger_report is absent from the stylus hi->reports
> list, hid_haptic_check_prerequisites() returns 1 for the stylus, and the
> unpopulated hid_input holding manual_trigger_report is later freed by
> hidinput_cleanup_hidinput(), leaving the stylus without haptic force
> feedback.
