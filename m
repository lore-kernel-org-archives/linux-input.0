Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929486;
	b=zPZn8+rWMHfdfJHt8D66tuNUivDuk7gwnkh1P0EPlyPprZ4ZPDwj0z1OyLuw/ChIDtoq
	 QAjHYsj3boh0Spa+PuQMVoAClrqVDINGanMSCC4sg0cDqGyeioksyNJCLfLWTSqU3Exq4
	 +gBWTVOF6/nV6yEdtzQ9bs1iDIw4GkyNUw5oex/kKaq422ZU2A316skkp2UV9Xtw2NRCa
	 JzwtW4f4z6SOcD7Cgrg4zr0H0n2pK5O2+WIOso3iC0k0iuTBPLOC3KlGUY0Ma8qi1sl66
	 cTBE7rQ9ETQsdcFzSM97ewVnscAbfIMWeBVKnj6pDSiO7lcAqWBZUYHvF55ia3ieJ7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929486;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OmA5pwO+AK0lSr8mCl5CcLvZcfTgFs1YABY4NOPa/0M=;
	b=RlpOMphKCMwV20kq10HuiSLw/MK4tpPgWhsjqexPplchmBRodX329HjI0uMPjRCwT5eE
	 owIM+U5/wU4GvD4HbWC+0Am9ACYmmHoNqtizT6PmVZtGMimP/lVIlgxY8chBHvb0HWNJE
	 N0QcOT0R3glrYA5gcsYoeuxP7dvULtPEd8HKBlzb9HqvU8cL8AxpbXPGthz3d0t6woG6P
	 qUoyzs3BkVVSS8cJpxUUPDcq5vFxr4D0HD7sEjTiFJKs4cKVvOq5eGh9C2+yHutu+DCrB
	 dCUW9RrP6OaUV6UFsKh1EfyXe3wL2Ss5z9SZUz4YURZIwHTWxo8xdme05VyEMjKBJfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VHeQeRBX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14201606A31A
	for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 08:51:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VHeQeRBX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 775741F000D9;
	Tue, 22 Dec 2026 08:51:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797929485;
	bh=OmA5pwO+AK0lSr8mCl5CcLvZcfTgFs1YABY4NOPa/0M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VHeQeRBXvZLl83pv7fqesfRZa+sY0p3VZJF/bWpw3toLIXcSLQCNzml1FSVE6flBc
	 P0jlPxVy3nabHILwztlb0N/2owyBKx/seXRppzpSfiQcQe5VIWTVsUPxmGnYBhGPLb
	 S7w4Shc1Ten77zTrDW6eWONHHqpH4dHLsSH1g6E30f0Z6r0vUQi4PRoEQgbMPHlMw3
	 IZUBhp7K6yzjlge36ibIOVmd2mkTXLxTbe4vdsJ/3R2uY1VQ6zo+Bm6T+mHDLpI2RP
	 obcHWsNSsCeTAc/ds1SEANxfPGfdPRWOXqFVoL1woxsjP5oaJVPcDx9sva5PBjOVqt
	 KYCrvWuWvAmxA==
Message-ID: <sashiko-outbox-284024@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 3/6] HID: intel-thc-hid: intel-ipts: Receive reports
Reply-To: sashiko-reviews@lists.linux.dev
To: "Emfox Zhou" <emfox@debian.org>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261222083114.4-4-emfox@debian.org>
References: <20261222083114.4-1-emfox@debian.org>
 <20261222083114.4-4-emfox@debian.org>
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
Date: Tue, 22 Dec 2026 08:51:25 +0000

Thank you for your contribution! Sashiko AI review found 18 potential
issues to consider:
- [Medium] HID: intel-ipts: thc_ipts_stop() can reschedule recover_work
  after cancel
- [Medium] HID: intel-ipts: tx_in_flight race leaves IRQ masked in
  thc_ipts_send()
- [Medium] HID: intel-ipts: thc_ipts_start() unquiesces interrupts
  before DMA init
- [Medium] HID: intel-ipts: thc_ipts_stop() skips quiesce after
  touch_set() failure
- [Medium] HID: intel-ipts: thc_ipts_stop() resets touch IC before
  quiescing DMA
