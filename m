Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321226;
	b=Fo/dtN6kMGOxeOCGx5G2oWrjB20lJ1cLw4D2/BFsnbDd98Cmn0QUDw9CUt48e9+dQVfW
	 alsdbIISWWpeqoTK+uC3iyDOL8U1UEc3lM60yR39mC4iIHKimaQYWpaCaX/p2Bfa6P17/
	 6FALvnFcJpswOgnUdG3QwBbjlcDw8uFrThys+kwQXbaUrpJGIslSEjAqYr6ASvNxOLDfW
	 89spr7J04Gc3ysjfERojHuJxtgdmAIEWOWpleUKArg1nrQqXWYoWHqEVJMbXltL7mHd9K
	 YlzSe/CX3WZaCMVs5I8aMZ4upUPjqpQqQhw0dqdfwIf0cCojrkyPiAsnB/eMDxYLTqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321226;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yMiy5vk1CuKmlIhblA0niD9LngQdu2te65N3qAdRCYc=;
	b=mKwt72i9M5xuMGxZO1rBTa2LaHSXHipiTjykwTy/Z7y4aElEY5ok9b5F0Rhj+tSp1ixh
	 GSkcacdhAcr32SNZlxjsLcG1ArxV2BFQvUL+nw4FI7Hjp7YD/WmWKFuQwOdPI4fX8rbmg
	 MmWW+pt2wWV6412V2FmzvNB98IWqwsqGMYbxZkMc+aPZ/iSXhZ1llMff+2ioEE7u4cwe3
	 kCgTJYhMIauKP6F89bV0jPtcr9AsnGs8ERYbOQJE45j3RZzy+eAath+xzeV9K758+i8kv
	 nqhYdtk/Q1irYsESY8PoVKz0WM8fen6IlQnZigl9H2ckb4rcskyqfX90qCkILtzK9/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b="zO0d/bhu";
	arc=none smtp.remote-ip=185.70.43.25
Received: from mail-4325.protonmail.ch (mail-4325.protonmail.ch [185.70.43.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14D3C606A31D
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 07:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14D3C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=zO0d/bhu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797321222; x=1797580422;
	bh=yMiy5vk1CuKmlIhblA0niD9LngQdu2te65N3qAdRCYc=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=zO0d/bhu6dvnsS6ZFEpErPJbWk6IOhLwcbt91ugcb3D3wn2B5covhJ9xlrNmHbMKJ
	 ZJ+vH/TaOgTTeijoyoWqlenjGq1kJknkTaN1TxdDWJAOPROn0nbnxU6wupDF5gEIzT
	 WY0yzYLQY6TcUIKFzcNBo92ke9gu9h+PLz+KOU180KC1PvJ8m3fndOiBdFpsOdw3KQ
	 Ekh5SJ5BLnPPwb4ERv+OARcxi0BugoBsczZv66b3u4mOFKcqq5zA5ZVMnNfew+KvQa
	 ItlQ7Y46fspDsn2SWXwb/DJxkYcmEL5qs9sIURTGxlTO0dlc2OdCenAOWKgvH3DIFu
	 nu7UQDu1tTYJQ==
Date: Tue, 15 Dec 2026 07:53:39 +0000
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
From: Vaibhav Agarwal <nekosite@proton.me>
Cc: Jiri Kosina <jikos@kernel.org>, linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, contectforbusiness@proton.me
Subject: [PATCH] HID: intel-ish-hid: ipc: reject non-memory BAR 0 in probe
Message-ID: <20261215075325.1404-1-nekosite@proton.me>
Feedback-ID: 226871521:user:proton
X-Pm-Message-ID: c6f2df9823237880e8039521cd008546938890af
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

From: Vaibhav Agarwal <contectforbusiness@proton.me>

ish_probe() maps BAR 0 with pcim_iomap_regions() into
hw->mem_addr and later accesses it with raw readl()/
writel() via ish_reg_read()/ish_reg_write(); the first
access during probe init is readl() of IPC_REG_HOST_COMM.
If BAR 0 is an I/O port BAR, pci_iomap() returns a port
cookie rather than an MMIO mapping, and readl()
dereferences that tiny cookie instead of issuing port I/O,
faulting in probe.

Normal PCI ID matching never binds this driver to such a
device, but driver_override can force it: the dummy
override id gives ent->driver_data =3D=3D 0, which merely
selects the zeroed ISHTP_DRIVER_DATA_NONE entry, and the
BAR type is never validated, so probe still proceeds.

Reject the device with -ENODEV unless BAR 0 is
IORESOURCE_MEM, checked after pcim_enable_device() and
before pci_set_master() and before the BAR is mapped,
well before pci_alloc_irq_vectors() and any raw register
access. This mirrors the existing validation in
xillybus_pcie and the analogous ioat fix (ioat/xillybus
pattern), which place the same check between enabling the
device and mapping its BAR.

No Fixes tag: this driver never validated the BAR type, and
no introducing commit is claimed. No syzbot report exists for
this driver; this is a proactive fix for the same pattern.

Testing: reproduced in QEMU (GitHub Actions run
https://github.com/thisisforlearn/kproof/actions/runs/48752598298):
force-binding intel_ish_ipc via driver_override to the
ne2k_pci device 0000:00:03.0 (I/O-port BAR 0 at port 0xc000)
page-faults in ish_hw_start (readl of IPC_REG_HOST_COMM on
the port cookie; CR2=3D0x1c038 =3D 0xc000 + PIO_OFFSET 0x10000 +
0x38); with this patch the probe rejects the device with
-ENODEV and no fault. checkpatch --strict: 0 errors;
git apply --check clean. Harness:
https://github.com/thisisforlearn/kproof

Signed-off-by: Vaibhav Agarwal <contectforbusiness@proton.me>
---
 drivers/hid/intel-ish-hid/ipc/pci-ish.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/hid/intel-ish-hid/ipc/pci-ish.c b/drivers/hid/intel-is=
h-hid/ipc/pci-ish.c
index e7196e4..031bc5d 100644
--- a/drivers/hid/intel-ish-hid/ipc/pci-ish.c
+++ b/drivers/hid/intel-ish-hid/ipc/pci-ish.c
@@ -196,6 +196,11 @@ static int ish_probe(struct pci_dev *pdev, const struc=
t pci_device_id *ent)
 =09=09return ret;
 =09}
=20
+=09if (!(pci_resource_flags(pdev, 0) & IORESOURCE_MEM)) {
+=09=09dev_err(dev, "ISH: BAR 0 is not IORESOURCE_MEM\n");
+=09=09return -ENODEV;
+=09}
+
 =09/* set PCI host mastering */
 =09pci_set_master(pdev);
=20

