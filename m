Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413923;
	b=xvQ7VgHD97Fb2gmMEcPFjR8YqiXKm3iQLMKcZ+e4A1Mahvi6UH9kyiX9fKd5GyLCTNN7
	 eVyX4PoPYPZbQM/Co78lRnT7/U9Qr0G7NXjM7mc/MavfY9TLhyHKzHcx04cKFgIR3Qe1V
	 ebKBpaw/klqIsaydL8cNCXISYZ55m/MlMuT1JhfZLBnLUjPbqvYqMTUEFeMGd3hhrJupp
	 IalekQI2tQ8YkPgyX5ymXYKv6t9SCtRLdBccrrI4eFbdVJEu5hfeuxD70fZr5aXWJ4NaK
	 x5uHOvPtUI/gP8AzPHUoI0H7o4jEsV8lsQP+RxH9rPfnjm3SxJU28jmlhgzuCG4sNhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413923;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Kq1f90dLeDxfOC9exU2e7yUMsakPV0P+4GF6NBJQpZ0=;
	b=pigfI+9SJngqHHRlYmSrJzOWA5BDUrFo3CBFjZQaaSsq0HQIesznZzVuYSOE0kqd7uGT
	 p/grZjmQpCm5BQePe45xVpwaEDh2BkMbnu4+87X4lNro0O/b55QsfwaMQrBY/qYijajPJ
	 t1Ft7YnxM1oITvJI1Jzctlz20p9dveBg1bcADBLdFCfscDWcjK+sh+Shemv/eo+5dbcOD
	 UkF0HaBp8COkE+32IIMmrtZiHjHTzMOJNnQl/1z8Ypg2YzPGj75us0QL6IKLzlmYQ2d5F
	 YoqpGO9U1ASr9YZhdsQLqntfyGqLd1nx+XgmAdSlelBbc9ARtbjOAHN8Gh0d7yOVfgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=atsOSJxU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 595BD606A31F
	for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 09:38:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=atsOSJxU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFE501F01562;
	Wed, 16 Dec 2026 09:38:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797413923;
	bh=Kq1f90dLeDxfOC9exU2e7yUMsakPV0P+4GF6NBJQpZ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=atsOSJxUnbVdW9R0bOhxeLsQ5GCrQcJg+P2XWUbF7wMwpK5pzwGBn3M5KaxLNA8P3
	 1T7Hl2oYpcBUwc5idzT789A86g6XSuzkZpJarSmAMZcAIwVfO8xr+pfI5n5bi6qMIq
	 kZgPI4BkhqtbWWVYNpVe7pidn48UwwUQlXXG5TKNM76Bqg52a7W9oryL+J1pdUDDuU
	 8ElChQ3gZDUueoaobyCjLu6PHfSJF1lww/ly+oIHy7/mgE7t1rFTHmxDawCxx3pmXL
	 tUflPQFA23H7TTAIJu6rdZ0vvbXOCRHCbY/7kTTOsDMXruvF0kFPpYfN2yN3Mp3rEr
	 3hkvwvCSMSl/A==
Message-ID: <sashiko-outbox-272654@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] HID: intel-ish-hid: ipc: reject non-memory BAR 0 in
 probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vaibhav Agarwal" <nekosite@proton.me>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261216092746.1616-1-nekosite@proton.me>
References: <20261215075325.1404-1-nekosite@proton.me>
 <20261216092746.1616-1-nekosite@proton.me>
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
Date: Wed, 16 Dec 2026 09:38:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: intel-ish-hid: commit message contradicts Fixes trailer
--

commit 469bc076d631a3e6910be53a1c3c5c0524d3c5d1
Author: Vaibhav Agarwal <contectforbusiness@proton.me>

> HID: intel-ish-hid: ipc: reject non-memory BAR 0 in probe
>
> ish_probe() maps BAR 0 with pcim_iomap_regions() into
> hw->mem_addr and later accesses it with raw readl()/
> writel() via ish_reg_read()/ish_reg_write(); the first
> access during probe init is readl() of IPC_REG_HOST_COMM.
> If BAR 0 is an I/O port BAR, pci_iomap() returns a port
> cookie rather than an MMIO mapping, and readl()
> dereferences that tiny cookie instead of issuing port I/O,
> faulting in probe.
>
> Normal PCI ID matching never binds this driver to such a
> device, but driver_override can force it: the dummy
> override id gives ent->driver_data =3D=3D 0, which merely
> selects the zeroed ISHTP_DRIVER_DATA_NONE entry, and the
> BAR type is never validated, so probe still proceeds.
>
> Reject the device with -ENODEV unless BAR 0 is
> IORESOURCE_MEM, checked after pcim_enable_device() and
> before pci_set_master() and before the BAR is mapped,
> well before pci_alloc_irq_vectors() and any raw register
> access. This mirrors the existing validation in
> xillybus_pcie and the analogous ioat fix (ioat/xillybus
> pattern), which place the same check between enabling the
> device and mapping its BAR.
>
> No Fixes tag: this driver never validated the BAR type, and
> no introducing commit is claimed. No syzbot report exists for
> this driver; this is a proactive fix for the same pattern.
>
> Testing: reproduced in QEMU (GitHub Actions run
> https://github.com/thisisforlearn/kproof/actions/runs/48752598298):
> force-binding intel_ish_ipc via driver_override to the
> ne2k_pci device 0000:00:03.0 (I/O-port BAR 0 at port 0xc000)
> page-faults in ish_hw_start (readl of IPC_REG_HOST_COMM on
> the port cookie; CR2=3D0x1c038 =3D 0xc000 + PIO_OFFSET 0x10000 +
> 0x38); with this patch the probe rejects the device with
> -ENODEV and no fault. checkpatch --strict: 0 errors;
> git apply --check clean. Harness:
> https://github.com/thisisforlearn/kproof
>
> Fixes: ae02e5d40d5f ("HID: intel-ish-hid: ipc layer")
> Signed-off-by: Vaibhav Agarwal <contectforbusiness@proton.me>

[Severity: Low]
The fourth paragraph states that there is no Fixes tag and no introducing
commit is claimed, which contradicts the Fixes trailer below.

Commit ae02e5d40d5f ("HID: intel-ish-hid: ipc layer") introduced pci-ish.c
without validating BAR 0 as IORESOURCE_MEM, so the Fixes tag is accurate
and the stale "No Fixes tag:" paragraph should be removed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216092746.1616=
-1-nekosite@proton.me?part=3D1
