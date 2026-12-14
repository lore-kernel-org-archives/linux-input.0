Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262676;
	b=GiAyb+PjyvWo2/ph3P4k31HIM8XEgWPIFguVzxDPg2f21krwPkNkkKWTNlYdOPnCW/DX
	 rhE1/4iDLGbs7vgvm0OsyacCbM3Uqhe2RGfuk7XGYg+RvFpj6OTkuGKSU14kCCyn5hMUH
	 WlyxSuxfw2PFljo+Wc23VbW5gGWJpCRqXDBIfyf2M059BujQgjNC1DNErh1u5UmvVxvvA
	 i9EySXOSfwWfvCLZIOcVag0/ukZKLkvxT8jr4mdyrmX5hjhoz8m/Mi/rJmricepsjy+N5
	 8vxpffCIVVbE1CNxmfjYJ/WtjxzLpm7Y5wMxPlb9FTREclUtev7Dbj0HA0JBBVWbWYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262676;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=KPxaCo+nntuz5tm1Z+/y4VVA39S5Jpj+jTf/yvWXJBk=;
	b=nRcuPp4wau7UgEplUSpQDwXxC6IWd0q6P07/eZvzMekTGQGW2Jwg2Gms880Aq2F24r+b
	 rZ7ykMkAHkA3Cu8fGyAZ4XV6R25NLxDha4bDjOijeDhd5jRK0j7oza+8ZIe0VFOqUd6Kv
	 81bjA6Qb+kg8tUvS9Xbp62+OqCBypTu459rd/4WiZMhSZ2OIj5c+qHRrFDtBCCDQjtFOX
	 0i6LmkPpAvDecGHC5Dd4uafAucvGwjDQIh48mnaPs5aSztNYjs0Gndn7InE43rqqvr5Q/
	 8JoijiYh1nrKqHxQNv7fqJxxKDX4Qj72t2qN8yZkeB58lSKbkVnyLvhvPyWxq1URQKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ReU+5QQn;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 709D2606A327;
	Mon, 14 Dec 2026 15:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 709D2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ReU+5QQn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797262676; x=1828798676;
  h=message-id:subject:from:to:cc:date:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=KPxaCo+nntuz5tm1Z+/y4VVA39S5Jpj+jTf/yvWXJBk=;
  b=ReU+5QQnsNe+Po4TzBK7fFGWcPDt82iqs271li5xb+at1WMME9boZBOf
   p59XLNLqR0PjiGbBbWBxYyr/nQRHBXTH5zlbJMvkH7uodmylh122Rdjz+
   mlWvr3/seTolasprvo9ysF0X8mrfpHfKqJcTZ/9A+c8WXqBaC4PDsQ4Bq
   dWs68v8Yg5FICiPUkTkEOKXy7HrmiWlwsq2LAgi+XWXuw8hsyIl2FyFfd
   sbW0yjRgLuRPykz7k9ToT7yJFi0BV/e2Q6hZwoJULZ94geu5qlLsow6H7
   moV19UDhTB8DTJB0ofkK0RPnemtAo4Mg67jL5ajirejbR+hiVsdcpAF8A
   w==;
X-CSE-ConnectionGUID: cPG+hMnaTT6hHiAiKJDuGg==
X-CSE-MsgGUID: nrH9WIi1QM+YUlQYkdVScA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6409934"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6409934"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 07:37:56 -0800
X-CSE-ConnectionGUID: GA0P7ybQSienpbolWIa3zQ==
X-CSE-MsgGUID: wlLaWC69RlyNxQtdtgkA1Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16701384"
Received: from spandruv-mobl5.amr.corp.intel.com (HELO [10.124.221.239]) ([10.124.221.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 07:37:55 -0800
Message-ID: <ec907068d46c52efd2dde52c7fa88daca60f7157.camel@linux.intel.com>
Subject: Re: [PATCH] HID: intel-ish-hid: ipc: reject non-memory BAR 0 in
 probe
From: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
To: contectforbusiness@proton.me
Cc: "jikos@kernel.org" <jikos@kernel.org>, "linux-input@vger.kernel.org"
	 <linux-input@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	 <linux-kernel@vger.kernel.org>
Date: Mon, 14 Dec 2026 07:37:54 -0800
In-Reply-To: <pWLer51gGhfHin9fsN57ZMkUr4FStnHJdJ7DWOQYXDhaFuodn1_AJ5Et1_NhZ0mKgNcB3dT0TvpYq0zWYI9YG6NuW3xolbtAPK-MTc1vC9A=@proton.me>
References: 
	<pWLer51gGhfHin9fsN57ZMkUr4FStnHJdJ7DWOQYXDhaFuodn1_AJ5Et1_NhZ0mKgNcB3dT0TvpYq0zWYI9YG6NuW3xolbtAPK-MTc1vC9A=@proton.me>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, 2026-12-14 at 13:29 +0000, contectforbusiness@proton.me wrote:
> ish_probe() maps BAR 0 with pcim_iomap_regions() intohw->mem_addr and
> later accesses it with raw readl()/
> writel() via ish_reg_read()/ish_reg_write(); the first
> access during probe init is readl() of IPC_REG_HOST_COMM.
> If BAR 0 is an I/O port BAR, pci_iomap() returns a port
> cookie rather than an MMIO mapping, and readl()
> dereferences that tiny cookie instead of issuing port I/O,
> faulting in probe.
>=20
> Normal PCI ID matching never binds this driver to such a
> device, but driver_override can force it: the dummy
> override id gives ent->driver_data =3D=3D 0, which merely
> selects the zeroed ISHTP_DRIVER_DATA_NONE entry, and the
> BAR type is never validated, so probe still proceeds.
>=20
> Reject the device with -ENODEV unless BAR 0 is
> IORESOURCE_MEM, checked after pcim_enable_device() and
> before pci_set_master() and before the BAR is mapped,
> well before pci_alloc_irq_vectors() and any raw register
> access. This mirrors the existing validation in
> xillybus_pcie and the analogous ioat fix (ioat/xillybus
> pattern), which place the same check between enabling the
> device and mapping its BAR.
>=20
> No Fixes tag: this driver never validated the BAR type, and
> no introducing commit is claimed. No syzbot report exists for
> this driver; this is a proactive fix for the same pattern.
>=20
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
>=20
> Signed-off-by: Vaibhav Agarwal <contectforbusiness@proton.me>

Run  ./scripts/checkpatch.pl before sending patch.

Thanks,
Srinivas

> ---
> =C2=A0drivers/hid/intel-ish-hid/ipc/pci-ish.c | 5 +++++
> =C2=A01 file changed, 5 insertions(+)
>=20
> diff --git a/drivers/hid/intel-ish-hid/ipc/pci-ish.c
> b/drivers/hid/intel-ish-hid/ipc/pci-ish.c
> index e7196e4..031bc5d 100644
> --- a/drivers/hid/intel-ish-hid/ipc/pci-ish.c
> +++ b/drivers/hid/intel-ish-hid/ipc/pci-ish.c
> @@ -196,6 +196,11 @@ static int ish_probe(struct pci_dev *pdev, const
> struct pci_device_id *ent)
> =C2=A0 return ret;
> =C2=A0 }
>=20
> + if (!(pci_resource_flags(pdev, 0) & IORESOURCE_MEM)) {
> + dev_err(dev, "ISH: BAR 0 is not IORESOURCE_MEM\n");
> + return -ENODEV;
> + }
> +
> =C2=A0 /* set PCI host mastering */
> =C2=A0 pci_set_master(pdev);
