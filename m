Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798815100;
	b=s4NUrWO0zpo2i0Ns5vYS/lvngWkldCaLXLbtzf78OnHtFjehK6C2RW7oMzy2J7crQun3
	 Z5WHAX5JxycdeQfvMTuXyh+hGMlAIsQfkeZBgHqK11Ihltuv6hUDZ13ARZcW6JfpHbdu2
	 71cD+07rT1wcgDtFgGV/59uV/H7aqfBdileQWMBQO8rodt+jwGymj8OIDGUnoA+Wb2CVr
	 4llMZu4b/W6UIkP8f28ZJ54Cybw6jsW8NROp7cuBQ9jTXqbnD5Qhe11OrCj7vsv/p6Fyi
	 wy9H6imz7R4a6jqWcxsk+d4rGgwdo0TqDMOQ72KroS1EqmItF3FN3LkjCRaYNuYxJQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798815100;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mECYNggoKxXIlVNk5pqPwX8QK5Szg+VvAEtj0Q3xz2I=;
	b=fW8H+g1fy2CS/r9P+VZhD4OOzD7U+ObGogSnlDXzxnvarELyTvCRy06yj2wGsAjx0IUX
	 /9eJE81CD9T8JzmJipRSnL0lghqvnUVj+dU+h8YPkJ//y7BfGwBMj8X2hhEoDZFgRCHrr
	 X/RavmR3Ff0sypYrc9F5UGoDpDXOBKdaeX83ZL/rkaf9UehgyI5jfgd7qVxsNW36HfZn3
	 wcISuwkf8xtkPakEuEQmI55LYiWs0uZJratzmhI3YBH/o8iETMmCwJQ4Wc6VSHSue6COb
	 DDYybsgm9jrl2REXaJFn+xnEfrjnjiSUXqyCZCvc43oCDbAaQXeOzvVH6mjSYLW5LOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OsLVSZl8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E06606A31F
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 14:51:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OsLVSZl8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 229831F000C4;
	Fri,  1 Jan 2027 14:51:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798815100;
	bh=mECYNggoKxXIlVNk5pqPwX8QK5Szg+VvAEtj0Q3xz2I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OsLVSZl8WVVvrS/JYzcDsqfnYA38+0Kz15qLKrND9ndYUz1iOF+cAP1/y7gnu628F
	 cgMNz7c0S7lV9TS4RzPnJpBWJ6RwMYj0JbKENpPKiQ6e3DgViUCLA325EJy3J+mewl
	 KVVjE4l+6tmRcURC02kD0FvTJzkBa7Ll18h8/gGWZY4DTODTUnFaKdjACixc2Aq+VZ
	 0vyqaeIgmT+aadpxJRKEdzYR4a2Cb8O4iVQkA5Jc1GCpyA7QMmaMc2yRLdgWE2qzMb
	 ODcUAvQiYuAPXps/RRFQrdysrkVlmLHxwWc+FEujOv8kY0msEaEjCX7X4u8cpxkQDl
	 L0seioFetVeqg==
Message-ID: <sashiko-outbox-294796@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/5] HID: hid-sensor-hub: Refactor
 sensor_hub_raw_event() for readability
Reply-To: sashiko-reviews@lists.linux.dev
To: "Adrian Arjoca" <ardox@axos-project.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20270101141939.61434-2-ardox@axos-project.com>
References: <20270101141939.61434-1-ardox@axos-project.com>
 <20270101141939.61434-2-ardox@axos-project.com>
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
Date: Fri, 01 Jan 2027 14:51:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] HID: hid-sensor-hub: clamp() build error in
  sensor_hub_append_pending_chunk()
--

commit a2cab923b1bac1fafdf4d97e14f8f975da029c4a
Author: Adrian Arjoca <ardox@axos-project.com>

HID: hid-sensor-hub: Refactor sensor_hub_raw_event() for readability

This commit extracts pending field handling from sensor_hub_raw_event()
into helper functions and simplifies the field loop without changing
behavior.

> diff --git a/drivers/hid/hid-sensor-hub.c b/drivers/hid/hid-sensor-hub.c
> index 6470a290ebfc5..9ef69c7bea46e 100644
> --- a/drivers/hid/hid-sensor-hub.c
> +++ b/drivers/hid/hid-sensor-hub.c
> @@ -519,6 +519,54 @@ static int sensor_hub_reset_resume(struct hid_device=
 *hdev)
>  	return 0;
>  }
> =20
> +static void sensor_hub_append_pending_chunk(struct hid_sensor_hub_device=
 *hsdev,
> +					    const u8 *ptr, int sz)
> +{
> +	struct sensor_hub_pending *pending =3D &hsdev->pending;
> +	u32 avail, copy_size;
> +
> +	if (pending->index >=3D pending->max_raw_size)
> +		return;
> +
> +	avail =3D pending->max_raw_size - pending->index;
> +	copy_size =3D clamp(sz, 0U, avail);

[Severity: Medium]
Can this clamp(sz, 0U, avail) call fail the build with a signedness error?

Before this refactor, sz came from an unsigned division by 8 in the same
function, so the compiler could prove sz >=3D 0 for clamp().  Moving it
into sensor_hub_append_pending_chunk() with a signed int sz breaks the
build when not inlined (e.g., with Clang), breaking git bisect.

This is resolved later in the series by commit "HID: hid-sensor-hub:
Support Ordinal 1 fallback and filter NullState values", though each
patch should still build on its own.  Making sz an unsigned int or u32
in sensor_hub_raw_event() and the new helpers would avoid the mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101141939.6143=
4-1-ardox@axos-project.com?part=3D1
