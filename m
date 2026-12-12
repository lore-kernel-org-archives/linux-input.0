Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047626;
	b=TY9HOrUI5HhuyN9MNxPTaAJbpwMLAUQqAhWH4lBXYkN9pTmKAeov639cU6268mWW/P/g
	 Q91iGgzyQAH7FAWwA/hVAf6R9W67bhAE3CviHW/AD1fHhoqME5oVzKGhfVKsW9G3ZK0U/
	 BUrrDszjy+kJABgNfe2NgdJe/Y5E9loU7fc+A+PO80S7ibGpx3/1C72if8V1hxFR9Btjc
	 iY2Ny5OgOeZ7kUZFRWNY4CmX3A5EIcgp6O+kmsoXlPwBHmypvJIAbpNYCjRK52EfLQunn
	 eoItVXM/m8por+dpjiF3RyJ6jxBW0q4smjV25xcQtS1RDFhqmpB2kN7YBoiRfW6ZRmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047626;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZPMv9GzT0uCTBM3PEn+rFkldfvmoe5pAT24Ij5ZIo8Q=;
	b=dwLxEg1r9z1hCv8ksVEKWNa/lSM3i5cvpAXFg2M8dml7gGF7crAURvJD8eM4WlBvqe/d
	 mcu9oIT2xQh4jRlxXF5c7OW6kLVwRKhn1G8Uopj86/ukqV82FPeVJuZH7Xuk5skZJPBVP
	 bgPx/3556p1+xWlUiodHePSsmn0n8viNGY9nItJ2l5q4ZUGPEOP4qj2VX66IjOuLmippz
	 B4vh8p1E2UzfCAEz5RY+hraFnYkTEx2zjLmlQTb/THC3qD6FrM1Z3tXAMOEFzmceCKgQ6
	 W8adUx7WoBjGwwrqijLwhDt08ZtMcSq3ZOkzFwTGfuv3UPXScYCFW892zS7xWZO0+vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSfsWZmj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CAC0606A334;
	Sat, 12 Dec 2026 03:53:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSfsWZmj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE7BC1F01567;
	Sat, 12 Dec 2026 03:53:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797047626;
	bh=ZPMv9GzT0uCTBM3PEn+rFkldfvmoe5pAT24Ij5ZIo8Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bSfsWZmj8uYOYiYkuquARm1TL1eCMCUFPBltzrr8v7rnnWobrIPAK/zNxT5Bl+Xyy
	 6cf1Beyv+bEKrQyJ9sJfx61OpOFvK4CVwk4kVDANsKwvLIP27eCW+BIAvBNOu81Kzj
	 fJQls0XW8ctABVQ6tCMa0zFCLpRiXAwEe/ltrpmBCS7eJ+A+3QVherye3CoON8rrZL
	 3JKNVjvIXNMMZG+lTRRQv51DgqsrBcRsTA/l2nosRaEpXflM/Cmsf3ZcgIQrvbmAoT
	 pHxo7F3fvBBdyM0QSDimr5b/8SUhLfySYkC7hV1EHpx/QJTy9UuCOGXewWWgATi6sx
	 5/aOq1c5SCi7Q==
Message-ID: <sashiko-outbox-264961@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 3/6] drm/panel: add LG SW43103 panel driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Abdur Rofik" <rofikcoga@gmail.com>
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261212033807.32422-4-rofikcoga@gmail.com>
References: <20261212033807.32422-1-rofikcoga@gmail.com>
 <20261212033807.32422-4-rofikcoga@gmail.com>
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
Date: Sat, 12 Dec 2026 03:53:45 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/panel: sw43103_disable() error return leaves
  panel->enabled stuck true
- [Medium] drm/panel: unsynchronized backlight updates race with sw43103
  lifecycle
- [Medium] drm/panel: sw43103: unsynchronized prepared flag races
  backlight updates
