Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929126;
	b=jRH+NV16smVVy2PzULtvXVFtUuqQ9z0cs/yxusOpuzsEzZdj63unoqUBImzasal7WwrW
	 isC4Q3pdxK3pX7GrPbL0VXZbTOQjk9F5aoQ04fagE4c8Ek/dc5iC3UBQ6Tk76kZqCF2FZ
	 zI/cy6LKhllX1i9CP+Mcv/kl22gDj0pqMHkYGsVsZyhcWplQlVZ+LbAczVtFuzlzp9/iu
	 fjwd26aQ/9LVjFtS8mGbonG1k/JhhhopkNhbSlNIWjvYElOyY7UR1XCJbsfGL5A7b0URm
	 MfdAd11i9AQwDvLjH5VwFtXmqP0Vb7U2tcHFewWFxSsiuFwh9A2jQbJg1vTDu5sHbTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929126;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RUEavu8TvP5bcBpQeR+zzEoVMew433PM4tBhrXKmdzk=;
	b=gZ3BmBqFlVw8j0bXs+adPRa+SKoh5Z0Emn9Dn+3uI/VK5ur+WJRqNegsvVrwyY8DtP+d
	 8Oig/hhNjw47FEVOAqQ2S6fQgyVfNJPVV/BbqQsdM0YnOYi6sVvcITlwjqiyPQtawpJN4
	 he14z1HamPv5U6RnLZjBnWnFwH0xfWj1yJ2NBTrh6r1PNdp+IQVOpqi9DknR7zzad9oxH
	 Qgbz5WCB4unbWZ/bJbuEXXDKIT2BVS58rAW+I46mZ2FqunfR8ezNeQ1W+Aj+c/2QYhAgo
	 Oe+IA6u4ShOFpwQiep3tlCYzFIzhCCvvTzTWFcZnynlpkqm0xZxLFsBOs42Il+fiz7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DKBfAQrM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE655606A31A
	for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 08:45:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DKBfAQrM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 288461F000D9;
	Tue, 22 Dec 2026 08:45:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797929126;
	bh=RUEavu8TvP5bcBpQeR+zzEoVMew433PM4tBhrXKmdzk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DKBfAQrMF52DIuZlTIoZqdafmQRBOY7oetD6RcPESP5oSiYCjHEVZDu8M5ul86fn3
	 TGkLRP82555aY/7aXK/Uoa39c7pqycS+fyLMdejYBnR5ttyJ/UXaGcCdcbwpPh5q3w
	 f8ojk6UN6kjGLVJBee2Fm37XlJmejfmDLPc1t4JPSoS548PkbuRfTtLvpkG9M94TW4
	 v6EOPd868NlY9yHRfbEB0LR0DBoyundnWv+ZzJTPZNU8H39lnNjFerPOOnoPjGskFY
	 DDu8i2wunX7FO2mO89vJn1N0j3T7vAna31BB91GLkoGT6QQppohgSiB95NlNJ4Fw3y
	 oId/H8cKm2E5Q==
Message-ID: <sashiko-outbox-284016@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 6/6] HID: intel-thc-hid: intel-ipts: Document the
 IPTS mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Emfox Zhou" <emfox@debian.org>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261222083114.4-7-emfox@debian.org>
References: <20261222083114.4-1-emfox@debian.org>
 <20261222083114.4-7-emfox@debian.org>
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
Date: Tue, 22 Dec 2026 08:45:25 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] HID: intel-ipts: heap OOB write in thc_ipts_feature() on
  sub-4K max_rx growth
- [Medium] HID: intel-ipts: port left unquiesced when
  thc_ipts_touch_set() fails
- [Medium] HID: intel-ipts: unconditional THC_IPTS_UP write clobbers
  recovery failure
- [Medium] HID: intel-ipts: tx_in_flight race in thc_ipts_send() leaves
  IRQ masked
- [Medium] HID: intel-ipts: unlocked tx_frame load in thc_ipts_send()
  races with realloc
- [Low] HID: intel-ipts: thc_ipts_recover() publishes STOPPED before
  unmasking IRQ
--

commit cc8840628b964396bf99a02f4a85b8deaa7ebd49
Author: Emfox Zhou <emfox@debian.org>

HID: intel-thc-hid: intel-ipts: Document the IPTS mode

This commit documents the THC IPTS mode in Documentation/hid/intel-thc-hid.=
rst,
covering the configuration block, frame format, data window, bring-up seque=
nce,
and driver structure.

> diff --git a/Documentation/hid/intel-thc-hid.rst b/Documentation/hid/inte=
l-thc-hid.rst
> index 8b378c57b5aac..5805bab13501d 100644
> --- a/Documentation/hid/intel-thc-hid.rst
> +++ b/Documentation/hid/intel-thc-hid.rst

[ ... ]

> @@ -590,7 +594,161 @@ To debug THC, event tracing mechanism is used. To e=
nable debug logs::

