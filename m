Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746472;
	b=qRcXga/MBhl25S6kXILOftl6O1cgvtpQfZzFZkc9d5Jufo82ZnTKs09kIzRLcMdMeZwv
	 fPcyLjsQVgXhMGN9Dsi6gM6E4Sq+X2dHpdwZCUgkIrrM393Es90MH0r2pF74kXY32am9b
	 5YCOumEUXDscQs/25+qPt92dxFLuzm+W63Pu3nLxg9PMGWKT5eATg3wGdtz/5cIVEz+pb
	 O7Ku+UMqpw2gKUXRDBm0QCeKGZodtRewWkxi3/HHACKmg/gOr0LJ9AUcd+Ash44R/6amG
	 RGpyVIqE0roiZxjqeHIk5+rFoIKmeHk1EjlZfLJ2CFM3Lwc+0iA0r1h98ac8Tjo9XVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746472;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=06X4hg5Pkcro1gTT0tzv56JvGtkZ77oKi6q8etd5Ie8=;
	b=t0bMCSRCpj4YcWW0omcTZcn7ldd/zfLiZ9JRorJxpjxG4YBBYIZJmIjG/gowopHxJzK0
	 7/qhiBAEYQRA39RIWvGCBeekDWG3DAyveVGNjEBhbRhkDtku7ylxLBvXAfn8FM92Ri95y
	 ixhRBovs4UgpiDIcz1Q77iWkgT/LNpCryymABLvhg/NacJic6wq5TU4b5zkojfnzOBg4L
	 /8akN7rU2hCJm8oMANKMOjrEJxB2yMun9Q6sDz4tA2A4G31az7Nf8Xl/14V+/e6tdOqSn
	 ZaNuUMYtBNQtShScGklgwX+d3MwlX/HDRwv0UeTIZ2lnhHYa5fm5caFzMv/o63AFWNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G5mvEu5s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11CB7606A33F;
	Tue,  8 Dec 2026 16:14:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G5mvEu5s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8ACEE1F00936;
	Tue,  8 Dec 2026 16:14:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796746471;
	bh=06X4hg5Pkcro1gTT0tzv56JvGtkZ77oKi6q8etd5Ie8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G5mvEu5sFHAOOZpXR2EEDl7Z2q/k7CsiyFzDdD1iJ84+7Gdh7fdv8KJUocSUMj0/R
	 sBoeTF7Sa7tke8wpSji+rNvcrcRTkVhSKx/IXXofhczJeKwad6UFf9ffVQyI7aSEqR
	 kK4pPIDJpyZReX/EU0nxIVflvjkekMaKWlZ789gvFxHC9UNJU1WrwVNqUwvYTXvp6j
	 A5e0ekbTm9t7q8ii7dwQOSEPQuYbXDbSl9dHtp3f2+3Xty/1MymoivffDH+qg8ngzj
	 pIGEuD7XJQMQwH2LpsrpDtb8oOuPwk6w+tSG9mElSIEHJZJfk1A7jfmUNLYCQPvSlA
	 BHBpaUViR3ouw==
Message-ID: <sashiko-outbox-256997@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 04/19] USB: serial: Register USB drivers with their
 owning module
Reply-To: sashiko-reviews@lists.linux.dev
To: "Leon Romanovsky" <leon@kernel.org>
Cc: linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261208-usb-fixes-v1-4-61674379a6f3@nvidia.com>
References: <20261208-usb-fixes-v1-0-61674379a6f3@nvidia.com>
 <20261208-usb-fixes-v1-4-61674379a6f3@nvidia.com>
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
Date: Tue, 08 Dec 2026 16:14:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] USB: serial: Fixes trailer cites 68e24113457e instead of
  765e0ba62613
--

commit c8d9ce14814ee32316f56a495a7d83aa93b7f08f
Author: Leon Romanovsky <leon@kernel.org>

> USB: serial: Register USB drivers with their owning module
>
> The USB-serial core allocates each USB driver on behalf of its serial
> module, which deregisters and frees it during module exit. Registering
> through usb_register() instead identifies the USB-serial core as its
> owner, so a module reference does not retain the driver's allocation.
>
> Pass the serial module's owner and KBUILD_MODNAME to usb_register_driver(=
).
> Keep the module name separate from the USB driver name so built-in drivers
> also link to the correct module.
>
> Fixes: 68e24113457e ("USB: serial: rework usb_serial_register/deregister_=
drivers()")
> Signed-off-by: Leon Romanovsky <leonro@nvidia.com>

[Severity: Low]
Should the Fixes tag cite 765e0ba62613 ("usb-serial: new API for driver
registration") instead?

Commit 68e24113457e ("USB: serial: rework
usb_serial_register/deregister_drivers()") only switched udriver to a
dynamic allocation.  Calling usb_register(udriver) from usb-serial.c,
which sets the owner and mod_name to usbserial, was introduced earlier.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-usb-fixes-=
v1-0-61674379a6f3@nvidia.com?part=3D4
