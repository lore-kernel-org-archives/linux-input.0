Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986216;
	b=l47o1d0aax66p8HSSMns42uQkSHo+ivxNNdHBX1L4YuyHQ8xhJl0bdrBYIjeSSXmhvtd
	 NEHZ0TLf6Ej1qX7wDNvA2XGdgKtp1qq6UOe2Zua/FLV892krzUA02vLDlvrYVehw7ZxRp
	 /dcUuufNiXa5Uaj9hdPHyB6ZSe6oRzqrHBIom4eFgVqDrP0FRQJFk5bG/LMW3bOuu/KX7
	 /YiH8aGwFH1SDh7GKxQtgm38d2H539cjJB/XTTXPZtgylQfnncESxdcfo5nKyfof3BoWL
	 xuoYAyxRKI0PHiWla8YV6t9D4UChn+iSgxjCMNE642cTsKxdOAhXntCxMgiM6uMvuEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986216;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YVSpemuITPXzQOgw/QepdEMp8DlQzruzVoamIpdSynA=;
	b=bhuI6caz9eb5S/5HmfYHuX2zp6dDpu/6qAnQhD0oK4BgO4Knpvzg6Axz+l5uSajZvUSD
	 Jscd1zZy9TMfCGSgbzjTu7vgV80HwcN5ZpWIp9/iPOylkSkLG3nWQ4uC2isNzKOp1oCwn
	 ejhKWnlzedtWLm5yaeFDkocUs9jLl/e4lrwfqz40eQlY9lEtuRWjQ8khV+HZ8M/hD/laE
	 +UIrI2vfC1nbdMjlWRRb7uexNBM+fi/Arl68cHzLHs4k60e+L+XEssthnPBILmEN8ss+E
	 IhxaZfTwuKeA8iCgNewrNo1TKfK5X2MHppHAZRgpJbyG1zBaamyif/EX9c5/ZzYgw/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jOnhrPUM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF9F2606A31A
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 10:50:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jOnhrPUM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 465071F0093B;
	Fri, 11 Dec 2026 10:50:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796986215;
	bh=YVSpemuITPXzQOgw/QepdEMp8DlQzruzVoamIpdSynA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jOnhrPUM1n+uf7EyCU8h6/ebgz9927lNcfe4Z0QvXHzvge8R+OjnhJIsJnIs2zBWx
	 LJNCqk7KydyhezjhjOwV/q7RsnXcBOr/rWEjyCHfxGTlpKwHbJHoh6chKmZ+ah27Hb
	 6M7hJYt/dcuqIacyFUflVrGDiR5GYD8FMByA5qAYTW9Epdr1m6kisOnUslG+Ac1M+Q
	 dRiXPyubTSwdasw18b+J+NUS9rvd9dB0fjXTKd/z1sqBDvdfdqKoKH62EVDbmTqBOk
	 HI+FI3Zw6dj7mOM7HwMMvC1w3CcCrQVd4DQpR+Gt92ysOW2U+kBiGye70nC0KavS9+
	 3miWUPt9QfMFw==
Message-ID: <sashiko-outbox-263158@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 3/6] HID: intel-thc-hid: intel-ipts: Receive reports
Reply-To: sashiko-reviews@lists.linux.dev
To: "Emfox Zhou" <emfox@debian.org>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211091726.724817-3-emfox@debian.org>
References: <cover.1796968819.git.emfox@debian.org>
 <20261211091726.724817-3-emfox@debian.org>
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
Date: Fri, 11 Dec 2026 10:50:14 +0000

Thank you for your contribution! Sashiko AI review found 14 potential
issues to consider:
- [Medium] HID: intel-ipts: stale tx_frame loaded before tx_lock in
  thc_ipts_send()
- [Medium] HID: intel-ipts: tx_in_flight race leaves IRQ masked in
  thc_ipts_send()
- [Medium] HID: intel-ipts: thc_ipts_recover() clears flags before
  unmasking IRQ
- [Medium] HID: intel-ipts: thc_ipts_stop() skips quiesce after
  touch_set() failure
- [Medium] intel-ipts: heap buffer overflow in desc/feature buffers
  after resize
- [Medium] intel-ipts: shared IRQ race unmasks port during handler or
  recovery
- [Medium] intel-ipts: recovery flag clear before unmask stalls send on
  stop
- [Medium] intel-ipts: IRQ and log storm during overrun with in-flight
  write
- [Medium] HID: intel-ipts: thc_ipts_recover() leaves stale error status
  before unmasking
- [Medium] HID: intel-ipts: thc_ipts_hardirq() does not filter shared
  INTx interrupts
- [Low] HID: intel-ipts: thc_ipts_handle_frame() clamps oversized frames
- [Low] HID: intel-ipts: thc_ipts_feature() can overwrite unconsumed
  reply
