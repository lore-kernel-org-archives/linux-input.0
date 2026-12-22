Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947016;
	b=rppUMXzK9i2lhEBPW7o7boSPcO+4HbhqfS1MH8DR6jJAyV+z9RXAHsthma647Rk+zPtD
	 q3ujhLI8iYoXhFJMIg3uXEpBN2kHki/7v+Qo/u7q3KC/C+dbGRVWLlaQz4X1lUBEXYfFp
	 /Mox4IMl3bqRi6b5/N6/Yt53pEIbWKZadRvAzMg9mKdFga64kXlOarIc01oJxOrh3Jp/s
	 9DSl0fRgLVrqHtQa+ImWvz08SoRT2Qf2BfrvkN2DNbIzqPEX46a7CHZouwK9VpS+5uRv6
	 SJagBxwkhNSvP6CqVwPQAvdCqpEHmCBN/43pFidVe2YUQ4i7QNqGfsS3QP7NXehTdow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947016;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DM8ZFW8wZxSW2wOY5sSbrXYeM0SVIVwUoJSneZ3e/Yc=;
	b=M77BLIvxs6nB9Gh0Zj7NGh0j7qnjcHFVC4pIu6OX+joQOqqB5XaGcCSDdkkL0MTg0pMa
	 Zz/4dbrJwZohL4amLdLs8/E6Rht14DlUflBv9TfiK5lmr0YnMNnlIXxV16lgEjA+WLoC4
	 gsZiZlv/Xve6Y4qzftkGFBVUDDhgS7by6wX5ItMazwGvbvYAG8Lec2rAe17Q02Qmvc9/4
	 xHRHeJLfS8p/AgKwFUJf2IspKYKrW3yBswSDLlIDWmsSwH2PMRqLEpEl0oqWCv9TXkPn6
	 ulK3sPhL2LuKOBdt+4InCEoW27jvIGHHm+MtrrbnA6eLu578RU0QEWQ0IcGF9zL2pgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BRR4Pw9l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE9D9606A31A
	for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 13:43:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BRR4Pw9l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 260BF1F000D9;
	Tue, 22 Dec 2026 13:43:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797947016;
	bh=DM8ZFW8wZxSW2wOY5sSbrXYeM0SVIVwUoJSneZ3e/Yc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BRR4Pw9lakzYrlQzaJXaB3RYB5vtDxczxAyw9RKBvseDmKH90gdGqxbWHX0X1o/q1
	 qbQ7VC9e9ckV2ZSov5RSERYhGrIv/3MhkemmdcbRRtQXdAAzsXrrttGfwccE9ywB+K
	 xaA1bnv23yx1E7u3jOxNp+JPJ04YMlsPdDiEzf6i2mtiViR1uFRUlGvXvaOQp94+v0
	 Ry9DpEKxqgi01BMrQtnGDF3gWEQwsWIBK/GN3yX9aYxT4aUm9n2Ye7L2ytajsFzXMS
	 HwmFURaDzRKGdyHUNwF+dOEdCYT40M3jqUmGnHXtj0Z92RLSQMylnTJkQl7pnQOORS
	 SgURvImp5qVtQ==
Message-ID: <sashiko-outbox-284415@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] vt: Use a workqueue for LED events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sebastian Andrzej Siewior" <bigeasy@linutronix.de>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261221134318.sOfPiT5x@linutronix.de>
References: <6b259cc5.630be696.1b3e02.005b.GAE@google.com>
 <20261219063504.613-1-hdanton@sina.com> <aydchExTWvf8cxX4@google.com>
 <20261221134318.sOfPiT5x@linutronix.de>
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
Date: Tue, 22 Dec 2026 13:43:35 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] vt: keyboard_led_work queued on deprecated system_unbound_wq
- [Medium] vt: removed LED work exclusion races with activate and
  kbd_start()
- [Medium] vt: keyboard_led_handler() exposes inverted ~leds in global
  ledstate
- [Low] vt: keyboard_led_handler() comment contradicts removed pre-init
  deferral
--

commit 03ff9048462d4830192ea400a5185f2a2de044a5
Author: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

vt: Use a workqueue for LED events

This commit replaces keyboard_tasklet in drivers/tty/vt/keyboard.c with a
workqueue item (keyboard_led_work) queued on system_unbound_wq, and uses
READ_ONCE()/WRITE_ONCE() on ledstate instead of disabling the tasklet in
kbd_led_trigger_activate() and kbd_start().

> diff --git a/drivers/tty/vt/keyboard.c b/drivers/tty/vt/keyboard.c
> index 51d6d42519cfc..63b56b6884693 100644
> --- a/drivers/tty/vt/keyboard.c
> +++ b/drivers/tty/vt/keyboard.c

[ ... ]

> @@ -396,7 +396,7 @@ static void put_queue_utf8(struct vc_data *vc, u32 va=
lue)
>  /* FIXME: review locking for vt.c callers */
>  static void set_leds(void)
>  {
> -	tasklet_schedule(&keyboard_tasklet);
> +	queue_work(system_unbound_wq, &keyboard_led_work);
>  }

[Severity: Medium]
Should this use system_dfl_wq instead of system_unbound_wq (here and in
kbd_event() and kbd_init())?