- [Medium] HID: intel-ipts: stale tx_frame loaded before tx_lock in
  thc_ipts_send()
- [Medium] HID: intel-ipts: heap overflow in desc/feature buffers after
  resize
- [Medium] HID: intel-ipts: IRQ and log storm in thc_ipts_thread()
  during error + tx
- [Medium] HID: intel-ipts: thc_ipts_start() unmasks IRQ after
  publishing DMA state
- [Medium] HID: intel-ipts: invalid wait context in thc_ipts_hardirq()
  on shared INTx
- [Medium] HID: intel-ipts: thc_ipts_hardirq() wakes IRQ thread on
  unrelated shared INTx
- [Medium] HID: intel-ipts: thc_ipts_recover() unmasks IRQ without
  clearing error status
- [Medium] HID: intel-ipts: thc_ipts_recover() sets STOPPED before
  unmasking shared INTx
- [Medium] HID: intel-ipts: NULL deref in release_dma_buffers() on alloc
  failure
- [Low] HID: intel-ipts: thc_ipts_handle_frame() clamps oversized frames
- [Low] HID: intel-ipts: order-4 kmalloc() for CPU-only buffers in
  thc_ipts_buf_alloc()
- [Low] HID: intel-ipts: missing MMIO flush and foreign IRQ claim in
  thc_ipts_hardirq()
- [Low] HID: intel-ipts: redundant second thc_interrupt_handler() pass
  per DMA IRQ
--

commit 0fcac253b3b4004541e430ce90f82024b96302ac
Author: Emfox Zhou <emfox@debian.org>

HID: intel-thc-hid: intel-ipts: Receive reports

This commit configures the THC RXDMA2 and TXDMA engines, registers the
port interrupt handler, dispatches received frames, and adds a recovery
work item to reset the receive engine after transfer errors.

> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c b/drive=
rs/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
> index d970215ba6d89..b3b3992d035dc 100644
> --- a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c

[ ... ]

