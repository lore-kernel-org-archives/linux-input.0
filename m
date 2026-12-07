Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796604239;
	b=SCbFy/WYwmxhdcfh09ct35t0OOr43XtsebHhLSyl9kMKkdQkmoyj4KvG5Q59+fmDsrRy
	 2LbRs4sNbQAYMxUtNDtq/jknIzrnicmxET3DxAwqUcKABY+OiCBtcnaWU8HmYcqRX7uNd
	 Bko3nkcUFawnWxVbv6XTT3v9q6veGfpFWbQDAYClRQ4EVfMu8HqBTzLTCMwq41B8Gwfs+
	 +v3KrmE2lL5xaQ/5yNLhlf2oeMVlwaIJpWyRz5Er1YHycQvEa7AdvQza/wVBbdLu4ZEmq
	 Og8/9e5hfSDf1Lk1XTzC3AcRo+UNg8dt9qgRk/Rwmxvoy6kra8csLA+lPmCbd5ACQ3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796604239;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=oaxKZpxSvW9BAmh/9CIm5EBGCnsl/m9jg52GRmMDNEM=;
	b=su+KggubRq85kfM2ABG9YN/kk6BRqJqwPL/qn/c95c0Tqva39N1VtrssPkEzX2SFhuCm
	 HuT7Nvhq83X0Tx0Cvna9FjslwN8lH6lBouNlpF1ISE2BIcptCyaVI05IrM0qij5St/rqo
	 gVEvHhKW3UlaN5MdqGucx8XlQd0tgS94oOKyG94vZEltRuVdO6iwqGlIJ3EWdmGGCG5/X
	 tqcvYm/LY8s0I87b4KRDEWI/okuMplLbwZwCV/0VqrEiDapUNqL16VEm3EuL/ia8XDIOR
	 w9iBL3u89pLy7BLhp5qrtTimMMNJtYTX0yD1lIYLMsDcnH3a7wAAixu5RBRRtg1W/9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZNKblmNj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BB5C606A322;
	Mon,  7 Dec 2026 00:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZNKblmNj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56A5C1F00A07;
	Mon,  7 Dec 2026 00:43:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796604239;
	bh=oaxKZpxSvW9BAmh/9CIm5EBGCnsl/m9jg52GRmMDNEM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ZNKblmNjj2W43D32QcFF5e72a0THu8hJJNJFsh2eihgBTjUoNs3T/lwpomapNxZHF
	 FxW+X6o7IKyOzUTiiKkFULX4iskRHEEXUnZ+DaC6hP1YuY8CEP0KjiQ4IcnPiRjr2f
	 zekbaetSZ5jDBrncYgqWc1QIdrEYiQ1+660aq20Wi5pDfvT79wmF0DCaJxHHOjIHTm
	 RJkZ9vZXaflOsYRvLsaMIxl4pN8DhJEBMUreAOQvL2NDcwrbcPdWbmrvEIP+3GH14w
	 WRyMpbGMTEu9yr+Vq6pxUThZQf708zhNqtx3nnLndAZmsRu2twK61DrfCzWe93ptTI
	 AkQfJJz2RkusA==
Date: Mon, 7 Dec 2026 00:43:53 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Sanjay Chitroda <sanjayembeddedse@gmail.com>, Jiri Kosina
 <jikos@kernel.org>, Srinivas Pandruvada
 <srinivas.pandruvada@linux.intel.com>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, linux-input@vger.kernel.org,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/7] iio: magnetometer: hid-sensor-magn-3d: drop
 redundant probe error messages
Message-ID: <20261207004353.44a38b0f@jic23-hlaptop>
In-Reply-To: <aw2vXdjLY4UGy-8P@ashevche-desk.local>
References: <20261127-19-oct-hid-iio-unified-print-framework-v2-0-3f476fe1a940@gmail.com>
	<20261127-19-oct-hid-iio-unified-print-framework-v2-3-3f476fe1a940@gmail.com>
	<awlkzVRCTNaA4-gJ@ashevche-desk.local>
	<6D3C4DCD-559F-4552-ABAB-C37BCB84F6AD@gmail.com>
	<aw2vXdjLY4UGy-8P@ashevche-desk.local>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Mon, 30 Nov 2026 19:16:13 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Mon, Nov 30, 2026 at 10:34:24PM +0530, Sanjay Chitroda wrote:
> > On 27 November 2026 4:39:01=E2=80=AFpm IST, Andy Shevchenko <andriy.she=
vchenko@intel.com> wrote: =20
> > >On Fri, Nov 27, 2026 at 04:03:58PM +0530, Sanjay Chitroda via B4 Relay=
 wrote: =20
>=20
> ...
>=20
> > >> -	if (attr_count <=3D 0) {
> > >> -		dev_err(&pdev->dev,
> > >> -			"failed to find any supported usage attributes in report\n");
> > >> +	if (attr_count <=3D 0)
> > >>  		return  -EINVAL;
> > >> -	} =20
> > >
> > >What is the meaning of attr_count < 0 value? Does it hold the error co=
de already?
> > > =20
> >=20
> > attr_count is not the error code. it's incremented for each supported
> > magnetic channel usage found in the HID report. =20
>=20
> What is the negative meaning?
>=20
> ...
>=20
> > >> static int magn_3d_parse_report(struct platform_device *pdev, =20
> > > =20
> > >> -	if (*chan_count <=3D 0) {
> > >> -		dev_err(&pdev->dev,
> > >> -			"failed to find any magnetic channels setup\n");
> > >> +	if (*chan_count <=3D 0)
> > >>  		return -EINVAL;
> > >> -	} =20
> > >
> > >Same question here. =20
> >=20
> > *chan_count is the number of IIO channels successfully configured from =
the
> > discovered HID attributes. =20
>=20
> It doesn't answer the question.
>=20
Hi Sanjay,

Just a reminder that this patch hasn't been applied given these outstanding
questions from Andy.

No rush, but I'm now going to assume a v3 of this one and mark it as such
in patchwork.

Thanks,

Jonathan

