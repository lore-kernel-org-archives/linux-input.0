Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796504608;
	b=02xfxTtG4ACCkwVgrr2QN0cl29E3VbEhN0gfHecpo0J1F0NOIlbr8K01L3k5I/4Emi3F
	 gkY7XeiVAIcvrqF+wGwUWYoc9/LVfIXo5WND+lEIlEK6IP7zaVPnS03bz0LZbTh1wrrki
	 W/wl7P+6oUsgq5abc18LOPvMe/ODqMuY1ptdeQSOCVjgGupO0YnSGhSTFvspA1n7l+VnJ
	 1y8d0krNmsbCxqe1os7Lk6ArIWtNOqDenHtuui8VzzbYiOmM3kHLE5uAxYaIiYXFxQrbq
	 hc4nyFwZnkF1Q81fwrwBW/311YfC2M5PMtKdr8Hnql/TAlqIrEMwNqxWuRqmDoH5TVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796504608;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=PN9GDQsOzQF/plseiTxdTg8kH9wbaqCkg1nbbwHJrGo=;
	b=lsC2NhkxAHDZcHmlVGeMCbQ2uIkWcUmWKkagYV4kZJF92tGzvM2z89bxTWEnGnU4psUL
	 7tlLBHA9q8KlptiQDVaQBsI5rHIUIsvuxpty0/IA9Hjhok1eqFTXNQVM+XbzPvgyKLnFS
	 9gnXc47iFIwQbhMcBfbeiInwv/ANLKp6/dXjQXud30VsTG5/9yMtdgTLbBlgpRuJTVPcZ
	 BywRbR+lG+iwJSO2UzqHXPwbEKviMaRzImcHfY5KeXT1lutO409Dw7u47zYEBvM7o/024
	 Ly7MvNOjYp+g6BtqpYl98Q5QeLxQuSynLx5mxCzJM7s3fMN2GewtXEB5hu4MfocjVSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=FSMwoQ4l;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
