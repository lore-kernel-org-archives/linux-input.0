Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513831;
	b=zqtRu9XnsQKEEfTI3Bj76rTzgbFpc4gsAjB90VMk0hOQDnC/IkA9GqxjIOovvoaLFgjT
	 AQ62LbigC+2EERGM6GMxYqtv2KRkjFgK1e7FZtFfjRy/CDZDg+M42SsuUWXlkc2TmYl6D
	 9wyN2JyFfLyJ/QouePyDTQWrFO8H8iz6WyPrcobNrqJmOkcD//c8vevIxtZT86hqgL12w
	 UADhrBzyiMLT99xrR6xSPFqVnKgdC7cLNxe8Zp+7/wRa6vOEzieF3bfqpTx/oWbOHjQ9h
	 wah5H9obSFSs47h3WYipnI5NyEuwgjNDIGQxOAnexhkMPT7nnNPV0a93TfDoLdZsG/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513831;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=i2AHXAVXz8D7dAgjvw8xUIGwO0bDUvXnJn4/ZRrKCO8=;
	b=k885tfmHrhgOA6ym54M25Vdw3jwdxA8K4s/MMA16RUV9H2DPMk2lGHYG9lCkMme/F9Hi
	 MlbpN+2ray7PLEaSWXgLms+Cv9AdMLjpOOeVqRQZjhOcnE/ywlsjUdhIb5j211ZmB92Wt
	 WWKUX11AbpH4RvN9Ib0y8RCdL0PUnbhazUyz4p6qJFQPkM4v0WR0czAQslhg7o95sIh5F
	 B/+OwovqyaLw7QiqvLk6AvuafMSkxNPw5a5pYhqQdH9xcKSDmmytk738BM/9NxdIhCCr6
	 NsdB8tF+kYerKUcO4gMtq23GmfNlqKj5XlPNfzh7XnJhqVZRy4WdC6qXAsUcE6H93Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CbaHitcJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C781606A31D
	for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 13:23:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CbaHitcJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCB821F00936;
	Thu, 17 Dec 2026 13:23:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797513830;
	bh=i2AHXAVXz8D7dAgjvw8xUIGwO0bDUvXnJn4/ZRrKCO8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CbaHitcJKWmjVJfYriesn9oKH3+4nst+a74Ei+pTzzF5NNbR0rtFqyRzIG6EGl0xg
	 m2hsYoDp3Bc0Ej8Jf55CCFfzOSndnBUyOAKP6T7Fo9Kiul6U7O7UhrPTguuVYI37u8
	 zdcH6EMeY9Pye+ChgR091ZuYM4gbQqX4WFhIDNdZoZFwLW77cyVvGR1YQBh9PiTJKV
	 lJ+ue7SfzwDe25XmMncKju/wjN4kQd6BUWKLLG04YaewMQ1jV3Zf1c9d6NfXhQye8v
	 lapJH/GJ7hVx6xEsYRmMiIJ+6MPMBNyINpiCE2JjLn80/LITAJ6jofasa5nJL9Kwf2
	 pNQjKOM5bdAGA==
Message-ID: <sashiko-outbox-275348@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 1/2] HID: intel-thc-hid: intel-thc: Restore PRD
 tables after DMA reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Emfox Zhou" <emfox@debian.org>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261217130443.11-2-emfox@debian.org>
References: <20261217130443.11-1-emfox@debian.org>
 <20261217130443.11-2-emfox@debian.org>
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
Date: Thu, 17 Dec 2026 13:23:50 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] HID: intel-thc: SWDMA unwind rebuilds active RxDMA PRDs or
  strands RxDMA2
- [Medium] HID: intel-thc: unlocked dma_config->state checks and TOCTOU
  in start path
- [Medium] HID: intel-thc: unlocked thc_dma_allocate() rollback races
  PRD rebuild
--

commit 16ed6738ba050129a5858f83de917cb61425e25c
Author: Emfox Zhou <emfox@debian.org>

HID: intel-thc-hid: intel-thc: Restore PRD tables after DMA reset

This commit rebuilds receive PRD tables during DMA configuration and
around SWDMA transfers, adds a PRD mutex to serialize ring reads against
table rebuilds and resets, and tracks per-channel DMA state so reads only
proceed while a channel is started.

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

[ ... ]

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
Can dma_set_start_bit() re-arm DMA on freed PRD tables and publish
THC_DMA_STARTED after thc_dma_release() has torn down the channel?

quicki2c_shutdown() and quicki2c_poweroff() call quicki2c_dma_deinit()
while the HID device is still registered and without holding thc_bus_lock:

