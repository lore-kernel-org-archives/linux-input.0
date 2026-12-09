Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836912;
	b=ips+Wx64jqhnHpj+paqFHDAvuUf6/5aST5Yu6X36XLIs4R1HlCr+jp1rTEnjTM9U0rsn
	 ATjn1wJe1SH6zvn/f6E1Q3DYsj6gCHwZDCmTvDZmOI6WFEBk2bs00Adhb4FYbFsB+jJaM
	 8kBNXTLKa28sq0tt6ACTcdCC4lE5q/8RPecWtYaWgcwalmFxWELVHOAEaJ3jXRTAeBSIX
	 SHRMrJiILbbNJp7WR93vz9hG429A5irbffWeJVPsdND/NhSp0d5UZGHh5iTdCAzyHcHLm
	 kA+JO2rph46gSFF8vwz3rBVrJo14iDqYcqKecvcskqctrC5I9jauvurbi3sscipC61g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836912;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cokMc9KlBrJv1vgT1X2+eryftWSpsIKJsRTmKVGuvbw=;
	b=wkVvAffoJC/ZnvBIuwXdHAvr/kVH58IV6gNcMM6x5FGMNakwBRWkSLyRJLIeGk1IxPyb
	 To1ihWQRe1PzD1okz8YItLQaw+ByFaqOQcYWLML1E5t+7FTHpiN/5hbXklH/Fes1SX+ue
	 u5BTWEgtX88BPW+ZPeIqD8HNojW2ZoCfS6Lp0do01zu59OXvFFQ051opwL+P7MwAT6Wv5
	 mlsuvWTOGA4PnCKN/0YYotTt+mgzp7523AhzGGoVC1jnTBICfFFsVT7cz33zRqCWU+ls9
	 huP526aegJ/gPZeoY7QVFQXxgulzFScQBsNLACgQNvDHcvi2JzlYvLqp7xK/j6kDN/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ODNuFES4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65218606A32D;
	Wed,  9 Dec 2026 17:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ODNuFES4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B85D1F0092B;
	Wed,  9 Dec 2026 17:21:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836911;
	bh=cokMc9KlBrJv1vgT1X2+eryftWSpsIKJsRTmKVGuvbw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ODNuFES45q8wLWGkxcame2o+z6h8rN5JQ2qsSavmjjlYXRo0oW3Ed4RfjDoczvoon
	 jbJWGdcGhsGq5C5F//Pezg/QSpUXrYRJzrGs4PdDbvX4xpO2gbCdvdpF9uVZKr90zd
	 1cem0DYH0o1JHyx/19c/jqLrPV0hgGx38F187/FZGj9QoH7zeYFU26BbkrgFRwxl2o
	 FdRVeXXnfv1DsneXw2FrwRqYoUyDMkt43SI470K6IBJVBudKnfTnJJr1pkL80IDZ04
	 ImgGLZZsiGVa3GX4drP9m/GtHv7LVxD8A2vJK1f28j8nD8fl3VzIhJ0dpeWJYlkY1A
	 Rjmtru4P1+XKA==
Message-ID: <sashiko-outbox-259267@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] Input: synaptics-rmi4: Support
 drm_panel_follower
Reply-To: sashiko-reviews@lists.linux.dev
To: "Konrad Dybcio" <konradybcio@kernel.org>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261209-topic-rmi4_panel_follower-v2-2-726a9bfd2041@oss.qualcomm.com>
References: <20261209-topic-rmi4_panel_follower-v2-0-726a9bfd2041@oss.qualcomm.com>
 <20261209-topic-rmi4_panel_follower-v2-2-726a9bfd2041@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 17:21:51 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] Input: synaptics-rmi4: heap UAF of tx_buf during devres
  teardown on unbind
- [Medium] Input: synaptics-rmi4: redundant suspend in
  rmi_i2c_panel_unpreparing()
- [Medium] input: rmi4: unchecked powered state in I2C block transfers
- [Medium] input: rmi4: synchronous panel_prepared() stalls
  drm_panel_prepare()
- [Medium] Input: rmi4: rmi_i2c_probe() devm order powers off before
  transport remove
- [Low] Input: synaptics-rmi4: missing kernel-doc fields in struct
  rmi_i2c_xport
- [Low] input: rmi4: cleanup mixing in panel_prepared() and probe
  duplication
--

commit 20e4f9117475f769b891facce0013d70d74cfae9
Author: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Input: synaptics-rmi4: Support drm_panel_follower

This commit adds drm_panel_follower support to the Synaptics RMI4 I2C
transport driver so that power sequencing and transport registration can
follow the associated DRM panel.

