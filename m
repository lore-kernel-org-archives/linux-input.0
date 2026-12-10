Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796928902;
	b=O3b1mbmesu/QaGoeAt7d0yhtxkWqanMdtB2cirW0VQD4AomFEIatZYGlTfJTW5h5+tq9
	 Md1B49Gl72h3DqIF+8uPs/KpS2aIeUPHmZrmeYaQfQcQVfWlAqaLKaZGg4ehLMUjpW3iH
	 rKmF5QKjkUCQPrHsf0dFVVrR8t9BetAb99e21TRYLG3QgZ54xZcjJhpGM35/zB024XTgR
	 zpdAC8mLx9bMvOhd30uz1tSWH92CBjsQ9RRQh37IXfkBY2O1oUcJ2dmT6Mcid/NBwZFze
	 MFzzKKHgTmSQjbgSNuUvlaDaPb77Gf6Rz/mUCvV15OiUoDyFe+fLa2zUrNda779oYMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928902;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=edCJNpBmrYZJPwUsgqqOcioaaMvUaUZGa28GQ21Pn5A=;
	b=EqxcfKvENeTpkgvWVoQr6Gbly5WvLWiCSYOt9sBiv8+yEPChfOVzI3YaVAodKXHP0knh
	 0n616iViwpjv3LYedJsp8NqOU1wzdSKvoPb0eJ5G3XQXt0Q0LeXr4bzAqgQKRx6DYE8+j
	 ywLl0FR83sxZXser9sjSXWmId8pspzlbx6VplGp6PtYciOWhMVgx0EiMp2WCleCpZj3tE
	 SYaN0ZCwCTrg0bnj0r6T+O0Hr7a5Ya46HxYRcl3acN8skebuW8fWlpBSnz+vZMA9cIv2u
	 RcfntjYX45aiN1F8GHfyvm7mwN73Dlx9tf7+6CsSSW50cRd7jfA/xKjbBD/aM/nYR9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=oc8uOdTI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C90F0606A31A;
	Thu, 10 Dec 2026 18:55:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C90F0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=oc8uOdTI
ARC-Seal: i=1; a=rsa-sha256; t=1796928893; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=U3JCWc7akReEzdLeJPmRzFNIKprdD/GBkAjCAachiT6CkWX0ifr8jyelroBx26f9XMTUrX0cAcnrz9ttdfRQBiNTTsA3jgWq/b3EhaxHnw1fdKU7eTtP7DZHjhUyr/oCIZw0pIqzEYYgF4DaWZg1+NrRnQYov+WM6DE+06Q8x3U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796928893; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=edCJNpBmrYZJPwUsgqqOcioaaMvUaUZGa28GQ21Pn5A=; 
	b=cTBRSAqY7ESQdRNeyVFrXPw4ULISJKYUP3Up03m57cz37mwhxBw2EHMv+TvNizocxEa2xDwIZosfH2N6u8ykgf3ng28v1LG8D/38WP6sF9nM5LNL2ybp8KKrgPrfYXF3djiI41Utw5BZUPhGf3ZWRaAmombvb/xXMQfR1a/W648=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=oc8uOdTI0KztJ49KBvJhQPeRUVSRptzPq1Pjs6cnKnn+FPFQ6V20ElpAQigcFyM4U0zUAd0mfrt3jJZZHis1v+zCPy+eJqmv4jZ+76IuS/LoC0GKF2gs05SqlY/uFSasTfpjYtl5ZtEWdTAJB40DTLUADzHDZxNDIOngXnasC4mSpowlwSUtX1Rfpd+venNQvsxwtlJXjqMbukHla4AWZv1Z2M/A4FPkCla3Ryj7YKa2oZJqdz6g5axdAfYbvFeJo68ph9FD6Yxk7jbyy4ho7u1jrjW7cOwfol0zBov9Chv2HUzcd6p4XKqOqS7aRIfpaIfG/7EigY5/S6TUasax0w==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=edCJNpBmrYZJPwUsgqqOcioaaMvUaUZGa28GQ21Pn5A=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796928890091382.5639438393281;
	Thu, 10 Dec 2026 10:54:50 -0800 (PST)
Message-ID: <9964ccaf406885e99e2a90d7e7f7ca412c299e9b.camel@rong.moe>
Subject: Re: [PATCH v2 6/6] leds: multicolor: Update brightness when
 reading multi_intensity