- [Low] intel-ipts: redundant second thc_interrupt_handler() pass per
  DMA IRQ
- [Low] HID: intel-ipts: order-4 kmalloc() for CPU buffers in
  thc_ipts_buf_alloc()
--

commit 8da2371a567ecf8beb0fb4a77d826ecdd50f7fed
Author: Emfox Zhou <emfox@debian.org>

HID: intel-thc-hid: intel-ipts: Receive reports

This commit configures the THC RXDMA2 and TXDMA engines, registers the port
interrupt handler, adds frame transmit and receive dispatch helpers, and
introduces workqueue-based receive engine recovery on transfer errors.

> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c b/drive=
rs/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
> index 59e9ea4edc92f..2ee43c6302811 100644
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
Can snapshotting idev->tx_frame before taking idev->tx_lock and checking
idev->state cause a use-after-free or NULL pointer dereference?

thc_ipts_start() calls thc_ipts_buf_alloc(), which can free and reallocate
idev->tx_frame without holding idev->tx_lock, and then publishes
THC_IPTS_DMA with WRITE_ONCE():

CPU0                                CPU1
thc_ipts_send()
  frame =3D idev->tx_frame
                                    thc_ipts_start()
                                      thc_ipts_buf_alloc()
                                        kfree(idev->tx_frame)
                                        idev->tx_frame =3D kmalloc(...)
                                      WRITE_ONCE(idev->state, THC_IPTS_DMA)
  mutex_lock(&idev->tx_lock)
  put_unaligned_le32(..., frame)    <-- use-after-free

Loading idev->tx_frame after acquiring idev->tx_lock and checking
idev->state, while synchronizing buffer reallocation and state publication
with idev->tx_lock, avoids using a stale pointer.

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
leave interrupts masked across thc_dma_write()?

In the window between checking recover_pending and setting tx_in_flight,
thc_ipts_thread() can queue recovery and exit with interrupts masked:

CPU0                                CPU1
thc_ipts_send()
  mutex_lock(&idev->tx_lock)
  check stopping, recover_pending
                                    thc_ipts_thread()
                                      thc_interrupt_enable(..., false)
                                      thc_ipts_request_recover()
                                        recover_pending =3D true
                                      sees tx_in_flight =3D=3D false
                                      exits with IRQ masked
  tx_in_flight =3D true
  thc_dma_write()                   <-- waits 1s for masked IRQ

Because thc_ipts_recover() blocks on idev->tx_lock, thc_dma_write() hits
its 1-second timeout and stalls recovery.  The same race occurs if
thc_ipts_stop() sets stopping in that window while an interrupt runs.
Publishing tx_in_flight before the flag checks with paired smp_mb()
barriers (or serializing the flags under a lock) closes the window.

[ ... ]

> +static void thc_ipts_feature(struct thc_ipts *idev, const u8 *data,
> +			     size_t len)
> +{
> +	if (!len)
> +		return;
> +
> +	/* Only a frame that arrives while a request is waiting is taken. */
> +	mutex_lock(&idev->feature_lock);
> +	if (!idev->feature_pending ||
> +	    (idev->feature_id && data[0] !=3D idev->feature_id)) {
> +		mutex_unlock(&idev->feature_lock);
> +		return;
> +	}
> +
> +	len =3D min(len, idev->max_rx);
> +	memcpy(idev->feature, data, len);
> +	idev->feature_len =3D len;
> +	WRITE_ONCE(idev->feature_done, true);
> +	mutex_unlock(&idev->feature_lock);
> +
> +	wake_up(&idev->wq);
> +}

[Severity: Low]
Can a second matching THC_IPTS_RX_FEATURE frame overwrite idev->feature
before the woken waiter consumes the first answer?

Unlike thc_ipts_descriptor(), which rejects subsequent frames once
idev->have_desc is set, thc_ipts_feature() does not check
idev->feature_done under idev->feature_lock.  If a second matching frame
arrives in the same thc_ipts_read_frames() loop or before the waiter
acquires feature_lock, it replaces idev->feature and idev->feature_len.

[ ... ]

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
Does thc_ipts_handle_frame() contradict its kernel-doc by clamping
oversized frames instead of dropping them?

When the header length exceeds capacity or len - THC_IPTS_RX_HDR_SIZE, the
code dispatches the truncated payload rather than returning.  For a
truncated THC_IPTS_RX_DESC frame, that latches a corrupt descriptor into
idev->desc and blocks retries.

[ ... ]

