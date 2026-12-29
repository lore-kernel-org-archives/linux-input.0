Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562599;
	b=wifJwloJEd+cuGqv0ymHmBhq0xTs5GwBqVzdtwkDzNyQxXnmhfgcRu5hPwioYIt9ALnn
	 +3G9sWniFQ1LY7rd5ApT6s3Ie+RB9Ao92vlMWnjNbb1OmmGYBs2IHXCP237Pg5C2+JwMK
	 YgFtD7Qzht+FiGhrHZG8gAkAYB2YkaCOmh3SA4Za3U/TpKYc9T70/VRfIxu4CMJnNuE+c
	 EKYOyt6P0Z635nDfsMGPj+yIvQMfrnz3T6bVCVPtN3d8CkND6l2phiD9DrX2beaFN1tSD
	 3ZIVOue5HRtz1sXSmcfBFgg8Xlh72fca5GknKnsuZv6eWvpC+FwbbAOpzZIb0hynKCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562599;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1NyOXNk3NRRgdcJrSep8I4SZ26dUtcYhBLNC5Bzlm0g=;
	b=q+2yOg8LuX8qJ5WOCHYyHoGa887jpeByhQzZaYFlZdsx69Lr2JZSyAkLee6/TpchAnFr
	 Uf8d2fmO0S6nVrXAgZqRj6xj7ktI9oX22D6RrrTeXCClKJfi9oGVHhUWDRww10j7/xra/
	 uSsDaTbRZhLOZKdgyK6Yw6cQ1PAK2nPMSqFTo61BRmJef71l0uuy878xhAE2Oq+CyrVQM
	 69r/YNJSC2N7P3Xl6skdeHnsXqkgUBtPRUs4MWXlQxNo5w496uaSvme1FyvsXT3yYRMNA
	 YrsPBvie5BBscofmLCZNEQ/J+SUoaWOl1VLdU1onaDL+av4+lzPZpLYmLkcOHCY3xKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ouf9eWK/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13023606A31F;
	Tue, 29 Dec 2026 16:43:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ouf9eWK/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2A5B1F000D9;
	Tue, 29 Dec 2026 16:43:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798562598;
	bh=1NyOXNk3NRRgdcJrSep8I4SZ26dUtcYhBLNC5Bzlm0g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ouf9eWK/zPmXsNIA1k8RxgONp/HNpIL+HDMyLr3h6D3QIHtjMRMzzkBFJNuVvbQjf
	 1c2ZLHdr/xSA8Aw+++NTZEF4aZbfv7i0PXRlX0Ciyo3vRKRf98f2DwmGmEq2Fba1FZ
	 d2x8pqKpxb++Xm7xeDK8oAOpBHgSsHpcgCnfAO4NkLjQIMQaV98iWUgkiBib44GRXf
	 QvYCNEtZsPT1z9GcI8AMRhi0nlwO86fwm4cJ71FYh8FlPDgcp3m2Rk7Nhk5Xs+DpKj
	 rS/yrL9i5cG4Fh6wVilcqHOwV62a4sreMjhcUJAxJ3/TAmZgj0ZXWehxzXs970t4t5
	 K2u3tYaTOELug==
Message-ID: <sashiko-outbox-291841@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 38/55] mfd: qcom-spmi-pmic: Support PMICs
 described by a single device node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261229-b4-spmi-pmic-flat-v2-38-93df25316059@oss.qualcomm.com>
References: <20261229-b4-spmi-pmic-flat-v2-0-93df25316059@oss.qualcomm.com>
 <20261229-b4-spmi-pmic-flat-v2-38-93df25316059@oss.qualcomm.com>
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
Date: Tue, 29 Dec 2026 16:43:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mfd: qcom-spmi-pmic: pass chip ID instead of cell arrays in
  of_device_id.data
--

commit 7380e7d446f8383e898d5f6868cebfb4c738fe0d
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

mfd: qcom-spmi-pmic: Support PMICs described by a single device node

This commit adds support for registering PMIC child functions from
driver-supplied cell tables when a Qualcomm SPMI PMIC is described by a sin=
gle
device tree node, starting with PM8150.

> diff --git a/drivers/mfd/qcom-spmi-pmic.c b/drivers/mfd/qcom-spmi-pmic.c
> index 5ac75acc3c77a..f4dd400311a97 100644
> --- a/drivers/mfd/qcom-spmi-pmic.c
> +++ b/drivers/mfd/qcom-spmi-pmic.c

[ ... ]

> +#define N_USIDS(n)							\
> +	(&(const struct pmic_spmi_data) { .num_usids =3D (n) })
> +
> +#define PMIC_CELLS(n, _cells)						\
> +	(&(const struct pmic_spmi_data) {				\
> +		.num_usids =3D (n),					\
> +		.cells =3D (_cells),					\
> +		.num_cells =3D ARRAY_SIZE(_cells),			\
> +	})
> =20
>  static const struct of_device_id pmic_spmi_id_table[] =3D {
>  	{ .compatible =3D "qcom,pm660", .data =3D N_USIDS(2) },
> @@ -44,7 +204,7 @@ static const struct of_device_id pmic_spmi_id_table[] =
=3D {
>  	{ .compatible =3D "qcom,pm8019", .data =3D N_USIDS(2) },
>  	{ .compatible =3D "qcom,pm8028", .data =3D N_USIDS(2) },
>  	{ .compatible =3D "qcom,pm8110", .data =3D N_USIDS(2) },
> -	{ .compatible =3D "qcom,pm8150", .data =3D N_USIDS(2) },
> +	{ .compatible =3D "qcom,pm8150", .data =3D PMIC_CELLS(2, pm8150_cells) =
},
>  	{ .compatible =3D "qcom,pm8150b", .data =3D N_USIDS(2) },

[Severity: Low]
This isn't a bug, but MFD convention prefers storing a chip enum or integer=
 ID
in of_device_id.data rather than passing child cell arrays through the match
table.

Selecting num_usids and the static const cell array with a switch in
pmic_spmi_probe() would follow that convention and avoid emitting an anonym=
ous
compound-literal struct pmic_spmi_data for each match-table entry.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-b4-spmi-pm=
ic-flat-v2-0-93df25316059@oss.qualcomm.com?part=3D38
