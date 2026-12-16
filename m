Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438539;
	b=UOZprvtippy4TE3DyCP27oayCF9FJwnx8e79QVD4WGNiFyV3WiWTDaH3kVAFE9Avn/2U
	 ogCUIw3+NGInVAVklg0XGw1qKNUaHWlqrudBMg0BM2C7MiyL/4Ym25LbMl4/gxtR5YcQb
	 wiulnOlUqqhP/ynku85Ee5S5+Bjei3p69gNZnlt91KCRDsdLQRaTQQ3TI9b6sp7gG4qam
	 9dOBZkCFJNYNX7rAo5tbmJjvVPQVxxmCN0ULcT0DxpygtCpD820kBxAShVJDpJhUObcXe
	 YUUsQWKE+aHP4c9SKfXdxlzN9LF2VPQ99+K/j4G0M+XYTtqTuovCbPcu8G0XjewIdfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438539;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lMWmKYX6pratBeU844heeyJDh00Uo1a+Nh7ZFDbEGF8=;
	b=Wsrg88tRiiSIa06Az1YwV6bmbrDHuchfF7U7Sf/ywpTDht/k/sPlJj4swrgUBB8k4IX0
	 3QEaw/TaCHrsdE6bcr7PWhy++edL+uIIraBua+lEuRQWtRDEbQG9TkxflYJ07wGLagP34
	 psqTH5Bj4DIa+uyybe0iSxgXOHq6QJ2/5zf++Vp3LAxr/cKuoJyfRcNP4pVHRU3qZKzRz
	 Sdk75meQHbNRnCgnPjhndD0dlqj2Ctz/djT7lNG4zt4ULg3YpFawUpCyGUNLZs0SrJN65
	 gbEbFjdA/VGvz1eaYIDH9fzO82tUgZ+xpO0I3U0v6Ter/we/B9RJfczzRmDO6Wc/+/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dt92a8id;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22A74606A320;
	Wed, 16 Dec 2026 16:28:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dt92a8id
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A11531F01565;
	Wed, 16 Dec 2026 16:28:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438538;
	bh=lMWmKYX6pratBeU844heeyJDh00Uo1a+Nh7ZFDbEGF8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Dt92a8idAWVg3Dm4OsPIlNC6R1ZNo6dM6UkVyJcf9xu9ao1l2Q8sGxJ7HBarg+g62
	 DspW+M7qb0gyMJERm4ARzemX/3m3nr/SpqXbf5K4ae1k0BGu0QAIOu4Ot0gAEM5p41
	 u/sltkWxYulTg0mAbIZE2xXOuduBsPaUkU+H8SF/fuIfdjGFUMBEOCpPQoN9FXz0ei
	 7IU2/cd/F2FaDB7Rc5graq+v5YeI3EmAFIhgsd0m98/Ol4sY+zVq0JzM3XhRojo/0t
	 1tOEE2vNPFixvUzlRw5P02Te3sVOr64sxffO0K48kcQy3WJTzSkf7V49tP6sqbJW0L
	 +AQ7wb57+JTAg==
Message-ID: <sashiko-outbox-273474@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] vt: keyboard: only set the LEDs of the keyboard being
 started
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zixun LI" <admin@hifiphile.com>
Cc: linux-serial@vger.kernel.org, linux-input@vger.kernel.org, linux-leds@vger.kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org
In-Reply-To: <20261216161551.1120431-2-admin@hifiphile.com>
References: <2026121639-surrender-nimbly-dc51@gregkh>
 <20261216161551.1120431-1-admin@hifiphile.com>
 <20261216161551.1120431-2-admin@hifiphile.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 16:28:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] vt: kbd_update_leds_helper() accesses private LED trigger
  internals directly
--

commit 56ec19458097720f560330972d02fa2950e7eb35
Author: Zixun LI <admin@hifiphile.com>

vt: keyboard: only set the LEDs of the keyboard being started

This commit changes kbd_update_leds_helper() to update only the LEDs whose
class device belongs to the started input device, instead of firing the
keyboard LED triggers for all keyboards.

> diff --git a/drivers/tty/vt/keyboard.c b/drivers/tty/vt/keyboard.c
> index 51d6d42519cfc..d3a847d227d8c 100644
> --- a/drivers/tty/vt/keyboard.c
> +++ b/drivers/tty/vt/keyboard.c
> @@ -1133,12 +1133,36 @@ static void kbd_propagate_led_state(unsigned int =
old_state,
>  	}
>  }
> =20
> +/*
> + * Set the LEDs of the keyboard behind @handle, and only those: the LEDs=
 of
> + * the other keyboards may be driven by someone else (a display server) =
and
> + * must not be reset to the VT state when this one is started.
> + */
>  static int kbd_update_leds_helper(struct input_handle *handle, void *dat=
a)
>  {
>  	unsigned int led_state =3D *(unsigned int *)data;
> +	struct kbd_led_trigger *trigger;
> +	struct led_classdev *led_cdev;
> +	int i;
> =20
> -	if (test_bit(EV_LED, handle->dev->evbit))
> -		kbd_propagate_led_state(~led_state, led_state);
> +	if (!test_bit(EV_LED, handle->dev->evbit))
> +		return 0;
> +
> +	rcu_read_lock();
> +	for (i =3D 0; i < ARRAY_SIZE(kbd_led_triggers); i++) {
> +		trigger =3D &kbd_led_triggers[i];
> +
> +		list_for_each_entry_rcu(led_cdev, &trigger->trigger.led_cdevs,
> +					trig_list) {
> +			if (led_cdev->dev->parent !=3D &handle->dev->dev)
> +				continue;
> +
> +			led_set_brightness(led_cdev,
> +					   led_state & trigger->mask ?
> +						LED_FULL : LED_OFF);
> +		}
> +	}
> +	rcu_read_unlock();

[Severity: Low]
Should kbd_update_leds_helper() traverse trigger->trigger.led_cdevs and
led_cdev->trig_list directly outside drivers/leds/?

No other caller outside drivers/leds/ accesses these fields, and open-coding
the RCU traversal couples drivers/tty/vt/keyboard.c to internal LED trigger
locking.

With Cc: stable@vger.kernel.org and Fixes: 5235552273e6 ("tty/vt/keyboard:
define LED triggers for VT LED states"), backporting this before commit
2a5a8fa8b231 ("leds: trigger: use RCU to protect the led_cdevs list") would
compile without taking leddev_list_lock, risking a use-after-free.

Could drivers/leds/led-triggers.c expose a parent-filtered or callback-based
trigger event helper to keep led_cdevs traversal inside drivers/leds/?

Also, drivers/tty/vt/keyboard.c does not directly include linux/rcupdate.h =
or
linux/rculist.h for rcu_read_lock(), rcu_read_unlock(), and
list_for_each_entry_rcu().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216161551.1120=
431-2-admin@hifiphile.com?part=3D1
