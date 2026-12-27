Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798356440;
	b=mPGUFQPiUgu/4J7E8DxY8JxkE7Z0uDD02SqhypkHV+yQt0xraSdMGIrscZIpMoV4e5WO
	 PGlz9F9sv6foerJ9/gz3KmHjHmxyKMj/yvI3D+jkldHH+zwRrNItafvZwSI4c72Q8JSQm
	 Y6Vzp9OvSEj5YUo/HL4Qe9/ET6pddd6MD94JwhZ8QfZyOkoK6mDXu6cljaWhJkvoVkCyq
	 hlZuEtle2QOo4cby774z8LabMZw3bqIcQKUoGVtetZLNDhXeir0Lz85VcOK1GZvxhldQ6
	 R5JUiC24EokIIzgwaJ83OQLVE6e4tsz8rm/WvDIoWHpTKQTdo5S8QH3VO+IIAbom18Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798356440;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VR0yv2Lqg9hv09c2JEHwEbZc1lzUT/A6H5B+k/IAprM=;
	b=TY6qeOcBeyrqrF2QRkB85D+DIyCje+1dINqWZcseUJb0fupC7nGhlSDnuaaW3Vae4GPL
	 0hB+IHKH1Sp7pSUBqycrpLEfl6shtH2jjByQF20u63V9UZXCAjuf7JJMyNvK+sZzA/OpD
	 e4o9k/wD6nk4rNBskHh8kNvN3dLXHaltaWJOQNpc55VcBsyQo+5Ei+kC/tJ6ip7XdSQ0T
	 xhg7p9V9vhrrGlwFll5V3fNonTLNq5a2kbGbToZiMspiTYNF3vG5vaO2Nf7RY3Hnmk3AJ
	 8rI/+X0mc5hpIqXPNyIxz8ySykqo3riLpTiZmbDaezMi2hlwRBZXD9XTemALBbNV1mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DyWD6oxS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43295606A31A;
	Sun, 27 Dec 2026 07:27:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DyWD6oxS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90E031F000D9;
	Sun, 27 Dec 2026 07:27:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798356439;
	bh=VR0yv2Lqg9hv09c2JEHwEbZc1lzUT/A6H5B+k/IAprM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DyWD6oxSmzWN/X9Bj0kGDCPpMfiyyP6VycsvNCoRR9ULzslPRUyHpP1Dy6S11pKxa
	 DDktOrFyUWGQpuXE1KVp4y22/hnV60TByQB8rO0hv4GPA4s/I+XtpvQEKPfGLriJgO
	 YvHeSuZJlv1p0Jp6IlDIPJa1vm/j9GgRWNmhGMDIJUp6QZ5KXNe5g5xBXyyHzcaBo5
	 +8+IKJNxQdpQODyu65hMhMnMUuBP20T8aGzFwANCmXrM8xBE1+rG9zO2pgjqycv5Eq
	 i9OM3ZuzBpNbYc2WZUeNtV39Rm3hE6Vqtqy2TdxwxH8nLcu89ZyWcfTGhQnH5xQ/We
	 BlajSTty7M6Mw==
Message-ID: <sashiko-outbox-289457@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 3/7] drm/panel: add LG SW43103 panel driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Abdur Rofik" <rofikcoga@gmail.com>, linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261227071544.11513-4-rofikcoga@gmail.com>
References: <20261227071544.11513-1-rofikcoga@gmail.com>
 <20261227071544.11513-4-rofikcoga@gmail.com>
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
Date: Sun, 27 Dec 2026 07:27:19 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/panel: sw43103_remove() frees backlight before
  detach/panel removal
- [Medium] drm/panel: sw43103_remove() clears prepared/enabled before
  DSI detach
- [Medium] drm/panel: sw43103_unprepare() desyncs prepared state on
  regulator error
--

commit 1300e3c9b39bf4e53a9b23c4d5b4562228d2efa8
Author: Abdur Rofik <rofikcoga@gmail.com>

drm/panel: add LG SW43103 panel driver

This commit adds a DRM MIPI-DSI panel driver for the LG SW43103 1080x2460
DSC command-mode AMOLED panel, including power and reset sequencing, DSC
configuration, and DCS backlight control.

