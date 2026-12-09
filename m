Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840189;
	b=xBXihVj/LNi30pNgY5+Tfihx5fw7NYc1DM+1sy8tM46P52Ri21NSrtJejvh+CPwJKhzR
	 +XEL0dWU1TwOACben8ZS0B5b8SOuEoB3oTm8n+kXil5AI/blQqSnrlvGo8i0771ZrNRXP
	 kBsxInGFb2SW5RP9iUbF/BkRrQT2QVPYd7lyVkxh8CX9jsFjmuVZH1hb7ZeSjvvkbkF+l
	 nptmHEaOcJ4o5AenJGcVyDL54eefereNuHImMXqNsUuCxVuMR2Bzk6UPVO+DElL1KcYSr
	 /sm/jzQRz3BznGZ0i1ggSqDcU2NFsibY9m7GpfiBJMEq+JqL45Pe94pH7KJT7qfe0XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840189;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6rrAdopvCVFiE9GAt9ETxBfmPsIyNHMLFXgtuhydT60=;
	b=4a0Xy2A5Q3p2XxxsBXWX/gXlZt6OAfZ+Vm2IA53srb42dArhieY/VkoQHDD13GEyxqFu
	 ltoMSTixxJzky/O9AO7aOUwbD0gn8tWbN4cFoRQhLvaIaI2u5LArTogOl+hPoQBF7asd4
	 dGvK/jxz2IMLEqE0db6xAuXbDHLpECcKuX4Gfn4InrJf2ZApH9loqb0JYkNGpbMTJXhRo
	 ogI8EltdO7re/shLFH8rF40Rd0l4xQZu2KdeYSnOd1EaUC0y3fDTy52Tjq5/7TpAltHwM
	 stuK4MfWws3WCseMn4us73uOlMGyVee67qazexyDciBDfzmBljLtjWONMB0L8exkJxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fzk8fUrW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8DC5606A31D;
	Wed,  9 Dec 2026 18:16:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fzk8fUrW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F33541F0092B;
	Wed,  9 Dec 2026 18:16:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796840189;
	bh=6rrAdopvCVFiE9GAt9ETxBfmPsIyNHMLFXgtuhydT60=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Fzk8fUrWxEae+/RK0rJ0fxaoHgxYqDWV0viN+jrRt1wEBlmQ6jStZpsYxDbHDKq4n
	 D9bRk0XKhDpngxDqV9grNB2uKFdDBKU9gG2zFYKPHdsG+lJDPFoT2+8M2TmxdZgE9t
	 MWUlOVwpwZiLbGMktV+e4GLbVWI+CIspK3VOdR/J1N2xUmdofEV6QFi5jrGDJ92zJZ
	 3Jpeo+Iey2RUDie+OzsGDLMPOFYe1TaZUfZqEf2o2/5dsaXtpoGJMPXjr9G9FdCy6N
	 4NoPIbSkw21PPY/0uXSSMcPhuzG/IYDMlvZwcszo8rnr8rNL5v39l2jCITCIG+xSkZ
	 6YQYCKC0QpBcQ==
Date: Wed, 9 Dec 2026 18:16:24 +0000
From: Conor Dooley <conor@kernel.org>
To: Michael Reeves <michael.reeves077@gmail.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>,
	Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>, Jassi Brar <jassisinghbrar@gmail.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>, asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, linux-input@vger.kernel.org
Subject: Re: [PATCH v6 3/8] dt-bindings: input: apple: Add DockChannel HID
 transport
Message-ID: <20261209-overcrowd-chance-056314b11c7d@spud>
References: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
 <20261207-b4-apple-mtp-keyboard-v6-3-5981a5a9700d@gmail.com>
 <20261207-untrimmed-justice-525cc8fe8bed@spud>
 <CANpmGNsQdrXprW226x5-kJAuZV-GwvrCaeuZD2fy1ZCB5LdXmg@mail.gmail.com>
 <20261208-endorse-bazooka-046a83f79a0b@spud>
 <CANpmGNtb9ycM3v+K2-ZYQCw04bB0VUrcSbJX0TnryypQ5ovAZw@mail.gmail.com>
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
	protocol="application/pgp-signature"; boundary="50IXf3yVjUzXwQh/"
Content-Disposition: inline
In-Reply-To: <CANpmGNtb9ycM3v+K2-ZYQCw04bB0VUrcSbJX0TnryypQ5ovAZw@mail.gmail.com>

--50IXf3yVjUzXwQh/
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 09, 2026 at 11:50:14PM +1100, Michael Reeves wrote:
> Hi Conor, Krzysztof and Rob,
>=20
> On Wed, Dec 9, 2026 at 7:28=E2=80=AFAM Conor Dooley <conor@kernel.org> wr=
ote:
> > > Their current lineup pairs less performant SoCs with the "cheap"
> > > (non-STM) trackpad and more performant SoCs with the haptic (STM)
> > > trackpad for business reasons, but this is just a heuristic and not
> > > reliable enough, as a discussed by me with Krzysztof [1] and Yureka
> > > with Rob [2].
> >
> > Yeah, I figured it was going to be something like that.
> >
> > This patch seems fine, but I would like the country code default moved
> > in here I think.
>=20
> In v5 and all previous versions, it used to be in here. It was then
> moved because a "HID country code" could apply to any device, not just
> this.

I was just commenting on the default, not the property itself.

>=20
> As I noted in my reply on Patch 1 [1], Rob and Krzysztof previously
> indicated to me that the country code may be better suited to a
> generic schema.  Could you please discuss amongst yourselves and let
> me know which is preferred for v7?
>=20
> [1] https://lore.kernel.org/asahi/20261207-b4-apple-mtp-keyboard-v6-0-598=
1a5a9700d@gmail.com/T/#mb42ee4fc79beaa9aa176248407d4418929212402
>=20
> Thanks,
> Michael

--50IXf3yVjUzXwQh/
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxma9wAKCRB4tDGHoIJi
0rjjAQCQ2yzKECF6jTDsJyEYCETwCcX7mziR22RKWLtoky00dQD/f24qlVEtycXp
bB5gaYlwtqA1Kv0GmhO5fgMs+fsQcA0=
=V49l
-----END PGP SIGNATURE-----

--50IXf3yVjUzXwQh/--
