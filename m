Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929094;
	b=LO3OwaA+aaHPmsejHb5Q1dFiJDw6/1pSrMaT5rCAhJCNm69SLK9wNQMpde0Ek9dP/kMB
	 Ukwbg6ZS+X3oHHVuiPO5mBr0MHvy1K7rWNhbSNdHF6RRtejLKDwIF2ClV+p/mIWJbukqK
	 WqVqa4dlI4PJx+7Cwux2myNNzztNtvB30udaPB+iT9iOXAa7SpGOVjYFex1skhpK0FYkL
	 CMRNVChJXMy6HrmR78AZin4XsuTyNMafOLYqjJ8sa0i+vMmNCw2vE7ZVg7U8tQiT/el/w
	 EowilyBunasJE8UID4d/NAVMe6X6ykD4wSb7A80iPZMMpppcNrkxTWLwsplvWGyIYVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929094;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7RUwgiIyTCzC/kL9I0uW32JBpJHSAKDDrX6nGflksTQ=;
	b=Vu3T5Xvv6q/z0ACfgQr6k28nihUxm5jo23cJ6XEJud3Cac099c4Dckdgw/leQpTTpV49
	 YfZmvQOlYCyXLCIGowjkAKSIFSoUBcxDyWPX2Pbq+bH86gWZaixXHVXDjLNFCk6w9PAU5
	 0ygDIrm9ktV/ZbQwd3VAhEqQFpj1WboQPXjAveS/O68lSuIuWKjsp7xZ5S3F5HZzWctR5
	 ElEQsr858taIvD2I7MUcn6b0T1hc/T4mjFHsruz4JMYVYGj6eVYmEqfziPE/nV6LiOjxP
	 U9IBkPFmpFCifRv72sxaSYipkzPNVxykWkeU9ZcsTT0rMbcadJCHJYOjrvzGAutWEPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kpxe3TlM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91F67606A333
	for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 08:44:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kpxe3TlM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C6C61F000D9;
	Tue, 22 Dec 2026 08:44:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797929094;
	bh=7RUwgiIyTCzC/kL9I0uW32JBpJHSAKDDrX6nGflksTQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kpxe3TlMPxUWRtgwxauN2ZUtmwDowBPvpnNGtesOMHFg3HFRYpumEBpuW/XKD8Ncc
	 8u1Z0hN7xyfjCQDmG0bcxdkqZ8pG4sglBgrn9+QeCgcfwhNkEYVDRyc87EO/bUjqVi
	 RIjPTFy3JjVJjNuWyleneBH2OtTFFjdnuicWY4iValFe2neIWINJYx0LD0CvxqRTlo
	 fYhcoRvb+1c1SncTx0Gc9o44MB+NIjiRVpFr9z1pEuQGl09OGhsePE5+khM1c4eYmu
	 VTqTOsvDe+ckGHS5jLOmDy0rQ0FHjD3/h1bzmvsKtIUZ54jWVtDkK+jECmd8QNuLjA
	 VhJWqZvt7nsoA==
Message-ID: <sashiko-outbox-284014@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 2/6] HID: intel-thc-hid: intel-ipts: Add the IPTS
 driver framework
Reply-To: sashiko-reviews@lists.linux.dev
To: "Emfox Zhou" <emfox@debian.org>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261222083114.4-3-emfox@debian.org>
References: <20261222083114.4-1-emfox@debian.org>
 <20261222083114.4-3-emfox@debian.org>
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
Date: Tue, 22 Dec 2026 08:44:53 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] HID: intel-ipts: thc_ipts_stop() resets touch IC before
  quiescing
- [Medium] HID: intel-ipts: pci_set_master() precedes incomplete
  firmware DMA disarm
- [Medium] HID: intel-ipts: pci_set_master() called before disarming
  firmware DMA
- [Low] HID: intel-ipts: thc_ipts_start() leaks unquiesced state on
  touch error
- [Low] HID: intel-ipts: thc_ipts_start() overclocks SPI fallback below
  7.8 MHz
--

commit 4d73080954344dc12da59db4b8ac2518790bc9b5
Author: Emfox Zhou <emfox@debian.org>

HID: intel-thc-hid: intel-ipts: Add the IPTS driver framework

This commit adds the initial PCI driver and protocol bring-up and teardown
framework for Intel Touch Host Controller ports operating in IPTS mode.

> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c b/drive=
rs/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
> new file mode 100644
> index 0000000000000..d970215ba6d89
> --- /dev/null
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
> @@ -0,0 +1,225 @@

[ ... ]

