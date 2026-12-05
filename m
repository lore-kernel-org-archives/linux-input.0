Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796507212;
	b=0YyNS/Yi284kB8jmoFDbN94hw5uiUpLd8kuH9L274qJlvPO0uDU6kwFMBI2/E/ywJR0h
	 feJ18rKQ0G30hwIaZss8uyBAs7+c1cSeGzeiAdhwjTADvCGiBIjWlo25QRJs0GERY6huS
	 MkDOLgGQGVQaf0KvokywLE2R23YnZCd3/TKT6sJHWzWggw/T9ygy+4cdBoLnG2QpADVPH
	 oJlMAFzr+DaQKbw6RVh9UtMmuVuONCaGhI2FY2vXrcXPfCFRjXwNqp3+4XSEysa5EempW
	 FoyrbZTnq+ktYfGScLzxjw6CX/j74qOj/QHbfCMyAGKfROmHLzXISMu8xhy4EKlnDRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796507212;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=qgyBf07kgX7f0zDCN/W/pbp4UV62B4m8s1NQNp5yRl4=;
	b=xHv/M+CrounuXKT1YlhhcYf3rDm2M9t96LL1qIRoOZmF2iXfWsgaLmNYrGQJ/YKPOozZ
	 x8Q/AZ4tAJuPGD94/+uEaqjReL8bIaM1Q5KmUtdv1cpltZiTH3KeJsO+24CyexzrhW+fJ
	 WEm/WyPL5sSpJQa1ctY9Rsn9vfG1Trw+pFA2HOX0tQNqv7jmzVQyPfDxakx7OTkwMq7pV
	 DPpbyiDp4V4KUYf9u+RnxPuzvi+pxWFKxx/zk03pGePnKAnRRGCScpOVN7SzyjPldrJHR
	 FDPx5bJsJmnYsm4RpgnIS3bQrKQhpuz9CnG6eSr6FLzImpnTtVRLXFtx+3gIX6rCtVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=Rql8l4B2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
