Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796660602;
	b=AlsJPMECRAqzSL0hWyU4YIEDTJCZhy/Symm45DWgKtlWbDFleAAaF6+fzjwJaYgicLly
	 u9vgeYJm9hktOOj+MLx1OEIsTwA8mmTiofNnjI+DM0tZxKy4RXnOYGA+8MUF44dr3VqVk
	 ixDWMCeZ/rRrp9kjYd1ZDcd0pI/6o94hZm61x3VCUcJRMvhW9J84sq9G/OBCx20WPComD
	 gXE9gzmEHvuFXH2lcnCKgyq8hUuG8BQLVanThKbfMDGRh7sGdsaH5m5q699n1Aen/pRwc
	 e3farxVP6OcuiYWhdr2eXH2XA6pnkHyzO7F17QwzKOxg3d6RxzKB1OvIPqW46SoOUnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660602;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=SzxSuiiwHVaCNzFK9lWxYF9BBLpBQSnd7uiHhYuAkzM=;
	b=hXkwBuYZi/rhVcHn9yW6lUW3gvB3Dm7hft6FY1sS3aKOQfGBI4EkP3n9n8NaBRjkkqdT
	 HJ/8mFC3Lbwb6sS0YJrY0eyUgN6d4XY825bnp1uQ6AP1o8YSVI3HUnN8ovhZuH2j/EMlf
	 iSa3pzdw29W+I2J6ii/kLF11RUkAj2MhZaB9ruurY7khFICaYB4PdPxOFb2/UDnR+v3D2
	 SGTHVizPW1DwOhjcJvYG+xWF8zK3oqkQ1TSkDXlIXOxiyjhVjV/Dl9BagtZjT/WCoklel
	 tcUCdXeH3Ww6ABSpCWvxlpmXQ19tdpHnyKYB1Pzdnfvj23kq/B2ZX+dtTTPG+SJeXLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=WE9I2eca;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.12
