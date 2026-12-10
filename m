Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899381;
	b=Hklu/dGnaFfjMwKmvd0jRM6erR0QTY1fkeNjbAUR3o5WLQMBDDZYqdE9i4XcSOhVdyXn
	 nrFqqPrbhgSbD9mx+SyVsj34jF3MITLkmNGn2q5SV9asqOW59JyakRRoAi1GtKoN4Vumf
	 UskLif1lyuFdybFC6ahqXtnV+STtP6yTMh+BlCnedJ9IHpJVWk5mTldeFe6aLdnPf3T80
	 YrqlEoXlCdfrzVRP80PiAo8f0Y1+SyQYFSj7yqURn3eG+h6YVK9vpm3ejn2wpe5Llfih2
	 qQ5XXZwSd5LH6mJhY4AY3yYjqHDWHehob3AuHYC/vfe08mBELF+uH7zMUAaQn4zeErQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899381;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WVOCGN6sfuXiLE7qM2BHxT0c2mFjvW7KUJ/EYGSHqI0=;
	b=E0E/WIg9ccShhuxfubwTtC0fatUH7TeDD7NmAqMFKm1E0tVh+fpVPM4exFa1SKpYGCZL
	 otrfr53lnecroFuXlamcoC3FhaC+PrX8j0hpHfVXmNxZJiN075G+CWW4/4WIlRXGDUoYL
	 E21TD5aMMt8UV6jxDXK0LWJPm8I1f7drum6j8NXzgykAQv/AzuDUMiafSd6TIIdQYkiv1
	 GMVGoWD2mSpUHERncUeyXgQIahuSbllmqtkzKERMp/SsYywRIhf7Kj4eghmglI22ByeNc
	 4TlgeHrCyMUujRWtoPPu7PT8lQmqiWxT77oLsSzw4fc/YirOSqefxK5Oj75POOBqTGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AXfw84+9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CD49606A325;
	Thu, 10 Dec 2026 10:43:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AXfw84+9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE6A41F00936;
	Thu, 10 Dec 2026 10:43:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796899381;
	bh=WVOCGN6sfuXiLE7qM2BHxT0c2mFjvW7KUJ/EYGSHqI0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AXfw84+990cBhiU9o1+cIQtq3A/SOF80lcHV63pFotf8HhvJhm2GwhmMwp4yLLW36
	 xtAMQRYoi14BBIfCjDZ2NKuvpUtqo8+GjiPzkixp9UeM8wxScok8Tl2gCv385D676p
	 jxMbC2dKvjkMGOe4brlhq0LGxEXYvOsRrIWvh2RwQiVDXUOKQFvJKgpYb3nXZ7BiHW
	 moHcYh4LezDtuIk6NaAydtZAFZsCDXrKFxCe7aurgqiS6IUD4fxwUcj843CzgHY+/A
	 MrTxh5Mbb5K9TwbTUAnap2GXnaK3XKbX5UnhzzKnAOZCagWD2L08Ww5oBiESVYKiT2
	 UrFQvqD9zmx0A==
Message-ID: <sashiko-outbox-260834@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/6] leds: multicolor: Adopt guard() for mutex
Reply-To: sashiko-reviews@lists.linux.dev
To: "Adrian Ambrozewicz" <aambrozewicz@nvidia.com>
Cc: linux-input@vger.kernel.org, linux-leds@vger.kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org
In-Reply-To: <20261210-leds-unregister-v2-3-aambrozewicz@nvidia.com>
References: <20261210-leds-unregister-v2-0-aambrozewicz@nvidia.com>
 <20261210-leds-unregister-v2-3-aambrozewicz@nvidia.com>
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
Date: Thu, 10 Dec 2026 10:43:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] leds: multicolor: Cc stable on guard() cleanup breaks pre-6.5
  LTS backports
--

commit d756470bbb2b929459144f85b4991eac6570ca5e
Author: Rong Zhang <i@rong.moe>

> leds: multicolor: Adopt guard() for mutex
>
> Using guard() makes the code more readable and robust, as well as making
> future changes easier, so adopt it.
>
> Signed-off-by: Rong Zhang <i@rong.moe>
> Cc: stable@vger.kernel.org # needed by "leds: multicolor: Refuse multi_in=
tensity writes while sysfs is disabled"
> Signed-off-by: Adrian Ambrozewicz <aambrozewicz@nvidia.com>

[Severity: Low]
Will tagging this guard(mutex) conversion for stable without a version
constraint break pre-6.5 stable backports?

include/linux/cleanup.h and guard(mutex) were added in v6.5 by commit
54da6a092431 ("locking: Introduce __cleanup() based infrastructure"),
while drivers/leds/led-class-multicolor.c dates back to v5.9 in commit
55d5d3b46b08 ("leds: multicolor: Introduce a multicolor class definition").

Backporting this commit (and commit "leds: multicolor: Refuse
multi_intensity writes while sysfs is disabled" on top of it) to active
pre-6.5 stable trees such as 6.1.y will fail to build, and a pure cleanup
does not match Documentation/process/stable-kernel-rules.rst.

Ordering the bugfix before this cleanup using the existing err_out path
would let it backport cleanly without tagging a refactoring for stable;
otherwise, the stable tag needs a v6.5+ version constraint.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-leds-unreg=
ister-v2-0-aambrozewicz@nvidia.com?part=3D3
