Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798347589;
	b=RcPbZTE2goMKuDCYvZDT012kdgGVhwQTbrbG8jhC+pGud6GMofpFHfCeyfB0bcCwdiEQ
	 JTNDnqld2afbiTwjHNumZMcCeElujyK3aAFPVFB8TNyL253kr8BlWe/PQYTx4HtwK0ihc
	 fPofZ2Hd/ECim2BwrHlT1PZPT+9say6IxBqTC2ixcowHlCWOz9vtZgnP4JiUPXHzOzJSq
	 T+GeUyuAGV1zNz8xo+AMvfK9MlDaBavfGal39cUMj2H2KSDnwMxD6pXtvOB2oWEEz6Xyj
	 1Fr39cB0JdRhM//nMMAL24iE160ZWP6UGNh+YvTMnuaiscWL7Z3hUg5cVkC0wxeFkNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798347589;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=s+3cVHGz+XlbFkajbtawNAAaDGezdxBzhi/7GXZb8xE=;
	b=KoUXBH7kZevemi4ihzR0eorv+mKywQWYugi6vGiDXJhlLVnYuvWvdbkvXdc/cJnqMcgh
	 hJCA1jj8SdqNrYr2xGIRTjMpNzFbzCdD8Evugz56oze8jDhvLGUnokbUJRIm0rGYTe1mI
	 640OSvjml4B/4pcW22x5eCOIBq/gnz5A5fSz444tldpVtVsCixbW4QzWJeOtZt6jSi0Uc
	 yO6vxYucyzw/GCj2LDlhyAF8asTo0FRDeELcBtXTTt/QmB522+sMDY1N9Fvp5ks5qp9VF
	 I+zL+euocq/4XxAoJhUj8vCg3M4zh0YgOaVDnheStZZ8FGQ7ZM9yBKzR2+2f7QIx81w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jWZCgyHX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89302606A31A;
	Sun, 27 Dec 2026 04:59:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jWZCgyHX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B1561F000DA;
	Sun, 27 Dec 2026 04:59:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798347589;
	bh=s+3cVHGz+XlbFkajbtawNAAaDGezdxBzhi/7GXZb8xE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jWZCgyHXLOXje5UJ3wpMDZy7+UTVd6Z6W0WWCYU6YKSJ7pS6eygGcBJoNIxR73r59
	 js36e1E6eBDPcgdGTkWnGqhOQ10df45I6A+yk9Qw9g8DMI5KbPKKW8ZZOMNtavpC6L
	 aS5gLe6v0JIV7zy13Dm+rKPzXHrExHyOKyU2hZjJjKVkMmlTCB6fuJr+TaHBaIxLYs
	 l8Ixgpm3MToEazSEhy4LYg4HY6qu0gHcjyL/9OsJRY8f+YGdznvfP8Et0CL1+6VHH6
	 VLNNDkOniOLDsu5giN1hZOjzfjQBlu2Ki8jTSiZSjPbkCezJnWWDnKgGFF6+w4CdhK
	 31GsgdzkHe6Rw==
Message-ID: <sashiko-outbox-289412@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 3/7] drm/panel: add LG SW43103 panel driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Abdur Rofik" <rofikcoga@gmail.com>, linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261227044623.20952-4-rofikcoga@gmail.com>
References: <20261227044623.20952-1-rofikcoga@gmail.com>
 <20261227044623.20952-4-rofikcoga@gmail.com>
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
Date: Sun, 27 Dec 2026 04:59:48 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/panel: sw43103_enable()/disable() lack ctx->lock and
  enabled gating
- [Medium] drm/panel: sw43103_remove() detaches DSI before backlight
  teardown
- [Medium] drm/panel: sw43103_enable() runs on powered-off panel after
  prepare error
- [Medium] drm/panel: sw43103_unprepare() regulator retry risks
  unbalanced disable/leak
- [Low] drm/panel: sw43103_add() comment contradicts active-low reset
  polarity
--

commit 6b233ad264068412c65d685a4e5b270f1b01d27f
Author: Abdur Rofik <rofikcoga@gmail.com>

drm/panel: add LG SW43103 panel driver

This commit adds a DRM panel driver for the 1080x2460 LG SW43103 DSC
command-mode AMOLED panel, including power and reset sequencing, DCS
backlight control, and Kconfig/Makefile/MAINTAINERS entries.

> diff --git a/drivers/gpu/drm/panel/panel-lg-sw43103.c b/drivers/gpu/drm/p=
anel/panel-lg-sw43103.c
> new file mode 100644
> index 0000000000000..7a2a580a4a6f2
> --- /dev/null
> +++ b/drivers/gpu/drm/panel/panel-lg-sw43103.c

[ ... ]

> +static int sw43103_enable(struct drm_panel *panel)
> +{
> +	struct sw43103_panel *sw43103 =3D to_panel_info(panel);
> +	struct mipi_dsi_multi_context ctx =3D { .dsi =3D sw43103->link };
> +
> +	/* Display On */
> +	mipi_dsi_dcs_set_display_on_multi(&ctx);
> +	mipi_dsi_msleep(&ctx, 20);
> +
> +	return ctx.accum_err;
> +}

[Severity: Medium]
Can sw43103_enable() run against a powered-off panel when sw43103_prepare()
fails?

drm_panel_prepare() returns void, so panel_bridge_atomic_enable() still
calls drm_panel_enable() even when prepare failed.  drm_panel_enable() does
not check panel->prepared, and sw43103_enable() does not check
sw43103->prepared either.

