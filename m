Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671942;
	b=aZE2oZEP3sJbK861/ahv3EXZ7WgL8RS4k77OOMp57gZdJSLcQFoFdRi01gxlQzvSetoE
	 cQ1LgDlKOWkxj80yt0I8hcg9pueAiYF1jQCcsU1ZC3vXx0F7aUDGneVtPsnP0WnZLf3Ht
	 301Z6otEkSQ4NMo1ResdrW8y8GArH5DRineF93tG9zrOcOTuRfTHyxyhg2XrsOOn2eXe+
	 s/PilUpCPGjxrYbJbkgAZDq0+AiHUFmp9Y/SkRWdi82oAh5MLjHuv8vDiF9KI50AWwZuh
	 hXd6cyoPnkKy5FaRW2RynsE2/qFWEY2aZPFQ+0Zugj+ZXVdNEIsZwBZaojvLf2hCjEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671942;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rWd2TCy6ntu3p5337JmuzDLkwr2HYmNAPDaJeS0DgAE=;
	b=OHOprfJoAP0f+c65Zdh10wHwuQCPF2vi19kLSr2po/Pu2jlL2ldJe5C2xkso3mOUAZ7j
	 cV1/yJElqSRkGsjZJeOVNSceKEEk6laLrZBzIWDchgkKO0YEK1QEER5/vdjD6ZIY4iHuk
	 suC3x5DjUn0bYXUH/O7yxMi5LtqulVpu/MSbLPBTujdEIe9RZLuQfU4/h8mOugMHVgMPb
	 vT4FJoG5Lo64lsm1Fv3EUkg16qOQ3XeLXp3zW+CCxMKmUQnJCJP5JosikYW4YWjoVPmYP
	 wooJ2XvACVJFpEyaOxwyhewhpS9qKM1WffCD9GERyMQ2H5xnHyf8ev88l/p7y79cgjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YyQtfCBh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EAA8606A31C;
	Mon,  7 Dec 2026 19:32:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YyQtfCBh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC4A31F00936;
	Mon,  7 Dec 2026 19:32:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671942;
	bh=rWd2TCy6ntu3p5337JmuzDLkwr2HYmNAPDaJeS0DgAE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YyQtfCBhxnRigOeTMONqyeh5Ace4isU3ArxvinqvON2ZeJOTDWQzJd7eOWIADKz4O
	 qaGp3qMcUZShhvXYh4A46fv3YIzYBS/1xTyLZkycVZvWViWzOFGsZwdDwaxOzZBCz0
	 4yz/rWRhHvlHOQ1BiM/6Nen8yeoUsBhtu2zDmBrWmjV9GvG0GoED/bGMTp5tdjnWUl
	 NTHiGRZ2CHT0ViV+TqGjQ1Jdgr61P3TysJGBBS+oXnLVTMg1BkcLIiCXCigUkllL6Z
	 3496DaYjJJaji0tFQlMuJcKKiXdgS9uhqgO/8u5JAh1IHxn64lYp6CBl9Ec6IwTSoG
	 j7K+DsMbNDHgQ==
Date: Mon, 7 Dec 2026 19:32:16 +0000
From: Conor Dooley <conor@kernel.org>
To: michael.reeves077@gmail.com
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
Subject: Re: [PATCH v6 2/8] dt-bindings: input: Add common HID properties
 schema
Message-ID: <20261207-haven-arrive-8f07b1223590@spud>
References: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
 <20261207-b4-apple-mtp-keyboard-v6-2-5981a5a9700d@gmail.com>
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
	protocol="application/pgp-signature"; boundary="nV6lKuOBJ07I/ddZ"
Content-Disposition: inline
In-Reply-To: <20261207-b4-apple-mtp-keyboard-v6-2-5981a5a9700d@gmail.com>

--nV6lKuOBJ07I/ddZ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 12:34:58PM +0000, Michael Reeves via B4 Relay wrote:
> From: Michael Reeves <michael.reeves077@gmail.com>
>=20
> Add a shared schema for generic HID device properties, defining
> hid-country-code to represent the USB HID bCountryCode value for
> localized keyboard layouts.
>=20
> Signed-off-by: Michael Reeves <michael.reeves077@gmail.com>
> ---
>  Documentation/devicetree/bindings/input/hid.yaml | 21 ++++++++++++++++++=
+++
>  1 file changed, 21 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/input/hid.yaml b/Documenta=
tion/devicetree/bindings/input/hid.yaml
> new file mode 100644
> index 000000000000..38a59e99e3cc
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/input/hid.yaml
> @@ -0,0 +1,21 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/input/hid.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: HID Devices Common Properties
> +
> +maintainers:
> +  - Michael Reeves <michael.reeves077@gmail.com>
> +
> +properties:
> +  hid-country-code:
> +    $ref: /schemas/types.yaml#/definitions/uint32
> +    default: 0
> +    maximum: 255
> +    description:
> +      USB HID country code (bCountryCode) for the keyboard layout varian=
t.
> +      The default value of 0 indicates a non-localized layout.

What does "non-localised" mean? That whatever the device reports is
accurate, and the populating this means the device does not report
accurately?

I dunno enough about USB HID to know why this is needed, but it is odd
to me that something like this has only become required now.

> +
> +additionalProperties: true
>=20
> --=20
> 2.56.0
>=20
>=20

--nV6lKuOBJ07I/ddZ
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcJwAAKCRB4tDGHoIJi
0tE6AP0UvOG1SmUtfCio01UnRDutNrHAG0Glaj0ykqPJPZExBQD+LswCFup/ZpwB
2omM8FemnnZWLvI8ovD4jIKDrS9W0Q4=
=d+Ar
-----END PGP SIGNATURE-----

--nV6lKuOBJ07I/ddZ--