Received: from sender5-pp-f112.zoho.com (sender5-pp-f112.zoho.com [165.173.182.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B89F5606A322
	for <linux-input@vger.kernel.org>; Sat,  5 Dec 2026 21:46:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B89F5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=Rql8l4B2
ARC-Seal: i=1; a=rsa-sha256; t=1796507205; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=HK151i/KGXWBHrBMD7vyFXIxkq2f2W7xObWgnDmHZaL0wnG3RaWlK+zeWBwMG2WAPPxQOEeBIin9pgJu6vf+OFnhwH2/gx0UACf5KhhS5ccRP8b23+uCEKl+fw5VoVkG3ZUjUsMEEuu+qcTBjQyd00BnLB0QFNdbRReCdAQLN28=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796507205; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=qgyBf07kgX7f0zDCN/W/pbp4UV62B4m8s1NQNp5yRl4=; 
	b=jVTsRLeYZFdoQ//fNuZmEy9qrDBjPoRijvKXj6CwYQdpnRAzK1RBitN5r0i13K51p6lt6rrXu3AigvHXYxlAZEHL1OjW0+8imb/oq0KwVWDSUtRlHkDG7dERTA6e1iaqwliLaQbHDcd2MK+LOCH+8EQ9043vSPb3IkHLyc5k9j0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=Rql8l4B2EKDNrvwO/rvWNjgjx00v5xOUr5sTXiotbWWddg2bV46wHIu7PyFZGuB3OcCR7FsbRq73PINbxwhcWtrD/zrKmgyakoTzPA7JBHhAvcb44qfo6z8oP2RxLBEJ7EneE6Grk/2fP3X0E56xKhlFZ28NBzVIJx/nyyZ7iGB+q3jVWTwKejD1FGwhjrUABZCU/Hb5JBGoQoFYj6DuuBAFpd53ZoV3UnT59YH8ibZEZ8HLZhaxRTM9bPj5Hf9K78/4MdFdBMTnCFs1UXcdUYtwypZ+ciVyA5uXOqVIE3A4UNUIAL2iu9vD4xBhv0b4utuT+n8t+YGq/BUjoOUqpg==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=qgyBf07kgX7f0zDCN/W/pbp4UV62B4m8s1NQNp5yRl4=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796507202081366.228908629858;
	Sat, 5 Dec 2026 13:46:42 -0800 (PST)
Message-ID: <6d62057cd97f857ad162a079e6ced3c1389e56c3.camel@rong.moe>
Subject: Re: [PATCH v7 10/13] HID: haptic: Decouple from hid-multitouch and
 support other devices
From: Rong Zhang <i@rong.moe>
To: dmitry.torokhov@gmail.com
Cc: linux-input@vger.kernel.org, sashiko-reviews@lists.linux.dev
In-Reply-To: <sashiko-outbox-251849@kernel.org>
References: <20261206-hid-haptic-kmod-v7-0-3eea47035836@rong.moe>
	 <20261206-hid-haptic-kmod-v7-10-3eea47035836@rong.moe>
	 <sashiko-outbox-251849@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 05:41:37 +0800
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

Hi Dmitry,

On Sat, 2026-12-05 at 19:08 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] HID: haptic: input_ff_create() clobbers dev->event and breaks
>   EV_LED output
> - [Medium] HID: mt_input_mapping() drops HID_HP_SIMPLECONTROLLER manual
>   trigger report
> - [Medium] HID: haptic: hid_haptic_check_prerequisites() misses
>   hid-multitouch stylus
> --
>=20
> commit d155e51e55b92ebbcc18762778f9eccc7eddda48
> Author: Rong Zhang <i@rong.moe>
>=20
> HID: haptic: Decouple from hid-multitouch and support other devices
>=20
> This commit decouples hid-haptic from hid-multitouch by adding fallback
> input device selection based on whether the Simple Haptic Controller is a
> Collection Application or a Collection Logical, and logs an info message
> when the haptic force-feedback device is connected.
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
>=20
> [ ... ]
>=20
> > +=09if (haptic->manual_trigger_report->application =3D=3D HID_HP_SIMPLE=
CONTROLLER ||
> > +=09    hdev->quirks & HID_QUIRK_MULTI_INPUT) {
> > +=09=09if (list_is_first(&hi->list, &hdev->inputs))
> > +=09=09=09return 0;
>=20
> [Severity: Medium]
> Can a standalone HID_HP_SIMPLECONTROLLER collection on a hid-multitouch
> device reach this check if its mt_class does not set export_all_inputs?
>=20
> In hidinput_configure_usage(), device->driver->input_mapping() runs
> before HID_UP_HAPTIC is dispatched to hid_haptic_input_mapping() and
> ignores the usage on a negative return.  When export_all_inputs is false
> (e.g. MT_CLS_DEFAULT), mt_input_mapping() rejects HID_HP_SIMPLECONTROLLER=
.
>=20
> As a result, haptic->manual_trigger_report remains NULL and
> hid_haptic_check_prerequisites() fails with -ENOENT, leaving haptic
> force-feedback uninitialized on those devices.

Ack.

>=20
> > +=09} else {
> > +=09=09list_for_each_entry(report, &hi->reports, hidinput_list) {
> > +=09=09=09if (report =3D=3D haptic->manual_trigger_report)
> > +=09=09=09=09return 0;
> > +=09=09}
> > +=09}
>=20
> [Severity: Medium]
> Does requiring exact pointer equality against haptic->manual_trigger_repo=
rt
> miss the stylus hid_input on composite Windows 8 touchscreen and haptic p=
en
> devices bound to hid-multitouch?
>=20
> In hidinput_connect(), input reports are mapped before output reports.
> For a HID_DG_PEN application containing a HID_DG_STYLUS physical
> collection, mt_input_mapping() overwrites hi->application to HID_DG_STYLU=
S
> while leaving report->application as HID_DG_PEN.
>=20
> When manual_trigger_report is mapped next under HID_QUIRK_INPUT_PER_APP,
> hidinput_match_application() compares hidinput->application
> (HID_DG_STYLUS) against report->application (HID_DG_PEN) and puts
> manual_trigger_report on a separate hid_input.
>=20
> That separate hid_input is either discarded by hidinput_cleanup_hidinput(=
)
> (dropping haptic force-feedback) or populated with only BTN_STYLUS by
> mt_input_configured() (attaching FF_HAPTIC to a separate input device).
>=20
> Matching report->application against
> haptic->manual_trigger_report->application,=C2=A0
>=20

I've said again and again: such haptic stylus does not exist.

That being said, I will take this approach because it eliminates the need
of iterating hi->reports.

> or avoiding the mismatch in
> hid-multitouch, would attach force-feedback to the stylus.
>=20
> [ ... ]
>=20
> > @@ -586,17 +623,22 @@ static int hid_haptic_check_prerequisites(struct =
hid_device *hdev,
> >  static int __hid_haptic_input_configured(struct hid_device *hdev,
> >  =09=09=09=09=09 struct hid_haptic_device *haptic, struct hid_input *hi=
)
> >  {
> > +=09bool driver_integration;
> >  =09int ret;
> > =20
> >  =09ret =3D hid_haptic_check_prerequisites(hdev, haptic, hi);
> >  =09if (ret)
> >  =09=09return ret;
> > =20
> > +=09driver_integration =3D haptic->input_dev =3D=3D hi->input;
> > +
> >  =09ret =3D hid_haptic_init(hdev, haptic, hi->input);
>=20
> [Severity: Medium]
> Will hid_haptic_init() break EV_LED output now that hid-haptic can attach
> to generic HID input devices such as composite keyboard and haptic device=
s?
>=20
> hidinput_allocate() sets dev->event =3D hidinput_input_event, which handl=
es
> both EV_LED output and EV_FF (by delegating to input_ff_event()).
> However, hid_haptic_init() calls input_ff_create(), which unconditionally
> overwrites dev->event with input_ff_event().
>=20
> Because input_ff_event() returns 0 for non-EV_FF events, all EV_LED outpu=
t
> such as Caps Lock or indicator LEDs is silently dropped on the attached
> input device.  Restoring dev->event after input_ff_create() would keep
> EV_LED working.

@Dmitry, what do you think about this?

While backing up dev->event and restring it after input_ff_create() will
fix this, I believe the correct semantics should be:

input_ff_create() {
=09...
=09if (!dev->flush)
=09=09dev->flush =3D input_ff_flush;
=09if (!dev->event)
=09=09dev->event =3D input_ff_event;
=09...
}

If you ack on this I will add a patch to the series with the change,
otherwise I will restore dev->event in hid-haptic.

Thanks,
Rong