> @@ -82,6 +87,162 @@ static int thc_ipts_touch_set(struct thc_ipts *idev, =
bool enable)
>  				 &touch);
>  }
> =20
> +int thc_ipts_send(struct thc_ipts *idev, u32 code, const void *data,
> +		  size_t len, unsigned int *seq)
> +{
> +	size_t padded =3D round_up(len, 4);
> +	u8 *frame =3D idev->tx_frame;
> +	unsigned int state;
> +	int ret;
> +
> +	/*
> +	 * A request from the handler thread would wait for a completion only t=
hat
> +	 * thread delivers: refuse it.
> +	 */
> +	if (current =3D=3D READ_ONCE(idev->irq_thread))
> +		return -EBUSY;
> +
> +	guard(mutex)(&idev->tx_lock);

[Severity: Medium]
Can frame hold a NULL or freed pointer by the time thc_ipts_send() writes
to it?

idev->tx_frame is loaded before acquiring idev->tx_lock and before
checking idev->state >=3D THC_IPTS_DMA, while thc_ipts_start() ->
thc_ipts_buf_alloc() frees and reallocates idev->tx_frame without holding
tx_lock:

CPU0                              CPU1
thc_ipts_send()                   thc_ipts_start()
  frame =3D idev->tx_frame
                                    thc_ipts_buf_alloc()
                                      thc_ipts_buf_free()
                                      idev->tx_frame =3D kmalloc(...)
                                    WRITE_ONCE(idev->state, THC_IPTS_DMA)
  mutex_lock(&idev->tx_lock)
  put_unaligned_le32(..., frame)  <-- use-after-free or NULL deref

Loading idev->tx_frame only after taking idev->tx_lock and checking
idev->state (and synchronizing buffer reallocation and the THC_IPTS_DMA
transition with tx_lock or release/acquire ordering) would avoid this.

> +	state =3D READ_ONCE(idev->recover_state);
> +	if (state =3D=3D THC_IPTS_RECOVER_STOPPING)
> +		return -ESHUTDOWN;
> +	if (state =3D=3D THC_IPTS_RECOVER_QUEUED ||
> +	    state =3D=3D THC_IPTS_RECOVER_RUNNING)
> +		return -EAGAIN;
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
Can a transfer error arriving between the recover_state check and setting
tx_in_flight leave interrupts masked for the entire thc_dma_write() wait?

CPU0                              CPU1
thc_ipts_send()                   thc_ipts_thread()
  mutex_lock(&idev->tx_lock)        thc_interrupt_enable(false)
  state =3D READ_ONCE(recover_state)
  /* NONE, tx_in_flight =3D=3D false */
                                    thc_ipts_request_recover()
                                      recover_state =3D QUEUED
                                    /* tx_in_flight is false:
                                     * leaves IRQ masked */
  WRITE_ONCE(tx_in_flight, true)
  thc_dma_write()                 <-- waits 1s for masked IRQ, -ETIMEDOUT

Meanwhile thc_ipts_recover() blocks on idev->tx_lock held by CPU0, so
nothing unmasks interrupts until thc_dma_write() times out after 1 * HZ.
Setting tx_in_flight with smp_mb() before reading recover_state (and
clearing it on early returns) would pair with the cmpxchg() in
thc_ipts_request_recover().

[ ... ]

> +/**
> + * thc_ipts_handle_frame - Dispatch one received frame
> + * @idev: port the frame arrived on
> + * @len: bytes the engine delivered, header included
> + *
> + * The header carries the code and the payload length; the payload is ha=
nded
> + * to the HID device or kept for a descriptor or feature handshake. A fr=
ame
> + * shorter than the header, or one whose length runs past the buffer, is
> + * dropped.
> + *
> + * Context: Can sleep.
> + */
> +void thc_ipts_handle_frame(struct thc_ipts *idev, size_t len)
> +{
> +	const u8 *payload =3D idev->rx_frame + THC_IPTS_RX_HDR_SIZE;
> +	size_t capacity =3D idev->max_rx - THC_IPTS_RX_HDR_SIZE;
> +	u32 code, size;
> +
> +	if (len < THC_IPTS_RX_HDR_SIZE)
> +		return;
> +
> +	code =3D get_unaligned_le32(idev->rx_frame);
> +	/* The header may claim more than what actually arrived. */
> +	size =3D min_t(u32, get_unaligned_le32(idev->rx_frame + 4), capacity);
> +	size =3D min_t(u32, size, len - THC_IPTS_RX_HDR_SIZE);

[Severity: Low]
Should oversized or truncated frames be dropped here instead of clamped?

The kernel-doc states that a frame whose length runs past the buffer is
dropped, but min_t() clamps the header length and dispatches the truncated
payload.  For THC_IPTS_RX_DESC, thc_ipts_descriptor() then permanently
latches have_desc =3D true with a truncated HID report descriptor so later
retries are ignored, and for THC_IPTS_RX_FEATURE it completes a pending
request with partial data.

[ ... ]

> @@ -200,6 +364,16 @@ int thc_ipts_start(struct thc_ipts *idev)
>  		return ret;
>  	WRITE_ONCE(idev->state, THC_IPTS_CONFIG);
> =20
> +	/* Sets the type field to invalid; RXDMA2 start writes the real one. */
> +	thc_interrupt_config(idev->thc);
> +
> +	ret =3D thc_ipts_dma_start(idev);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Should external touch interrupts stay quiesced until after
thc_interrupt_config() and thc_ipts_dma_start() complete?

Earlier in thc_ipts_start(), thc_interrupt_quiesce(idev->thc, false) and
thc_ipts_touch_set(idev, true) run before thc_interrupt_config() and
thc_ipts_dma_start().  An early touch interrupt can hit unconfigured
DEVINT registers or get routed to NONDMA_INT_STS (which this driver does
not consume) before RXDMA2 is armed, and it contradicts the comment in
thc_ipts_buf_alloc() that the port is quiesced during reallocation.

> +	WRITE_ONCE(idev->state, THC_IPTS_DMA);
> +
> +	thc_interrupt_enable(idev->thc, true);
> +
>  	return 0;
>  }

[Severity: Medium]
Can publishing THC_IPTS_DMA before thc_interrupt_enable(idev->thc, true)
unmask interrupts underneath a racing shared INTx handler or failed
recovery?

Because the shared INTx handler is already registered, a peer device
interrupt arriving between these two lines sees state =3D=3D THC_IPTS_DMA a=
nd
wakes thc_ipts_thread().  If that run encounters an early error and queues
recovery (leaving interrupts masked) or if thc_ipts_recover() fails
thc_rxdma_reset() and lowers state back to THC_IPTS_CONFIG, the subsequent
unconditional thc_interrupt_enable(idev->thc, true) re-enables THC
interrupts while thc_ipts_hardirq() returns IRQ_NONE without masking.

> @@ -215,11 +389,40 @@ int thc_ipts_start(struct thc_ipts *idev)
>   */
>  void thc_ipts_stop(struct thc_ipts *idev)
>  {
> +	/*
> +	 * Wait for a write inside thc_dma_write() to finish, then publish
> +	 * STOPPING. Holding tx_lock makes STOPPING imply tx_in_flight =3D=3D f=
alse.
> +	 */
> +	mutex_lock(&idev->tx_lock);
> +	xchg(&idev->recover_state, THC_IPTS_RECOVER_STOPPING);
> +	mutex_unlock(&idev->tx_lock);
> +	wake_up(&idev->wq);
> +
> +	thc_interrupt_enable(idev->thc, false);
> +	synchronize_irq(idev->irq);
> +	cancel_work_sync(&idev->recover_work);
> +
> +	/* A recovery work may have unmasked on its way out. */
> +	thc_interrupt_enable(idev->thc, false);
> +
>  	if (READ_ONCE(idev->state) >=3D THC_IPTS_CONFIG)
>  		thc_ipts_touch_set(idev, false);
> =20
> -	/* Keep the touch IC in reset until the next start. */
> -	thc_tic_reset(idev->thc, true);
> -	thc_interrupt_quiesce(idev->thc, true);
> +	if (READ_ONCE(idev->state) >=3D THC_IPTS_RESET)
> +		thc_tic_reset(idev->thc, true);

[Severity: Medium]
Should thc_ipts_stop() quiesce external touch interrupts and stop DMA
before disabling touch and asserting DEVRST?

At this point only GBL_INT_EN is masked, so external touch interrupts are
still unquiesced and RXDMA2 is still armed while thc_ipts_touch_set() and
thc_tic_reset(true) run.  If asserting DEVRST glitches the interrupt line
and wedges RXDMA2 so thc_interrupt_quiesce(true) times out,
thc_ipts_dma_stop() still proceeds to zero PRD bases before clearing START
and unmap/free the DMA buffers while the engine has not stopped.

> +	/*
> +	 * The tables are not devm-managed; release them even if the engine did
> +	 * not stop.  A port that never reached CONFIG was never unquiesced.
> +	 */
> +	if (READ_ONCE(idev->state) >=3D THC_IPTS_CONFIG &&
> +	    thc_interrupt_quiesce(idev->thc, true))
> +		dev_warn(idev->dev, "engine did not stop, releasing anyway\n");

[Severity: Medium]
Does gating thc_interrupt_quiesce() on THC_IPTS_CONFIG leave external
interrupts unquiesced when thc_ipts_touch_set() fails?

In thc_ipts_start(), thc_interrupt_quiesce(idev->thc, false) runs while
idev->state is still THC_IPTS_RESET, and state only advances to
THC_IPTS_CONFIG after thc_ipts_touch_set(idev, true) succeeds.  If
thc_ipts_touch_set() fails, rollback through thc_ipts_stop() skips
thc_interrupt_quiesce(idev->thc, true).

> +	thc_ipts_dma_stop(idev);
>  	WRITE_ONCE(idev->state, THC_IPTS_DOWN);
> +	WRITE_ONCE(idev->recover_state, THC_IPTS_RECOVER_STOPPED);
> +
> +	/* Wait for a handler that may still look at the ring. */
> +	synchronize_irq(idev->irq);
> +	thc_interrupt_enable(idev->thc, false);
>  }

[Severity: Medium]
Can a shared interrupt reschedule idev->recover_work here after
cancel_work_sync() has already returned?

THC_IPTS_RECOVER_STOPPED is reused both as the post-recovery idle state
accepted by thc_ipts_request_recover() and as the final teardown state,
and it is published before the final synchronize_irq():

CPU0                              CPU1
thc_ipts_hardirq()                thc_ipts_stop()
  /* state >=3D THC_IPTS_DMA */       cancel_work_sync(&idev->recover_work)
  thc_interrupt_enable(false)       thc_ipts_dma_stop()
                                    WRITE_ONCE(state, THC_IPTS_DOWN)
                                    WRITE_ONCE(recover_state, STOPPED)
  state =3D READ_ONCE(recover_state)
  /* STOPPED -> IRQ_WAKE_THREAD */
thc_ipts_thread()                   synchronize_irq(idev->irq)
  thc_interrupt_handler()
  thc_ipts_request_recover()
    schedule_work(&recover_work)
                                  thc_ipts_remove() returns
                                    devres frees idev / idev->thc
                                  thc_ipts_recover()  <-- use-after-free

thc_ipts_thread() does not check idev->state < THC_IPTS_DMA until after
calling thc_ipts_request_recover(), so a pending error or RXDMA2 status
bit (where thc_rxdma_read() now returns -EINVAL after thc_dma_release())
queues recover_work after cancel_work_sync().  The same two-variable race
in thc_ipts_hardirq() also applies when thc_rxdma_reset() fails in
thc_ipts_recover() and lowers state to THC_IPTS_CONFIG while publishing
THC_IPTS_RECOVER_STOPPED.

> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c b/drivers/hi=
d/intel-thc-hid/intel-ipts/pci-ipts.c
> index 481a6a082331c..8c419903bbbb6 100644
> --- a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c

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

[Severity: Low]
Could these four buffers use kvmalloc()/kvfree() instead of kmalloc()?

Both max_rx and max_tx can reach 64 KiB (order 4 on x86_64, above
PAGE_ALLOC_COSTLY_ORDER), and none of these buffers are passed directly to
DMA hardware.  Using kvmalloc() avoids order-4 physically contiguous
allocation failures or compaction stalls under memory fragmentation.

> +	if (!idev->rx_frame || !idev->tx_frame || !idev->desc ||
> +	    !idev->feature) {
> +		thc_ipts_buf_free(idev);
> +		return -ENOMEM;
> +	}
> +
> +	idev->buf_rx =3D rx;
> +	idev->buf_tx =3D idev->max_tx;
> +
> +	return 0;
> +}

