Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798629732;
	b=1lxXKPkVlPlIn4ycbS+nRlHs5maesBztufPpVe3kjRnrscbE8SO/BCqJcw0J6yvXQovX
	 68M7uFxDJp1XhNBdxdXhYt5Xn/8vsdv3YZRyXLt7SdRmBypqrJRNJrn7Dv4jgOmr8vHRC
	 SstKPzqTZrlYjEGrO405HkLJ7P79aCza3i3i0lbWTsMXV89uPTsahlNRJj84EO7Rtn53P
	 DzPXd6BgQXIZ4on0jBCXBexBOaLumqnGUjTqsMmJt3gcAMoWCwpqTZexXmRy04uQS774P
	 6xTzh2BZbPksscgQhEEWLIjnoSHyZ5PItPoZQuViDZa8b5Q85G/7p07xH25892yUwOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798629732;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iXSQ57A/DEL1kFHuEfpMGPVdkULiuaE+xIwcLFbtwRM=;
	b=4auweBgFJNNCouBSzAWtqOZo1Tf6UR2esOJktnbhwG5R1nA5RqykR2SBFSIzB3vXW8cR
	 YK1bRHHw+tkdEk8ipwGY8LJq3e1Z6+/UEzfdKLm4X+hXp74B3l2eccSQ3sjpBxQbDdCFT
	 eWXho1Hj1q1ZqjxCiP+YkwKWFUnoYL7YK6jeEVl9ZHUztPJ3TBi7RCN+rkq6SIY6WUroa
	 sYB7HJJn77nJtv910ITXNmUmoqLIeVgTuugNLDgPpUxeXGilyNJidk9KgIdMNFWQ9PI+j
	 00PoqjG95Ete2tnXOrQtFb0gIERs2guDJM0p2+DpB9C/BplU5LUm3eIBPau8UbL5Mjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NYpkA41y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55DD2606A31F
	for <linux-input@vger.kernel.org>; Wed, 30 Dec 2026 11:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NYpkA41y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3C861F000D9;
	Wed, 30 Dec 2026 11:22:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798629732;
	bh=iXSQ57A/DEL1kFHuEfpMGPVdkULiuaE+xIwcLFbtwRM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NYpkA41yJoP9xAwXrsifuZHCyiTTl/DwcB91LlklE951X0x9Q6H+eF0Sz9SaHNL5H
	 7wXD+NhRFDMQ0gbTAp4sOe/xGCJyx90AEIhb4uBd48gwc1ENKYM0UW0O92oylHXAzA
	 8o8c+OQz0fLcUitP5rCcgflF/cEYTy7W2cIYwmRN5HVRv2nMB8v/9792xIXdXpIak9
	 4O25TBy6ZgzxkL7XRpwu/OuC7LUclgtIgccpLwnXXICwZqGokpGZdwmXElNSSlparj
	 NN1aIQIg+zR4sM2CZoiK0J0m0ZYw0D/W2G/i5MQnztou24syggih/v4ArlGU/Nres2
	 kKutLxEGPjqgA==
Message-ID: <sashiko-outbox-292753@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] Input: xpad - support the trigger motors of Xbox One
 controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gabriel Aguiar" <gabrielaguiar96@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261230-ff-trigger-rumble-xpad-v2-1@gmail.com>
References: <20261230-ff-trigger-rumble-xpad-v2-1@gmail.com>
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
Date: Wed, 30 Dec 2026 11:22:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] input: xpad: build fails on undefined FF_TRIGGER_RUMBLE in
  xpad.c
--

commit 3dac507a37f3d8057e30ba1117cd7c105a7fb673
Author: Gabriel Aguiar <gabrielaguiar96@gmail.com>

Input: xpad - support the trigger motors of Xbox One controllers

This commit adds FF_TRIGGER_RUMBLE support for Xbox One controllers in
xpad so the left and right trigger motors can be controlled independently
from the main rumble motors.

> diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
> index 06a68f7a92707..a9a1213ce803e 100644
> --- a/drivers/input/joystick/xpad.c
> +++ b/drivers/input/joystick/xpad.c
> @@ -1561,14 +1561,27 @@ static int xpad_play_effect(struct input_dev *dev=
, void *data, struct ff_effect
>  {
>  	struct usb_xpad *xpad =3D input_get_drvdata(dev);
>  	struct xpad_output_packet *packet =3D &xpad->out_packets[XPAD_OUT_FF_ID=
X];
> -	__u16 strong;
> -	__u16 weak;
> +	__u16 strong =3D 0;
> +	__u16 weak =3D 0;
> +	__u16 left_trigger =3D 0;
> +	__u16 right_trigger =3D 0;
> +
> +	switch (effect->type) {
> +	case FF_RUMBLE:
> +		strong =3D effect->u.rumble.strong_magnitude;
> +		weak =3D effect->u.rumble.weak_magnitude;
> +		break;
> =20
> -	if (effect->type !=3D FF_RUMBLE)
> -		return 0;
> +	case FF_TRIGGER_RUMBLE:
> +		if (xpad->xtype !=3D XTYPE_XBOXONE)
> +			return 0;
> +		left_trigger =3D effect->u.trigger_rumble.left_magnitude;
> +		right_trigger =3D effect->u.trigger_rumble.right_magnitude;
> +		break;

[Severity: High]
As reported by kernel test robot on v1 [1], does this fail to build
because FF_TRIGGER_RUMBLE and struct ff_effect::u.trigger_rumble are not
defined in this tree?

include/uapi/linux/input.h does not define FF_TRIGGER_RUMBLE or a
trigger_rumble member in struct ff_effect::u, so xpad.c fails to compile
whenever CONFIG_JOYSTICK_XPAD_FF is enabled (here, later in
xpad_play_effect(), and in xpad_init_ff()).

In addition, ml_combine_effects() in drivers/input/ff-memless.c does not
handle FF_TRIGGER_RUMBLE, so even with the UAPI definitions it would log
an invalid effect type error and pass zeroed magnitudes.  The prerequisite
trigger rumble series needs to be present in the base tree first.

[1] https://lore.kernel.org/r/20261227090725.0fHoIeFd-lkp@intel.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-ff-trigger=
-rumble-xpad-v2-1@gmail.com?part=3D1
