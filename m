Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508664;
	b=U9UgFS3YPj1jShX1gAQO6qq2N1EWIhK4EQaxRe/qWh+0yGoAvufMcw/YH9OAS8KpF5I5
	 FSMHplTU/cWFcJ96D7EuxmnwVKR2BFgazPsUe22VMPSxNDrgZJNSrB6tK45xjXpCqDxkY
	 TpqtR0mT5KG3khcatFjHGUDCxxMwQA25XBCAjSieH9wihxqXY6BZLzS5UP9vTkT2+UKVa
	 JPaYT7gGCS4OmPKy4Qcl3KYPRoVBBcB3gtvRRLVA1bLT6lg7UtDc/bbTthlJrFgOgVpVE
	 ZMpdMc/CvONBJtv+axS+xp828tm0ggRASnqiZz+2Tuhc1S6eaWxKJ7qT2JD4pkts42w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508664;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q95E5p3XYufcxJbam0osHTI1SeWlcHtTs26exwVAbYM=;
	b=B7qzeU2jfQ+V/oASx+B9JdS8sjoZGfhlIC5NUrSqoWr6fH+ni16jTOtd01AWsUYMt4on
	 HorwgeTRM5P4s/goedJGbeSU2UPX69zkJBXFKEB60+HhLzj3oQxaaje9L6cs4iDsiXEHR
	 0VlWkiX1w88/I2Dbzp+8U8c+MCRwJDJpYKtSJo4JxbPdfn0oIl1Jt3v8/0fK7qe8q3RMk
	 IHX6aqg778D0yUCfXGvlPULOOJokM/17LVrPMhnMVo8X+EdXxe0+kniLFHKnSqm6Vizc5
	 EHCcjxuKrUpGbBNa2YHOekUJgdWA6JfHBCXuE40bnn+8fq1DxOo0Sn/dxSm5P/W4ZRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Md2FzMCj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EA90606A31D;
	Thu, 17 Dec 2026 11:57:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Md2FzMCj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87E701F00936;
	Thu, 17 Dec 2026 11:57:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797508663;
	bh=Q95E5p3XYufcxJbam0osHTI1SeWlcHtTs26exwVAbYM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Md2FzMCjsMI4AhNaMcCqytBtxHz8UVO5O7n3Sxjgc8WEqR6kE6oHXZ8IuiIcRsThO
	 lBlZwhu63eg3TWEGjkMmPNbAMU/vO+CnyMmrwhMJAcJezztqhuGZ44EexJGD+fOB2M
	 dJe9T082ubjmmyNF0J1uVgHym7lKyPmVwBI3lci7s3Uw3NzL1FIo8eQaOYu77BYMgs
	 OrDqwUzQuFEjltXBKSReZ4vCtf8/FiSJf5ZPTV1zV+zHhv7PdG6RHWFWBBVKkDC+2v
	 Uac9S3rcDMT50q4gWffl71UjURBMFq2BjW5ot1zdQZvlgxDMooz+4Dwq+sgOqb+ViM
	 ZTNIB0wYni4sw==
Message-ID: <sashiko-outbox-275179@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] Input: synaptics-rmi4: Support
 drm_panel_follower
Reply-To: sashiko-reviews@lists.linux.dev
To: "Konrad Dybcio" <konradybcio@kernel.org>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261217-topic-rmi4_panel_follower-v3-2-8e5d1067ebdd@oss.qualcomm.com>
References: <20261217-topic-rmi4_panel_follower-v3-0-8e5d1067ebdd@oss.qualcomm.com>
 <20261217-topic-rmi4_panel_follower-v3-2-8e5d1067ebdd@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 11:57:43 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] input: rmi4: panel follower callbacks race against bind,
  unbind, and fw update
- [Medium] input: rmi4: synchronous rmi_i2c_panel_prepared() stalls
  drm_panel_prepare()
- [Low] input: rmi4: PM callbacks inspect internal
  drm_panel_follower.panel field
- [Low] input: rmi4: cleanup mixing in rmi_i2c_panel_prepared() and
  probe duplication
- [Low] input: rmi4: rmi_i2c_panel_prepared() leaks powered state across
  lock drop
--

commit dbb5fdde6d3656106a4520f7933319c72c192ec7
Author: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Input: synaptics-rmi4: Support drm_panel_follower

This commit adds drm_panel_follower support to the RMI4 I2C transport
driver so that touchscreens on in-cell panels defer power-up and transport
registration until the DRM panel is prepared.

> diff --git a/drivers/input/rmi4/rmi_i2c.c b/drivers/input/rmi4/rmi_i2c.c
> index b0b36ddb2760d..3e4ea474d548d 100644
> --- a/drivers/input/rmi4/rmi_i2c.c
> +++ b/drivers/input/rmi4/rmi_i2c.c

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

[Severity: Low]
Can a concurrent I2C transfer slip in while rmi_i2c->powered is true if
rmi_set_page() fails?

When rmi_set_page(rmi_i2c, 0) fails during panel re-prepare, scoped_guard()
drops page_mutex while powered is still true.  Before err_power_off
re-acquires page_mutex, a concurrent caller of rmi_i2c_write_block() can
pass the powered check and issue I2C transfers as power is about to be cut.

