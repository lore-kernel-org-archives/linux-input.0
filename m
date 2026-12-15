Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797309769;
	b=jETA24R/J+09vM/y+Tx9O+cozx2vRR+yf7EqA9mdYXzOb6ubL6TonyT1T8dzNc/T92W0
	 gL1r2mbdAtMCMP3Q1bjJODP510E/WwYBxAw186C4gocNyTr0bZkpEf6bxsj+1rvFVTuVB
	 v2pLD0SHCf/6vdBNd9rAthZ8y0KXu6DKc3QsjCOJmhM2jnDzV5irj0rl5pvbX7SvoYARh
	 oE4ZiZBxBMwxybSi3H2cCxW8GLLs1o5qWClpoBCle+hLirjwlBc1hWkbL6/bhPS6BfmTf
	 HtLsvxclIRfSPppWn/vWVC3/C0nEGtNS8TiRQraNWgDx9vn7GnrP5r1H9SWcDasEn/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309769;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0cPOWFJwMmkQOox81s+JnPNm0Igf9DWqHIT2oIWJOl8=;
	b=AhlBklAD56jpqoiniq+ao9MAww4P+F/zrfaA+61momyztrgcdyw1wQxotvxMg7sEkpZe
	 nL0ntICWLxCjfATZ/4WRJeUwW0egPFLfJvwp0DFjmdfRaDESnYmtfgeFjdg0Yhyub42LD
	 FVZp9wL2eUkKjXZ/2CfC1qP1l/0IqhSzuvb2h0gKgePlwI/Y7TSBB2VB83xbTRs6CoJhU
	 TRlzZZXL7XGVXzMujqmxZ+8e3kOtVJk3s+BdOdPnK1GkLQSsEMpGNBs4xR8Jqe46fY0B5
	 ZXqNmy51ci7kp6bYkjB4eMl46Hb0UeKe/dE62SvFKLTcF3SMWwIT2kwvrgI0p05GTaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F3mp8xr9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00668606A31D;
	Tue, 15 Dec 2026 04:42:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F3mp8xr9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4630E1F00936;
	Tue, 15 Dec 2026 04:42:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797309768;
	bh=0cPOWFJwMmkQOox81s+JnPNm0Igf9DWqHIT2oIWJOl8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F3mp8xr9Y5D2MkvgmYdiLJz+T9hSkGrGA/S5zpDzWeGRysZcy5yfLTb3zrRg8++4y
	 D6ZuhpoHxPso4FfDJUjewH74K7rkfbjSw/yNNxTbvKJQ7bRw65z4HuOkFsk2XwjEGU
	 4pja3/498pbO8DTvjpN9hpbc5e3WTye4b2dDtVCvfojWTZ/RAEB3nCrdnK5xfNhbP8
	 aS7eR/0JWN/vuuEbTQU/WHNqBxXLwTYU0tfJJjIpwJofWv1iFd53ifzaH7Mj/VR4VY
	 Mo4ykjVgw6xs3pyDQxuZqIXEH+YnmYHsxqfkMTpP3TYZSSuom9J1mrENGr41SadcKz
	 kgBRWQ38+tnEg==
Message-ID: <sashiko-outbox-269992@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 3/6] drm/panel: add LG SW43103 panel driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Abdur Rofik" <rofikcoga@gmail.com>
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261215042726.73674-4-rofikcoga@gmail.com>
References: <20261215042726.73674-1-rofikcoga@gmail.com>
 <20261215042726.73674-4-rofikcoga@gmail.com>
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
Date: Tue, 15 Dec 2026 04:42:47 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/panel: sw43103_unprepare() desyncs prepared state on
  regulator error
- [Medium] drm/panel: sw43103: backlight updates race with panel
  lifecycle
- [Low] drm/panel: missing GPIOLIB Kconfig dependency for
  DRM_PANEL_LG_SW43103
- [Low] drm/panel: sw43103: active-low reset GPIO requested deasserted
  at probe
- [Low] drm/panel: sw43103: backlight update clobbers DCS 0x53 color
  mode setting
--

commit 5dea617ec20a8b8fd8f2dcf79e2e7144a944325f
Author: Abdur Rofik <rofikcoga@gmail.com>

drm/panel: add LG SW43103 panel driver

This commit adds a DRM panel driver for the LG SW43103 1080x2460 DSC
command-mode AMOLED panel, implementing power and reset sequencing, DCS
backlight control, and DSC configuration.

> diff --git a/drivers/gpu/drm/panel/Kconfig b/drivers/gpu/drm/panel/Kconfig
> index 7a520b4d60fef..4db31ca5fba7d 100644
> --- a/drivers/gpu/drm/panel/Kconfig
> +++ b/drivers/gpu/drm/panel/Kconfig
> @@ -540,6 +540,19 @@ config DRM_PANEL_LG_LG4573
>  	  Say Y here if you want to enable support for LG4573 RGB panel.
>  	  To compile this driver as a module, choose M here.
> =20
> +config DRM_PANEL_LG_SW43103
> +	tristate "LG SW43103 panel"
> +	depends on OF
> +	depends on DRM_MIPI_DSI
> +	depends on BACKLIGHT_CLASS_DEVICE
> +	select DRM_DISPLAY_DSC_HELPER
> +	select DRM_DISPLAY_HELPER

[Severity: Low]
Should DRM_PANEL_LG_SW43103 also depend on GPIOLIB, like
DRM_PANEL_LG_SW43408 below it?  sw43103_add() unconditionally requires a
reset GPIO via devm_gpiod_get(), which returns -ENOSYS when CONFIG_GPIOLIB
is disabled, so probe can never succeed in that configuration.

