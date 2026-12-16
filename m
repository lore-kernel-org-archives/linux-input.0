Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797387307;
	b=qhrH0xgi35uXmEIAyz1ahv8wcOI/Xcaexd9EUS6SFeiPVORo964hTJWRFuuR3GAweQpa
	 X0uNBvKtyyl9cwOqqqVYt5ifFwVW+DhHXQxedDczkfrghEnb/GkvSi85PUmBjbXa+CkPM
	 z8WuyaKcXEkHrKYkrdNhrYglMG7JTtmylZ+AKIpJXKu5emG3ZUGzs4UiOI6L7T3/oMrLi
	 7bFfbp5+dkIEwHdmIyYJeQWdNlbF/Kus2fX9Cq8SW9m1zaAPhd5k9eqPWrLLG2U9ENy90
	 HpXfan+I8IY6cZzMeZtwzkaKIafCYDFhpsT6NoyV7gpeOu+XU0++CDw9z02nGPPVtFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Q6MTHSKBok/bmiFfiuGsJglKSLHo952rPVrtAjI3IjE=;
	b=MplrLI4ELnepxxrok+IGR2Xcpuf1is7xB1f2UJG4wpi1O7d8sCwEEI0Cih+U8FI9CmbG
	 N3FgkGuZQPAx7Vcn1iqu0pZ8WnBNhU7NhEI+iCAUhyLRZUZ0KRI8ov1hhoGla3U/ZtGDG
	 CrYQ2yo3NeqjQTD4yvC9pTmlei/52aBjCI0+kRlRa1OiR28wouk2OlD9f8evjC195/R2O
	 96Zi3g1Ej7OEwm63yxkhjbJH/NhHZFlnsR2HukK5eeLIWKPnfb8PB0fKick/tTYlWtMBX
	 wLLzMzxjJe8YcX4XtES9T0UBQ2GLOwXmQX598xy9w0fp3RGiKdEUJnaMSvJSe8JQmRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iuvmeWhL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AD13606A336
	for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 02:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AD13606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iuvmeWhL
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f3f8e00920so7916785ad.1
        for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 18:15:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797387305; cv=none;
        d=google.com; s=arc-20260327;
        b=N3BW6Y+DQHMxp3MDA5l6Ugx7PKPqLqaUbaVCO3zqBC03hYIaeGV821LWX284hknk8B
         xJFx75gMYpEDjf1SHo7j08ffE3ATU7m+Ykzy7Bzuoxd5PANy3HYHIqPU39NdPab1DBEZ
         FigchZPuRfVv0OKUHvbhJ842P4Bqm7pnOcgO6rsYiX1ON+bV9rbf1r0sPjPW+VUeSMLo
         Y1Y2ZY5TtQQtFHWh2nxGC8iaCYZRnDyI6zBgJeW1VFyYe+OnUFPmtkRy0zMUtx0a1OjH
         +/gZHOcVSn4/Xz4yGbaaeMIRlGASTanmFzOfGZ+0ZfcS5jQs2riJC8iQ/9S9yzEJnkCk
         kaeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Q6MTHSKBok/bmiFfiuGsJglKSLHo952rPVrtAjI3IjE=;
        fh=uDB+HVCHfO53kiNhpOqSNBAfKoe1bUPeVuC0R8uUW38=;
        b=Mto6inynQUGkYcB2jWBbd3+cdohUJ/QY8DbQ/XEscPW8pW4yDXRW9b2JDzZ7VRXVCm
         Mb7BFTFS8dWyyrILpJo2OrL2bOQVNhJt6uxjcLO6YCHz/5j43elvjnMkgKqM1XFKAR/8
         G5LThKpSAV2V5YgmZxZViAZhyNBY9HoABuQYjq7hfYR+73YIeiaIyJfTZ0tItjbGstLG
         Bqvd80s7PBWb4UubwIhP+LeuT0Hz2QmZvdIefQMZgG7NQTMZaQo9APHAW19xCseRGZ3d
         tJF/4FyX2eXgiKdwUNsjaxaSLP3fpa1zP39rAp+Oy2hWXsBriAh9Q9+D1I0W1siwP2TO
         Z3bQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797387305; x=1797992105; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q6MTHSKBok/bmiFfiuGsJglKSLHo952rPVrtAjI3IjE=;
        b=iuvmeWhL9lrrISUYvtFUDN1Vif+5HlBG0kBUw5uKj/nP03OQT3ujyPuoWZhQs8sAcc
         2AZX+ww3tpf55HqJhMRNTgjA3NHR+aLRW3evGB6Yjry4wMZndiPq0KuLJ3xiLMupd2FW
         7eyibEA2Q7OmfmSlYc1p+m+fDklxiN9Dt/mSQk4+MO3h9fRTIqfuXyjOwIqTMXY7Fh+N
         GooerT9ZWH/Yiz7X0sq3N31Vl1jKw1p8gPQ5rhzOvEuWeAa/fB/tQfHF7nnTGoa1FkYX
         1twNDbrZ+ujYRlmUThFYRl8+8bnBpOEHAIL7CJ3rCRZEUpgYKHjzss7LbGFWQPjCWt1w
         LmMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797387305; x=1797992105;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q6MTHSKBok/bmiFfiuGsJglKSLHo952rPVrtAjI3IjE=;
        b=yCFaQYc8jZgb7GwhJagVdqhRbe3oplQnlXfRq4byNHpDrP99SPSok6/VUQaQs3yY1n
         I+StiXuN0g0PiWlFmK/S4P25omFlCjL3c7ESZtIZiQJ59PmFAwviT82AQ3IkxqjHlozU
         1gq30PVacPZbTKTClnhwQkwMfoz+/qHk/ModDW1hbjKXWUzadsN+5/dccD9dU2ht/kK4
         BtBtA+ARRiRVlYbVF8sphZCaseAS9xJbJNvxGhCKGMqFewyB6hCHsL5Ht4ATKKc04Qmf
         swWhCeVzJJ6cgv8BmpWqNKSY5Z4uvk8Gvtl1fZ5SBAJzyBbHCHnpruPQmAcG8yN8YMv5
         OGWA==
