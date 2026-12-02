Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245048;
	b=P+YTtj3Q6hSV1llXw4ESB9BIQ6bEswX0w4e5E7GbHUrZwYAsr+b3WBBgSNP/n88/kpuA
	 LQZ+kZhwOGF7hJMr9Npgxrqd4z0QVOVQUwl1GW1SHQaSOqvmsK9jAlPLQa0sYe4TN3CX1
	 tqjMQFXStPLf3+EOQLUUXmleNTM/2UZxsfEmAcKpXWrpKt/K3wuCQIl9qo9ELX+Dq8pJZ
	 j4PMW2PJ7btDZUYWoD8OOtwdcB/aOb2pGDqPemzk39xxKp4d5Ky7GAoHz0PbuiqhGPWxd
	 Tjm3H217QtmT3mAjqqO8fYFgfzCJ1hM3ienaWc4QuSu/WQJXjjOB8Fw0eKTL4WtdBZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245048;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1SILex8bPLLFyUnQW/6XzIQjvpd32W8dDwY8lY08D88=;
	b=DH6H2Ap3GTJRdpqlRK1PPxPQaCXHUR0epcFF6SPbdGT9kUAyye/ACN2ucXsaNHs2AzSH
	 oBhb4xjwpQaIyL21Vt7X+WD8URPKeroQp7FNK6hJcwTHq1KOapQQ991cXmXB7bqs+3Adb
	 cmihreJZjDAFCuEoiJJIYS3lRS1AYAMEw8hsYcNj3NRSwuxBwj/W9SOjXUveSv40GVcrS
	 4PVp8RUhDZAXuVLmxlEIM+u4HqmXMwVoqYgKD1G1Qac/hcLVJ43NkDjjbzrAijXzVqZqP
	 D88hp08cQLnXQdecQvZVv7PI+K18DyRpmLmWLNXccCXamJHsYwneQBTFeWVhKP1ZIAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Hof/nqFm";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38900606A335
	for <linux-input@vger.kernel.org>; Wed,  2 Dec 2026 20:57:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hof/nqFm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EADD1F00930
	for <linux-input@vger.kernel.org>; Wed,  2 Dec 2026 20:57:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796245047;
	bh=1SILex8bPLLFyUnQW/6XzIQjvpd32W8dDwY8lY08D88=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Hof/nqFmFjY2la4LTUd+TbGovSXkrhVfUVHqq28IQyh8IQZS0+v8Fm01VNSv92Txd
	 esSrapTpBqxhIDa8rXIOdwuq1StnO81AW6bDxzAJ6H+lwiX2m01NPYkq2LwrH7lydZ
	 mF58vUNx0S3joSZHY4a8dhiku+bGwayxwNBgT8djMmrjTr6BPcvbhwnxwIsgKg19ML
	 l7ewMlLro6tP6+7ysM2QOwAroliqyfM7i5XwlcQXqxjfoERjihrvsXERwfnwyU4T2X
	 BfG84E5xK6CE45uWHWRhUUMVcFSNWKbRxp3edRlERCnU/9QAnB8DfzznM0GmXnhPDk
	 JwLH34HU6RIZg==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c10dc41270so14014981e87.2
        for <linux-input@vger.kernel.org>; Wed, 02 Dec 2026 12:57:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEFcFv5yobnuskq6/pN8gNvtVs3jYgygLGxpn7HJ4czgfatPPuai8z96iw8QYtMoT0owx1mie/OGdhhQQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9GYvCewoobbEykNdVuLeC6/cU0wHMaAbdovrtPiS1ufe3kfdY6
	Ek/8tWpNOaFvFK+tM6VIM9UryqMO3XcM0X2qeyBIFk6oPU09exadhmFmIxnqhyZaxsO55IgTQgN
	7z18dTfIJ4yAgjpfwX9qcNYzYDZWjbf0=
X-Received: by 2002:a05:6512:1189:b0:5c0:465:3fb2 with SMTP id
 2adb3069b0e04-5c1bc691013mr11138019e87.3.1796245045562; Wed, 02 Dec 2026
 12:57:25 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <8497d7101dc7524be91edbaa5a9face5@gmail.com> <20261128232509.3175087-1-ragaprasanth@gmail.com>
