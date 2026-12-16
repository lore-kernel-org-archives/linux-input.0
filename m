Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413289;
	b=CGAk5BC5O0Pe69DoqJauOIoq1SHxqi3lRLIDWIvsTJuM4c4YVI2lIwA1SW8ixCsVBjj2
	 uspeSUcCUkACMRfRZnnZABefA6XFldlYir9AdKCVOwOLo/Eywtp2UVC70LlCet/sRMQ6n
	 wyQTNHsPwf+wdq9wTAPsm7JI3nVvFUwRrdszVr9UOg8pjX+g/L/e6EletSZ6pl1Qv5eWG
	 OFIKaipMeaCVluCaB08hUKmG1/soiULpwzodMsGxtbCgSg9ekC7NWfo8UZUHOttEBdXj7
	 WklWMX7DJBTTLKApa3woCzxg7AT1677Z0POuAmkqA/0WOb861DHM4nsS2mQEG2HYtyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413289;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=QH8ubDIUNUS8oXH1Ch8mLt8uzNB2bD1TMjqnGp5MKDE=;
	b=F2XuUi8djTual4Pz8y7wRkY8dj8Qlee7HI3A+1UmYkDXfFQ3zhqCOs3e4cVvrC6dFJkX
	 rEl9LtVugB8aN1HCNWWJHzvlFamyN9DDkdf57fIhhBqKCpVvmod0YSCF4uhjuAuojLqVK
	 C5d0xW0BawxjkU7Rcm15n+TSottY1EagMcseYh4JhGv9ppLeZ8CJLchU1WpPlpir+7UtT
	 Gh6yCIQHNZicp51jK2P3xgsb4MNCz2jCVmJrHLqlXpPaUmBSmUE7eborQFlrqimUQ7Awk
	 Ou+GbEP5bqigyOk5wUXo5290Ds36y8kaFiySiiMp3MUW95/Z1at9kcjPFtMnJ4cp7rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=wbcjl62osbdm3ggtqsgxwkxhai.protonmail2 header.b=W+Gaqen8;
	arc=none smtp.remote-ip=185.70.43.166
Received: from mail-43166.protonmail.ch (mail-43166.protonmail.ch [185.70.43.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6619D606A31F;
	Wed, 16 Dec 2026 09:28:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6619D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=wbcjl62osbdm3ggtqsgxwkxhai.protonmail2 header.b=W+Gaqen8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=wbcjl62osbdm3ggtqsgxwkxhai.protonmail2; t=1797413285;
	x=1797672485; bh=QH8ubDIUNUS8oXH1Ch8mLt8uzNB2bD1TMjqnGp5MKDE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=W+Gaqen8RRMblu1/row/cP3KPzo9VRiDmXyW/aup5eWC8OdKeaivH6RXcEZop2Z08
	 fp4tlX1seXkAxrqmcY/iNMjy9h9GkhD09P7NlelYvnEK7DL8cWaPUqQrV+gG6RYjr3
	 rZYvv2kZGhZkUQu5iM5C+Bbzw7s5HC81Jkd0UoJmE9D8/Czi/3P4PObk9zHco5PZIy
	 gNpWio/iQxuIIy6E32Mblq2KzrE7olXgfaNZqQMTMPwzx5buhdCE2JBARU3gOSv5ar
	 4on7mPESlbaqa+asz3zwlo7KpljVu9zVw81UBbzbfMSO6KCJm1iQc5UJ3DzP07xbPx
	 q+cjtz59Txc/A==
Date: Wed, 16 Dec 2026 09:27:57 +0000
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
From: Vaibhav Agarwal <nekosite@proton.me>
Cc: Jiri Kosina <jikos@kernel.org>, linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, contectforbusiness@proton.me
Subject: [PATCH v2] HID: intel-ish-hid: ipc: reject non-memory BAR 0 in probe
Message-ID: <20261216092746.1616-1-nekosite@proton.me>
In-Reply-To: <20261215075325.1404-1-nekosite@proton.me>
References: <20261215075325.1404-1-nekosite@proton.me>
Feedback-ID: 226871521:user:proton
X-Pm-Message-ID: d02e6ef21beda67e0180c26c8cd6c57d5f41d4d0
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

Fixes: ae02e5d40d5f ("HID: intel-ish-hid: ipc layer")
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

