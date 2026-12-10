Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796931138;
	b=LP7uBIzbtd8bILZ3vn6J5qpdFNOh6Bo+yuN8Sj58LTDl0ZYMQ6aygN+dcl/zREgE1CYs
	 zS4gOf4hFV4VJCrLURr26CHUzob1ePT60ykDezFuvOyw+oIyQ8FdAIEouZFWaf8Z7yIBz
	 5+kkhIMIU9a5wVM51ySiBu6CvlithPiu6NDD7wJOBbvHiL6xq3qzu4pVRNuzc0iZm8QdT
	 XCcyu1lt7M5Njh8Q49YB+TAXPzyKXXSzuxx1LZK6Cgh/1EAnmwZVpQ4+7wTcM/c+PwgII
	 X8p1X4XyJp2/SOoZtU/d6itcCzvRivMNsX+jxMKRGIauPB3XQ9ku9XXCq3uQCHZqIKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4BM2+5hLY9MSclGXU+JxoCsdCxCI3BJw0XyQlnLNYT4=;
	b=WPCazNKhTwasULGqUX60J37F3JI/j8jIiYe+rs/NBTII2T49tUN+texvV32dx5AdaubR
	 k/OJ0qlrXgo7bbORHD6Wd+M/4BVhPIKtwm0F1ib1cE4I3c0uXoYWqEN63BhQQ9cBcwtPF
	 5UZFkzN4S9dAAR+rAqNVct8QCWCCqbLTHvelJy9Wbh92G3EYQRrYtyZQQ02IP0lfGF7Tc
	 t8OcXlsw36VaJ0zMPNQHcVmz2dxtvOX7g/044gWCPLPaXx4SD13eHnO19oIRrD2cuVReD
	 z8/+qxZ/oVuTtdldr/6XzzWSEsWlWpvW+y6RoKuJbWDYINQDY7zXA1bOoOY/ouXIiZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="J/KVLRs9";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C47D606A31D
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 19:32:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C47D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J/KVLRs9
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f402a5e13bso509705ad.0
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 11:32:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796931137; cv=none;
        d=google.com; s=arc-20260327;
        b=IceArIxyNojWcpcwlWElt04rRsQVZssToeuRwFNfy7yaekkZ2mOc/yIXYtpM+C44+l
         1PUqlv4X3B2vf0QNbd8dBKXwFq95T00zRSYZCyj8nobbnc11b6uqcO4mBnJkvVf377+A
         /CmnqQ2q/WUjzQ9pKNGiM2TB5JLUF9QAMRK/hFsn3rBhWvIMvb6BJA4gKTTxhloFD6Nw
         3qRv00ktzNG3FlLNGxv8rF/Oi+ELFYSz5zhyfIU3d3H7ppUdaaLkdCmi6Ov1ymj3dFzQ
         5+RepmdJuH+eR/XACBkn3tpdh8wyn2c4XEZl5jbWMYfJp1CVxh+fR/wk1tZWjr5GkoAM
         qs/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4BM2+5hLY9MSclGXU+JxoCsdCxCI3BJw0XyQlnLNYT4=;
        fh=ONDy/hctvQfkCcuPY/q9zL4uy8zTMp1mLGISQWyByUk=;
        b=Lvi353oFiI9c/eoNJC4e7oKwKG1CUVFZWnfcBjRi08TIZXI/7Wi9HosdM5AW20661v
         ejRVEg4+S9q7hPN8bwIBAnzTGUE7xAs577IPUea/oVqbkARsUm4/ieD251I29K5TS5As
         D3TjDEW56Q/uucDa8gi/JWHu5QAbsqJ+ZTB3UejgYEdB4rbKWTPGLfp/3kpia/zFSK0J
         NVIbBDlcGY1UaRBxno6uChCe/FviQaHkQL3QMn8u9H+4vvOrQLpcLgE06uj+oAmdlw/Q
         2664rshWunP7ST8jL7hst+8ciELO9SePabAHeAwINZSFZC9QtfA4M9VdHIw0yjzBv50P
         dtMA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796931137; x=1797535937; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4BM2+5hLY9MSclGXU+JxoCsdCxCI3BJw0XyQlnLNYT4=;
        b=J/KVLRs9fDYssovJQCWM44DH2WM6PuPaJdfYvNxaeqRBHS47oVD9p8DiJ9OM/4W9oQ
         vHjodKFM5RWQ4QmQuE4LM/vxehfayaZRtyVBfekELvviiRhsK2T/N8bhR+wB5LbGFUeP
         yT8RIbMl6RV611KazyIRYfAasBAXX6wm+NERy5bNvi8sUvTf/Wwo+Rs450yaUK8TNfFJ
         UjxN6tRKg4fNzsAKehLi3V1vPWG6UJLyp4GLj4NHFRj0WIZmxkZr8iUedSlY1JUTgw27
         HxMsH7m4j+gdMEyd4RKIgmrL6IOzXwzcifvisdEeaHJHUuswSINceY+7bqUopfWO+LEV
         Qq5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931137; x=1797535937;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4BM2+5hLY9MSclGXU+JxoCsdCxCI3BJw0XyQlnLNYT4=;
        b=xZPMel3HIRNz8LpuUfc2JFzd8u+MxRiOdvNvEfGrn/8shrIp/xeS9cMpYNvp8pPv9T
         OfVQj+xnfESXFL/7ilWwspl0r24y2naA11k3c0VLW8QOXZaG9A/XbLuD3OBh1nN8nVYm
         BAjB555M39J74vk4doJt/YR0JpQoXAAjesxiGqvvoJK7VeYEZqCa8wmQi0ksZyKxYvC+
         ak+QCWD/t6i/rDDO1sraAJOPkqvdSiZ1XgWAO3l15vqPvXVYo+ZVqqzK+sif0PFOdMbg
         g+D/ph6B7d9Sk4ugE6pT60QqmpUMG7GvEjI9I+nSaz7OxeFgzcXz1tnX5o8PsiJzBwhH
         QODg==
