Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959208;
	b=brt2Squ3AELXJ3gUJ1sFAVbcST2HWQh7vxwZGOf0CxNYS6wSfApWuj4GhBkaFrdooYbp
	 rdQ1eRk4hobyRYlpVLykry6mgdBcXOZM4dbjcWGQ12cjwcGzZcL/oF/maZHFcHuDACC33
	 ZtQRAbviHUsQHG/Q+9r23gUZdSrSSmFkxwM/OKCshBtIRKpoKu+TTB8R3K3r3c85bsTY0
	 RaL2obPCyQvriWDROjVB/BRQZL2KEYx+bsu01TTk2UVci9Ph82jHDnNY/5kzYS4sPkJqS
	 eK2uqkefacn0jwUdG1pIOLtE20Tzz6XsP+36Lol7bWyECyO/ZSWkXAykKeGf0lt0jcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959208;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JmVNOv44TcM/cp8Flu51dwO1mMQZsXHvGyx/4QiQdsE=;
	b=GLp+vXERg2jXyd7vL7Ev9iOm2PF/Z6ZODjxqS0dV+T8XXGjCoTDSRpzbZrcw/n5A7JZG
	 LKZ3xFCTZCwK4BzE8BiOr3Hl6ltHHL72GvGNMhzbmhUZvKCKwuQc0bSz79cmUD1YbIIi2
	 Nv81nNKydqyyHSivYQOVHwIwT9VzigZhNnv2ptRz+M3OuSn+6i5GYNhdeibnPU8hNOYgQ
	 QfmVc0EVHYpJ8+dC7oXfO5sa9gNckviBz2ALYcp/760YLSNTsexJIPOBNfnUwjy5MS81G
	 3JJzrqW5aJSZJMBZk/qdBbXeVPeS02rVNES/+oJv6HRqhDeogqnHv20yRAC9Rh95X8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZUpYpwJG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED573606A31A
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZUpYpwJG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D0891F0092B;
	Fri, 11 Dec 2026 03:20:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796959207;
	bh=JmVNOv44TcM/cp8Flu51dwO1mMQZsXHvGyx/4QiQdsE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZUpYpwJGytKR6/HzJeG39tbHI3TpiBlIDeoX12cA3KwHnG4IL275QCagfDGLd7xKT
	 4lMOjlIrrwcak2ITr5hY1w4q4VM0xuozGUCWNRrq8p4oJGyOBAzmyZtFteAfxT1oni
	 zs6kAZRmtGK1CSI4GnqQVe0pV4z2HiANeyX+Jh0WsxDYNQCo9Ym+nE0AKbN0G1Gib8
	 1EPQZ12PDO1+QUXcizkkT3j3C+vwkIA7kh8bEALDlw6e+OF1uwobAnWiIKfFXRWE4s
	 qTy1+tkyt0DRg8PLRhVv8hP9iLhpX5AP75a8E5B9kidmNu/uguwl6ZzB6LhLQChN/j
	 Xmozv1foBBqxw==
Message-ID: <sashiko-outbox-262465@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 20/44] HID: pidff: Move special fields to pidff_usage
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9tYXN6IFBha3XFgmE=?= <tomasz.pakula.oficjalny@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211025917.2662277-21-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
 <20261211025917.2662277-21-tomasz.pakula.oficjalny@gmail.com>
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
Date: Fri, 11 Dec 2026 03:20:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] hid: pidff: patch ordering breaks compilation across commits
  in series
--

commit 6a08ec6984c6e734a67146e9014880277bea7bb6
Author: Tomasz Paku=C5=82a <tomasz.pakula.oficjalny@gmail.com>

HID: pidff: Move special fields to pidff_usage

This commit converts the special fields in struct pidff_device from
struct hid_field pointers to struct pidff_usage values and updates their
lookup and accesses accordingly.

> diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidf=
f.c
> index 2dec09df51df7..cd54a5fae44f1 100644
> --- a/drivers/hid/usbhid/hid-pidff.c
> +++ b/drivers/hid/usbhid/hid-pidff.c
> @@ -216,27 +216,22 @@ struct pidff_device {
> =20
>  	struct pidff_effect effect[PID_EFFECTS_MAX];
> =20
> -	/*
> -	 * Special field is a field that is not composed of
> -	 * usage<->value pairs that pidff_usage values are
> -	 */
> -
>  	/* Special field in create_new_effect */
> -	struct hid_field *create_new_effect_type;
> +	struct pidff_usage create_new_effect_type;
> =20
>  	/* Special fields in set_effect */
> -	struct hid_field *set_effect_type;
> -	struct hid_field *effect_direction;
> -	struct hid_field *axes_enable;
> +	struct pidff_usage set_effect_type;

[Severity: Medium]
Does converting set_effect_type here break the build in earlier commits
of this series?

Commit "HID: pidff: Add/update pidff_usage helpers" already added
pidff_set_effect_type(), passing &pidff->set_effect_type to pidff_set()
while set_effect_type is still a struct hid_field pointer.  That causes
incompatible pointer type build failures and breaks git bisect.

Because this patch also uses pidff_check() from that earlier commit,
moving pidff_set_effect_type() into this patch (or a later one) would
keep every commit in the series buildable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211025917.2662=
277-1-tomasz.pakula.oficjalny@gmail.com?part=3D20
