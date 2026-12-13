Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797172070;
	b=w3HTQD+g6UWxAtHVDcmixoSjAa59npO0u9mQui7fcdFbmFMCAFBft4KuRBV2jEOxoKVu
	 tPzsKa7pqk/eVGAqV3q/UyCN/7GOBwMcod7n7DPJBpz25c25/rFt60wC36WGF12tAyjDB
	 RkoUonZ6qjQLvWmRRCB8sMpks10XIK/pfPAHiw3iKpwVfyk9Te4poBom/IIk40WRlX/BU
	 A8tURLejI1W/7uGmcKekErK50QX5fFbkcBMYFBGhQloVGcUxiAKXbdm1BHgy/D0hI+8VL
	 RZx6I4S4E0g6pJC55jCrnBw5WIc+GILW8jBaaOF1Acq1OnINicMaac0UB5n6Kg5hjIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797172070;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4NrvHLCBXWhWDTZBqZ9Jr6XTLo+Zf9yCWak1RIM/gEw=;
	b=KfoNJ3rzyF0G3nfxwfAm+B1+bsjCYNAs29q+02OWH27yupLOZAgaISV0IPcUWUYZ8MEA
	 BhtcIGYzQ6g6lo1KQSCxPBR38Y5xuVNfdsdHQDzBy4WI5QZR4a/TBf6w1ftVYCQaLPnwP
	 x000NM0v2JhA+r0jiyicb+q/6QKCG7Asl1Nje2BiDvmcpkz85X5tU63H8qpbPveKpkIAS
	 hAuqT/rSqRjBnymJRmpso1zFPENowDXjd2KOFPslyTTIazt3HqeC/BOXcutqBRjXUc+8R
	 Cv3qhTtBBdFTzXEUausquVrhShl1hJeE4f3EuRwcxlPXJEpCvGEqwLAOib2NjVz2l5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8iCZBC1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3145E606A31D
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 14:27:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8iCZBC1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1DEC1F00936;
	Sun, 13 Dec 2026 14:27:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797172070;
	bh=4NrvHLCBXWhWDTZBqZ9Jr6XTLo+Zf9yCWak1RIM/gEw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d8iCZBC1UvINWiinkb4V8XAUClrhl5pB69eRSr8SpVr4b3aTjtwtquFKX/B0IWII9
	 TnVKxSleFPSQ++wErJ2ovUcDWcrhJ/F2n8Q5oUtHSHH8WRkqigu3hEOs8z4AXtr+0p
	 ftmtxacbTTl5vnuBlGOGlxz5by01XpFI9ucu9dQbQmi4P2wwybsotvlSyWBk4jQt5l
	 +7+U4JWmMMLhAhiZzCzRDMlvlf3YEDqNV0slPLq+5DU4ke9Kkw781BIg7sBKqS/WQr
	 Hu1vK1Q/QfuT5jDjmDafcg17zeUT8PesvaT34Mu2K2W7O4g+gMNjwZZ/GCP1OyfNZq
	 hvxqct+c/qZfA==
Message-ID: <sashiko-outbox-266865@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] Input: max8997-haptic: cancel work before releasing
 resources
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hao Jiang" <haojiang@stu.pku.edu.cn>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261213141840.3543679-1-haojiang@stu.pku.edu.cn>
References: <20261212093039.2754117-1-haojiang@stu.pku.edu.cn>
 <20261213141840.3543679-1-haojiang@stu.pku.edu.cn>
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
Date: Sun, 13 Dec 2026 14:27:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] Input: max8997-haptic: driver-local fix leaves FF inhibit
  contract broken
--

commit 62c26df0e3b2d683e1283e087db3ae25e6c557dc
Author: Hao Jiang <haojiang@stu.pku.edu.cn>

Input: max8997-haptic: cancel work before releasing resources

This commit cancels chip->work and calls max8997_haptic_disable() in
max8997_haptic_remove() after unregistering the input device and before
releasing the regulator, pwm, and chip memory.

> diff --git a/drivers/input/misc/max8997_haptic.c b/drivers/input/misc/max=
8997_haptic.c
> index 975c3ba023f53..8d81c4789779b 100644
> --- a/drivers/input/misc/max8997_haptic.c
> +++ b/drivers/input/misc/max8997_haptic.c
> @@ -349,6 +349,8 @@ static void max8997_haptic_remove(struct platform_dev=
ice *pdev)
>  	struct max8997_haptic *chip =3D platform_get_drvdata(pdev);
>
>  	input_unregister_device(chip->input_dev);
> +	cancel_work_sync(&chip->work);
> +	max8997_haptic_disable(chip);

[Severity: Medium]
Should this be fixed in the input core and ff-memless instead of adding
teardown workarounds in max8997_haptic_remove()?

input_inhibit_device() clears dev->ready, calls dev->close(dev), and sets
dev->inhibited without stopping or flushing active force-feedback effects.
Neither ff-memless (ml_effect_timer()) nor ff-core (erase_effect()) checks
dev->inhibited or dev->ready before invoking play_effect().

Even with this patch, ml_effect_timer() can still call
max8997_haptic_play_effect() while the device is inhibited and re-enable
the motor and regulator after max8997_haptic_close() has already run.

This also leaves over 40 other input_ff_create_memless() drivers exposed to
the same inhibited-unbind use-after-free, including devm-managed drivers
like pwm-vibra.c that have no .remove() callback and rely entirely on
dev->close() during devm_input_device_unregister().

Stopping and flushing force-feedback effects in input_inhibit_device(), and
gating force-feedback callbacks on dev->inhibited or dev->ready, would fix
both inhibited re-activation here and the unbind race across all ff-memless
drivers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213141840.3543=
679-1-haojiang@stu.pku.edu.cn?part=3D1