- [Medium] drm/panel: lg-sw43103: drm_panel_add() called before DSC
  initialization
--

commit b073831edc9efe69ccf086eac39c86e038716d17
Author: Abdur Rofik <rofikcoga@gmail.com>

drm/panel: add LG SW43103 panel driver

This commit adds a MIPI DSI DRM panel driver for the LG SW43103 1080x2460
AMOLED panel with power and reset sequencing, DCS backlight control, and
DSC configuration.

> diff --git a/drivers/gpu/drm/panel/panel-lg-sw43103.c b/drivers/gpu/drm/p=
anel/panel-lg-sw43103.c
> new file mode 100644
> index 0000000000000..3197e292f6269
> --- /dev/null
> +++ b/drivers/gpu/drm/panel/panel-lg-sw43103.c

[ ... ]

> +static int sw43103_disable(struct drm_panel *panel)
> +{
> +	struct sw43103_panel *sw43103 =3D to_panel_info(panel);
> +	struct mipi_dsi_multi_context ctx =3D { .dsi =3D sw43103->link };
> +
> +	/* Display Off (0x28) */
> +	mipi_dsi_dcs_set_display_off_multi(&ctx);
> +	mipi_dsi_msleep(&ctx, 20);
> +
> +	/* Sleep In (0x10) */
> +	mipi_dsi_dcs_enter_sleep_mode_multi(&ctx);
> +	mipi_dsi_msleep(&ctx, 80);
> +
> +	return ctx.accum_err;
> +}

[Severity: Medium]
Can returning a negative ctx.accum_err here leave panel->enabled stuck
true?

In drm_panel_disable(), a negative return from panel->funcs->disable()
skips clearing panel->enabled, while the disable chain still calls
drm_panel_unprepare() to power off the panel.  On every subsequent enable,
drm_panel_enable() sees panel->enabled still true and returns early without
calling sw43103_enable() or backlight_enable(), leaving the display black.

Since the mipi_dsi_dcs_*_multi() helpers already log transfer failures with
dev_err(), returning 0 here avoids getting wedged on a transient DSI error.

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
> +	if (ret < 0)
> +		return ret;
> +
> +	return mipi_dsi_dcs_set_display_brightness_large(dsi, brightness);
> +}

[Severity: Medium]
Can concurrent sysfs backlight writes race with panel power-off here?

CPU0                                CPU1
brightness_store()                  drm_atomic_helper_disable()
  sw43103_backlight_update_status()
    if (!ctx->prepared) /* false */
                                      sw43103_unprepare()
                                        sw43103->prepared =3D false
                                        gpiod_set_value_cansleep(reset, 1)
                                        regulator_bulk_disable(...)
                                      msm_dsi_host_power_off()
                                        dsi_ctrl_disable(...)
                                        link_clk_disable(...)
    mipi_dsi_dcs_write(...)
      dsi_host_transfer()  <-- transfer to powered-off panel and host

ctx->prepared is accessed with no mutex shared between the backlight
callback and the DRM panel lifecycle callbacks.  On the MSM DSI host,
dsi_host_transfer() checks msm_host->power_on without dev_mutex while
msm_dsi_host_power_off() disables the controller and clocks before clearing
power_on, so a racing transfer can hit an unclocked DSI controller.

sw43103_disable() also sleeps 100 ms during Display Off and Sleep In while
ctx->prepared remains true, allowing DCS brightness writes to interleave
with sleep entry.  In addition, sw43103_program() toggles MIPI_DSI_MODE_LPM
in sw43103->link->mode_flags without locking, creating a data race with
concurrent backlight transfers reading dsi->mode_flags.

Protecting ctx->prepared, mode_flags updates, and DSI backlight transfers
with a mutex in struct sw43103_panel (gating backlight writes on the panel
being awake) avoids these races.

[ ... ]

