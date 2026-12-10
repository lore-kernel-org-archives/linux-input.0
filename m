Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796930976;
	b=nRLtUwWYujzD3DC73DSgnCp235Zc0fApajs8lHy2ZIHfe2Hu+eSxpIfIPA7Cz/OdZkX6
	 GBIcKnQQMH20FVyi4OQlNmAe36XdWoVk9TQM//kF9L+ET5Sk+IQ3Qd0wRWKr8ncM+FeUH
	 KC9fhHmu+DXeyK1/bjJHdxMzZLusVR1acJX/Na/MU2ztW7Y89Vw5z7XiTYXxQVTK6wjBj
	 vBLjKePpFNhVznfqpXjupj/0EHci+9Th2K+ev53PM6vFvqINC97AGultvlkjLTVDVS7lM
	 ebisX1V/dTbjUM7y9FSKUJ9AdSpOhJ2HB9Xy3bXBb/CfuQSkGBh04VQf2D6XDqkMiog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930976;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=xTptxPRV2CBxxeuexpSLr4GUTUB56UnwBQAlzCrVUaU=;
	b=p5oNQgVPy4ZDFwQozz9yxX1dYv6ApMnYNSl81Sa/VCZlXeziJ2YVN1s56Vh5V5Wglox5
	 RaTczPubboyTCYeDrjwFsJW/JsPuFB1hBYdmfPobITJIyVp0tMKmJ6wCyv7+hPO9qEDPK
	 jsnAYVLechbOL6Vlvp19hp6F96RVYXiZ6gBuJXIFRB/UWXiZh9aF7oo1/ne5yPYnugfP7
	 9g+/LUtWWtV3AGuQzpleW3Hr98kGKQUlMzNDteFFfJHXw82n+xEBTfPlRNNAqyYfZ1KsS
	 rOc9hyxKqVkcaXPXUqvbuAbN3cV6hmo1th0vDrQlyMISfIVlyeMQvboVfiSo/hDJ/7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=dejwJ2Cn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
Received: from sender6-op-o14.zoho.com (sender6-op-o14.zoho.com [165.173.180.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C1B606A31D
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 19:29:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2C1B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=dejwJ2Cn
ARC-Seal: i=1; a=rsa-sha256; t=1796930968; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=d8wGuywFyc+/zaaljYMRpGcfzmYbbHvkqLedf21KOLX/C4kbkFytyBhthU75awwk4CqNtozrVSd45qtwJIdPCreVRst0xANPQovBvgLaz0XKtXGbptP/DX4njMCy3BfoYCGNhgX8S3gdJosvTNo/lXV0+9tbzKiR2gHZ8L8BEIc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796930968; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=xTptxPRV2CBxxeuexpSLr4GUTUB56UnwBQAlzCrVUaU=; 
	b=MQV5ixYkn6oYJQsNinO+GL/41q8OA9comt0tRIPiWDPo+o/gAp6SIwLICCJbWh4GQejmpw9dsgFH+fsjniA7go15cL1Ck4ic7ax2x+P1WyDYl+O5yEcs9k91aXVOdvfeC28xCzbSNcLIyAVRJzPIfJA0IdIVtP64tntKXykmKl4=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=dejwJ2Cn7Fn9if+8BfaTthCx/QutoZbBBS+d15Nyk1IyWCVZWQYG+/8xb470pGoxtBvJkEj6vKc8EGXG+MMtn7pzwvRvO1v4hWqsgGvHliU8dDmDzKVqHn4aYMXcX/tZpJMjF8F9+Ir6by2uVlXNeVIyE9/gZWxQKUo+Dszaayw7vqMMNVCYIx3RWjJtbg56snrBU2OI9C5jgP3tAFifSgWhVJaLTM1Hco+gfJW/I8B07ISD9cPCAfqMwz16qrDCls22I92ZFZ2o7fNkElwWiqezpSySThw79BIS7Gkl4pN9VogoaQQeI/d8h5tNwiK3l6VM0dLBGfbJ1ZXN4ZVJ8A==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=xTptxPRV2CBxxeuexpSLr4GUTUB56UnwBQAlzCrVUaU=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179693096701644.09947518076558;
	Thu, 10 Dec 2026 11:29:27 -0800 (PST)
Message-ID: <67d8f436a393757c594ffebd82f9cfbc33ebbb60.camel@rong.moe>
Subject: Re: [PATCH v8 07/15] HID: haptic: Convert to a loadable plugin
 module
From: Rong Zhang <i@rong.moe>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires
 <bentiss@kernel.org>,  Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, sashiko-reviews@lists.linux.dev
In-Reply-To: <sashiko-outbox-261888@kernel.org>
References: <20261211-hid-haptic-kmod-v8-0-5cdd4ade6c42@rong.moe>
	 <20261211-hid-haptic-kmod-v8-7-5cdd4ade6c42@rong.moe>
	 <sashiko-outbox-261888@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Fri, 11 Dec 2026 03:24:23 +0800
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

Hi Jiri, Benjamin, Dmitry,=20

On Thu, 2026-12-10 at 19:04 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] HID: hid_device_io_start() in report_features() runs
>   raw_event() during probe
> - [Medium] HID: input: report_features() ignores HID_CONNECT_FF for
>   hid-haptic
> --
>=20
> commit 54e879af13d80b7f17a19801b47bf8f2b9da032c
> Author: Rong Zhang <i@rong.moe>
>=20
> HID: haptic: Convert to a loadable plugin module
>=20
> This commit converts hid-haptic into a loadable hid-plugin module and mov=
es
> its feature mapping, input mapping, and FF registration hooks from
> hid-multitouch into hid-input.
>=20
> Link: https://lore.kernel.org/linux-input/auypydfkhx2eg7vp764way4batdilzc=
35inqda3exwzs3tk3ff@oagat6g46zto/
>=20
> [ ... ]
>=20
> > diff --git a/drivers/hid/hid-input.c b/drivers/hid/hid-input.c
> > index 80cdd2f2beffe..5c7a69b7f2fab 100644
> > --- a/drivers/hid/hid-input.c
> > +++ b/drivers/hid/hid-input.c
>=20
> [ ... ]
>=20
> > @@ -2054,6 +2066,8 @@ static void report_features(struct hid_device *hi=
d)
> >  =09=09=09=09=09hidinput_setup_battery(hid, HID_FEATURE_REPORT,
> >  =09=09=09=09=09=09=09       rep->field[i], false);
> > =20
> > +=09=09=09=09hid_haptic_feature_mapping(hid, rep->field[i], usage);
> > +
> >  =09=09=09=09if (drv->feature_mapping)
> >  =09=09=09=09=09drv->feature_mapping(hid, rep->field[i], usage);
> >  =09=09=09}
>=20
> [Severity: High]
> Can calling hid_haptic_feature_mapping() here invoke a driver's raw_event=
()
> callback while it is still inside hid_hw_start()?
>=20
> report_features() runs during hidinput_connect() -> hid_connect() ->
> hid_hw_start() for every HID driver that connects to hid-input, before
> input_mapping(), input_configured(), and any post-hid_hw_start() probe
> setup.  When a device advertises a feature report with HID_HP_AUTOTRIGGER=
,
> __hid_haptic_feature_mapping() calls hid_device_io_start(), which release=
s
> hdev->driver_input_lock, and then issues HID_REQ_GET_REPORT via
> hid_hw_request().
>=20
> That lets both concurrent incoming reports and the GET_REPORT reply enter
> hdrv->raw_event() prematurely, violating the HID probe contract.  In driv=
ers
> that rely on that contract, such as hid-elan where drvdata->input is NULL
> until elan_input_configured(), elan_raw_event() -> elan_usb_report_input(=
)
> will hit a NULL pointer dereference.
>=20
> Fetching the feature report with hid_hw_raw_request() and
> hid_report_raw_event() (matching mt_get_feature() in hid-multitouch.c)
> instead of hid_device_io_start() would avoid releasing driver_input_lock.

