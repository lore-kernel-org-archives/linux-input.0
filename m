Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680790;
	b=EE4n86dIUSj/bjJeekb/rj8WC+5JaGvI7MzLpl/GHfEuO6xRuElwzxDuuTt1tFe0PeDw
	 W1Tzc7zsWK4F+IM4yO8TRk9K6zF4j+UvwvlRIq2OHh5a6fnmgLu0Wd5/6b03kfbtsux3R
	 DC2opM+KkVDpKnPBPRfO+SQlsud6mqGKa28Ad63/5UgYWf6G1QIl5QehpGdjni0EL41E3
	 GcsJBz6Gim90rKK2ySup6ZmKYiZHZQgWHBD39y0Hiq0zYuWB103KqHbA9ApiNR+k2moBX
	 ogYfdnrgx5Rsyd3DDM3tOemL2ZpS15brskFdoUnGic3qLBmnBej4brMy3J0cOsxCfkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680790;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=f+Mglh0DUc+jhrP7ySqZqfWpCPud4njqbktoBR+dFeY=;
	b=VeQvAk58WOqmUoYX1ojUwC3ac5JGDDjcKPHjmK37Ht7mFdU/0Vk5j74Frn4u7Fp5r4lq
	 Yw7qAbeMgTgTy+S4sUgSN41JlMcwnLc259EF/q6f0mnlL68fzfscZgGXpDZow6LrB+DNb
	 Yaiki/H7yx8rytObedLunId2b0f7eImLmhRkPkBwWYQfTMl50+1r5pXEIgCK3wb1AJ6Nu
	 kswpghHnlFwGvahk/ECvfrctwXz0edFJGn93A1Wp5dEF8tLOEsKCx9FSLUD7MyOQKtgNs
	 ZMAF6hH8PddEDt3Cla1vJbMoXIPseH8zahRC3kCcP6QY6LvXyR06mu3MSyrqw2by5zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Io6kl3Ko;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ACA3606A32F
	for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 11:46:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Io6kl3Ko
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FA021F000D9;
	Sat, 19 Dec 2026 11:46:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797680789;
	bh=f+Mglh0DUc+jhrP7ySqZqfWpCPud4njqbktoBR+dFeY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Io6kl3Kol/L6YwMovfU8dQDNIuqYCxUjnyuw/ywicTrJ3mAj7Djl4qnqNuPoCM8tD
	 vosG7OGbo2E+PMP0DJl+61bwTkDNsxYU8x1BIK/37i9sjDw55BnVtUuBlnnF5sSdOv
	 vgiqaXgr2fkUsspnQN8v2Nsv13y02aROWNBCOOHPg+kAV9EV/XIAeXkkONk4SSQPcn
	 og15Fj7dL8nFkZlTZNGpzZ9UfXwTLDL05O3gxVnXu+oyM27ORGq0QvLgTKyAzwZfXH
	 EplHrRaBVJtPpe5KP3MTnVHKL4dNrEiIZ+E+uyy5pX+uZOIX7kVzGL+6GwCRH24su5
	 W+DP+3R9KT/0g==
Message-ID: <sashiko-outbox-279416@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 3/6] HID: intel-thc-hid: intel-ipts: Receive reports
Reply-To: sashiko-reviews@lists.linux.dev
To: "Emfox Zhou" <emfox@debian.org>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261219112741.11-4-emfox@debian.org>
References: <20261219112741.11-1-emfox@debian.org>
 <20261219112741.11-4-emfox@debian.org>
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
Date: Sat, 19 Dec 2026 11:46:29 +0000

Thank you for your contribution! Sashiko AI review found 17 potential
issues to consider:
- [Medium] HID: intel-ipts: thc_ipts_stop() skips quiesce after
  touch_set() failure
- [Medium] HID: intel-ipts: stale tx_frame loaded before tx_lock in
  thc_ipts_send()
- [Medium] HID: intel-ipts: thc_ipts_start() unmasks IRQ after
  publishing DMA state
- [Medium] HID: intel-ipts: tx_in_flight race leaves IRQ masked in
  thc_ipts_send()
- [Medium] HID: intel-ipts: heap overflow in desc/feature buffers after
  resize
- [Medium] HID: intel-ipts: NULL deref in release_dma_buffers() on alloc
  failure