X-Gm-Message-State: AB4q+uG8QOwmfa2blcYk2aNG2mOGSNuj+w3ZoA9QGWEW0g8i/X55NYwC
	gQRHvIBZLjTue/vYhTOA+TilMonJm6S/EOBDeUwOFMsC7nZTZaLxP9dAtXNSnwqPTUx9lGHwafF
	RkWSpP0ycsw6WeX7AsrVDnMrlBIIodm0=
X-Gm-Gg: AZFdTZdZnYeir6gRFo5pa9LVfKBlMBx0keFWnhx0VhfXwLlINQTYU1uERhlsgwEPS9Q
	Atpc3v9DIOhLKR4MrDNXyYpurQEsvTZ3hnQzLu3Dgx5LCjJyIZaoGYVpcxzMOl5BwOJ8PYP+MAl
	FDwrrN0zxpl1n5x9DS0V9TRn9Imj5Wi0ubeLLsmZ+TIV1vAL7XKRYHs1jnv4jF6Zl3qDusB0NAL
	hksFm98AuP2IfUY1oJpvCmFvn9nvttO9Ue1np+RWt59ey5JZECqbOo3XxNl1VLIi9n/B9aNWgLr
	Krmq3Xd2H2cN0AX5EzuZrE22eUAWfjUARJr0fw1FLNSTU7D48u59YP9UZaeSsmEe0dEth23F9ZU
	4rPyvGWZMvvag0kPkL1U8cyMpaHnDYakR4hgEyDjHK7PPjhFy9BI49z54il8=
X-Received: by 2002:a17:903:110c:b0:2ef:db5d:59a6 with SMTP id
 d9443c01a7336-2f5213a9928mr5772815ad.23.1797387305188; Tue, 15 Dec 2026
 18:15:05 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215233634.1433248-1-derekjohn.clark@gmail.com>
 <20261215233634.1433248-6-derekjohn.clark@gmail.com> <sashiko-outbox-271638@kernel.org>
In-Reply-To: <sashiko-outbox-271638@kernel.org>
From: Derek John Clark <derekjohn.clark@gmail.com>
Date: Tue, 15 Dec 2026 18:14:53 -0800
X-Gm-Features: Aa3M54pTnVw6czkNd1m_-hXh1a20wSYcWRN5R1s4SOKsZfdgi4mZaXs-UOdLZkI
Message-ID: <CAFqHKTkLRp3ebacho_xorXKt6kgGVYG_+-L9-9YS+VvY8G=-mA@mail.gmail.com>
Subject: Re: [PATCH v2 5/6] HID: hid-lenovo-go-s: Use brightness_set_blocking
 for the RGB LED
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, 
	dmitry.torokhov@gmail.com, Jiri Kosina <jikos@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 3:50=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 6 potential