Personally I am OK with reintroducing
https://lore.kernel.org/all/20211221191743.1893185-6-acz@semihalf.com/

However, it seems more like a hack against hid_device_io_{start,stop}()
as per
https://lore.kernel.org/all/CAO-hwJLtqNTqiWVeER0ZvtpVw7g86OobZ-T90Uww9HBc-7=
7TXg@mail.gmail.com/

Folks, any thoughts?

>=20
> [ ... ]
>=20
> > @@ -2409,21 +2424,44 @@ int hidinput_connect(struct hid_device *hid, un=
signed int connect_mask)
> > =20
> >  =09hidinput_change_resolution_multipliers(hid);
> > =20
> > +=09/*
> > +=09 * If the driver manages haptic, honor its choice and do not regist=
er
> > +=09 * any FF device ourselves.
> > +=09 */
> > +=09driver_ff =3D hid_haptic_connected_to_input(hid, NULL) ||
> > +=09=09    !(connect_mask & HID_CONNECT_FF);
> > +=09haptic_ff =3D !driver_ff && hid_haptic_input_configured(hid, NULL) =
> 0;
> > +
> >  =09list_for_each_entry_safe(hidinput, next, &hid->inputs, list) {
> > +=09=09bool first =3D list_is_first(&hidinput->list, &hid->inputs);
> > +
> >  =09=09if (drv->input_configured &&
> >  =09=09    drv->input_configured(hid, hidinput))
> >  =09=09=09goto out_unwind;
> > =20
> > +=09=09if (!driver_ff) {
> > +=09=09=09driver_ff =3D hid_has_ff_input(hid);
> > +=09=09=09if (driver_ff && haptic_ff) {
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
> > +=09=09=09haptic_ff =3D hid_haptic_input_configured(hid, hidinput) > 0;
> > +=09=09}
>=20
> [Severity: Medium]
> Does checking HID_CONNECT_FF only after report_features() still trigger
> hid-haptic loading, reprobing, and GET_REPORT I/O for drivers that opt ou=
t
> of core FF?
>=20
> report_features() calls hid_haptic_feature_mapping() unconditionally.  If=
 a
> device bound to a driver that clears HID_CONNECT_FF (such as hid-lg) has =
a
> HID_UP_HAPTIC feature report and CONFIG_HID_HAPTIC=3Dm is not yet loaded,
> __hid_plugin_connect() requests hid-haptic and stores ERR_PTR(-EAGAIN) in
> hdev->plugins[HID_PLUGIN_HAPTIC].  Because hidinput_connect() never calls
> hid_haptic_disconnect(), __hid_plugin_prune() leaves ERR_PTR(-EAGAIN) in
> place and hid_plugin_reprobe_worker() triggers a spurious device_reprobe(=
)
> once hid-haptic registers.  The same spurious reprobe happens when
> HID_CONNECT_FF is set and driver FF or hid->ff_init() takes precedence.
>=20
> When hid-haptic is already loaded or built in, __hid_haptic_feature_mappi=
ng()
> also issues unsolicited HID_REQ_GET_REPORT transfers during probe and
> hid_haptic_input_mapping() suppresses HID_HP_MANUALTRIGGER, even though
> haptic FF will not be registered.
>=20
> Checking connect_mask & HID_CONNECT_FF before calling
> hid_haptic_feature_mapping() in report_features(), and calling
> hid_haptic_disconnect() when driver FF or PIDFF wins, would avoid both.

Makes sense.

Thanks,
Rong