X-Forwarded-Encrypted: i=1; AL+hErFHLywLO6K8sKADW20jlCpYiatcwnB48WjrMjnwhOXVyy4TZsZcrhYT49SPEraRG+B8qPYJ+dUa3enKNQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF9PBaui5vEizT+1eJ3KnEXO+GseGOy7teyJ0uTOOBN6dCVGpcI
	/NNM1QrNwUhAEbc70oeBWi1HDb4f95h6TrQRaMfXqmgryRFmfyE4spZOFH4U5rXxN7Ujl/42hKV
	pzO/G2+5pZrM4f8L1lmFlUAZGZfGetOMCv9IM
X-Gm-Gg: AZFdTZekZb8UyomXoQTDw9utXJtRzE6O5Uxbm57fFXmfLSujc+jyrP4prCcEHnIQ3tg
	kU9WcHtraF0Emtu+8l6znaGN1WSX7Ih1dolI7BzC4eLd3f2mPUWMfFlGdV6VOLDxajEM0oS0cEF
	HIUW8jB+epzkzfOoiR1HuEO3aqu+jKxEpErnr61Qa2UY0nFuQTNngjvNCISbIJI2FN7pBdbVRG7
	iHz7pyg7fg91NFoXq8dbqs14OcQ7uLI1c+YRkBU3v5M1EfMczV2YBugzEUhsxqkWRpJVYUl1cr+
	l/0KmaAsDC8jbbJ7nEKhqSNHDyItpcD7TzPWSeYU4l2UTsPNY+cbhwqlt1nTjsbjznPKP4v2qBu
	DJ1r1xU8L/EaZgJHtgLU1hdVncWzsjzoTsIIsMnNkPaNmfEjuL+TfgoyfLw==
X-Received: by 2002:a17:903:f8d:b0:2f1:950d:f7de with SMTP id
 d9443c01a7336-2f47b58ad0fmr4141775ad.3.1796931137008; Thu, 10 Dec 2026
 11:32:17 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130015457.2127701-1-dreams200260@gmail.com>
In-Reply-To: <20261130015457.2127701-1-dreams200260@gmail.com>
From: Jason Gerecke <killertofu@gmail.com>
Date: Thu, 10 Dec 2026 11:32:03 -0800
X-Gm-Features: Aa3M54q0_fQMtVxJMS3wOvvTpaj5gKGlKVs9vH2OccvXGzGc1vcQRTk3L-OTeTc
Message-ID: <CANRwn3T8Hj8zu_okh5Od1-TL0Bc99uoyYuPNASUDq6BcYor+aQ@mail.gmail.com>
Subject: Re: [PATCH] HID: wacom: fix use-after-free of battery power supply
 from input path
