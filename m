Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984851;
	b=FES3qM2OhJCEio9TvbGFuNcVpcKuSRLYqhBOdP6igvQFW3BI1ov2vA0spGmGdy5BSmqg
	 Z9AF/MlSQ9KSMHbrDXsHOpC8HYmCk4NorMpubxYADn+JWX73J5VehU5NM30JhpjGAe51o
	 0StzAYjNGuHxpneXrMeUj0ZpDCDBOhAveLFcHbauokThhbkoQydnDxKeJrlLeKckIUkRx
	 zGZZo5cOIwP/PAclLYdl6OkUtR63AW0QPDe4LlE48zBPgbEIOGt7nxaRTK0hzavknxvdC
	 W5nEHDXDviFE+MffCMhnV63ZxESslZsJEjYaq8G4VEjGEIrVh/LOtE+lSAmIfCCFPCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984851;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Jl5QAMdeeZTqTinenhiNaEJFPN4zzOKN3eYdg775hEI=;
	b=lJybbYdb3fVntFw+donRT4F50LxFmnrunoaYhnJHtF3wLYq1sjpYi0YIl2LvOqNtHlfZ
	 DasJIBOVqBzg8o8jVFdIHzLEhDcLrRDjU6qcL8QVmIO3PivDmxiuDiSHLnz+QdoJsEOdq
	 s1QAcuZZyh9BBlDtlO7aXclUJI9LRL0m6ipLWH9STk+y9qTZrqgDVlfc0FZ9PEr3lQwZ1
	 OvaTsgBMs40cbKenyfKT8mWXFul6YCtq/Nj4fZuRhqF78SGrJE16lyjjYYpWeBN0lW7A6
	 ZdRwKtPRywD34CuccSWV1dVVrYn8e9H1b/0bdILY6Ng/kEzjjTQ49meq+9g9Xs5NLhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BXDp1Pz1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A51F606A31A
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 10:27:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BXDp1Pz1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5E9D1F0092B;
	Fri, 11 Dec 2026 10:27:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796984850;
	bh=Jl5QAMdeeZTqTinenhiNaEJFPN4zzOKN3eYdg775hEI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BXDp1Pz1E7mNTHm5hTtpIP0tACB24aL3thSdDQ3HQmFvLJsd/2mPk3ou1l6zt11sj
	 2+WyZZSRnh9V4Wft3H0AyY/eq1qet1nRK73+OL+TUqC7sv823XA4i3AOIp3NKLY91A
	 KqP+tnqd++tFBDdO37SGgzaCd0ZPH3AUffyiFVFbKQbFnJEthSyevALI3srEnnJO5c
	 F2Ri+o4nvGegWwJmh/HicvgXU4Z08MbbVxGvEyIv+tvGoNqcSvVl/i5XKnc1Y793Sc
	 y189eHXTqEJIckka28CWFW8M/krfyjeSZMFVTo5Q2E+mM/JDHsnhZ8orEiB8aGs5Df
	 2H+QxlMV3jsfA==
Message-ID: <sashiko-outbox-263087@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 2/6] HID: intel-thc-hid: intel-ipts: Add the IPTS
 driver framework
Reply-To: sashiko-reviews@lists.linux.dev
To: "Emfox Zhou" <emfox@debian.org>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211091726.724817-2-emfox@debian.org>
References: <cover.1796968819.git.emfox@debian.org>
 <20261211091726.724817-2-emfox@debian.org>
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
Date: Fri, 11 Dec 2026 10:27:30 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] HID: intel-ipts: thc_ipts_stop() resets touch IC before
  quiescing interrupts
- [Medium] HID: intel-ipts: thc_ipts_start() leaves port unquiesced if
  touch enable fails
- [Medium] HID: intel-ipts: pci_set_master() called before stopping
  firmware DMA
- [Low] HID: intel-ipts: missing re-quiesce on thc_ipts_touch_set()
  error
--

commit 8872d37fd220f05e1f28367bc64df103fae0ce09
Author: Emfox Zhou <emfox@debian.org>

HID: intel-thc-hid: intel-ipts: Add the IPTS driver framework