> diff --git a/drivers/gpu/drm/panel/panel-lg-sw43103.c b/drivers/gpu/drm/p=
anel/panel-lg-sw43103.c
> new file mode 100644
> index 0000000000000..38be523d55ff9
> --- /dev/null
> +++ b/drivers/gpu/drm/panel/panel-lg-sw43103.c

[ ... ]

> +static int sw43103_unprepare(struct drm_panel *panel)
> +{
> +	struct sw43103_panel *sw43103 =3D to_panel_info(panel);
> +	int ret;
> +
> +	mutex_lock(&sw43103->lock);
> +	sw43103->enabled =3D false;
> +	sw43103->prepared =3D false;
> +
> +	gpiod_set_value_cansleep(sw43103->reset_gpio, 1);
> +	if (sw43103->enable_gpio)
> +		gpiod_set_value_cansleep(sw43103->enable_gpio, 0);
> +
> +	ret =3D regulator_bulk_disable(ARRAY_SIZE(sw43103->supplies),
> +				     sw43103->supplies);
> +	mutex_unlock(&sw43103->lock);
> +
> +	return ret;
> +}

[Severity: Medium]
Can returning an error from regulator_bulk_disable() leave panel->prepared
out of sync with sw43103->prepared?

When panel->funcs->unprepare() returns a negative error,
drm_panel_unprepare() leaves panel->prepared set to true.  Because
sw43103_unprepare() has already cleared sw43103->prepared and asserted
reset_gpio, the next drm_panel_prepare() skips sw43103_prepare() and
sw43103_enable() then fails with -ENODEV, leaving the display blank.

[ ... ]

> +static void sw43103_remove(struct mipi_dsi_device *dsi)
> +{
> +	struct sw43103_panel *ctx =3D mipi_dsi_get_drvdata(dsi);
> +	int ret;
> +
> +	mutex_lock(&ctx->lock);
> +	ctx->enabled =3D false;
> +	ctx->prepared =3D false;
> +	mutex_unlock(&ctx->lock);

[Severity: Medium]
Does clearing ctx->prepared here cause sw43103_disable() to skip the
display-off and sleep-in sequence during driver removal?

On MSM DSI, mipi_dsi_detach() synchronously shuts down the display via
dsi_dev_detach() -> component_del() -> msm_drm_kms_unregister() ->
drm_atomic_helper_shutdown().  When that calls sw43103_disable(),
ctx->prepared is already false, so display-off and sleep-in are skipped
before sw43103_unprepare() asserts reset and cuts vddi/vpnl power.

Dropping ctx->lock while the DRM device is still registered also lets a
concurrent sw43103_prepare() power the panel back on and set ctx->prepared
to true during removal.

> +	backlight_device_unregister(ctx->base.backlight);
> +	ctx->base.backlight =3D NULL;
> +
> +	ret =3D mipi_dsi_detach(dsi);
> +	if (ret < 0)
> +		dev_err(&dsi->dev, "failed to detach from DSI host: %d\n", ret);
> +
> +	drm_panel_remove(&ctx->base);
> +}

[Severity: Medium]
Can unregistering ctx->base.backlight before mipi_dsi_detach() and
drm_panel_remove() cause a use-after-free in drm_panel_enable() or
drm_panel_disable()?

Until detach and panel removal complete, concurrent modeset commits can
still call drm_panel_enable() or drm_panel_disable(), which read
panel->backlight without taking a device reference:

CPU0                                 CPU1
sw43103_remove()
  backlight_device_unregister(bd)
                                     drm_panel_enable()
                                       bd =3D panel->backlight
    device_unregister(&bd->dev)
      kfree(bd)
                                       backlight_enable(bd)
                                         backlight_update_status(bd)
                                           mutex_lock(&bd->update_lock)
                                             <-- use-after-free
  ctx->base.backlight =3D NULL

Synchronous shutdown inside mipi_dsi_detach() also sees panel->backlight
as NULL and skips backlight_disable().  Unregistering the backlight after
mipi_dsi_detach() and drm_panel_remove(), matching the error path in
sw43103_probe(), would avoid both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227071544.1151=
3-1-rofikcoga@gmail.com?part=3D3