- [Medium] HID: intel-ipts: thc_ipts_recover() clears flags before
  unmasking IRQ
- [Medium] HID: intel-ipts: thc_ipts_start() publishes DMA state before
  unmasking
- [Medium] HID: intel-ipts: thc_ipts_stop() resets touch IC before
  quiescing DMA
- [Medium] HID: intel-ipts: invalid wait context in thc_ipts_hardirq()
  on shared INTx
- [Medium] HID: intel-ipts: IRQ and log storm in thc_ipts_thread()
  during error + tx
- [Medium] HID: intel-ipts: thc_ipts_hardirq() does not filter shared
  INTx interrupts
- [Medium] HID: intel-ipts: thc_ipts_recover() unmasks IRQ without
  clearing error status
- [Low] HID: intel-ipts: thc_ipts_handle_frame() clamps oversized frames
- [Low] HID: intel-ipts: order-4 kmalloc() for CPU-only buffers in
  thc_ipts_buf_alloc()
- [Low] HID: intel-ipts: missing MMIO flush and foreign IRQ claim in
  thc_ipts_hardirq()
- [Low] HID: intel-ipts: redundant second thc_interrupt_handler() pass
  per DMA IRQ
--

commit e8ccd91e0cc1426e8321be7ab3a7b8829d61d7d9
Author: Emfox Zhou <emfox@debian.org>

HID: intel-thc-hid: intel-ipts: Receive reports

This commit enables the THC DMA engines and port interrupt for IPTS
devices, adds frame transmit and receive dispatch for input, descriptor,
and feature reports, and implements workqueue-based RxDMA error recovery.

> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c b/drive=
rs/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
> index d970215ba6d89..f01a626a50588 100644
> --- a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c

[ ... ]