Setting powered =3D true only after rmi_set_page() succeeds, and disabling
the regulators inside the scoped_guard() on error, avoids the gap.

> +	if (rmi_i2c->transport_registered) {
> +		error =3D rmi_driver_resume(rmi_i2c->xport.rmi_dev, false);
> +		if (error) {
> +			dev_warn(&rmi_i2c->client->dev,
> +				 "Failed to resume device: %d\n", error);
> +			rmi_driver_suspend(rmi_i2c->xport.rmi_dev, false);
> +			rmi_i2c_regulator_bulk_disable(rmi_i2c);
> +		}
> +		return error;
> +	}
> +
> +	dev_info(&rmi_i2c->client->dev,
> +		 "registering I2C-connected sensor\n");
> +
> +	error =3D rmi_register_transport_device(&rmi_i2c->xport);
> +	if (error)
> +		goto err_power_off;

[Severity: Medium]
Should the touchscreen power-up and probe in rmi_i2c_panel_prepared() be
offloaded to a workqueue?

drm_panel_prepare() invokes panel_prepared() synchronously under
panel->follower_lock before drm_panel_enable() turns on the display.
Sleeping for startup_delay (up to 1000 ms in DT) and probing the RMI4
transport (with mdelay() in rmi_initial_reset()) stalls every screen wake.

Offloading this to a workqueue and cancelling it with cancel_work_sync() in
rmi_i2c_panel_unpreparing(), as i2c-hid-core.c does, would avoid blocking
display bring-up.

[ ... ]

> +static int rmi_i2c_panel_unpreparing(struct drm_panel_follower *follower)
> +{
> +	struct rmi_i2c_xport *rmi_i2c =3D container_of(follower,
> +						    struct rmi_i2c_xport,
> +						    panel_follower);
> +	int error =3D 0;
> +
> +	if (rmi_i2c->transport_registered && rmi_i2c->powered) {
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
Can rmi_driver_suspend() and rmi_driver_resume() from the panel follower
callbacks race with sysfs bind/unbind or F34 firmware updates?

Previously rmi_i2c only called these during system sleep with userspace
frozen (runtime PM is not enabled).  Calling them during normal runtime
without device_lock(&rmi_dev->dev) allows concurrent unbind to free the
RMI4 driver data and function list while they are being traversed:

CPU0                              CPU1
rmi_i2c_panel_unpreparing()       sysfs unbind (rmi4_physical)
  rmi_driver_suspend()              device_lock(&rmi_dev->dev)
    dev_get_drvdata() !=3D NULL       rmi_driver_remove()
                                      rmi_free_function_list()
                                      devres_release_all()
    rmi_suspend_functions()
      walk data->function_list  <-- use-after-free

The same unlocked callbacks also race with rmi_driver_probe() (which sets
drvdata before initializing enabled_mutex and IRQs), rmi4_f11 unbind, and
rmi_firmware_update() (which frees and rebuilds data->function_list).

[ ... ]

> +	error =3D regulator_bulk_enable(ARRAY_SIZE(rmi_i2c->supplies),
> +				      rmi_i2c->supplies);
> +	if (error)
> +		return error;
> +	rmi_i2c->powered =3D true;
> +
> +	msleep(rmi_i2c->startup_delay);
> =20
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
> @@ -274,14 +414,10 @@ static int rmi_i2c_probe(struct i2c_client *client)
>  	error =3D rmi_register_transport_device(&rmi_i2c->xport);
>  	if (error) {
>  		dev_err(&client->dev, "failed to register sensor: %d\n", error);
> +		rmi_i2c_regulator_bulk_disable(rmi_i2c);
>  		return error;
>  	}
> -
> -	error =3D devm_add_action_or_reset(&client->dev,
> -					  rmi_i2c_unregister_transport,
> -					  rmi_i2c);
> -	if (error)
> -		return error;
> +	rmi_i2c->transport_registered =3D true;

[Severity: Low]
Can this non-panel-follower bring-up path share a helper with
rmi_i2c_panel_prepared() and drop the redundant disable calls?

Both paths repeat the same regulator enable, startup_delay, rmi_set_page(),
and rmi_register_transport_device() sequence, and the error paths here
manually call rmi_i2c_regulator_bulk_disable() even though
devm_add_action_or_reset() already registered that cleanup earlier.

Also, rmi_i2c_panel_prepared() mixes scoped_guard() with goto
err_power_off, which goes against the cleanup API convention not to mix
scope-based cleanup with goto error handling in a new function.

[ ... ]

> @@ -292,12 +428,14 @@ static int rmi_i2c_suspend(struct device *dev)
>  	struct rmi_i2c_xport *rmi_i2c =3D i2c_get_clientdata(client);
>  	int ret;
> =20
> +	if (rmi_i2c->panel_follower.panel)
> +		return 0;

[Severity: Low]
Should the four PM callbacks check a driver-owned flag instead of
rmi_i2c->panel_follower.panel?

struct drm_panel_follower.panel is an internal field managed by the DRM
panel core (and drm_panel_remove_follower() does not clear it).  Storing a
boolean from drm_is_panel_follower() in rmi_i2c_probe(), as i2c-hid-core.c
does, avoids depending on DRM panel internals.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-topic-rmi4=
_panel_follower-v3-0-8e5d1067ebdd@oss.qualcomm.com?part=3D2
