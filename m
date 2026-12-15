Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321761;
	b=tkpDpw6zUiGd4+C4bTrvtovbuUFrzjXKCWg2QDzz8y3Z8f6TYG+opLR92pMYv+bfeL0M
	 EhzxSk5ekjw1ieQcRuEoO3S75rihPaxLDrBuIPcgBQ8ITYcaqcyF44IfHs9AQ5xOGOltu
	 xAmE7uHxl6WPmU3EoK3QM8zqa13Rk/UvwBDEsIRhuYqtsGKOsysJGwmjctMfKIy0Tu6VQ
	 4EoxgYqSRcIgqVt4RdL/4tSAWCERDpgmGC+irbdFvmVLwuciXYfjaV+gw/bLyDbGy4T+1
	 Tr7TTaIde0aLLWyUCvNwkgjDehiyx8aWgsNDoHECTcdbjfE92/JtgCT7OeZITBq64VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321761;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/45ayqJity7/XklYbzSZon676sZa4o0bIhSj0uEwUl8=;
	b=ADj9Md/+CHhesx1tmyaIVAeDqOAbFtn1v6gmlswz+u+EUvq9wbIKNXp97GA/AxpHju/i
	 AOgNZ506S2wOprf6rOY+ukSHi29qWTJlIKcLUZCCvqbcN5avCvLHbYRWiRht7FsKUalsQ
	 7dNwsdk375YuvNWXW+wOwQHWrD1sURUfRSCCRXiaCs2P26HWgFtMQVZJkiPbHZnk6nmVD
	 7hNjkGy6JQbgya2ASrgvOoDDbPQYvdT5pPd/2ujluvjs7FoLvddz9osV4s2kFacTsYLOd
	 5Kr8U+BsSkhxS3NOjF0GTsf0k3Ts3H7NSkKhezlQY55WoX+hGuFeBq9q47zb/zYHiZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I6WlFtjd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D246F606A31D
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 08:02:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I6WlFtjd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45F191F00936;
	Tue, 15 Dec 2026 08:02:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797321761;
	bh=/45ayqJity7/XklYbzSZon676sZa4o0bIhSj0uEwUl8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I6WlFtjdvc3XMZ1PbO19sdrovBz0nsfyatED3TmrHIvnI4a9hm8VpWBNe7PQ+8noO
	 8dwkpRpR/Lge0sGLk35828G/HS1jiRFgVqhqrwOB6RO21FtuLfy+q66hNINCjP+g+k
	 EhKOqvlQ46JV+JSZRAxi0MYRK0g07PfiRavY+THhTilBhZm/h6lE0/cuKxU2DvkF4i
	 mBf46LwrFtfCmvvODVrZ+t6FayKQBknamjf0SPdh/7guDtAaMXsuEDyT3Z/KEsHsiX
	 /0j32KaXGiVQuTxT9Jlp96Vj4sbL9PIoH8SuORk1flFNaptvsfGHOGS5EaK/H4f2lN
	 DfaTJf23EH+vA==
Message-ID: <sashiko-outbox-270156@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: intel-ish-hid: ipc: reject non-memory BAR 0 in
 probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vaibhav Agarwal" <nekosite@proton.me>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261215075325.1404-1-nekosite@proton.me>
References: <20261215075325.1404-1-nekosite@proton.me>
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
Date: Tue, 15 Dec 2026 08:02:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: intel-ish-hid: missing Fixes trailer for BAR 0 validation
  fix
--

commit 94b4713389fab7dcb1bd56b497d44a4aa3e83f27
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
> Signed-off-by: Vaibhav Agarwal <contectforbusiness@proton.me>

[Severity: Low]
This fixes a page fault in ish_probe() present since commit ae02e5d40d5f
("HID: intel-ish-hid: ipc layer") added the driver without checking
IORESOURCE_MEM on BAR 0.  Longstanding missing checks are attributed to the
introducing commit so stable trees can track the fix.

Should this include:

  Fixes: ae02e5d40d5f ("HID: intel-ish-hid: ipc layer")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215075325.1404=
-1-nekosite@proton.me?part=3D1
