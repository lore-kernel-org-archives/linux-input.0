Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895116;
	b=omUapx5diUGxuJCZevdkN+rWCOOP21LvDD6p5tDK9+I9+I8MMwk7g6kolXB0dx+U3vCf
	 0qGrwrxeEQRU8QgMpDCjL+Th8Aj9qdH544uMOxOY2phQmgaJ++vEcmIZAQPWyJweIAHUm
	 ioJsTgJDpLhFgBIfPX52LAL6v/ujq8Nbn+U0pzDOk5aj/YG8jytiYDhrXH/c/DfW8GlCH
	 2WmaZOxpr2nmuy/M/P1bB7wyinNfuuZjgVpgSrm2MX1pt+0QQe+0HU96lP4PT9WzyW7mC
	 wE5hYLlljLDkziOG16ZJFPxDTLm49S1dtF7dgUgr1BWwT6EocO95IRa39P3rrgx/6OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895116;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=q0mnz7H4aYbQoVrl5Xe9LNI8Ng3mUCQD+T0FdbVH4Uo=;
	b=JlL6P2VF83JgP/MHv87YTwF3stnGyyAPI3VLB4NcfKlFE0w1KcdcS64KMPt+7UDW8bmX
	 dQeOhQYJaAi73jYAqguycpHB2+55MU7VYStx/MEH+tvrIsBFl/OKzIunoWBczH1p/tkFy
	 0270iBKH+VYxLAYYs/r5mDKKsohHPCSnHC0TiqQ6uUnG2R32BtxAT59VfoViWc4cW5JOJ
	 9EYjQGxW1vkH9qrXySGmaJrXLjt3pX0NcZRw5ROS7wxeftCS2L73vFFAO8KHtBvNQStP7
	 HojB9Cq1MOfuEWuqSN85pIgAXcSMeNjVC3OQXxmeYHIvc+5yp784HncF5fVN3Ief6kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XOP9Wy4+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D4BA606A31F
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 13:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XOP9Wy4+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB2131F000CA;
	Sat,  2 Jan 2027 13:05:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798895115;
	bh=q0mnz7H4aYbQoVrl5Xe9LNI8Ng3mUCQD+T0FdbVH4Uo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XOP9Wy4+X7lpfjrxySm2gq8URprA1QcYi2tMs4kix7efdvJRc6b+szUfMggpxXp1/
	 aoPgWSPEUuBsA1XNK9G6YnyIw9wasIM/KbAZh8aWmMLF1b9bhKcC/uvu9j2Eb8ZLw3
	 83lFwn7P1uLbpTlYdzHbYZucOAyNdceEsc8LsPbkqMvuue5RiUZtJ9pN2fP8GPXX2H
	 0bnxgr9UPr+2qkxcGIb9CmMGM35G7HlyiXf/NLBj6dwZQXiuqcmjYjZEBQgi8L5EPB
	 d9M05+/6MvndAEY9nt24dJHbA5wRXTBbwwMVvJL9moCdPZFT7eANa804FJKmRjs9W2
	 FqgrR3EOXQhxw==
Message-ID: <sashiko-outbox-295434@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: roccat: fix sleeping in atomic context in
 roccat_report_event()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wenpeng He" <zeknes@163.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20270102125544.2190142-1-zeknes@163.com>
References: <20270102125544.2190142-1-zeknes@163.com>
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
Date: Sat, 02 Jan 2027 13:05:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: roccat: missing second Fixes trailer for d802d848308b
--

commit 5602c01ccf1dce1e1b77e9801734607e4ea45ecb
Author: Wenpeng He <zeknes@163.com>

> HID: roccat: fix sleeping in atomic context in roccat_report_event()
>
> roccat_report_event() is called from USB HID URB completion handlers in
> interrupt/softirq context, yet it acquires two sleeping mutexes
> (device->readers_lock and device->cbuf_lock). This triggers
> "BUG: sleeping function called from invalid context" and lockdep
> "Invalid wait context" warnings.
>
> Replace readers_lock and cbuf_lock with a single spinlock_t cbuf_lock
> protecting both the readers list and the circular buffer. In
> roccat_open(), device->open and the sleeping hid_hw_power()/hid_hw_open()
> calls are already serialized by devices_lock, so only the readers list
> insertion and initial cbuf_end read need cbuf_lock (which also fixes the
> previously unlocked read of device->cbuf_end). In roccat_read(), copy the
> report into a temporary kernel buffer under cbuf_lock before calling
> copy_to_user() outside the spinlock. In roccat_report_event(), defer
> kfree() of the replaced report until after releasing cbuf_lock.
>
> Fixes: cacdb14b1c8d ("HID: roccat: Fix use-after-free in roccat_read()")
> Reported-by: syzbot+43e24a1b51c50bb61dbf@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D43e24a1b51c50bb61dbf
> Signed-off-by: Wenpeng He <zeknes@163.com>

[Severity: Low]
This patch fixes both sleeping mutex acquisitions in roccat_report_event(),
while the existing Fixes tag only covers device->cbuf_lock.  Commit
d802d848308b ("HID: roccat: fix use-after-free in roccat_report_event")
independently added mutex_lock(&device->readers_lock) there.  Should this
also include:

  Fixes: d802d848308b ("HID: roccat: fix use-after-free in roccat_report_ev=
ent")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102125544.2190=
142-1-zeknes@163.com?part=3D1