From: Rong Zhang <i@rong.moe>
To: sashiko-reviews@lists.linux.dev, Adrian Ambrozewicz
	 <aambrozewicz@nvidia.com>
Cc: linux-input@vger.kernel.org, linux-leds@vger.kernel.org, 
	dmitry.torokhov@gmail.com, lee@kernel.org
In-Reply-To: <sashiko-outbox-260850@kernel.org>
References: <20261210-leds-unregister-v2-0-aambrozewicz@nvidia.com>
	 <20261210-leds-unregister-v2-6-aambrozewicz@nvidia.com>
	 <sashiko-outbox-260850@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Fri, 11 Dec 2026 02:49:45 +0800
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

Hi Adrian,

On Thu, 2026-12-10 at 10:54 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] leds: multicolor: multi_intensity_show() races with
>   set_brightness_work
> --
>=20
> commit 8f13da3d27c9b7cdf7b72b84a59c6feefda8db32
> Author: Rong Zhang <i@rong.moe>
>=20
> leds: multicolor: Update brightness when reading multi_intensity
>=20
> This commit acquires led_cdev->led_access and calls
> led_update_brightness() in multi_intensity_show() before formatting
> subled_info[].intensity.
>=20
> > diff --git a/drivers/leds/led-class-multicolor.c b/drivers/leds/led-cla=
ss-multicolor.c
> > index 040197d264014..1010b2e58bab5 100644
> > --- a/drivers/leds/led-class-multicolor.c
> > +++ b/drivers/leds/led-class-multicolor.c
> > @@ -115,6 +115,10 @@ static ssize_t multi_intensity_show(struct device =
*dev,
> >  =09int len =3D 0;
> >  =09int i;
> > =20
> > +=09guard(mutex)(&led_cdev->led_access);
> > +
> > +=09led_update_brightness(led_cdev);
> > +
> >  =09for (i =3D 0; i < mcled_cdev->num_colors; i++)
> >  =09=09len +=3D sysfs_emit_at(buf, len, "%u ", mcled_cdev->subled_info[=
i].intensity);
> > =20
>=20
> [Severity: Medium]
> Can calling led_update_brightness() in multi_intensity_show() race with
> pending set_brightness_work and silently lose userspace updates?
>=20
> For drivers using brightness_set_blocking(), multi_intensity_store()
> writes subled_info[].intensity in place, queues set_brightness_work,
> and releases led_access before the work runs.  If brightness_get()
> reads hardware and updates subled_info[].intensity:
>=20
> CPU0                    CPU1                    kworker
> multi_intensity_store()
>   lock(led_access)
>   subled_info =3D new
>   led_set_brightness()
>     queue_work(...)
>   unlock(led_access)
>                         multi_intensity_show()
>                           lock(led_access)
>                           led_update_brightness()
>                             brightness_get()
>                               subled_info =3D old  <-- clobbers new value
>                           unlock(led_access)
>                                                 set_brightness_delayed()
>                                                   brightness_set_blocking=
()
>                                                     reads old subled_info
>                                                     <-- update lost
>=20
> __led_trigger_set() calls cancel_work_sync() on set_brightness_work
> under led_access, so brightness_set_blocking() cannot take led_access
> to serialize with brightness_get(), leaving a data race on
> subled_info[].intensity (led_mc_set_brightness() also skips led_access).
>=20
> A hardware-querying brightness_get() also clobbers staged intensities
> written while LED_BLINK_SW is set, since multi_intensity_store() skips
> led_set_brightness() in that state.

Sigh...

Too much fragility has rooted in led-class-multicolor's design. Since
fixing it needs more work, I'd suggest you drop this patch from you
series. I will figure it out myself.

You can also drop PATCH 3 if you found it troublesome. PATCH 5 should be
fine as it has no blocker (though I am also OK if you want to drop it).

Sorry for the confusion,
Rong

>=20
> This also regresses existing drivers with brightness_set_blocking() and
> brightness_get() (uniwill-acpi.c, hid-lg-g15.c): reading multi_intensity
> while set_brightness_work is pending overwrites led_cdev->brightness
> with the stale value, which a later multi_intensity_store() then applies.
