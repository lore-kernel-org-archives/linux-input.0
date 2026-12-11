Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989625;
	b=rjVsgilVtAOoe7DgOD56+4RF4aZzJDA6a0yhh4eXoCm3QV6Agvpdl8Bf6oEwNpHcDuWV
	 vJ1Hf7q09IpmzMdqEIVfv1d7+/JS3dV2/oI1BKxqmblWmLHmgwqouxTkxUjAa82FYYBuK
	 n5YtvJzh3Eu74ACnYrYhBarVP37f+/KAPyzgpFF6zPGBrFzFAlPkUjgKFU5ZoD2EvppFE
	 6SPNaXVjix5+BjRfitqptilG3ouGgh2n0QLb6It0kvh9waZ1BBVBhrgAFDm1WD4vGxUsA
	 uJE0kNr58QD73BxL9GhUVC+qyTY5++INIwbQaOsTA0jfs2I3Q4zJLLdEFFhh3PTVhgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989625;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yMmqPsGo9aLrTeiRlgUSoC6HtcvKvqVA/a5Qt2Tz5NI=;
	b=y9VZhirxXPqEIKOwuxte3HmwbjVPlR01tFzX7bvqr1ZaALq+koxHe4+zaPtYbU2ilCrS
	 If38xP2QV8R+Q5qVFwIULDv1v0nzhH+hPhxOEs+EknApASU0datrAy4/scy1sKH4R1VwF
	 t9sAdfaWhkiE7uMpnbG4mvub/l4I1Y4dkp6m8Qkn5Y5CH36EiRb0/nUX0Oel8TDq3Gdlb
	 c2P+SNxCDFyUcgTfi85S2qDbUik+iHsx3I/M3tczpIvvVAIDEP4qzHwvoQBGMCBeJMe8B
	 6c8B/OMN3/BPWJzN5ga40CC1z46EFMXl3sH0G0HpkYmHc1loW2DnN2+e5Q5HwfVhEhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q0yKp5ip;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CDF0606A32D
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 11:47:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q0yKp5ip
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09AED1F0093B;
	Fri, 11 Dec 2026 11:47:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989625;
	bh=yMmqPsGo9aLrTeiRlgUSoC6HtcvKvqVA/a5Qt2Tz5NI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q0yKp5ipUC+3IT9x5o+k8zHCJXf+k12Uc05Ov39PBoUhevNKLejMuB2hGJNl7YOEn
	 1hzhayODaHQwXTNmg2e4LEJZmB1eChAuOm+RKFYVbYkbgkPSyDEo5F2DQiq45WC1GW
	 D2pIgmrBpUysmxLXuGV5honIKYm1Jev0+/jkWBNkgI4o0ePeKfr9ztMY+LJRXivXou
	 L1aq9f1njhdRMImIPads1xIRlJ4FhiswzM58VY4FPfmVh6S3mLKWOKvFnolniRwqNz
	 zymeQxf6VrMDqI1hHOGRkoC1r8dYMFae6nxP8ckHbtxri0W82ryrvsNOwyYX6Z1gg2
	 a8SB05qMQxMeQ==
Message-ID: <sashiko-outbox-263299@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 6/6] HID: intel-thc-hid: intel-ipts: Document the
 IPTS mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Emfox Zhou" <emfox@debian.org>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211091726.724817-6-emfox@debian.org>
References: <cover.1796968819.git.emfox@debian.org>
 <20261211091726.724817-6-emfox@debian.org>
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
Date: Fri, 11 Dec 2026 11:47:04 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] HID: intel-ipts: heap overflow when max_rx grows within 4 KB
  page on resume
- [Medium] HID: intel-ipts: port left unquiesced if thc_ipts_touch_set()
  fails
- [Medium] HID: intel-ipts: THC_IPTS_UP write can clobber
  failed-recovery state
- [Medium] HID: intel-ipts: tx_in_flight race leaves IRQ masked in
  thc_ipts_send()
- [Medium] HID: intel-ipts: thc_ipts_recover() clears flags before
  unmasking IRQ
- [Medium] HID: intel-ipts: unlocked realloc in thc_ipts_buf_alloc() and
  early load
--

commit 987276ff1041391d8c56c0f0a374259a6db362d3
Author: Emfox Zhou <emfox@debian.org>

HID: intel-thc-hid: intel-ipts: Document the IPTS mode

This commit documents the IPTS mode of the Intel Touch Host Controller,
covering the configuration block, frame layout, data window, enabling order,
and driver structure.

> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c b/drive=
rs/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
> new file mode 100644
> index 0000000000000..462ef8d67b7a2
> --- /dev/null
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
> @@ -0,0 +1,435 @@

[ ... ]