Received: from sender6-op-o12.zoho.com (sender6-op-o12.zoho.com [165.173.180.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6362F606A69F;
	Mon,  7 Dec 2026 16:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6362F606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=WE9I2eca
ARC-Seal: i=1; a=rsa-sha256; t=1796660577; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=SdMq15fzpXtFPnvXCLa1XkksvtQ6wT9oGdevurc771gD7BPWQ2O8WeW+RrMok5Oxgf15HKyvXdzsA2IHEEVZABdwocxm8x18XVTNyyisBVBkoULN4JJ1qjlNvnWi5JsGBsbLl+4t5j998iYoaq61WXeXsK5UwmMSa+PBwrCcST4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796660577; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=SzxSuiiwHVaCNzFK9lWxYF9BBLpBQSnd7uiHhYuAkzM=; 
	b=gQIKguSAu2fKUHm+tfLfqnxv6QDZ3AFTsZE8gYl7yyHxG12l+QhZ9jK+BwJ/1YXxRktOmsJ45l7svWJb/slx2G56CNrCsLdaQ0icphaKRtCsW9udNmt7ESacjrSoAXNamd7XvX50XSxzUlGNiug4qlhekL0e6tGVlXNZwB5kVV4=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=WE9I2eca7qE9NOhXPUAdVOCqLK711wd4WOpvTbXNKNUZaAkDEQGVPbWY9KjpBWjSRCkSCLLm7ik+2u6KkUWW8IXFgYARNnWNFdsb1mS2ttWG4iH5oWePMBLcj4+aBklAwoNXQKVsAjYRSr3iOUuk9hajd4oxnt/NiaTkddWG+3JCvqiHDQx/27LCeV3k25qaMGoFfPfBvjejPMsiJquyOA670k5I0AJxDk5hn8QiRkFZ86Tm0JzmFISOmmnKu5XHtyrfiYpO7Ub7lqP49GB18QgTZP6nz4Sj6ax5pMyZkyhJ9nIOQAbL+ljqkcjwubn6aeGQMlGZRjDNu26XBxzybQ==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=SzxSuiiwHVaCNzFK9lWxYF9BBLpBQSnd7uiHhYuAkzM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796660574509665.5495477645344;
	Mon, 7 Dec 2026 08:22:54 -0800 (PST)
Message-ID: <fe88a6272ccc455e74f957fda74ba1e0fcaf70f3.camel@rong.moe>
Subject: Re: [PATCH 1/3] leds: class: Refuse sysfs writes once
 unregistration has started
From: Rong Zhang <i@rong.moe>
To: Adrian Ambrozewicz <aambrozewicz@nvidia.com>, Lee Jones
 <lee@kernel.org>,  Pavel Machek <pavel@kernel.org>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>, Hans de Goede
 <hansg@kernel.org>,  Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires
 <bentiss@kernel.org>, Corentin Chary	 <corentin.chary@gmail.com>, "Luke D.
 Jones" <luke@ljones.dev>, Denis Benato	 <denis.benato@linux.dev>, Ilpo
 =?ISO-8859-1?Q?J=E4rvinen?=	 <ilpo.jarvinen@linux.intel.com>, David Lee
 <david.lee@trailofbits.com>,  James Ye <jye836@gmail.com>, Armin Wolf
 <W_Armin@gmx.de>, Dominik 'Disconnect3d' Czarnota	
 <dominik.czarnota@trailofbits.com>, linux-input@vger.kernel.org, 
	platform-driver-x86@vger.kernel.org, linux-leds@vger.kernel.org, 
	sashiko-reviews@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
In-Reply-To: <20261207-leds-unregister-v1-1-aambrozewicz@nvidia.com>
References: <20260709101210.104975-1-david.lee@trailofbits.com>
		 <20260709103011.60FE51F000E9@smtp.kernel.org>
		 <20260723112813.GA3363113@google.com>
		 <20261207-leds-unregister-v1-0-aambrozewicz@nvidia.com>
		 <20261207-leds-unregister-v1-1-aambrozewicz@nvidia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 00:20:49 +0800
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

Thanks for working on this.

On Mon, 2026-12-07 at 15:04 +0100, Adrian Ambrozewicz wrote:
> led_classdev_unregister() removes the trigger and flushes
> set_brightness_work, but sysfs attributes stay writable until
> device_unregister(). Since commit 32360bf6a5d4 ("leds: Introduce ordered
> workqueue for LEDs events instead of system_wq"), brightness_store() does
> not flush the queued work, so a write in that window leaves work running
> after the driver frees the LED:
>=20
>   BUG: KASAN: slab-use-after-free in set_brightness_delayed+0x2e9/0x320
>   Workqueue: leds set_brightness_delayed
>   Freed by task 1:
>    devres_release_all
>    unbind_store
>   Last potentially related work creation:
>    brightness_store
>=20
> A trigger write then attaches a trigger nothing detaches from the freed
> LED. That part dates from commit c3bc9956ec52 ("[PATCH] LED: add LED
> trigger tupport"). David Lee posted an earlier fix [1].
>=20
> Make led_sysfs_is_disabled() report LED_UNREGISTERING too, and set the
> flag under led_access before removing the trigger: a write to a class
> store checking it either completed before, with its pending work drained
> during teardown, or fails with -EBUSY. The trigger core changes
> led_cdev->flags under trigger_lock alone, so take it too. Clear the flag
> on registration so re-registered LEDs accept writes.
>=20
> In QEMU on a v7.4-rc1 based tree, unbinding a test driver gave 646 KASAN
> reports in 300 cycles under brightness writers and at least 1902 under
> trigger writers before the log was cut; none in 300 cycles with this
> series.
>=20
> Fixes: 32360bf6a5d4 ("leds: Introduce ordered workqueue for LEDs events i=
nstead of system_wq")
> Fixes: c3bc9956ec52 ("[PATCH] LED: add LED trigger tupport")
> Cc: stable@vger.kernel.org # needs adjustments for <=3D 7.3
> Link: https://lore.kernel.org/linux-leds/20260709101210.104975-1-david.le=
e@trailofbits.com/ [1]
> Signed-off-by: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
> ---
>  drivers/leds/led-class.c | 17 +++++++++++++++--
>  include/linux/leds.h     |  5 +++--
>  2 files changed, 18 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/leds/led-class.c b/drivers/leds/led-class.c
> index c8529003dbe..1f69c3ddc2d 100644
> --- a/drivers/leds/led-class.c
> +++ b/drivers/leds/led-class.c
> @@ -557,6 +557,7 @@ int led_classdev_register_ext(struct device *parent,
>  =09=09}
>  =09}
> =20
> +=09led_cdev->flags &=3D ~LED_UNREGISTERING;
>  =09led_cdev->work_flags =3D 0;
>  #ifdef CONFIG_LEDS_BRIGHTNESS_HW_CHANGED
>  =09led_cdev->brightness_hw_changed =3D -1;
> @@ -604,6 +605,20 @@ void led_classdev_unregister(struct led_classdev *le=
d_cdev)
>  =09if (IS_ERR_OR_NULL(led_cdev->dev))
>  =09=09return;
> =20
> +=09/*
> +=09 * The attributes stay until device_unregister(): fence writes now.
> +=09 * flags is also written under trigger_lock alone.
> +=09 */
> +=09mutex_lock(&led_cdev->led_access);
> +#ifdef CONFIG_LEDS_TRIGGERS
> +=09down_write(&led_cdev->trigger_lock);
> +=09led_cdev->flags |=3D LED_UNREGISTERING;
> +=09up_write(&led_cdev->trigger_lock);
> +#else
> +=09led_cdev->flags |=3D LED_UNREGISTERING;
> +#endif
> +=09mutex_unlock(&led_cdev->led_access);

This can be simplified with scoped_guard(), i.e.,

=09scoped_guard(mutex, &led_cdev->led_access) {
#ifdef CONFIG_LEDS_TRIGGERS
=09=09scoped_guard(rwsem_write, &led_cdev->trigger_lock)
#endif
=09=09=09led_cdev->flags |=3D LED_UNREGISTERING;
=09}

Thanks,
Rong

> +
>  #ifdef CONFIG_LEDS_TRIGGERS_HW_CHANGED
>  =09if (led_cdev->flags & LED_TRIG_HW_CHANGED)
>  =09=09disable_work_sync(&led_cdev->trigger_hw_changed_work);
> @@ -616,8 +631,6 @@ void led_classdev_unregister(struct led_classdev *led=
_cdev)
>  =09up_write(&led_cdev->trigger_lock);
>  #endif
> =20
> -=09led_cdev->flags |=3D LED_UNREGISTERING;
> -
>  =09/* Stop blinking */
>  =09led_stop_software_blink(led_cdev);
> =20
> diff --git a/include/linux/leds.h b/include/linux/leds.h
> index beaf2399306..ba817a5794a 100644
> --- a/include/linux/leds.h
> +++ b/include/linux/leds.h
> @@ -468,11 +468,12 @@ const char *led_get_color_name(u8 color_id);
>   * led_sysfs_is_disabled - check if LED sysfs interface is disabled
>   * @led_cdev: the LED to query
>   *
> - * Returns: true if the led_cdev's sysfs interface is disabled.
> + * Returns: true if the led_cdev's sysfs interface is disabled, or if th=
e
> + * led_cdev is being unregistered.
>   */
>  static inline bool led_sysfs_is_disabled(struct led_classdev *led_cdev)
>  {
> -=09return led_cdev->flags & LED_SYSFS_DISABLE;
> +=09return led_cdev->flags & (LED_SYSFS_DISABLE | LED_UNREGISTERING);
>  }
> =20
>  /*
>=20
> base-commit: 5d3bdf40e316f47e7e3f8220b97bbec658852a96