> @@ -216,11 +392,40 @@ int thc_ipts_start(struct thc_ipts *idev)
>   */
>  void thc_ipts_stop(struct thc_ipts *idev)
>  {
> +	/*
> +	 * Refuse requests, then wait for one inside thc_dma_write(): its
> +	 * completion comes through this handler.
> +	 */
> +	WRITE_ONCE(idev->stopping, true);
> +	wake_up(&idev->wq);
> +	mutex_lock(&idev->tx_lock);
> +	mutex_unlock(&idev->tx_lock);

[Severity: Medium]
Can setting idev->stopping before waiting on idev->tx_lock stall a
concurrent thc_ipts_send() when racing with thc_ipts_recover()?

Because thc_ipts_recover() clears recover_pending and recovering and wakes
waiters before checking idev->stopping and unmasking interrupts, a newly
admitted transmit can be left with interrupts disabled:

CPU0                  CPU1                  CPU2
thc_ipts_recover()
  recover_pending =3D 0
  recovering =3D 0
  wake_up(&idev->wq)
                      thc_ipts_send()
                        lock(&tx_lock)
                        thc_dma_write()
                                            thc_ipts_stop()
                                              stopping =3D true
                                              lock(&tx_lock) <-- blocks
  if (!stopping)
    (skipped)         <-- waits 1s for masked IRQ

Both thc_dma_write() and thc_ipts_stop() then stall for the full 1-second
timeout.

[ ... ]

> +	/*
> +	 * The tables are not devm-managed; release them even if the engine did
> +	 * not stop.  A port that never reached CONFIG was never unquiesced.
> +	 */
> +	if (READ_ONCE(idev->state) >=3D THC_IPTS_CONFIG &&
> +	    thc_interrupt_quiesce(idev->thc, true))
> +		dev_warn(idev->dev, "engine did not stop, releasing anyway\n");

[Severity: Medium]
Does thc_ipts_stop() leave the port unquiesced when thc_ipts_touch_set()
fails during thc_ipts_start()?

thc_ipts_start() calls thc_interrupt_quiesce(idev->thc, false) while
idev->state is still THC_IPTS_RESET, and only advances idev->state to
THC_IPTS_CONFIG after thc_ipts_touch_set(idev, true) succeeds.  If
thc_ipts_touch_set() fails, this guard skips
thc_interrupt_quiesce(idev->thc, true) during rollback.

> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c b/drivers/hi=
d/intel-thc-hid/intel-ipts/pci-ipts.c
> index 481a6a082331c..c45189636f32f 100644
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

[ ... ]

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

[Severity: Medium]
Can skipping reallocation when max_rx grows within the same 4 KiB page
overflow idev->desc and idev->feature?

idev->desc and idev->feature are allocated with the unrounded idev->max_rx,
while idev->buf_rx stores the 4 KiB-rounded rx.  If the controller reports
2048 bytes on the first start and 4096 bytes after a resume, rx <=3D buf_rx
returns early without reallocating, and thc_ipts_descriptor() and
thc_ipts_feature() clamp memcpy() against the larger idev->max_rx, writing
past the end of the slab allocation.  Allocating idev->desc and
idev->feature with rx bytes avoids the mismatch.

[Severity: Low]
Can these kmalloc() calls fail or stall under memory fragmentation when the
controller reports buffers up to 64 KiB?

THC_IPTS_RX_MAX and THC_IPTS_TX_BUF_SIZE() allow frames up to 64 KiB
(order 4 on x86_64, above PAGE_ALLOC_COSTLY_ORDER).  None of these four
buffers are used for DMA, as the core copies through scatterlists with
sg_copy_to_buffer() and sg_copy_from_buffer(), so using kvmalloc() and
kvfree() avoids requiring four order-4 contiguous blocks.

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
> +	if (READ_ONCE(idev->recovering))
> +		return IRQ_HANDLED;
> +
> +	/*
> +	 * A teardown still needs this thread: it delivers the completion a
> +	 * pending write holds the bus lock for.
> +	 */
> +	return IRQ_WAKE_THREAD;
> +}

[Severity: Medium]
Does thc_ipts_hardirq() wake thc_ipts_thread() on every interrupt from
other devices sharing the legacy INTx line?

thc_ipts_probe() requests the INTx line with IRQF_SHARED |
IRQF_COND_ONESHOT, but thc_ipts_hardirq() never checks whether THC actually
has an interrupt pending before masking THC and returning IRQ_WAKE_THREAD.
Every sharer interrupt therefore performs MMIO read-modify-writes and eight
status reads in thc_ipts_thread(), and when any sharing driver uses
IRQF_ONESHOT, holds the entire shared INTx line masked until
thc_ipts_thread() finishes.  Checking pending THC interrupt status in
hardirq using the fast_io regmap allows returning IRQ_NONE immediately.

[ ... ]

