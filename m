Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796503052;
	b=BHhbOQvO9DlXJ1o/HkX8Dt/W+VlOStzsDV4rFezNGZjI0i3LuTsQDcyln2/yehS5HSZS
	 xNLqjEwomjGGpEhusMBS+HoxWoCazcq4zpDqvgz4zb1wUzmYSEH2WP0qb3MPsrGLD8/0g
	 XKZWrWqgsGuICv+AlJZsebgvNf8thjgZGzSKsIR7v4tZ9zNSoOfw1bjVKH7wcI1CMW6tz
	 e+z0pU3NBUf1LQXnTrBhWn/HwpdxZ5eienZQzi2D4NrH0xuLfllDo/MY3FjiXlamcgUGu
	 iuMvAO4JJe4UQZ5fvwxpiFQnxtxhvL0M25KjZtDuP66uvVMLPOZ92A7bqiqgw9qz8Wg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796503052;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=P3bMa432oDoEqVKOqD4tGyxpk0xk8wKVOq8+EiBF7ew=;
	b=wbybbQ98c06fk0/ZZEPMRFTSgeJq+W+039mLS7QosySx9gBOBTl4kCrATGLHz0jOls/K
	 c6xpmooA7HXgjfpFENU5mfk7rXnd30FZTSJPdtKip0Hpss+74RbVuFkigzDJJojzyasDB
	 lIy36e5A2RdpjJa6YqYvFjB2UiZszwhMn4PHqexbB0oaXmd6rKl3nx8aOClYzxdlsUGE3
	 uTtIIAdfEe5rstRbWTau87DddjIZNnXcWJYqNDz1AiL/60fvJeIatVKDdaWGJs7RkyFNw
	 kyfL6ybBXxRHigRovI7Z/WCOw48kKwnlpuLibI1N+sEIJuYLOEscAbw6u/s4R+oOa+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=EqR6z6Hk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
Received: from sender5-pp-f112.zoho.com (sender5-pp-f112.zoho.com [165.173.182.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F333606A31F
	for <linux-input@vger.kernel.org>; Sat,  5 Dec 2026 20:37:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F333606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=EqR6z6Hk
ARC-Seal: i=1; a=rsa-sha256; t=1796503046; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=IQv0bzCKtuOJD3B3AMXbHwcS87ez30ri3goL9WYiv5eyhpScSETvM7a2hnf/6U0u9vsLcRx+yjhts0qKDkBwwYeUT5jH+oXob6+ZXkxA5YhYrZMzXE5aTTAeyjqrBX13sLe/DHC7wTZ9GkFeQvoBnpwMDJ8JLKTPDg7ymTOA5p0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796503046; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=P3bMa432oDoEqVKOqD4tGyxpk0xk8wKVOq8+EiBF7ew=; 
	b=Uo2KkMoByb1YmGKrueez1eNj5YOgIbMNqGQuxrJTmxqg4vwhy/AOckYcK7cpECfeQg4kcwBfiU8l/Suq8jHEZtlVOFXhjt8TUlA6ndFN+YnGZE3JiY+womHGjSCU9S56cOsUSbuTs+r6iVGSeKgf5pmIDexGp/7VXWBaIUHxM54=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=EqR6z6HkHbh/XGSUWxwpLvD2rma0Ox6trdfCrigj0puQze3UmbNo2bW0SvrGawtq9/fZ0qm5PxTRZKkD5KUD7cFUEX5/8J1VhOz8w2ZsHg+1jvFfLsGnXi0M9u3iOWehG3Ow+MFrZTyRJfwVuJnTGkc1z6Sfb6w29rwEfUe+/cnHHsXJNMTQEbELUll3Js7i4APMCLMH0ozMe37gQJPfgH4g/qclHTtxa4fXTi0hHGa5m/GYeex50AAuvhR5T9XRmwJ5UbEcZorgd+PbUjexjmEmmcU+H9NLd8OqJG6UK3giAskA3FtClk7zo8T2JQkMLBmn0/0s/mBmNEppxjhpTQ==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=P3bMa432oDoEqVKOqD4tGyxpk0xk8wKVOq8+EiBF7ew=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796503044150858.555832006956;
	Sat, 5 Dec 2026 12:37:24 -0800 (PST)
Message-ID: <5dd94d8987b20dba1ac591c803e2bc8c5b9ad905.camel@rong.moe>
Subject: Re: [PATCH v7 05/13] HID: Add hid-plugin framework for loadable
 plugin modules
From: Rong Zhang <i@rong.moe>
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <sashiko-outbox-251852@kernel.org>
References: <20261206-hid-haptic-kmod-v7-0-3eea47035836@rong.moe>
	 <20261206-hid-haptic-kmod-v7-5-3eea47035836@rong.moe>
	 <sashiko-outbox-251852@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 04:32:19 +0800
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

On Sat, 2026-12-05 at 19:12 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Low] HID: hid-plugin kernel-doc claims Any context for sleeping
>   helpers
> - [Low] HID: struct hid_plugin kernel-doc omits non-devm allocation
>   constraint
> - [Low] hid: __hid_device_probe() calls hid_plugin_prune() without
>   stopping HID I/O
> --
>=20
> commit 9e6de1f1db3878e50979912e55cc4cba6f26556d
> Author: Rong Zhang <i@rong.moe>
>=20
> HID: Add hid-plugin framework for loadable plugin modules
>=20
> This commit introduces the hid-plugin framework so HID drivers can
> connect to optional loadable or builtin usage-page plugins, requesting
> plugin modules asynchronously and reprobing deferred devices once the
> plugin registers.
>=20
> Link: https://lore.kernel.org/linux-input/auypydfkhx2eg7vp764way4batdilzc=
35inqda3exwzs3tk3ff@oagat6g46zto/
>=20
> > diff --git a/drivers/hid/hid-core.c b/drivers/hid/hid-core.c
> > index ceff3c80d9962..318ddb9c76cbb 100644
> > --- a/drivers/hid/hid-core.c
> > +++ b/drivers/hid/hid-core.c
> [ ... ]
> > @@ -2857,7 +2858,10 @@ static int __hid_device_probe(struct hid_device =
*hdev, struct hid_driver *hdrv)
> >  =09=09=09hid_device_io_stop(hdev);
> >  =09=09devres_release_group(&hdev->dev, hdev->devres_group_id);
> >  =09=09hid_close_report(hdev);
> > +=09=09hid_plugin_cleanup(hdev);
> >  =09=09hdev->driver =3D NULL;
> > +=09} else {
> > +=09=09hid_plugin_prune(hdev);
> >  =09}
> > =20
> >  =09return ret;
>=20
> [Severity: Low]
> Can hid_plugin_prune() race with incoming HID reports when a driver retur=
ns
> from probe() with hdev->io_started still set?
>=20
> Drivers such as hidpp_probe() in drivers/hid/hid-logitech-hidpp.c call
> hid_device_io_start(hdev) and return 0 without calling hid_device_io_stop=
().
> Because __hid_input_report() serializes against probe through
> hdev->driver_input_lock rather than device_lock(&hdev->dev), an input rep=
ort
> handler calling hid_plugin_to_priv() can race with hid_plugin_prune():
>=20
> CPU0                                 CPU1
> __hid_device_probe()
>   hdrv->probe()
>     hid_device_io_start(hdev)
>     return 0
>   hid_plugin_prune(hdev)
>     hid_plugin_disconnect_with_err()
>                                      __hid_input_report()
>                                        down_trylock(&driver_input_lock)
>                                        hid_plugin_to_priv(hdev, id)
>       plugin->disconnect(hdev, priv)
>       hdev->plugins[id] =3D ERR_PTR()
>       module_put(plugin->owner)
>                                        ... uses priv  <-- use-after-free
>=20
> No current in-tree driver triggers this today, since the drivers that lea=
ve
> hdev->io_started set do not call hid_plugin_to_priv() from report handler=
s,
> but it breaks the lockless hid_plugin_to_priv() contract for future calle=
rs.
> Calling hid_device_io_stop(hdev) when hdev->io_started is true before
> disconnecting unbound plugins would serialize pruning against
> __hid_input_report(), and hid_device_probe() immediately re-enables input
> on return.

