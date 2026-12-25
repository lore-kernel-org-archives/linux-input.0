Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798230581;
	b=GVkzRUix8f7J0MyFru3lXF0OVN33eLy1yHcFs0GhppD5b4A8xHl65sjaDsOFmNXvXFf9
	 usLYoknCv2oe1TpRj8E6KQQP45kT3Pqs19f2+jI6VTvlNFA/mUZ5WvdN2iJ/xmnFwf/O7
	 NRyQn9pNpH6gWCwQyol0V+iD2Vz7MyWwt9EpWvjMuVShIUVowlS3I+AObgaL3y6Am/CjK
	 OCWbUeK3jX7c0aS14jMU/IJJZ8zZDUuH8QhO7nZzJb4pvGs3JtcjEx7aIPiki7neRrhUC
	 iCyJpNb8u0+i4N1Z57fsIh6I23IHIMPSKwGnLhDg0Wx1ioUKaNrKAgaX7Vc7idFlvFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798230581;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dokWumzHBX1rZiCorOobhDKW/WBhSHzS6BPIK8nDQLE=;
	b=wNwYnSQpoawAUnZtxfgSqegRpigxInjd/wBY1Jzg1U+RGiTG6ZubL4A4X/8dyjFPQ4DU
	 2XUOJQEknIDRzV1nvmHo7uVnAS2B+aMf8QJPic8VPOQN6FuMEwtuTJEQ9MXXQ9EMzdRs4
	 T8ROdslXNv+5E/BZvO2n0HkF1XUS+A7fSO9gaz3lBVXnDpwVxqBw2UKRd/WzCeVeLoAsd
	 myYFXWYhKlH2Drey+yxhKPg/llUlarBcOIgw6/ATOa5HOv+mBV0he4L3c2G1+vgPEwz+Z
	 816anNyshslJ1540fwOOBlwSi24MURYI5X7pxAOEkam1pe3gGgc+9tiKSzjM+kKEahg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PqamhCV+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC7DE606A31A
	for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 20:29:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PqamhCV+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5478F1F000DA;
	Fri, 25 Dec 2026 20:29:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798230580;
	bh=dokWumzHBX1rZiCorOobhDKW/WBhSHzS6BPIK8nDQLE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PqamhCV+n98FNHPGfkrxReTZ2XH990L7gWRWV0PYRFn00xd1QKuwygMJbzeEfe5up
	 JRG9vsG9G7ILDl+D21eVDE6JA5bqLXImPb2DILm3NdgeCaHZKC8ppqmRR2jMNJIcAt
	 cwR0sm0rIDwM643pJX29dIb02rHnhddU9+eIQyy9ncwMmTYph2YNsnyHWGpwB9Qy7w
	 dM9sAqAnYAhv3rXMJDMLqoU3lZstDpfp8vFz+VF31vAbuadkwOhDEEvTGgbmVChD0t
	 95HYQb+ex+5teqff68/NTAnrWZ0sJFJpvC2RRzS1fezKBZek4sloqtQLsQlG8Qx4iK
	 C1EYgwcRedAZw==
Message-ID: <sashiko-outbox-288435@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: pulsar: treat power read timeout as unavailable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arthur Iarley Nascimento do Carmo" <arthuriarleydev@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261225200032.337072-1-arthuriarleydev@gmail.com>
References: <20261225200032.337072-1-arthuriarleydev@gmail.com>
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
Date: Fri, 25 Dec 2026 20:29:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: pulsar: missing Fixes trailer for read_power() timeout bug
  fix
--

commit 64b65951c5fbab9d3fbba6baaef0fdac74397643
Author: Arthur Iarley Nascimento do Carmo <arthuriarleydev@gmail.com>

> HID: pulsar: treat power read timeout as unavailable
>
> When querying battery properties over a wireless dongle (observed on a
> Compx VXE NordicMouse 1K Dongle, 3554:f58a), exec_cmd() for CMD_POWER
> can time out (-ETIMEDOUT) if the mouse enters sleep or misses a packet
> after CMD_STATUS succeeds.
>
> Currently, read_power() jumps to unlock without updating last_status,
> available, or refresh. As a result, every subsequent power_supply
> property read from userspace (such as UPower reading present, online,
> status, and capacity) re-triggers another 100 ms blocking timeout and
> floods dmesg with both hid_err() and power_supply core errors.
>
> Handle -ETIMEDOUT in read_power() the same way as an unavailable status:
> mark the battery unavailable, update last_status to engage the existing
> MAX_UNAVAIL_AGE_NS backoff, clear refresh, log at debug level, and
> return 0.
>
> Signed-off-by: Arthur Iarley Nascimento do Carmo <arthuriarleydev@gmail.c=
om>

[Severity: Low]
This looks like a bug fix for read_power() timeout handling.  Should this
include:

  Fixes: e55cf379e822 ("HID: pulsar: add driver for Pulsar gaming mice")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225200032.3370=
72-1-arthuriarleydev@gmail.com?part=3D1