> +int thc_ipts_send(struct thc_ipts *idev, u32 code, const void *data,
> +		  size_t len, unsigned int *seq)
> +{
> +	size_t padded =3D round_up(len, 4);
> +	u8 *frame =3D idev->tx_frame;
> +	int ret;

[Severity: Medium]
Can thc_ipts_send() write through a freed or NULL idev->tx_frame across
resume reallocation?

The HID device stays registered across suspend and resume, so non-freezable
kernel workers such as hidinput_led_worker() can still call thc_ipts_send()
while thc_ipts_resume() runs thc_ipts_buf_alloc() -> thc_ipts_buf_free()
without holding idev->tx_lock:

CPU0 (hidinput_led_worker)        CPU1 (thc_ipts_resume)
thc_ipts_send()
  frame =3D idev->tx_frame
                                  thc_ipts_start() -> thc_ipts_buf_alloc()
                                    thc_ipts_buf_free(idev)
                                    ... reallocates tx_frame ...
                                    idev->state =3D THC_IPTS_UP
  mutex_lock(&idev->tx_lock)
  put_unaligned_le32(..., frame)  <-- use-after-free

A similar race affects idev->feature in thc_ipts_get_feature():
thc_ipts_stop() neither acquires idev->feature_lock nor clears
idev->feature_done, and thc_ipts_buf_alloc() frees idev->feature without
holding idev->feature_lock, allowing a concurrent worker such as
power_supply_changed_work() -> hidinput_query_battery_capacity() to read
freed memory or dereference NULL in memcpy(buf, idev->feature, len).

Loading idev->tx_frame after acquiring idev->tx_lock, holding tx_lock and
feature_lock around buffer reallocation, and clearing feature_done in
thc_ipts_stop() would close both windows.

[ ... ]

> +	guard(mutex)(&idev->tx_lock);
> +
> +	if (READ_ONCE(idev->stopping))
> +		return -ESHUTDOWN;
> +	/* A reset is queued or running: the write would only time out. */
> +	if (READ_ONCE(idev->recover_pending) || READ_ONCE(idev->recovering))
> +		return -EAGAIN;
> +	/* No engine to write into: waiting for a reset would not help. */
> +	if (READ_ONCE(idev->state) < THC_IPTS_DMA)
> +		return -ENODEV;
> +	if (THC_IPTS_TX_HDR_SIZE + padded > idev->max_tx)
> +		return -EMSGSIZE;
> +
> +	put_unaligned_le32(code, frame);
> +	put_unaligned_le32((u32)len, frame + 4);
> +	memset(frame + THC_IPTS_TX_HDR_SIZE, 0, padded);
> +	if (len && data)
> +		memcpy(frame + THC_IPTS_TX_HDR_SIZE, data, len);
> +
> +	/*
> +	 * The handler thread delivers the completion of this write, so mark the
> +	 * wait: a reset that is queued while it runs has to leave the line open
> +	 * until the completion has arrived.
> +	 */
> +	WRITE_ONCE(idev->tx_in_flight, true);
> +	ret =3D thc_dma_write(idev->thc, frame, THC_IPTS_TX_HDR_SIZE + padded);
> +	WRITE_ONCE(idev->tx_in_flight, false);

[Severity: Medium]
Can setting idev->tx_in_flight after checking stopping and recover_pending
leave thc_dma_write() waiting on a masked interrupt?

CPU0 (thc_ipts_send)              CPU1 (thc_ipts_thread)
mutex_lock(&idev->tx_lock)
check stopping / recover_pending
                                  thc_interrupt_enable(thc, false)
                                  thc_ipts_request_recover()
                                    recover_pending =3D true
                                  reads tx_in_flight =3D=3D false
                                  skips thc_interrupt_enable(thc, true)
tx_in_flight =3D true
thc_dma_write()                   <-- waits 1s on masked IRQ

Because thc_dma_write() relies on thc_ipts_thread() to wake
write_complete_wait, CPU0 stalls for the 1-second timeout while holding
idev->tx_lock (blocking any waiting thc_ipts_recover() or thc_ipts_stop()).
When called from thc_ipts_get_feature(), that -ETIMEDOUT also sets
idev->feature_off =3D true, permanently disabling feature reports until the
port restarts.

Publishing tx_in_flight before checking stopping and recover_pending, with
paired smp_mb() barriers on both sides, would prevent this race.

[ ... ]

> +	ret =3D thc_interrupt_quiesce(idev->thc, false);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D thc_ipts_touch_set(idev, true);
> +	if (ret)
> +		return ret;
> +	WRITE_ONCE(idev->state, THC_IPTS_CONFIG);

[Severity: Medium]
Does a failure in thc_ipts_touch_set() leave the THC port unquiesced?

When thc_ipts_touch_set() fails, thc_ipts_start() returns while idev->state
is still THC_IPTS_RESET.  Both callers unwind via thc_ipts_stop(), which
gates thc_interrupt_quiesce(idev->thc, true) on READ_ONCE(idev->state) >=3D
THC_IPTS_CONFIG, so the port is never re-quiesced during teardown.

> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c b/drivers/hi=
d/intel-thc-hid/intel-ipts/pci-ipts.c
> new file mode 100644
> index 0000000000000..5f4e9f384baf6
> --- /dev/null
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
> @@ -0,0 +1,580 @@

[ ... ]

> +static int thc_ipts_buf_alloc(struct thc_ipts *idev)
> +{
> +	size_t rx =3D round_up(idev->max_rx, SZ_4K);
> +
> +	if (idev->rx_frame) {
> +		if (rx <=3D idev->buf_rx && idev->max_tx <=3D idev->buf_tx)
> +			return 0;
> +
> +		/*
> +		 * Not expected across a resume, but a larger frame must not be
> +		 * dropped into a smaller buffer: the port is quiesced here, so
> +		 * the buffers can be replaced.
> +		 */
> +		dev_warn(idev->dev,
> +			 "controller reports larger buffers, reallocating\n");
> +		thc_ipts_buf_free(idev);
> +	}
> +
> +	idev->rx_frame =3D kmalloc(rx, GFP_KERNEL);
> +	idev->tx_frame =3D kmalloc(idev->max_tx, GFP_KERNEL);
> +	idev->desc =3D kmalloc(idev->max_rx, GFP_KERNEL);
> +	idev->feature =3D kmalloc(idev->max_rx, GFP_KERNEL);

[Severity: Medium]
Can idev->feature and idev->desc overflow on resume when idev->max_rx grows
within the same 4 KB page?

idev->buf_rx stores the 4 KB-rounded rx size, whereas idev->desc and
idev->feature are allocated with the unrounded idev->max_rx.  If max_rx
grows from, say, 2048 to 3072 across suspend/resume while buf_rx is 4096,
rx <=3D idev->buf_rx succeeds and reallocation is skipped (contradicting
section 7.6 of Documentation/hid/intel-thc-hid.rst), after which
thc_ipts_feature() and thc_ipts_descriptor() clamp against the new
idev->max_rx and memcpy() past the end of the smaller slab buffer.

Allocating idev->desc and idev->feature with rx bytes avoids the overflow.

[ ... ]

> +	/* Clear the queued flag before the running one. */
> +	WRITE_ONCE(idev->recover_seq, READ_ONCE(idev->recover_seq) + 1);
> +	WRITE_ONCE(idev->recover_pending, false);
> +	WRITE_ONCE(idev->recovering, false);
> +
> +	/* A request waiting out the reset is looking at that flag. */
> +	wake_up(&idev->wq);
> +
> +	if (!READ_ONCE(idev->stopping))
> +		thc_interrupt_enable(idev->thc, true);
> +}

[Severity: Medium]
Can clearing recover_pending and recovering before unmasking the interrupt
leave a write stalled or unmask a newly queued error interrupt?

CPU0 (thc_ipts_recover)    CPU1 (thc_ipts_send)     CPU2 (thc_ipts_stop)
recover_pending =3D false
recovering =3D false
wake_up(&idev->wq)
                           mutex_lock(&tx_lock)
                           thc_dma_write()
                                                    stopping =3D true
                                                    mutex_lock(&tx_lock)
sees stopping =3D=3D true
skips interrupt_enable     <-- IRQ stays masked;
                               CPU1 & CPU2 stall 1s

When CPU1 is thc_ipts_get_feature(), that timeout also sets feature_off =3D
true and shuts off the feature channel until restart.

Separately, if a shared INTx interrupt triggers a new transfer error
between clearing recovering and calling thc_interrupt_enable(),
thc_ipts_thread() sets recover_pending =3D true and leaves the level-trigge=
red
line masked, only for this thc_ipts_recover() to unmask it without checking
recover_pending.

[ ... ]

> +	/* The descriptor handshake needs the port, so the device goes last. */
> +	ret =3D thc_ipts_hid_add(idev);
> +	if (ret) {
> +		thc_ipts_stop(idev);
> +		thc_ipts_buf_free(idev);
> +		devm_free_irq(idev->dev, idev->irq, idev);
> +		return ret;
> +	}
> +	WRITE_ONCE(idev->state, THC_IPTS_UP);

[Severity: Medium]
Can this unconditional write to THC_IPTS_UP clobber a THC_IPTS_CONFIG
downgrade from a failed thc_ipts_recover()?

Interrupts are already enabled when thc_ipts_hid_add() runs.  If a transfer
error occurs and thc_rxdma_reset() fails inside thc_ipts_recover(), the
worker sets idev->state to THC_IPTS_CONFIG and leaves interrupts masked,
only for thc_ipts_probe() to overwrite idev->state with THC_IPTS_UP (the
same race exists in thc_ipts_start(), which enables interrupts before
writing THC_IPTS_UP on resume).

With state back at THC_IPTS_UP, later thc_ipts_send() calls hang until
timeout instead of failing with -ENODEV, and any shared INTx interrupt
passes thc_ipts_hardirq() and causes thc_ipts_thread() to unmask the broken
engine.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796968819.gi=
t.emfox@debian.org?part=3D6
