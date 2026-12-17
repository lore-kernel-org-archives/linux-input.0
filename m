Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530087;
	b=JzxHytbcoxy71J2/tuaRLH34HEPJX7iqyoywd1TYwRnHLy+uBoirUMNi5KptrDsguwfn
	 5gNTTlewMDFbCGqEa5VsEIFAJ321piYL7ZAsXyffCZalKzeNB7a1mz30H10twP5FC+U3y
	 kf6URb2E2EN7Z286WOT2u5nJUUsW6famHPZrJDc94C1WLqjOQXVPJCWeMdxnsE1pxag2H
	 3JNR4FvomDDgoZX/EJbhT7wlul+2+M3PKRZ5IBfS7dqecBngVN5zNS/aybv/fU3V5oT3H
	 lVhK/giLJ5yCXn/IiTGy8GU54tdbKMIkvTutefHbWY/YXN9pmYv+CAjUjRa4WtXoJ0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530087;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=h7oiBjLs0d2eAaMPV6BZhmdrMx//QrthYlcliy0PLd4=;
	b=wsN8LpZEhmm6Ysl36QmP9wzc0psABJui8mQvAWvYUPzwwqAA5LV0KFMywrOWb4N0KDQk
	 HaXwZ+KjsU02cs7EeSd9li/jhqEzCm01bNDoOxdoXR74/3yU8w1YBwZBg2VV6+sjvrRxQ
	 /jajwtZupB1q95LfaTngDsLnawzsMPir+HtHily1N1OPt8j7DN+yPWv9+McDb45Y1cD5/
	 OF/S/bHEfBBdhNFTHgMlhDIXALo7f3WulO7RqV6PkrPy8ZL3KBrwcT1YC78LTIqdgmNIz
	 63JV3qLcKk6z/YHWgQptHNNrIghKEAb0EiGIhb3s08unl3PnRmvQTxZ87Jdtx454cBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zc4oUb5b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A21606A323
	for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 17:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zc4oUb5b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2618C1F000D9;
	Thu, 17 Dec 2026 17:54:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530087;
	bh=h7oiBjLs0d2eAaMPV6BZhmdrMx//QrthYlcliy0PLd4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zc4oUb5bVLKSNBHQiN0v7xY+9UHvU3L3iiWuo/qI+hxXfL22EzQFTTvRZrqhZSawE
	 ZbJgQlaMd/oG1I7b4YX4Ime3IKYv+qxfte2KPugR2BRLs33xg6c6IjoQ9YBFmNYmVP
	 WNTOfizZGsmn7LueR94hJ5bLRBV2j9hZXODffJnV6y5dcFtdMmp5yFvdNgRKgs7rq1
	 61Ylrm7LPqLapDylu2tiu3t7MWAOFuTINcVL9CpaFXPEcdzCEbT2HZ/ENH9OJPnipS
	 0H+01WTTSJM84u2+p1hayrXTrtgZ8kyCHtW/wMUr9Tppj7uC17Wm/TImKjqt6tKFtE
	 h5eA30xLMQFXA==
Message-ID: <sashiko-outbox-275837@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/5] Input: drv2667 - disable haptics work across
 suspend and resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-input@vger.kernel.org
Cc: dmitry.torokhov@gmail.com
In-Reply-To: <20261217171512.3330867-5-lee@kernel.org>
References: <20261217171512.3330867-1-lee@kernel.org>
 <20261217171512.3330867-5-lee@kernel.org>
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
Date: Thu, 17 Dec 2026 17:54:46 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] Input: drv2667 - work_disabled desyncs from regulator after
  resume error
- [Medium] Input: drv2667 - suspend rollback drops stop work and leaves
  GO latched
--

commit 149aaa6ff47b110f7c9d4aafb1c12e796dd7e8a7
Author: Lee Jones <lee@kernel.org>

Input: drv2667 - disable haptics work across suspend and resume

This patch disables haptics->work across suspend and resume using
disable_work_sync() and enable_work(), tracks the disabled state in
haptics->work_disabled, clears DRV2667_GO alongside DRV2667_STANDBY, and
reschedules pending playback on suspend rollback or resume.

