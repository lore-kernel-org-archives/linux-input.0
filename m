Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917332;
	b=sFwinYgTk7ENFtJui1QoKI8Olqfr8/7qhrFzmyZfuPADEuqgcInCI8cLqdL5Qs3q/HHW
	 uHN4TafFa+DLdJH2fQeRae5n+zpyuFpM8nZ8HoBIQpMMTQTECtSn+UlGJ16uh3y7iX+AB
	 lX/ResyF0qWGImIkINdpb3TAMjmUJK2rooNNt1NrTg5XJlUjisyZUYP/99fNC9UsbXSgz
	 Im4b3qV0MHpDq8abgRpz3xBb5l/WsPLcTfxmC7goq3v2MU5eX/i2WmaEGu3XGH/klPUaH
	 7pf2cFGfvq+qs7tnHhi0HYdW7l6rQfLxYFAQUGQUHzR6FGKjXaHhRIdfbeiZiEwtBuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917332;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NEMgh8oEFV4Nfxu6FeeC/4lG67E/YSGgWIQIS9Hqu/c=;
	b=iC4IG06BxAufrmULDju0P+JMjRQZbzQALBI4ytduniMNrasZOGILRrTUFv0zEWdet0G2
	 KpNq8h6f5QKSV2U7HpoYu9OMonbPkBj+Tlmt/eTa3zhrYGHibKxukobm0SoRy0LXiquF/
	 14nOe6hMyPqmFYDTue5Nz5fglO27xv3ooDIVIwJRVGfKf+WFiPr3DKNbfLfRxds1AZmbA
	 /ZBUjGKZHu7m2eAbUxPQEmg6R4H72LCccu+N2h/4s+ChL9pO3w5N7ZqMzAmrUQUEBPMTu
	 4mp4nGlndyEqLPHC7RWihx1nBRGMEvZ/RwoUcdczPo54ww9TAL2N7HXz2kJdqNFWRAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Gk/MnbBw";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFCC5606A329
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 15:42:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gk/MnbBw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B092A1F00A04;
	Thu, 10 Dec 2026 15:42:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796917331;
	bh=NEMgh8oEFV4Nfxu6FeeC/4lG67E/YSGgWIQIS9Hqu/c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Gk/MnbBw3KWNZZpk87ug8lc7vT6RZkRg1PcA8puRuT/p7qbAbzsr9p1PZ6iZ+neqx
	 N80uF45dbZYR/MGdf86cz2+9++PLODaFHly40y+m/F62zR1J8jMKfaQyN32ZJTdRBM
	 1Tun3ho94hNSjej9yIqWlM9PDbTetFR5vrJK0IZfC+JT6Q5JSb50XfxvFcwNX8vzXg
	 cQBcIx4gLobSSpYk9peUAC8F5NS9qpemq/ryraMh03N4Z1Itn/aaioVaJkuvUlOHK4
	 /YIya2QKWcrszEpkj6gjq/oJWMNGvmvyQL5uQ0t5Tgibc7YTylYO/sNlf4BKvo/JJV
	 B9uYPLjGVrtbQ==
Message-ID: <sashiko-outbox-261487@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/5] Input: aw86927 - use devm_work_autocancel() for
 haptics play work
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-input@vger.kernel.org
Cc: dmitry.torokhov@gmail.com
In-Reply-To: <20261210152859.2691009-3-lee@kernel.org>
References: <20261210152859.2691009-1-lee@kernel.org>
 <20261210152859.2691009-3-lee@kernel.org>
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
Date: Thu, 10 Dec 2026 15:42:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] Input: aw86927 - devm_work_autocancel() can leave motor
  vibrating on unbind
--

commit 190b92e4e585ea96c407d737d6bd2637a6db5ca7
Author: Lee Jones <lee@kernel.org>

Input: aw86927 - use devm_work_autocancel() for haptics play work

This commit replaces INIT_WORK() for haptics->play_work in aw86927_probe()
with devm_work_autocancel() so devres cancels the work item on unbind even
when aw86927_close() is skipped.

> diff --git a/drivers/input/misc/aw86927.c b/drivers/input/misc/aw86927.c
> index e1b811e183ea2..332f9757426b7 100644
> --- a/drivers/input/misc/aw86927.c
> +++ b/drivers/input/misc/aw86927.c

[ ... ]

> @@ -827,7 +828,10 @@ static int aw86927_probe(struct i2c_client *client)
>  	if (err)
>  		return dev_err_probe(haptics->dev, err, "Failed to request threaded ir=
q\n");
> =20
> -	INIT_WORK(&haptics->play_work, aw86927_haptics_play_work);
> +	err =3D devm_work_autocancel(haptics->dev, &haptics->play_work,
> +				   aw86927_haptics_play_work);
> +	if (err)
> +		return err;
> =20
>  	haptics->input_dev->name =3D "aw86927-haptics";
>  	haptics->input_dev->close =3D aw86927_close;

[Severity: Medium]
Can devm_work_autocancel() leave the haptic motor vibrating indefinitely
after unbind?

While the input device is inhibited, ml_effect_timer() does not check
dev->inhibited and can still invoke aw86927_haptics_play(), scheduling
play_work so aw86927_play_sine() starts infinite loop playback.

On unbind, evdev_cleanup() -> input_ff_flush() queues a level-0 play_work
to stop the motor, then input_close_device() skips aw86927_close() because
dev->inhibited is set.  devm_work_drop() then calls cancel_work_sync() on
play_work, dropping the pending stop work without calling aw86927_stop().

Since the driver has no remove callback or devm action to halt playback,
the motor keeps vibrating after unbind.  A custom devm action that calls
cancel_work_sync(&haptics->play_work) followed by aw86927_stop(haptics)
would prevent both the use-after-free and runaway playback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210152859.2691=
009-1-lee@kernel.org?part=3D2
