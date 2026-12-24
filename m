Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798074472;
	b=XS8QSNANQ0ugoTqHU1E1k/A1uv+pnU3Egqu/UjUdN3av1oOd7vLymyMbgPl1AUjfUwdI
	 8t/rxHKmQUlzuTie/2GfGU8ggBzIQWXHGgcRFOlpHCbdDa9ftBjslrRWVnZCKfgKvVgvF
	 +vI7WFrgvmSCIfesKvEnGKJ+VeCpCuhLNASwLFNElTdh8vO1KDLlUnD5zn0yyDhfTj157
	 iZ/quGKAwyDt+6psmu8xflfsQ0pRRnJdepWAZhgay84znMAxnV9WaJ3TjnPx+J/+/hz3Q
	 O8+Ucedvx9lvkiAGjC9Z8RRuVIl+N3PIqRXZtOdKLY6CmHptlwjbznX1HVEOk9NlB4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074472;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=w+cf4ZBxLyxsWHxnIWEHVOVfAOMQQi8Z0BFx+AXSE9w=;
	b=RCsd0zs1IZ5DG9SBzYD+2Fc6jQGEezDelM33EJ1W/D7R1TvPmcr3M0l/EjRXR9rDQmI1
	 h0bVwLqQssoj7sg74vxb+HvmmUUvWnZg09eiysrtz7RmDJyEEmdqw2KScyAR3xcsY/uGn
	 O5MSjomwUkihlhfJm2KDU+QWjSB7bRahsJFQSEXav+XOnZCS+O4M2q1ooXmUCHaI+6o1s
	 YKwQQLnoWp/hy9H+hrLXs5h0vxQD0I4G3qX+5WITZUx/gwmTIF2xPBOUkAapJ5/Odk5Mm
	 ugnQnrKHRVacI5MxKiEy/CnvBRI17/zVgsdVNDXU2AUyxVgjYH9uEYtaqol5/QE+/vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FuNwJOBp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 579D0606A31A
	for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 01:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FuNwJOBp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 188A71F000D9;
	Thu, 24 Dec 2026 01:07:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798074472;
	bh=w+cf4ZBxLyxsWHxnIWEHVOVfAOMQQi8Z0BFx+AXSE9w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FuNwJOBpq0RQExiVFmDK7V704T3WgEHff2ZruwG5NKDZtXJqnlmp8Skhw6UVmJWB4
	 0SbAf3xBPpVcRe+01M3oK2de7m6NX9liJzx3669rG+bsHKJ09HridSg37SA9GX5tc5
	 Gj7zDBUrju5vuf+OURY/xMwQtloN8hQ8jdmEfRGprUYZfND6XEgTxYGW9z3XLyct/9
	 mrFiY2tZ9VSLBMpaYbCtHvs8MkTypEudnXGT251KEdxbtZHhpQnnHqt1WnACY/dnw9
	 aDXH91UFnH2vdii04/j9k2fnVUwHy4mK/ecH8muEygWZ6a3J4DP62rVl1hmJjZPmpH
	 2fLnRrNu5EOfA==
Message-ID: <sashiko-outbox-286683@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] HID: hp: Register the battery once its level is
 known
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brian Mak" <brian@bmak.me>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261224005825.1716517-3-brian@bmak.me>
References: <20261224005825.1716517-1-brian@bmak.me>
 <20261224005825.1716517-3-brian@bmak.me>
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
Date: Thu, 24 Dec 2026 01:07:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: hp: missing Fixes trailer for commit 7a7618c8427e
--

commit a2a7574ed27db2df7572831456e972c983152611
Author: Brian Mak <brian@bmak.me>

> HID: hp: Register the battery once its level is known
>
> The battery is registered when the headset connects, but its level is
> only known once the headset reports it. Until then, reading the capacity
> returns -ENODATA.
>
> UPower checks the capacity of a peripheral when it is added. If it
> cannot be read, UPower ignores the device until it is removed, even if
> the level becomes known later. The HyperX Cloud Alpha Wireless, support
> for which is added in a later patch, takes about 0.2 seconds to report
> its level, so it would never show up in UPower.
>
> Register the battery when the first level is reported after the headset
> connects. This also applies to the Cloud III Wireless, whose battery now
> appears with its first valid level instead of as soon as it connects.
>
> Signed-off-by: Brian Mak <brian@bmak.me>

[Severity: Low]
This fixes the -ENODATA registration window introduced when
hp_headset_battery_get_property() was changed to return -ENODATA until
the first battery report arrives.  Should this include:

  Fixes: 7a7618c8427e ("HID: hp: Do not report a battery level before the h=
eadset sends one")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224005825.1716=
517-1-brian@bmak.me?part=3D2