Hmm, this makes some sense. I'll see...

>=20
> [ ... ]
>=20
> > diff --git a/drivers/hid/hid-plugin.h b/drivers/hid/hid-plugin.h
> > new file mode 100644
> > index 0000000000000..2d411e9702850
> > --- /dev/null
> > +++ b/drivers/hid/hid-plugin.h
> [ ... ]
> > + * @connect:=09Called on plugin connection to allocate and initialize =
the
> > + *=09=09plugin's private data. Usually the private data stores a point=
er
> > + *=09=09to the plugin itself to expose plugin-specific methods. Contex=
t:
> > + *=09=09process context during driver probe.
> > + * @disconnect:=09Called on plugin disconnection to release all alloca=
ted
> > + *=09=09resources. Must be safe to call no matter the plugin is
> > + *=09=09currently bound or not. Context: process context during driver
> > + *=09=09probe or removal.
>=20
> [Severity: Low]
> Should the kernel-doc for @connect and @disconnect document that plugin
> private data and resources freed in @disconnect must not be allocated wit=
h
> devm_* tied to &hdev->dev, and that HID reports are already closed when
> @disconnect runs during cleanup?
>=20
> Both __hid_device_probe() on failure and hid_device_remove() call
> devres_release_group() and hid_close_report() before hid_plugin_cleanup()=
.
> A plugin using devm_* on &hdev->dev would hit a use-after-free or double
> free in @disconnect on teardown, and would leak those allocations on earl=
y
> hid_plugin_disconnect() or hid_plugin_prune().

Ack.

>=20
> [ ... ]
>=20
> > + * Context: Any context outside the plugin module. Can only be called =
while
> > + * probing or removing @hdev driver.
> > + */
> > +static __always_inline void hid_plugin_disconnect(struct hid_device *h=
dev, enum hid_plugin_id id)
>=20
> [Severity: Low]
> Should the Context annotations for hid_plugin_disconnect(),
> hid_plugin_prune(), hid_plugin_cleanup(), and hid_plugin_exit() specify
> process context instead of any context?
>=20
> __hid_plugin_disconnect(), __hid_plugin_prune(), and __hid_plugin_cleanup=
()
> all assert device_lock(&hdev->dev) and invoke plugin->bound() or
> plugin->disconnect(), which are documented as process context and may sle=
ep.
> __hid_plugin_exit() calls disable_delayed_work_sync(), which also sleeps.
>=20
> In addition, hid_plugin_connect() and hid_plugin_disconnect() do not note
> that HID input report handling must not be active (driver_input_lock must
> be held) while mutating hdev->plugins[id].

Fine. I will update the outdated comments and add some assertions to
hid_plugin_[dis]connect().

Thanks,
Rong
