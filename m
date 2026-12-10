Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796931107;
	b=DNxzf042DCo7N+JG4umwnsCQxyKyLx8sfjKAl1UjFuY+GYmKLJ5ul+kZSFPzBDXR880T
	 hKyWhRTOI+Re8F1YQKqSExQ9Zlr7+K7xHQPox+Vdb89vwMqZyKy8aWJ7rF6Oi8hasmI8t
	 +LZ91Mk0GNN54/7qzm//JW9bybRpdpL7MNB66HJC4x8kUWTrSaQPJcExcVciF9PeGgOse
	 EUavG7/QWpDOTkxx7HTSbqnDiqQft3qIUDx5zs5JDbg9DAgNQb25ASVIvG4l69U7bX0aO
	 CGALUO+DYFdMDA69y0s0eadT3wdhV0+llzbNjHnaQE0UkizDwKyV/WiNv4lJkdqUcsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931107;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=EWfmqcBoDMkg/oupF+yx4luX0UlMQ/OsL83y1RP7gzY=;
	b=MufurxZoc+c3oyALSgTk34E+QMx9Rx4JqA7smaCq14yWQftyaZ6KYlQPK2K0KYMyOuAZ
	 Kekheza4JYDXhNJhi9txqACgYFTh9qbouBmaxKlhE60iLYdBkIUHaZ7gilgRRS/VkmxZv
	 gylOv8U1BgnzAL9xmixySuv+ev1Ujss5ALRL2NekOSFXO8LA9Fde7zFnaYlFp1QzTWcef
	 YqD+pOOdu3s6O1s+EHzcfgTMNKig0/QlvmTH6PHIx2KwjvPix9zv4/gMbPY0bHi288Uvt
	 njEZbxrA1VJ8GNx1ZVKoT6fawMT058aevoI9qFqlLrM8lLbIPlwgzwECF0+Y8oCQPVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=IYvcCWTO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
