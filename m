Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418033;
	b=nglnlLUYBZiICyKbC/2tAD88k3K2M1HInXy3DYZxOKJll5a931wrHF0xVTqpi7YO6sKX
	 9cAOa1bV8q8hZ0nT2Kk3zzOcZ9anuwPGH2ncupr+ILP0YPh+fT/CCnroCkHR726070F/Q
	 gEP1b6XfkFRhmZKUgQQpCACHP/LUk+myG7W2tUyPl1IkUczafOicn8viJmTjZI7fDgjPm
	 YXgYuCAE5x0EjtREPfpDDfy9a0Ejw+QXjPziJQFxD9n0Ud9o0c+owgUaxQKnA51+fw+L1
	 wf2OPI5SCK0dsrD8zyznG6MkRbWgYG+y9xfXGOhW+NFguByZ+PU0Zx+Kb20tOZNfg+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Hz2Dcn5C1JFZEr7K4bs3m5PktYZR7WXmFivwqzQtrb8=;
	b=q4d3mE7PFx2+qU8IID249qvyZR1Gm7w8wEoz+RuxKDEGrB0vatqpuAI4VzB5IYID9s+3
	 1bLek4rA01wKtdUGEebZ642bXMkczQ5CdxLB1TabQZ7tn9zi6WYoba6AnVH+b6s35z/Fc
	 BhL2r30FUgv+uOng0GxNnxzrFsS5WDsyIrnG0ryQFAYmTBwLjWsNPWipnqDGegnV7VaEb
	 iqVO4H8d6Q8HoKs2q+/cEP3vUG26L1/HgJQgLlR/UVA0TMDpHBiBrrHXcPuXOcygRm1gl
	 GtExvEhblj4+oodKvQUJjUdfrabQMFNBYps30Yf6kBQgl3HgSDDJCGOMbDrll/dWE/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iZDc4zd3;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B57606A321
	for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 10:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54B57606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iZDc4zd3
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so1490678f8f.1
        for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 02:47:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797418031; x=1798022831; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Hz2Dcn5C1JFZEr7K4bs3m5PktYZR7WXmFivwqzQtrb8=;
        b=iZDc4zd3vKDZmNG8W2bdbzsuKQVN0p9DSHkZXA6bEZ3zPpzW8sol33ahBmpEYuZpq9
         VpQLGug0rE8Re98KT/f0cazGPXXgf2GQ+V/SSckozrQQpSfX2Xe8qJVQqEaMN58vxb41
         PjYBb6h9mr10VDqwk0V4zAnddW9gATCP/VHVmDbDEIPLBXPUl9Cl/aLvOwX3oZs3nhvO
         lO+Y5G1TktMAf+Tbg8A64nZ956Zri1SDHqPi5YCrD1fpVbuGxYyUFoelir4yzEYLq215
         btCB/c6SjuiqCWk2pkk/YQr0fqjkGuaCKET5iwoJgoRZZTZPEoo6rUJ5BrYkfMBN+1+d
         zZ4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418031; x=1798022831;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hz2Dcn5C1JFZEr7K4bs3m5PktYZR7WXmFivwqzQtrb8=;
        b=zbCVDR9nnRC82xjKAbpXg7RPDioNdnpz7O92kAr4asjqm42r5Gr6sI7leg1M/FrGZE
         LHva5bxWu07Rmge0yG0RXD/wZ99TLX7rwvzALAoR4K9pRQCRXlSUEtMNIE3BsVnvkbzt
         y5wkbEAgz7hYsT1GTLM+JHgNAy/zO0fb+2w4EcR2dWnP559Bt+fCVQDZHESoXfUmn5ym
         YKuPKSN1rvnHARX9HJjXYbuUtUl2WieNRolmw6Q4pks8NeGgQ/wOebquuNrr2QeNxAQI
         LHVj7RaeWcaSpaxOYlofyw0lwivsdAthTixHA5saxyGsyvKWhMIoPG/yE7rgYWkOUr3o
         o6bA==
X-Forwarded-Encrypted: i=1; AL+hErEzJNMIgKHmKgKgBJtWIxoxTkfkD6hplMMSnXv6j4JHc9jzxitD05sCt21S1wUgJEDpE9pkwXtftHe0XQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHQtX3AfCHVkZtI69GwpmLDg3xK1v/4qdc3ILjSZZcfTce8V0vF
	+OS11TnZnq/JoXi7otEmFVMPr4wx+JkfXAjkrJy+A7bzuOqYjNgOqZ/mt2OjA0GxoDoC7XBcyPV
	aleenN0I=
X-Gm-Gg: AZFdTZc9Je84voOwW+KGxXxLf7XkxPqRkKkGgeQWQEP8+ctXm9bGo4UFFccys+H2ZCS
	LikrHNYgoFc0GwwRn+Vep27rF0fnLAZyzBiq6qBbWp6iRSyGyZvWF+kcsmESDd4tVkkTELXCWUI
	u72PplX5Wvy0Mh8d/6AEKNX/p//5S6EcyV8B+ZEhS7YI24JElQkEyhhW19izCr887VaSKl2nF6z
	w86ESAxDc2R1RT1WfGciJIQo7uJ3htFm5W3f+KZvCvQBnejgmjTl3k/632PQEQRyAlT7q2Bwnq2
	nKD4ETMQI1ew42HMiVZWUqHxxFfQ4e6bWsCGPC8tfUXtgmMAsT+iQTzCyse5nVkAzOYmBDtjCv1
	CYG4mcjwsULKOm7lmJ8FSuxF8awc5Wmq/MHgzBG6z0GMe+mgCMB7/pQbEr6RqjbsRfQzuhXjfL7
	CDIBB0zcjtHQtK/GSF+RykQ+gEdj8p0QC/ngy2Zaxqz1Enua8yYrOcPIpoi+eGM+iScisM/6boo
	1ZEVlV+Yn0OlOmJAMwYPsvK79WFqSzwk5wxmtoRMLxC9t2hmtKiqEGQCC40rKk6Gd3/li0Ca3io
	+TB2l0Dlsu21ru1SU/heB8VDz4RppUooNp72E0sERY5auenDhDHwXSINJRypB5Zfy8DKApslSub
	gAjX7kmivPJm2FtuRnXy2DyR5AdCPiuh1kLusDQ==
