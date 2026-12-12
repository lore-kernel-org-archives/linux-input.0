Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074861;
	b=jpMFmPHtQJ3Q/RapWYujhagN3vor2HC1OVYiPt7zr0fmOKrY0OgYdokJO+d3DwqbwtoM
	 Pf1i5wascTIYMQQU8ciiQfPQAoAsvwLkacel2Qq0eIvfn1EqzTITKvU27IyMngZpNgbsn
	 8hi8lwuts6jtq/IMpZ1O9XHgJnpMjqhs+/FMERZICpcYzJcziccSE2Is6EtNGx+NyjFKB
	 CZBuhHeCk/INwmHXWcbB2Bh5Uf7AcARdszohdd2Fuvt5AMnLYRy3vNeQ5c+vrDGiV+jIS
	 Yl9zil5qn3PF29PynUrvGXhOAdx9CKw2/pveL5HrFmv+g3178esj0qweLwiIfqaAmQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074861;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BKKpzjl7zUgU9l9fmLCEiKv991KWT7l3fT/XexhcKBc=;
	b=qFDRacbo5ENhMpKfPzr+5VP8SJHinhrzOP6EFnGqQ2SVDjAdpNWJlTIha/+QoN7JTUEm
	 LS9Pq1cMI684sNjOduIUQozK2klD+RFSiaZIPsWV+Fj/bn8f9zKzN+zjLCyWK7E+7GD71
	 o8nFt5QtXnsCKNG0K7lJeZsv0i+4NETpdgfwrcGAfJI5KdfXAxUow1+c3t/7L73iJr/GK
	 GEYt3TwYxVJKXCj9SVssFgajeAZP0xMqhy7NCxV6hrQO7xUEDnDNuAcXpjkR1xbI9zmHP
	 MYgJZn+b8dxVmb/8OHFAsbtzWM6keTWUs++PAAupRRg1RM90gw1UR5kCIpXkQ97Sydw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O49Nwo/T";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA031606A31D;
	Sat, 12 Dec 2026 11:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O49Nwo/T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49E841F00936;
	Sat, 12 Dec 2026 11:27:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797074861;
	bh=BKKpzjl7zUgU9l9fmLCEiKv991KWT7l3fT/XexhcKBc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O49Nwo/TBxLC6Qiju7V3m1Eezh07w4/bFBpQqJMg+2KrhOth6ZXbkC+Wpkyq1UeYd
	 OVvopHS0YEywW4dtbQuNa6V71VxPBQ0sAp6sFU1FIu9684O0AIwonW38XsKrJ32GCA
	 Fj7owhf72xG6FR947El0Jk1xFZkiMeP5VsW+7sbDgk3EPPOpBooIPif+SLm6OOehSm
	 lmdxp10mavM+g1DTISavgtkW7pF3u1OI0SwwN3BGxy2vov+7KmgCSwoFlOVUMzctoF
	 a922rommdechbUjOcrOL4iSCp5P3vPQk5Gupm0jxSNwwRPNEulP3LJwJKg+Z0SE/Kw
	 Ansdq5CKGaduA==
Message-ID: <sashiko-outbox-265478@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] Input: ps2-gpio - Defer serio interrupt delivery
Reply-To: sashiko-reviews@lists.linux.dev
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: linux-input@vger.kernel.org, linux-rt-devel@lists.linux.dev, dmitry.torokhov@gmail.com, linux-kernel@vger.kernel.org
In-Reply-To: <20261212110917.99844-1-shanshanzhang711@gmail.com>
References: <20261212110917.99844-1-shanshanzhang711@gmail.com>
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
Date: Sat, 12 Dec 2026 11:27:40 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] Input: ps2-gpio: unreset RX kfifo leaks stale bytes and wedges
  on overflow
- [Medium] Input: ps2-gpio: workqueue delivery breaks in_task() in
  ps2_gpio_write()
- [Medium] input: ps2_gpio_rx_queue() uses 16-entry FIFO on
  normal-priority workqueue
--

commit b83159f6dea3f871bd66454abaa16d3876cc035b
Author: ShanShanZhang <shanshanzhang711@gmail.com>

Input: ps2-gpio - Defer serio interrupt delivery

This commit buffers completed RX byte/flag pairs from the hardirq handler
into a kfifo protected by a raw spinlock and defers serio_interrupt()
delivery to a workqueue item.

> diff --git a/drivers/input/serio/ps2-gpio.c b/drivers/input/serio/ps2-gpi=
o.c
> index eae491dda5b0f..a8225615d5bad 100644
> --- a/drivers/input/serio/ps2-gpio.c
> +++ b/drivers/input/serio/ps2-gpio.c

[ ... ]

> @@ -110,6 +122,7 @@ static void ps2_gpio_close(struct serio *serio)
> =20
>  	flush_delayed_work(&drvdata->tx.work);
>  	disable_irq(drvdata->irq);
> +	cancel_work_sync(&drvdata->rx.work);
>  }

[Severity: High]
Can cancelling drvdata->rx.work without resetting drvdata->rx.events leave
stale bytes in the FIFO or permanently wedge RX after reopen?

