Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796761709;
	b=Y4MX8UEQXRqMpCT9MzJ6HpulEnL5ZKZEw2ryq1dDZWgMrG46V/GYbYsjjZhd2bYy6bAk
	 9+0IyfuUmk4cY1tLP16EVo7Lc0TAxqB9jAskfmTmIC6aPtEc36d0zIC12UmMnzqrSeL/V
	 FwIXeUnBUr9fXpiMtWRPJ3W8MzsxqK3OurHyxTNFxWLIdEUHgRjYTEB77ypYt0XXltgH1
	 fI6wmfs9G/o/lIA17309bx+sk+J3C1i9fTiqoDRgJNXl0pKy6SUzBWRgGyOknQngMS7pM
	 81U/g3G3iC45bdfIEsChhPeDQ+skCzXMYVI+ZDHwUiAcNharoB49gz67bhEzFxX2KjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761709;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xgxl88Jtz8knEl88KMFZuBKgYvmMnJBjXOjmoA5Kq30=;
	b=2wceKweTu8B/tkVHsK8HhAdg8LibXHAr0sK/fTgyKn5CMGcQ4DocDWjNn2dkjupm6BVZ
	 Dk6YmtPS4+K7J4TQRbF1ONOK+Wz3zx7we6aUxon3TXewcreHjVm5ePzzUKPtSdlYQ3G5B
	 UjnRqNsyQ89cubrTAngCYWyO14vxYpjH8wllssqoK1V/Atl9B68u0KWY4lFv/EjkGr1Ra
	 QpKAG2KVrV+GexVk/GnnuTX+RvzOVb4d7lOH5S8TQOsSwGDiSZMAo7egPThbJ6IW3hd9A
	 KqG4Hzigf1SQWif3oPpNEpQ/9mrKElY9y2EcXicknpJfuoPtfv3EdISoK5VNS0Te8rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OabQ7BVf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05588606A31D;
	Tue,  8 Dec 2026 20:28:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OabQ7BVf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEAED1F0092B;
	Tue,  8 Dec 2026 20:28:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761708;
	bh=xgxl88Jtz8knEl88KMFZuBKgYvmMnJBjXOjmoA5Kq30=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OabQ7BVfrtaXZTiICtpa7gdUUvtUL4uNIS0NSImXlGAKUQoiZb8d6opIwmuHaAAmW
	 CPgPLb3CKbmInro74GGtzmxRg/Op0gD8mRQLJM0QIbldWTIhboGfUfdijtx2hkFPtf
	 N2cppCKaur0kxhnVh94GHHDrIItzaGqB+L0yZQear/b47EcXftz3TcvfzxUD419vRK
	 xsd36s8iwVzokhZFLBFRXKcSQqAsCcLjlRpSFe+uQV2kNCmX46YDJWJKqII43bZato
	 OtUq7WCUMPbfCED2mvc/FWWJStiuPWCE4xmyEV1d///HeTrVt25EC81rcDJtw9Cvfr
	 69V/XHpDyePRA==
Date: Tue, 8 Dec 2026 20:28:23 +0000
From: Conor Dooley <conor@kernel.org>
To: Michael Reeves <michael.reeves077@gmail.com>
Cc: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>, Jassi Brar <jassisinghbrar@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>, asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, linux-input@vger.kernel.org
Subject: Re: [PATCH v6 3/8] dt-bindings: input: apple: Add DockChannel HID
 transport
Message-ID: <20261208-endorse-bazooka-046a83f79a0b@spud>
References: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
 <20261207-b4-apple-mtp-keyboard-v6-3-5981a5a9700d@gmail.com>
 <20261207-untrimmed-justice-525cc8fe8bed@spud>
 <CANpmGNsQdrXprW226x5-kJAuZV-GwvrCaeuZD2fy1ZCB5LdXmg@mail.gmail.com>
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
	protocol="application/pgp-signature"; boundary="A/tCulgK5j80ZAq0"
Content-Disposition: inline
In-Reply-To: <CANpmGNsQdrXprW226x5-kJAuZV-GwvrCaeuZD2fy1ZCB5LdXmg@mail.gmail.com>

--A/tCulgK5j80ZAq0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026 at 06:40:45PM +1100, Michael Reeves wrote:
> Hi Conor,
>=20
> On Tue, Dec 8, 2026 at 6:35=E2=80=AFAM Conor Dooley <conor@kernel.org> wr=
ote:
> > I'm curious here, where is the actual variance seen here?
> > e.g. what causes a, for example, t8122-dockchannel-hid to see both trac=
kpads
> > with STM and without? Different SKUs of the laptop?
>=20
> Yes, it depends on the laptop model/SKU. Specifically, whether the SKU
> has a haptic touch trackpad (exposes STM and found in MacBook Air,
> MacBook Pro) or traditional trackpad (does not expose STM and found in
> MacBook Neo).
>=20
> So, the SoC alone (i.e. t8122) isn't enough to tell, because it is a
> device external to the SoC and Apple could pair any SoC with any
> trackpad depending on what they want to do.
>=20
> Their current lineup pairs less performant SoCs with the "cheap"
> (non-STM) trackpad and more performant SoCs with the haptic (STM)
> trackpad for business reasons, but this is just a heuristic and not
> reliable enough, as a discussed by me with Krzysztof [1] and Yureka
> with Rob [2].

Yeah, I figured it was going to be something like that.

This patch seems fine, but I would like the country code default moved
in here I think.

Cheers,
Conor.

>=20
> [1] https://lore.kernel.org/all/CANpmGNufv4_PM=3D1D1E-KRNQOuCPj8k+sGUJ1Y2=
HkkAtoSuL0Ow@mail.gmail.com/
> [2] https://lore.kernel.org/asahi/20260925-apple-mtp-keyboard-final-v4-0-=
304c267518f4@gmail.com/T/#mc53edc016ef1484c18e217b941b927bbf86f2cea
>=20
> Thanks,
> Michael
>=20

--A/tCulgK5j80ZAq0
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxhoZwAKCRB4tDGHoIJi
0iDwAQDwdtyX5Q2FQaEsvM5/Fzv9nB3B/4g04Qw9uQQYDCAmxQD/dHL9Ya9V60Nv
yYm0yZp1AvsblcjcBv5x8OZmXc41/g8=
=r4iH
-----END PGP SIGNATURE-----

--A/tCulgK5j80ZAq0--