> diff --git a/drivers/input/rmi4/rmi_i2c.c b/drivers/input/rmi4/rmi_i2c.c
> index b0b36ddb2760d..bbefd989038aa 100644
> --- a/drivers/input/rmi4/rmi_i2c.c
> +++ b/drivers/input/rmi4/rmi_i2c.c

[ ... ]

> @@ -40,6 +41,9 @@ struct rmi_i2c_xport {
> =20
>  	struct regulator_bulk_data supplies[2];
>  	u32 startup_delay;
> +	struct drm_panel_follower panel_follower;
> +	bool powered;
> +	bool transport_registered;
>  };

[Severity: Low]
struct rmi_i2c_xport has a kernel-doc comment above it, so adding
panel_follower, powered, and transport_registered without documenting them
will trigger W=3D1 and scripts/kernel-doc warnings.

[ ... ]

> +static int rmi_i2c_panel_prepared(struct drm_panel_follower *follower)
> +{
> +	struct rmi_i2c_xport *rmi_i2c =3D container_of(follower,
> +						    struct rmi_i2c_xport,
> +						    panel_follower);
> +	int error;
> +
> +	scoped_guard(mutex, &rmi_i2c->page_mutex) {
> +		error =3D regulator_bulk_enable(ARRAY_SIZE(rmi_i2c->supplies),
> +					      rmi_i2c->supplies);
> +		if (error)
> +			return error;
> +		rmi_i2c->powered =3D true;
> +
> +		msleep(rmi_i2c->startup_delay);
> +
> +		/* The page-select register is reset when the sensor loses power. */
> +		error =3D rmi_set_page(rmi_i2c, 0);
> +	}
> +	if (error)
> +		goto err_power_off;

[Severity: Medium]
Should rmi_i2c_write_block() and rmi_i2c_read_block() check rmi_i2c->powered
after taking page_mutex?

When the panel unprepares during display blanking, userspace remains active
and interfaces without suspend gating such as F54 (rmi_f54_buffer_queue() ->
rmi_f54_request_report()) can still issue RMI4 transfers while the regulato=
rs
are disabled, resulting in I2C errors or bus access to an unpowered sensor.

Also, if rmi_set_page() fails here, scoped_guard releases page_mutex with
rmi_i2c->powered still true before err_power_off runs.

[ ... ]

> +	error =3D rmi_register_transport_device(&rmi_i2c->xport);
> +	if (error)
> +		goto err_power_off;

[Severity: Medium]
Will running msleep(rmi_i2c->startup_delay) and
rmi_register_transport_device() synchronously in rmi_i2c_panel_prepared()
stall display bring-up?

drm_panel_prepare() invokes follower callbacks synchronously under
panel->follower_lock and encoder->bridge_chain_mutex before CRTC and
backlight enable.  With startup_delay up to 1000 ms, every panel wake is
delayed by the full touchscreen startup time, and initial bring-up also
waits for rmi_driver_probe() -> rmi_initial_reset() (an mdelay() of up to
220 ms) and PDT I2C scans.

Offloading the slow power-up and probe work to a workqueue, similar to
i2c_hid_core_panel_follower_resume(), would avoid blocking panel enable.

[ ... ]

> +static int rmi_i2c_panel_unpreparing(struct drm_panel_follower *follower)
> +{
> +	struct rmi_i2c_xport *rmi_i2c =3D container_of(follower,
> +						    struct rmi_i2c_xport,
> +						    panel_follower);
> +	int error =3D 0;
> +
> +	if (rmi_i2c->transport_registered) {
> +		error =3D rmi_driver_suspend(rmi_i2c->xport.rmi_dev, false);
> +		if (error)
> +			dev_warn(&rmi_i2c->client->dev,
> +				 "Failed to suspend device: %d\n", error);
> +	}
> +	rmi_i2c_regulator_bulk_disable(rmi_i2c);
> +
> +	return error;
>  }

[Severity: Medium]
Can rmi_i2c_panel_unpreparing() call rmi_driver_suspend() when the sensor
is already suspended and powered off?

drm_panel_prepare() leaves panel->prepared set to true even when a
follower's panel_prepared callback returns an error.  If a subsequent
rmi_i2c_panel_prepared() fails (for example in regulator_bulk_enable(),
rmi_set_page(), or rmi_driver_resume()), rmi_i2c->powered is left false
while rmi_i2c->transport_registered remains true.

When drm_panel_unprepare() later runs, rmi_i2c_panel_unpreparing() calls
rmi_driver_suspend() against the unpowered chip, causing I2C errors and
overwriting f01->old_nosleep with 0 in rmi_f01_suspend().  Checking
rmi_i2c->powered before suspending would prevent this.

[ ... ]

> +	error =3D devm_add_action_or_reset(&client->dev,
> +					  rmi_i2c_unregister_transport,
> +					  rmi_i2c);
> +	if (error)
> +		return error;
> +
> +	if (drm_is_panel_follower(&client->dev)) {
> +		rmi_i2c->panel_follower.funcs =3D &rmi_i2c_panel_follower_funcs;
> +
> +		if (device_can_wakeup(&client->dev)) {
> +			dev_warn(&client->dev,
> +				 "Can't wakeup if following panel\n");
> +			device_set_wakeup_capable(&client->dev, false);
> +		}
> +
> +		error =3D devm_drm_panel_add_follower(&client->dev,
> +						     &rmi_i2c->panel_follower);
> +		if (error)
> +			return error;
> +
> +		return 0;
> +	}

[Severity: High]
Can this devm registration order cause a heap use-after-free of
rmi_i2c->tx_buf during device unbind or module removal?

rmi_i2c_write_block() lazily allocates and resizes rmi_i2c->tx_buf using
devm_kzalloc(&client->dev, ...).  Because rmi_i2c_unregister_transport and
devm_drm_panel_add_follower() are now registered before tx_buf is allocated
(when the panel prepares after probe, or whenever tx_buf grows), devres
teardown frees tx_buf first in reverse order while leaving rmi_i2c->tx_buf
and rmi_i2c->tx_buf_size non-zero.

Next, drm_panel_remove_follower() calls rmi_i2c_panel_unpreparing() ->
rmi_driver_suspend() -> rmi_f01_suspend() -> rmi_write() ->
rmi_i2c_write_block(), which writes into the freed tx_buf and passes it to
i2c_master_send().  Allocating tx_buf with kmalloc()/krealloc() and freeing
it from a devm action registered before transport and panel-follower
registration would avoid this.

[Severity: Medium]
Does registering devm_drm_panel_add_follower() after
rmi_i2c_unregister_transport cut regulator power before transport teardown
runs?

On unbind while the panel is prepared, devres teardown removes the panel
follower first, invoking rmi_i2c_panel_unpreparing() ->
rmi_i2c_regulator_bulk_disable() before rmi_i2c_unregister_transport() runs
rmi_driver_remove().  Function remove handlers such as rmi_f03_remove() ->
serio_unregister_port() -> rmi_f03_pt_close() -> rmi_driver_clear_irq_bits()
then issue I2C writes to the unpowered sensor, causing bus errors and
possible disconnect timeouts.

> +	error =3D regulator_bulk_enable(ARRAY_SIZE(rmi_i2c->supplies),
> +				      rmi_i2c->supplies);
> +	if (error)
> +		return error;
> +	rmi_i2c->powered =3D true;
> +
> +	msleep(rmi_i2c->startup_delay);
> +
>  	/*
>  	 * Setting the page to zero will (a) make sure the PSR is in a
>  	 * known state, and (b) make sure we can talk to the device.
>  	 */
> +	mutex_lock(&rmi_i2c->page_mutex);
>  	error =3D rmi_set_page(rmi_i2c, 0);
> +	mutex_unlock(&rmi_i2c->page_mutex);
>  	if (error) {
>  		dev_err(&client->dev, "Failed to set page select to 0\n");
> +		rmi_i2c_regulator_bulk_disable(rmi_i2c);
>  		return error;
>  	}
> =20
> @@ -274,14 +388,10 @@ static int rmi_i2c_probe(struct i2c_client *client)
>  	error =3D rmi_register_transport_device(&rmi_i2c->xport);
>  	if (error) {
>  		dev_err(&client->dev, "failed to register sensor: %d\n", error);
> +		rmi_i2c_regulator_bulk_disable(rmi_i2c);
>  		return error;
>  	}

[Severity: Low]
Can this non-panel-follower bring-up sequence share a helper with
rmi_i2c_panel_prepared()?

The explicit rmi_i2c_regulator_bulk_disable() calls on these error paths are
also redundant because devm_add_action_or_reset() already registered
rmi_i2c_regulator_bulk_disable() earlier in rmi_i2c_probe().  In addition,
rmi_i2c_panel_prepared() mixes scoped_guard() with goto-based error
unwinding, which goes against the cleanup API convention.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-topic-rmi4=
_panel_follower-v2-0-726a9bfd2041@oss.qualcomm.com?part=3D2
