Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656353;
	b=jFimJmYPn5/C/a4GII1wRHISAXXI/MldtkCoXR9F9U+1MEiVWtK50ZXP/jbiqurl0KuP
	 dtj83yjIlrjdJOLDJx9+slLTp/DfvCtX4a2AP2XD7mnWMeg6zHlh1+4D19bdxJjminY2r
	 4tj5/2doJzeqrx4fmlDy3ofL9D/l5nNxnGx//05JM0F20oQGbviiCU4Gd4uPgop2+SlRg
	 mdRYOb+Rl42tm1Oi67DKIQ4qKyu7UGZHhtJ8r6i8n0PeSJbTEMdb1u5gbdaOK6xhlOC0i
	 thOcYRLwm36LgdQLS200C7YE+xd3lisclfzfRoAun8Ikp2MQs6hfQu7HQzOWBqZSsOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656353;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=8rM1YG9NYridQcJuYN6h+sXO6heNK4VwgKxUyPqP0C8=;
	b=rtQxLVuvkF2QeVwkcgCLoisIsenV9B82NigFlMPL7VzE4oCZy4aO0IP5vo/5XDObv4pW
	 vgynWXkGa4Ke+kwzUi8F2+t6vy4gdLheLV/Y6L7+pc5xOHJmVcoDFtygJROQcbDz8+on3
	 LRKjgCL/aKKm8mdRwmbdoqqqZJpx+eOKuAXnSM6NahXN3VQQ2jBwHb8TOIwL4uI++JCt5
	 uFz9Y9+y2jvQ2/tfAgD+X+coTBynxxpL1oetSed6qAww+veJYXhuC1yFMTUAoyr8Isw9X
	 jIBnE9EGIvAXBHPVmrCJ1MnBlvMMQSOaLzDN15A5xLHgNRO3nlkVYmt3Tvy4iTdUAhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=momicCYM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E91D3606A687;
	Mon,  7 Dec 2026 15:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=momicCYM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47CD31F00A17;
	Mon,  7 Dec 2026 15:12:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656352;
	bh=8rM1YG9NYridQcJuYN6h+sXO6heNK4VwgKxUyPqP0C8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=momicCYMiUfe5+w6frFYgIYIvhF3somDsYNOlqfwh1EHdbpOE8Yb8nHsBUZDCCB7x
	 Q0rWg8Dz6oYl1I4CTLSg/kv+C8gydoRg+K+eiRCDD5XX/HrgLpLWH1ZDF8uZ+RY2Ic
	 PoyuObh+I6+l4xvpPlXl5y2K5DW2AjXqgRgd/2QkTksmNLYGGV8IwmhdiLBv2cyA0u
	 7CEVukZupK4Kdaflq2D1mxuUjJJb2mEWbAVVXi3jB0Q9sEEM5IPtly/oEfY5Dxpab8
	 GhjcWBeoh6Vk3x1mCAImTRp32azG8oxt1T8pIjTvDF0QjxHAZZrr1zPupk2KR3g8Tn
	 1bE1bRrhEvF0Q==
Message-ID: <sashiko-outbox-254323@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] leds: trigger: Do not attach a trigger to an LED
 being unregistered
Reply-To: sashiko-reviews@lists.linux.dev
To: "Adrian Ambrozewicz" <aambrozewicz@nvidia.com>
Cc: linux-input@vger.kernel.org, linux-leds@vger.kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org
In-Reply-To: <20261207-leds-unregister-v1-3-aambrozewicz@nvidia.com>
References: <20260709101210.104975-1-david.lee@trailofbits.com>
 <20260709103011.60FE51F000E9@smtp.kernel.org>
 <20260723112813.GA3363113@google.com>
 <20261207-leds-unregister-v1-0-aambrozewicz@nvidia.com>
 <20261207-leds-unregister-v1-3-aambrozewicz@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 15:12:31 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] leds: trigger: unnecessary RMW of led_cdev->flags during
  unregistration
--

commit 64587cc7b64879c15467b318c9e8e7545c7faa1b
Author: Adrian Ambrozewicz <aambrozewicz@nvidia.com>

leds: trigger: Do not attach a trigger to an LED being unregistered

This commit rejects attaching a non-NULL trigger in __led_trigger_set()
with -ENODEV once LED_UNREGISTERING is set, and clears
LED_INIT_DEFAULT_TRIGGER before returning.

Link: https://lore.kernel.org/linux-leds/20260821-leds-trigger-hw-changed-v=
5-8-3e00d6c4a936@rong.moe/

> diff --git a/drivers/leds/led-triggers.c b/drivers/leds/led-triggers.c
> index f16603b5ff44f..8cd85f7ebca20 100644
> --- a/drivers/leds/led-triggers.c
> +++ b/drivers/leds/led-triggers.c
> @@ -245,6 +245,13 @@ static int __led_trigger_set(struct led_classdev *le=
d_cdev, struct led_trigger *
>  	const char *name;
>  	int ret;
> =20
> +	/* A trigger attached while unregistering could outlive the LED. */
> +	if (trig && (led_cdev->flags & LED_UNREGISTERING)) {
> +		/* No activate() will consume it. */
> +		led_cdev->flags &=3D ~LED_INIT_DEFAULT_TRIGGER;
> +		return -ENODEV;
> +	}

[Severity: Low]
Can this clear of LED_INIT_DEFAULT_TRIGGER cause a KCSAN data race on
led_cdev->flags during unregistration?

CPU0                            CPU1
led_classdev_unregister()
  flags |=3D LED_UNREGISTERING
  (unlocks led_access,
   trigger_lock)
                                led_trigger_register()
                                  down_write(&led_cdev->trigger_lock)
                                  led_match_default_trigger()
                                    flags |=3D LED_INIT_DEFAULT_TRIGGER
  if (!(led_cdev->flags & ...))   __led_trigger_set()
                                    flags &=3D ~LED_INIT_DEFAULT_TRIGGER
                                      <-- data race on led_cdev->flags

While led_cdev remains on leds_list, led_classdev_unregister() reads
led_cdev->flags without trigger_lock.  A concurrent led_trigger_register()
only holds trigger_lock and mutates led_cdev->flags twice (setting and
clearing LED_INIT_DEFAULT_TRIGGER), triggering KCSAN data-race reports.

Since led_match_default_trigger() is the only caller that sets
LED_INIT_DEFAULT_TRIGGER and already holds trigger_lock, checking
LED_UNREGISTERING there before setting the bit would avoid both writes
during teardown and remove the need to clear it here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-leds-unreg=
ister-v1-0-aambrozewicz@nvidia.com?part=3D3