To: Jaegyun Lee <dreams200260@gmail.com>, Jinmo Yang <jinmo44.yang@gmail.com>
Cc: Ping Cheng <ping.cheng@wacom.com>, Jason Gerecke <jason.gerecke@wacom.com>, 
	Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, linux-input@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 5:55=E2=80=AFPM Jaegyun Lee <dreams200260@gmail.com=
> wrote:
>
> __wacom_notify_battery() runs from the HID input report path and calls
> power_supply_changed() on wacom_battery->battery without any locking.
> wacom_destroy_battery() releases that supply with devres_release_group()
> from wacom_battery_work(), wacom_aes_battery_handler() and
> wacom_wireless_work(), and only then clears ->battery.  An input report
> that arrives during the release makes power_supply_changed() touch freed
> memory.
>
> With CONFIG_DEBUG_OBJECTS_WORK=3Dy on v7.4-rc5, the supply is freed with
> its ->changed_work still queued:
>
> [   22.884165] ODEBUG: free active (active state 0) object: (____ptrval__=
__) object type: work_struct hint: power_supply_changed_work+0x0/0x290
> [   22.885513] WARNING: lib/debugobjects.c:629 at debug_print_object+0x1a=
4/0x3b0, CPU#1: kworker/1:1/40
> [   22.889350] CPU: 1 UID: 0 PID: 40 Comm: kworker/1:1 Not tainted 7.4.0-=
rc5 #20 PREEMPT
> [   22.890096] Hardware name: QEMU Ubuntu 26.04 PC (i440FX + PIIX, 1996),=
 BIOS 1.17.0-debian-1.17.0-1ubuntu1 04/01/2014
> [   22.891060] Workqueue: events wacom_battery_work
> [   22.898926] Call Trace:
> [   22.899671]  debug_check_no_obj_freed+0x496/0x5f0
> [   22.902563]  kfree+0x2a8/0x5b0
> [   22.903327]  device_release+0xd7/0x280
> [   22.904590]  kobject_put+0x1b8/0x340
> [   22.904971]  device_unregister+0x2c/0x40
> [   22.905334]  release_nodes+0xbc/0x380
> [   22.906171]  devres_release_group+0x1c7/0x2d0
> [   22.907351]  wacom_battery_work+0xec/0x180
> [   22.907714]  process_one_work+0xa81/0x1ac0
> [   22.910051]  worker_thread+0x728/0x1060
> [   22.910994]  kthread+0x3ac/0x4a0
> [   22.911295]  ret_from_fork+0x7a9/0x9b0
> [   22.913392]  ret_from_fork_asm+0x1a/0x30
>
> Protect ->battery with a per-battery spinlock: the input path holds it
> across power_supply_changed(), and teardown takes and clears the pointer
> under it before releasing the supply.
>
> Clearing ->battery first lets wacom_battery_work() open a new devres
> group while another worker is still releasing the old one.  Both groups
> are keyed by &battery->bat_desc and find_group() returns the newest, so
> if the new group is opened before the teardown looks it up, the teardown
> releases the new group and the creator's devres_close_group() hits the
> BUG_ON() in add_dr() on the old, already closed group.  Serialize
> creation against teardown with a dedicated mutex.  wacom->lock cannot be
> used: power_supply_unregister() waits for the brightness work of any LED
> bound to the supply's triggers, and wacom_led_brightness_set() takes
> wacom->lock.
>

Can you help me understand why we would want to introduce two classes
of synchronization objects rather than extending the scope of a single
one?

For example, it seems like it would be trivial to extend the length of
time that we hold the battery_lock spinlock to avoid the issue
described above. It obviously isn't ideal to hold a spinlock for
longer than necessary, but battery creation and destruction are
processes that (normally) only happen once each when a tablet (or
remote) is plugged in and disconnected. I recognize that the locks
*do* perform different functions (serialization of create/destroy vs
protecting against a null ->battery) so perhaps the thought was that
it is clearer to separate those two concerns?

