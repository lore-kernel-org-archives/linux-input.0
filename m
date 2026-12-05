Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796500831;
	b=PGWt0yjW0qCigyK8SvmdJb8FOHHgzCAcXOHQd99jucEzE8HdGN83CjvXzXCyMatocQoh
	 r1t0N8eB40yty5dhWaTOl6JGETw2foCkaNPAtvnotERl/rFy7qWzlcFhujuhWIELrOn31
	 BQejEtCA1WPUfR5iT5vp66xHBfaePACuLeMnBT2tNxL53MkNTObrRWDJ4nRn7JQUT1NVO
	 iCY5z+jxzIsgOG4HgJAnoHFK8R3p2Z/iW4ibGSOncJ+WDS4ds62LLICfkv9dRTekSJs4v
	 MWO2r+UFzIrvTPOHMpgEUhnbA2FXFzAysvcBaw2dhtYDSeKNyel2bJv+JMkQC2gOlVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796500831;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=6W0vgWVVpGsCnZyEUt+r+sCiOUf7sqGj0/hNzYp59Y8=;
	b=b0yvx/QqgNw2Xe5dWfBN67y88e3apc+HsqQFr0dqksOUdvzXXT4/vIlxzWLqowr1JUMT
	 84lzcLiNshL0DVy+yItpvqSrGNN5BJwYDSqEoQT3430xx2tt0gZzd4RK3wqiEDYsM95yx
	 CPmIH2Rq1q/CqjWojTZrR4AWtZ9KwxLUk9khf1dt0O/5IiKltcA7rR1xXWJ84q2vcrM62
	 1o8LCWZTHV+A+1+qiZovspDFX+0fYJwJO/86ZKUSRG8Y+Y9WdchnBLNvAshFQn0LH8vTt
	 dVroyaiajn2Wb6hv2DpSF6VQjfyfoyXMRvMMxT+006O5RRtSFZDmnWR3IDiAMkotMHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=npimTEAS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