[Severity: Medium]
Can idev->desc and idev->feature overflow if the controller reports a
larger max_rx within the same 4 KiB page on a subsequent start?

idev->desc and idev->feature are allocated with the unrounded idev->max_rx,
while idev->buf_rx stores the 4 KiB-rounded rx.  If max_rx grows from
e.g. 512 to 4096 bytes on a later thc_ipts_start(), rx <=3D idev->buf_rx
skips reallocation, and thc_ipts_descriptor() / thc_ipts_feature() then
clamp memcpy() against the updated idev->max_rx, overflowing the smaller
kmalloc buffers.  Allocating desc and feature with size rx (or tracking
their capacity separately) avoids the mismatch.

[ ... ]

> +	ret =3D thc_dma_set_max_packet_sizes(idev->thc, 0, idev->max_rx,
> +					   idev->max_tx, 0);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D thc_dma_allocate(idev->thc);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Does an allocation failure in thc_dma_allocate() lead to a NULL pointer
dereference during teardown?

thc_dma_set_max_packet_sizes() sets THC_RXDMA2 and THC_TXDMA to
THC_DMA_ENABLED while their prd_tbls pointers are still NULL.  If
thc_dma_allocate() fails, thc_ipts_probe() unwinds via thc_ipts_stop() ->
thc_ipts_dma_stop() -> thc_dma_release() -> release_dma_buffers(), where
release_dma_buffers() calls memset(config->prd_tbls, 0, prd_tbls_size)
before checking if (config->prd_tbls).