> issues to consider:
> - [High] HID: hid-lenovo-go-s: deadlock on led_access in
>   brightness_set_blocking()
> - [Medium] HID: hid-lenovo-go-s: UAF on set_brightness_work during
>   hid_gos_cfg_remove()
> - [Medium] HID: hid-lenovo-go-s: hid_gos_cfg_suspend() bypasses LED
>   suspend API
> - [Medium] HID: hid-lenovo-go-s: TOCTOU race on suspended in
>   mcu_property_out()
> - [Medium] HID: hid-lenovo-go-s: unlocked RGB state races with
>   brightness_set_blocking()
> - [Low] HID: hid-lenovo-go-s: -EBUSY on suspend causes LED dev_err()
>   spam
> --

Jiri,

I'll tackle these first thing tomorrow and send a v3. Should have
caught the deadlock. Sorry about the churn

- Derek
>
> commit 13194ab7504ef4d6314272ecb619f3754676208f
> Author: Derek J. Clark <derekjohn.clark@gmail.com>
>
> HID: hid-lenovo-go-s: Use brightness_set_blocking for the RGB LED
>
> This patch switches the RGB LED callback from brightness_set to
> brightness_set_blocking, guards profile updates with led_access, blocks
> MCU writes while suspended, and unregisters the LED classdev before
> closing HID on removal.
>
> > diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-=
s.c
> > index 3692d6d5d23b8..70b94649f7db3 100644
> > --- a/drivers/hid/hid-lenovo-go-s.c
> > +++ b/drivers/hid/hid-lenovo-go-s.c
>
> [ ... ]
>
> > @@ -472,6 +473,12 @@ static int mcu_property_out(struct hid_device *hde=
v, u8 command, u8 index,
> >       if (header_size + len > GO_S_PACKET_SIZE)
> >               return -EINVAL;
> >
> > +     /* The transport is closed while suspended and writes are not rep=
layed.
> > +      * Pairs with smp_store_release from hid_gos_cfg_suspend
> > +      */
> > +     if (smp_load_acquire(&drvdata->suspended))
> > +             return -EBUSY;
> > +
> >       guard(mutex)(&drvdata->cfg_mutex);
>
> [Severity: Medium]
> Can a sysfs caller slip past this suspended check and send a USB output
> report after hid_gos_cfg_suspend() returns?
>
> mcu_property_out() reads drvdata->suspended before taking cfg_mutex, and
> hid_gos_cfg_suspend() sets drvdata->suspended without taking cfg_mutex
> either.  Because suspend only drains gos_cfg_setup and
> set_brightness_work, a direct sysfs caller can still be in flight:
>
> CPU0                              CPU1
> rgb_effect_show()
>   mcu_property_out()
>     load(drvdata->suspended) =3D=3D 0
>                                   hid_gos_cfg_suspend()
>                                     store(drvdata->suspended, true)
>                                     cancel/flush works
>                                   hid_cease_io(usbhid)
>     lock(&drvdata->cfg_mutex)
>     hid_hw_output_report()
>       usb_interrupt_msg()  <-- I/O on suspended interface
>
> usbhid_output_report() does not check HID_SUSPENDED, so this submits a
> URB to a suspended interface after urbin is stopped, causing transfer
> errors or timeouts that arm orphan_ack_pending.  Checking and updating
> drvdata->suspended under cfg_mutex would close the window and drain
> in-flight sysfs calls before suspend returns.
>
> [ ... ]
>
> > @@ -1256,8 +1270,8 @@ static ssize_t rgb_profile_range_show(struct devi=
ce *dev,
> >       return sysfs_emit(buf, "1-3\n");
> >  }
> >
> > -static void hid_gos_brightness_set(struct led_classdev *led_cdev,
> > -                                enum led_brightness brightness)
> > +static int hid_gos_brightness_set_blocking(struct led_classdev *led_cd=
ev,
> > +                                        enum led_brightness brightness=
)
> >  {
> >       struct led_classdev_mc *led_mc =3D lcdev_to_mccdev(led_cdev);
> >       struct gos_cfg_drvdata *drvdata =3D container_of(led_mc, struct g=
os_cfg_drvdata, led_mc);
> > @@ -1268,34 +1282,34 @@ static void hid_gos_brightness_set(struct led_c=
lassdev *led_cdev,
> >  /* Pairs with smp_store_release from gos_cfg_setup */
> >       rgb_registered =3D smp_load_acquire(&drvdata->rgb_registered);
> >       if (!rgb_registered)
> > -             return;
> > -
> > -     if (brightness > led_cdev->max_brightness) {
> > -             dev_err(led_cdev->dev, "Invalid argument\n");
> > -             return;
> > -     }
> > +             return 0;
> >
> > -     index =3D drvdata->rgb_profile + 2;
> > -     u8 rgb_profile[6] =3D { drvdata->rgb_effect,
> > -                           led_mc->subled_info[0].intensity,
> > -                           led_mc->subled_info[1].intensity,
> > -                           led_mc->subled_info[2].intensity,
> > -                           brightness,
> > -                           drvdata->rgb_speed };
> > -
> > -     ret =3D rgb_cfg_call(drvdata->hdev, SET_RGB_CFG, index, rgb_profi=
le, 6);
> > -     switch (ret) {
> > -     case 0:
> > -             led_cdev->brightness =3D brightness;
> > -             break;
> > -     case -ENODEV: /* during switch to IAP -ENODEV is expected */
> > -     case -ENOSYS: /* during rmmod -ENOSYS is expected */
> > -             dev_dbg(led_cdev->dev, "Failed to write RGB profile: %i\n=
",
> > -                     ret);
> > -             break;
> > -     default:
> > -             dev_err(led_cdev->dev, "Failed to write RGB profile: %i\n=
",
> > -                     ret);
> > +     /* The early-return path of led_set_brightness queues an unclampe=
d value. */
> > +     brightness =3D min_t(enum led_brightness, brightness,
> > +                        led_cdev->max_brightness);
> > +
> > +     /* Compose and write as one step against multi_intensity stores. =
*/
> > +     scoped_guard(mutex, &led_cdev->led_access) {
>
> [Severity: High]
> Does taking led_cdev->led_access inside hid_gos_brightness_set_blocking()
> cause an ABBA deadlock with the LED core?
>
> Because brightness_set_blocking runs asynchronously from
> set_brightness_work on leds_wq, acquiring led_access here inverts the
> LED core's lock order whenever trigger_write() or brightness_store()
> flushes or cancels set_brightness_work while holding led_access:
>
> CPU0                              kworker (leds_wq)
> ----                              -----------------
> lock(&led_cdev->led_access)
>                                   set_brightness_delayed()
>                                     hid_gos_brightness_set_blocking()
> flush_work(&set_brightness_work)
>                                       lock(&led_cdev->led_access)
>
>  *** DEADLOCK ***
>
> CPU0: trigger_write() -> led_trigger_set() -> __led_trigger_set()
> kworker: set_brightness_delayed() -> hid_gos_brightness_set_blocking()
>
> Switching from one active trigger to another queues LED_OFF and
> immediately calls flush_work() under led_access, deterministically
> wedging both the caller and the ordered leds_wq workqueue system-wide.
>
> > +             index =3D drvdata->rgb_profile + 2;
> > +             u8 rgb_profile[6] =3D { drvdata->rgb_effect,
> > +                                   led_mc->subled_info[0].intensity,
> > +                                   led_mc->subled_info[1].intensity,
> > +                                   led_mc->subled_info[2].intensity,
> > +                                   brightness,
> > +                                   drvdata->rgb_speed };
>
> [Severity: Medium]
> Does composing rgb_profile here still race with rgb_profile_store() and
> hid_gos_light_event()?
>
> Now that brightness_store() and multi_intensity_store() return
> immediately after queuing set_brightness_work, a sequential userspace
> write followed by a profile change or attribute read runs concurrently
> with hid_gos_brightness_set_blocking() on leds_wq:
>
> CPU0                              kworker (leds_wq)
> rgb_effect_show()
>   rgb_cfg_call(GET_RGB_CFG, ...)
>                                   hid_gos_brightness_set_blocking()
>                                     read drvdata->rgb_effect
>   <irq> hid_gos_light_event()
>     overwrite all 6 RGB fields
>                                     read subled_info[] / rgb_speed
>                                     rgb_cfg_call(SET_RGB_CFG, ...)  <-- t=
orn
>
> Similarly, rgb_profile_store() updates drvdata->rgb_profile without
> synchronization against the profile writers.  Either race can send a
> torn 6-byte tuple or wrong profile slot index to the MCU and leave the
> driver's cached state out of sync with the device.
>
> > +             ret =3D rgb_cfg_call(drvdata->hdev, SET_RGB_CFG, index, r=
gb_profile, 6);
> > +             switch (ret) {
> > +             case -ENODEV: /* during switch to IAP -ENODEV is expected=
 */
> > +             case -ENOSYS: /* during rmmod -ENOSYS is expected */
> > +                     dev_dbg(led_cdev->dev, "Failed to write RGB profi=
le: %i\n",
> > +                             ret);
> > +                     return 0;
> > +             default:
> > +                     if (!ret)
> > +                             led_cdev->brightness =3D brightness;
> > +                     return ret;
> > +             }
> >       }
> >  }
>
> [Severity: Low]
> Will returning -EBUSY from mcu_property_out() while suspended cause the
> LED core to log errors for intentionally dropped writes?
>
> hid_gos_cfg_suspend() sets drvdata->suspended before flushing
> set_brightness_work, so any drained write returns -EBUSY here and
> triggers dev_err() in set_brightness_delayed_set_brightness().  -EBUSY
> also collides with the MCU reply timeout return in mcu_property_out(),
> so the two cases cannot be told apart here.
>
> [ ... ]
>
> > @@ -1673,6 +1687,12 @@ static void hid_gos_cfg_remove(struct hid_device=
 *hdev)
> >
> >       disable_delayed_work_sync(&drvdata->gos_cfg_setup);
> >       sysfs_remove_groups(&hdev->dev.kobj, top_level_attr_groups);
> > +     /* Drain queued LED work while the transport is still open. */
> > +     if (smp_load_acquire(&drvdata->rgb_registered)) {
> > +             /* Pairs with smp_load_acquire in hid_gos_brightness_set_=
blocking */
> > +             smp_store_release(&drvdata->rgb_registered, false);
> > +             devm_led_classdev_multicolor_unregister(&hdev->dev, &drvd=
ata->led_mc);
> > +     }
> >       hid_hw_close(hdev);
> >       hid_hw_stop(hdev);
> >       hid_set_drvdata(hdev, NULL);
>
> [Severity: Medium]
> Can a concurrent sysfs write re-queue set_brightness_work during
> devm_led_classdev_multicolor_unregister() and cause a use-after-free on
> drvdata?
>
> In led_classdev_unregister(), flush_work(&led_cdev->set_brightness_work)
> runs before device_unregister(led_cdev->dev), and multi_intensity_store()
> does not check LED_UNREGISTERING:
>
> CPU0                              CPU1
> hid_gos_cfg_remove()
>   led_classdev_unregister()
>     flush_work(set_brightness_work)
>                                   multi_intensity_store()
>                                     led_set_brightness()
>                                       queue_work(set_brightness_work)
>     device_unregister()
> hid_device_remove()
>   devres_release_group()  /* frees drvdata */
>                                   set_brightness_delayed()
>                                     test_and_clear_bit(work_flags)
>                                       <-- use-after-free
>
> Because brightness_set_blocking now queues work asynchronously,
> multi_intensity_store() returns immediately and devres frees drvdata
> before leds_wq executes set_brightness_delayed().
>
> [ ... ]
>
> > @@ -1830,7 +1856,17 @@ static int hid_gos_cfg_suspend(struct hid_device=
 *hdev)
> >       if (!drvdata)
> >               return -ENODEV;
> >
> > +     /* Drop queued LED writes before the USB core ceases I/O. There i=
s no
> > +      * replay protocol, so a write lost here stays out of the MCU unt=
il
> > +      * userspace writes it again.
> > +      */
> > +     smp_store_release(&drvdata->suspended, true);
> >       cancel_delayed_work_sync(&drvdata->gos_cfg_setup);
> > +     /* Not initialized until the LED is registered. Pairs with
> > +      * smp_store_release in cfg_setup.
> > +      */
> > +     if (smp_load_acquire(&drvdata->rgb_registered))
> > +             flush_work(&drvdata->led_mc.led_cdev.set_brightness_work)=
;
> >
> >       return 0;
> >  }
>
> [Severity: Medium]
> Should hid_gos_cfg_suspend() use led_classdev_suspend() (or set
> LED_CORE_SUSPENDRESUME) instead of flushing the private
> set_brightness_work field directly?
>
> Because LED_SUSPENDED is never set on led_cdev->flags, active software
> blinking via led_timer_function() or an attached LED trigger keeps
> re-queuing set_brightness_work after flush_work() returns, defeating the
> drain and causing repeated -EBUSY wakeups throughout suspend.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215233634.14=
33248-1-derekjohn.clark@gmail.com?part=3D5