If a pending rx.work is cancelled during ps2_gpio_close(), any unread events
stay in drvdata->rx.events across ps2_gpio_open() and are delivered ahead of
fresh bytes to the next serio driver session, corrupting PS/2 probe or
command responses.

If all 16 slots are full when rx.work is cancelled, every byte arriving aft=
er
ps2_gpio_open() fails kfifo_put() in ps2_gpio_rx_queue() and returns before
schedule_work(&drvdata->rx.work).  Nothing else drains the FIFO or schedules
rx.work, so RX delivery stays wedged until the device is reprobed.

Note also that the commit message says ps2_gpio_close() waits for queued
delivery, whereas cancel_work_sync() cancels unstarted queued work.  Calling
kfifo_reset(&drvdata->rx.events) after cancel_work_sync() (or before
enable_irq() in ps2_gpio_open()) and scheduling rx.work on overflow would
avoid both issues.

[ ... ]

> @@ -159,6 +172,49 @@ static void ps2_gpio_tx_work_fn(struct work_struct *=
work)
>  	gpiod_direction_input(drvdata->gpio_clk);
>  }
> =20
> +static void ps2_gpio_rx_work_fn(struct work_struct *work)
> +{
> +	struct ps2_gpio_data *drvdata =3D container_of(work,
> +						     struct ps2_gpio_data,
> +						     rx.work);
> +	struct ps2_gpio_rx_event event;
> +	unsigned long irqflags;
> +	bool have_event;
> +
> +	do {
> +		raw_spin_lock_irqsave(&drvdata->rx.lock, irqflags);
> +		have_event =3D kfifo_get(&drvdata->rx.events, &event);
> +		raw_spin_unlock_irqrestore(&drvdata->rx.lock, irqflags);
> +
> +		if (!have_event)
> +			break;
> +
> +		serio_interrupt(drvdata->serio, event.byte, event.flags);
> +	} while (have_event);
> +}

[Severity: Medium]
Does calling serio_interrupt() from a kworker break the in_task() check in
ps2_gpio_write()?

serio_interrupt() holds serio->lock via spin_lock_irqsave() while calling
serio->drv->interrupt(), but in a workqueue thread in_task() remains true.
When a bound driver calls serio_write() from its interrupt callback (for
example, atkbd_handle_frame_error() sending ATKBD_CMD_RESEND),
ps2_gpio_write() now enters its sleeping branch:

drivers/input/serio/ps2-gpio.c:ps2_gpio_write() {
	...
	if (in_task()) {
		guard(mutex)(&drvdata->tx.mutex);

		__ps2_gpio_write(serio, val);
		if (!wait_for_completion_timeout(&drvdata->tx.complete,
						 msecs_to_jiffies(10000)))
			ret =3D SERIO_TIMEOUT;
	} else {
	...
}

On non-PREEMPT_RT kernels this sleeps in atomic context with local IRQs
disabled (and can deadlock if the GPIO IRQ is routed to the same CPU); on
PREEMPT_RT it acquires a sleeping mutex and waits for completion while
holding a spinlock_t.

During ps2_gpio_close(), because flush_delayed_work(&drvdata->tx.work) and
disable_irq() run before cancel_work_sync(&drvdata->rx.work), such a write
from rx.work also stalls close for 10 seconds and re-schedules tx.work after
it was flushed.

> +
> +static void ps2_gpio_rx_queue(struct ps2_gpio_data *drvdata,
> +			      unsigned char byte, unsigned int flags)
> +{
> +	struct ps2_gpio_rx_event event =3D {
> +		.byte =3D byte,
> +		.flags =3D flags,
> +	};
> +	unsigned long irqflags;
> +	bool queued;
> +
> +	raw_spin_lock_irqsave(&drvdata->rx.lock, irqflags);
> +	queued =3D kfifo_put(&drvdata->rx.events, event);
> +	raw_spin_unlock_irqrestore(&drvdata->rx.lock, irqflags);
> +
> +	if (!queued) {
> +		dev_err(drvdata->dev, "RX: event queue overflow\n");
> +		return;
> +	}
> +
> +	schedule_work(&drvdata->rx.work);
> +}

[Severity: Medium]
Will a 16-entry FIFO drained on system_percpu_wq overflow under RT or CPU
load?

At the 16.7 kHz maximum PS/2 clock rate, PS2_GPIO_RX_FIFO_SIZE (16 entries)
holds only about 10.5 ms of continuous RX data (about 20 ms for a 200 Hz
4-byte mouse).  Because schedule_work() queues onto normal-priority per-CPU
system_percpu_wq, any SCHED_FIFO task or threaded IRQ on the IRQ CPU can
preempt the worker long enough to drop bytes and desynchronize multi-byte
PS/2 streams.

On overflow, the un-ratelimited dev_err() also runs in the IRQF_NO_THREAD
hardirq handler on every dropped byte without halting the PS/2 clock,
risking violation of the 60-100 us inter-bit timing budget.

Using a larger FIFO with a SCHED_FIFO threaded IRQ handler (via
devm_request_threaded_irq() with IRQF_NO_THREAD and IRQ_WAKE_THREAD) and a
ratelimited error message would avoid premature drops and hardirq log storm=
s.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212110917.9984=
4-1-shanshanzhang711@gmail.com?part=3D1
