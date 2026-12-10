Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872477;
	b=bYDXp6WCPpn8xgvIev+DW9KcJZSl47Q7gaMa7FY1PJqC/zrqy6zCMuFVWQz3+BivBcJC
	 MHOVFDcfpVajKkdofT9/aKYDSHV7AQu8n1gyjYTjj91rsdPrsvrBVqF3YyD7SXk0Al+Xg
	 cnpwqkovpNMdKWpVY1GRihrBz6gsxefihEMWZO+rxR4HoyQUVQ15TXVPGGQDA8gJZr4IS
	 zLAQmBH0SSxoSn0Ab4jTg/DSX3GMbn1fuH85ZDxYY7/jZHQ7WAvg2Owa8qZKLYLgBT+Td
	 OWa3+f2PH2gx1X69APLZ6s/ePZEiQ7+rMmtJiVGE7hgyEwcyG2W64A1cBrFwpz6cv6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872477;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JJvRxyUcUMamviP6Yk0/Ke/mZT+QNSnJW2ZUv3s6ruE=;
	b=kv/thYwX5KIqyEdg4A+7BGw1QEbd7NkTZWNN03OLNBw4FeCotDImBLtl3Fd9Se+7F+OL
	 +x7hT+m2oK5BH35PJxDnYZF4RHivqG5ULEpZPa6FSQN0agiWa3nYkYSm4vksFzunuRqaa
	 554clihjwesZLWqU7WlWxRGNmF2tn9ZOpefdxw/Yy7lSDMMa1OSMvQnTT2S7VhxTfma5J
	 ni7y616tvWJ9GCq+QDDdIX6EMslwk0YK4OBuqIJqeLnGFYj7PfhONoJ/TzyrqSzP42dIj
	 sg3DlesBbKoGkmu2Z/RQWot0qWQY2uLFQUtZjZ2lz2329+D2eXe89yryxXGoUBdrtvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HP0Qp0M7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D63B606A31A;
	Thu, 10 Dec 2026 03:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HP0Qp0M7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74B4C1F0092B;
	Thu, 10 Dec 2026 03:14:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872476;
	bh=JJvRxyUcUMamviP6Yk0/Ke/mZT+QNSnJW2ZUv3s6ruE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HP0Qp0M7iBfkV9lNpcSqm50ygrBgwmyj76LmZEDsbdRssX4TyJWqpWRzTPFn64vJx
	 dDiAB+vw1E4jVSOrKeeWdMwCvmMzBgH9EdwaTThJW5Z8c31oSm8eu06CqdpH83VXLz
	 DTlFKj4njtn4ZF8hKS3LpakAUT62S8R3DsH0zJrdwGuW/j7G7Zy6m5QE93Q4KJTuLq
	 72F0U57Oma1ABuK7iutMxHSC+835Jwk0zRSIxLCQlSgIt36B7uR5FkSBkn4e/W4ZAq
	 JV3PnaAN8U2Px8Dto5f6cnLQjLR3WWZgGwV0Li32aO/vbAObQiF7Q+2H9o0pwooKPz
	 2/jzrbixYtJmQ==
Message-ID: <sashiko-outbox-260052@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] usb: misc: onboard_usb_dev: Add Xiaomi Elish
 keyboard MCU support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jianfeng Liu" <liujianfeng1994@gmail.com>, linux-input@vger.kernel.org, linux-usb@vger.kernel.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261210025628.3190701-3-liujianfeng1994@gmail.com>
References: <20261210025628.3190701-1-liujianfeng1994@gmail.com>
 <20261210025628.3190701-3-liujianfeng1994@gmail.com>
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
Date: Thu, 10 Dec 2026 03:14:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] usb: onboard_usb_dev: duplicate pinctrl binding on shared DT
  node
--

commit 37ced04d50a33b0d06cb39b0c643092ff15436f6
Author: Jianfeng Liu <liujianfeng1994@gmail.com>

usb: misc: onboard_usb_dev: Add Xiaomi Elish keyboard MCU support

This commit registers the Xiaomi Elish keyboard MCU (3206:3ffc) in
onboard_usb_dev with its vddh and dvddh supplies so they are enabled before
USB enumeration.

> diff --git a/drivers/usb/misc/onboard_usb_dev.h b/drivers/usb/misc/onboar=
d_usb_dev.h
> index ab99bf28649e0..b832f846cd62a 100644
> --- a/drivers/usb/misc/onboard_usb_dev.h
> +++ b/drivers/usb/misc/onboard_usb_dev.h

[ ... ]

> @@ -217,6 +222,7 @@ static const struct of_device_id onboard_dev_match[] =
=3D {
>  	{ .compatible =3D "usb20b1,0013", .data =3D &xmos_xvf3500_data, },
>  	{ .compatible =3D "usb2207,1808", .data =3D &rockchip_rk1808_data, },
>  	{ .compatible =3D "usb2207,180a", .data =3D &rockchip_rk1808_data, },
> +	{ .compatible =3D "usb3206,3ffc", .data =3D &xiaomi_elish_keyboard_data=
, },
>  	{ .compatible =3D "usb3431,6241", .data =3D &corechips_sl6341_data, },
>  	{ .compatible =3D "usb3431,6341", .data =3D &corechips_sl6341_data, },
>  	{ .compatible =3D "usb5986,1198", .data =3D &bison_intcamera_data, },

[Severity: High]
Can registering usb3206,3ffc here cause duplicate pinctrl binding and a
use-after-free on desc->mux_setting and desc->mux_owner when the device
unbinds?

The binding added in commit "dt-bindings: usb: describe the Xiaomi Elish
keyboard MCU" requires pinctrl-names and pinctrl-0 on the usb3206,3ffc
node.  When the root hub probes, onboard_dev_create_pdevs() creates a
platform device on that node, and later usb_alloc_dev() assigns the same
of_node to udev->dev without calling dev_set_of_node_reused().

Both devices therefore run pinctrl_bind_pins() on pinctrl-0.  On SM8250
TLMM, pin_request() allows the second claim because function_is_gpio is
true, bumping desc->mux_usecount to 2, and pinmux_enable_setting()
overwrites desc->mux_setting with udev's pinctrl_setting.

When udev unbinds first (including during onboard_dev_remove() or module
unload), pin_free() decrements desc->mux_usecount from 2 to 1 and returns
early without clearing desc->mux_setting, and pinctrl_free() frees udev's
pinctrl_setting.  desc->mux_setting is left dangling, causing a
use-after-free on later pin requests or debugfs pinmux-pins reads.

When the platform device then finishes unbinding, pinmux_disable_setting()
sees desc->mux_setting no longer matches its setting and skips pin_free(),
leaking desc->mux_usecount and the pin-controller module refcount.
dt_free_map() then frees the device name string still pointed to by
desc->mux_owner, leaving a second dangling pointer.

Marking the shared USB device with dev_set_of_node_reused() or otherwise
preventing duplicate pinctrl binding on shared onboard_usb_dev DT nodes
would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210025628.3190=
701-1-liujianfeng1994@gmail.com?part=3D2