X-Received: by 2002:a05:600c:8715:b0:4bc:8888:bef8 with SMTP id 5b1f17b1804b1-4bd936cfb62mr32602405e9.35.1797418030726;
        Wed, 16 Dec 2026 02:47:10 -0800 (PST)
Received: from localhost (p200300f65f125a0899534a4ad1e99e51.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:9953:4a4a:d1e9:9e51])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9286e05esm35532595e9.1.2026.12.16.02.47.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:47:09 -0800 (PST)
Date: Wed, 16 Dec 2026 11:47:06 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Cc: Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, linux-input@vger.kernel.org, Ping Cheng <pinglinux@gmail.com>
Subject: Re: [PATCH] HID: hid-core: sanitize user input in 'new_id_store'
Message-ID: <ayJrYZZx5dsrZp2A@monoceros>
References: <20261125-acpi-sanitizer-v1-1-44b4aa8c538e@thegoodpenguin.co.uk>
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
	protocol="application/pgp-signature"; boundary="7dlafbc3zc2jqhlr"
Content-Disposition: inline
In-Reply-To: <20261125-acpi-sanitizer-v1-1-44b4aa8c538e@thegoodpenguin.co.uk>


--7dlafbc3zc2jqhlr
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] HID: hid-core: sanitize user input in 'new_id_store'
MIME-Version: 1.0

On Wed, Nov 25, 2026 at 02:05:36PM +0000, Pawel Zalewski wrote:
> Only accept 'driver_data' values that match an existing 'id_table' entry
> within the driver. This makes the field mandatory if the 'id_table' is
> defined in the HID module and disallows overriding pre-defined values
> within the driver module with arbitrary entries from the command line.
> This could lead to invalid access as 'driver_data' can be a pointer, hence
> the user input needs to be sanitized.

Also if driver_data isn't a pointer (but an array index) an unexpected
value can result in bogous memory accesses.

> Signed-off-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
> ---
> This patch was originally part of the series that tidied up the usage of=
=20
> driver_data [1] - however that did not go anywhere. I think out of the =
=20
> whole series this patch is the most important as it patches up a potentia=
l=20
> invalid memory access in the HID subsystem (as driver_data can be a =20
> pointer).
>=20
> [1] https://lore.kernel.org/linux-input/20260727-mod-devicetable-hid_devi=
ce_id-v3-0-980896ca283e@thegoodpenguin.co.uk/
> ---
>  drivers/hid/hid-core.c | 18 ++++++++++++++++++
>  1 file changed, 18 insertions(+)
>=20
> diff --git a/drivers/hid/hid-core.c b/drivers/hid/hid-core.c
> index 4a47deb9d833..4de6a0476d30 100644
> --- a/drivers/hid/hid-core.c
> +++ b/drivers/hid/hid-core.c
> @@ -2666,6 +2666,8 @@ static ssize_t new_id_store(struct device_driver *d=
rv, const char *buf,
>  		size_t count)
>  {
>  	struct hid_driver *hdrv =3D to_hid_driver(drv);
> +	const struct hid_device_id *ids =3D hdrv->id_table;
> +
>  	struct hid_dynid *dynid;
>  	__u32 bus, vendor, product;
>  	unsigned long driver_data =3D 0;
> @@ -2676,6 +2678,22 @@ static ssize_t new_id_store(struct device_driver *=
drv, const char *buf,
>  	if (ret < 3)
>  		return -EINVAL;
> =20
> +	/* Only accept driver_data values that match an
> +	 * existing id_table entry
> +	 */

drivers/hid isn't doing netdev-style comments, so I'd put `/*` on a line
for itself.

> +	if (ids) {
> +		ret =3D -EINVAL;
> +		while (ids->bus) {
> +			if (driver_data =3D=3D ids->driver_data) {
> +				ret =3D 0;
> +				break;
> +			}
> +			ids++;
> +		}
> +		if (ret)	/* No match */
> +			return ret;
> +	}
> +
>  	dynid =3D kzalloc_obj(*dynid);
>  	if (!dynid)
>  		return -ENOMEM;
>=20

Otherwise looks like the right thing to do.

Best regards
Uwe

--7dlafbc3zc2jqhlr
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsibCgACgkQj4D7WH0S
/k45BQf/S9bRKiU4jZMyJbPPjGr2Xu7gJGuVeyxnxXkDoU81l/icXcjQAbKdQh3X
kY8hE5GTrM43mpBmeetf+BujUa5Bzk34SX9JOaPItIHeIqR0cjejQ+LKhneKYABb
Ie5o+bRHKfGdAijwdrt561PfGNcSwobWSdGS4n4qJ8avt9dXygyvO0t7mwjsXwO+
MhXPgApaGKTVywKHgtphLQU3rfDI2/RA/G0Z2oX+wyhnFL24uBa1Iuxah8IwbjB+
5Dm2ng38NzwWSMMlMostlDBqBE1sflvf9lRV3qMvVnrpELZOUK+/GmWl4rz6oSTC
iLu1dcRN6smeDZ//FD7/6EWhuOx2+w==
=IVC9
-----END PGP SIGNATURE-----

--7dlafbc3zc2jqhlr--