> +int thc_ipts_start(struct thc_ipts *idev)
> +{

[ ... ]

> +	/*
> +	 * Firmware may leave the engines armed with its PRD base: stop them
> +	 * before the controller pushes frames into stale pages.
> +	 */
> +	thc_dma_unconfigure(idev->thc);
> +	/* Free the tables a failed reset left behind. */
> +	thc_dma_release(idev->thc);

[Severity: Medium]
Does thc_dma_unconfigure() actually disarm firmware-configured DMA engines
on initial probe?

After thc_dev_init(), every channel in dev->dma_ctx->dma_config[] is in
state THC_DMA_NONE, so both dma_set_prd_base_addr() and
dma_clear_prd_control() return immediately without zeroing the hardware
PRD base or control registers.  thc_dma_unconfigure() also only clears
START on RXDMA1 and RXDMA2, leaving SWDMA and TXDMA START bits untouched
and without polling ACTIVE to ensure in-flight firmware DMA has drained.

Because thc_ipts_probe() has already called pci_set_master(), any engine
left armed by firmware or across kexec can still DMA into stale physical
pages, causing IOMMU faults or memory corruption when the IOMMU is off.

[ ... ]

> +	cfg =3D le32_to_cpu(idev->cfg.spi_cfg);
> +	div =3D THC_IPTS_SPI_CLKDIV(cfg);
> +	if (div) {
> +		hz =3D THC_IPTS_SPI_BASE_HZ / div;
> +		if (cfg & THC_IPTS_SPI_CLKDIV8)
> +			hz /=3D 8;
> +		/*
> +		 * Round up: the gear table is rounded to 100 Hz and takes the entry n=
ot
> +		 * above the request.
> +		 */
> +		hz =3D DIV_ROUND_UP(hz, 100) * 100;
> +	} else {
> +		hz =3D 0;
> +	}
> +	mode =3D thc_ipts_spi_mode(cfg);
> +	if (!hz) {
> +		dev_warn_once(idev->dev, "controller reports divisor 0\n");
> +		hz =3D THC_IPTS_BOOT_SPI_HZ;
> +		mode =3D THC_SINGLE_IO;
> +	}
> +
> +	ret =3D thc_ipts_spi_set(idev, hz, mode);
> +	if (ret) {
> +		dev_warn(idev->dev,
> +			 "cannot follow the SPI timing, going slow\n");
> +		ret =3D thc_ipts_spi_set(idev, THC_IPTS_BOOT_SPI_HZ,
> +				       THC_SINGLE_IO);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Low]
Can this fallback overclock the SPI bus when a controller asks for a clock
slower than 7.8125 MHz?

thc_get_spi_freq_div_val() only fails when spi_freq_val is below
THC_SPI_FREQUENCY_7M (7812500 Hz), which happens when THC_IPTS_SPI_CLKDIV8
is set with div in 3..7 (5.208 MHz down to 2.232 MHz, even though the THC
hardware supports LOW_FREQ_EN divisors 3..7).  In that case the fallback
logs "going slow" but raises the bus clock to THC_IPTS_BOOT_SPI_HZ
(7812500 Hz), which is 1.5x to 3.5x faster than requested and risks SPI
transfer errors.

> +
> +	ret =3D thc_interrupt_quiesce(idev->thc, false);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D thc_ipts_touch_set(idev, true);
> +	if (ret)
> +		return ret;
> +	WRITE_ONCE(idev->state, THC_IPTS_CONFIG);

[Severity: Low]
If thc_ipts_touch_set() fails here, does the port stay unquiesced after
teardown?

idev->state is still THC_IPTS_RESET until thc_ipts_touch_set() succeeds,
so returning directly leaves the port unquiesced while in THC_IPTS_RESET.
Later in the series, commit "HID: intel-thc-hid: intel-ipts: Receive
reports" gates thc_interrupt_quiesce(idev->thc, true) in thc_ipts_stop()
on idev->state >=3D THC_IPTS_CONFIG, so unwinding a failed start via
thc_ipts_stop() skips re-quiescing the port.

Re-quiescing on the error path (or unquiescing after thc_ipts_touch_set()
succeeds) would keep the state machine and hardware quiesce state in sync.

[ ... ]

> +void thc_ipts_stop(struct thc_ipts *idev)
> +{
> +	if (READ_ONCE(idev->state) >=3D THC_IPTS_CONFIG)
> +		thc_ipts_touch_set(idev, false);
> +
> +	/* Keep the touch IC in reset until the next start. */
> +	thc_tic_reset(idev->thc, true);
> +	thc_interrupt_quiesce(idev->thc, true);
> +	WRITE_ONCE(idev->state, THC_IPTS_DOWN);
> +}

[Severity: Medium]
Should thc_interrupt_quiesce(idev->thc, true) run before thc_tic_reset()
asserts reset on the touch IC?

Active teardown enters thc_ipts_stop() with device interrupts unquiesced
and edge detection enabled (and, from commit "HID: intel-thc-hid:
intel-ipts: Receive reports" onward, with RXDMA2 still armed).  Pulling
DEVRST low before quiescing the hardware sequencer can abort an in-flight
SPI/DMA transfer or trigger a DEVINT edge that starts a hardware-sequenced
read against a controller held in reset, causing bus errors or a quiesce
timeout.

[ ... ]

> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c b/drivers/hi=
d/intel-thc-hid/intel-ipts/pci-ipts.c
> new file mode 100644
> index 0000000000000..481a6a082331c
> --- /dev/null
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
> @@ -0,0 +1,124 @@

[ ... ]

> +static int thc_ipts_probe(struct pci_dev *pci, const struct pci_device_i=
d *id)
> +{

[ ... ]

> +	ret =3D pcim_enable_device(pci);
> +	if (ret) {
> +		dev_err(idev->dev,
> +			"cannot enable the PCI function, error %d\n", ret);
> +		return ret;
> +	}
> +
> +	pci_set_master(pci);
> +
> +	mem =3D pcim_iomap_region(pci, 0, KBUILD_MODNAME);

[Severity: Medium]
Is it safe to call pci_set_master() before BAR0 is mapped and before
thc_ipts_start() quiesces interrupts and disarms firmware DMA?

thc_ipts_start() explicitly expects firmware to leave the DMA engines
armed with stale PRD bases.  Enabling bus mastering here opens a window
across BAR mapping, DMA mask setup, thc_dev_init(), and the start of
thc_ipts_start() during which the controller can DMA into unowned physical
pages, corrupting host memory when the IOMMU is off or causing DMAR
faults.

Since bring-up only uses MMIO/PIO until DMA is configured, deferring
pci_set_master() until after firmware-armed DMA engines are quiesced and
stopped would close that window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222083114.4-1-=
emfox@debian.org?part=3D2
