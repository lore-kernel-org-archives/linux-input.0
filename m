Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680583;
	b=JVnwS2TErSUfMIrlhmcDp34B0emVevLqgWnP3Wq9KPxQocp5DgcSgyFLbEg2WK815NEm
	 NlsP4VzW5DlRrhP8ISKpVC/4gc0uN8a178DPKem5sc0luw6c8CFXbpQaYDIRSO9qYncJs
	 gvISjW6Qx5M7PxjUqiKtxdwHje7U1J6TfVeCaClNdao0Dr2d+bWD+IPTGMerC/NSr53qV
	 eoqEo6gMUm2Wb0dwA4Q2ejk1c7b2Y/V00+Zn4dyGEwW2iClAWlaBQSp+rx9bLPIFIc8xG
	 Ux9vw9FKPzjH61RoWUHdqasCwGASBpQkmmu0gCwXXY7cFaP0usR44GYknqV1oXiRLhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680583;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=peoRNJaiPnfwOBSSk6KOzg9f1MZnUat14rdNQigH9yA=;
	b=wQxo9scMtwDiDQShVM0DhTbPAZnWT5FJSFTu8T66cDzUrk0g8aeSw5IUhGO1F7uFvZuY
	 Mfu30azDEVTnee/N43bC7e/lC6t3xvmQkX0ZFMTGh3PuqnoxTjx90m/59Dx/DFWMlqzf1
	 l380M84/uOUsnG/om63SO1PRjRqrauSwp0net/p3zkGJKlt/jatzSaxHBmR5GFRgjy6se
	 D52zkaV64NIZ4p9AL6MJ54BvYlHuF3tO+TiPJ06tNKAe0mMG86BhRyApBRU0Lwk3RYSrG
	 Og+OlJ0N0C3OcMZIho387wkXHjrNHv3Acg9PIKa9bMStA8hRy6yUynakqfc/SVPjNGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZzH9qbBE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6096F606A32F
	for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 11:43:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZzH9qbBE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 208CE1F000D9;
	Sat, 19 Dec 2026 11:43:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797680583;
	bh=peoRNJaiPnfwOBSSk6KOzg9f1MZnUat14rdNQigH9yA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZzH9qbBEdRGGOsarmzqxtBsQMQAzn0sTNZdfBrGs54ruRYTtObs/INJj6tAuRr+jI
	 DgLpb1fZoh7ha1jwIMTViMVgrZOPUOMvuQ1y9ABH2ziuf0wjG3y9/HBzAEoD4hPw8M
	 k8rt+MVLsg3VzMJVr386yLJxGiSr2HuZ9TuHqJf58ymPqZjMhvwaWXzQPjii9yrXGO
	 +m0w/xurk3qa4EIvWsTwDCFHodlVBsge6GTvR2vsOJO04L1JK2R6Pgy91tiZQUESH+
	 /1xaWr8r8qwu7UAvBXDG1d7i97F+k6Tq+MxiOTc9DaQcv6Gse68AJWgALYbt7j00dU
	 5QNWkK/Hv/ePw==
Message-ID: <sashiko-outbox-279409@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 2/6] HID: intel-thc-hid: intel-ipts: Add the IPTS
 driver framework
Reply-To: sashiko-reviews@lists.linux.dev
To: "Emfox Zhou" <emfox@debian.org>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261219112741.11-3-emfox@debian.org>
References: <20261219112741.11-1-emfox@debian.org>
 <20261219112741.11-3-emfox@debian.org>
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
Date: Sat, 19 Dec 2026 11:43:02 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] HID: intel-ipts: thc_ipts_start() fails to disarm firmware
  DMA
- [Medium] HID: intel-ipts: thc_ipts_stop() resets touch IC before
  quiescing
- [Medium] HID: intel-ipts: pci_set_master() precedes incomplete
  firmware DMA disarm
- [Low] HID: intel-ipts: thc_ipts_start() leaks unquiesced state on
  touch error
