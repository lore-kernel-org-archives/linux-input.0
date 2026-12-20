Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797750755;
	b=XfsFvgza5gikf7IoOjlUG49gvBBWjGLDDxvgRW/q4fxVvOwmrFgUfhLmg/od0L+vT6uW
	 JnhDl3Mgv8fatBvZuoYTVqRQWS1CPgdhGyTIxha6WFyyMPAe9Ju/1bMBYDNkBGEYUde0e
	 4N5foaawrfJFCDv6HC5dD9ql4xqROqqWBl0vnHVk9xPJejG9jwUaKsAr52mgCotAozBWk
	 lPoeYYR7TgtbRljXBiTcCOVNnkqS3+v0h7RLIhZjE6TAG7yL+48tRgJvJiZg0cmvgejDm
	 jeD2Z9qvrJQFuIuafpZyKcZcY83OeoOf6nFBme/9Ha+JHrGN1wLwcEFyJczGPGjlLnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797750755;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X717+gl7w5SJipcs4hVgakY4Nu3SP/R4qV62YeelEr8=;
	b=LI3YO/yIdK02TknjVj6PpchTLl7MDiC6wOLlZgkNye4dmoQCmkE1oyE9pqdyqV0La8uD
	 EuFgt5tW85Z/IGp3H9lCeEfk3AMeJycdD9aafbpcLs9nNXU9rQ6lJhp57JIQXecLCaXAC
	 lcif25onsrNVMe/4G/U00vzsj4w8X1Lanr+c7c0flGH/3faLJCswMt8YFPHaodk55iLoL
	 fN1JF+cLtpjqaaVK1iChfXfttpm9VyXvuNiADPDwGF56FV1UkgkO//X6mJXB3TCYf3Mi5
	 o0v3fg+m/QyhdFXaAJn+rGlgnkqCPaFGDtAsFYMKy0p94pJJU/5o92aIHJ9Nf8gcgiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LeuCVj1H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E80CF606A31A;
	Sun, 20 Dec 2026 07:12:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LeuCVj1H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C0241F000D9;
	Sun, 20 Dec 2026 07:12:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797750754;
	bh=X717+gl7w5SJipcs4hVgakY4Nu3SP/R4qV62YeelEr8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LeuCVj1HTWHwpuoPEAXS/lgTzhB62yHnRA0DQmpzmKZhFI8Bnn346f2Cdms9RKz7m
	 aEbld9Y3KL6VA0DWUE/D7aNU1zluSP5Eh3NxMZjwX14HS/8Q218Hk2uw0hF5ogafvH
	 JU+Gza1/fCVJkI1U9hxKomW+e1QmkeTwv9oS4dnwuQOzp72Xf4ZZvNsvn7ynveK1s1
	 RKSpqX9jFQEkby7L5OLAeiXpddGqUuv/IcbnmyEPr/6uE2tB/APETvqZsvZ4kQsEs4
	 g/KPsnSs4oPaggYZxVHgLk5Cp2GgahW2vROSmGmx4lJrW43VsJxK3BlUa3uUK32tJ2
	 5cgoPlS8Ko2Yw==
Message-ID: <sashiko-outbox-280146@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v4 06/13] clocksource/drivers/timer-at550: Add SiRF
 AT550 system timer driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuugo Yoneda" <yogo.0917.sabu@gmail.com>, devicetree@vger.kernel.org
Cc: linux-input@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261220-at550-rfc-v1-v4-6-15a6f2a10d4e@gmail.com>
References: <20261220-at550-rfc-v1-v4-0-15a6f2a10d4e@gmail.com>
 <20261220-at550-rfc-v1-v4-6-15a6f2a10d4e@gmail.com>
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
Date: Sun, 20 Dec 2026 07:12:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clocksource: at550_next_event() never checks elapsed target
  for -ETIME
--

commit 106366cc82fe692d291a336af3111f9dc5b10e03
Author: Yuugo Yoneda <yogo.0917.sabu@gmail.com>

clocksource/drivers/timer-at550: Add SiRF AT550 system timer driver

This commit adds a clocksource, sched_clock, and one-shot clockevent
driver for the SiRF AT550 system timer.

> diff --git a/drivers/clocksource/timer-at550.c b/drivers/clocksource/time=
r-at550.c
> new file mode 100644
> index 0000000000000..5dcf0dec20a38
> --- /dev/null
> +++ b/drivers/clocksource/timer-at550.c
> @@ -0,0 +1,174 @@

[ ... ]

> +static int at550_next_event(unsigned long delta, struct clock_event_devi=
ce *evt)
> +{
> +	u32 target;
> +
> +	writel(0, at550_timer + AT550_ENABLE);
> +
> +	/* Update MATCH0 first, so that a match on the old value is not left pe=
nding */
> +	target =3D readl(at550_timer + AT550_COUNTER) + delta;
> +	writel(target, at550_timer + AT550_MATCH0);
> +	writel(AT550_STATUS_MATCH0, at550_timer + AT550_STATUS);
> +
> +	writel(AT550_ENABLE_MATCH0, at550_timer + AT550_ENABLE);
> +
> +	return 0;
> +}

[Severity: Medium]
Can at550_next_event() miss a comparator match when AT550_COUNTER
reaches target before programming completes?

If AT550_COUNTER advances to or past target before AT550_MATCH0 is
written, the match is missed, and if it matches right after AT550_MATCH0
is written, the following write to AT550_STATUS clears the pending
status.

Because at550_next_event() always returns 0, clockevents_program_event()
does not retry and the timer stalls until the 32-bit counter wraps.
Re-reading AT550_COUNTER after clearing AT550_STATUS_MATCH0 and
returning -ETIME when (s32)(target - now) <=3D 0 lets the clockevents core
retry.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-at550-rfc-=
v1-v4-0-15a6f2a10d4e@gmail.com?part=3D6