CPU0                              CPU1
thc_swdma_read_safe()             quicki2c_shutdown()
  dma_set_start_bit()               quicki2c_dma_deinit()
    state =3D=3D THC_DMA_NONE (false)     thc_dma_unconfigure()
                                      thc_dma_release()
                                        lock(&prd_lock)
                                        release_dma_buffers()
                                          state =3D THC_DMA_NONE
                                        unlock(&prd_lock)
    lock(&prd_lock)
    write START bit                <-- arms DMA with PRD base 0
    state =3D THC_DMA_STARTED
    unlock(&prd_lock)

Because dma_set_start_bit() checks dma_config->state before acquiring
prd_lock and never rechecks it under the lock, a concurrent SWDMA read can
start hardware DMA with cleared PRD registers and overwrite THC_DMA_NONE.

Separately, replacing the write-once is_enabled flag with runtime-mutated
dma_config->state introduces unlocked plain loads in thc_rxdma_read_safe(),
thc_swdma_read_safe(), dma_set_start_bit(), dma_set_prd_base_addr(),
dma_set_prd_control(), and thc_dma_write(), causing data races against
WRITE_ONCE() updates under prd_lock during normal runtime.

Checking state (and prd_tbls) under prd_lock in dma_set_start_bit() and
using READ_ONCE() or prd_lock for the other state checks would address
both issues.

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

[Severity: Medium]
Could thc_rebuild_rx_prd() dereference freed or NULL config->sgls[]
entries or write to freed config->prd_tbls while racing with
thc_dma_allocate()?

In quickspi_probe(), reset_tic() unquiesces interrupts and sets
qsdev->state to QUICKSPI_RESET before quickspi_dma_init() runs.  If a
hardware error interrupt schedules recover_work while thc_dma_allocate()
is setting up or rolling back channels without prd_lock:

CPU0                              CPU1 (recover_work)
quickspi_dma_init()               try_recover()
  thc_dma_set_max_packet_sizes()    thc_rxdma_reset()
  thc_dma_allocate()                  thc_dma_configure()
    setup_dma_buffers(RXDMA2)           thc_rebuild_rx_prd()
    setup_dma_buffers(TXDMA) fails        thc_copy_sgls_to_prd()
    release_dma_buffers(RXDMA2)             lock(&prd_lock)
      sgl_free(sgls[i])                     state !=3D NONE && prd_tbls
      sgls[i] =3D NULL
      dma_free_coherent(prd_tbls)           memset(prd_tbls, 0, ...)
                                              <-- use-after-free
      state =3D THC_DMA_NONE

Unlike thc_dma_release(), the release_bufs path in thc_dma_allocate()
calls release_dma_buffers() without holding prd_lock, and
release_dma_buffers() leaves sgls_nent[i] non-zero while freeing sgls[i]
and prd_tbls before setting state to THC_DMA_NONE.  Taking prd_lock around
buffer publication in setup_dma_buffers() and the release_bufs rollback
would prevent thc_copy_sgls_to_prd() from racing with teardown.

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

[ ... ]

> @@ -892,6 +978,8 @@ static int thc_swdma_read_completion(struct thc_devic=
e *dev)
> =20
>  	thc_reset_dma_settings(dev);
> =20
> +	thc_rebuild_rx_prd(dev);
> +
>  	dma_set_start_bit(dev, &dev->dma_ctx->dma_config[THC_RXDMA2]);

[Severity: Medium]
Does thc_swdma_read_completion() zero live RxDMA PRD tables or leave
THC_RXDMA2 and device interrupts stopped when thc_swdma_read_start()
fails?

thc_swdma_read_safe() unconditionally jumps to thc_swdma_read_completion()
on any error from thc_swdma_read_start().  If thc_interrupt_quiesce() or
thc_wait_for_dma_pause() on THC_RXDMA1/THC_RXDMA2 fails,
thc_swdma_read_completion() only polls THC_SWDMA (which is idle), clears
the START bits in thc_reset_dma_settings() without waiting for
THC_M_PRT_READ_DMA_INT_STS_ACTIVE to clear, and calls
thc_rebuild_rx_prd(), zeroing coherent PRD tables while RxDMA may still be
fetching descriptors.

Conversely, if the new thc_wait_for_dma_pause(dev, THC_SWDMA) check times
out in thc_swdma_read_start(), interrupts are already quiesced and
THC_RXDMA2 has been paused to THC_DMA_ENABLED.  thc_swdma_read_completion()
then returns early on the same SWDMA pause timeout before restarting
THC_RXDMA2 or unquiescing interrupts (and on a transfer timeout before
restoring rx_max_size_en/rx_int_delay_en), stranding touch input.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217130443.11-1=
-emfox@debian.org?part=3D1
