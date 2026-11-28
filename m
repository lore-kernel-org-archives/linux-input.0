Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795908683;
	b=X75dSXwm243ZmJp3ZuCx2HxGD6guyVA8HCGJGxqxaiyTpcIGQ1Do56XdnaA7Jly1bmdj
	 bdeoOzso2o8YCjswhyYJOIcfuUl40LmX1D4NmSUasUu5el7E0pTg6uOKIcSCQSj4U2gBk
	 qA2b8qBWSZC3MBk6zLZbCq9aOXKSJ04dNVHQD/1/bQ63/WD6Dnto1mk646NifnBtbnP2B
	 ooMRLfT0OphuwxMdvsqNo7O60NpAfQwg61qADThKJXX/Qhe6zIZVrva1hRP7+z+1EaYc/
	 Agmv5NZknYuHADQCVaCvLks/MZf0R0HPtC2kNhUtjmy337+m7yxZZU0Lf7me1F8/t4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795908683;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp:
	 X-ZohoMailClient;
	bh=vbwGvIU2i3YR3b72eOYn+RXcoNfUsdulnjfiWoehdxQ=;
	b=TOwBdisgj/aRViw5sbQM18FLnvtBJU5SJ0dA+xM0YdyGgLyYkLVihpJOoPh+M2M3YqrD
	 qqUZeO6AN7VfW+6afpuVXiCCz7Pi6S6H1RHzurUrlsfsGPo6SgREg1/sFMZsyo7OPVJmT
	 x+pyy2CJS3uFI6WyLJMYWiIOvrkP7ywaRw/QOtd3ux6xtnnUe8jToNMuJERn5IVEMOrJy
	 UsEjyaSGPCFSrWu31VNn0aY7FFUdSDk2j1aSSQu5XwNzW4aRcwiYUrN2QlQbMb5EpPhTJ
	 eQPzeLF630iMYasmFT0u6lEU7zKiuixYr6Ztue0qjuGurQxJd5uT1JGx+FFS/rx22Aw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=JuI53BIL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF651606A31C;
	Sat, 28 Nov 2026 23:31:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF651606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=JuI53BIL
ARC-Seal: i=1; a=rsa-sha256; t=1795908668; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=GEkAWCeWA2VprcSYKOpnSRyJOWMPmUeCUGQnbdmb9EFqHOmicyRXpM46TYiNMDUo/636eDdKQZexxMcJbAlPLWGfAoZI+JPjdOze8wh9hAtPVjuwUvMTB7ZO4pAEhN+N+kb2OejFWPkwI1m5lRjJkw36rd2oclcMg2cM/ZZYwLI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1795908668; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=vbwGvIU2i3YR3b72eOYn+RXcoNfUsdulnjfiWoehdxQ=; 
	b=LKGCrnRSlrmWmq2dzkiucPW9YKn6xMPgLQ4u44UChV7yG7wVXTO9kymlkP4+8gU5XgaFd4A3+CPK6gF2ikI5zEmuDkYy4b+RFGcL9pqgrvsP0CQxm9aS+CtDm9V6TaNmbFK+tqlQddg6sDXSsPSCS3vrOXi6PbRL7jfQGnVjND4=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=sebastian.reichel@collabora.com;
	dmarc=pass header.from=<sebastian.reichel@collabora.com>
DKIM-Signature: a=rsa-sha256; b=JuI53BILk5tb6mfNSk8yIvzo8nTWQidhR31J4Lq81+HsWxhGgvllgM2xK80tc7xDpK7uUmAPXXHBi8lXDmRIRJRgK9Xkf9mnGivofQj4fGp9r8nOl1ovRCqwCokJtC/YCOXKvE8lZ68b5RzMMr6A1x2Hk5i9+d8CcdYy1brjNNE=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=vbwGvIU2i3YR3b72eOYn+RXcoNfUsdulnjfiWoehdxQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1795908665592160.54898082398608;
	Sat, 28 Nov 2026 15:31:05 -0800 (PST)
Received: by venus (Postfix, from userid 1000)
	id 8D3351806D6; Sun, 29 Nov 2026 00:31:01 +0100 (CET)