[ ... ]

> +static irqreturn_t thc_ipts_hardirq(int irq, void *data)
> +{
> +	struct thc_ipts *idev =3D data;
> +	unsigned int state;
> +
> +	/* Nothing of ours is pending: the cause belongs to a sharer. */
> +	if (READ_ONCE(idev->state) < THC_IPTS_DMA)
> +		return IRQ_NONE;
> +
> +	/* Level triggered and shared: mask first, or it stays asserted. */
> +	thc_interrupt_enable(idev->thc, false);

[Severity: Medium]
Does calling thc_interrupt_enable() here trigger a lockdep invalid wait
context splat when the shared legacy INTx line has an IRQF_ONESHOT sharer?

thc_ipts_probe() passes IRQF_SHARED | IRQF_COND_ONESHOT, so __setup_irq()
promotes this action to IRQF_ONESHOT whenever another driver on the line
uses IRQF_ONESHOT.  __handle_irq_event_percpu() then skips
lockdep_hardirq_threaded(), evaluating thc_ipts_hardirq() in LD_WAIT_SPIN
context, while thc_interrupt_enable() calls regmap_write_bits() on
thc_regmap_cfg which uses a regular spinlock_t (LD_WAIT_CONFIG) because it
does not set .use_raw_spinlock =3D true.

> +	state =3D READ_ONCE(idev->recover_state);
> +
> +	/*
> +	 * A reset owns the status registers and acknowledges nothing. STOPPING
> +	 * is published only after tx_lock has drained any in-flight write, so
> +	 * there is no write completion to deliver while STOPPING is observed.
> +	 */
> +	if (state =3D=3D THC_IPTS_RECOVER_RUNNING ||
> +	    state =3D=3D THC_IPTS_RECOVER_STOPPING)
> +		return IRQ_HANDLED;

[Severity: Low]
Two small shared-INTx issues here:

thc_interrupt_enable(idev->thc, false) ends in a posted PCI MMIO write
without a readback flush, so on a non-oneshot level-triggered INTx line
the interrupt can remain asserted across EOI and spuriously re-enter
thc_ipts_hardirq().

Also, returning IRQ_HANDLED unconditionally while recover_state is
RUNNING or STOPPING falsely claims interrupts raised by unrelated devices
sharing the INTx line.

> +	/*
> +	 * A non-stopping port still needs this thread for a pending write
> +	 * completion.
> +	 */
> +	return IRQ_WAKE_THREAD;
> +}