> diff --git a/drivers/gpu/drm/panel/panel-lg-sw43103.c b/drivers/gpu/drm/p=
anel/panel-lg-sw43103.c
> new file mode 100644
> index 0000000000000..ca395150a8c55
> --- /dev/null
> +++ b/drivers/gpu/drm/panel/panel-lg-sw43103.c

[ ... ]

> +static int sw43103_unprepare(struct drm_panel *panel)
> +{
> +	struct sw43103_panel *sw43103 =3D to_panel_info(panel);
> +
> +	sw43103->prepared =3D false;
> +
> +	gpiod_set_value_cansleep(sw43103->reset_gpio, 1);
> +	if (sw43103->enable_gpio)
> +		gpiod_set_value_cansleep(sw43103->enable_gpio, 0);
> +
> +	return regulator_bulk_disable(ARRAY_SIZE(sw43103->supplies), sw43103->s=
upplies);
> +}

[Severity: Medium]
Does sw43103_unprepare() leave panel->prepared and sw43103->prepared out
of sync if regulator_bulk_disable() fails?

When regulator_bulk_disable() returns a negative error, it re-enables any
supplies it already disabled, and drm_panel_unprepare() skips clearing
panel->prepared.  On the next enable cycle, drm_panel_prepare() then
returns early while the panel stays held in reset with sw43103->prepared
false, leaving the display blank and backlight updates ignored.  Simply
returning 0 here would instead leak regulator enable counts.

[ ... ]

> +static int sw43103_backlight_update_status(struct backlight_device *bl)
> +{
> +	struct sw43103_panel *ctx =3D bl_get_data(bl);
> +	struct mipi_dsi_device *dsi =3D ctx->link;
> +	u16 brightness =3D backlight_get_brightness(bl);
> +	u8 ctrl =3D 0x2c;
> +	int ret;
> +
> +	if (!ctx->prepared)
> +		return 0;
> +
> +	ret =3D mipi_dsi_dcs_write(dsi, MIPI_DCS_WRITE_CONTROL_DISPLAY, &ctrl, =
sizeof(ctrl));

[Severity: Low]
Does writing 0x2c to MIPI_DCS_WRITE_CONTROL_DISPLAY (0x53) here clobber
the 0x84 written to 0x53 in sw43103_init_sequence() under "Default Color
Mode (Natural)"?  drm_panel_enable() calls backlight_enable() right after
sw43103_enable(), so bit 7 is cleared on every display enable and
brightness change.

> +	if (ret < 0)
> +		return ret;
> +
> +	return mipi_dsi_dcs_set_display_brightness_large(dsi, brightness);
> +}

[Severity: Medium]
Can sw43103_backlight_update_status() race with the panel lifecycle and
issue DSI transfers while the panel or DSI host is powered off or being
detached?

ctx->prepared is checked and updated without any lock shared between
backlight sysfs writes and the DRM panel callbacks:

CPU0 (sysfs brightness write)       CPU1 (modeset disable)
sw43103_backlight_update_status()
  if (!ctx->prepared) /* false */
                                    sw43103_unprepare()
                                      sw43103->prepared =3D false
                                      gpiod_set_value...(reset_gpio, 1)
                                      regulator_bulk_disable(...)
                                    msm_dsi_host_power_off()
  mipi_dsi_dcs_write(...)           <-- transfer while panel/host off

On the targeted Qualcomm MSM DSI host, dsi_host_transfer() checks
msm_host->power_on without dev_mutex, so a racing transfer can hit a
controller whose clocks and regulators are being disabled.

There are three related races from the same lack of synchronization.
First, sw43103_disable() sleeps for 100 ms across Display Off and Sleep In
while ctx->prepared is still true, allowing concurrent backlight DCS
writes to interleave with sleep entry.  Second, sw43103_program() toggles
MIPI_DSI_MODE_LPM in sw43103->link->mode_flags while
mipi_dsi_device_transfer() reads dsi->mode_flags unlocked.  Third,
sw43103_remove() calls mipi_dsi_detach() before devres unregisters the
backlight sysfs device, which on MSM frees and nulls msm_host->tx_gem_obj
while a racing backlight transfer can still reach dsi_host_transfer() and
dereference NULL.

Protecting ctx->prepared and DSI transfers with a mutex in
struct sw43103_panel, and clearing ctx->prepared under that mutex in
sw43103_unprepare() and before mipi_dsi_detach() in sw43103_remove(),
would serialize these paths.

[ ... ]

> +	ctx->reset_gpio =3D devm_gpiod_get(dev, "reset", GPIOD_OUT_LOW);
> +	if (IS_ERR(ctx->reset_gpio)) {
> +		ret =3D PTR_ERR(ctx->reset_gpio);
> +		return dev_err_probe(dev, ret, "cannot get reset gpio\n");
> +	}
> +
> +	ctx->enable_gpio =3D devm_gpiod_get_optional(dev, "enable", GPIOD_OUT_L=
OW);

[Severity: Low]
Should reset_gpio be requested with GPIOD_OUT_HIGH instead of
GPIOD_OUT_LOW?  reset-gpios is GPIO_ACTIVE_LOW in the binding, so
GPIOD_OUT_LOW deasserts reset (driving the physical line high) while
enable_gpio is low and supplies are still off, contrary to the asserted
reset state enforced in sw43103_unprepare() and risking back-powering the
DDIC.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215042726.7367=
4-1-rofikcoga@gmail.com?part=3D3