Because a standard DSI write does not require a panel ACK,
sw43103_enable() sends DISPLAY_ON to the powered-off panel in reset and
returns 0.  drm_panel_enable() then sets panel->enabled to true while
panel->prepared is false and notifies panel followers against an unpowered
panel.  Checking sw43103->prepared under sw43103->lock and returning an
error when unprepared keeps panel->enabled consistent with panel->prepared.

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
> +	/*
> +	 * drm_panel_disable() leaves panel->enabled set when disable() fails,
> +	 * which makes every later drm_panel_enable() a no-op. The multi
> +	 * helpers already log transfer errors, so never fail here.
> +	 */
> +	return 0;
> +}

[Severity: Medium]
Can sysfs brightness writes still interleave with sw43103_enable() and
sw43103_disable()?

The commit message states that sw43103->lock prevents sw43103_disable()
from interleaving with a brightness update, but neither sw43103_enable()
nor sw43103_disable() acquires sw43103->lock, and
sw43103_backlight_update_status() only gates on ctx->prepared (which stays
true until sw43103_unprepare()):

CPU0                              CPU1
drm_panel_disable()
  backlight_disable()
  sw43103_disable()
    set_display_off_multi()
    msleep(20)
                                  brightness_store()
                                    sw43103_backlight_update_status()
                                      mutex_lock(&ctx->lock)
                                      /* ctx->prepared is still true */
                                      set_display_brightness_large()
                                        <-- interleaves with disable
    enter_sleep_mode_multi()
    msleep(80)

A brightness write can also land during the 20 ms delay in
sw43103_enable() or after Sleep In before sw43103_unprepare().  Holding
sw43103->lock across sw43103_enable() and sw43103_disable() and gating
backlight updates on an enabled flag cleared before DISPLAY_OFF closes
this window.

[ ... ]

> +	ret =3D regulator_bulk_disable(ARRAY_SIZE(sw43103->supplies),
> +				     sw43103->supplies);
> +	/*
> +	 * regulator_bulk_disable() re-enables whatever it already turned off
> +	 * when it fails, and drm_panel_unprepare() keeps panel->prepared set
> +	 * on error, which would make every later drm_panel_prepare() a no-op
> +	 * while the panel is held in reset. Retry once so the regulators do
> +	 * not stay enabled behind our back, but never fail the unprepare.
> +	 */
> +	if (ret)
> +		regulator_bulk_disable(ARRAY_SIZE(sw43103->supplies),
> +				       sw43103->supplies);
> +
> +	mutex_unlock(&sw43103->lock);
> +
> +	return 0;
> +}

[Severity: Medium]
Can retrying regulator_bulk_disable() here trigger an unbalanced disable
warning or leak a regulator enable count?

sw43103_add() sets non-zero init_load_uA on both supplies, so
_regulator_handle_consumer_disable() decrements regulator->enable_count to
0 before calling drms_uA_update().  If drms_uA_update() fails on vpnl
(the last entry in supplies[]), regulator_bulk_disable() does not roll
vpnl back, so the retry calls regulator_disable() with enable_count =3D=3D =
0,
hitting the unbalanced disables WARN in _regulator_disable() and aborting
before disabling vddi.

Conversely, if both regulator_bulk_disable() calls fail and roll back to
enabled, returning 0 clears panel->prepared so the next sw43103_prepare()
increments enable_count to 2, leaking an enable reference and triggering
WARN_ON(regulator->enable_count) in _regulator_put() on removal.

[ ... ]

> +	/*
> +	 * reset-gpios is GPIO_ACTIVE_LOW, so request it deasserted (physical
> +	 * line high) to keep the panel held in reset until prepare().
> +	 */
> +	ctx->reset_gpio =3D devm_gpiod_get(dev, "reset", GPIOD_OUT_HIGH);

[Severity: Low]
This comment contradicts the active-low reset polarity: for
GPIO_ACTIVE_LOW, GPIOD_OUT_HIGH requests the line asserted (logical 1,
physical line low) to hold the panel in reset, not deasserted (physical
line high).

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
Can sysfs brightness writes race with mipi_dsi_detach(), and can
ctx->base.backlight become a dangling pointer after sw43103_remove()?

sw43103_backlight_init() registers ctx->base.backlight with
devm_backlight_device_register(), so backlight_device_unregister() does
not run until devres_release_all() after sw43103_remove() returns.
Because sw43103_remove() does not clear ctx->prepared under ctx->lock
before calling mipi_dsi_detach(), a sysfs write can hit a detaching or
detached DSI link (contradicting the commit message):

CPU0                              CPU1
sw43103_remove()
  mipi_dsi_detach(dsi)
    dsi->attached =3D false
    ops->detach(...)
                                  brightness_store()
                                    sw43103_backlight_update_status()
                                      mutex_lock(&ctx->lock)
                                      /* ctx->prepared is still true */
                                      set_display_brightness_large()
                                        <-- transfer on detaching DSI link

In addition, when devres_release_all() frees the backlight_device,
ctx->base.backlight is never cleared to NULL.  Because ctx is refcounted
via devm_drm_panel_alloc(), any surviving DRM consumer calling
drm_panel_disable() or drm_panel_enable() after removal hits a
use-after-free on panel->backlight.

Clearing ctx->prepared under ctx->lock (unlocking before
mipi_dsi_detach() so a synchronous sw43103_unprepare() cannot deadlock),
unregistering the backlight, and clearing ctx->base.backlight before
teardown avoids both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227044623.2095=
2-1-rofikcoga@gmail.com?part=3D3