[Severity: Medium]
Does thc_ipts_hardirq() wake thc_ipts_thread() on every unrelated
interrupt sharing the legacy INTx line?

Once idev->state reaches THC_IPTS_DMA, thc_ipts_hardirq() never checks
whether THC actually asserted an interrupt before masking via MMIO and
returning IRQ_WAKE_THREAD.  Every sharer interrupt then wakes
thc_ipts_thread() for three MMIO read-modify-writes and eight MMIO status
reads before returning IRQ_NONE, and when IRQF_COND_ONESHOT inherits
IRQF_ONESHOT it keeps the entire shared INTx line masked until the thread
finishes.

[ ... ]

> +	if (thc_rxdma_reset(idev->thc)) {
> +		dev_err(idev->dev, "cannot reset the receive engine\n");
> +		WRITE_ONCE(idev->state, THC_IPTS_CONFIG);
> +		WRITE_ONCE(idev->recover_seq, READ_ONCE(idev->recover_seq) + 1);
> +		mutex_lock(&idev->tx_lock);
> +		if (READ_ONCE(idev->recover_state) =3D=3D THC_IPTS_RECOVER_RUNNING)
> +			cmpxchg(&idev->recover_state, THC_IPTS_RECOVER_RUNNING,
> +				THC_IPTS_RECOVER_STOPPED);
> +		mutex_unlock(&idev->tx_lock);
> +		wake_up(&idev->wq);
> +		return;
> +	}

[Severity: Medium]
Does thc_ipts_recover() re-enable interrupts while pre-reset W1C error
status bits are still latched in hardware?

thc_ipts_thread() skips acknowledging status registers once recovery
starts, assuming the reset clears them, but neither thc_rxdma_reset() nor
its callees write-1-to-clear THC_M_PRT_INT_STATUS, THC_M_PRT_ERR_CAUSE,
or THC_M_PRT_READ_DMA_INT_STS_1/2.  Unmasking at the end of
thc_ipts_recover() can immediately re-fire the interrupt and trigger a
spurious duplicate recovery cycle.