- [Low] HID: intel-ipts: thc_ipts_start() overclocks SPI fallback below
  7.8 MHz
--

commit f0c10bc8dbfc310ea552ebff8c45bb654f62b0c6
Author: Emfox Zhou <emfox@debian.org>

HID: intel-thc-hid: intel-ipts: Add the IPTS driver framework

This commit adds the Intel Touch Host Controller IPTS mode driver framework,
including PCI device matching, SPI port bring-up and configuration block
reading over PIO, and port teardown.

> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c b/drive=
rs/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
> new file mode 100644
> index 0000000000000..d970215ba6d89
> --- /dev/null
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
> @@ -0,0 +1,225 @@

[ ... ]

> +	/*
> +	 * Firmware may leave the engines armed with its PRD base: stop them
> +	 * before the controller pushes frames into stale pages.
> +	 */
> +	thc_dma_unconfigure(idev->thc);
> +	/* Free the tables a failed reset left behind. */
> +	thc_dma_release(idev->thc);

[Severity: Medium]
Does thc_dma_unconfigure() actually clear firmware-programmed PRD registers
or stop all DMA engines on initial probe?

thc_dev_init() leaves every channel in THC_DMA_NONE state.  In
intel-thc-dma.c, both dma_set_prd_base_addr() and dma_clear_prd_control()
return immediately when dma_config->state =3D=3D THC_DMA_NONE, so all four
channels keep their firmware PRD base and control registers untouched.

thc_dma_unconfigure() also only clears the START bit on RXDMA1 and RXDMA2;
it never stops SWDMA or TXDMA and does not wait for active DMA transfers to
pause.  If boot firmware left an engine armed against stale memory, the
controller can still DMA into stale physical pages or trigger IOMMU faults.

[ ... ]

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
Can this fallback overclock the SPI bus while warning that it is going slow?

thc_get_spi_freq_div_val() only rejects frequencies below 7.8125 MHz, which
occurs when CLKDIV8 is set with divisors 3 through 7 (5.208 MHz down to
2.232 MHz).  Falling back to THC_IPTS_BOOT_SPI_HZ (7.8125 MHz) runs the bus
faster than the controller requested.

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
Does this leave the THC port unquiesced when thc_ipts_touch_set() fails?

thc_ipts_start() unquiesces the port before thc_ipts_touch_set() and returns
on error while idev->state is still THC_IPTS_RESET.  Unwind paths checking
idev->state then assume the port was never unquiesced and skip re-quiescing;
re-quiescing on this error path keeps the state consistent.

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
Should thc_interrupt_quiesce(idev->thc, true) run before thc_tic_reset()?

Pulling DEVRST low while DEVINT is still unquiesced can abort an in-flight
sequencer transfer or let a reset edge on DEVINT start a SPI read against a
touch IC held in reset.  That can cause bus errors or a quiesce timeout when
thc_interrupt_quiesce() polls for sequencer idle.

[ ... ]

> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c b/drivers/hi=
d/intel-thc-hid/intel-ipts/pci-ipts.c
> new file mode 100644
> index 0000000000000..481a6a082331c
> --- /dev/null
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
> @@ -0,0 +1,124 @@

[ ... ]

> +	pci_set_master(pci);
> +
> +	mem =3D pcim_iomap_region(pci, 0, KBUILD_MODNAME);

[Severity: Medium]
Is it safe to enable PCI bus mastering here before mapping MMIO and
disarming any firmware-configured DMA engines?

After UEFI handoff or kexec (where pci_device_shutdown() clears
PCI_COMMAND_MASTER), calling pci_set_master() before thc_interrupt_quiesce()
and DMA teardown lets firmware-armed engines push frames into stale physical
pages.

This can trigger IOMMU faults or memory corruption when the IOMMU is
disabled or in passthrough mode.  MMIO access only needs PCI_COMMAND_MEMORY,
so pci_set_master() can wait until firmware DMA has been stopped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219112741.11-1=
-emfox@debian.org?part=3D2