I'm just asking to make sure that some thought has been put into the
maintainability of using two objects with slightly different semantics
versus one. I'm not necessarily for or against either.


Also, could you take a look at [1] and let me know if you believe this
patch resolves that reported issue? I'm adding Jinmo (the author of
that thread) here for their thoughts as well.

[1]: https://lore.kernel.org/linux-input/20261128110415.772810-1-jinmo44.ya=
ng@gmail.com/

Jason (she/they)
---
Now instead of four in the eights place /
you=E2=80=99ve got three, =E2=80=98Cause you added one  /
(That is to say, eight) to the two,     /
But you can=E2=80=99t take seven from three,    /
So you look at the sixty-fours....

> Do the same for the remote batteries.
>
> Fixes: fce9957d8f61 ("HID: wacom: Allow dynamic battery creation/destruct=
ion")
> Cc: stable@vger.kernel.org
> Co-developed-by: Jinmo Yang <jinmo44.yang@gmail.com>
> Signed-off-by: Jinmo Yang <jinmo44.yang@gmail.com>
> Signed-off-by: Jaegyun Lee <dreams200260@gmail.com>
> ---
>  drivers/hid/wacom.h     |  2 ++
>  drivers/hid/wacom_sys.c | 47 +++++++++++++++++++++++++++++++++++------
>  drivers/hid/wacom_wac.c |  3 +++
>  3 files changed, 46 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/hid/wacom.h b/drivers/hid/wacom.h
> index d2398b1cdbb2..1f70b0ef55bc 100644
> --- a/drivers/hid/wacom.h
> +++ b/drivers/hid/wacom.h
> @@ -132,6 +132,7 @@ struct wacom_battery {
>         struct wacom *wacom;
>         struct power_supply_desc bat_desc;
>         struct power_supply *battery;
> +       spinlock_t battery_lock;
>         char bat_name[WACOM_NAME_MAX];
>         int bat_status;
>         int battery_capacity;
> @@ -160,6 +161,7 @@ struct wacom {
>         struct wacom_wac wacom_wac;
>         struct hid_device *hdev;
>         struct mutex lock;
> +       struct mutex battery_mutex;
>         struct work_struct wireless_work;
>         struct work_struct battery_work;
>         struct work_struct remote_work;
> diff --git a/drivers/hid/wacom_sys.c b/drivers/hid/wacom_sys.c
> index deed513bf5c0..8e52f035b8c2 100644
> --- a/drivers/hid/wacom_sys.c
> +++ b/drivers/hid/wacom_sys.c
> @@ -1824,11 +1824,16 @@ static int __wacom_initialize_battery(struct waco=
m *wacom,
>         struct power_supply_config psy_cfg =3D { .drv_data =3D battery, }=
;
>         struct power_supply *ps_bat;
>         struct power_supply_desc *bat_desc =3D &battery->bat_desc;
> +       unsigned long flags;
>         unsigned long n;
>         int error;
>
> -       if (!devres_open_group(dev, bat_desc, GFP_KERNEL))
> +       mutex_lock(&wacom->battery_mutex);
> +
> +       if (!devres_open_group(dev, bat_desc, GFP_KERNEL)) {
> +               mutex_unlock(&wacom->battery_mutex);
>                 return -ENOMEM;
> +       }
>
>         battery->wacom =3D wacom;
>
> @@ -1850,13 +1855,17 @@ static int __wacom_initialize_battery(struct waco=
m *wacom,
>
>         power_supply_powers(ps_bat, &wacom->hdev->dev);
>
> +       spin_lock_irqsave(&battery->battery_lock, flags);
>         battery->battery =3D ps_bat;
> +       spin_unlock_irqrestore(&battery->battery_lock, flags);
>
>         devres_close_group(dev, bat_desc);
> +       mutex_unlock(&wacom->battery_mutex);
>         return 0;
>
>  err:
>         devres_release_group(dev, bat_desc);
> +       mutex_unlock(&wacom->battery_mutex);
>         return error;
>  }
>
> @@ -1870,11 +1879,21 @@ static int wacom_initialize_battery(struct wacom =
*wacom)
>
>  static void wacom_destroy_battery(struct wacom *wacom)
>  {
> -       if (wacom->battery.battery) {
> +       struct power_supply *battery;
> +       unsigned long flags;
> +
> +       mutex_lock(&wacom->battery_mutex);
> +
> +       spin_lock_irqsave(&wacom->battery.battery_lock, flags);
> +       battery =3D wacom->battery.battery;
> +       wacom->battery.battery =3D NULL;
> +       spin_unlock_irqrestore(&wacom->battery.battery_lock, flags);
> +
> +       if (battery)
>                 devres_release_group(&wacom->hdev->dev,
>                                      &wacom->battery.bat_desc);
> -               wacom->battery.battery =3D NULL;
> -       }
> +
> +       mutex_unlock(&wacom->battery_mutex);
>  }
>
>  static void wacom_aes_battery_handler(struct work_struct *work)
> @@ -2062,6 +2081,9 @@ static int wacom_initialize_remotes(struct wacom *w=
acom)
>         if (!remote)
>                 return -ENOMEM;
>
> +       for (i =3D 0; i < WACOM_MAX_REMOTES; i++)
> +               spin_lock_init(&remote->remotes[i].battery.battery_lock);
> +
>         wacom->remote =3D remote;
>
>         spin_lock_init(&remote->remote_lock);
> @@ -2692,13 +2714,24 @@ static void wacom_wireless_work(struct work_struc=
t *work)
>  static void wacom_remote_destroy_battery(struct wacom *wacom, int index)
>  {
>         struct wacom_remote *remote =3D wacom->remote;
> +       struct power_supply *battery;
> +       unsigned long flags;
>
> -       if (remote->remotes[index].battery.battery) {
> +       mutex_lock(&wacom->battery_mutex);
> +
> +       spin_lock_irqsave(&remote->remotes[index].battery.battery_lock, f=
lags);
> +       battery =3D remote->remotes[index].battery.battery;
> +       remote->remotes[index].battery.battery =3D NULL;
> +       spin_unlock_irqrestore(&remote->remotes[index].battery.battery_lo=
ck,
> +                              flags);
> +
> +       if (battery) {
>                 devres_release_group(&wacom->hdev->dev,
>                                      &remote->remotes[index].battery.bat_=
desc);
> -               remote->remotes[index].battery.battery =3D NULL;
>                 remote->remotes[index].active_time =3D 0;
>         }
> +
> +       mutex_unlock(&wacom->battery_mutex);
>  }
>
>  static void wacom_remote_destroy_one(struct wacom *wacom, unsigned int i=
ndex)
> @@ -2959,6 +2992,8 @@ static int wacom_probe(struct hid_device *hdev,
>         }
>
>         mutex_init(&wacom->lock);
> +       mutex_init(&wacom->battery_mutex);
> +       spin_lock_init(&wacom->battery.battery_lock);
>         INIT_DELAYED_WORK(&wacom->init_work, wacom_init_work);
>         INIT_DELAYED_WORK(&wacom->aes_battery_work, wacom_aes_battery_han=
dler);
>         INIT_WORK(&wacom->wireless_work, wacom_wireless_work);
> diff --git a/drivers/hid/wacom_wac.c b/drivers/hid/wacom_wac.c
> index ab89a11d6740..6066551aea09 100644
> --- a/drivers/hid/wacom_wac.c
> +++ b/drivers/hid/wacom_wac.c
> @@ -95,6 +95,7 @@ static void __wacom_notify_battery(struct wacom_battery=
 *battery,
>                        battery->bat_charging     !=3D bat_charging  ||
>                        battery->bat_connected    !=3D bat_connected ||
>                        battery->ps_connected     !=3D ps_connected;
> +       unsigned long flags;
>
>         if (changed) {
>                 battery->bat_status =3D bat_status;
> @@ -103,8 +104,10 @@ static void __wacom_notify_battery(struct wacom_batt=
ery *battery,
>                 battery->bat_connected =3D bat_connected;
>                 battery->ps_connected =3D ps_connected;
>
> +               spin_lock_irqsave(&battery->battery_lock, flags);
>                 if (battery->battery)
>                         power_supply_changed(battery->battery);
> +               spin_unlock_irqrestore(&battery->battery_lock, flags);
>         }
>  }
>
>
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> --
> 2.53.0
>
>
