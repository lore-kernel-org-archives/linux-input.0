Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.247.164.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952941;
	b=scBeV2mSAjZ3Y6i00RV/aWmYt7TOCG6iYQvpZHPtEwn3q+fo+9q9xSzHqXXjNsz5WugQ
	 HFD9tU7NzvemE29xoL5R0RfuF/O+MDT9m4IjRobqi/vRWhmCo5iMjstF+rlMRtyimBQhE
	 CEIhisAQ7xlnCGIUDpOI5433Fuh3OGAUroe/K4LqCwdSowFcQa2+5+8poh4Yr+MaCXUSu
	 vaffyiZAtIJzKI3c9c1wgWwzDwqHOyhbVfWcL0zPGWOLtI24kWFnK26k2xYKmQdFYoP1S
	 XQ7ZzEnp7t6lRMpi4Z3jQdgTkUnH7MfBfhV8bdNY7yT277/kxnBheKISNCbwbZsC/Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952941;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=av2GpokimmOmEhlql87FbVQ7EGGGI83H8UEUcNZkecU=;
	b=S7iGjV2w9O4WD+7eZbJX2aIRvUnunPFHCD0ETcUtogfi2m4hi8RCwAplzVFGmIffj+lp
	 mwyPq/eCRJ4Yc3+avYGJ7E3A9O4V+VwXLhkKpcqoCNgpfnDnIe/KhPeLDcrRiY72cp1Qh
	 UfzX2zd6n7kGWtKfgi82+uEbzOE1TmlIAU34zj4ib+FCliIugNi37z9BTOnRowqarhkIi
	 6lOigvpVI84p7oA1qqEe6Br2ebXs80DJ1PHDS8mh2U1BxyEvP9tbBTUrAj12DzCgr6Ti4
	 oIi8OHyS4RDbbT+M3Pb7WNqQWCRxyAH7UjLu/XirIM/aQ6Ez5tU/aMtKa5MI0fWuerg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=koesling.info;
	spf=none smtp.mailfrom=koesling.info;
	dkim=pass header.d=koesling.info header.i=@koesling.info header.a=rsa-sha256 header.s=dkim header.b=YSSp6XF6;
	arc=none smtp.remote-ip=84.247.164.36
Received: from mail.koesling.network (mail.koesling.network [84.247.164.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B06606A31A;
	Tue, 22 Dec 2026 15:22:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7B06606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=koesling.info
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=koesling.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=koesling.info header.i=@koesling.info header.a=rsa-sha256 header.s=dkim header.b=YSSp6XF6
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 31FF91320E75;
	Tue, 22 Dec 2026 16:22:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=koesling.info;
	s=dkim; t=1797952931;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=av2GpokimmOmEhlql87FbVQ7EGGGI83H8UEUcNZkecU=;
	b=YSSp6XF6k2SePEC1tYyHCq2jcHHFNF0AjkMldBFJ6XVHyt+JmFH78DdA8/k7Ixx7zILDMP
	n/+eDJTITnjMk1CgPu1+h2/louXwqxg/aasT3Y4+EmqXD3WWboHyqA95lPDQztLwzYp3TP
	N5xv8ZlcA4PdMS0qZEClLlmceHKZCs8uFCJo9/j3NrMcFEtQyD+o6cvpAr8V1wy4g6LokJ
	Hu0dm5tbJd79TWfJyJG0+ej4XMllpBEGm72N7q6jfIZkiUo8x2q3fB+J/LRyATr7+wlFff
	JBQ8VVL23nllaBl8AK/94Ho2wAQIj6i8uwE1CAPqzsEjPs315KiomN14OlN3xQ==
From: Nikolas Koesling <nikolas@koesling.info>
To: "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>,
 Natalia Laskowska <nat@nekopon.pl>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] HID: pulsar: add ATK A9 Mini+ and Compx 8K dongle support
Date: Tue, 22 Dec 2026 16:21:53 +0100
Message-ID: <mLVT7iXWSvaGpFFyhvhp0w@koesling.info>
In-Reply-To: <P7lzaZL--F-9@nekopon.pl>
References: <P7lzaZL--F-9@nekopon.pl>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
X-Last-TLS-Session-Version: TLSv1.3

Hi Natalia,

thanks for the patch. The new IDs look good to me. A few comments below.

> Both IDs share the 0x373b VID, which hid-ids.h already names after
> each brand for the shared 0x3554 VID, so the dongle gets its own
> USB_VENDOR_ID_COMPX.

The separate define is fine, but this sentence is hard to follow. Maybe:

  hid-ids.h already defines the shared 0x3554 VID once per brand.
  Do the same for 0x373b and add USB_VENDOR_ID_COMPX for the dongle.

> checksummed so that the first 16 bytes sum to 0x4d

This should be 0x55 over all 17 bytes, including the report ID
(CHECKSUM_MAGIC in the driver). 0x4d is only correct for the last 16
bytes, without the report ID. Please use the 0x55 form, so that it
matches the code.

> +#define USB_DEVICE_ID_ATK_A9_MINI_WIRED	0x128e

Please name this USB_DEVICE_ID_ATK_A9_MINI_PLUS_WIRED, so that it can't
be confused with a non-plus A9 Mini.

> +	{ HID_USB_DEVICE(USB_VENDOR_ID_ATK_ALT, USB_DEVICE_ID_ATK_A9_MINI_WIRED),
> +	  .driver_data = TYPE_ATK },
> +	{ HID_USB_DEVICE(USB_VENDOR_ID_COMPX, USB_DEVICE_ID_COMPX_8K_DONGLE),
> +	  .driver_data = TYPE_ATK },

The dongle is a Compx device, not an ATK one, but with TYPE_ATK it goes
through model_atk() and can be reported as "Unknown ATK (...)". Please
add a TYPE_COMPX to enum dev_type and use it for the dongle. The default
case in pulsar_init_work() then uses the USB device name.

model_atk() currently only handles model ID 0x0220 (VXE R1 SE+), so I would
expect it to show up as "Unknown ATK (...)". Please look up the model id in
the driver's debug output and add it to model_atk() in v2.

Thanks,
Nikolas



