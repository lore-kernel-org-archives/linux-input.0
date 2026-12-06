Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796601180;
	b=lbbTmOe/ua4p/2Hq1YrlfnlNOW671J1Y7uy8hLyLVrZoSkAauPC/KPXh2c4wU0upDfkw
	 A1yfyqI/JFBp23E/JrW2Cgs93cdQfSydS3jjMw2a+x5S/O3b5+0WWjny95TY+0W4/BMip
	 8b1Mm2Zv0kDQJmwW1UHXfMC2grcnd2uw+Olwjo7fLWx0WDtZpyRDMsP+KDOmk7fT+z7L7
	 yu3OHi87mviuFIQcDBCYpo08VptzZaE4rCpiOB9PUYkZuQyHC2mDsxGzRfSuAWMcWLsje
	 cl8x+TEIUYPlMoXz4sobjBy7Nf/GBmve9ZB8sWbMmxSqqTcbUS1VWJGOCz8v14G/wug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796601180;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=YFbQ1TDXYfK1kvRN6Ekf6PYvlAS4kUmsa5Thc5tZF6M=;
	b=XlWG01oXYPXneBLqa4axzPgcPi9yKAG2oQcjKj9DKb5AuWjQFWuUMjtRWf7QWuRfXxfa
	 +WHdBbhQyb/1ZNfZQBDvAZIViXgUd4xdfzRl1fgGowr2XS4Tkpv9zJcwQuau/fpFrNZ8a
	 b40/t06LgnXo7Q9+L/wE0NXntmW02bUNYMJLamOciFc2NTs1gqxSX83z3DqdvtPlfnjSh
	 ICZxXsxXFy7/OdrXyqwkM92lsLjK/f1a9znFAgIPDa4j1cPzp2FC1QvMsum1cma8J7r0H
	 WW6FFSJY7uyLkI67QiqXALfXHVfjHJWGPrTMrS8zG2fG+GP4fIb7nWCqE/84jJ1EXQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W0yVMaMx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E71EE606A31F
	for <linux-input@vger.kernel.org>; Sun,  6 Dec 2026 23:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W0yVMaMx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E67D1F0093B;
	Sun,  6 Dec 2026 23:52:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796601179;
	bh=YFbQ1TDXYfK1kvRN6Ekf6PYvlAS4kUmsa5Thc5tZF6M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W0yVMaMxkUk03sI6ZfPi359RuBhEvaae7FYztHticSPaaKPKwykAyyF5Cu+p2iVsR
	 k/7U7ptT+DrSgSWYmjIk1/w+cwL+1jtugKoDMiZK2OwAQW1txID/qPvgnnyRAsTKPn
	 sUX7yMohjIXUf7hWk0KIXQt2P09bdl0NP2DfTzXhT+q0LcusphkzpRHEnSX8mVB5P3
	 mIsP4ITp9MyTaShq4WuW0J9ziSpfv1qzTtm6a8KLa7dkj8Djh9Jx7tcjzh/Hn4/ol4
	 mYpvgJ0ndlIsb90d4gUYuFxGwVUZAhrpolk0MPjbCpYFoL7cb5RJqVvK4Ti44nO55U
	 ygD1DSu8uCntg==
Message-ID: <sashiko-outbox-253059@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] Input: mt - give a position to the nearest of
 several matching slots
Reply-To: sashiko-reviews@lists.linux.dev
To: "Patrick Fischer" <admin@tsv-stahl-riesa.de>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261207-upstream-input-mt-assign-slots-v1-1-00bda65d2e0b@tsv-stahl-riesa.de>
References: <20261207-upstream-input-mt-assign-slots-v1-0-00bda65d2e0b@tsv-stahl-riesa.de>
 <20261207-upstream-input-mt-assign-slots-v1-1-00bda65d2e0b@tsv-stahl-riesa.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 23:52:58 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] input: mt: input_mt_set_slots() workaround leaves
  adjust_dual() bug unfixed
- [Low] input: mt: Fixes trailer cites 73e8a8e777d8 instead of
  448c7f3830ca
- [Low] input: signed 32-bit int overflow in input_mt_dist2() distance
  calculation
--

commit a56cb5b67464c7b2c01177e31927dec925b93969
Author: Patrick Fischer <admin@tsv-stahl-riesa.de>

