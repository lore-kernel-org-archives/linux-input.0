Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634876;
	b=k1OaLlA0RxDKlN9eiwp/mGK0MJ9harvR2w2V9xEYqxDt7ru7eOQgYbmAm2RHyyVAUkFm
	 00N5d0w4i/cF09hdD22b28bAQwUqorQ48d++Bm3GpecNmfCtr3AkPjqFg18MgUZeGVDHw
	 xqo+pY3JiH+Wbi4nH6SP2u/v7DE7Jnkv9AdCLA+No2uYCs6zkJFDV3pFfh8Ug2pLLoUb9
	 tTCmKKOzmL3ZSHr8SGlEPoolYtovtm7lHhYjmivVUEx5W/5k7lm5dvdVFdq7/wM2N9T3f
	 uw5A9I8xk7dVzxCkt9mwr1Chi8MrQVGI1LUQ6PUNzSr14HvR7EG16ho9FqnvwwjiKfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634876;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=KxYk+hHtsCkmQkMyqvBRgDmNyWSYh4/VwGO58SjuY20=;
	b=qyex9ipQ967padKNzYWO5GGlyq/rEplcuJH53QYekJq1LKJZqVOw5s5z2ngTiFLuai6+
	 eKci5BzSe9E2Rra8eIVnm+JTc5gtvFvD6/GzNpEBzoHRg32i1PSbnxr/mcD3FuRk/cCOq
	 /NmgTaLjjOnAgnhev20JFscBo+NuPhTGNQS6tybpybns7a7O5qnUWVnK5b+EeFKzhNjqi
	 9XgbsM03OZqEeYdJgPP36bYEGIrsRvlluyFmDgKEuvi2kyShlbdf0nhPvagevKuqHizyH
	 pZxnhPDflU0SU+0zpbt6Ydm7xsM8CwRW+5CXpkkguNN/OZBStIVXzdfX6AKBJUJbLMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BJJDZ5QK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61B48606A31F;
	Wed, 30 Dec 2026 12:47:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BJJDZ5QK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B94551F000D9;
	Wed, 30 Dec 2026 12:47:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798634875;
	bh=KxYk+hHtsCkmQkMyqvBRgDmNyWSYh4/VwGO58SjuY20=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=BJJDZ5QKiS3K6Qgn0g3i7q4PIw5NZlOhwAOq+0PMznhuvK3FgtrKLLEDNbw+By5Es
	 bhCbGwsOen32BVD1agFgeScDVN85/ezaHXexPrqnPou2HYpYmiPcdbSz/xukMBceQT
	 UEegx/CIt2U8kp+LPb5dm7CJ6mKUHmuayz2ig+I8vQS/H/OsNRmPsxz3Dlajg2ohe4
	 PiFOFYZZkbA/ezqojBP+VM2wf2+kr8VFnbWVUbh/XurUNXJKpGq935avm7uYVrSbNb
	 oPZQwaIxo7K6tjwJQhXGx5XK0r92F7qLBYHZBAivuMPbcCI2EtskCNVsCug6b6OPeS
	 aTOffX7bWUQuA==
Date: Wed, 30 Dec 2026 12:47:44 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Adrian Fluturel <fluturel.adrian@gmail.com>, Andy
 Shevchenko <andy@kernel.org>, Archana Patni <archana.patni@intel.com>,
 Carlos Song <carlos.song@nxp.com>, David Lechner <dlechner@baylibre.com>,
 Frank Li <Frank.Li@nxp.com>, Jiri Kosina <jikos@kernel.org>,
 linux-iio@vger.kernel.org, linux-input@vger.kernel.org, Sanjay Chitroda
 <sanjayembeddedse@gmail.com>, Srinivas Pandruvada
 <srinivas.pandruvada@linux.intel.com>, Ye Xiang <xiang.ye@intel.com>
Subject: Re: [PATCH v3 0/3] iio: Fix I3C DMA buffer alignment and HID sensor
 sample length checks
Message-ID: <20261230124744.05c47e36@jic23-hlaptop>
In-Reply-To: <20261216170556.2647145-1-lee@kernel.org>
References: <20261216170556.2647145-1-lee@kernel.org>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Wed, 16 Dec 2026 17:05:33 +0000
Lee Jones <lee@kernel.org> wrote:

> These issues were reported by Sashiko.
>=20
> This v3 updates the three remaining patches from IIO batch 2 following
> review feedback from Andy Shevchenko and Acked-by tags from Srinivas
> Pandruvada.
Ah I missed this.  Dropped v2 and applied this.

Thanks,

Jonathan

>=20
> v2 =3D> v3:
>  - Rebase onto latest linux-next
>  - mmc5633 (patch 1): use guard(mutex) scoped to case IIO_CHAN_INFO_RAW
>    per Andy Shevchenko
>  - hid-sensor-gyro-3d (patch 2): fold Acked-by from Srinivas Pandruvada
>  - hid-sensor-press (patch 3): add missing Fixes tag for the timestamp
>    channel commit and fold Acked-by from Srinivas Pandruvada
>=20
> v1 =3D> v2:
>  - Rebase onto latest linux-next
>  - Drop already-applied patches (hx9023s, ad74413r, mcp4821, mcp3911),
>    confirmed false positive (kxcjk-1013), and patches awaiting driver
>    owners (scmi, hid-sensor-rotation, hid-sensor-accel-3d)
>  - mmc5633: place __aligned(IIO_DMA_MINALIGN) only on the first DMA
>    buffer at the end of struct mmc5633_data per Nuno Sa
>  - hid-sensor-gyro-3d, hid-sensor-press: handle 4-byte samples via an
>    explicit case 4: with default: return -EINVAL, and require
>    raw_len =3D=3D sizeof(s64) for timestamps per Jonathan Cameron
>  - hid-sensor-gyro-3d: add Fixes tag for the timestamp channel commit
>=20
> Cc: "Nuno S=C3=A1" <nuno.sa@analog.com>
> Cc: Adrian Fluturel <fluturel.adrian@gmail.com>
> Cc: Andy Shevchenko <andy@kernel.org>
> Cc: Archana Patni <archana.patni@intel.com>
> Cc: Carlos Song <carlos.song@nxp.com>
> Cc: David Lechner <dlechner@baylibre.com>
> Cc: Frank Li <Frank.Li@nxp.com>
> Cc: Jiri Kosina <jikos@kernel.org>
> Cc: Jonathan Cameron <jic23@kernel.org>
> Cc: linux-iio@vger.kernel.org
> Cc: linux-input@vger.kernel.org
> Cc: Sanjay Chitroda <sanjayembeddedse@gmail.com>
> Cc: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
> Cc: Ye Xiang <xiang.ye@intel.com>
>=20
> Lee Jones (3):
>   iio: magnetometer: mmc5633: Use DMA-safe buffers for I3C transfers
>   iio: gyro: hid-sensor-gyro-3d: Validate raw_len before reading samples
>   iio: pressure: hid-sensor-press: Validate raw_len before reading
>     samples
>=20
>  drivers/iio/gyro/hid-sensor-gyro-3d.c   | 29 ++++++++++++++---
>  drivers/iio/magnetometer/mmc5633.c      | 42 ++++++++++++++-----------
>  drivers/iio/pressure/hid-sensor-press.c | 20 ++++++++++--
>  3 files changed, 66 insertions(+), 25 deletions(-)
>=20