Received: from sender6-pp-f112.zoho.com (sender6-pp-f112.zoho.com [165.173.180.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18AC3606A31F
	for <linux-input@vger.kernel.org>; Sat,  5 Dec 2026 21:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18AC3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=FSMwoQ4l
ARC-Seal: i=1; a=rsa-sha256; t=1796504602; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=GGmOYzvQTwAaXOfhQ+v9fxdyVNtI7bMF6pIXzVkTXSPnByZAMmT+ZlqV2u5z3wmktqx6lBJqt6AwV1TaO0Pp2K0m9IQNjrcnL8A7ADYi0nv4WMCn681aNS2M19ZojK1pP7wbXIwd4qh5GLltI/pkfPU8ws/JK8Mpd+smMrZiLPU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796504602; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=PN9GDQsOzQF/plseiTxdTg8kH9wbaqCkg1nbbwHJrGo=; 
	b=L/EDikHs798Z2FFMaDTx3BoME1TNzKixM0eNiWgJRXpDlF8nNPuiTD5FvdwiLtpklUGoFa5tQ1AW8vZ4fjWKiXfm6EMenIMoxJy2kU7DMSj0WgzshERCuOY0u5ErvDRrMMeTpVFE/iurQeC/ZOkxYzH7MrzxOkYwNqJ5u0VOePU=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=FSMwoQ4lxoTKbSWtdByIawYo3Hw+nc/O+JZrU0dAzBDKCYY+IVVyiz/RuXEYyZtSra5eLK2IWTkSALKnep6jRbih6iEq8CHWBHviOrnVP2L0licWhYPyLRsif7a9qDQLdilNDtEzIl+cQ+2GLwGxPe820XB2XJTtQPlsUieB2XFGxWTOlPurcJDWlkuRlJNhF2ZUCHskihVs/WqM+6mHb5b52E5lVMw9p+5P+vmGeqRqtKc3zgFDb1/rUSalmcXresDJ5LSDgnSIspmrVgIazovqgFMNiTlQAKsKGH+F8+5tfgmXpYRk2/20gzI0UDyxYdgBy4sxw7fYtL76jsxSXw==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=PN9GDQsOzQF/plseiTxdTg8kH9wbaqCkg1nbbwHJrGo=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796504600177589.1163291308029;
	Sat, 5 Dec 2026 13:03:20 -0800 (PST)
Message-ID: <3467776bf2f101de2ec3b246c110d1e83782d8db.camel@rong.moe>
Subject: Re: [PATCH v7 06/13] HID: haptic: Convert to a loadable plugin
 module
From: Rong Zhang <i@rong.moe>
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <sashiko-outbox-251851@kernel.org>
References: <20261206-hid-haptic-kmod-v7-0-3eea47035836@rong.moe>
	 <20261206-hid-haptic-kmod-v7-6-3eea47035836@rong.moe>
	 <sashiko-outbox-251851@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 04:58:16 +0800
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

On Sat, 2026-12-05 at 19:11 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] HID: hidinput_connect() misses driver EV_FF registered on
>   non-first input
> - [Medium] HID: haptic: deferred input_ff_destroy() races with
>   hid_plugin_cleanup()
> - [Low] HID: hidinput_connect() checks >=3D 0 instead of > 0 on haptic
>   setup
> - [Low] hid: undocumented struct hid_device plugins type fixup belongs
>   in prior commit
> --
>=20
> commit 12dbd9791931128158828d6e3e2e142a60955399
> Author: Rong Zhang <i@rong.moe>
>=20
> HID: haptic: Convert to a loadable plugin module
>=20
> This commit converts hid-haptic into a loadable hid-plugin module and
> moves its feature mapping, input mapping, and FF registration hooks into
> hid-input.
>=20
> Link: https://lore.kernel.org/linux-input/auypydfkhx2eg7vp764way4batdilzc=
35inqda3exwzs3tk3ff@oagat6g46zto/
>=20
> > diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
> > index 43e9aa60fca9d..ab2366a58de4b 100644
> > --- a/drivers/hid/hid-haptic.c
> > +++ b/drivers/hid/hid-haptic.c
>=20
> [ ... ]
>=20
> > +static bool hid_haptic_plugin_bound(struct hid_device *hdev, void *dat=
a)
> > +{
> > +=09struct hid_haptic_device *haptic =3D data;
> > +
> > +=09return !!haptic->wq;
> >  }
> > -EXPORT_SYMBOL_GPL(hid_haptic_pressure_increase);
> > +
> > +static void hid_haptic_plugin_disconnect(struct hid_device *hdev, void=
 *data)
> > +{
> > +=09/*
> > +=09 * The FF device must have been destroyed when we reach here, but i=
f
> > +=09 * something goes wrong, leak our private data and pray...
> > +=09 */
> > +=09if (!WARN_ON(hid_haptic_plugin_bound(hdev, data)))
> > +=09=09kfree(data);
> > +}
>=20
> [Severity: Medium]
> Can deferred input_ff_destroy() race with hid_plugin_cleanup() and cause =
a
> use-after-free on haptic or on unloaded hid-haptic module text?
>=20
> If hidinput_connect() fails after hid_haptic_init() (for example
> input_register_device() fails with -EINTR after device_add()),
> hidinput_disconnect() calls input_free_device() on the unregistered
> hidinput->input without calling input_ff_destroy().  When a concurrent
> device_for_each_child() iterator still holds a reference on &dev->dev (or
> under CONFIG_DEBUG_KOBJECT_RELEASE), input_dev_release() and
> hid_haptic_destroy() are deferred past hidinput_disconnect().
>=20
> CPU0                                CPU1
> hidinput_disconnect()
>   input_free_device()
>     /* klist iter still holds ref */
>                                     put_device(&dev->dev)
>                                       input_dev_release()
>                                         hid_haptic_destroy()
>                                           destroy_workqueue(haptic->wq)
>                                           haptic->wq =3D NULL
> hid_plugin_cleanup()
>   hid_haptic_plugin_disconnect()
>     !hid_haptic_plugin_bound()
>     kfree(haptic)
>   module_put(plugin->owner)
>                                           kfree(haptic->stop_effect...)
>                                             <-- use-after-free
>=20
> If hid_plugin_cleanup() runs before haptic->wq is cleared,
> hid_haptic_plugin_disconnect() hits the WARN_ON() and leaks haptic, while
> hid_plugin_disconnect_with_err() still drops the module reference, allowi=
ng
> hid-haptic to be unloaded before hid_haptic_destroy() executes.
>=20
> Calling input_ff_destroy(hidinput->input) before
> input_free_device(hidinput->input) in hidinput_disconnect(),=C2=A0
>=20

If this is an issue, the fix should be added to PATCH 1 IIUC.

> and clearing
> haptic->wq last in hid_haptic_destroy(), would avoid both races.

Checking haptic->hid_usage_map will be simpler.

>=20
> > diff --git a/drivers/hid/hid-input.c b/drivers/hid/hid-input.c
> > index 80cdd2f2beffe..05025746c80e3 100644
> > --- a/drivers/hid/hid-input.c
> > +++ b/drivers/hid/hid-input.c
>=20
> [ ... ]
>=20
> > @@ -2409,21 +2424,43 @@ int hidinput_connect(struct hid_device *hid, un=
signed int connect_mask)
> > =20
> >  =09hidinput_change_resolution_multipliers(hid);
> > =20
> > +=09/*
> > +=09 * If the driver manages haptic, honor its choice and do not regist=
er
> > +=09 * any FF device ourselves.
> > +=09 */
> > +=09driver_ff =3D hid_haptic_connected_to_input(hid, NULL);
> > +=09haptic_ff =3D !driver_ff && hid_haptic_input_configured(hid, NULL) =
>=3D 0;
> > +
> >  =09list_for_each_entry_safe(hidinput, next, &hid->inputs, list) {
> > +=09=09bool first =3D list_is_first(&hidinput->list, &hid->inputs);
> > +
> >  =09=09if (drv->input_configured &&
> >  =09=09    drv->input_configured(hid, hidinput))
> >  =09=09=09goto out_unwind;
> > =20
> > +=09=09if (first && !driver_ff) {
> > +=09=09=09driver_ff =3D hid_has_ff_input(hid) || !(connect_mask & HID_C=
ONNECT_FF);
> > +=09=09=09if (haptic_ff && driver_ff) {
> > +=09=09=09=09hid_info(hid, "prefer driver's FF over haptic\n");
> > +=09=09=09=09haptic_ff =3D false;
> > +=09=09=09}
> > +=09=09}
>=20
> [Severity: Medium]
> Can this clobber and leak a driver's ff_device when a multi-input HID
> device registers EV_FF in drv->input_configured() on a non-first hidinput=
?
>=20
> Because the hid_has_ff_input(hid) check is gated on first, driver_ff stay=
s
> false and haptic_ff stays true on later hidinput entries.  If
> hid_haptic_input_configured() then calls hid_haptic_init() ->
> input_ff_create() on that same input_dev, input_ff_create() unconditional=
ly
> overwrites dev->ff without destroying the driver's existing ff_device.
>=20
> Also, deferring !(connect_mask & HID_CONNECT_FF) until inside the loop ru=
ns
> hid_haptic_input_configured(hid, NULL) unnecessarily and logs "prefer
> driver's FF over haptic" when the driver simply omitted HID_CONNECT_FF.
> Checking !(connect_mask & HID_CONNECT_FF) before the loop and checking
> hid_has_ff_input(hid) on each iteration while !driver_ff would handle bot=
h.

Ack.

>=20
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
>=20
> [Severity: Low]
> Should this check > 0 instead of >=3D 0?
>=20
> __hid_haptic_input_configured() returns 0 once haptic FF is bound and 1
> while still waiting for the target hidinput.  Using >=3D 0 leaves haptic_=
ff
> true after binding succeeds, so every remaining hidinput on a multi-input
> device keeps calling hid_haptic_input_configured().

Ack.

>=20
> > diff --git a/include/linux/hid.h b/include/linux/hid.h
> > index f881f5631cfe5..4ea9cb4b49f9a 100644
> > --- a/include/linux/hid.h
> > +++ b/include/linux/hid.h
>=20
> [ ... ]
>=20
> > @@ -765,7 +771,7 @@ struct hid_device {
> >  =09struct hid_bpf bpf;=09=09=09=09=09=09/* hid-bpf data */
> >  #endif /* CONFIG_HID_BPF */
> > =20
> > -=09struct hid_plugin_private *plugins[NR_HID_PLUGINS];
> > +=09void *plugins[NR_HID_PLUGINS];
> >  };
>=20
> [Severity: Low]
> This type fixup isn't mentioned in the commit message and is unrelated to
> converting hid-haptic.  Should it be squashed into commit "HID: Add
> hid-plugin framework for loadable plugin modules", which introduced struc=
t
> hid_plugin_private?

Whoops. Will fix this bad rebase.

Thanks,
Rong

