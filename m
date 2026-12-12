Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072232;
	b=30fTMyIUHt6BoOiMBR8VO+5j7ky0Ae2SlLUL3paoBeUaCDtTlUED6HFComZ98eWWbRPF
	 Clm212TQ8JgthbmYNTERIwONFUl08MePkoragGamPsMVoKIFd9zEdMNeGAnv7hVCWgpUl
	 CyiNTZopTZWXfYBfqdnB6iYPQgh64WuAgzf+1kAHyds9FDAaM/A3SHyj7QAcWiSjwNqHL
	 q2dvVPS9UuURzUtW7iyvWRvoV59JVTL6NUz7eUGnFKYb/RIVwqyyTggE071CEnJAtqqeR
	 yPllb/MwlwagT6CemxhGQp1z1kOBzU+xcNj4dpLuAFaGO5Y7PQmv1fE6GPiu6IjXrmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072232;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hWVdQoVg6Q4GrSSi1zahGt4lKCv9KWmMFF41QaIMIAs=;
	b=PUORcZUFxEFG8Ye7S6PGll8vTAubRh0jAFkYh8E2BlRJypyggdQ93JqJsOODkMHZEoQi
	 Vt/Vs8wFHof0AQqqs/45ZjFFt7JaP0D0ertTmg0UuXIxZfcouX100HMfCywTXSDZYFGiB
	 QGtYELwTENaT+cKFB711d59x0MaNwx1CwdYs/olAK0f+if3IgOxCoBPi+AclTq8xLPwyY
	 TgJRudWCNplhV9uMPjlaY8mUWdEaUQcf3crnyfsfnYxe78pDX5JdB9EgWJhr+R6hcGR1G
	 foD2o1zd91MKezkvzBTo96jpuHo9zUMhfUkGklMQcwqdOODHdLHC2xlxq+ZK4gpBoRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=moLpRIAb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C0B3606A31A;
	Sat, 12 Dec 2026 10:43:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=moLpRIAb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF5D71F00936;
	Sat, 12 Dec 2026 10:43:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797072232;
	bh=hWVdQoVg6Q4GrSSi1zahGt4lKCv9KWmMFF41QaIMIAs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=moLpRIAb8iLsfjw5yrOATtM0WiSDYDdeYqeVcmn8/TsFw8w6M0lwp9SEkxlaTHNTU
	 EJoj+fMaQTL0lS06EGOALOKoSSvV8MZU5ctSewDbi7rk0MhClKeec/BRBYWKZLPPL9
	 oKO1yRS1wZp6ExAOPMUs8fyTJvPZYE00nXsMsifPtMm2v0KDc48xHdQVTFJUW+KEv2
	 sujJp8D1leJJ6nox2fGxgDer5ZnBl76N9A8lyPSpYe7qnylb1iV/D+H4hcXzYIa2eK
	 W4xazELw15cbVGfcNKzvr5buBHheX4FvliwlM/7bj+UjAOYjxJ865bknW4gZvotydi
	 PLKP3/pcyIsjQ==
Message-ID: <sashiko-outbox-265425@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 29/30] Input: remove all standalone gameport drivers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ethan Nelson-Moore" <enelsonmoore@gmail.com>, linux-input@vger.kernel.org, linux-sound@vger.kernel.org
Cc: dmitry.torokhov@gmail.com
In-Reply-To: <20261212100235.42454-30-enelsonmoore@gmail.com>
References: <20261212100235.42454-1-enelsonmoore@gmail.com>
 <20261212100235.42454-30-enelsonmoore@gmail.com>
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
Date: Sat, 12 Dec 2026 10:43:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] Input: orphaned ns558 PnP IDs left in drivers/acpi/acpi_pnp.c
--

commit f9aa66bebc876205c92d8f737739566c545438c4
Author: Ethan Nelson-Moore <enelsonmoore@gmail.com>

Input: remove all standalone gameport drivers

This commit removes the standalone gameport drivers (fm801-gp, lightning,
and ns558) along with their Kconfig options, Makefile entries, and
defconfig references.

> diff --git a/drivers/input/gameport/ns558.c b/drivers/input/gameport/ns55=
8.c
> deleted file mode 100644
> index f70a96c4f1fd6..0000000000000
> --- a/drivers/input/gameport/ns558.c
> +++ /dev/null
> @@ -1,267 +0,0 @@

[ ... ]

> -#ifdef CONFIG_PNP
> -
> -static const struct pnp_device_id pnp_devids[] =3D {
> -	{ .id =3D "@P@0001" }, /* ALS 100 */
> -	{ .id =3D "@P@0020" }, /* ALS 200 */
> -	{ .id =3D "@P@1001" }, /* ALS 100+ */
> -	{ .id =3D "@P@2001" }, /* ALS 120 */
> -	{ .id =3D "ASB16fd" }, /* AdLib NSC16 */
> -	{ .id =3D "AZT3001" }, /* AZT1008 */
> -	{ .id =3D "CDC0001" }, /* Opl3-SAx */
> -	{ .id =3D "CSC0001" }, /* CS4232 */
> -	{ .id =3D "CSC000f" }, /* CS4236 */
> -	{ .id =3D "CSC0101" }, /* CS4327 */
> -	{ .id =3D "CTL7001" }, /* SB16 */
> -	{ .id =3D "CTL7002" }, /* AWE64 */
> -	{ .id =3D "CTL7005" }, /* Vibra16 */
> -	{ .id =3D "ENS2020" }, /* SoundscapeVIVO */
> -	{ .id =3D "ESS0001" }, /* ES1869 */
> -	{ .id =3D "ESS0005" }, /* ES1878 */
> -	{ .id =3D "ESS6880" }, /* ES688 */
> -	{ .id =3D "IBM0012" }, /* CS4232 */
> -	{ .id =3D "OPT0001" }, /* OPTi Audio16 */
> -	{ .id =3D "YMH0006" }, /* Opl3-SA */
> -	{ .id =3D "YMH0022" }, /* Opl3-SAx */
> -	{ .id =3D "PNPb02f" }, /* Generic */
> -	{ }
> -};

[Severity: Low]
Should the matching ns558 PnP IDs in drivers/acpi/acpi_pnp.c also be
removed from acpi_pnp_device_ids[]?

No other driver in the tree binds to those 18 IDs (ASB16fd through
PNPb02f).  Leaving them in acpi_pnp_device_ids[] causes acpi_pnp_handler
to keep claiming matching ACPI devices at boot and
pnpacpi_add_device_handler() to instantiate unbound PnP devices for a
removed driver.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212100235.4245=
4-1-enelsonmoore@gmail.com?part=3D29