Received: from sender6-pp-f112.zoho.com (sender6-pp-f112.zoho.com [165.173.180.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07B2A606A322
	for <linux-input@vger.kernel.org>; Sat,  5 Dec 2026 20:00:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07B2A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=npimTEAS
ARC-Seal: i=1; a=rsa-sha256; t=1796500826; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=dFpe6B/OzIPYiEGdOS+Ib8LvU5hkvWCYymDSW24OICW55jUfh8queZkC2JyaPxEjcNj0yJLiVQnFG2lgldluuQUtgkPrnEmKoz2Ovj8axToevc5Y+Z+AgT+43bucMdmtP7Mj7lkc573yxj8e8uEtg6Gg2koiGKirJk1sB+Vknus=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796500826; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=6W0vgWVVpGsCnZyEUt+r+sCiOUf7sqGj0/hNzYp59Y8=; 
	b=ginuD6xEoe0OHuem703Ttgs3u9XShjkHU9b9uwSI0sPmM9/RwafSFKtu2y/JXeD7sMXzsoMaGjapy00Hh7j5t6R3prdWrIDLTkB7mUGPuFAKumo+xIomnF8bc1Q07RxxiEGxQJspdi81XwQ28DMnNh4YQy6cO1TOuUO6wox/GFo=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=npimTEAStNjEKS5sEMLHLZjS2Qu55q2xqr/DwpRRlonEVxgjUhk18ghFjYv4yPvnjW91gc6Xrq1Xjoqee9yfaKH/xr7v803e1ANCcOO+QV1pAi1p4FNHCwWj184rDr/PpnDUXSQ+lwdVVeYulIJbrL6RWKDnAU+cnjvPpuM0Fb5/LglWSR1QYwc3qGCZyO2xo3mH1CdhtbcrIK5Hc+G018phVDxyx+iHs3QOSZT+ae7Lbt+SuWWwNIdUqLrNBN2frc6NVGMzNpfMd/7rKGtiHkaOzSSjZSmkF5FPvuSOuWDC599ezNjyKROBhZ2YLPj+0HDMAdj1Cg8gi28AFMKw+w==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=6W0vgWVVpGsCnZyEUt+r+sCiOUf7sqGj0/hNzYp59Y8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796500823539144.68569239798114;
	Sat, 5 Dec 2026 12:00:23 -0800 (PST)
Message-ID: <a49a1fb7db0c03bf3e4991b3d56b115c5ecb1db1.camel@rong.moe>
Subject: Re: [PATCH v7 04/13] HID: haptic: Postpone GET_REPORT to init
From: Rong Zhang <i@rong.moe>
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <sashiko-outbox-251838@kernel.org>
References: <20261206-hid-haptic-kmod-v7-0-3eea47035836@rong.moe>
	 <20261206-hid-haptic-kmod-v7-4-3eea47035836@rong.moe>
	 <sashiko-outbox-251838@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 03:55:18 +0800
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

On Sat, 2026-12-05 at 19:02 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] HID: haptic: GET_REPORT response dropped in
>   hid_haptic_get_reports()
> --
>=20
> commit e9a0e0a74b863b6170a9e69a6a306d7df96ed6bd
> Author: Rong Zhang <i@rong.moe>
>=20
> HID: haptic: Postpone GET_REPORT to init
>=20
> This commit moves the GET_REPORT request for the haptic auto-trigger feat=
ure
> report from hid_haptic_feature_mapping() to hid_haptic_init() via a new
> hid_haptic_get_reports() helper, and parses default_auto_trigger in
> parse_auto_trigger_field().
>=20
> > diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
> > index c396a817ec6e5..43e9aa60fca9d 100644
> > --- a/drivers/hid/hid-haptic.c
> > +++ b/drivers/hid/hid-haptic.c
>=20
> [ ... ]
>=20
> > @@ -402,6 +398,16 @@ static void hid_haptic_destroy(struct ff_device *f=
f)
> >  =09haptic->hid_usage_map =3D NULL;
> >  }
> > =20
> > +static void hid_haptic_get_reports(struct hid_device *hdev, struct hid=
_haptic_device *haptic)
> > +{
> > +=09hid_device_io_start(hdev);
> > +
> > +=09hid_hw_request(hdev, haptic->auto_trigger_report, HID_REQ_GET_REPOR=
T);
> > +
> > +=09hid_hw_wait(hdev);
> > +=09hid_device_io_stop(hdev);
> > +}
> > +
> >  int hid_haptic_init(struct hid_device *hdev,
> >  =09=09    struct hid_haptic_device *haptic,
> >  =09=09    struct input_dev *dev)
> > @@ -438,6 +444,9 @@ int hid_haptic_init(struct hid_device *hdev,
> >  =09=09HID_HP_WAVEFORMSTOP & HID_USAGE;
> > =20
> >  =09mutex_init(&haptic->auto_trigger_mutex);
> > +
> > +=09hid_haptic_get_reports(hdev, haptic);
> > +
> >  =09for (r =3D 0; r < haptic->auto_trigger_report->maxfield; r++)
> >  =09=09parse_auto_trigger_field(haptic, haptic->auto_trigger_report->fi=
eld[r]);
>=20
> [Severity: Medium]
> Can the GET_REPORT response for auto_trigger_report be silently dropped h=
ere?
>=20
> Previously this ran in report_features() before any hid_input was registe=
red.
> Now hid_haptic_init() runs from drv->input_configured() inside the
> hidinput_connect() loop, which calls input_register_device() for each
> hid_input as it iterates.
>=20
> On a composite device where an earlier hid_input is registered first,
> userspace can open it and call hid_hw_open(), enabling hardware input rep=
orts
> before hid_haptic_get_reports() runs:
>=20
> CPU0 (hidinput_connect)           CPU1 (input IRQ)
> hid_haptic_get_reports()
>   hid_device_io_start(hdev)
>     up(&hdev->driver_input_lock)
>                                   __hid_input_report()
>                                     down_trylock(&driver_input_lock)
>   hid_hw_request(..., GET_REPORT)
>     __hid_request()
>       hid_input_report()
>         down_trylock() -> -EBUSY  <-- response silently dropped
>=20
> Both __hid_request() and hid_ctrl() ignore the -EBUSY return from
> hid_input_report(), so parse_auto_trigger_field() reads zeroed field->val=
ue[]
> entries.  That leaves default_auto_trigger, hid_usage_map[], and
> duration_map[] unpopulated, breaking mode switching and waveform uploads.
>=20
> Fetching the report synchronously with hid_hw_raw_request() and feeding i=
t to
> hid_report_raw_event() while keeping driver_input_lock held (as
> mt_get_feature() does) avoids releasing the lock and prevents this race.

I believe replicating what mt_get_feature() does is more like a hack
against hid_device_io_{start,stop}(). I will see if I can figure out a
better approach in the next revision.

Thanks,
Rong
