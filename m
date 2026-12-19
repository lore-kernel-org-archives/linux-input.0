Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797651787;
	b=tFH3h256IlFWCA1ZGQgcKw9viwb9eqNo0OjKOvdKv0G6ixo9/dXjw+OeE0h0A35F30WL
	 7Xc4NFdLSgRTSEjJppbPNwwhtmyociJ3azA00ev/HWWi7x3Qxdam5eSvN0a+//m0nKQO/
	 RkMkL1hD80AHgqgmim0hIXBNCSx00zwb0n3unlsEolQJYE4Tn3gZ3qv9aHDz2Fx8LQleu
	 7Do/WJ94V/tVlVnmvJVNHNtMCAjUMXIFJqVSGaglXh2lv48qRNQI1Q4LBTHo3br25L384
	 D+bzL/LhON1FBEf/Z4il0SXyEOfY0LXee7M8FjNstWgohLAZ/I/6mHv19dpU6cyPvsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797651787;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BjqpwIPzO+mGT7fZYIPWIvMHp+JnZ9ujU8a+RMANclQ=;
	b=stU87X1gUk4tT5wN3PN0Pbe7kbLHHCRFYSZlhtFcFc486JXXUcrhE+P4mnS6ctbtxwox
	 r/aqc6PIu3JUHpLPx5ijKgD995a/XrpRsTyHzsaQKIEAjm6RXROAuh6efeAHSClt3dPBz
	 Nd58j8KbnZaNdNJeSW1jSwu/cbt3z4kZdAD0QPwLQaKlMFMmWjGzuhJytxhdQNhTDaI3/
	 ZIFBbb26PuIdpxSls4dgsWelWHK+WwzEn7BNoFNUUR5vh95IPu6fGCpBUAZ09pt0ycosz
	 5iskzbnolroecumtU6W1byTgWvMVRyWcARbGrHyLoIN0ynUPVaLTyTklRO7Qi+6Wwgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TYYve8xV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C8B5606A32D
	for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 03:43:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TYYve8xV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9A661F000D9;
	Sat, 19 Dec 2026 03:43:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797651786;
	bh=BjqpwIPzO+mGT7fZYIPWIvMHp+JnZ9ujU8a+RMANclQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TYYve8xV6clzddy80xDgeraiQjQ/xBU141XP0FW1oTWLjwIXieOV49yKACcigF0yP
	 eenfLIwJlGuBlw5pNwJpkxJahI7a3bDAmjov4KqTek+fTMvlauRjXquoSZezijxJjU
	 xU5wPPXgsdfZrYGfebyc/ssr3JSXLEgSH5O/FrHuoloVU3pj42GsqwmHhTvnGFXLWw
	 2Ci4EQFqwafD0hFdtxGjFpv8sngTJqbWVopSJDTR74AoIz0GECNzpXnPz/xsj0ucao
	 Tue/Tuc+J7JZ9Gbl/vzm924HEXEWoRFd15zT/uxY6Y8OscN3DSt+8XbYGZmPfIJaht
	 MjnO52VekEDlg==
Message-ID: <sashiko-outbox-278959@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 1/2] HID: intel-thc-hid: intel-thc: Restore PRD
 tables after DMA reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Emfox Zhou" <emfox@debian.org>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261219032508.11-2-emfox@debian.org>
References: <20261219032508.11-1-emfox@debian.org>
 <20261219032508.11-2-emfox@debian.org>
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
Date: Sat, 19 Dec 2026 03:43:05 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] HID: intel-thc: dma_set_start_bit() checks state outside
  prd_lock
- [Medium] HID: intel-thc: SWDMA error unwind rebuilds active PRDs or
  strands RXDMA2
- [Medium] HID: intel-thc: SWDMA callers ignore zero-length success from
  thc_dma_read()
- [Medium] HID: intel-thc: unlocked thc_dma_allocate() races with PRD
  rebuild
- [Low] HID: intel-thc: unlocked plain loads of dma_config->state race
  with writers
--

commit b03f821e8d056cf5ca74a89ce777fdcd06855592
Author: Emfox Zhou <emfox@debian.org>

HID: intel-thc-hid: intel-thc: Restore PRD tables after DMA reset

This patch rebuilds receive and SWDMA PRD tables before restarting DMA
engines after a reset, adds a prd_lock mutex to serialize ring reads
against table rebuilds and teardown, and replaces is_enabled with a
three-state channel state machine.

> diff --git a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c b/driver=
s/hid/intel-thc-hid/intel-thc/intel-thc-dma.c
> index ff5d145b45b0e..58ed07488c935 100644
> --- a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c
> +++ b/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c

[ ... ]