> +	ret =3D sw43103_add(ctx);
> +	if (ret < 0)
> +		return ret;
> +
> +	/* The panel works only in DSC mode. Set DSC params. */
> +	ctx->dsc.dsc_version_major =3D 1;
> +	ctx->dsc.dsc_version_minor =3D 1;
> +
> +	/* slice_count * slice_width =3D=3D 2 * 540 =3D 1080 */
> +	ctx->dsc.pic_width =3D 1080;
> +	ctx->dsc.pic_height =3D 2460;
> +	ctx->dsc.slice_height =3D 60;
> +	ctx->dsc.slice_width =3D 540;
> +	ctx->dsc.slice_count =3D 2;
> +	ctx->dsc.slice_chunk_size =3D 540;
> +	ctx->dsc.bits_per_component =3D 8;
> +	ctx->dsc.bits_per_pixel =3D 8 << 4;
> +	ctx->dsc.block_pred_enable =3D true;
> +
> +	dsi->dsc =3D &ctx->dsc;

[Severity: Medium]
Can sw43103_program() dereference a NULL sw43103->link->dsc if the panel is
prepared right after sw43103_add()?

sw43103_add() calls drm_panel_add(&ctx->base), publishing the panel and its
embedded drm_bridge before ctx->dsc is populated and dsi->dsc is assigned.
On DSI hosts that resolve the panel bridge independently of
mipi_dsi_attach() (such as nwl-dsi or mcde_dsi), sw43103_prepare() ->
sw43103_program() can pass a NULL sw43103->link->dsc to
drm_dsc_pps_payload_pack(), causing a NULL pointer dereference.

Initializing ctx->dsc and assigning dsi->dsc =3D &ctx->dsc before calling
drm_panel_add() closes this window.

[ ... ]

> +static void sw43103_remove(struct mipi_dsi_device *dsi)
> +{
> +	struct sw43103_panel *ctx =3D mipi_dsi_get_drvdata(dsi);
> +	int ret;
> +
> +	ret =3D mipi_dsi_detach(dsi);
> +	if (ret < 0)
> +		dev_err(&dsi->dev, "failed to detach from DSI host: %d\n", ret);
> +
> +	drm_panel_remove(&ctx->base);
> +}

[Severity: Medium]
Can an in-flight backlight update dereference freed DSI host buffers during
sw43103_remove()?

CPU0                                CPU1
sw43103_remove()                    brightness_store()
  mipi_dsi_detach(dsi)                sw43103_backlight_update_status()
    ...                                 if (!ctx->prepared) /* false */
    drm_panel_disable()                 dsi_host_transfer()
      sw43103_disable() /* 100 ms */      if (!msm_host->power_on) /* ok */
    sw43103_unprepare()
      sw43103->prepared =3D false
    dsi_unbind()
      msm_dsi_tx_buf_free()
        tx_gem_obj =3D NULL
                                          mutex_lock(&msm_host->cmd_mutex)
                                          dsi_tx_buf_get_6g()
                                            msm_gem_get_vaddr(tx_gem_obj)
                                            <-- NULL pointer dereference

Because sw43103_backlight_init() uses devm_backlight_device_register(), the
backlight sysfs device remains registered until devres_release_all() runs
after sw43103_remove() returns.  During mipi_dsi_detach(),
msm_dsi_tx_buf_free() frees and clears msm_host->tx_gem_obj without holding
cmd_mutex, so a racing transfer that passed the unlocked checks crashes in
msm_gem_get_vaddr().

On DSI hosts whose detach callback does not synchronously call
drm_panel_unprepare(), ctx->prepared also stays true after
mipi_dsi_detach() and drm_panel_remove() until devres unregisters the
backlight.

Since drm_panel_disable() still uses panel->backlight during detach,
clearing ctx->prepared under a mutex shared with
sw43103_backlight_update_status() in sw43103_unprepare() and
sw43103_remove() drains in-flight transfers before detaching.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212033807.3242=
2-1-rofikcoga@gmail.com?part=3D3