> Input: mt - give a position to the nearest of several matching slots
>
> input_mt_assign_slots() reduces the distance matrix and then lets
> input_mt_set_slots() hand each position to the active slots whose
> reduced entry is negative. Since commit 73e8a8e777d8 ("Input: MT - make
> slot assignment work for overcovered solutions") a slot takes at most
> one position, but nothing stops several slots from taking the same
> position: each of them overwrites slots[j], so the position ends up in
> the last matching slot, not in the nearest one.
>
> This happens with a finite dmax as soon as one position lies within
> dmax of two active slots. With a single position the second pass of
> find_reduced_matrix() works on one-element columns and pulls every
> entry below mu to -1, so both slots match. Example with dmax =3D 160: a
> position 2 px from slot 0 and 111 px from slot 1 is assigned to slot 1,
> the contact in slot 0 is released and the finger appears to jump.
>
> When a position already has a slot, keep the nearer of the two. If the
> slot being checked loses, it goes on to its next matching position; a
> slot that is displaced by a nearer one gets no other position and is
> released.
>
> The wrong assignment was found by Claude Code while comparing the
> contacts of a touchscreen driver in development against its raw frames.
>
> Fixes: 73e8a8e777d8 ("Input: MT - make slot assignment work for overcover=
ed solutions")
> Signed-off-by: Patrick Fischer <admin@tsv-stahl-riesa.de>

[Severity: Low]
Should the Fixes tag cite 448c7f3830ca ("Input: MT - add support for
balanced slot assignment") instead of 73e8a8e777d8 ("Input: MT - make
slot assignment work for overcovered solutions")?

The cited commit only stopped one active slot from claiming multiple
positions, while overwriting slots[j] across active slots already
existed before it.  Finite-dmax balanced slot assignment, which produces
these overcovered matrices, was introduced by 448c7f3830ca ("Input: MT -
add support for balanced slot assignment").

> diff --git a/drivers/input/input-mt.c b/drivers/input/input-mt.c
> index 4fe386fa86afd..0a42ba921dd56 100644
> --- a/drivers/input/input-mt.c
> +++ b/drivers/input/input-mt.c
> @@ -421,8 +421,18 @@ static int input_mt_set_matrix(struct input_mt *mt,
>  	return w - mt->red;
>  }
> =20
> +static int input_mt_dist2(const struct input_mt_slot *s,
> +			  const struct input_mt_pos *p)
> +{
> +	int dx =3D input_mt_get_value(s, ABS_MT_POSITION_X) - p->x;
> +	int dy =3D input_mt_get_value(s, ABS_MT_POSITION_Y) - p->y;
> +
> +	return dx * dx + dy * dy;
> +}

[Severity: Low]
Can dx * dx + dy * dy overflow signed 32-bit int here?

Userspace writing to /dev/input/eventN can store unclamped 32-bit
ABS_MT_POSITION_X/Y values into mt->slots via evdev_write() ->
input_inject_event() -> input_handle_abs_event().

When the squared distance overflows signed int, it triggers UBSAN under
CONFIG_UBSAN_SIGNED_WRAP and wraps to a small or negative value,
inverting the nearest-slot check in input_mt_set_slots().  Widening dx
and dy to s64 and returning u64 avoids the overflow.

[ ... ]

> @@ -435,10 +445,19 @@ static void input_mt_set_slots(struct input_mt *mt,
>  			continue;
> =20
>  		for (j =3D 0; j !=3D num_pos; j++) {
> -			if (w[j] < 0) {
> -				slots[j] =3D s - mt->slots;
> -				break;
> -			}
> +			if (w[j] >=3D 0)
> +				continue;
> +			/*
> +			 * The reduction can leave more than one active slot
> +			 * matching the same position. Give the position to the
> +			 * nearest of them; the others are released.
> +			 */
> +			if (slots[j] >=3D 0 &&
> +			    input_mt_dist2(&mt->slots[slots[j]], &pos[j]) <=3D
> +			    input_mt_dist2(s, &pos[j]))
> +				continue;
> +			slots[j] =3D s - mt->slots;
> +			break;
>  		}

[Severity: Medium]
Does this tie-breaker mask only the single-position symptom while leaving
the underlying bug in adjust_dual() unfixed?

drivers/input/input-mt.c:adjust_dual() {
	...
	c =3D (f + s + 1) / 2;
	if (c =3D=3D 0 || (c > mu && (!eq || mu > 0)))
		return 0;
	...
}

When dmax > 0, (!eq || mu > 0) is always true, so adjust_dual() allows
0 < c <=3D mu on unmatched all-positive rows where eq =3D=3D 0.  With two or
more positions, pulling an eliminated row negative corrupts the next
column pass and pushes the nearest slot to w[j] >=3D 0, hiding it here.

For example, with dmax =3D 160, active slots at (0, 0), (100, 0), (200, 0),
and new positions (98, 0) and (200, 0), find_reduced_matrix() converges
with w[0] =3D=3D 0 for slot 1.  input_mt_set_slots() then assigns (98, 0) to
slot 0 (98 px away) and releases slot 1 (2 px away).

The same adjust_dual() condition also allows matches beyond dmax: a
single active slot 300 px away with dmax =3D 160 (mu =3D 51200) yields
c =3D 38801 <=3D 51200 and gets pulled to -1 instead of being released.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-upstream-i=
nput-mt-assign-slots-v1-0-00bda65d2e0b@tsv-stahl-riesa.de?part=3D1