In-Reply-To: <20261128232509.3175087-1-ragaprasanth@gmail.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Wed, 2 Dec 2026 21:57:13 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0hTyimDcuAjesKULt-fp4Z-fb4bC5fQoVNmA_wrfF8PKw@mail.gmail.com>
X-Gm-Features: Aa3M54rktqxJPK21gtFVcBkechLX8jl6JEGKVbAVAWURQqlgs4s2b55qR9Pk-_Y
Message-ID: <CAJZ5v0hTyimDcuAjesKULt-fp4Z-fb4bC5fQoVNmA_wrfF8PKw@mail.gmail.com>
Subject: Re: [PATCH] PM: wakeirq: Clear driver wake IRQs on unbind
To: Prasanth R <ragaprasanth@gmail.com>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Danilo Krummrich <dakr@kernel.org>, 
	Johan Hovold <johan@kernel.org>, Pavel Machek <pavel@kernel.org>, Len Brown <lenb@kernel.org>, 
	Hans de Goede <hansg@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Support Opensource <support.opensource@diasemi.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Paul Cercueil <paul@crapouillou.net>, 
	Frank Li <Frank.Li@nxp.com>, Marco Felsch <m.felsch@pengutronix.de>, driver-core@lists.linux.dev, 
	linux-pm@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-rtc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 12:25=E2=80=AFAM Prasanth R <ragaprasanth@gmail.com=
> wrote:
>
> A wake IRQ set up by a driver with dev_pm_set_wake_irq() or
> dev_pm_set_dedicated_wake_irq() stays attached to the device after the
> driver is unbound, unless the driver or its bus clears it. Many drivers
> don't, and unlike the I2C core, the platform and SPI buses don't either.
> When the driver is bound again, dev_pm_set_wake_irq() warns "wake irq
> already initialized" and returns -EEXIST. The same happens when probe
> fails after setting the wake IRQ, for example with -EPROBE_DEFER.
>
> Mark a wake IRQ that is set while a driver is bound, and clear it in
> device_unbind_cleanup(), which runs on unbind and after a failed probe.
> Wake IRQs set up without a driver, like the PCI WAKE# IRQ set when the
> device is registered, stay in place.
>
> Drivers and buses that already clear the wake IRQ, directly or with
> devm_pm_set_wake_irq(), are not affected: it is gone by then.
>
> Tested on an i.MX6Q SABRE-SD: the snvs RTC and power key drivers can be
> unbound and bound again through sysfs without changes to the drivers.
>
> Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> Link: https://lore.kernel.org/r/20261125072026.2997493-1-prasanth.r@lineo=
.co.jp
> Signed-off-by: Prasanth R <prasanth.r@lineo.co.jp>

Applied a 7.5 material with one non-essential change below.

> ---
> Dmitry suggested doing this in the driver core instead of in each
> driver [1].
>
> - It fixes rebinding of the platform and SPI drivers in [1], for
>   example rtc-snvs and snvs_pwrkey, which I tested.
> - Only wake IRQs set while a driver is bound are cleared. The PCI
>   WAKE# IRQ, set in pci_device_add(), is kept.
> - I checked all 64 callers of the wake IRQ setters. None sets a wake
>   IRQ on another device that has its own driver.
> - Wakeup sources from device_init_wakeup() are not changed. Drivers
>   that check its return value, like rtc-atcrtc100, still need
>   devm_device_init_wakeup() to bind again.
>
> I'm holding v2 of [1] until this is decided.
>
> [1] https://lore.kernel.org/r/20261125072026.2997493-1-prasanth.r@lineo.c=
o.jp
>
> I used an AI assistant (Claude) to find this and write the change.
>
>  drivers/base/dd.c            |  1 +
>  drivers/base/power/power.h   |  3 +++
>  drivers/base/power/wakeirq.c | 22 +++++++++++++++++++++-
>  3 files changed, 25 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/base/dd.c b/drivers/base/dd.c
> index 521232519..06ebe7ee8 100644
> --- a/drivers/base/dd.c
> +++ b/drivers/base/dd.c
> @@ -596,6 +596,7 @@ static void device_unbind_cleanup(struct device *dev)
>         if (dev->driver->p_cb.post_unbind_rust)
>                 dev->driver->p_cb.post_unbind_rust(dev);
>         devres_release_all(dev);
> +       dev_pm_clear_driver_wake_irq(dev);
>         arch_teardown_dma_ops(dev);
>         kfree(dev->dma_range_map);
>         dev->dma_range_map =3D NULL;
> diff --git a/drivers/base/power/power.h b/drivers/base/power/power.h
> index 8823aceea..e8b7611ec 100644
> --- a/drivers/base/power/power.h
> +++ b/drivers/base/power/power.h
> @@ -30,6 +30,7 @@ extern u64 pm_runtime_active_time(struct device *dev);
>                                          WAKE_IRQ_DEDICATED_MANAGED | \
>                                          WAKE_IRQ_DEDICATED_REVERSE)
>  #define WAKE_IRQ_DEDICATED_ENABLED     BIT(3)
> +#define WAKE_IRQ_DRIVER_BOUND          BIT(4)

