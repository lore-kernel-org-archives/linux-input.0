Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440893;
	b=dGeVo7Egts7Fvpjr4aTtG2JQzy8gdd05CP/6e4nQ0CEebyKK2GMSp6FEwxcP1dWsGYcO
	 wtmhA1PJ0zpCoGALhj3Bp8LY4YHU4E5swD9S86ATcl7s1vJs5rjKwIYXJcp2owNfMJLxJ
	 khBbHVIabARnGMdbVTr4lwHWNUezrm5/h/fa4JfO7Rz2YgJSGaLp2E091RpXzgICbZrbI
	 f3tlZ+BqZAupPZy87TyUeRcTLGmVhaRsitUIcF2o1pjja65NvIQSI0VSk4bMBZiAsXUhx
	 oO0B7kTeeTy7IIGmBtfXX5LCvPOtG/N+7GWw0khlDP91ry0coaz7BEkMFxJK1vP4PLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440893;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kES8ge869T5WwWHqP3x4gpzlmGQnlMylXLVEFedr2w4=;
	b=u6IDV8giCCapigL7S0/0y00glGfABWZcitwhoAJfEriusABjD8Jr4Iasl9VAhUBU/KVe
	 zbjY8dOVUSdS8ZwJqo49GVrCxBcOYA1GJWDKR11SJ3hB5eo4/tOGerihnzRl7W8xaOmTI
	 Nh7cLinKdAIKPug185aygR87ZupyiM5dkUCcmlXxZZL/Mbak11to711NEH8ZZu3iwJuJD
	 hrwyi4dfPD5kWbPH9q2kzf+Mo8dpwFq3A9gYxi6shpD4zcLaPmLcTzQ7meh4kLUt/S05u
	 gTH20GSwfTrdyo7tctpEkxwd5ac1TVCcTrEyPsU7xQCiD6waRdeL7eILvmAwwVbHAjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJ+a2Z5J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 691EE606A324;
	Wed, 16 Dec 2026 17:08:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJ+a2Z5J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00E6D1F00936;
	Wed, 16 Dec 2026 17:08:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440893;
	bh=kES8ge869T5WwWHqP3x4gpzlmGQnlMylXLVEFedr2w4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CJ+a2Z5JtUmQMg4uvvSoVBhskjOtYjv7dor4mBsm7L6MOcFAoHHZIxCzUx9qKzfva
	 bl6SntwOucBC15+ZZFSN53ispYG7avKy2AENlDZWS+jU7ycMzTzygYlXlPumSJSO1P
	 i57t1aLTol+mfHqPmNI3XUqwpqiaP2sk6pEX4krVnoys2JyVOg9VxkB37kq3yO8ueZ
	 BZMt7bxXERGcmMvvZpADAohaBL1Iop/yL2GUZKBPqNR0jQn9aHQcbK+cpfQ1Hu6v7X
	 khgZLpLOjZXXxMQznIXdrCxnB6pepgGGeG7IRi9Ygx2g+ObJmb+zVIHPOJvCAwsWhk
	 8l0CwCDyI5AUA==
Message-ID: <sashiko-outbox-273566@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 06/19] USB: Reject usbfs connect requests for
 unregistered interfaces
Reply-To: sashiko-reviews@lists.linux.dev
To: "Leon Romanovsky" <leon@kernel.org>
Cc: linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261216-usb-fixes-v2-6-a9e33604eecc@nvidia.com>
References: <20261216-usb-fixes-v2-0-a9e33604eecc@nvidia.com>
 <20261216-usb-fixes-v2-6-a9e33604eecc@nvidia.com>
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
Date: Wed, 16 Dec 2026 17:08:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] USB: Fixes trailer cites unrelated commit ef0ff68351be
--

commit 288c4814ae8c14b38cbec009a68fd40a8da8565f
Author: Leon Romanovsky <leon@kernel.org>

> USB: Reject usbfs connect requests for unregistered interfaces
>
> USB core does not register DT-disabled interfaces, and an interface whose
> registration failed stays in the active configuration. USBDEVFS_CONNECT
> still asks driver core to attach a driver to such an interface:
>
> proc_ioctl()
>   device_attach()
>     __device_attach()
>
> The interface has no driver-core private data, so the request
> dereferences a NULL pointer.
>
> Return -ENODEV for an unregistered interface. An interface claimed by a
> sibling driver keeps reporting -EBUSY.
>
> Fixes: ef0ff68351be ("driver core: Probe devices asynchronously instead o=
f the driver")
> Fixes: 654888327e9f ("driver core: Avoid binding drivers to dead devices")
> Signed-off-by: Leon Romanovsky <leonro@nvidia.com>

[Severity: Low]
Is the first Fixes tag accurate?  Commit ef0ff68351be ("driver core: Probe
devices asynchronously instead of the driver") only changed async driver
probing in bus_add_driver() and __driver_attach(), and did not touch
proc_ioctl(), device_attach(), or __device_attach().

The unguarded device_attach() call in proc_ioctl() comes from 885e97478bf9
("USB: repair USBDEVFS_CONNECT ioctl"), and DT-disabled interfaces were
skipped during registration in 01fdf179f4b0 ("usb: core: skip interfaces
disabled in devicetree").  Should the first Fixes tag be replaced with:

  Fixes: 885e97478bf9 ("USB: repair USBDEVFS_CONNECT ioctl")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-usb-fixes-=
v2-0-a9e33604eecc@nvidia.com?part=3D6
