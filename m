Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917697;
	b=o1hwBpIMSbmMfN+Dmlk/5knHi3oeWf2jwHvwacxL57pX+HpeGjDQM0HCAo2zZB0d2NLe
	 FfemV/9+DkWxmE/XaazvqMWMOiO/aIp+UCgUl/rwtwVbwUUyam+n5KVWSOKCV8O18mSlV
	 hpVT51OqmgaoPxtPNsRQen2IjRoL9tW62x1OotTk73iAyyKsS8ubGcyWaIagquHocju1a
	 aEemqxyVeLE5k3yP7dIIpko4dEDHL2AExIQFsguix8H50D+/Ns1SY/ZjpTBJSzymDH2sK
	 7Hb3N8eHEcA2Ph+LUgoA9bCW0DSN2I7mLKUyTovaiiAE+NUMXYk+Clas22cLsgmHeag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917697;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ah77p/Xwe0oz1RfjrItLrsiH+o1KPbNeyNWq/eYnkJI=;
	b=Dp/9CF/YqnazLJ+q4p/pTrE/SaWSxq0pxnfREN3NAxK3HGTLQAjwAc9mAClwzJbYr9vs
	 2wgY0EYkUcKLh3HbzXPAFJDVFHI+6vNOM0VnP6MODwv8C/ntErrA+1yymoisGLV3Jpq7n
	 hBv4tEc1Nwf4wEBYFoHcmySyde5CRTwJfv+PjXHHFztC3TqcLRXj9xd7l5WXb19nkPkWc
	 1IcmqkXemkRwBhXCw+ymGPmOz7tt6oG3sMIpy0TV2a6sMq7+tjza66MJvhqOD2XNv/OhR
	 ZbOzbxuVSC3WC/efKlZqzaI5pG8PPfpFTxMpoh6RI0S19tS2pOnw3yDeA3OGlW9gNQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PWZ7njWl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 523CF606A31D
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 15:48:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PWZ7njWl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 014C11F0092B;
	Thu, 10 Dec 2026 15:48:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796917697;
	bh=ah77p/Xwe0oz1RfjrItLrsiH+o1KPbNeyNWq/eYnkJI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PWZ7njWlwawPI9VQO3ed4xwIzurLhoKMB1U7FTT/GcuFxsG2KsCFNBN+obLtSWUo+
	 G9bhyV7suhOIlIhDIrNyLOGMonJGWo5ku874vNn3HGloY/sHA3BX3lApXIS6WSNhii
	 9dqpF+dMRBsJAcSCLUzjurEZlhS5H+mbmvRUDmhiiKqUdt8TrqToMmaVOaEdnkPNu7
	 CjlHq952zGeA+ts0jBU3iZk0wi21hxSM3S+G7shevRYgEaqoTuZ2iNtOygygg67kGP
	 ZNNfJFqNIp8VF9pmz5NGeHWRNENI17Puvk6ppbksHbA5q7ogQ8y1KRvZfaywKNfVUo
	 0W6E8rQYnTa5g==
Message-ID: <sashiko-outbox-261507@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/5] Input: drv2667 - disable haptics work across
 suspend and resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-input@vger.kernel.org
Cc: dmitry.torokhov@gmail.com
In-Reply-To: <20261210152859.2691009-5-lee@kernel.org>
References: <20261210152859.2691009-1-lee@kernel.org>
 <20261210152859.2691009-5-lee@kernel.org>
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
Date: Thu, 10 Dec 2026 15:48:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] Input: drv2667_suspend() drops stop work without clearing
  DRV2667_GO
--

commit 411768598f0bfd53b2c04481b63bc88ba32dca7c
Author: Lee Jones <lee@kernel.org>

Input: drv2667 - disable haptics work across suspend and resume

This commit disables haptics->work with disable_work_sync() in
drv2667_suspend() and re-enables it with enable_work() on suspend error pat=
hs
and in drv2667_resume().

> diff --git a/drivers/input/misc/drv2667.c b/drivers/input/misc/drv2667.c
> index 18cf689d7ef78..3326aeb9874e5 100644
> --- a/drivers/input/misc/drv2667.c
> +++ b/drivers/input/misc/drv2667.c
> @@ -405,12 +405,15 @@ static int drv2667_suspend(struct device *dev)
> =20
>  	guard(mutex)(&haptics->input_dev->mutex);
> =20
> +	disable_work_sync(&haptics->work);
> +
>  	if (input_device_enabled(haptics->input_dev)) {
>  		error =3D regmap_update_bits(haptics->regmap, DRV2667_CTRL_2,
>  					   DRV2667_STANDBY, DRV2667_STANDBY);
>  		if (error) {
>  			dev_err(dev, "Failed to set standby mode\n");
>  			regulator_disable(haptics->regulator);
> +			enable_work(&haptics->work);
>  			return error;
>  		}
> =20
> @@ -420,6 +423,7 @@ static int drv2667_suspend(struct device *dev)
>  			regmap_update_bits(haptics->regmap,
>  					   DRV2667_CTRL_2,
>  					   DRV2667_STANDBY, 0);
> +			enable_work(&haptics->work);
>  			return error;
>  		}
>  	}
> @@ -430,7 +434,7 @@ static int drv2667_suspend(struct device *dev)
>  static int drv2667_resume(struct device *dev)
>  {
>  	struct drv2667_data *haptics =3D dev_get_drvdata(dev);
> -	int error;
> +	int error =3D 0;
> =20
>  	guard(mutex)(&haptics->input_dev->mutex);
> =20
> @@ -438,7 +442,7 @@ static int drv2667_resume(struct device *dev)
>  		error =3D regulator_enable(haptics->regulator);
>  		if (error) {
>  			dev_err(dev, "Failed to enable regulator\n");
> -			return error;
> +			goto out;
>  		}
> =20
>  		error =3D regmap_update_bits(haptics->regmap, DRV2667_CTRL_2,
> @@ -446,12 +450,13 @@ static int drv2667_resume(struct device *dev)
>  		if (error) {
>  			dev_err(dev, "Failed to unset standby mode\n");
>  			regulator_disable(haptics->regulator);
> -			return error;
> +			goto out;
>  		}
> -
>  	}
> =20
> -	return 0;
> +out:
> +	enable_work(&haptics->work);
> +	return error;
>  }

[Severity: Medium]
Can disable_work_sync() drop a pending stop update and leave DRV2667_GO
asserted across suspend/resume or on a failed suspend?

drv2667_worker() latches continuous playback via DRV2667_GO in
DRV2667_CTRL_2 and only clears it when run with haptics->magnitude =3D=3D 0.
When a timed effect ends, ml_effect_timer() invokes drv2667_haptics_play()
once with zero magnitude and deletes its timer.

If that stop work is pending when drv2667_suspend() calls
disable_work_sync(&haptics->work), or is scheduled while disabled, it is
cancelled or silently dropped and enable_work() never replays it.

drv2667_suspend() updates only DRV2667_STANDBY without clearing DRV2667_GO,
and neither rollback nor drv2667_resume() re-syncs hardware state.  On a
failed suspend, or on resume if chip state survives, vibration can continue
indefinitely until another effect is stopped or the input device is closed.

Clearing DRV2667_GO alongside DRV2667_STANDBY in drv2667_suspend() and
re-syncing hardware state to haptics->magnitude on resume and rollback would
avoid leaving playback stuck.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210152859.2691=
009-1-lee@kernel.org?part=3D4