Date: Sun, 29 Nov 2026 00:31:01 +0100
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Mika Westerberg <westeri@kernel.org>, 
	Andi Shyti <andi.shyti@kernel.org>, Corey Minyard <corey@minyard.net>, 
	Hans de Goede <hansg@kernel.org>, Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, 
	linux-i2c@vger.kernel.org, linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-input@vger.kernel.org, openipmi-developer@lists.sourceforge.net, 
	platform-driver-x86@vger.kernel.org, linux-pm@vger.kernel.org
Subject: Re: [PATCH 8/8] power: supply: sbs-battery: use 4-argument
 i2c_smbus_read_block_data()
Message-ID: <awtkE0sUnnYAgCWL@venus>
References: <20261024-i2c-smbus-read-block-data-v1-0-19bb97467982@gmail.com>
 <20261024-i2c-smbus-read-block-data-v1-8-19bb97467982@gmail.com>
 <avELD9tlEfl9Uth7@venus>
 <8ee0713aa3e3cb1e54c0a60f1b32cb86@gmail.com>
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
	protocol="application/pgp-signature"; boundary="5a3dncb2cnukrufe"
Content-Disposition: inline
In-Reply-To: <8ee0713aa3e3cb1e54c0a60f1b32cb86@gmail.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/295.886.39
X-ZohoMailClient: External


--5a3dncb2cnukrufe
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 8/8] power: supply: sbs-battery: use 4-argument
 i2c_smbus_read_block_data()
MIME-Version: 1.0

Hi,

On Sun, Nov 22, 2026 at 10:47:58PM -0800, Dmitry Torokhov wrote:
> Hi Sebastian,
>=20
> On Mon, Nov 09, 2026 at 12:52:18AM +0100, Sebastian Reichel wrote:
> > On Sat, Oct 24, 2026 at 07:48:48PM -0700, Dmitry Torokhov wrote:
> > > Pass the destination buffer size to sbs_read_string_data(), and pass
> > > the buffer capacity reserving space for a trailing NUL terminator to
> > > i2c_smbus_read_block_data().
> > >=20
> > > Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> >
> > Acked-by: Sebastian Reichel <sebastian.reichel@collabora.com>
>=20
> Thank you for the ack. Will you be applying this patch to your tree, or
> do you expect me to queue it through mine?

I missed, that I could just apply it. Done now.

-- Sebastian

--5a3dncb2cnukrufe
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE72YNB0Y/i3JqeVQT2O7X88g7+poFAmsLZDUACgkQ2O7X88g7
+ppXjhAAi+sUcgYSVEZT8b2ALz/YuCMxIr/gpXjmaYFl5I+JBJQ01nnPH5rKqqOz
aKs9kxmPcnkrzKjt05Ve5xhb+2F3fIRr53EeFstVd5Aj5gRYXUokxxnExt7Fyuuw
k0lezdfqwAJn24iMyQHqumXRRtJfG5bRoOn9vnhB/zlowUN3WWPrHpp1IQVqAxn1
lMVMy8PPnswbhaOAjFgVnAryLfBm5z9YZdhWQyELed6UF1e9/BLbJz3oxgQ7zbZy
5zFCIv2oQ6xW5098NVVpUYpgI+iDufsKm7MH4fA/yuXxHyBw1gxIPPtpCvh0ymuS
r2vgezE7L+9FeeWIA5WN5gB2pB91nkZQ6TIRmuUR0wiMvuC/dYQuEIrHMmJVoAOd
IiLC7nWw26RLINO0Uc5Cgm4ETegWHVQJHWAdxg8Somk1sHFR0/59KQJux9fsdMn8
LaGh8f3TF76GDIk16Lr7n0uCCBodOYJjyztchqrPRJh6GOgumXljcoI21+O9RpL7
bkC86oqNYy+/cJDqwtD8KbD7aog678JlPFGnwMPbEGSV0vZpFBJSHP+etdgFjIx8
5bHU7b2NLJORpYFV4t2b6bEcHSO7ba1fc4b4KUTFqEzs4OscYKfnYe+chtOV+Jvg
h95ihoPpnaNd5mA67oshrXq1R+NrhWMTsH1XkIdczw1WeGwAR3Q=
=7He0
-----END PGP SIGNATURE-----

--5a3dncb2cnukrufe--
