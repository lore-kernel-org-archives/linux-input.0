Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797068833;
	b=aXu4Rnm01RPjGLVyq4aUJHF+BJkESYbxQOFcbioF/3Gzp/VSqUPJ6HrMrAxt/tljWRLQ
	 89E66az9cWBdKDRs1UkjS3Lj7sw4NTrqmxy99P8DnvlzDd5COmfrz1OuWynRB2oLWmc0A
	 pQugVzc77SxjI4+8QKTujwD8SjhuG0TR/kmnXv5HaX6Z+RstrVegYdZuNM8JvNMqGKE6f
	 tJqxDFqUUemI/sqydFVXEXUYFZ10ih6cT2Asf0xsufxRRacpWf6X7IhIHn4IbQBuwwnCc
	 9YHi/keqvB6sCYUdRoC34QqHnFiWTWwdgzePLkUUEiNmRYNQLHBWldtGbozVVcpD1DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797068833;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PMHL00qdxii4+pRxnpEhDi31UaELxIIRuBSTHssrrjo=;
	b=c7thIIo/qB81l+3VtrDmKVhgN9jUM9JFeqAZVD/ASPdsQqurjhhNDMugrJW1U6RUuYU2
	 qafzguLvNOfW0nIyLm5Q5+2ptlzkqougtDLyXejKQz5cMKYZt+oQOZJ0gOXX0SpEnSsif
	 mIXHfiqJDn+yvyaVbUV9GY4ccBmzZCCHoL0O2PhI9+5Am48869qpNcmwRSOhNKuhpbZoy
	 L8sDZWxY8J4uDIKCLhLa2W5Ty10KVVQj+0Xv3+Qy9k5AOhKhxr4POFplZapbJK3bWnizP
	 mx7wAC1jIvQPoEBJ3YZMSjQM5z1PYryNHmDheDfVK4e557ZJe8aRVrUFQptGS+2isYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iIblSSU3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 655C2606A31A
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 09:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iIblSSU3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EADF11F00936;
	Sat, 12 Dec 2026 09:47:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797068833;
	bh=PMHL00qdxii4+pRxnpEhDi31UaELxIIRuBSTHssrrjo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iIblSSU3+APLGA2TKAz1XdiPlDiv8INRCAhRBBJ0wClBvMSjzStVWB7aL/lgUMl7T
	 TUn98DWpcrhVm9zc7fGiXPxUCQajlnawvid6PX20EPqvEbZzthO5vW1UCAJTJZDtBX
	 vhGXaGIsGYA5L4G8C3hKesl0Ed0AbG8hWnK5GeVpJo+SnGH3dsclUvShAmDNOga6so
	 YLVwM+wDsbmlHEomBARkLqRS09OwgyzkwgcFisYwHVaLTestexqV8DviPiLpu4jwp9
	 1aKdDxvoOxS1llkut5C2gHHOiENQzGwghFICFkRIWJd+YrL/WPdw87E4tKvbmErYRf
	 uTlqT7HnP0/tA==
Message-ID: <sashiko-outbox-265316@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] Input: max8997-haptic: cancel work before releasing
 resources
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hao Jiang" <haojiang@stu.pku.edu.cn>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261212093039.2754117-1-haojiang@stu.pku.edu.cn>
References: <20261212093039.2754117-1-haojiang@stu.pku.edu.cn>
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
Date: Sat, 12 Dec 2026 09:47:12 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] Input: max8997-haptic: missing max8997_haptic_disable() in
  remove path
- [Medium] Input: max8997-haptic: driver-local fix leaves core FF
  inhibit contract broken
--

commit f496156fb7949add0aca2fcba099a2ebda93b90e
Author: Hao Jiang <haojiang@stu.pku.edu.cn>

Input: max8997-haptic: cancel work before releasing resources

This commit adds cancel_work_sync(&chip->work) in max8997_haptic_remove()
after input_unregister_device() and before releasing the regulator, PWM, and
chip memory.

> diff --git a/drivers/input/misc/max8997_haptic.c b/drivers/input/misc/max=
8997_haptic.c
> index 975c3ba023f53..009e3fe524846 100644
> --- a/drivers/input/misc/max8997_haptic.c
> +++ b/drivers/input/misc/max8997_haptic.c
> @@ -349,6 +349,7 @@ static void max8997_haptic_remove(struct platform_dev=
ice *pdev)
>  	struct max8997_haptic *chip =3D platform_get_drvdata(pdev);
> =20
>  	input_unregister_device(chip->input_dev);
> +	cancel_work_sync(&chip->work);
>  	regulator_put(chip->regulator);
> =20
>  	if (chip->mode =3D=3D MAX8997_EXTERNAL_MODE)

[Severity: Medium]
Does max8997_haptic_remove() also need max8997_haptic_disable(chip) after
cancel_work_sync(&chip->work)?

While inhibited, ml_effect_timer() can still schedule chip->work and enable
chip->regulator (and chip->pwm in MAX8997_EXTERNAL_MODE).  On unbind,
input_close_device() skips max8997_haptic_close(), so cancel_work_sync()
either waits for an in-flight enable or drops the flush-queued disable work.

Calling regulator_put() while chip->enabled is still true hits
WARN_ON(regulator->enable_count) in _regulator_put(), leaks the regulator
enable count, and leaves the motor and PWM enabled.

Calling max8997_haptic_disable(chip) right after cancel_work_sync(), matchi=
ng
max8997_haptic_close(), is a no-op on the normal close path because it chec=
ks
chip->enabled under chip->mutex.

[Severity: Medium]
Should this be fixed in the input core and ff-memless instead of working
around it only in max8997_haptic_remove()?

input_inhibit_device() clears dev->ready and calls dev->close(), which
input_close_device() relies on to skip dev->close() when inhibited.  Yet it
never stops force-feedback effects or ml->timer, and ml_effect_timer() and
erase_effect() do not check dev->inhibited or dev->ready.

Fixing only max8997_haptic_remove() leaves over 40 other
input_ff_create_memless() drivers (including devm-managed ones without a
remove callback, such as pwm-vibra and max77693-haptic) exposed to the same
use-after-free, and still lets ff-memless wake inhibited devices.

Stopping or flushing force-feedback effects in input_inhibit_device() and
gating playback callbacks on dev->ready or dev->inhibited would fix the
contract for all drivers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212093039.2754=
117-1-haojiang@stu.pku.edu.cn?part=3D1