Received: from sender5-op-o14.zoho.com (sender5-op-o14.zoho.com [165.173.182.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 878EB606A31A
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 19:31:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 878EB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=IYvcCWTO
ARC-Seal: i=1; a=rsa-sha256; t=1796931099; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=B0WeaiOf0v9Lth09epi/IsCMpd0KuJQbengDhWv0PJhFc+Eu87MIyfI/QpTRs1GR1hvyTacTa0LHoxT25+1y/KKwGUK2k/Aid0pus0dbgCspuaXnTAklvtiBcUzdc/2xIRdPGcSwovbSWs6ebcxgp4l5UzIU2bWSUAJViJUtCMo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796931099; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=EWfmqcBoDMkg/oupF+yx4luX0UlMQ/OsL83y1RP7gzY=; 
	b=hEZXCDpXD6uUSPV0atzH03ijzj1fas3tB3KI8HS3LpU9ZgaYkX+zw8ZzrB4DZGF+qt2FJ28AphNgXVsJF+InDJ6PEt4uVbRi3WTbofMShd7Q1MyP1W/p4bUDPUqvmk3GyNbfO1/DY8DmyaRL1JPocOh67W3cKzhA/e25+g7aqmI=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=IYvcCWTOCZ+oGycyg+dPJLIspTGpnJs7qQ7OPsEExAxXcQwSyXVmiSpEe6oHyUtcjnxH639aFazJU/yB7+rVkEK28fHbliLAFxOfk+XNHgaENqSMpRX4TLJiDPJNL5W/4WT+qmS0U/uP9Ds4dWjrJUMUvFRyQmhZBvjOGpxkJIP7N1hYsleT+XVUU1kQEkto9yejx+pmNavOn/uDeWTMB/WKTqqjYA51othnR16jBCpTASsAqQCfRaXaG8YHn4NsI6Gr0ckIdESKO8B4jkgXShvea4lFuyAr0kkx1nQF07hcgvljP7XLsrEJwYsPt830DhwjQaJ6idVtxjSNyqpu5w==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=EWfmqcBoDMkg/oupF+yx4luX0UlMQ/OsL83y1RP7gzY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179693109626395.83322242988288;
	Thu, 10 Dec 2026 11:31:36 -0800 (PST)
Message-ID: <f354a53f8557dee82f70e99fe715c66205598a4d.camel@rong.moe>
Subject: Re: [PATCH v8 10/15] HID: haptic: Handle list reports separately
 and make auto trigger optional
From: Rong Zhang <i@rong.moe>
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <sashiko-outbox-261885@kernel.org>
References: <20261211-hid-haptic-kmod-v8-0-5cdd4ade6c42@rong.moe>
	 <20261211-hid-haptic-kmod-v8-10-5cdd4ade6c42@rong.moe>
	 <sashiko-outbox-261885@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Fri, 11 Dec 2026 03:25:49 +0800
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

On Thu, 2026-12-10 at 19:02 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] HID: haptic: __hid_haptic_feature_mapping() reads unfetched
>   vendor ID/page
> --
>=20
> commit 684939bf9bdda0ae7e9cc1592f6a139463a3fc2d
> Author: Rong Zhang <i@rong.moe>
>=20
> HID: haptic: Handle list reports separately and make auto trigger optiona=
l
>=20
> This commit tracks the Waveform List and Duration List feature reports
> independently from the Auto Trigger report so Auto Trigger becomes
> optional, and moves Waveform Vendor ID and Vendor Page parsing into
> __hid_haptic_feature_mapping().
>=20
> Link: https://learn.microsoft.com/en-us/windows-hardware/design/component=
-guidelines/input-haptics-implementation-guide
> Link: https://usb.org/sites/default/files/hutrr63b_-_haptics_page_redline=
_0.pdf
>=20
> > diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
> > index 885c4e690baaa..45034a38a6c5f 100644
> > --- a/drivers/hid/hid-haptic.c
> > +++ b/drivers/hid/hid-haptic.c
> > @@ -15,38 +15,72 @@
> > =20
> >  #include "hid-haptic.h"
> > =20
> > +static bool hid_haptic_report_seen(struct hid_haptic_device *haptic, s=
truct hid_report *report)
> > +{
> > +=09/*
> > +=09 * The collections/usages may share a report, so fetch each unique
> > +=09 * report only once.
> > +=09 */
> > +=09return report =3D=3D haptic->waveform_list_report ||
> > +=09       report =3D=3D haptic->duration_list_report ||
> > +=09       report =3D=3D haptic->auto_trigger_report;
> > +}
> > +
> > +static void hid_haptic_get_report(struct hid_device *hdev, struct hid_=
haptic_device *haptic,
> > +=09=09=09=09  struct hid_report *report)
> > +{
> > +=09if (hid_haptic_report_seen(haptic, report))
> > +=09=09return;
> > +
> > +=09hid_device_io_start(hdev);
> > +=09hid_hw_request(hdev, report, HID_REQ_GET_REPORT);
> > +=09hid_hw_wait(hdev);
> > +=09hid_device_io_stop(hdev);
> > +}
> > +
> >  static void __hid_haptic_feature_mapping(struct hid_device *hdev, stru=
ct hid_haptic_device *haptic,
> >  =09=09=09=09=09 struct hid_field *field, struct hid_usage *usage)
> >  {
> >  =09u16 usage_hid;
> > =20
> > -=09if (usage->hid =3D=3D HID_HP_AUTOTRIGGER) {
> > +=09switch (usage->hid) {
> > +=09case HID_HP_AUTOTRIGGER:
> >  =09=09if (usage->usage_index >=3D field->report_count) {
> >  =09=09=09hid_err(hdev, "HID_HP_AUTOTRIGGER out of range\n");
> >  =09=09=09return;
> >  =09=09}
> > =20
> > -=09=09hid_device_io_start(hdev);
> > -=09=09hid_hw_request(hdev, field->report, HID_REQ_GET_REPORT);
> > -=09=09hid_hw_wait(hdev);
> > -=09=09hid_device_io_stop(hdev);
> > -=09=09haptic->default_auto_trigger =3D
> > -=09=09=09field->value[usage->usage_index];
> > +=09=09hid_haptic_get_report(hdev, haptic, field->report);
> >  =09=09haptic->auto_trigger_report =3D field->report;
> > -=09} else if ((usage->hid & HID_USAGE_PAGE) =3D=3D HID_UP_ORDINAL) {
> > +=09=09haptic->default_auto_trigger =3D field->value[usage->usage_index=
];
> > +=09=09break;
> > +=09case HID_HP_WAVEFORMVENDORID:
> > +=09=09haptic->vendor_id =3D field->value[usage->usage_index];
> > +=09=09break;
> > +=09case HID_HP_WAVEFORMVENDORPAGE:
> > +=09=09haptic->vendor_page =3D field->value[usage->usage_index];
> > +=09=09break;
>=20
> [Severity: Medium]
> Can haptic->vendor_id and haptic->vendor_page be read before field->repor=
t
> has been fetched?
>=20
> report_features() walks usages in descriptor order before any
> HID_REQ_GET_REPORT runs, so if HID_HP_WAVEFORMVENDORID or
> HID_HP_WAVEFORMVENDORPAGE precedes the other haptic usages in a shared
> report, field->value[] is still 0.
>=20
> hid_haptic_upload_effect() then rejects valid vendor-range waveforms with
> -EINVAL.  If these cases call hid_haptic_get_report(),
> hid_haptic_report_seen() will also need to track the report to avoid
> redundant transfers when usages share a report.

Whoops, bad code movement. Will fix it.

Thanks,
Rong