> diff --git a/drivers/input/misc/drv2667.c b/drivers/input/misc/drv2667.c
> index 18cf689d7ef78..6b2ade18ac0c4 100644
> --- a/drivers/input/misc/drv2667.c
> +++ b/drivers/input/misc/drv2667.c

[ ... ]

> @@ -401,16 +406,29 @@ static int drv2667_probe(struct i2c_client *client)
>  static int drv2667_suspend(struct device *dev)
>  {
>  	struct drv2667_data *haptics =3D dev_get_drvdata(dev);
> +	bool was_disabled;
>  	int error;
> =20
>  	guard(mutex)(&haptics->input_dev->mutex);
> =20
> +	was_disabled =3D haptics->work_disabled;
> +	if (!was_disabled) {
> +		disable_work_sync(&haptics->work);
> +		haptics->work_disabled =3D true;
> +	}
> +
>  	if (input_device_enabled(haptics->input_dev)) {
>  		error =3D regmap_update_bits(haptics->regmap, DRV2667_CTRL_2,
> -					   DRV2667_STANDBY, DRV2667_STANDBY);
> +					   DRV2667_STANDBY | DRV2667_GO,
> +					   DRV2667_STANDBY);
>  		if (error) {
>  			dev_err(dev, "Failed to set standby mode\n");
> -			regulator_disable(haptics->regulator);
> +			if (!was_disabled) {
> +				haptics->work_disabled =3D false;
> +				enable_work(&haptics->work);
> +				if (READ_ONCE(haptics->magnitude))
> +					schedule_work(&haptics->work);
> +			}
>  			return error;
>  		}

[Severity: Medium]
Can this rollback drop a pending stop request and leave DRV2667_GO latched
high in hardware?

drv2667_haptics_play() runs from ff-memless under dev->event_lock without
holding input_dev->mutex.  If a timed effect stops right before
disable_work_sync() cancels haptics->work or while work is disabled,
haptics->magnitude is already 0 when this regmap_update_bits() fails.

Because the write failed, DRV2667_GO stays set and the waveform keeps
looping, yet gating schedule_work() on READ_ONCE(haptics->magnitude)
skips drv2667_worker().  Scheduling haptics->work unconditionally on this
error path would let the worker clear DRV2667_GO.

[ ... ]

> @@ -442,14 +466,21 @@ static int drv2667_resume(struct device *dev)
>  		}
> =20
>  		error =3D regmap_update_bits(haptics->regmap, DRV2667_CTRL_2,
> -					   DRV2667_STANDBY, 0);
> +					   DRV2667_STANDBY | DRV2667_GO, 0);
>  		if (error) {
>  			dev_err(dev, "Failed to unset standby mode\n");
>  			regulator_disable(haptics->regulator);
>  			return error;
>  		}
> +	}
> =20
> +	if (haptics->work_disabled) {
> +		haptics->work_disabled =3D false;
> +		enable_work(&haptics->work);
>  	}
> +	if (input_device_enabled(haptics->input_dev) &&
> +	    READ_ONCE(haptics->magnitude))
> +		schedule_work(&haptics->work);
> =20
>  	return 0;
>  }

[Severity: Medium]
Does tracking only haptics->work_disabled leave the work state out of sync
with haptics->regulator after a drv2667_resume() failure?

When drv2667_resume() fails in regulator_enable() or regmap_update_bits(),
dpm_resume() still returns the device to the active list with the
regulator off and work_disabled set.

On the next drv2667_suspend() while the input device stays enabled,
was_disabled is true, yet suspend still writes DRV2667_CTRL_2 and calls
regulator_disable() a second time.  That hits an unbalanced-disable
warning in _regulator_disable() and aborts suspend.

Also, if the input device is closed or inhibited after that failed resume,
a later resume with input_device_enabled() false skips regulator_enable()
but still clears work_disabled and re-enables haptics->work, letting
drv2667_worker() issue I2C writes while the regulator remains off.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217171512.3330=
867-1-lee@kernel.org?part=3D4
