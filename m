Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083302;
	b=04wCs3Ek/SDESQp6yE/xzGRDS8bMQKFDy+Q7vayjn5E1CClu5jmLPU8QF2H4VtR9Bc5f
	 ZP332Xq3OjEjMSOKSQsvX8LQXCLhyehWSArZgFv4IL4+mbAeYPEx1CzxoqfPLgBjvPmvQ
	 gDmZ5pSmObJH0EeYJSKg5p39Kc/7Ho9eyfYAZwkkbubBjA+cxkNUu3hql3rPbO+yfyQUb
	 7V8Uw+OouFRm72qSvZf6P3Ml2x5vx2QE5xPLgdli5WwM8a4Ly4yAzGOUooFy5MaXnd70E
	 ep//sy/4fctJOUYcAQMjT19UZFjyA4h+wwm5CRksi4qXmVwYP9AVoRiayegHjl2ZsCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083302;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wV9vem0U22eYSvUL4nWwNMejY8gV7TrfirUB93WIMMw=;
	b=cOJVng0tCSfwoifsETpDK6ZO37UZdhJSDQQ2V4tAtGcKml08Yg9ywzykjf2vTED7FrWp
	 MOSCOghhUeo5c1gidiH5yXPsPXidD17nM+R8WJgbbCVzq6ZYm+axIUHuIi0axt/lJKFvB
	 BLGt2QtYN8SiLD0JwrIsf5Yv3zWarm5IUYlW2B5cVMWbN/+w2mNLMBOtwVOOSrWSff0et
	 SFGa14A8/al9iegnUs8hG5kjjlxvbmxGtX74HGV+vX3A/rziZck/cbeeIEmYPCWN3DcVz
	 FNe/NNw2WB+Rn9re7c9XXkTWGY90wrwwT2WrPwX7phmegbFOA919kZar8cRpRhLWa6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gyBD9NPF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B152606A334;
	Thu, 24 Dec 2026 03:35:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gyBD9NPF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B1781F000D9;
	Thu, 24 Dec 2026 03:35:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798083301;
	bh=wV9vem0U22eYSvUL4nWwNMejY8gV7TrfirUB93WIMMw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gyBD9NPFA+2fbBkMAjdZYftaNMeHg5dSuJSNcezbNSpoZ8JvHYi5eF00jeT5uGAf/
	 z42FgdBHOWbL+EUrKEPSpI+tu/hhNr/PkDaDFGqKPStnhlBUiD0YXPS5CQHXkDBg2L
	 0yMfr+8l9zUycJV8wauQCXjschJj9QLsJnrQPaxW8aQY5p4Z9H7rM1I8kxWAqo/vdj
	 HAQhrJU4QLprJrIcH7WMruh1QmOkO72xH0vM+62BshEw5L5GAwL9n1Z2B8lSA9rB6e
	 4Mv5mA7DtVFhSaSkQVxSqu0uiWPhj8PwbfXxi/KXdK1WMRWSFLCs4xVzH+yZdGR3j7
	 7AppHA562ojpA==
Message-ID: <sashiko-outbox-286816@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] Input: synaptics-rmi4 - keep supplies on in
 suspend if wakeup is enabled
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erik Peterson" <emcp@enser.io>
Cc: linux-input@vger.kernel.org, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261224-b4-rmi4-wakeup-v2-2-a8e05f66d2ff@enser.io>
References: <20261224-b4-rmi4-wakeup-v2-0-a8e05f66d2ff@enser.io>
 <20261224-b4-rmi4-wakeup-v2-2-a8e05f66d2ff@enser.io>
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
Date: Thu, 24 Dec 2026 03:35:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] Input: rmi4: skipping regulator control breaks hibernation
  restore
--

commit 51461b5b821272fa89525788974f32ffbd9edd0e
Author: Erik Peterson <emcp@enser.io>

Input: synaptics-rmi4 - keep supplies on in suspend if wakeup is enabled

This commit skips disabling the vdd and vio regulators in
rmi_i2c_suspend() and skips re-enabling them and waiting startup_delay
in rmi_i2c_resume() when device_may_wakeup(dev) is true.

> diff --git a/drivers/input/rmi4/rmi_i2c.c b/drivers/input/rmi4/rmi_i2c.c
> index b0b36ddb2760d..b522f2fd73d90 100644
> --- a/drivers/input/rmi4/rmi_i2c.c
> +++ b/drivers/input/rmi4/rmi_i2c.c
> @@ -296,8 +296,9 @@ static int rmi_i2c_suspend(struct device *dev)
>  	if (ret)
>  		dev_warn(dev, "Failed to resume device: %d\n", ret);
> =20
> -	regulator_bulk_disable(ARRAY_SIZE(rmi_i2c->supplies),
> -			       rmi_i2c->supplies);
> +	if (!device_may_wakeup(dev))
> +		regulator_bulk_disable(ARRAY_SIZE(rmi_i2c->supplies),
> +				       rmi_i2c->supplies);
> =20
>  	return ret;
>  }
> @@ -308,12 +309,14 @@ static int rmi_i2c_resume(struct device *dev)
>  	struct rmi_i2c_xport *rmi_i2c =3D i2c_get_clientdata(client);
>  	int ret;
> =20
> -	ret =3D regulator_bulk_enable(ARRAY_SIZE(rmi_i2c->supplies),
> -				    rmi_i2c->supplies);
> -	if (ret)
> -		return ret;
> +	if (!device_may_wakeup(dev)) {
> +		ret =3D regulator_bulk_enable(ARRAY_SIZE(rmi_i2c->supplies),
> +					    rmi_i2c->supplies);
> +		if (ret)
> +			return ret;
> =20
> -	msleep(rmi_i2c->startup_delay);
> +		msleep(rmi_i2c->startup_delay);
> +	}
> =20
>  	ret =3D rmi_driver_resume(rmi_i2c->xport.rmi_dev, true);
>  	if (ret)

[Severity: Medium]
Can skipping regulator control break hibernation restore when wakeup is
enabled?

rmi_i2c_pm uses SYSTEM_SLEEP_PM_OPS(rmi_i2c_suspend, rmi_i2c_resume), so
these callbacks also run for .freeze, .poweroff, and .restore.  With
device_may_wakeup(dev) set, .freeze skips regulator_bulk_disable() and
snapshots the hibernation image with vdd and vio still marked enabled.

After power-off and boot to restore the image, regulator_pm_ops has no
.restore callback to turn the rails back on if the boot kernel did not
enable them (such as a GPIO fixed regulator when rmi_i2c is not loaded
in initramfs).

rmi_i2c_resume() then skips regulator_bulk_enable() and
msleep(rmi_i2c->startup_delay) before calling rmi_driver_resume().  I2C
transfers then fail against an unpowered controller, leaving the
touchscreen non-functional until module reload or reboot.

Defining separate hibernation callbacks that still disable and re-enable
the supplies would avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-b4-rmi4-wa=
keup-v2-0-a8e05f66d2ff@enser.io?part=3D2