I've renamed this new flag to WAKE_IRQ_CLEAR_ON_UNBIND.

Thanks!

>
>  struct wake_irq {
>         struct device *dev;
> @@ -44,6 +45,7 @@ extern void dev_pm_enable_wake_irq_check(struct device =
*dev,
>                                          bool can_change_status);
>  extern void dev_pm_disable_wake_irq_check(struct device *dev, bool cond_=
disable);
>  extern void dev_pm_enable_wake_irq_complete(struct device *dev);
> +void dev_pm_clear_driver_wake_irq(struct device *dev);
>
>  #ifdef CONFIG_PM_SLEEP
>
> @@ -90,6 +92,7 @@ static inline void pm_runtime_early_init(struct device =
*dev)
>  static inline void pm_runtime_init(struct device *dev) {}
>  static inline void pm_runtime_reinit(struct device *dev) {}
>  static inline void pm_runtime_remove(struct device *dev) {}
> +static inline void dev_pm_clear_driver_wake_irq(struct device *dev) {}
>
>  static inline int dpm_sysfs_add(struct device *dev) { return 0; }
>  static inline void dpm_sysfs_remove(struct device *dev) {}
> diff --git a/drivers/base/power/wakeirq.c b/drivers/base/power/wakeirq.c
> index ad23f0fa5..6280c007c 100644
> --- a/drivers/base/power/wakeirq.c
> +++ b/drivers/base/power/wakeirq.c
> @@ -30,6 +30,10 @@ static int dev_pm_attach_wake_irq(struct device *dev, =
struct wake_irq *wirq)
>                 return -EEXIST;
>         }
>
> +       /* The driver core clears this wake IRQ when the driver goes away=
 */
> +       if (dev->driver)
> +               wirq->status |=3D WAKE_IRQ_DRIVER_BOUND;
> +
>         dev->power.wakeirq =3D wirq;
>         device_wakeup_attach_irq(dev, wirq);
>
> @@ -106,6 +110,22 @@ void dev_pm_clear_wake_irq(struct device *dev)
>  }
>  EXPORT_SYMBOL_GPL(dev_pm_clear_wake_irq);
>
> +/**
> + * dev_pm_clear_driver_wake_irq - Clear a wake IRQ set while a driver wa=
s bound
> + * @dev: Device entry
> + *
> + * Called by the driver core after a driver is unbound or fails to probe=
.
> + * Wake IRQs set up without a driver, for example by the bus when the de=
vice
> + * is registered, stay in place.
> + */
> +void dev_pm_clear_driver_wake_irq(struct device *dev)
> +{
> +       struct wake_irq *wirq =3D dev->power.wakeirq;
> +
> +       if (wirq && (wirq->status & WAKE_IRQ_DRIVER_BOUND))
> +               dev_pm_clear_wake_irq(dev);
> +}
> +
>  static void devm_pm_clear_wake_irq(void *dev)
>  {
>         dev_pm_clear_wake_irq(dev);
> @@ -209,7 +229,7 @@ static int __dev_pm_set_dedicated_wake_irq(struct dev=
ice *dev, int irq, unsigned
>         if (err)
>                 goto err_free_irq;
>
> -       wirq->status =3D WAKE_IRQ_DEDICATED_ALLOCATED | flag;
> +       wirq->status |=3D WAKE_IRQ_DEDICATED_ALLOCATED | flag;
>
>         return err;
>
> --
> 2.43.0
>
>