> @@ -30,10 +30,20 @@ static void dma_set_start_bit(struct thc_device *dev,
>  			      struct thc_dma_configuration *dma_config)
>  {
>  	u32 ctrl, mask, mbits, data, offset;
> +	bool is_rx;
> =20
> -	if (!dma_config->is_enabled)
> +	if (dma_config->state =3D=3D THC_DMA_NONE)
>  		return;
> =20
> +	/*
> +	 * Arm and publish under the lock the read path takes: a ring that was
> +	 * just rewound still reads as non-empty, so a reader in between would
> +	 * copy an entry the engine never wrote. TxDMA reads no ring.
> +	 */
> +	is_rx =3D dma_config->dma_channel !=3D THC_TXDMA;
> +	if (is_rx)
> +		mutex_lock(&dev->dma_ctx->prd_lock);
> +
>  	switch (dma_config->dma_channel) {
>  	case THC_RXDMA1:
>  	case THC_RXDMA2:
> @@ -92,6 +102,17 @@ static void dma_set_start_bit(struct thc_device *dev,
>  	default:
>  		break;
>  	}
> +
> +	if (is_rx) {
> +		/*
> +		 * The mutex orders the flag, not the write to the device:
> +		 * read the register back so the arming lands first.
> +		 */
> +		regmap_read(dev->thc_regmap, dma_config->dma_cntrl, &ctrl);
> +
> +		WRITE_ONCE(dma_config->state, THC_DMA_STARTED);
> +		mutex_unlock(&dev->dma_ctx->prd_lock);
> +	}
>  }

[Severity: Medium]
Can dma_set_start_bit() re-arm a channel whose PRD tables were already
released?

dma_config->state is checked before prd_lock is taken and is not rechecked
once the lock is held.  quicki2c_shutdown() calls quicki2c_dma_deinit()
without unregistering the HID device or holding thc_bus_lock, so a
userspace GET_REPORT request can race with teardown:

CPU0                              CPU1
quicki2c_get_report()
  thc_swdma_read_safe()
    dma_set_start_bit()
      state !=3D THC_DMA_NONE
                                  quicki2c_shutdown()
                                    thc_dma_unconfigure()
                                    thc_dma_release()
                                      lock(prd_lock)
                                      free sgls, prd_tbls =3D NULL
                                      state =3D THC_DMA_NONE
                                      unlock(prd_lock)
      lock(prd_lock)
      regmap_write_bits(START)    <-- arms DMA on cleared/freed PRDs
      state =3D THC_DMA_STARTED     <-- resurrects released channel
      unlock(prd_lock)

This risks DMA use-after-free or IOMMU faults, and leaves a released
channel marked THC_DMA_STARTED with prd_tbls set to NULL.  Checking
dma_config->state =3D=3D THC_DMA_NONE and !dma_config->prd_tbls after
acquiring prd_lock would close this window.

[ ... ]

> @@ -484,13 +537,15 @@ int thc_dma_configure(struct thc_device *dev)
>  	struct thc_dma_context *dma_ctx =3D dev->dma_ctx;
>  	int chan;
> =20
> -	thc_reset_dma_settings(dev);
> -
>  	if (!dma_ctx) {
>  		dev_err_once(dev->dev, "Cannot do DMA configure because DMA context is=
 NULL\n");
>  		return -EINVAL;
>  	}
> =20
> +	thc_reset_dma_settings(dev);
> +
> +	thc_rebuild_rx_prd(dev);
> +
>  	for (chan =3D 0; chan < MAX_THC_DMA_CHANNEL; chan++) {
>  		dma_set_prd_base_addr(dev,
>  				      dma_ctx->dma_config[chan].prd_tbls_dma_handle,

[Severity: Medium]
Can thc_rebuild_rx_prd() race with an unlocked thc_dma_allocate() during
probe?

In quickspi_probe(), reset_tic() unquiesces interrupts and sets
qsdev->state to QUICKSPI_RESET before quickspi_dma_init() calls
thc_dma_allocate().  thc_dma_allocate() does not hold prd_lock in either
setup_dma_buffers() or its release_bufs error path calling
release_dma_buffers(), which frees sgls[] (leaving sgls_nent[] non-zero)
and prd_tbls before setting state to THC_DMA_NONE.

If a hardware error interrupt schedules recover_work while
thc_dma_allocate() is running or rolling back:

CPU0                              CPU1
quickspi_probe()
  thc_dma_allocate()
    release_dma_buffers()
      sgl_free(sgls[i])
      sgls[i] =3D NULL
                                  recover_work -> try_recover()
                                    thc_rxdma_reset()
                                      thc_dma_configure()
                                        thc_rebuild_rx_prd()
                                          lock(prd_lock)
                                          thc_copy_one_sgl_to_prd()
                                            for_each_sg(sgls[i], ...)
                                              <-- NULL deref / UAF
      dma_free_coherent(prd_tbls)
      state =3D THC_DMA_NONE

Holding prd_lock across setup_dma_buffers() and the release_bufs rollback
in thc_dma_allocate() would keep thc_copy_sgls_to_prd() from seeing
partially initialized or freed tables.

[ ... ]

> @@ -695,6 +764,18 @@ static int thc_dma_read(struct thc_device *dev,
> =20
>  	*read_len =3D 0;
> =20
> +	guard(mutex)(&dev->dma_ctx->prd_lock);
> +
> +	/*
> +	 * Nothing in the ring is ours until the engine is started: after a
> +	 * reset the pointers alone say nothing about what was written.
> +	 */
> +	if (READ_ONCE(read_config->state) !=3D THC_DMA_STARTED) {
> +		if (read_finished)
> +			*read_finished =3D 1;
> +		return 0;
> +	}
> +
>  	if (!is_dma_buf_empty(dev, read_config, &read_ptr, &write_ptr)) {
>  		prd_table_index =3D write_ptr & THC_POINTER_MASK;

[Severity: Medium]
Can SWDMA callers treat a zero-length return from thc_dma_read() as a
valid transfer?

When state is no longer THC_DMA_STARTED (for example, if
quicki2c_shutdown() or quicki2c_suspend() runs thc_dma_unconfigure()
without thc_bus_lock before thc_dma_read() takes prd_lock), thc_dma_read()
returns 0 with *read_len set to 0 and leaves read_buff untouched.

thc_swdma_read_safe() returns that 0 directly.  Unlike the RxDMA handlers
updated in commit "HID: intel-thc-hid: quickspi, quicki2c: Skip empty DMA
reads", neither quicki2c_get_report() nor quicki2c_get_report_descriptor()
checks read_len =3D=3D 0.  quicki2c_get_report() can then validate and copy
stale qcdev->input_buf contents back to userspace, and
quicki2c_get_report_descriptor() returns success with an unwritten
descriptor buffer.

[ ... ]

> @@ -750,7 +831,7 @@ int thc_rxdma_read_safe(struct thc_device *dev, enum =
thc_dma_channel dma_channel
> =20
>  	dma_config =3D &dev->dma_ctx->dma_config[dma_channel];
> =20
> -	if (!dma_config->is_enabled) {
> +	if (dma_config->state =3D=3D THC_DMA_NONE) {
>  		dev_err_once(dev->dev, "The DMA channel %d is not enabled", dma_channe=
l);
>  		return -EINVAL;
>  	}

[Severity: Low]
Is this unlocked plain load of dma_config->state a data race with runtime
state transitions?

Unlike the write-once is_enabled flag it replaces, dma_config->state is
updated at runtime with WRITE_ONCE() under prd_lock (for example in
thc_wait_for_dma_pause() and dma_set_start_bit()).  The threaded IRQ
handler calls thc_rxdma_read_safe() concurrently with SWDMA and
thc_rxdma_reset(), and similar plain unlocked reads appear in
thc_swdma_read_safe(), thc_dma_write(), dma_set_prd_base_addr(), and
dma_set_prd_control(), which will trigger KCSAN data race reports.

[ ... ]

> @@ -803,11 +884,16 @@ static int thc_swdma_read_start(struct thc_device *=
dev, void *write_buff,
>  	if (ret)
>  		return ret;
> =20
> -	if (thc_wait_for_dma_pause(dev, THC_RXDMA1) || thc_wait_for_dma_pause(d=
ev, THC_RXDMA2))
> +	if (thc_wait_for_dma_pause(dev, THC_RXDMA1) ||
> +	    thc_wait_for_dma_pause(dev, THC_RXDMA2) ||
> +	    thc_wait_for_dma_pause(dev, THC_SWDMA))
>  		return -EIO;
> =20
>  	thc_reset_dma_settings(dev);
> =20
> +	/* A transfer that timed out left its frame length in the entry. */
> +	thc_copy_sgls_to_prd(dev, &dev->dma_ctx->dma_config[THC_SWDMA]);
> +
>  	/*
>  	 * Max input size control feature is only available for RxDMA, it must =
keep disabled
>  	 * during SWDMA operation, and restore to previous state after SWDMA is=
 done.
> @@ -892,6 +978,8 @@ static int thc_swdma_read_completion(struct thc_devic=
e *dev)
> =20
>  	thc_reset_dma_settings(dev);
> =20
> +	thc_rebuild_rx_prd(dev);
> +
>  	dma_set_start_bit(dev, &dev->dma_ctx->dma_config[THC_RXDMA2]);
> =20
>  	ret =3D thc_interrupt_quiesce(dev, false);

[Severity: Medium]
Can SWDMA error unwinding either zero live RxDMA PRD tables or strand
RXDMA2 stopped?

When thc_swdma_read_start() returns an error, thc_swdma_read_safe() jumps
to end: and unconditionally calls thc_swdma_read_completion().  If
thc_interrupt_quiesce(dev, true) fails or pausing THC_RXDMA1/THC_RXDMA2
times out, thc_swdma_read_completion() pauses the idle SWDMA channel,
clears START bits without waiting for RxDMA active status to clear, and
calls thc_rebuild_rx_prd().  thc_copy_sgls_to_prd() then zeroes the
coherent PRD tables in place while hardware RxDMA may still be fetching
entries, risking DMA to address 0 or IOMMU faults.

Conversely, if the new thc_wait_for_dma_pause(dev, THC_SWDMA) times out,
interrupts are already quiesced and THC_RXDMA2 is already paused in
THC_DMA_ENABLED.  thc_swdma_read_completion() retries pausing SWDMA and
returns early on failure, skipping dma_set_start_bit() for THC_RXDMA2 and
thc_interrupt_quiesce(dev, false), which permanently strands touch input.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219032508.11-1=
-emfox@debian.org?part=3D1
