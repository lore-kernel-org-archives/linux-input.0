Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618713;
	b=yWj6m94PGICXrZUx2AXX44ZhCrW6LOzEMhKB5Fxxk0v89wpNWfQiXYvceJPQUQj8uYRM
	 WmL1WPPWsQm8nMfxKd1HwiFyvLn1DLmnghIqDmYswnXVEHaD1JVVDZ2KWxXO5yh6zoPqb
	 ASPcA8bPgsbd4tmNsHeqrJLvhn0hy//5FpBdG2SLg/opfAbUD5eQxHvJjADCnqU269taJ
	 4b3odviAh7iDb1m6kuWY2nbe8x+CH06hHdNFjExTtphnwockN4mn9tAHKnSE5lFsGLJhX
	 DA0aYrg28VaZSsTqk46RnR1CbHU4eB2NuDcHp/8wxJQUciMb4yWqoX3b2/KqxGJ8BdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618713;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=x7iqtnSOxV1GL0cWKGLUjyq0tX35xXOqeTEjj/y5ogI=;
	b=SwD1qRnzLFEr3VEwQy1wPydOf23sugYabuyBDh7/me8u3fS2dJUFGBWJ3ZgMQoBhn36i
	 kxsXxMv1KpJgmykKr4GQ+mWUp0O5Zhr7mVv0ruBfYufjNS7Vh3qzOYlikxb3x7NeWNgID
	 xyA59HtjqrpDrnUCFVDRZmeuKfz9yaUgExYXuw3WxE3wUTJF+XSQtIas0LKLqVFCPrFtP
	 ScwH7TbNOXRfKjZ2gS3q/oHU990j/oCR9uHP1B2BAj9vejnSc88F42HX7/yMTXa9lO5t9
	 n8ucbpb+1fcETIzWDjmY/Y5j42UtOGA+h+0rwiWW4uwKXKzqxcPJd3AgsjpsTDlMAuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SnJhGUxi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 204EA606A32E;
	Fri, 18 Dec 2026 18:31:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SnJhGUxi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D78CA1F000D9;
	Fri, 18 Dec 2026 18:31:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797618712;
	bh=x7iqtnSOxV1GL0cWKGLUjyq0tX35xXOqeTEjj/y5ogI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SnJhGUxiFVa9AfAiMh5g5v2OJfefmzJFDlNXj7E5MgJV5BagglI9ey3Y/kHLeIbh0
	 6QZArROeys2w2z2DbmgiMCJX92kAi8NmyvHb+5lEFePj+Bnz7Nj/4/KT6SnfAoZ8jo
	 5PZLv+1/A0mpx7ivCTbeqC8s522FzSQiUn9nzMycwnzU8w6SGbb/mvKqZaxwQlCUFW
	 +tbSkcMJgZe14fWtFJVZ1L4EbC4jaym8NTeoqmqdaYMKnqDnyB4awXucUT45MAM+VL
	 fN3O3zMPnJw7oZx/NnKgcK88UvzhcbWsNEeg1WhbQQuw1j3T0WeQGgT4eFlyTh+e2w
	 p4KueLrC0re6Q==
Date: Fri, 18 Dec 2026 18:31:48 +0000
From: Conor Dooley <conor@kernel.org>
To: jiangtianyou189@gmail.com
Cc: stephan@gerhold.net, robh@kernel.org, krzk+dt@kernel.org,
	dmitry.torokhov@gmail.com, conor+dt@kernel.org,
	linux-kernel@vger.kernel.org, linux-input@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: input: cypress,tm2-touchkey: add
 cypress,zeroflte-touchkey
Message-ID: <20261218-fondness-bonanza-4a78f7224855@spud>
References: <20261218-input-tm2-touchkey-zeroflte-v2-0-3fd597b5c092@gmail.com>
 <20261218-input-tm2-touchkey-zeroflte-v2-1-3fd597b5c092@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="atLuHFq0ychkvb4q"
Content-Disposition: inline
In-Reply-To: <20261218-input-tm2-touchkey-zeroflte-v2-1-3fd597b5c092@gmail.com>

--atLuHFq0ychkvb4q
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--atLuHFq0ychkvb4q
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayV8FAAKCRB4tDGHoIJi
0vgXAQCugYcCIc6HT/kaDfwSSh4HUhrw2DOlUr0oNqv/0UUiRwEA187bNXwFgBi3
7hbpjSVFrXinLvL+T/ar1CsZhYiJDgI=
=4Ccx
-----END PGP SIGNATURE-----

--atLuHFq0ychkvb4q--