> +	/* The reset is done; publish its completion before waking waiters. */
> +	WRITE_ONCE(idev->recover_seq, READ_ONCE(idev->recover_seq) + 1);
> +	mutex_lock(&idev->tx_lock);
> +	if (READ_ONCE(idev->recover_state) =3D=3D THC_IPTS_RECOVER_RUNNING &&
> +	    cmpxchg(&idev->recover_state, THC_IPTS_RECOVER_RUNNING,
> +		    THC_IPTS_RECOVER_STOPPED) =3D=3D THC_IPTS_RECOVER_RUNNING)
> +		thc_interrupt_enable(idev->thc, true);
> +	mutex_unlock(&idev->tx_lock);

[Severity: Medium]
Can publishing THC_IPTS_RECOVER_STOPPED before calling
thc_interrupt_enable(idev->thc, true) unmask the port underneath a racing
shared INTx thread?

CPU0                              CPU1
thc_ipts_recover()                thc_ipts_hardirq()
  cmpxchg(recover_state,
          RUNNING, STOPPED)
                                    /* sees STOPPED -> IRQ_WAKE_THREAD */
                                  thc_ipts_thread()
                                    /* sees error, sets QUEUED,
                                     * leaves overrun masked */
  thc_interrupt_enable(true)      <-- unmasks level-triggered overrun

Neither thc_ipts_hardirq() nor thc_ipts_thread() takes idev->tx_lock, so
a peer interrupt on the shared INTx line can run thc_ipts_thread() before
CPU0 executes thc_interrupt_enable(true).

[ ... ]

> +	/* The port stays masked while reading: causes only leave status bits. =
*/
> +	for (pass =3D 0; pass < THC_IPTS_IRQ_PASSES; pass++) {
> +		unsigned int state;
> +		int mask;
> +
> +		state =3D READ_ONCE(idev->recover_state);
> +
> +		/* A reset owns the status registers: acknowledge nothing here. */
> +		if (state =3D=3D THC_IPTS_RECOVER_RUNNING ||
> +		    state =3D=3D THC_IPTS_RECOVER_STOPPING)
> +			break;
> +
> +		mask =3D thc_interrupt_handler(idev->thc);
> +
> +		if (mask =3D=3D BIT(THC_UNKNOWN_INT))
> +			break;

[Severity: Low]
Does this loop perform an unnecessary second pass of eight MMIO reads on
every normal RXDMA2 or TXDMA interrupt?

Contrary to the comment above THC_IPTS_IRQ_PASSES, thc_interrupt_handler()
only returns early on THC_NONDMA_INT, THC_TXN_ERR_INT, and
THC_FATAL_ERR_INT; for normal DMA interrupts it already scans all eight
status registers and returns the combined bitmask in one call.  Breaking
when mask has none of those early-returning bits would halve the MMIO
status reads per report.

[ ... ]

> +	{
> +		unsigned int state =3D READ_ONCE(idev->recover_state);
> +
> +		if (state !=3D THC_IPTS_RECOVER_RUNNING &&
> +		    state !=3D THC_IPTS_RECOVER_STOPPING &&
> +		    (READ_ONCE(idev->tx_in_flight) ||
> +		     state =3D=3D THC_IPTS_RECOVER_NONE ||
> +		     state =3D=3D THC_IPTS_RECOVER_STOPPED))
> +			thc_interrupt_enable(idev->thc, true);
> +	}

[Severity: Medium]
Can unmasking here when tx_in_flight is true cause a 1-second IRQ and log
storm during a persistent transfer error?

When a level-asserted overrun or stall occurs while thc_ipts_send() is in
thc_dma_write(), thc_interrupt_handler() logs un-ratelimited errors and
returns early before checking THC_M_PRT_WRITE_INT_STS_OFFSET, so
dev->write_complete_wait is never woken.  Because thc_ipts_recover() is
blocked on idev->tx_lock held by thc_ipts_send(), recover_state stays
THC_IPTS_RECOVER_QUEUED and tx_in_flight stays true, causing this block to
unmask the level-asserted error in a tight loop for the full 1 * HZ
timeout.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222083114.4-1-=
emfox@debian.org?part=3D3