workqueue_init_early() marks system_unbound_wq with __WQ_DEPRECATED, so
__queue_work() emits a pr_warn_once() deprecation warning whenever work is
enqueued on it.  Because kbd_init() unconditionally queues
keyboard_led_work during boot, every boot with CONFIG_VT enabled will hit
that warning.

[ ... ]

> @@ -1080,11 +1080,11 @@ static int kbd_led_trigger_activate(struct led_cl=
assdev *cdev)
>  {
>  	struct kbd_led_trigger *trigger =3D
>  		container_of(cdev->trigger, struct kbd_led_trigger, trigger);
> +	unsigned int local_led_state;
> =20
> -	tasklet_disable(&keyboard_tasklet);
> -	if (ledstate !=3D -1U)
> -		led_set_brightness(cdev, ledstate & trigger->mask ? LED_FULL : LED_OFF=
);
> -	tasklet_enable(&keyboard_tasklet);
> +	local_led_state =3D READ_ONCE(ledstate);
> +	if (local_led_state !=3D -1U)
> +		led_set_brightness(cdev, local_led_state & trigger->mask ? LED_FULL : =
LED_OFF);
> =20
>  	return 0;
>  }

[Severity: Medium]
Can removing tasklet_disable() here let a stale ledstate overwrite a newer
LED update from keyboard_led_handler()?

READ_ONCE() and WRITE_ONCE() prevent torn accesses, but they do not
serialize reading ledstate and applying it against keyboard_led_handler().
__led_trigger_set() adds led_cdev to trig->led_cdevs before invoking
kbd_led_trigger_activate(), while keyboard_led_handler() propagates the
new state before updating ledstate:

CPU0                                CPU1
__led_trigger_set()
  list_add_tail_rcu(...)
  kbd_led_trigger_activate()
    local =3D READ_ONCE(ledstate)
                                    keyboard_led_handler()
                                      kbd_propagate_led_state(..., S_new)
                                      WRITE_ONCE(ledstate, S_new)
    led_set_brightness(..., S_old)  <-- overwrites S_new with S_old

The LED is then left out of sync with the VT state.  During the initial
-1U transition, kbd_led_trigger_activate() can also read -1U after
keyboard_led_handler() has walked the trigger list and skip initializing
the LED altogether.

kbd_start() has the same race because kbd_connect() adds the handle to
kbd_handler.h_list before kbd_start() runs.  Concurrent execution with
keyboard_led_handler() can overwrite newer LED state and race on unlocked
led_classdev fields in led_set_brightness_nopm(), or interleave
input_inject_event() calls when LED triggers are disabled.

[ ... ]

> @@ -1286,14 +1286,14 @@ void vt_kbd_con_stop(unsigned int console)
>  }
> =20
>  /*
> - * This is the tasklet that updates LED state of LEDs using standard
> - * keyboard triggers. The reason we use tasklet is that we need to
> + * This is the workqueue function that updates LED state of LEDs using s=
tandard
> + * keyboard triggers. The reason we use workqueue is that we need to
>   * handle the scenario when keyboard handler is not registered yet
>   * but we already getting updates from the VT to update led state.
>   */

[Severity: Low]
Is this comment still accurate now that DECLARE_TASKLET_DISABLED() and
tasklet_enable() have been removed?

With DECLARE_WORK(), keyboard_led_work is immediately runnable if queued
before kbd_init() initializes kbd_led_triggers and registers kbd_handler.
No current boot path calls set_leds() before kbd_init() completes, so this
should not crash today, but the comment should either explain the actual
reason for using a workqueue or pre-init deferral should be preserved if
still intended.

> -static void kbd_bh(struct tasklet_struct *unused)
> +static void keyboard_led_handler(struct work_struct *dummy)
>  {
> -	unsigned int leds;
> +	unsigned int leds, local_led_state;
> =20
>  	scoped_guard(spinlock_irqsave, &led_lock) {
>  		leds =3D getleds();
> @@ -1301,13 +1301,14 @@ static void kbd_bh(struct tasklet_struct *unused)
>  	}
> =20
>  	if (vt_switch) {
> -		ledstate =3D ~leds;
> +		WRITE_ONCE(ledstate, ~leds);
>  		vt_switch =3D false;
>  	}
> =20
> -	if (leds !=3D ledstate) {
> -		kbd_propagate_led_state(ledstate, leds);
> -		ledstate =3D leds;
> +	local_led_state =3D READ_ONCE(ledstate);
> +	if (leds !=3D local_led_state) {
> +		kbd_propagate_led_state(local_led_state, leds);
> +		WRITE_ONCE(ledstate, leds);
>  	}
>  }

[Severity: Medium]
Can writing ~leds into global ledstate expose an inverted or sentinel
value to concurrent readers during kbd_propagate_led_state()?

With tasklet_disable() removed, kbd_led_trigger_activate(), kbd_start(),
and getledstate() can read ledstate while keyboard_led_handler() is
running or preempted inside kbd_propagate_led_state().  When leds is 0,
~leds equals -1U and causes kbd_led_trigger_activate() and kbd_start() to
skip updating the LED; when leds is non-zero, those paths apply inverted
LED state and KDGETLED via getledstate() returns inverted bits with the
upper bits set.

Keeping ~leds in local_led_state instead of writing it to global ledstate
would avoid exposing the transient value.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221134318.sOfP=
iT5x@linutronix.de?part=3D1
