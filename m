Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747056;
	b=eHgIZnNDHr4bOvxXLwy8WR+kXVpFdtvmFj3l8jemdveWyUIBwnXHjNF9fHq8jFz0KLOd
	 iu9c9Ys+WxpDhPz/nJxtjlJ0lHGNxqM8cI7s84Uuo/nubSER5rckczW/iNZJhKF7ng1i2
	 B1PsKJJiTj47pCIBgdthsIi8Hmbk4RnLdNDEG8xgbg/XJNygAI1gLdxMj+5BJtiSycm2W
	 m/MJzdJRNfsBvWFIXQbniQJCU6c2NmAh/LL37JTCKSfadAmHXni0YzlS3XXgm63TGb9RZ
	 m1bZxO1pIcA7om6fZK1T/g9t9WhSjr+HCOgT8QVwpy8HON4Io2yOV7hDUyp5pR1m0MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747056;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9/0xvqOWLO41b46RvLysHWaI/3uN3sJFhSSXuo1v2kk=;
	b=X1DRdcVWxaL+7tMn46/qs63pIjNBK8mxyc8n6W3FZ1tPCc5MC9FwEnFFXMOQ21S0rMjL
	 yFxRAafm1Ha4Oim7gFQxfwfr50c0I8b8/c0ph+2w7ZEqTB7mXyFZMQTXuAG1ZCIACX0Rx
	 NwGhn4ixhV2qb/AVMO9nuH24dHbUFNq9g/NL52NVqqSlsydSPNVr0053Z/Q9pb2QPalOw
	 wAQVvoPrUX066zb9ppSfg61z3NR5iyBhmDvcxypudLBspfjGcY4Sz0p9+9tUky/JtU0wQ
	 UMGOLnZ8Zom9kTjpZwWoG2v65n8Ce4IEKebMyNwbybkkU/+nA6Z8gjTK/KcbGulxKxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CEGKXyQF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BBFA606A31D;
	Tue,  8 Dec 2026 16:24:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CEGKXyQF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE40C1F0092B;
	Tue,  8 Dec 2026 16:24:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747056;
	bh=9/0xvqOWLO41b46RvLysHWaI/3uN3sJFhSSXuo1v2kk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CEGKXyQFCorONfldLXNFUCrOu3dvxlS7CPce2Oe/UyxhedBAYi0KmtHwt7lZp0HE9
	 3bHJaXJ5+Sii3bvC0VA1NCyFIN1J+Wb4o4bWO0T9CK2MH9pPh+EOUM4XCY2/OFx8S3
	 tINI7qUsP4o060oinUVxx4Xp4wk6G2/2Xm5sG7dd9c+AB8KjoDLsJaQrkzHjwqx4iN
	 w9UjvclHVrAlmGT8y+OlFvhuBxJquv3DuLJYY+dJ4mIyWtxLOJY7QPiBbpsUN3OEje
	 SNbLFfqqB9baSWbJy8kU5dA8xd2pTLEWZJVsWxzDMPJqNln7wuBHW1Nhur+nmd5I74
	 hC2VsfThEl1Dw==
Message-ID: <sashiko-outbox-257018@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 06/19] USB: Reject usbfs connect requests for
 unregistered interfaces
Reply-To: sashiko-reviews@lists.linux.dev
To: "Leon Romanovsky" <leon@kernel.org>
Cc: linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261208-usb-fixes-v1-6-61674379a6f3@nvidia.com>
References: <20261208-usb-fixes-v1-0-61674379a6f3@nvidia.com>
 <20261208-usb-fixes-v1-6-61674379a6f3@nvidia.com>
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
Date: Tue, 08 Dec 2026 16:24:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] USB: Fixes trailer cites unrelated commit ef0ff68351be
--

commit 106578087779566c9d8419f7254af884bf68b507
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
Does the first Fixes tag point to the right commit?

Commit ef0ff68351be ("driver core: Probe devices asynchronously instead of
the driver") only changed bus_add_driver(), __driver_attach(), and
struct device_private::async_driver.  None of those are on the
proc_ioctl() -> device_attach() -> __device_attach() path.

Keeping an unrelated Fixes tag can mislead stable backporting.  Alongside
654888327e9f ("driver core: Avoid binding drivers to dead devices"), the
relevant USB commits are 885e97478bf9 ("USB: repair USBDEVFS_CONNECT ioctl")
and 01fdf179f4b0 ("usb: core: skip interfaces disabled in devicetree").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-usb-fixes-=
v1-0-61674379a6f3@nvidia.com?part=3D6
