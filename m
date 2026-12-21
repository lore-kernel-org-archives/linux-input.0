Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835736;
	b=kWwMVD19AqXOJtzmK/TiP/mgFPRztsD5RXOnHCFVsqUmRwLh/kiPBQWRWJ57BEgWlCBF
	 MXa73KynKJOZEnjCeoz+urcluVp6xAa5YTofvMf4tM2Vtgs4OrjMBviqO6wZ5jBAp63Hg
	 klrDG3pnpl1FOEJoSyXwNa8zl/koMF+n+HiJ1XBdFr0aDmGoD4V8pnL3eyhciGkRTEVbv
	 81pTw/uhAY/Sv7+WvEMZXHH2rgmiqOtk+uYqvQIDjg0Q98+1zowuykdCxWZ+00y4QgAVC
	 1IR6U++GPdKTpMBBwaWFWa/PmAfze0htBGG0lPR6k6qFavid2EsfES9rigF8Cnt+Tjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835736;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BHfUJPs+/4iGWGIaE5wiVmNZzFJFbyvmbawrAxMsmq4=;
	b=OYHnKgM6+sZlNf0YyUmyRIU1iFCcxPUeoEyVqMr2tKuQe9r9d+l1SkXghvFpy7eBxsR/
	 jo6NbOX8Bw9ZBMZW24apmiOAbUW02EOS7nmDpTXcqpKCiVH9J+wbKpEqihbC1FzYymnlc
	 AROMVIB967X6FUCac97bwtNYQaXgInofSfJJbtZvWclY9u0oowPfjNc7BpQSO+CPvcVEm
	 qTqZWn9XsOo6REyKOxbA6/YQuCZcy61H5kAjtCYwOa02aqqJwQdd9J+kGLmL3eLP5hUBz
	 e7+Hycx18s4U3AtF2rYeyJff+WJ7NJLVEx0cAdP0rS0e/bfaqSemifLnbKC7gMXAYiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F/CeWFlR";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C42C606A31A
	for <linux-input@vger.kernel.org>; Mon, 21 Dec 2026 06:48:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F/CeWFlR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 471F61F000D9;
	Mon, 21 Dec 2026 06:48:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797835735;
	bh=BHfUJPs+/4iGWGIaE5wiVmNZzFJFbyvmbawrAxMsmq4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F/CeWFlRIB8RQf2GuuUmtt9Gx23pUNsFwoPNerhV9Z35LD+0mlV95whpKfn0G9ICv
	 8lAdAkD3l6J7kK3PlJJqMKK23gUxkBOEDVIRN45jFu7YZsQMzpb6f3cVY4T+oejGgg
	 8Ow+14J1VIkMReaxcoHgZlieG+IAJM5TNkvZJSkDKyAJyf/i3EXVxjmISoL0AQ8ZWU
	 aCHZM01qs+yCj5fvo9Xgs5DPZy4HlpHIJTSyvt1wrulrKlHiXTsSUdrVnBOx5cpjV7
	 M1fM67pmd+H8Kp+8SYEdieFojyKxUVIew4HmMWqKkdrFy8s8khiElDPteO3ktHlIlW
	 SIIRVm7zgPHYA==
Message-ID: <sashiko-outbox-281033@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] Input: introduce MSC_UNICODE character key
 events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cryolitia PukNgae" <cryolitia.pukngae@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261221-input-v2-1-bf0391d6103d@linux.dev>
References: <20261221-input-v2-0-bf0391d6103d@linux.dev>
 <20261221-input-v2-1-bf0391d6103d@linux.dev>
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
Date: Mon, 21 Dec 2026 06:48:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] input: held MSC_UNICODE keys stick across inhibit, suspend,
  freeze, and reset
--

commit 29973e243780e58d3d80c0463d72fedf1f908adb
Author: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>

Input: introduce MSC_UNICODE character key events

This commit adds the MSC_UNICODE event code to report Unicode character key
presses and releases, validates the scalar value in input_get_disposition(),
and documents the encoding and consumer expectations.

> diff --git a/Documentation/input/event-codes.rst b/Documentation/input/ev=
ent-codes.rst
> index 77a6c9b3956d5..d1b793d641243 100644
> --- a/Documentation/input/event-codes.rst
> +++ b/Documentation/input/event-codes.rst
> @@ -299,6 +299,31 @@ A few EV_MSC codes have special meaning:
>      unknown.  If the device does not provide this information, the drive=
r must
>      not provide it to user space.
> =20
> +* MSC_UNICODE:
> +
> +  - Reports a Unicode key press or release. The event value is encoded
> +    as ``(codepoint << 1) | pressed``, where pressed is 1 for a press an=
d 0
> +    for a release. The codepoint is a Unicode scalar value in the range
> +    U+0000 to U+10FFFF excluding U+D800 to U+DFFF (surrogate code points=
).
> +    Negative event values and values encoding invalid scalars are
> +    discarded by the input core. NUL, control characters, unassigned
> +    code points and noncharacters are not reserved by this interface.

[ ... ]

> +  - The input core does not track Unicode key state, suppress duplicate
> +    events or generate autorepeat. Unicode key state cannot be queried
> +    with EVIOCGKEY. Consumers should start with no held Unicode keys,
> +    discard their held Unicode state on SYN_DROPPED or other known
> +    loss of the event stream, and tolerate releases without a preceding
> +    press. Events are delivered only to input handlers, not to the
> +    device's event callback.

[Severity: Medium]
Can held MSC_UNICODE keys get stuck pressed across device inhibit, suspend,
freeze, or reset?

input_inhibit_device(), input_dev_suspend(), input_dev_freeze(), and
input_reset_device() call input_dev_release_keys(), which only releases
EV_KEY bits in dev->key, and input_inhibit_device() then sets
dev->inhibited =3D true so input_get_disposition() drops later events.

In drivers/input/evdev.c, SYN_DROPPED is only queued on client buffer
overflow, clock changes, or failed ioctl mask copies.  If a Unicode key is
held across one of these transitions, userspace receives neither a release
nor SYN_DROPPED, leaving the key stuck pressed and potentially autorepeatin=
g.

Since negative values and invalid scalars are discarded and no codepoint is
reserved, there is also no protocol-level release-all signal.  Should the
input core emit SYN_DROPPED to evdev clients on these transitions for
MSC_UNICODE-capable devices?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-input-v2-0=
-bf0391d6103d@linux.dev?part=3D1
