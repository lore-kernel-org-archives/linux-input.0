Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798736910;
	b=YpjCaOpc5vCE5jWfzvMFRcRVnnOzL3pTXOiiSSXdcd+Wn5moW7Wt9pi8YCG8CIOpK0/9
	 8nxrZEaHClW4Uh9CybnO6NLYZcswdUUeFZ8qXO97qt9UeF5O1NFS/LKUXKGLb8+DWsqW9
	 2g4Rgih1ZoQUtYE870UtJUTG0JOjAVRs2/xyS8Nj4UyGBGb+gb0OUAWhFo3EdTczsRvPl
	 1NGZmfy2J9C9xRZg3F3RbXkg82jPuYzr43hejKU6Vrc6Fj5raWuxV/K0leCKXbK9O11aH
	 czWNS7DYqGIH8L1UDb6zhCV3xXuATWMUWAyBnvI9FBvzFWGCUW8qiujQsunm3/twhng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798736910;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Bnsg07vZTOi03iheBdf2sM1czkYI7FLMzCOwzcrFpv0=;
	b=fqEWxXBSDym+ar18tJUf5OhGBFUEtpw/yN79YGNbah0mVM8eQ/7oOLZURAO0Erdq4fxY
	 J0x4pyHCDX9FjhtC47I3mGvRRTZc/sLvX4/XDgh9mDpJNfStKmywQrmcyM5I0yj1IuQ7B
	 h9E2877FWRPqQjObDlcOSQPB+gBunpmEUuGyfIehZXgbusu3HjxfVsZk2mqHE3dYLJ0G6
	 tZHIobf1IKlqoAPFyh0NgR5rXYnHfHW/wlCokj8vBNHhCxrPBj7Wnvten8ZZWzj2z7h2T
	 XijWWSEhjmuLXVl4IvUNOWIyKg2NhmbCiCboMlYi6TyBMWG5agLB9YZII7E7jTBDdAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cGA5RJez;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58973606A31F
	for <linux-input@vger.kernel.org>; Thu, 31 Dec 2026 17:08:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cGA5RJez
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C67D01F000C4;
	Thu, 31 Dec 2026 17:08:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798736909;
	bh=Bnsg07vZTOi03iheBdf2sM1czkYI7FLMzCOwzcrFpv0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cGA5RJezIL0Y94dYCrySGI/t+kCUHDK2aIUbHqJgEacy1Vlc6vMlS54LIDHDDXOBo
	 HhzBKk8h8+pC3VoD9sZRqs5hxs8gldIRnRaqktmawVifDmWmKawvFLaDt9UIuRVsjt
	 jNeXxovl+JCUNFIAmfKUIXQ4m9lzw1DB3DU6eqZ8AkwUAVt6wj6Yj/o4tedCHUPOw5
	 dFLgVrC7geKoJ75eZNmUyZ9Yif3IzXVlVXK2oaqvKKxCpspPYg72ngRj8xUc3WFTJ1
	 gmcvaT1/Efnx7ku5Y4nbD3xNWpWB36CMIIbpxjpT157iUGy7mnqNBam2GlOKAWjO8G
	 zI2SHqP9sM9Fw==
Message-ID: <sashiko-outbox-294107@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] Input: xpad - add support for SCUF Valor Wired
 Controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julien Barbot" <julien.barbot@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261231170206.3133-1-julien.barbot@gmail.com>
References: <20261231170206.3133-1-julien.barbot@gmail.com>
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
Date: Thu, 31 Dec 2026 17:08:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] Input: xpad: missing USB_QUIRK_RESET_RESUME breaks
  suspend/resume
--

commit 11a8a1fec1141f044523052233689854fe165de2
Author: Julien Barbot <julien.barbot@gmail.com>

Input: xpad - add support for SCUF Valor Wired Controller

This commit adds the SCUF Valor Wired Controller (0x1b1c:0x3a35) with
MAP_SHARE_BUTTON to xpad_device[] and adds Corsair's vendor ID (0x1b1c)
to xpad_table[] for Xbox One devices.

> diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
> index 06a68f7a92707..c945530ad93cc 100644
> --- a/drivers/input/joystick/xpad.c
> +++ b/drivers/input/joystick/xpad.c
> @@ -313,6 +313,7 @@ static const struct xpad_device {
>  	{ 0x1a86, 0xe310, "Legion Go S", 0, XTYPE_XBOX360 },
>  	{ 0x1b1c, 0x2b1f, "Corsair Novablade Pro (Wired)", 0, XTYPE_XBOX360 },
>  	{ 0x1b1c, 0x2b2b, "Corsair Novablade Pro (2.4 GHz Receiver)", 0, XTYPE_=
XBOX360 },
> +	{ 0x1b1c, 0x3a35, "SCUF Valor Wired Controller", MAP_SHARE_BUTTON, XTYP=
E_XBOXONE },

[Severity: Medium]
Should 0x1b1c:0x3a35 also get USB_QUIRK_RESET_RESUME so it recovers across
suspend/resume?

xpad_probe() only sets USB_QUIRK_RESET_RESUME for XTYPE_XBOX360W, so normal
resume calls xpad_resume() without resetting the USB device and leaves this
controller unresponsive until replugged or manually reset.

Adding USB_QUIRK_RESET_RESUME for 0x1b1c:0x3a35 in drivers/usb/core/quirks.c
makes usb_resume_device() perform a port reset on resume, and since
xpad_driver omits .reset_resume, usb_resume_interface() will cleanly unbind
and re-probe xpad.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231170206.3133=
-1-julien.barbot@gmail.com?part=3D1