[ ... ]

> +7.4 Enabling and Flow Control
> +-----------------------------
> +
> +The driver releases the port from quiesce after it has read the configur=
ation
> +block and applied the timing, and before it enables the touch engine.  On
> +tested controllers, quiescing holds back the device interrupt and the da=
ta
> +path but not configuration access, which is why the block is read while =
the
> +port is still quiesced.  The driver then enables the touch engine, confi=
gures
> +and arms the DMA engines, and enables the port interrupt.

[Severity: Medium]
Does thc_ipts_start() leave the port unquiesced if thc_ipts_touch_set() fai=
ls?

In drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c, thc_ipts_start()
calls thc_interrupt_quiesce(idev->thc, false) before thc_ipts_touch_set(),
and only advances idev->state from THC_IPTS_RESET to THC_IPTS_CONFIG after
thc_ipts_touch_set() succeeds.

When thc_ipts_touch_set() fails, both thc_ipts_probe() and thc_ipts_resume()
unwind through thc_ipts_stop(), which skips thc_interrupt_quiesce(idev->thc,
true) because idev->state is still below THC_IPTS_CONFIG.  Re-quiescing on
that error path would keep the teardown invariant intact.

[ ... ]

> +System sleep stops and restarts only the port.  The HID device and its h=
idraw
> +node stay, so a daemon keeps its file descriptor across suspend.  On tes=
ted
> +controllers the streaming mode is not retained across resume, so ``iptsd=
``
> +has to send the set feature request for feature report ID 5 again after
> +resume.

[Severity: Medium]
Can thc_ipts_send() write to a freed or NULL tx_frame during resume buffer
reallocation?

Because idev->hid stays registered across suspend and resume, a non-freezab=
le
HID worker such as hidinput_led_worker() can call hid_hw_raw_request() ->
thc_ipts_hid_raw_request() -> thc_ipts_send() concurrently with
thc_ipts_resume() -> thc_ipts_start() -> thc_ipts_buf_alloc().

In drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c, thc_ipts_send()
loads idev->tx_frame into a local pointer before acquiring idev->tx_lock or
checking idev->state, while thc_ipts_buf_alloc() frees and replaces
idev->tx_frame without holding idev->tx_lock:

CPU0 (hidinput_led_worker)        CPU1 (thc_ipts_resume)
thc_ipts_send()
  frame =3D idev->tx_frame
                                  thc_ipts_start()
                                    thc_ipts_buf_alloc()
                                      thc_ipts_buf_free()
                                      idev->tx_frame =3D kmalloc(...)
                                    WRITE_ONCE(idev->state, THC_IPTS_DMA)
  mutex_lock(&idev->tx_lock)
  put_unaligned_le32(..., frame)  <-- use-after-free
  thc_dma_write(..., frame, ...)

Once thc_ipts_start() publishes THC_IPTS_DMA, CPU0 passes the state checks,
writes through the freed (or NULL, after a prior -ENOMEM) pointer, and pass=
es
it to thc_dma_write().  Loading idev->tx_frame under idev->tx_lock after the
state checks, and holding idev->tx_lock around reallocation in
thc_ipts_buf_alloc(), would close the race.

[ ... ]

> +The frame buffers are sized from the configuration block and allocated o=
nce,
> +so a start after a resume reuses them instead of allocating again; a sta=
rt
> +that reports larger sizes, which is not expected, replaces them.  The HID
> +device is registered once, from probe and after the port is up, because =
the
> +descriptor handshake runs over the DMA engines.

[Severity: Medium]
Can thc_ipts_feature() overflow idev->feature if max_rx grows within the sa=
me
4 KiB multiple across resume?

In drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c, thc_ipts_buf_alloc()
rounds idev->max_rx up to SZ_4K and records that value in idev->buf_rx, but
allocates idev->desc and idev->feature with unrounded idev->max_rx bytes:

drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c:thc_ipts_buf_alloc() {
	...
	size_t rx =3D round_up(idev->max_rx, SZ_4K);

	if (idev->rx_frame) {
		if (rx <=3D idev->buf_rx && idev->max_tx <=3D idev->buf_tx)
			return 0;
	...
	idev->rx_frame =3D kmalloc(rx, GFP_KERNEL);
	idev->tx_frame =3D kmalloc(idev->max_tx, GFP_KERNEL);
	idev->desc =3D kmalloc(idev->max_rx, GFP_KERNEL);
	idev->feature =3D kmalloc(idev->max_rx, GFP_KERNEL);
	...
}

If the controller reports a larger max_rx on resume that stays within the
same 4 KiB multiple (for example, 1024 growing to 2048 while buf_rx is 4096=
),
thc_ipts_buf_alloc() skips reallocation despite what this section documents.
thc_ipts_feature() then clamps against the new larger idev->max_rx and copi=
es
into the smaller idev->feature slab buffer, causing a heap out-of-bounds
write (thc_ipts_descriptor() uses the same unrounded clamp).

Allocating idev->desc and idev->feature with rx bytes, or tracking their
unrounded size separately from idev->buf_rx, fixes both the overflow and the
documentation mismatch.

[Severity: Medium]
Can the unconditional write of THC_IPTS_UP in thc_ipts_probe() and
thc_ipts_start() overwrite a failed-recovery downgrade?

thc_ipts_start() sets idev->state to THC_IPTS_DMA and enables interrupts
before thc_ipts_hid_add() runs during probe, and before writing THC_IPTS_UP
on resume.  If a transfer error triggers thc_ipts_recover() and
thc_rxdma_reset() fails, recovery downgrades idev->state to THC_IPTS_CONFIG
and leaves interrupts masked:

CPU0 (thc_ipts_probe)             CPU1 (thc_ipts_recover)
thc_ipts_start()
  thc_interrupt_enable(..., true)
thc_ipts_hid_add()
                                  thc_rxdma_reset() fails
                                  WRITE_ONCE(idev->state, THC_IPTS_CONFIG)
                                  recover_state =3D THC_IPTS_RECOVER_STOPPED
WRITE_ONCE(idev->state,           <-- clobbers THC_IPTS_CONFIG
           THC_IPTS_UP)

The same race exists in thc_ipts_start() on resume between
thc_interrupt_enable() and WRITE_ONCE(idev->state, THC_IPTS_UP).  Once
THC_IPTS_CONFIG is overwritten, later thc_ipts_send() calls stall for
1-second TxDMA timeouts instead of returning -ENODEV, and a shared INTx
interrupt wakes thc_ipts_thread() which unmasks the broken port.

Transitioning from THC_IPTS_DMA to THC_IPTS_UP with cmpxchg() would avoid
clobbering THC_IPTS_CONFIG.

> +
> +A transfer error is recovered from a work item and not from the threaded
> +handler: resetting the receive engine takes the bus lock, which the write
> +path holds while it waits for the completion the handler delivers.  The
> +work item masks the port before it touches the engine.

[Severity: Medium]
Is there a race between checking recover_state and setting tx_in_flight in
thc_ipts_send()?

In drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c, thc_ipts_send()
reads idev->recover_state before setting idev->tx_in_flight to true (and
without a full memory barrier between them).  A concurrent thc_ipts_thread()
that queues recovery can observe tx_in_flight as false and leave the port
interrupt masked:

CPU0 (thc_ipts_send)              CPU1 (thc_ipts_thread)
mutex_lock(&idev->tx_lock)
state =3D READ_ONCE(recover_state)
  /* NONE or STOPPED */
                                  thc_ipts_request_recover()
                                    recover_state =3D QUEUED
                                  READ_ONCE(tx_in_flight) =3D=3D false
                                  /* leaves port IRQ masked */
WRITE_ONCE(tx_in_flight, true)
thc_dma_write(...)                <-- waits 1s for masked IRQ

Because write completions are delivered by thc_ipts_thread() and
thc_ipts_recover() is blocked on idev->tx_lock, thc_dma_write() stalls for a
1-second timeout and returns -ETIMEDOUT.  When called from
thc_ipts_get_feature(), that spurious -ETIMEDOUT sets idev->feature_state to
THC_IPTS_FEATURE_OFF, permanently disabling feature reads until the port
restarts.

Setting idev->tx_in_flight before reading idev->recover_state, with an
smp_mb() between them, would close this window.

[Severity: Low]
Can thc_ipts_recover() unmask a level-triggered interrupt after a new
recovery has already been queued?

In drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c, thc_ipts_recover()
transitions recover_state from THC_IPTS_RECOVER_RUNNING to
THC_IPTS_RECOVER_STOPPED before calling thc_interrupt_enable(idev->thc,
true).  Holding idev->tx_lock does not serialize against thc_ipts_hardirq()
or thc_ipts_thread():

CPU0 (thc_ipts_recover)           CPU1 (shared INTx)
cmpxchg(recover_state,
        RUNNING, STOPPED)
                                  thc_ipts_hardirq() -> IRQ_WAKE_THREAD
                                  thc_ipts_thread()
                                    thc_ipts_request_recover()
                                      recover_state =3D QUEUED
                                    /* leaves port IRQ masked */
thc_interrupt_enable(..., true)   <-- unmasks IRQ while QUEUED

Because thc_rxdma_reset() has already re-enabled the DMA engines and
unquiesced the port, a fresh error bit can already be asserted when a shared
INTx fires in that window.  Unmasking after recover_state has moved to
THC_IPTS_RECOVER_QUEUED violates the masking invariant and causes a spurious
hardirq and threaded handler re-entry before the next reset runs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222083114.4-1-=
emfox@debian.org?part=3D6