> @@ -82,6 +87,160 @@ static int thc_ipts_touch_set(struct thc_ipts *idev, =
bool enable)
>  				 &touch);
>  }
> =20
> +int thc_ipts_send(struct thc_ipts *idev, u32 code, const void *data,
> +		  size_t len, unsigned int *seq)
> +{
> +	size_t padded =3D round_up(len, 4);
> +	u8 *frame =3D idev->tx_frame;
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
> +
> +	if (test_bit(THC_IPTS_RECOVER_STOPPING, &idev->recover_state))
> +		return -ESHUTDOWN;
> +	if (test_bit(THC_IPTS_RECOVER_PENDING, &idev->recover_state) ||
> +	    test_bit(THC_IPTS_RECOVER_RUNNING, &idev->recover_state))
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

[Severity: Medium]
Can frame point to NULL or a freed buffer when thc_ipts_send() writes to
it?

idev->tx_frame is loaded into the local frame variable before acquiring
idev->tx_lock and before checking idev->state >=3D THC_IPTS_DMA.
Concurrently, thc_ipts_start() -> thc_ipts_dma_start() ->
thc_ipts_buf_alloc() frees and reallocates idev->tx_frame without holding
tx_lock, then publishes THC_IPTS_DMA with WRITE_ONCE():

CPU0 (thc_ipts_send)              CPU1 (thc_ipts_start)
frame =3D idev->tx_frame;
                                  thc_ipts_buf_alloc()
                                    thc_ipts_buf_free()  /* frees old */
                                    idev->tx_frame =3D kmalloc(...)
                                  WRITE_ONCE(idev->state, THC_IPTS_DMA)
guard(mutex)(&idev->tx_lock)
state >=3D THC_IPTS_DMA  /* true */
put_unaligned_le32(code, frame)   <-- use-after-free / NULL deref

Loading idev->tx_frame after taking tx_lock and checking state, and
synchronizing buffer reallocation and state publication with tx_lock (or
acquire/release ordering on state), would close this window.

> +	/*
> +	 * The handler thread delivers the completion of this write, so mark the
> +	 * wait: a reset that is queued while it runs has to leave the line open
> +	 * until the completion has arrived.
> +	 */
> +	WRITE_ONCE(idev->tx_in_flight, true);
> +	ret =3D thc_dma_write(idev->thc, frame, THC_IPTS_TX_HDR_SIZE + padded);
> +	WRITE_ONCE(idev->tx_in_flight, false);

[Severity: Medium]
Can thc_dma_write() stall for its full 1-second timeout because
idev->tx_in_flight is set after checking recover_state?

Between checking THC_IPTS_RECOVER_PENDING / STOPPING and setting
tx_in_flight, an error interrupt or thc_ipts_stop() can run while
tx_in_flight is still false:

CPU0 (thc_ipts_send)              CPU1 (thc_ipts_thread / recover)
lock(&idev->tx_lock)
PENDING / STOPPING =3D=3D 0
                                  thc_ipts_request_recover()
                                    set_bit(PENDING)
                                    schedule_work(&recover_work)
                                  thc_ipts_thread()
                                    tx_in_flight =3D=3D false && PENDING
                                    /* leaves port IRQ masked */
                                  thc_ipts_recover()
                                    mutex_lock(&idev->tx_lock) /* blocks */
WRITE_ONCE(tx_in_flight, true)
thc_dma_write()                   <-- waits 1s; IRQ is masked

The same stall occurs if thc_ipts_stop() sets STOPPING and blocks on
tx_lock while an intervening thc_ipts_thread() sees tx_in_flight false and
leaves interrupts masked.  Setting tx_in_flight before checking
recover_state with paired memory barriers (and checking recover_state
before tx_in_flight in thc_ipts_thread()) avoids missing either flag.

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
Should frames whose declared length exceeds the buffer or delivered byte
count be dropped instead of clamped?

The kernel-doc states that a frame whose length runs past the buffer is
dropped, but clamping with min_t() still dispatches the truncated payload.
For THC_IPTS_RX_DESC, thc_ipts_descriptor() then latches have_desc =3D true
with an incomplete report descriptor, blocking subsequent retries.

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
> +	WRITE_ONCE(idev->state, THC_IPTS_DMA);
> +
> +	thc_interrupt_enable(idev->thc, true);

[Severity: Medium]
Can publishing THC_IPTS_DMA before unmasking interrupts leave a failed
recovery with an unhandled level-triggered interrupt storm?

Because the shared INTx handler is already registered when thc_ipts_start()
runs and RXDMA2 is armed inside thc_ipts_dma_start(), a shared interrupt
can trigger recovery between setting state and unmasking:

CPU0 (thc_ipts_start)             CPU1 (shared INTx -> recover)
WRITE_ONCE(state, THC_IPTS_DMA)
                                  thc_ipts_hardirq() -> IRQ_WAKE_THREAD
                                  thc_ipts_thread()
                                    transfer error -> request_recover()
                                  thc_ipts_recover()
                                    thc_rxdma_reset() fails
                                    WRITE_ONCE(state, THC_IPTS_CONFIG)
                                    /* intentionally leaves IRQ masked */
thc_interrupt_enable(thc, true)   <-- unmasks while state =3D=3D CONFIG

Once unmasked, an asserted level-triggered THC interrupt hits
thc_ipts_hardirq(), which sees state < THC_IPTS_DMA and returns IRQ_NONE
without masking, storming the shared INTx line until the spurious IRQ
detector disables it.

[Severity: Medium]
Even when recovery does not fail, can thc_interrupt_enable(idev->thc, true)
unmask the port underneath an already-running thc_ipts_thread() or
thc_rxdma_reset()?

If a shared INTx interrupt fires right after WRITE_ONCE(idev->state,
THC_IPTS_DMA), thc_ipts_hardirq() masks the port and wakes
thc_ipts_thread(), which expects the port to remain masked while draining
status registers or while thc_ipts_recover() runs thc_rxdma_reset().
CPU0 then executes thc_interrupt_enable(idev->thc, true) unconditionally,
breaking that masking invariant.

> @@ -215,11 +389,39 @@ int thc_ipts_start(struct thc_ipts *idev)
>   */
>  void thc_ipts_stop(struct thc_ipts *idev)
>  {

[ ... ]

>  	if (READ_ONCE(idev->state) >=3D THC_IPTS_CONFIG)
>  		thc_ipts_touch_set(idev, false);
> =20
> -	/* Keep the touch IC in reset until the next start. */
> -	thc_tic_reset(idev->thc, true);
> -	thc_interrupt_quiesce(idev->thc, true);
> +	if (READ_ONCE(idev->state) >=3D THC_IPTS_RESET)
> +		thc_tic_reset(idev->thc, true);
> +
> +	/*
> +	 * The tables are not devm-managed; release them even if the engine did
> +	 * not stop.  A port that never reached CONFIG was never unquiesced.
> +	 */
> +	if (READ_ONCE(idev->state) >=3D THC_IPTS_CONFIG &&
> +	    thc_interrupt_quiesce(idev->thc, true))
> +		dev_warn(idev->dev, "engine did not stop, releasing anyway\n");
> +	thc_ipts_dma_stop(idev);

[Severity: Medium]
Should thc_ipts_stop() quiesce external touch interrupts and stop DMA
before disabling touch via PIO and asserting DEVRST?

At this point only host CPU interrupt delivery is masked; the external
interrupt sequencer is still unquiesced and RXDMA2 is still armed.
Asserting thc_tic_reset(idev->thc, true) while RXDMA2 can autonomously
issue SPI DMA transfers risks wedging the engine so
thc_interrupt_quiesce(true) times out, after which thc_ipts_dma_stop()
unmaps scatterlists and frees PRD tables while hardware failed to idle.

[Severity: Medium]
Does guarding thc_interrupt_quiesce(idev->thc, true) with state >=3D
THC_IPTS_CONFIG skip re-quiescing the port when thc_ipts_touch_set() fails?

In thc_ipts_start(), thc_interrupt_quiesce(idev->thc, false) runs while
idev->state is still THC_IPTS_RESET, before thc_ipts_touch_set(idev, true)
and before idev->state advances to THC_IPTS_CONFIG.  If
thc_ipts_touch_set() fails, thc_ipts_stop() skips re-quiescing and leaves
the port unquiesced in hardware.

> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c b/drivers/hi=
d/intel-thc-hid/intel-ipts/pci-ipts.c
> index 481a6a082331c..0a776291f113e 100644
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
while idev->buf_rx stores the 4 KiB-rounded rx.  If max_rx grows from, say,
512 to 4096 bytes on a later start, rx <=3D idev->buf_rx skips reallocation,
and thc_ipts_descriptor() and thc_ipts_feature() then clamp memcpy()
against the new larger idev->max_rx, overflowing the smaller slab
allocations.  Allocating desc and feature with size rx (or tracking their
allocated size separately) avoids the mismatch.

[Severity: Low]
Could these four buffers use kvmalloc() / kvfree() instead of kmalloc()?

THC_IPTS_RX_MAX and THC_IPTS_TX_BUF_SIZE() allow up to 64 KiB (order 4 on
x86_64, above PAGE_ALLOC_COSTLY_ORDER), and all four buffers are accessed
strictly from the CPU without DMA mapping.  Using kvmalloc() avoids
unnecessary high-order contiguous allocation stalls or -ENOMEM failures
under fragmented memory.

[ ... ]

> +int thc_ipts_dma_start(struct thc_ipts *idev)
> +{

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
Does a failure in thc_dma_allocate() cause a NULL pointer dereference in
release_dma_buffers() during probe error unwind?

thc_dma_set_max_packet_sizes() marks THC_RXDMA2 and THC_TXDMA as
THC_DMA_ENABLED while their prd_tbls pointers are still NULL.  If
thc_dma_allocate() fails on THC_RXDMA2, THC_TXDMA remains THC_DMA_ENABLED
with prd_tbls =3D=3D NULL, and thc_ipts_probe() unwinds via thc_ipts_stop()=
 ->
thc_ipts_dma_stop() -> thc_dma_release() -> release_dma_buffers():

drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c:release_dma_buffers() {
    ...
	memset(config->prd_tbls, 0, prd_tbls_size);

	if (config->prd_tbls) {
    ...
}

That dereferences NULL before the if (config->prd_tbls) check.

[ ... ]

> +static irqreturn_t thc_ipts_hardirq(int irq, void *data)
> +{
> +	struct thc_ipts *idev =3D data;
> +
> +	/* Nothing of ours is pending: the cause belongs to a sharer. */
> +	if (READ_ONCE(idev->state) < THC_IPTS_DMA)
> +		return IRQ_NONE;
> +
> +	/* Level triggered and shared: mask first, or it stays asserted. */
> +	thc_interrupt_enable(idev->thc, false);
> +
> +	/*
> +	 * A reset in flight owns the status registers and acknowledges nothing,
> +	 * but the level it is about to clear is ours and stays asserted until
> +	 * the reset has run: claim it here, masked, instead of feeding an
> +	 * unhandled level to the spurious detector.
> +	 */
> +	if (test_bit(THC_IPTS_RECOVER_RUNNING, &idev->recover_state))
> +		return IRQ_HANDLED;
> +
> +	/*
> +	 * A teardown still needs this thread: it delivers the completion a
> +	 * pending write holds the bus lock for.
> +	 */
> +	return IRQ_WAKE_THREAD;
> +}

[Severity: Medium]
Can thc_ipts_hardirq() check whether THC actually has a pending interrupt
before masking and waking thc_ipts_thread()?

Once idev->state reaches THC_IPTS_DMA, every interrupt from any unrelated
PCI device sharing the legacy INTx line executes an uncached MMIO RMW to
mask THC and wakes thc_ipts_thread() for two more MMIO RMWs and eight
status reads before returning IRQ_NONE.  When any sharer uses IRQF_ONESHOT,
returning IRQ_WAKE_THREAD also keeps the entire shared INTx line masked
until thc_ipts_thread() finishes.

[Severity: Low]
Does thc_ipts_hardirq() need an MMIO readback flush after masking, and
should it avoid claiming unrelated shared interrupts during recovery?

thc_interrupt_enable(idev->thc, false) ends in a posted iowrite32(), so on
non-oneshot level-triggered INTx the asserted level can immediately
re-enter thc_ipts_hardirq() after EOI until the write reaches the device.
Also, returning IRQ_HANDLED unconditionally while THC_IPTS_RECOVER_RUNNING
is set claims interrupts raised by peer devices sharing the INTx line while
thc_rxdma_reset() sleeps.

[ ... ]

> +	if (thc_rxdma_reset(idev->thc)) {
> +		dev_err(idev->dev, "cannot reset the receive engine\n");
> +		WRITE_ONCE(idev->state, THC_IPTS_CONFIG);
> +		WRITE_ONCE(idev->recover_seq, READ_ONCE(idev->recover_seq) + 1);
> +		clear_bit(THC_IPTS_RECOVER_PENDING, &idev->recover_state);
> +		clear_bit(THC_IPTS_RECOVER_RUNNING, &idev->recover_state);
> +		wake_up(&idev->wq);
> +		return;
> +	}
> +
> +	/* The reset is done; clear both flags before waking waiters. */
> +	WRITE_ONCE(idev->recover_seq, READ_ONCE(idev->recover_seq) + 1);
> +	clear_bit(THC_IPTS_RECOVER_PENDING, &idev->recover_state);
> +	clear_bit(THC_IPTS_RECOVER_RUNNING, &idev->recover_state);
> +	wake_up(&idev->wq);
> +
> +	if (!test_bit(THC_IPTS_RECOVER_STOPPING, &idev->recover_state))
> +		thc_interrupt_enable(idev->thc, true);

[Severity: Medium]
Does thc_ipts_recover() unmask interrupts with stale W1C error status bits
still latched?

thc_ipts_thread() skips acknowledging status registers once
THC_IPTS_RECOVER_RUNNING is set, assuming the reset clears them, but
thc_rxdma_reset() and its callees never write-1-to-clear
THC_M_PRT_ERR_CAUSE, THC_M_PRT_INT_STATUS, or THC_M_PRT_READ_DMA_INT_STS_2.
Any error bit that latched before RXDMA2 paused immediately re-fires the
IRQ on unmask and triggers a spurious second recovery reset.

[Severity: Medium]
Can clearing PENDING and RUNNING before calling
thc_interrupt_enable(idev->thc, true) leave an admitted write stalled or
unmask underneath a new IRQ handler run?

After clearing PENDING/RUNNING and waking waiters while interrupts are
still masked, a concurrent thc_ipts_send() can enter thc_dma_write() and
then thc_ipts_stop() can set STOPPING before thc_ipts_recover() checks it:

CPU0 (thc_ipts_recover)           CPU1 (send / stop)
clear_bit(PENDING)
clear_bit(RUNNING)
wake_up(&idev->wq)
                                  thc_ipts_send()
                                    lock(&idev->tx_lock)
                                    thc_dma_write()  /* waits 1s */
                                  thc_ipts_stop()
                                    set_bit(STOPPING)
                                    lock(&idev->tx_lock)  /* blocks */
if (!test_bit(STOPPING))          <-- false; skips unmask

That leaves port interrupts masked until thc_dma_write() times out.
Similarly, a shared INTx interrupt arriving between clearing RUNNING and
calling thc_interrupt_enable(true) can wake thc_ipts_thread() or queue a
new overrun recovery, and CPU0 then unmasks the port underneath it.

> +static irqreturn_t thc_ipts_thread(int irq, void *data)
> +{

[ ... ]

> +	/* The port stays masked while reading: causes only leave status bits. =
*/
> +	for (pass =3D 0; pass < THC_IPTS_IRQ_PASSES; pass++) {
> +		int mask;
> +
> +		/* A reset owns the status registers: acknowledge nothing here. */
> +		if (test_bit(THC_IPTS_RECOVER_RUNNING, &idev->recover_state))
> +			break;
> +
> +		mask =3D thc_interrupt_handler(idev->thc);
> +
> +		if (mask =3D=3D BIT(THC_UNKNOWN_INT))
> +			break;

[Severity: Low]
Does this loop always perform a redundant second pass of
thc_interrupt_handler() on every normal DMA interrupt?

thc_interrupt_handler() only returns early for THC_NONDMA_INT,
THC_TXN_ERR_INT, and THC_FATAL_ERR_INT; for normal RXDMA2/TXDMA
interrupts it scans all eight status registers and combines all active bits
in a single pass.  Breaking after a non-early-returning mask would avoid
doubling the uncached MMIO reads on every touch report and match the core
behavior.

[ ... ]

> +	if (!test_bit(THC_IPTS_RECOVER_RUNNING, &idev->recover_state) &&
> +	    (READ_ONCE(idev->tx_in_flight) ||
> +	     (!test_bit(THC_IPTS_RECOVER_PENDING, &idev->recover_state) &&
> +	      !test_bit(THC_IPTS_RECOVER_STOPPING, &idev->recover_state))))
> +		thc_interrupt_enable(idev->thc, true);

[Severity: Medium]
Can unmasking here when tx_in_flight is true cause an IRQ and dmesg storm
for the full 1-second TxDMA timeout?

When a persistent level-asserted error (such as BUF_OVRRUN_ERR or
STALL_STS) occurs while thc_ipts_send() holds tx_lock in thc_dma_write(),
thc_ipts_recover() blocks on tx_lock before setting RUNNING.
thc_ipts_thread() then sees tx_in_flight true and unmasks the
level-triggered interrupt, which immediately re-triggers hardirq and
thc_ipts_thread() in a tight loop.

Because thc_interrupt_handler() prints un-ratelimited dev_err() messages
and returns early on the error before checking THC_WRDMA_CMPL_STATUS,
unmasking cannot deliver the TxDMA completion anyway and only floods the
CPU and kernel log until thc_dma_write() times out.

[ ... ]

> +	/*
> +	 * Remapping rejects MSI here, so take the legacy pin; MSI only if no
> +	 * pin.
> +	 */
> +	flags =3D IRQF_SHARED | IRQF_COND_ONESHOT;
> +	ret =3D pci_alloc_irq_vectors(pci, 1, 1, PCI_IRQ_INTX);

[Severity: Medium]
Does requesting IRQF_COND_ONESHOT trigger a lockdep invalid wait context
splat in thc_ipts_hardirq() when sharing INTx with an IRQF_ONESHOT handler?

When a sharer already uses IRQF_ONESHOT, __setup_irq() promotes this
action to IRQF_ONESHOT, keeping the primary hardirq wait context at
LD_WAIT_SPIN.  thc_ipts_hardirq() calls thc_interrupt_enable(idev->thc,
false) -> regmap_write_bits(), which acquires a regular spinlock_t
(LD_WAIT_CONFIG) because thc_regmap_cfg in intel-thc-dev.c sets .fast_io =3D
true without .use_raw_spinlock =3D true.  Setting .use_raw_spinlock =3D true
in thc_regmap_cfg resolves the violation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219112741.11-1=
-emfox@debian.org?part=3D3