> +	if (thc_rxdma_reset(idev->thc)) {
> +		/* Nothing left to reset: stay masked and fail with -ENODEV. */
> +		dev_err(idev->dev, "cannot reset the receive engine\n");
> +		WRITE_ONCE(idev->state, THC_IPTS_CONFIG);
> +		WRITE_ONCE(idev->recover_seq, READ_ONCE(idev->recover_seq) + 1);
> +		WRITE_ONCE(idev->recover_pending, false);
> +		WRITE_ONCE(idev->recovering, false);
> +		wake_up(&idev->wq);
> +		return;
> +	}

[Severity: Medium]
Does thc_ipts_recover() leave latched pre-reset error status bits uncleared
before re-enabling interrupts?

thc_ipts_hardirq() claims interrupts while recovering is set and
thc_ipts_thread() stops acknowledging status registers, relying on recovery
to clear the pending error.  However, thc_rxdma_reset() never clears the
W1C status bits in THC_M_PRT_ERR_CAUSE, THC_M_PRT_INT_STATUS, or
THC_M_PRT_READ_DMA_INT_STS_{1,2}, so unmasking interrupts immediately
re-asserts any latched error and triggers a spurious second recovery.

> +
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
Can clearing recover_pending and recovering before calling
thc_interrupt_enable(idev->thc, true) leave a woken thc_ipts_send() stuck
with interrupts masked?

If a woken caller enters thc_ipts_send() and starts thc_dma_write() while
interrupts are still masked, and thc_ipts_stop() sets idev->stopping before
the stopping check here, thc_ipts_recover() skips unmasking interrupts and
the transmit times out after 1 second.  Re-enabling interrupts before
clearing idev->recovering (or serializing unmasking with idev->tx_lock)
avoids this window.

[Severity: Medium]
Can a shared INTx interrupt in the window between clearing idev->recovering
and calling thc_interrupt_enable(idev->thc, true) cause thc_ipts_recover()
to unmask the port underneath thc_ipts_thread()?

CPU0                                CPU1
thc_ipts_recover()
  recover_pending =3D false
  recovering =3D false
                                    <shared INTx> -> thc_ipts_hardirq()
                                      returns IRQ_WAKE_THREAD
                                    thc_ipts_thread()
                                      thc_interrupt_enable(..., false)
                                      hits error -> recover_pending =3D true
                                      leaves IRQ masked
  if (!stopping)
    thc_interrupt_enable(..., true) <-- unmasks asserted overrun IRQ

The same race exists in thc_ipts_start(), which publishes
WRITE_ONCE(idev->state, THC_IPTS_DMA) before calling
thc_interrupt_enable(idev->thc, true).

[ ... ]

> +	/* The port stays masked while reading: causes only leave status bits. =
*/
> +	for (pass =3D 0; pass < THC_IPTS_IRQ_PASSES; pass++) {
> +		int mask;
> +
> +		/* A reset owns the status registers: acknowledge nothing here. */
> +		if (READ_ONCE(idev->recovering))
> +			break;
> +
> +		mask =3D thc_interrupt_handler(idev->thc);
> +
> +		if (mask =3D=3D BIT(THC_UNKNOWN_INT))
> +			break;

[Severity: Low]
Does this loop run a redundant second thc_interrupt_handler() pass on every
normal DMA interrupt?

thc_interrupt_handler() only returns early for THC_NONDMA_INT,
THC_TXN_ERR_INT, and THC_FATAL_ERR_INT; for normal DMA causes such as
THC_RXDMA2_INT and THC_TXDMA_INT it already scans all eight status
registers in a single pass.  Breaking after a non-early-return mask avoids
eight extra MMIO reads per report interrupt (and the comment above
THC_IPTS_IRQ_PASSES claiming one cause per pass is inaccurate).

[ ... ]

> +	if (!READ_ONCE(idev->recovering) &&
> +	    (READ_ONCE(idev->tx_in_flight) ||
> +	     (!READ_ONCE(idev->recover_pending) &&
> +	      !READ_ONCE(idev->stopping))))
> +		thc_interrupt_enable(idev->thc, true);

[Severity: Medium]
Can re-enabling interrupts here when idev->tx_in_flight is true cause an
IRQ and kernel log storm during an RxDMA overrun?

When a persistent overrun or stall occurs while a transmit is waiting in
thc_dma_write(), thc_interrupt_handler() prints an un-ratelimited dev_err()
and returns early with BIT(THC_TXN_ERR_INT) before checking
THC_M_PRT_WRITE_INT_STS_OFFSET.  Because thc_ipts_recover() is blocked on
idev->tx_lock before it can set idev->recovering, unmasking the still-
asserted overrun level re-triggers the handler in a tight loop for the full
1-second TxDMA timeout without ever delivering the TxDMA completion.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796968819.gi=
t.emfox@debian.org?part=3D3