This commit adds the initial Intel THC IPTS port driver, binding the THC PCI
functions, resetting the touch controller, reading its configuration block
over PIO, applying the reported SPI timing, and enabling the touch engine.

> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c b/drive=
rs/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
> new file mode 100644
> index 0000000000000..59e9ea4edc92f
> --- /dev/null
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c

[ ... ]

> +/**
> + * thc_ipts_start - Bring one port up
> + * @idev: port to start
> + *
> + * Select the SPI port, pulse the controller reset, read its configurati=
on
> + * block and apply the SPI timing and touch engine settings it reports. A
> + * failure leaves the port quiesced, so the teardown unwinds from wherev=
er
> + * this gave up.

[Severity: Medium]
Does thc_ipts_start() still uphold this contract when thc_ipts_touch_set()
fails?

Later in thc_ipts_start(), thc_interrupt_quiesce(idev->thc, false) runs
before thc_ipts_touch_set(idev, true) and before idev->state advances from
THC_IPTS_RESET to THC_IPTS_CONFIG.  If that PIO write fails, the function
returns with the port unquiesced while idev->state stays THC_IPTS_RESET.

Once commit "HID: intel-thc-hid: intel-ipts: Receive reports" gates
thc_interrupt_quiesce(idev->thc, true) in thc_ipts_stop() on
idev->state >=3D THC_IPTS_CONFIG, the error path skips re-quiescing and lea=
ves
the hardware unquiesced after teardown.  Re-quiescing on failure after
thc_interrupt_quiesce(idev->thc, false), or tracking the unquiesced state,
would keep the teardown invariant intact.

[ ... ]

> +	ret =3D thc_interrupt_quiesce(idev->thc, false);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D thc_ipts_touch_set(idev, true);
> +	if (ret)
> +		return ret;
> +	WRITE_ONCE(idev->state, THC_IPTS_CONFIG);

[Severity: Low]
Should this error path re-quiesce the port if thc_ipts_touch_set() fails?

thc_ipts_touch_set(idev, true) is the first PIO write after switching to the
controller-reported SPI frequency and mode.  If it fails, returning directly
leaves THC_M_PRT_CONTROL_THC_DEVINT_QUIESCE_EN cleared while idev->state
remains THC_IPTS_RESET, which causes thc_ipts_stop() to skip re-quiescing
after commit "HID: intel-thc-hid: intel-ipts: Receive reports".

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
Can asserting reset before thc_interrupt_quiesce(idev->thc, true) disrupt an
in-flight transfer or trigger a spurious read?

While external interrupts are unquiesced, the THC hardware sequencer
autonomously issues SPI reads on DEVINT events (and RxDMA2 transfers once
commit "HID: intel-thc-hid: intel-ipts: Receive reports" is applied).
Pulling DEVRST low first can cut off an active transfer or cause a reset
edge on DEVINT to start a read against a controller held in reset, leading
to bus/DMA errors or a quiesce timeout.

Quiescing external interrupts (and stopping DMA once added) before calling
thc_tic_reset(idev->thc, true) matches the teardown order used by the other
THC drivers.

> diff --git a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c b/drivers/hi=
d/intel-thc-hid/intel-ipts/pci-ipts.c
> new file mode 100644
> index 0000000000000..481a6a082331c
> --- /dev/null
> +++ b/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c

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
Can enabling PCI bus mastering here allow stale firmware DMA before the
engines are stopped?

thc_ipts_start() notes that firmware may leave the THC DMA engines armed
with stale PRD base addresses, yet pci_set_master(pci) runs before
thc_interrupt_quiesce(idev->thc, true) and thc_dma_unconfigure(idev->thc).
When PCI_COMMAND_MASTER was cleared prior to probe (such as by
pci_device_shutdown() during kexec), re-enabling it early allows DMA into
stale physical pages, causing IOMMU DMAR faults or memory corruption.

In addition, thc_dma_unconfigure() clears the DMA start bits without polling
the active bits to confirm any in-flight firmware DMA has drained.  Moving
pci_set_master(pci) after quiescing interrupts and stopping/draining any
pre-existing DMA engines closes this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796968819.gi=
t.emfox@debian.org?part=3D2
