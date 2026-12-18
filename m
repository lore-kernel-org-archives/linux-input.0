Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578817;
	b=X79K3Xv+wETOpV0QajuoaxCEJ7Shfm4ersaUd8wU5WGlhJmluvstBQRcw0XSFpebM+j9
	 Py4HsGurjDRlKiXEG+7ZYLPjtUvPos9yVQ+kuvFkVAcVSkRKZ8huONBvc3yQlu+Ntjuaz
	 iSfEAdtj9i6yl/4L3UnE4hemYhTLQ3SHYtqsacAGxzWGA0KqgEbX2noqVN7l923gA0Zdl
	 u+5SyQl0sYd2gUarfFrZFV0d21K2hhaTvTsvSSV1eJMOGaboXxCk0BPskMVEsXmbvooDX
	 bdch6EHfaaBbbkRmzRipWP/V+UbNSZbEDMTcq/fgAZ1bp6/Gfdiwf7F8UyGImD+guoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578817;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KTGdn6U3ZaZm4+aEtcK3vMqF5JoHDwZXyCdtleIvIgY=;
	b=XH5Owyw4jAFSv96MY8FBGCE04435jRHtEkRXB3VikFg62j5A0Is5cNfvmotb4UiivLEy
	 QBQvTleV8aFCa0kHxYiskha3FUKY7TK3RJ7yGkxa6oLSjy+pdQmhl+xDtF68bsFAKJSmN
	 nzB5UZR3rRtDPI2bzpwOUTjZAa2VuYNes7NeO1sBf9eNO6A34BFh4Mk9VcmHgw9tiAVN5
	 6kpC7AwHx3LVo+ToSFnm/Lx6Hs26HLr8Kng1pmXkcy4MqcaQdeK+4RaNoF0kaetG222MX
	 ysvGX0qWVzwSmIAJpjlR+P0hETHZyd0Vxx0UjCm43/eUY6a1xQH4rv+nHpOowg0F/7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GVcn9Y+2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B7C9606A32E
	for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 07:26:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GVcn9Y+2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D1FA1F000D9;
	Fri, 18 Dec 2026 07:26:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797578817;
	bh=KTGdn6U3ZaZm4+aEtcK3vMqF5JoHDwZXyCdtleIvIgY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GVcn9Y+2XvZlqjyOXGe9VdtDFbchH7B4tMdB+gn1lhk8uDI21Mnu8XIYu/IwdGalN
	 sOyp+L3DDRKJFkD9f3HGtIinfKd8KDD8Ejtji5vAKsLvwvTUFWdgiJ03IoSUgSJK5P
	 2FEaUOZkoSpReJU95twyNW1BYANIWTSdHr3y3eJuUS7FCZbP+PBENHDnJ9iMtezDLw
	 tNt0kR90FMY6HMBrea7G8LWxUrE0xqnNU/uFh2sc1dcWDDXYhTCdOfW8edi2j7iF4v
	 ngrWVqSg/vB/yBFFyr16KDiJ71ZnwQiUSKAbsFBfN7r9zen3DBAECSYWCnYuue6yPg
	 uXkngfo0+iV1w==
Message-ID: <sashiko-outbox-276902@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: core: Initialize hid->inputs in
 hid_allocate_device()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cai Chen" <chencai5@huaqin.corp-partner.google.com>, linux-input@vger.kernel.org
Cc: dmitry.torokhov@gmail.com
In-Reply-To: <20261218071942.3782604-1-chencai5@huaqin.corp-partner.google.com>
References: <20261218071942.3782604-1-chencai5@huaqin.corp-partner.google.com>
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
Date: Fri, 18 Dec 2026 07:26:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: commit message and Fixes tag cite nonexistent upstream
  reset path
--

commit 8a86a77605dfa997da4ed90821bbba3614641149
Author: Cai Chen <chencai5@huaqin.corp-partner.google.com>

> HID: core: Initialize hid->inputs in hid_allocate_device()
>
> The hid->inputs list head is currently only initialized in
> hidinput_connect(), which runs from hid_hw_start().  However, a
> transport driver may call the HID driver's ->reset callback before
> that: i2c-hid treats a zero-length input report as a completed
> (device-initiated) reset and calls hid->driver->reset() from its
> interrupt thread at any time.
>
> If such an interrupt arrives while the driver's probe is still running
> (i.e. before hid_hw_start()), and the driver's ->reset callback walks
> hid->inputs (hid-multitouch does so through mt_release_contacts()), it
> dereferences the uninitialized list head and the kernel crashes:
>
>     pc : mt_release_contacts+0x5c/0xe4
>     lr : mt_reset+0x30/0x70
>     Call trace:
>      mt_release_contacts+0x5c/0xe4
>      mt_reset+0x30/0x70
>      i2c_hid_irq+0x15c/0x210
>
> This is observed on a Chromebook (MT8186 based) whose touchpad
> (093A:1806) raises such an interrupt during hid-multitouch probe.
>
> Initialize the list head at allocation time so that it is always valid.
> The existing initialization in hidinput_connect() is kept, and is
> harmless since the list is still empty at that point.
>
> Fixes: 47a9acc1e720 ("HID: add HID device reset callback")
> Cc: stable@vger.kernel.org
> Signed-off-by: Cai Chen <chencai5@huaqin.corp-partner.google.com>

[Severity: Low]
Does this commit message describe an out-of-tree reset path rather than
mainline code?

Commit 47a9acc1e720 ("HID: add HID device reset callback") does not exist
in mainline.  In mainline, struct hid_driver has no reset callback,
i2c_hid_get_input() only clears I2C_HID_RESET_PENDING and wakes
ihid->wait on a zero-length report, and hid-multitouch has no mt_reset().

Also, sensor_hub_probe() in drivers/hid/hid-sensor-hub.c already calls
INIT_LIST_HEAD(&hdev->inputs), so hidinput_connect() is not the only
place that initializes it.

Unless there is an upstream crash path, the commit message should be
rewritten for mainline and the Fixes: and Cc: stable@vger.kernel.org
tags should be dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218071942.3782=
604-1-chencai5@huaqin.corp-partner.google.com?part=3D1
